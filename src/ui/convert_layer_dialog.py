"""
Convert from Layer dialog: turn features of a user-loaded QGIS vector layer
into ESDL assets of one chosen class.

The dialog collects the asset class, source layer and feature subset,
checks that the layer's geometry can be used for the chosen class, and maps
ESDL attributes to source fields or QGIS expressions. The conversion itself
lives in layer_import; "Check" previews its outcome without creating assets.
"""

from qgis.core import Qgis, QgsCoordinateReferenceSystem
from qgis.gui import QgsFieldExpressionWidget, QgsMapLayerComboBox
from qgis.PyQt.QtCore import Qt
from qgis.PyQt.QtWidgets import (
    QAbstractItemView,
    QButtonGroup,
    QDialog,
    QDialogButtonBox,
    QFormLayout,
    QGroupBox,
    QHBoxLayout,
    QHeaderView,
    QLabel,
    QMessageBox,
    QPlainTextEdit,
    QProgressDialog,
    QPushButton,
    QRadioButton,
    QTableWidget,
    QTableWidgetItem,
    QVBoxLayout,
)

from ..esdl_ecore import eattribute_type_label
from ..esdl_model import geom_hint_for_class
from ..layer_import import (
    ESDL_CRS,
    GEOM_CONVERT,
    GEOM_INCOMPATIBLE,
    build_import_plan,
    geometry_compatibility,
    geometry_type_label,
    target_attributes,
)
from .add_asset_dialog import build_asset_class_combo, is_class_item

_ERROR_STYLE = "color: #b00020"
_NOTE_STYLE = "color: grey"

# Show a progress dialog when evaluating at least this many features.
_PROGRESS_THRESHOLD = 500
# Cap on per-feature issue lines listed in the preview.
_MAX_ISSUE_LINES = 200

_COL_ATTR, _COL_TYPE, _COL_SOURCE = range(3)


class ConvertLayerDialog(QDialog):
    """
    *loaded_classes*: asset classes present in the energy system (listed
    first in the class combo). *excluded_layers*: layers not offered as a
    source (the plugin's own ESDL layers).

    After exec() returns Accepted, import_plan() holds the evaluated plan.
    """

    def __init__(self, loaded_classes, excluded_layers=(), parent=None):
        super().__init__(parent)
        self.setWindowTitle("Convert from Layer (Beta)")
        self.setMinimumWidth(640)
        self.setMinimumHeight(620)
        self._loaded_classes = list(loaded_classes)
        self._excluded_layers = list(excluded_layers)
        self._watched_layer = None
        self._mapping_widgets = {}  # attr name -> QgsFieldExpressionWidget
        self._mapping_class = None
        self._plan = None  # ImportPlan for the current inputs, once previewed
        self._preview_outdated = False  # a shown preview no longer matches the inputs
        self._setup_ui()
        self._on_layer_changed(self._layer_combo.currentLayer())

    # ------------------------------------------------------------------
    # UI
    # ------------------------------------------------------------------

    def _setup_ui(self):
        layout = QVBoxLayout(self)

        source_box = QGroupBox("Source")
        form = QFormLayout(source_box)

        self._class_combo = build_asset_class_combo(self._loaded_classes, self)
        self._class_combo.currentTextChanged.connect(self._on_class_changed)
        form.addRow("Asset class:", self._class_combo)

        self._layer_combo = QgsMapLayerComboBox(self)
        self._layer_combo.setFilters(Qgis.LayerFilter.HasGeometry)
        self._layer_combo.setExceptedLayerList(self._excluded_layers)
        self._layer_combo.setAllowEmptyLayer(True, "Select a vector layer\u2026")
        self._layer_combo.setLayer(None)
        self._layer_combo.layerChanged.connect(self._on_layer_changed)
        form.addRow("Vector layer:", self._layer_combo)

        self._all_radio = QRadioButton()
        self._selected_radio = QRadioButton()
        self._all_radio.setChecked(True)
        self._subset_group = QButtonGroup(self)
        self._subset_group.addButton(self._all_radio)
        self._subset_group.addButton(self._selected_radio)
        self._subset_group.buttonToggled.connect(lambda *_: self._on_inputs_changed())
        form.addRow("Features:", self._all_radio)
        form.addRow("", self._selected_radio)

        self._geom_label = QLabel()
        self._geom_label.setWordWrap(True)
        form.addRow("Geometry:", self._geom_label)

        self._crs_label = QLabel()
        self._crs_label.setWordWrap(True)
        form.addRow("CRS:", self._crs_label)

        layout.addWidget(source_box)

        mapping_box = QGroupBox("Attribute mapping")
        mapping_layout = QVBoxLayout(mapping_box)
        hint = QLabel(
            "<ul style='margin: 0; -qt-list-indent: 1; color: grey'>"
            "<li>Pick a source field, enter a constant (quote text, e.g. "
            "<code>'OPTIONAL'</code>) or build an expression.</li>"
            "<li>Leave empty to keep the ESDL default.</li>"
            "<li>Fields with the same name as an attribute are matched automatically.</li>"
            "<li>Values that cannot be converted keep the ESDL default and are reported "
            "as warnings.</li>"
            "<li>Features without a name are named "
            "<code>&lt;class&gt;_&lt;first 4 characters of id&gt;</code>.</li>"
            "</ul>"
        )
        hint.setWordWrap(True)
        mapping_layout.addWidget(hint)

        self._mapping_table = QTableWidget(0, 3)
        self._mapping_table.setHorizontalHeaderLabels(
            ["ESDL attribute", "Type", "Source field / expression"]
        )
        self._mapping_table.verticalHeader().setVisible(False)
        self._mapping_table.setSelectionMode(QAbstractItemView.NoSelection)
        self._mapping_table.setEditTriggers(QAbstractItemView.NoEditTriggers)
        header = self._mapping_table.horizontalHeader()
        header.setSectionResizeMode(_COL_ATTR, QHeaderView.ResizeToContents)
        header.setSectionResizeMode(_COL_TYPE, QHeaderView.ResizeToContents)
        header.setSectionResizeMode(_COL_SOURCE, QHeaderView.Stretch)
        mapping_layout.addWidget(self._mapping_table)
        layout.addWidget(mapping_box, stretch=1)

        preview_box = QGroupBox("Preview")
        preview_layout = QVBoxLayout(preview_box)
        row = QHBoxLayout()
        self._check_btn = QPushButton("Check")
        self._check_btn.setToolTip("Evaluate the mapping for all features without converting")
        self._check_btn.clicked.connect(self._on_check)
        row.addWidget(self._check_btn, alignment=Qt.AlignTop)
        self._summary_label = QLabel()
        self._summary_label.setWordWrap(True)
        # Room for two lines, fixed so a longer message doesn't resize the preview.
        self._summary_label.setFixedHeight(self._summary_label.fontMetrics().lineSpacing() * 2 + 4)
        row.addWidget(self._summary_label, stretch=1, alignment=Qt.AlignTop)
        preview_layout.addLayout(row)
        self._issues_view = QPlainTextEdit()
        self._issues_view.setReadOnly(True)
        # Fixed height and always visible: if the preview area resized, the Check
        # button would move between mouse press (which commits a pending field
        # edit and resets the preview) and release, swallowing the click.
        self._issues_view.setFixedHeight(100)
        self._issues_view.setPlaceholderText("Skipped features and warnings are listed here.")
        preview_layout.addWidget(self._issues_view)
        layout.addWidget(preview_box)

        self._btn_box = QDialogButtonBox(QDialogButtonBox.Ok | QDialogButtonBox.Cancel)
        self._ok_btn = self._btn_box.button(QDialogButtonBox.Ok)
        self._ok_btn.setText("Convert")
        self._btn_box.accepted.connect(self._on_convert)
        self._btn_box.rejected.connect(self.reject)
        layout.addWidget(self._btn_box)

    # ------------------------------------------------------------------
    # State
    # ------------------------------------------------------------------

    def class_name(self) -> str:
        text = self._class_combo.currentText()
        return text if is_class_item(text) else ""

    def geom_hint(self) -> str:
        return geom_hint_for_class(self.class_name()) if self.class_name() else ""

    def source_layer(self):
        return self._layer_combo.currentLayer()

    def feature_ids(self):
        """Selected feature ids, or None when converting all features."""
        layer = self.source_layer()
        if layer is None or self._all_radio.isChecked():
            return None
        return list(layer.selectedFeatureIds())

    def _feature_count(self) -> int:
        layer = self.source_layer()
        if layer is None:
            return 0
        if self._all_radio.isChecked():
            return max(layer.featureCount(), 0)
        return layer.selectedFeatureCount()

    def _geometry_compatibility(self):
        layer = self.source_layer()
        if layer is None or not self.class_name():
            return None
        return geometry_compatibility(layer.geometryType(), self.geom_hint())

    def _validation_error(self) -> str:
        """Reason the conversion cannot run yet, or '' when it can."""
        if not self.class_name():
            return "Select an asset class."
        if self.source_layer() is None:
            return "Select a vector layer."
        if self._geometry_compatibility() == GEOM_INCOMPATIBLE:
            return "The layer geometry cannot be used for this asset class."
        if self._feature_count() == 0:
            return "No features to convert."
        invalid = [
            name
            for name, w in self._mapping_widgets.items()
            if w.asExpression() and not w.isValidExpression()
        ]
        if invalid:
            return f"Invalid expression for: {', '.join(invalid)}."
        return ""

    def mapping(self) -> dict:
        """ESDL attribute name -> QGIS expression for every mapped attribute."""
        return {
            name: w.asExpression() for name, w in self._mapping_widgets.items() if w.asExpression()
        }

    def import_plan(self):
        """The ImportPlan the user confirmed (set once the dialog is accepted)."""
        return self._plan

    # ------------------------------------------------------------------
    # Mapping table
    # ------------------------------------------------------------------

    def _rebuild_mapping_table(self):
        """Recreate one row per ESDL attribute and auto-match same-named fields."""
        class_name = self.class_name()
        layer = self.source_layer()
        self._mapping_class = class_name
        self._mapping_widgets = {}
        self._mapping_table.setRowCount(0)
        if not class_name:
            return

        field_by_lower = {f.name().lower(): f.name() for f in layer.fields()} if layer else {}
        attributes = target_attributes(class_name)
        self._mapping_table.setRowCount(len(attributes))
        for row, attr in enumerate(attributes):
            attr_item = QTableWidgetItem(attr.name)
            type_item = QTableWidgetItem(eattribute_type_label(attr))
            options = getattr(attr.eType, "eLiterals", None)
            if options:
                tip = "Options: " + ", ".join(lit.name for lit in options)
                if attr.many:
                    tip += "\nSeparate multiple values with ',' or ';'."
                attr_item.setToolTip(tip)
                type_item.setToolTip(tip)
            self._mapping_table.setItem(row, _COL_ATTR, attr_item)
            self._mapping_table.setItem(row, _COL_TYPE, type_item)

            widget = QgsFieldExpressionWidget()
            widget.setAllowEmptyFieldName(True)
            widget.setLayer(layer)
            match = field_by_lower.get(attr.name.lower())
            widget.setField(match or "")
            widget.fieldChanged.connect(lambda *_: self._on_inputs_changed())
            self._mapping_widgets[attr.name] = widget
            self._mapping_table.setCellWidget(row, _COL_SOURCE, widget)
        self._mapping_table.resizeRowsToContents()

    # ------------------------------------------------------------------
    # Preview / convert
    # ------------------------------------------------------------------

    def _build_plan(self):
        """Evaluate the mapping; returns an ImportPlan, or None if cancelled/failed."""
        layer = self.source_layer()
        feature_ids = self.feature_ids()
        total = self._feature_count()

        progress = None
        callback = None
        if total >= _PROGRESS_THRESHOLD:
            progress = QProgressDialog("Evaluating features\u2026", "Cancel", 0, total, self)
            progress.setWindowModality(Qt.WindowModal)
            progress.setMinimumDuration(0)

            def callback(done, _total):
                progress.setValue(done)
                return not progress.wasCanceled()

        try:
            plan = build_import_plan(
                layer,
                self.class_name(),
                self.geom_hint(),
                self.mapping(),
                feature_ids=feature_ids,
                progress_callback=callback,
            )
        except ValueError as exc:
            summary, *details = str(exc).splitlines()
            self._show_summary(summary, _ERROR_STYLE, details)
            return None
        finally:
            if progress is not None:
                cancelled = progress.wasCanceled()
                progress.close()
        if progress is not None and cancelled:
            self._show_summary("Check cancelled.", _NOTE_STYLE)
            return None
        return plan

    def _show_summary(self, text, style="", issues=()):
        self._summary_label.setText(text)
        self._summary_label.setStyleSheet(style)
        self._issues_view.setPlainText("\n".join(issues))

    def _show_plan(self, plan):
        self._preview_outdated = False
        skipped = len(plan.skipped)
        warnings = plan.warning_count
        text = f"{len(plan.records)} {plan.class_name} asset(s) will be created"
        if skipped:
            text += f", {skipped} feature(s) skipped"
        if warnings:
            text += f", {warnings} warning(s)"
        text += "."

        issues = [f"Feature {fid}: skipped \u2014 {reason}" for fid, reason in plan.skipped]
        for record in plan.records:
            issues.extend(f"Feature {record.source_fid}: {w}" for w in record.warnings)
        if len(issues) > _MAX_ISSUE_LINES:
            extra = len(issues) - _MAX_ISSUE_LINES
            issues = issues[:_MAX_ISSUE_LINES] + [f"\u2026 and {extra} more"]
        style = _ERROR_STYLE if not plan.records else (_NOTE_STYLE if issues else "")
        self._show_summary(text, style, issues)

    def _on_check(self):
        self._plan = self._build_plan()
        if self._plan is not None:
            self._show_plan(self._plan)

    def _on_convert(self):
        previewed = self._plan is not None
        if not previewed:
            self._plan = self._build_plan()
            if self._plan is None:
                return
            self._show_plan(self._plan)
        plan = self._plan
        if not plan.records:
            QMessageBox.warning(self, "Convert from Layer", "No assets can be created.")
            return
        if not previewed and (plan.skipped or plan.warning_count):
            reply = QMessageBox.question(
                self,
                "Convert from Layer",
                f"{self._summary_label.text()}\n\nSee the preview for details. Continue?",
                QMessageBox.Yes | QMessageBox.No,
                QMessageBox.No,
            )
            if reply != QMessageBox.Yes:
                return
        self.accept()

    # ------------------------------------------------------------------
    # Slots
    # ------------------------------------------------------------------

    def _on_class_changed(self, _text):
        if self.class_name() != self._mapping_class:
            self._rebuild_mapping_table()
        self._on_inputs_changed()

    def _on_layer_changed(self, layer):
        if self._watched_layer is not None:
            try:
                self._watched_layer.selectionChanged.disconnect(self._on_selection_changed)
            except (TypeError, RuntimeError):
                pass
        self._watched_layer = layer
        if layer is not None:
            layer.selectionChanged.connect(self._on_selection_changed)
        self._rebuild_mapping_table()
        self._on_inputs_changed()

    def _on_selection_changed(self, *_args):
        self._on_inputs_changed()

    def _on_inputs_changed(self):
        # Can fire several times per edit, so track "outdated" separately from _plan.
        if self._plan is not None:
            self._preview_outdated = True
        self._plan = None
        self._refresh_feature_counts()
        self._refresh_geometry_info()
        error = self._validation_error()
        self._ok_btn.setEnabled(not error)
        self._check_btn.setEnabled(not error)
        if not error and self._preview_outdated:
            error = "Inputs changed \u2014 click Check to update the preview."
        self._show_summary(error, _NOTE_STYLE)

    def _refresh_feature_counts(self):
        layer = self.source_layer()
        total = max(layer.featureCount(), 0) if layer is not None else 0
        selected = layer.selectedFeatureCount() if layer is not None else 0
        self._all_radio.setText(f"All features ({total})")
        self._selected_radio.setText(f"Selected features only ({selected})")
        self._selected_radio.setEnabled(selected > 0)
        if selected == 0 and self._selected_radio.isChecked():
            self._all_radio.setChecked(True)

    def _refresh_geometry_info(self):
        layer = self.source_layer()
        compat = self._geometry_compatibility()
        if compat is None:
            self._geom_label.setText("")
            self._crs_label.setText("")
            return

        source = geometry_type_label(layer.geometryType())
        target = self.geom_hint()
        text = f"{source} \u2192 {target}"
        style = ""
        if compat == GEOM_CONVERT:
            text += " (a point inside each feature is used as its location)"
        elif compat == GEOM_INCOMPATIBLE:
            text += f" \u2014 {self.class_name()} assets need {target} geometry"
            style = _ERROR_STYLE
        self._geom_label.setText(text)
        self._geom_label.setStyleSheet(style)

        crs = layer.crs()
        if not crs.isValid():
            self._crs_label.setText("Unknown CRS \u2014 coordinates are assumed to be WGS84")
            self._crs_label.setStyleSheet(_ERROR_STYLE)
        elif crs == QgsCoordinateReferenceSystem(ESDL_CRS):
            self._crs_label.setText(crs.userFriendlyIdentifier())
            self._crs_label.setStyleSheet("")
        else:
            self._crs_label.setText(
                f"{crs.userFriendlyIdentifier()} \u2014 reprojected to WGS84 (EPSG:4326)"
            )
            self._crs_label.setStyleSheet(_NOTE_STYLE)

    def done(self, result):
        if self._watched_layer is not None:
            try:
                self._watched_layer.selectionChanged.disconnect(self._on_selection_changed)
            except (TypeError, RuntimeError):
                pass
            self._watched_layer = None
        super().done(result)
