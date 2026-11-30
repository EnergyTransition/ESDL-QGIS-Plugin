import os
from pathlib import Path

from qgis.PyQt.QtWidgets import QAction, QDialog, QMessageBox, QPushButton
from qgis.PyQt.QtGui import QIcon
from qgis.PyQt import sip
from qgis.core import Qgis

from . import esdl_model
from .esdl_io import export_esdl_file
from .esdl_visualize import ESDLVisualizer, qgs_geom_to_esdl
from .ui.action_log_dialog import ActionLogDialog
from .ui.add_asset_dialog import AddAttributesDialog, PickAssetDialog
from .ui.connection_dialogs import ConnectPortsDialog, DisconnectDialog
from .ui.convert_layer_dialog import ConvertLayerDialog
from .ui.esdl_browser_dialog import EsdlBrowserDialog
from .ui.intro_dialog import ESDLIntroDialog
from .ui.table_editor_dialog import TableEditorDialog
from .ui.toolbar import ESDLToolbar
from .ui.map_tools import (
    AssetPickerMapTool,
    CanvasCancelFilter,
    ConnectAssetsMapTool,
    LineCaptureMapTool,
    PointCaptureMapTool,
    PolygonCaptureMapTool,
)


def classFactory(iface):
    return ESDLPlugin(iface)


def _count(n: int, noun: str) -> str:
    """'1 asset' / '7 assets'."""
    return f"{n} {noun}" if n == 1 else f"{n} {noun}s"


class ESDLPlugin:
    def __init__(self, iface):
        self.iface = iface
        self.wd = Path(__file__).parent.absolute()
        self.esh = None
        self.energy_system = None
        self.visualizer = None
        self._toolbar = None
        self._log_dialog = None
        self._active_map_tool = None
        self._logged_layer_ids = set()
        # (layer id, feature id) -> DetachedAsset, for features deleted in QGIS
        # whose assets are out of the model until the deletion is committed.
        self._detached_assets = {}
        # Active Move Asset edit session: {"layer", "asset_name", "tools", "msg_item"}
        self._move_session = None
        # Switch between QGIS's Vertex Tool and Move Feature tool
        self._switching_move_tool = False

    def initGui(self):
        # Create an action (i.e. a button) with Logo
        icon = QIcon(os.path.join(self.wd, "esdl.png"))
        self.action = QAction(icon, "ESDL QGIS Plugin dev", self.iface.mainWindow())

        self.action.triggered.connect(self.run)

        # Add the action to the toolbar
        self.iface.addToolBarIcon(self.action)

    def unload(self):
        self._finish_move_session()
        self.iface.removeToolBarIcon(self.action)
        self._remove_session_ui()
        if self.visualizer is not None:
            self.visualizer.remove_layers()
            self.visualizer = None
        del self.action

    def run(self):
        # Guard: only one ESDL session at a time — require the existing one
        # to be exported/closed before a new one can be loaded.
        if self.energy_system is not None:
            self._prompt_close_existing()
            return
        self._load_new()

    def _prompt_close_existing(self):
        energy_system = self.energy_system
        if energy_system is None:
            return
        reply = QMessageBox.question(
            self.iface.mainWindow(),
            "ESDL already loaded",
            f"'{energy_system.name}' is already loaded. Export and close it "
            "before loading another ESDL.",
            QMessageBox.Save | QMessageBox.Discard | QMessageBox.Cancel,
            QMessageBox.Save,
        )
        if reply == QMessageBox.Cancel:
            return
        if reply == QMessageBox.Save:
            self._export()
        self._close_current()

    def _request_close(self):
        """Toolbar 'Close ESDL': offer to export first, then close the session."""
        reply = QMessageBox.question(
            self.iface.mainWindow(),
            "Close ESDL",
            "This will close the currently loaded ESDL.\nExport as .esdl file before closing?",
            QMessageBox.Save | QMessageBox.Discard | QMessageBox.Cancel,
            QMessageBox.Save,
        )
        if reply == QMessageBox.Cancel:
            return
        # Keep the session open if the export was cancelled or failed.
        if reply == QMessageBox.Save and not self._export():
            return
        self._close_current()

    def _remove_session_ui(self):
        """Remove the ESDL toolbar and action log dialog, if present."""
        if self._toolbar is not None:
            self.iface.mainWindow().removeToolBar(self._toolbar)
            self._toolbar.deleteLater()
            self._toolbar = None
        if self._log_dialog is not None:
            self._log_dialog.close()
            self._log_dialog.deleteLater()
            self._log_dialog = None

    def _close_current(self):
        self._finish_move_session()
        self._remove_session_ui()
        if self.visualizer is not None:
            self.visualizer.remove_layers()
            self.visualizer = None
        self.esh = None
        self.energy_system = None
        self._active_map_tool = None
        self._logged_layer_ids.clear()
        self._detached_assets.clear()

    def _load_new(self):
        dlg = ESDLIntroDialog(parent=self.iface.mainWindow())
        dlg.exec_()
        if dlg.loaded_data is None:
            return
        esh, energy_system, source_label = dlg.loaded_data
        self.esh = esh
        self.energy_system = energy_system

        self.visualizer = ESDLVisualizer(esh, energy_system)
        layers = self.visualizer.create_and_add_layers()

        self._log_dialog = ActionLogDialog(energy_system.name or "", parent=self.iface.mainWindow())
        self._build_toolbar(energy_system, source_label)

        for layer in layers:
            self._connect_layer_log_signals(layer)

        self.iface.messageBar().pushMessage(
            "ESDL",
            f"'{energy_system.name}' loaded \u2014 {len(layers)} layer(s) added.",
            level=0,
        )

    def _build_toolbar(self, energy_system, source_label: str):
        """Create the ESDL toolbar and wire each button to its flow."""
        toolbar = ESDLToolbar(energy_system.name or "", parent=self.iface.mainWindow())
        toolbar.setIconSize(self.iface.iconSize(False))
        if source_label:
            toolbar.setToolTip(f"{toolbar.windowTitle()} ({source_label})")

        map_tools = {
            "add_asset": self._start_add_asset,
            "edit_asset": self._start_edit_asset,
            "move_asset": self._start_move_asset,
            "delete_asset": self._start_delete_asset,
            "add_connection": self._start_connect,
            "delete_connection": self._start_disconnect,
        }
        for key, start in map_tools.items():
            toolbar.action(key).triggered.connect(
                lambda _checked=False, k=key, fn=start: self._run_tool_action(k, fn)
            )
        plain_actions = {
            "convert_layer": self._start_convert_layer,
            "browse_esdl": self._start_browse_esdl,
            "table_editor": self._start_table_editor,
            "export": self._export,
            "action_log": self._log_dialog.show_log,
            "close": self._request_close,
        }
        for key, fn in plain_actions.items():
            toolbar.action(key).triggered.connect(lambda _checked=False, fn=fn: fn())

        self._toolbar = toolbar
        self.iface.addToolBar(toolbar)

    def _run_tool_action(self, key: str, start):
        """
        Run a map-tool flow; if it did not end up activating a tool for this
        button (e.g. the picker dialog was cancelled), un-highlight the button.
        """
        action = self._toolbar.action(key)
        start()
        tool = self.iface.mapCanvas().mapTool()
        if tool is None or tool.action() is not action:
            action.setChecked(False)

    def _set_map_tool(self, tool, key: str):
        """Activate *tool* on the canvas, tied to toolbar button *key* for highlighting."""
        if self._toolbar is not None:
            tool.setAction(self._toolbar.action(key))
        self.iface.mapCanvas().setMapTool(tool)

    def _export(self):
        self._finish_move_session()
        self._sync_layers_to_model()
        result = export_esdl_file(self.iface.mainWindow(), self.esh, self.energy_system)
        if result is False:
            self._log_change("Export failed.")
        elif result:
            self._log_change(f"Exported to {result}")
        return bool(result)

    # ------------------------------------------------------------------
    # Action log
    # ------------------------------------------------------------------

    def _log_change(self, msg: str):
        """Append *msg* to the action log, if an ESDL is loaded."""
        if self._log_dialog is not None:
            self._log_dialog.append_change(msg)

    def _connect_layer_log_signals(self, layer):
        """
        Hook a layer's edit signals so QGIS feature edits (Move Asset, the
        attribute table, deleting features) are synced to the model and
        recorded in the action log. Only committed edits are logged,
        so dragging, undo and cancelled sessions don't flood the log.
        Idempotent: a layer that is already connected is skipped, so this
        is safe to call again for layers created after the initial load
        (e.g. the first asset of a newly-added class).
        """
        if layer is None or layer.id() in self._logged_layer_ids:
            return
        self._logged_layer_ids.add(layer.id())
        layer.committedAttributeValuesChanges.connect(
            lambda _layer_id, changes, lyr=layer: self._on_committed_attributes(lyr, changes)
        )
        layer.committedGeometriesChanges.connect(
            lambda _layer_id, changes, lyr=layer: self._log_committed_geometries(lyr, changes)
        )
        # Sync the model on every (uncommitted) geometry edit, not only on
        # commit: connection lines then follow the asset while it is dragged,
        # and undo/redo/roll-back re-emit this signal, restoring the model.
        layer.geometryChanged.connect(
            lambda fid, geom, lyr=layer: self._on_layer_geometry_changed(lyr, fid, geom)
        )
        # Deleting features with QGIS's own tools removes their assets from the
        # model right away, like geometry edits. Undo / roll-back re-add the
        # features, which restores the assets; the log entry waits for the commit.
        layer.featuresDeleted.connect(
            lambda fids, lyr=layer: self._on_layer_features_deleted(lyr, fids)
        )
        layer.featureAdded.connect(lambda fid, lyr=layer: self._on_layer_feature_added(lyr, fid))
        layer.committedFeaturesRemoved.connect(
            lambda _layer_id, fids, lyr=layer: self._log_committed_deletions(lyr, fids)
        )

    @staticmethod
    def _feature_label(layer, fid) -> str:
        """
        Describe feature *fid* of *layer* for the action log, e.g. HeatingDemand 'Voorhof'.
        The class comes from the feature's esdl_class field (the layer name can be renamed by
        the user); without a name, falls back to e.g. HeatingDemand feature 12.
        """
        feat = layer.getFeature(fid)
        fields = layer.fields()
        kind = layer.name()
        name = None
        if feat.isValid():
            if fields.indexOf("esdl_class") >= 0 and feat["esdl_class"]:
                kind = feat["esdl_class"]
            if fields.indexOf("name") >= 0:
                name = feat["name"]
        return f"{kind} '{name}'" if name else f"{kind} feature {fid}"

    def _on_committed_attributes(self, layer, changes):
        """
        Apply attribute edits saved to *layer* to the model and log them.
        *changes* maps fid -> {field_idx: value}. On layers that are not asset
        layers (Areas, Connections) there is no model to update; edits are only logged.
        """
        if self.visualizer is None or not self.visualizer.is_asset_layer(layer):
            self._log_layer_attribute_changes(layer, changes)
            return
        edits = self.visualizer.apply_attribute_edits(layer, changes)
        rejected_count = self._log_attribute_edits(edits)
        if rejected_count:
            self.iface.messageBar().pushMessage(
                "ESDL",
                f"{_count(rejected_count, 'attribute value')} rejected and reset to the ESDL "
                "model's value \u2014 see the action log.",
                level=1,
                duration=10,
            )

    def _log_attribute_edits(self, edits) -> int:
        """
        Log *edits* (AttributeEdit list) per asset: the accepted ones as 'Changed ...',
        the rejected ones as 'Rejected ...'. Returns the number of rejected edits.
        """
        rejected_count = 0
        groups = {}
        for edit in edits:
            groups.setdefault(id(edit.asset), []).append(edit)
        for assets_edits in groups.values():
            asset = assets_edits[0].asset
            label = f"{type(asset).__name__} '{asset.name or asset.id}'"
            accepted = [e for e in assets_edits if e.error is None]
            rejected = [e for e in assets_edits if e.error is not None]
            if accepted:
                parts = ", ".join(f"{e.field} \u2192 {e.value!r}" for e in accepted)
                self._log_change(f"Changed {label}: {parts}")
            if rejected:
                rejected_count += len(rejected)
                parts = ", ".join(f"{e.field} {e.raw!r} ({e.error})" for e in rejected)
                self._log_change(f"Rejected {_count(len(rejected), 'value')} for {label}: {parts}")
        return rejected_count

    def _sync_layers_to_model(self):
        """
        Before export, apply what the asset layers show to the model (see
        ESDLVisualizer.sync_from_layers) and report any invalid unsaved cell
        values, which are not exported.
        """
        if self.visualizer is None:
            return
        rejected = [edit for edit in self.visualizer.sync_from_layers() if edit.error]
        if self._log_attribute_edits(rejected):
            self.iface.messageBar().pushMessage(
                "ESDL",
                f"{_count(len(rejected), 'invalid attribute value')} in unsaved edits not "
                "exported; the ESDL model's value was used \u2014 see the action log.",
                level=1,
                duration=10,
            )

    def _log_layer_attribute_changes(self, layer, changes):
        """Log attribute edits saved to a layer that has no counterpart in the model."""
        fields = layer.fields()
        for fid, values in changes.items():
            parts = ", ".join(f"{fields[idx].name()} \u2192 {val!r}" for idx, val in values.items())
            self._log_change(f"Changed {self._feature_label(layer, fid)}: {parts}")

    def _log_committed_geometries(self, layer, changes):
        """Log geometry edits saved to *layer*; *changes* maps fid -> QgsGeometry."""
        for fid in changes:
            self._log_change(f"Moved {self._feature_label(layer, fid)}")

    def _on_layer_geometry_changed(self, layer, fid, geom):
        """Write an edited feature geometry into the model and redraw connections."""
        if self.visualizer is None:
            return
        if self.visualizer.update_asset_geometry(layer, fid, geom) is not None:
            self.visualizer.refresh_connections()

    def _on_layer_features_deleted(self, layer, fids):
        """Remove the assets behind features deleted in QGIS (not yet committed) from the model."""
        if self.visualizer is None:
            return
        asset_ids = self.visualizer.asset_ids_for_fids(layer, fids)
        for fid, asset_id in asset_ids.items():
            asset = self.visualizer.get_asset_by_id(asset_id)
            if asset is None:
                continue
            self._detached_assets[(layer.id(), fid)] = esdl_model.detach_asset(asset)
            self.visualizer.unregister_asset(asset_id)
        if asset_ids:
            self.visualizer.refresh_connections()

    def _on_layer_feature_added(self, layer, fid):
        """Put back the asset of a feature that reappeared (undo / roll-back of a delete)."""
        detached = self._detached_assets.pop((layer.id(), fid), None)
        if detached is None or self.visualizer is None:
            return
        esdl_model.restore_asset(detached)
        self.visualizer.register_asset(detached.asset)
        self.visualizer.refresh_connections()

    def _log_committed_deletions(self, layer, fids):
        """Log the asset deletions saved to *layer*; *fids* are the removed feature ids."""
        removed = [
            detached
            for fid in fids
            if (detached := self._detached_assets.pop((layer.id(), fid), None)) is not None
        ]
        self._log_deleted_assets([detached.asset for detached in removed])

    def _log_deleted_assets(self, assets):
        """Log deleted *assets* (all of one class), listing at most the first five names."""
        if not assets:
            return
        class_name = type(assets[0]).__name__
        names = [f"'{asset.name or asset.id}'" for asset in assets]
        if len(names) == 1:
            self._log_change(f"Deleted {class_name} {names[0]}")
            return
        more = f", \u2026 (+{len(names) - 5} more)" if len(names) > 5 else ""
        self._log_change(f"Deleted {len(names)} {class_name} assets: {', '.join(names[:5])}{more}")

    # ------------------------------------------------------------------
    # Add-asset flow
    # ------------------------------------------------------------------

    def _start_add_asset(self):
        """Open the asset-picker dialog, then activate the appropriate map tool."""
        loaded_classes = sorted(self.visualizer.known_classes())
        dlg = PickAssetDialog(loaded_classes, parent=self.iface.mainWindow())
        if dlg.exec_() != QDialog.Accepted:
            return
        pick = dlg.get_data()  # {class_name, name, geom_hint}

        canvas = self.iface.mapCanvas()
        if pick["geom_hint"] == "Line":
            tool = LineCaptureMapTool(canvas)
            hint_msg = "Click vertices on the map; right-click to finish."
        elif pick["geom_hint"] == "Polygon":
            tool = PolygonCaptureMapTool(canvas)
            hint_msg = "Click vertices on the map; right-click to finish."
        else:
            tool = PointCaptureMapTool(canvas)
            hint_msg = "Click the map to place the asset."

        tool.geometry_captured.connect(lambda geom: self._on_geometry_captured(geom, pick))
        self._active_map_tool = tool  # keep reference to prevent GC
        self._set_map_tool(tool, "add_asset")
        self.iface.messageBar().pushMessage(
            "ESDL",
            f"Adding {pick['class_name']} \u2014 {hint_msg}",
            level=0,
            duration=10,
        )

    def _on_geometry_captured(self, qgs_geom, pick: dict):
        """Open the attributes dialog and create the asset in the model."""
        dlg = AddAttributesDialog(pick["class_name"], parent=self.iface.mainWindow())
        if dlg.exec_() != QDialog.Accepted:
            return
        attrs = dlg.get_attrs()

        esdl_geom = qgs_geom_to_esdl(qgs_geom, pick["geom_hint"])
        if esdl_geom is None:
            self.iface.messageBar().pushMessage(
                "ESDL",
                "Could not convert geometry \u2014 asset not added.",
                level=2,
            )
            return

        asset = esdl_model.create_asset_with_geom(
            pick["class_name"], pick["name"], esdl_geom, attrs
        )
        esdl_model.add_default_ports(asset)
        area = self.energy_system.instance[0].area
        esdl_model.attach_to_area(asset, area)
        layer = self.visualizer.add_asset_to_layer(asset, area.name or "")
        self._connect_layer_log_signals(layer)

        self._log_change(f"Added {pick['class_name']} '{pick['name']}'")

    # ------------------------------------------------------------------
    # Convert-from-layer flow
    # ------------------------------------------------------------------

    def _start_convert_layer(self):
        """Bulk-create assets of one class from the features of a user vector layer."""
        dlg = ConvertLayerDialog(
            sorted(self.visualizer.known_classes()),
            excluded_layers=self.visualizer.layers(),
            parent=self.iface.mainWindow(),
        )
        if dlg.exec_() != QDialog.Accepted:
            return
        plan = dlg.import_plan()
        source_name = dlg.source_layer().name()

        area = self.energy_system.instance[0].area
        assets = []
        for record in plan.records:
            asset = esdl_model.create_asset_with_geom(
                plan.class_name, record.name, record.esdl_geom, asset_id=record.asset_id
            )
            esdl_model.apply_typed_attributes(asset, record.attrs)
            esdl_model.add_default_ports(asset)
            esdl_model.attach_to_area(asset, area)
            assets.append(asset)

        layer = self.visualizer.add_assets_to_layer(assets, area.name or "")
        self._connect_layer_log_signals(layer)

        msg = f"Added {_count(len(assets), plan.class_name + ' asset')} from layer '{source_name}'"
        if plan.skipped:
            msg += f", {len(plan.skipped)} skipped"
        if plan.warning_count:
            msg += f", {_count(plan.warning_count, 'warning')}"
        self._log_change(msg)
        self.iface.messageBar().pushMessage(
            "ESDL", msg, level=1 if plan.skipped or plan.warning_count else 0, duration=10
        )

    # ------------------------------------------------------------------
    # Edit-asset flow
    # ------------------------------------------------------------------

    def _start_edit_asset(self):
        """Activate the single-click map tool for selecting an asset to edit."""
        tool = AssetPickerMapTool(self.iface.mapCanvas(), self.visualizer)
        tool.asset_selected.connect(self._on_asset_selected_for_edit)
        self._active_map_tool = tool
        self._set_map_tool(tool, "edit_asset")
        self.iface.messageBar().pushMessage(
            "ESDL",
            "Click an asset on the map to open it in the ESDL Browser. Right-click cancels.",
            level=0,
            duration=8,
        )

    def _on_asset_selected_for_edit(self, asset_id: str):
        """Open the ESDL Browser navigated directly to the selected asset."""
        asset = self.visualizer.get_asset_by_id(asset_id)
        if asset is None:
            return
        dlg = EsdlBrowserDialog(
            self.energy_system,
            initial_obj=asset,
            parent=self.iface.mainWindow(),
        )
        dlg.exec_()
        for change in dlg.changes:
            self._log_change(change)
        self.visualizer.refresh_layers()

    # ------------------------------------------------------------------
    # Move-asset flow
    # ------------------------------------------------------------------

    def _start_move_asset(self):
        """Activate the single-click map tool for selecting an asset to move."""
        tool = AssetPickerMapTool(self.iface.mapCanvas(), self.visualizer)
        tool.asset_selected.connect(self._on_asset_selected_for_move)
        self._active_map_tool = tool
        self._set_map_tool(tool, "move_asset")
        self.iface.messageBar().pushMessage(
            "ESDL",
            "Hover to highlight an asset, click it to move it. Esc or right-click cancels.",
            level=0,
            duration=8,
        )

    def _on_asset_selected_for_move(self, asset_id: str):
        """
        Put the picked asset's layer in edit mode and hand over to QGIS's
        built-in Vertex Tool (or Move Feature). Geometry edits are synced to
        the model live via _on_layer_geometry_changed; the edit session is
        committed when the user leaves these tools (see _finish_move_session).
        """
        self._finish_move_session()
        layer, fid = self.visualizer.find_feature_for_asset(asset_id)
        asset = self.visualizer.get_asset_by_id(asset_id)
        if layer is None or fid is None or asset is None:
            return
        if not layer.isEditable() and not layer.startEditing():
            self.iface.messageBar().pushMessage(
                "ESDL", f"Layer '{layer.name()}' cannot be edited.", level=2
            )
            return

        asset_name = getattr(asset, "name", None) or asset_id
        self.iface.setActiveLayer(layer)
        layer.selectByIds([fid])
        self._move_session = {
            "layer": layer,
            "asset_name": asset_name,
            "tools": set(),
            "msg_item": None,
            "cancel_filter": None,
        }
        self._activate_move_tool(whole_asset=False)
        if self._toolbar is not None:
            # The picker tool just handed over to QGIS's editing tool; keep
            # Move Asset highlighted for the whole move session.
            self._toolbar.action("move_asset").setChecked(True)
        canvas = self.iface.mapCanvas()
        canvas.mapToolSet.connect(self._on_map_tool_set_during_move)
        # Esc / right-click are intercepted before QGIS's tools see them.
        cancel_filter = CanvasCancelFilter(canvas)
        cancel_filter.cancel_requested.connect(lambda: self._finish_move_session(revert=True))
        canvas.installEventFilter(cancel_filter)
        canvas.viewport().installEventFilter(cancel_filter)
        self._move_session["cancel_filter"] = cancel_filter
        self._move_session["msg_item"] = self._push_move_message()

    def _move_tool_actions(self):
        return (self.iface.actionVertexToolActiveLayer(), self.iface.actionMoveFeature())

    def _activate_move_tool(self, whole_asset: bool):
        """Switch between QGIS's Vertex Tool and Move Feature tool."""
        if self._move_session is None:
            return
        vertex_action, move_action = self._move_tool_actions()
        self._switching_move_tool = True
        try:
            (move_action if whole_asset else vertex_action).trigger()
        finally:
            self._switching_move_tool = False
        tool = self.iface.mapCanvas().mapTool()
        if tool is not None:
            self._move_session["tools"].add(tool)

    def _push_move_message(self):
        """Show a message bar with tool-switch and Done buttons for the move session."""
        bar = self.iface.messageBar()
        widget = bar.createMessage(
            "ESDL",
            "Drag a vertex to move it, or switch to "
            "'Move whole asset'. Esc or right-click cancels.",
        )
        buttons = (
            ("Vertex tool", lambda: self._activate_move_tool(whole_asset=False)),
            ("Move whole asset", lambda: self._activate_move_tool(whole_asset=True)),
            ("Done", self._finish_move_session),
            ("Cancel", lambda: self._finish_move_session(revert=True)),
        )
        for label, slot in buttons:
            btn = QPushButton(label)
            btn.clicked.connect(lambda _checked=False, fn=slot: fn())
            widget.layout().addWidget(btn)
        return bar.pushWidget(widget, Qgis.Info)

    def _on_map_tool_set_during_move(self, new_tool, _old_tool=None):
        """End the move session as soon as the user switches to an unrelated tool."""
        if self._switching_move_tool or self._move_session is None:
            return
        if new_tool is not None:
            if new_tool in self._move_session["tools"]:
                return
            if new_tool.action() in self._move_tool_actions():
                self._move_session["tools"].add(new_tool)
                return
        self._finish_move_session()

    def _finish_move_session(self, revert: bool = False):
        """
        End the move session: restore the Pan tool, then commit the edits
        (or roll them back when *revert* is True) and clear the selection.
        """
        session = self._move_session
        if session is None:
            return
        self._move_session = None
        canvas = self.iface.mapCanvas()
        try:
            canvas.mapToolSet.disconnect(self._on_map_tool_set_during_move)
        except TypeError:
            pass
        cancel_filter = session["cancel_filter"]
        if cancel_filter is not None and not sip.isdeleted(cancel_filter):
            canvas.removeEventFilter(cancel_filter)
            canvas.viewport().removeEventFilter(cancel_filter)
            cancel_filter.deleteLater()

        # Leave QGIS's editing tool first so an in-progress drag is dropped
        # before the edit buffer is committed or rolled back.
        if canvas.mapTool() in session["tools"]:
            self.iface.actionPan().trigger()
        if self._toolbar is not None:
            # Unless the user re-clicked Move Asset, which just started a new picker.
            current = canvas.mapTool()
            move_action = self._toolbar.action("move_asset")
            if current is None or current.action() is not move_action:
                move_action.setChecked(False)

        layer = session["layer"]
        if not sip.isdeleted(layer):
            # Roll-back re-emits geometryChanged, which restores the model too.
            # Saved edits are logged by the layer's committed* signals.
            if revert:
                if layer.isEditable():
                    layer.rollBack()
            elif layer.isEditable() and not layer.commitChanges():
                errors = "; ".join(layer.commitErrors())
                layer.rollBack()
                self._log_change(f"Move of '{session['asset_name']}' reverted: {errors}")
            layer.removeSelection()

        msg_item = session["msg_item"]
        if msg_item is not None and not sip.isdeleted(msg_item):
            self.iface.messageBar().popWidget(msg_item)

    # ------------------------------------------------------------------
    # Delete-asset flow
    # ------------------------------------------------------------------

    def _start_delete_asset(self):
        """Activate the single-click map tool for selecting an asset to delete."""
        tool = AssetPickerMapTool(self.iface.mapCanvas(), self.visualizer)
        tool.asset_selected.connect(self._on_asset_selected_for_delete)
        self._active_map_tool = tool
        self._set_map_tool(tool, "delete_asset")
        self.iface.messageBar().pushMessage(
            "ESDL",
            "Click an asset on the map to delete it. Right-click cancels.",
            level=0,
            duration=8,
        )

    def _on_asset_selected_for_delete(self, asset_id: str):
        """Confirm and delete the selected asset from the model."""
        asset = self.visualizer.get_asset_by_id(asset_id)
        if asset is None:
            return
        asset_name = getattr(asset, "name", None) or asset_id
        reply = QMessageBox.question(
            self.iface.mainWindow(),
            "Delete asset",
            f"Delete '{asset_name}' ({type(asset).__name__})?",
            QMessageBox.Yes | QMessageBox.No,
        )
        if reply != QMessageBox.Yes:
            return
        esdl_model.detach_asset(asset)
        self.visualizer.refresh_layers()
        self._log_deleted_assets([asset])

    # ------------------------------------------------------------------
    # Add-connection flow
    # ------------------------------------------------------------------

    def _start_connect(self):
        """Activate the two-click rubber-band tool for connecting asset ports."""
        tool = ConnectAssetsMapTool(self.iface.mapCanvas(), self.visualizer)
        tool.assets_selected.connect(self._on_assets_selected)
        self._active_map_tool = tool
        self._set_map_tool(tool, "add_connection")
        self.iface.messageBar().pushMessage(
            "ESDL",
            "Click the source asset, then the target asset. Right-click undoes the "
            "source pick (or cancels if none is picked); Esc cancels.",
            level=0,
            duration=8,
        )

    def _on_assets_selected(self, source_id: str, target_id: str):
        """Open the ConnectPortsDialog and wire the chosen ports."""
        src = self.visualizer.get_asset_by_id(source_id)
        tgt = self.visualizer.get_asset_by_id(target_id)
        if src is None or tgt is None:
            return

        dlg = ConnectPortsDialog(src, tgt, parent=self.iface.mainWindow())
        if dlg.exec_() != QDialog.Accepted:
            return

        out_port, in_port = dlg.get_selected_ports()
        if out_port is None or in_port is None:
            return

        out_asset = dlg.get_out_asset()
        in_asset = tgt if out_asset is src else src

        esdl_model.connect_ports(out_port, in_port)
        self.visualizer.add_connection_to_layer(out_asset, in_asset)

        out_name = getattr(out_asset, "name", None) or type(out_asset).__name__
        in_name = getattr(in_asset, "name", None) or type(in_asset).__name__
        self._log_change(f"Connected '{out_name}' \u2194 '{in_name}'")

    # ------------------------------------------------------------------
    # Delete-connection flow
    # ------------------------------------------------------------------

    def _start_disconnect(self):
        """Activate the single-click map tool for selecting an asset to disconnect."""
        tool = AssetPickerMapTool(self.iface.mapCanvas(), self.visualizer)
        tool.asset_selected.connect(self._on_asset_selected_for_disconnect)
        self._active_map_tool = tool
        self._set_map_tool(tool, "delete_connection")
        self.iface.messageBar().pushMessage(
            "ESDL",
            "Click an asset on the map to remove one of its connections. Right-click cancels.",
            level=0,
            duration=8,
        )

    def _on_asset_selected_for_disconnect(self, asset_id: str):
        """Open DisconnectDialog and remove the chosen connection."""
        asset = self.visualizer.get_asset_by_id(asset_id)
        if asset is None:
            return

        dlg = DisconnectDialog(asset, parent=self.iface.mainWindow())
        if dlg.exec_() != QDialog.Accepted:
            return

        out_port, in_port = dlg.get_selected_connection()
        if out_port is None or in_port is None:
            return

        out_asset, in_asset = dlg.get_connection_assets()
        esdl_model.disconnect_ports(out_port, in_port)
        self.visualizer.refresh_layers()

        out_name = getattr(out_asset, "name", None) or (
            type(out_asset).__name__ if out_asset else "?"
        )
        in_name = getattr(in_asset, "name", None) or (type(in_asset).__name__ if in_asset else "?")
        self._log_change(f"Disconnected '{out_name}' \u2194 '{in_name}'")

    # ------------------------------------------------------------------
    # Browse-ESDL flow
    # ------------------------------------------------------------------

    def _start_browse_esdl(self):
        """Open the ESDL Browser dialog, log user changes, and refresh layers."""
        self._finish_move_session()
        dlg = EsdlBrowserDialog(self.energy_system, parent=self.iface.mainWindow())
        dlg.exec_()
        # dlg.changes reflects edits already flushed to the model (attribute
        # edits are flushed on navigation; containment/xref edits apply
        # immediately) — logged regardless of Accept/Cancel for that reason.
        for change in dlg.changes:
            self._log_change(change)
        self.visualizer.refresh_layers()

    # ------------------------------------------------------------------
    # Table Editor flow
    # ------------------------------------------------------------------

    def _start_table_editor(self):
        """Open the Table Editor dialog, log on accept, and refresh layers."""
        self._finish_move_session()
        dlg = TableEditorDialog(self.energy_system, parent=self.iface.mainWindow())
        if dlg.exec_() == QDialog.Accepted:
            self._log_change("Edited asset(s) via Table Editor")
        self.visualizer.refresh_layers()
