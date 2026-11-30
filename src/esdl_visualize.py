"""
Converts a pyESDL EnergySystem into QGIS in-memory vector layers and
provides sync-back so edits can be serialised back to an .esdl file.
"""

import logging
from collections import namedtuple

from qgis.core import (
    Qgis,
    QgsVectorLayer,
    QgsFeature,
    QgsGeometry,
    QgsPointXY,
    QgsField,
    QgsProject,
    QgsRectangle,
    QgsExpression,
    QgsFeatureRequest,
    QgsLineSymbol,
    QgsMarkerSymbol,
    QgsMarkerLineSymbolLayer,
    QgsSimpleMarkerSymbolLayer,
    QgsRasterMarkerSymbolLayer,
    QgsPalLayerSettings,
    QgsTextFormat,
    QgsVectorLayerSimpleLabeling,
    QgsWkbTypes,
)
from qgis.PyQt.QtCore import QVariant, Qt
from qgis.PyQt.QtGui import QColor, QFont
from qgis.PyQt import sip
from pathlib import Path

from esdl import esdl

from .esdl_ecore import (
    coerce_attr_value,
    describe_asset_attributes,
    is_empty_value,
    set_eattribute_from_value,
)
from .esdl_model import iter_port_connections

logger = logging.getLogger(__name__)

# Fields that are part of every QGIS asset layer but are NOT necessarily ESDL EAttributes.
_STANDARD_FIELD_NAMES = ("id", "name", "esdl_class", "area_name")
_STANDARD_FIELDS = frozenset(_STANDARD_FIELD_NAMES)

# ---------------------------------------------------------------------------
#### Config ####
# ---------------------------------------------------------------------------

# Directory that holds optional per-class PNG icons (e.g. HeatingDemand.png).
# Icons are local-only for now; fetching them from an online repository is not implemented yet.
_ICONS_DIR = Path(__file__).parent / "icons"

# Capability base-class names (from the ESDL meta-model) mapped to the fill
# colour used for the circle background.
_CAPABILITY_COLORS = {
    "Consumer": "#649dc9",  # hsl(206, 48%, 59%)
    "Producer": "#92a800",  # hsl(68, 100%, 33%)
    "Storage": "#cd1326",  # hsl(354, 83%, 44%)
    "Transport": "#ffcc00",  # hsl(48, 100%, 50%)
    "Conversion": "#b573ba",  # hsl(296, 34%, 59%)
}

# Circle fill colour used as exception when capability can't be determined.
_UNKNOWN_CAPABILITY_COLOR = "lightgray"

_CONNECTION_LINE_WIDTH = "0.6"

# Hit-test priority when a click touches several assets (lower wins):
# points are drawn on top of lines, lines on top of polygons.
_PICK_PRIORITY = {
    Qgis.GeometryType.Point: 0,
    Qgis.GeometryType.Line: 1,
    Qgis.GeometryType.Polygon: 2,
}

# Marker sizes (mm) for the capability circle and its overlaid PNG icon.
_CIRCLE_SIZE = 8.0
_ICON_SIZE = 5.0

# Do not apply circular background for Joint asset.
_ICON_HAS_OWN_BACKGROUND = {"Joint"}
_SMALL_ICON_SIZE = 2.0

# Font size (mm) for the capital-letter abbreviation.
_LABEL_FONT_SIZE = 3.0

# Default line colours for specific transport asset classes;
_LINE_COLORS = {
    "ElectricityCable": "#ff9090",
    "Pipe": "#5C534A",
}

# ---------------------------------------------------------------------------


def _class_abbreviation(class_name: str) -> str:
    """
    Short abbreviation built from the capital letters in *class_name*, used
    as a fallback label when no PNG icon exists for the class, e.g. PowerToX -> PTX.
    """
    letters = "".join(ch for ch in class_name if ch.isupper())
    return letters or class_name[:3].upper()


def _apply_abbreviation_label(layer, class_name: str) -> None:
    """
    Show *class_name*'s capital-letter abbreviation centred on every point feature.
    Used in place of a PNG icon when none is available. Silently does
    nothing if labelling can't be configured (e.g. API differences across
    QGIS versions).
    """
    try:
        text = _class_abbreviation(class_name)

        settings = QgsPalLayerSettings()
        settings.fieldName = f"'{text}'"
        settings.isExpression = True
        settings.placement = Qgis.LabelPlacement.OverPoint

        font = QFont("Arial")

        text_format = QgsTextFormat()
        text_format.setFont(font)
        text_format.setSizeUnit(Qgis.RenderUnit.Millimeters)
        text_format.setSize(_LABEL_FONT_SIZE)
        text_format.setColor(QColor("black"))

        settings.setFormat(text_format)
        layer.setLabeling(QgsVectorLayerSimpleLabeling(settings))
        layer.setLabelsEnabled(True)
    except Exception as exc:
        # leave layer without a text label
        logger.debug("Could not label layer %r with class %r: %s", layer, class_name, exc)


def _get_asset_capability(asset) -> "str | None":
    """
    Return the ESDL capability name (Producer, Consumer, Storage, Transport,
    or Conversion) for *asset* by walking its class hierarchy.
    Returns None if no capability base class is found.
    """
    if asset is None:
        return None
    class_names = {klass.__name__ for klass in type(asset).__mro__}
    for capability in _CAPABILITY_COLORS:
        if capability in class_names:
            return capability
    return None


def _apply_point_icon(layer, class_name: str, asset=None) -> None:
    """
    Build a MapEditor-style point symbol: a circle filled with the colour of
    the asset's ESDL capability (Producer/Conversion/Transport/Consumer/
    Storage). The class's PNG icon (src/icons/{class_name}.png) is layered on
    top when available; otherwise the class's capital-letter abbreviation is shown
    as a text label instead. Falls back to an uncoloured circle when the
    capability can't be determined.
    """
    capability_color = _CAPABILITY_COLORS.get(_get_asset_capability(asset))
    icon_path = _ICONS_DIR / f"{class_name}.png"
    has_icon = icon_path.exists()

    try:
        sym = QgsMarkerSymbol()

        if has_icon and class_name in _ICON_HAS_OWN_BACKGROUND:
            raster = QgsRasterMarkerSymbolLayer(str(icon_path))
            raster.setSize(_SMALL_ICON_SIZE)
            sym.changeSymbolLayer(0, raster)
        else:
            circle = QgsSimpleMarkerSymbolLayer()
            circle.setShape(Qgis.MarkerShape.Circle)
            circle.setSize(_CIRCLE_SIZE)
            circle.setColor(QColor(capability_color or _UNKNOWN_CAPABILITY_COLOR))
            circle.setStrokeColor(QColor("black"))
            circle.setStrokeWidth(0.2)
            sym.changeSymbolLayer(0, circle)

            if has_icon:
                raster = QgsRasterMarkerSymbolLayer(str(icon_path))
                raster.setSize(_ICON_SIZE)
                sym.appendSymbolLayer(raster)

        layer.renderer().setSymbol(sym)
    except Exception as exc:
        # leave default symbol intact
        logger.debug("Could not apply point icon for class %r: %s", class_name, exc)

    if not has_icon:
        _apply_abbreviation_label(layer, class_name)


def _apply_line_color(layer, class_name: str) -> None:
    """
    Set *layer*'s line symbol colour to the value in _LINE_COLORS for
    *class_name*, if one is defined. Leaves the QGIS-assigned default colour
    untouched for classes not in that mapping.
    """
    color = _LINE_COLORS.get(class_name)
    if color is None:
        return
    try:
        layer.renderer().symbol().setColor(QColor(color))
    except Exception as exc:
        # leave default symbol colour intact
        logger.debug("Could not apply line colour for class %r: %s", class_name, exc)


def _apply_directional_symbol(layer) -> None:
    """
    Append a midpoint arrowhead marker to a LineString layer so the draw
    direction (A → B) is visible on the map.  The arrow inherits the colour
    of the base line symbol and rotates automatically along the line bearing.
    """
    arrow = QgsSimpleMarkerSymbolLayer()
    arrow.setShape(Qgis.MarkerShape.ArrowHeadFilled)
    arrow.setSize(4.5)
    # Inherit the colour from the existing base line symbol
    base_color = layer.renderer().symbol().color()
    arrow.setColor(base_color)
    arrow.setStrokeStyle(Qt.PenStyle.NoPen)  # no border on arrowhead fill

    marker_sym = QgsMarkerSymbol()
    marker_sym.changeSymbolLayer(0, arrow)

    marker_line = QgsMarkerLineSymbolLayer()
    marker_line.setPlacement(Qgis.MarkerLinePlacement.CentralPoint)
    marker_line.setSubSymbol(marker_sym)

    layer.renderer().symbol().appendSymbolLayer(marker_line)


# ---------------------------------------------------------------------------
# ESDL EAttribute introspection
# ---------------------------------------------------------------------------


def _get_esdl_attr_fields(asset):
    """
    Build QGIS field descriptors from the asset's ESDL EAttributes
    (discovered via esdl_ecore.describe_asset_attributes), excluding the
    standard layer fields.

    Returns list of (field_name, QVariant_type, default, enum_options_or_None).
    enum_options_or_None is a list of string literal names for EEnum fields,
    or None for plain scalar fields.
    """
    result = []
    for desc in describe_asset_attributes(asset, exclude=_STANDARD_FIELDS):
        if desc.is_enum:
            qtype = QVariant.String
        elif isinstance(desc.value, bool):
            qtype = QVariant.String
        elif isinstance(desc.value, int):
            qtype = QVariant.Int
        elif isinstance(desc.value, float):
            qtype = QVariant.Double
        else:
            qtype = QVariant.String
        default = coerce_attr_value(desc.value, desc.is_enum)
        result.append((desc.name, qtype, default, desc.enum_options))
    return result


def _attr_cell_value(value):
    """Format an ESDL attribute value for an asset-layer cell (see _get_esdl_attr_fields)."""
    if isinstance(value, bool):
        return str(value).lower()
    if isinstance(value, (int, float)):
        return value
    if value is not None and not isinstance(value, str) and hasattr(value, "__iter__"):
        # many-valued attribute, e.g. Building.type -> "RESIDENTIAL, OFFICE"
        return ", ".join(getattr(item, "name", str(item)) for item in value)
    return str(value) if value is not None else ""


def _asset_cell_value(asset, field_name: str):
    """The value an asset-layer cell for *field_name* shows for *asset*, per the model."""
    if field_name == "id":
        return asset.id
    if field_name == "name":
        return asset.name or ""
    if field_name == "esdl_class":
        return type(asset).__name__
    if field_name == "area_name":
        return getattr(asset.eContainer(), "name", None) or ""
    return _attr_cell_value(getattr(asset, field_name, None))


# Result of ESDLVisualizer.apply_attribute_edits for one edited cell. *error* is
# None when the value was accepted; *value* is what the cell shows afterwards.
AttributeEdit = namedtuple("AttributeEdit", ["fid", "asset", "field", "raw", "error", "value"])

# Layer fields that mirror the model and cannot be edited in QGIS.
_READ_ONLY_FIELDS = frozenset({"id", "esdl_class", "area_name"})


def _apply_cell_to_asset(asset, field_name: str, raw):
    """
    Set the attribute of *asset* that the layer field *field_name* shows to the
    cell value *raw*. Returns None on success, or why it was rejected (the
    asset is then unchanged).
    """
    if field_name in _READ_ONLY_FIELDS:
        return f"'{field_name}' is read-only"
    try:
        set_eattribute_from_value(asset, field_name, raw)
    except ValueError as exc:
        return str(exc)
    return None


def _cells_equal(a, b) -> bool:
    """True if two layer cell values say the same; NULL and "" are the same empty cell."""
    if is_empty_value(a) and is_empty_value(b):
        return True
    return a == b


def _cell_matches_model(raw, asset, field_name: str) -> bool:
    """True if the cell value *raw* already says what the model holds for *asset*."""
    return _cells_equal(raw, _asset_cell_value(asset, field_name))


def _asset_feature(fields, asset, class_name: str, area_name: str, extra_names):
    """
    Build the asset-layer QgsFeature for *asset*: the standard fields
    followed by the ESDL attributes in *extra_names*. Returns None if the
    asset's geometry cannot be shown in QGIS.
    """
    geom = _to_qgs_geom(asset.geometry)
    if geom is None:
        return None
    f = QgsFeature(fields)
    f.setGeometry(geom)
    f.setAttributes(
        [
            asset.id,
            asset.name or "",
            class_name,
            area_name,
            *(_attr_cell_value(getattr(asset, name, None)) for name in extra_names),
        ]
    )
    return f


# ---------------------------------------------------------------------------
# Geometry helpers (duck-typed — no direct import of esdl.esdl classes)
# ---------------------------------------------------------------------------


def _geom_type_name(g) -> str:
    """Return 'Point', 'Line', 'Polygon', 'WKT', or '' for unknown."""
    name = type(g).__name__
    if name == "Point":
        return "Point"
    if name == "Line":
        return "Line"
    if name in ("Polygon", "MultiPolygon"):
        return "Polygon"
    if name == "WKT":
        return "WKT"
    return ""


def _to_qgs_geom(geometry):
    """Convert a pyESDL geometry to a QgsGeometry, or None if unsupported."""
    if geometry is None:
        return None
    kind = _geom_type_name(geometry)
    if kind == "Point":
        return QgsGeometry.fromPointXY(QgsPointXY(geometry.lon, geometry.lat))
    if kind == "Line":
        pts = [QgsPointXY(p.lon, p.lat) for p in geometry.point]
        return QgsGeometry.fromPolylineXY(pts) if len(pts) >= 2 else None
    if kind == "Polygon":
        ring = [QgsPointXY(p.lon, p.lat) for p in geometry.exterior.point]
        return QgsGeometry.fromPolygonXY([ring]) if len(ring) >= 3 else None
    if kind == "WKT":
        return QgsGeometry.fromWkt(geometry.value)
    return None


def _closest_endpoint_on_geom(geometry, to_point: "QgsPointXY") -> "QgsPointXY | None":
    """
    Return the connection anchor point on *geometry* nearest to *to_point*.
    Point geometries return themselves. Line geometries only ever snap to
    one of their two ends (In/Out) \u2014 never a mid-line turn vertex, since a
    turn isn't a real port location. Polygon/WKT fall back to a single
    representative point (first exterior vertex / centroid).
    """
    if geometry is None or to_point is None:
        return None
    kind = _geom_type_name(geometry)
    if kind == "Point":
        return QgsPointXY(geometry.lon, geometry.lat)
    if kind == "Line":
        try:
            pts = list(geometry.point)
        except Exception:
            pts = []
        if not pts:
            return None
        first = QgsPointXY(pts[0].lon, pts[0].lat)
        last = QgsPointXY(pts[-1].lon, pts[-1].lat)
        return first if first.distance(to_point) <= last.distance(to_point) else last
    if kind == "Polygon":
        try:
            pt = geometry.exterior.point[0]
            return QgsPointXY(pt.lon, pt.lat)
        except Exception as exc:
            logger.debug("Could not read polygon exterior point: %s", exc)
    qgs = _to_qgs_geom(geometry)
    if qgs is None or qgs.isEmpty():
        return None
    c = qgs.centroid()
    if c is None or c.isEmpty():
        return None
    return c.asPoint()


def _geom_endpoint(geometry, use_last: bool = False):
    """
    Return (lon, lat) for a connection endpoint on a pyESDL geometry:
    - Point  : lon/lat directly.
    - Line   : first point when use_last=False, last point when use_last=True.
    - Polygon: first exterior point.
    - WKT    : centroid of the parsed geometry.
    Returns (None, None) if the geometry cannot be resolved.
    """
    if geometry is None:
        return None, None
    kind = _geom_type_name(geometry)
    if kind == "Point":
        return geometry.lon, geometry.lat
    if kind == "Line":
        try:
            pts = list(geometry.point)
            if pts:
                p = pts[-1] if use_last else pts[0]
                return p.lon, p.lat
        except Exception as exc:
            logger.debug("Could not read line endpoint: %s", exc)
    if kind == "Polygon":
        try:
            pts = list(geometry.exterior.point)
            if pts:
                return pts[0].lon, pts[0].lat
        except Exception as exc:
            logger.debug("Could not read polygon exterior point: %s", exc)
    if kind == "WKT":
        qgs = _to_qgs_geom(geometry)
        if qgs and not qgs.isEmpty():
            c = qgs.centroid()
            if c and not c.isEmpty():
                pt = c.asPoint()
                return pt.x(), pt.y()
    return None, None


def _qgs_geom_type_string(geometry) -> str:
    """Map pyESDL geometry to QGIS layer type string."""
    kind = _geom_type_name(geometry)
    return {
        "Point": "Point",
        "Line": "LineString",
        "Polygon": "Polygon",
        "WKT": "Point",
    }.get(kind, "")


def qgs_geom_to_esdl(qgs_geom, geom_hint: str):
    """
    Convert a QgsGeometry to the matching pyESDL geometry object.

    geom_hint: 'Point', 'Line', or 'Polygon'.
    Returns None if conversion fails or the geometry is too small to be valid.
    """
    try:
        if geom_hint == "Point":
            pt = qgs_geom.asPoint()
            return esdl.Point(lat=pt.y(), lon=pt.x())
        if geom_hint == "Line":
            line = esdl.Line()
            for pt in qgs_geom.asPolyline():
                line.point.append(esdl.Point(lat=pt.y(), lon=pt.x()))
            return line if len(line.point) >= 2 else None
        if geom_hint == "Polygon":
            poly = esdl.Polygon()
            exterior = esdl.SubPolygon()
            for pt in qgs_geom.asPolygon()[0]:
                exterior.point.append(esdl.Point(lat=pt.y(), lon=pt.x()))
            poly.exterior = exterior
            return poly if len(exterior.point) >= 3 else None
    except Exception as exc:
        logger.debug("Could not convert QGIS geometry to ESDL %r: %s", geom_hint, exc)
    return None


def _write_esdl_points(esdl_points, qgs_points) -> None:
    """
    Overwrite a pyESDL Point list in place with *qgs_points*. Existing Point
    objects are reused; the list is grown or shrunk when vertices were
    added or removed.
    """
    for i, pt in enumerate(qgs_points):
        if i < len(esdl_points):
            esdl_points[i].lon = pt.x()
            esdl_points[i].lat = pt.y()
        else:
            esdl_points.append(esdl.Point(lat=pt.y(), lon=pt.x()))
    while len(esdl_points) > len(qgs_points):
        esdl_points.remove(esdl_points[-1])


def apply_qgs_geom_to_esdl(geometry, qgs_geom) -> bool:
    """
    Write an edited QgsGeometry (EPSG:4326) back into an existing pyESDL
    *geometry* object in place. Returns True on success.

    Polygon: only the exterior ring is updated, because interior rings are
    not rendered in QGIS and therefore cannot be edited there.
    """
    if geometry is None or qgs_geom is None or qgs_geom.isEmpty():
        return False
    kind = _geom_type_name(geometry)
    try:
        if kind == "Point":
            pt = qgs_geom.asPoint()
            geometry.lon = pt.x()
            geometry.lat = pt.y()
            return True
        if kind == "Line":
            pts = qgs_geom.asPolyline()
            if len(pts) < 2:
                return False
            _write_esdl_points(geometry.point, pts)
            return True
        if kind == "Polygon" and type(geometry).__name__ == "Polygon":
            rings = qgs_geom.asPolygon()
            if not rings or len(rings[0]) < 3:
                return False
            ring = list(rings[0])
            old = list(geometry.exterior.point)
            # QGIS always closes rings; keep the ESDL ring open if it was open.
            was_closed = len(old) > 1 and (old[0].lat, old[0].lon) == (old[-1].lat, old[-1].lon)
            if not was_closed and len(ring) > 1 and ring[0] == ring[-1]:
                ring = ring[:-1]
            _write_esdl_points(geometry.exterior.point, ring)
            return True
        if kind == "WKT":
            geometry.value = qgs_geom.asWkt()
            return True
    except Exception as exc:
        logger.debug("Could not write QGIS geometry back to ESDL %r: %s", kind, exc)
    return False


# ---------------------------------------------------------------------------
# Asset tree walker
# ---------------------------------------------------------------------------


def _collect_assets(area, out_by_class: dict, out_areas: list, area_name=""):
    """Recursively collect assets and area geometries."""
    if area.geometry is not None and _geom_type_name(area.geometry) == "Polygon":
        out_areas.append({"area": area, "parent": area_name})

    for asset in area.asset:
        class_name = type(asset).__name__
        out_by_class.setdefault(class_name, []).append(
            {"asset": asset, "area_name": area.name or ""}
        )

    for sub in area.area:
        _collect_assets(sub, out_by_class, out_areas, area.name or "")


def _collect_connections(assets_by_class: dict) -> list:
    """
    Build QGIS-ready connection records — with geometry endpoints attached —
    from every InPort -> OutPort link discovered by
    esdl_model.iter_port_connections().

    Returns a list of dicts with keys:
        in_port_id, in_asset_id, out_port_id, out_asset_id,
        from_lon, from_lat, to_lon, to_lat

    Endpoint selection convention:
    - InPort's asset  (from side): first point for Line, lon/lat for Point.
    - OutPort's asset (to side):   last  point for Line, lon/lat for Point.
    In properly-constructed ESDLs pipe endpoints coincide with connected
    asset positions, so connection lines are near-zero-length dashes that
    record topology without adding visual clutter.
    """
    result = []
    for in_port, in_asset, out_port, out_asset in iter_port_connections(assets_by_class):
        from_lon, from_lat = _geom_endpoint(getattr(in_asset, "geometry", None), use_last=False)
        to_lon, to_lat = _geom_endpoint(getattr(out_asset, "geometry", None), use_last=True)
        if None in (from_lon, from_lat, to_lon, to_lat):
            continue
        result.append(
            {
                "in_port_id": getattr(in_port, "id", ""),
                "in_asset_id": getattr(in_asset, "id", ""),
                "out_port_id": getattr(out_port, "id", ""),
                "out_asset_id": getattr(out_asset, "id", ""),
                "from_lon": from_lon,
                "from_lat": from_lat,
                "to_lon": to_lon,
                "to_lat": to_lat,
            }
        )
    return result


# ---------------------------------------------------------------------------
# Main class
# ---------------------------------------------------------------------------


class ESDLVisualizer:
    """
    Creates QGIS memory layers from a loaded EnergySystem and can sync
    user edits back into the in-memory ESDL object for re-serialisation.

    Usage:
        viz = ESDLVisualizer(esh, energy_system)
        viz.create_and_add_layers()
        # ... user edits layers in QGIS ...
        xml = viz.to_xml()   # serialise back to a .esdl file
    """

    def __init__(self, esh, energy_system):
        self._esh = esh
        self._es = energy_system
        self._layers = {}  # class_name -> QgsVectorLayer
        self._asset_by_id = {}  # asset.id -> pyESDL asset object
        self._extra_fields = {}  # class_name -> [field_name, ...]
        self._group = None  # QgsLayerTreeGroup created by create_and_add_layers

    # ------------------------------------------------------------------
    # Build layers
    # ------------------------------------------------------------------

    def create_and_add_layers(self):
        """Walk the ESDL tree, build memory layers, and add to QgsProject."""
        assets_by_class = {}
        area_list = []

        root_area = self._es.instance[0].area
        _collect_assets(root_area, assets_by_class, area_list)

        group_name = self._es.name or "ESDL"
        root = QgsProject.instance().layerTreeRoot()
        group = root.insertGroup(0, group_name)
        self._group = group

        # One layer per asset class
        for class_name, entries in assets_by_class.items():
            layer = self._build_asset_layer(class_name, entries)
            if layer is not None:
                self._layers[class_name] = layer
                QgsProject.instance().addMapLayer(layer, False)
                self._insert_layer_ordered(group, layer)

        # Optional area layer
        if area_list:
            area_layer = self._build_area_layer(area_list)
            if area_layer is not None:
                self._layers["_areas"] = area_layer
                QgsProject.instance().addMapLayer(area_layer, False)
                self._insert_layer_ordered(group, area_layer)

        # Connections layer — built from OutPort.connectedTo references.
        # Display-only in this version: existing connections are rendered,
        # but there is no UI yet to add or remove them.
        conn_list = _collect_connections(assets_by_class)
        if conn_list:
            conn_layer = self._build_connections_layer(conn_list)
            if conn_layer is not None:
                self._layers["_connections"] = conn_layer
                QgsProject.instance().addMapLayer(conn_layer, False)
                self._insert_layer_ordered(group, conn_layer)

        return list(self._layers.values())

    def _layer_draw_rank(self, layer) -> int:
        """Lower rank = higher in the layer tree = drawn on top."""
        if layer is self._layers.get("_areas"):
            return 3
        geom_type = layer.geometryType() if isinstance(layer, QgsVectorLayer) else None
        if geom_type == QgsWkbTypes.PointGeometry:
            return 0
        if geom_type == QgsWkbTypes.PolygonGeometry:
            return 1
        if geom_type == QgsWkbTypes.LineGeometry:
            return 2
        return 1

    def _layer_parent(self):
        """
        Layer-tree node new layers go into: the group created by
        create_and_add_layers (tracked by reference, so renaming the energy
        system doesn't break it), or the root if that group was removed.
        """
        if self._group is not None and not sip.isdeleted(self._group):
            return self._group
        return QgsProject.instance().layerTreeRoot()

    def _insert_layer_ordered(self, parent, layer) -> None:
        """
        Insert *layer* into *parent* (layer-tree group or root) so that point
        layers sit above polygon assets, which sit above line layers (pipes,
        cables, connections), with the Areas background layer at the bottom.
        """
        rank = self._layer_draw_rank(layer)
        index = len(parent.children())
        for i, child in enumerate(parent.children()):
            child_layer = child.layer() if hasattr(child, "layer") else None
            if child_layer is not None and self._layer_draw_rank(child_layer) > rank:
                index = i
                break
        parent.insertLayer(index, layer)

    def _build_asset_layer(self, class_name: str, entries: list):
        # Find first usable geometry to determine layer type
        geom_type_str = ""
        for e in entries:
            geom_type_str = _qgs_geom_type_string(e["asset"].geometry)
            if geom_type_str:
                break
        if not geom_type_str:
            return None

        layer = QgsVectorLayer(f"{geom_type_str}?crs=EPSG:4326", class_name, "memory")
        pr = layer.dataProvider()

        # Standard fields (always present)
        standard = [QgsField(name, QVariant.String) for name in _STANDARD_FIELD_NAMES]
        pr.addAttributes(standard)

        # Extra ESDL EAttribute fields — introspected from the first asset
        extra_defs = _get_esdl_attr_fields(entries[0]["asset"])
        self._extra_fields[class_name] = [name for name, *_ in extra_defs]
        pr.addAttributes([QgsField(name, qtype) for name, qtype, *_ in extra_defs])
        layer.updateFields()

        # Custom icon for point layers; directional arrow for line layers
        if geom_type_str == "Point":
            _apply_point_icon(layer, class_name, entries[0]["asset"])
        elif geom_type_str == "LineString":
            _apply_line_color(layer, class_name)
            _apply_directional_symbol(layer)

        # Make the fields that mirror the model read-only in the attribute form and table
        form_cfg = layer.editFormConfig()
        for read_only_field in _READ_ONLY_FIELDS:
            idx = layer.fields().indexOf(read_only_field)
            if idx >= 0:
                form_cfg.setReadOnly(idx, True)
        layer.setEditFormConfig(form_cfg)

        extra_names = self._extra_fields[class_name]
        features = []
        for e in entries:
            asset = e["asset"]
            f = _asset_feature(layer.fields(), asset, class_name, e["area_name"], extra_names)
            if f is None:
                continue
            self._asset_by_id[asset.id] = asset
            features.append(f)

        pr.addFeatures(features)
        layer.updateExtents()
        return layer

    def _build_area_layer(self, area_list: list):
        layer = QgsVectorLayer("Polygon?crs=EPSG:4326", "Areas", "memory")
        pr = layer.dataProvider()
        pr.addAttributes(
            [
                QgsField("id", QVariant.String),
                QgsField("name", QVariant.String),
            ]
        )
        layer.updateFields()

        features = []
        for e in area_list:
            area = e["area"]
            geom = _to_qgs_geom(area.geometry)
            if geom is None:
                continue
            f = QgsFeature()
            f.setGeometry(geom)
            f.setAttributes([area.id or "", area.name or ""])
            features.append(f)

        pr.addFeatures(features)
        layer.updateExtents()
        return layer

    def _build_connections_layer(self, conn_list: list):
        """
        Build a dashed-grey LineString memory layer from _collect_connections
        output.
        """
        layer = QgsVectorLayer("LineString?crs=EPSG:4326", "Connections", "memory")
        pr = layer.dataProvider()
        pr.addAttributes(
            [
                QgsField("in_port_id", QVariant.String),
                QgsField("in_asset_id", QVariant.String),
                QgsField("out_port_id", QVariant.String),
                QgsField("out_asset_id", QVariant.String),
            ]
        )
        layer.updateFields()

        features = []
        for c in conn_list:
            f = QgsFeature(layer.fields())
            f.setGeometry(
                QgsGeometry.fromPolylineXY(
                    [
                        QgsPointXY(c["from_lon"], c["from_lat"]),
                        QgsPointXY(c["to_lon"], c["to_lat"]),
                    ]
                )
            )
            f.setAttributes(
                [
                    c["in_port_id"],
                    c["in_asset_id"],
                    c["out_port_id"],
                    c["out_asset_id"],
                ]
            )
            features.append(f)

        if not features:
            return None
        pr.addFeatures(features)
        layer.updateExtents()
        symbol = QgsLineSymbol.createSimple(
            {"line_style": "dash", "color": "grey", "width": _CONNECTION_LINE_WIDTH}
        )
        layer.renderer().setSymbol(symbol)
        return layer

    # ------------------------------------------------------------------
    # Add new assets at runtime
    # ------------------------------------------------------------------

    def known_classes(self) -> set:
        """Return the set of asset class names currently held in layers."""
        return {k for k in self._layers if not k.startswith("_")}

    def get_asset_by_id(self, asset_id: str):
        """Return the pyESDL asset for *asset_id*, or None."""
        return self._asset_by_id.get(asset_id)

    def register_asset(self, asset) -> None:
        """Make *asset* (e.g. one restored after an undo) findable by id again."""
        self._asset_by_id[asset.id] = asset

    def unregister_asset(self, asset_id: str) -> None:
        """Forget *asset_id*; its feature is gone from the layer."""
        self._asset_by_id.pop(asset_id, None)

    def is_asset_layer(self, layer) -> bool:
        """True for the per-class asset layers (not Areas or Connections)."""
        return layer is not None and any(
            lyr.id() == layer.id() for name, lyr in self._layers.items() if not name.startswith("_")
        )

    def asset_ids_for_fids(self, layer, fids) -> dict:
        """
        Map feature ids of asset *layer* to the ids of their assets
        ({} for any other layer). Read from the data provider, so features
        deleted in a still-uncommitted edit session resolve too.
        """
        if not self.is_asset_layer(layer):
            return {}
        request = QgsFeatureRequest().setFilterFids(list(fids))
        return {feat.id(): feat["id"] for feat in layer.dataProvider().getFeatures(request)}

    def apply_attribute_edits(self, layer, changes) -> list:
        """
        Apply attribute edits committed on asset *layer* to the model, and make
        every edited cell show what the model now holds.

        *changes*: {feature id: {field index: new cell value}}, as emitted by
        QgsVectorLayer.committedAttributeValuesChanges. Each value is converted to
        the ESDL type of the attribute with the field's name (see
        esdl_ecore.set_eattribute_from_value). A value that cannot be converted, or
        an edit of a read-only field, is rejected: the model keeps its value and the
        cell is put back. Accepted values are written back in canonical form
        (e.g. 'optional' -> 'OPTIONAL').

        Returns one AttributeEdit per edited cell ([] for a non-asset layer).
        """
        if not self.is_asset_layer(layer):
            return []
        fields = layer.fields()
        asset_ids = self.asset_ids_for_fids(layer, changes)
        edits, cells_to_fix = [], {}
        for fid, values in changes.items():
            asset = self._asset_by_id.get(asset_ids.get(fid))
            if asset is None:
                continue
            for idx, raw in values.items():
                name = fields[idx].name()
                error = _apply_cell_to_asset(asset, name, raw)
                shown = _asset_cell_value(asset, name)
                edits.append(AttributeEdit(fid, asset, name, raw, error, shown))
                if shown != raw:
                    cells_to_fix.setdefault(fid, {})[idx] = shown
        if cells_to_fix:
            # Straight to the provider: going through the layer would open a new
            # edit that the user has to save again.
            layer.dataProvider().changeAttributeValues(cells_to_fix)
            layer.triggerRepaint()
        return edits

    def find_asset_id_near(self, map_point, tolerance: float):
        """
        Return the 'id' of the asset feature under *map_point* (see
        find_feature_near), or None if nothing is found.
        """
        layer, fid = self.find_feature_near(map_point, tolerance)
        if layer is None:
            return None
        return layer.getFeature(fid)["id"]

    def find_feature_near(self, map_point, tolerance: float):
        """
        Find the asset feature under *map_point* (a QgsPointXY in the map
        canvas/project CRS) on the visible asset layers.

        A feature is a hit when its real geometry, not just its bounding
        box, lies within *tolerance* map units (a click inside a polygon is
        distance 0). When several features are hit, points win over lines
        and lines over polygons, matching the drawing order on the map; ties
        go to the nearest feature.

        Returns (layer, feature_id), or (None, None) if nothing is found.
        """
        rect = QgsRectangle(
            map_point.x() - tolerance,
            map_point.y() - tolerance,
            map_point.x() + tolerance,
            map_point.y() + tolerance,
        )
        # map_point/tolerance are expressed in the project CRS, which may no
        # longer be EPSG:4326. setDestinationCrs makes the
        # feature request transform the filter rect into each layer's native
        # CRS before filtering, instead of comparing mismatched coordinates.
        request = QgsFeatureRequest().setFilterRect(rect)
        request.setDestinationCrs(
            QgsProject.instance().crs(), QgsProject.instance().transformContext()
        )
        click = QgsGeometry.fromPointXY(map_point)
        tree = QgsProject.instance().layerTreeRoot()
        best_key, best = None, (None, None)
        for class_name, layer in self._layers.items():
            if class_name.startswith("_"):
                continue
            node = tree.findLayer(layer.id())
            if node is not None and not node.isVisible():
                continue
            rank = _PICK_PRIORITY.get(layer.geometryType(), len(_PICK_PRIORITY))
            # Returned geometries are already in the project CRS
            # (setDestinationCrs), so they compare directly with *click*.
            for feat in layer.getFeatures(request):
                dist = feat.geometry().distance(click)
                if dist < 0 or dist > tolerance:
                    continue
                key = (rank, dist)
                if best_key is None or key < best_key:
                    best_key, best = key, (layer, feat.id())
        return best

    def find_feature_for_asset(self, asset_id: str):
        """
        Return (layer, feature_id) of the QGIS feature representing
        *asset_id*, or (None, None) if it is not drawn on any asset layer.
        """
        asset = self._asset_by_id.get(asset_id)
        layer = self._layers.get(type(asset).__name__) if asset is not None else None
        if layer is None:
            return None, None
        request = QgsFeatureRequest().setFilterExpression(
            QgsExpression.createFieldEqualityExpression("id", asset_id)
        )
        for feat in layer.getFeatures(request):
            return layer, feat.id()
        return None, None

    def update_asset_geometry(self, layer, fid, qgs_geom):
        """
        Write the (edited) geometry of feature *fid* on asset *layer* back
        into its pyESDL asset. Returns the updated asset, or None when the
        feature does not map to a known asset or the geometry can't be applied.
        """
        if not self.is_asset_layer(layer):
            return None
        feat = layer.getFeature(fid)
        if not feat.isValid():
            return None
        asset = self._asset_by_id.get(feat["id"])
        if asset is None:
            return None
        if not apply_qgs_geom_to_esdl(getattr(asset, "geometry", None), qgs_geom):
            return None
        return asset

    def add_asset_to_layer(self, asset, area_name: str = ""):
        """
        Register a newly created pyESDL *asset* in *self._asset_by_id* and
        add its QgsFeature to the appropriate layer.  If no layer exists yet
        for this asset class, one is created and added to the layer group.

        Returns the QgsVectorLayer the asset was added to (whether reused or
        newly created), or None if the asset's geometry could not be added.
        """
        return self.add_assets_to_layer([asset], area_name)

    def add_assets_to_layer(self, assets, area_name: str = ""):
        """
        Batch variant of add_asset_to_layer() for *assets* that all share
        the same class: features are added in a single provider call.

        Returns the layer the assets were added to, or None if none of them
        could be added.
        """
        assets = list(assets)
        if not assets:
            return None
        class_name = type(assets[0]).__name__
        for asset in assets:
            self._asset_by_id[asset.id] = asset

        if class_name in self._layers:
            layer = self._layers[class_name]
            extra_names = self._extra_fields.get(class_name, [])
            features = []
            for asset in assets:
                f = _asset_feature(layer.fields(), asset, class_name, area_name, extra_names)
                if f is not None:
                    features.append(f)
            if not features:
                return None
            layer.dataProvider().addFeatures(features)
            layer.updateExtents()
            layer.triggerRepaint()
            return layer
        else:
            # First asset(s) of this class — build a full layer from scratch
            layer = self._build_asset_layer(
                class_name, [{"asset": asset, "area_name": area_name} for asset in assets]
            )
            if layer is None:
                return None
            self._layers[class_name] = layer
            QgsProject.instance().addMapLayer(layer, False)
            self._insert_layer_ordered(self._layer_parent(), layer)
            layer.triggerRepaint()
            return layer

    def layers(self) -> list:
        """All QGIS layers managed by this visualizer (assets, areas, connections)."""
        return list(self._layers.values())

    def add_connection_to_layer(self, out_asset, in_asset) -> None:
        """
        Draw a dashed connection line between two manually connected assets.
        out_asset owns the OutPort; in_asset owns the InPort.
        The 'Connections' layer is created on first use.
        """
        from_lon, from_lat = _geom_endpoint(getattr(out_asset, "geometry", None), use_last=True)
        to_lon, to_lat = _geom_endpoint(getattr(in_asset, "geometry", None), use_last=False)
        if None in (from_lon, from_lat, to_lon, to_lat):
            return
        line_geom = QgsGeometry.fromPolylineXY(
            [
                QgsPointXY(from_lon, from_lat),
                QgsPointXY(to_lon, to_lat),
            ]
        )

        if "_connections" not in self._layers:
            layer = QgsVectorLayer("LineString?crs=EPSG:4326", "Connections", "memory")
            pr = layer.dataProvider()
            pr.addAttributes(
                [
                    QgsField("in_port_id", QVariant.String),
                    QgsField("in_asset_id", QVariant.String),
                    QgsField("out_port_id", QVariant.String),
                    QgsField("out_asset_id", QVariant.String),
                ]
            )
            layer.updateFields()
            symbol = QgsLineSymbol.createSimple(
                {"line_style": "dash", "color": "grey", "width": _CONNECTION_LINE_WIDTH}
            )
            layer.renderer().setSymbol(symbol)
            self._layers["_connections"] = layer
            QgsProject.instance().addMapLayer(layer, False)
            self._insert_layer_ordered(self._layer_parent(), layer)

        layer = self._layers["_connections"]
        f = QgsFeature(layer.fields())
        f.setGeometry(line_geom)
        f.setAttributes(["", in_asset.id, "", out_asset.id])
        layer.dataProvider().addFeatures([f])
        layer.updateExtents()
        layer.triggerRepaint()

    # ------------------------------------------------------------------
    # Sync edits back into ESDL
    # ------------------------------------------------------------------

    def sync_from_layers(self) -> list:
        """
        Safety net before export: bring the model in line with what the asset
        layers show. Attribute edits are normally applied as they are saved in
        QGIS (see apply_attribute_edits); this catches what that path cannot
        see, namely edits that are still unsaved in an open edit session (the
        layer's feature requests include them), and cell changes that bypassed
        the layer's signals. Only cells that differ from the model are applied,
        so an unedited layer leaves the model untouched. Geometry needs no
        sync here: it is applied to the model on every edit.

        Returns one AttributeEdit per cell that differed; those with an *error*
        were rejected (e.g. an invalid enum typed into a cell), and the model
        kept its value.
        """
        edits = []
        for class_name, layer in self._layers.items():
            if class_name.startswith("_"):  # skip _areas, _connections, etc.
                continue
            field_names = [
                name
                for name in ("name", *self._extra_fields.get(class_name, []))
                if layer.fields().indexOf(name) >= 0
            ]
            for feat in layer.getFeatures():
                asset = self._asset_by_id.get(feat["id"])
                if asset is None:
                    continue
                for name in field_names:
                    raw = feat[name]
                    if _cell_matches_model(raw, asset, name):
                        continue
                    error = _apply_cell_to_asset(asset, name, raw)
                    shown = _asset_cell_value(asset, name)
                    edits.append(AttributeEdit(feat.id(), asset, name, raw, error, shown))
        return edits

    # ------------------------------------------------------------------
    # Serialise
    # ------------------------------------------------------------------

    def to_xml(self) -> str:
        """Serialise the (possibly modified) EnergySystem to XML string."""
        return self._esh.to_string()

    # ------------------------------------------------------------------
    # Cleanup
    # ------------------------------------------------------------------

    def refresh_layers(self):
        """
        Bring all layer features in line with the current state of the energy system.

        Keeps QGIS map features in sync with the in-memory pyESDL model after
        add / delete / attribute-edit operations. Existing layer objects
        (with their styling) are preserved, and features are updated in place
        (see _update_layer_in_place), so edit sessions that are open on a layer
        with unsaved changes stay valid. An asset-class layer that no longer
        has any matching assets (e.g. after deleting the last asset of that
        type) is removed entirely rather than left empty.
        """
        assets_by_class = {}
        area_list = []
        try:
            root_area = self._es.instance[0].area
        except (IndexError, AttributeError):
            return
        _collect_assets(root_area, assets_by_class, area_list)

        # Rebuild the id-lookup from scratch
        self._asset_by_id = {
            entry["asset"].id: entry["asset"]
            for entries in assets_by_class.values()
            for entry in entries
            if getattr(entry["asset"], "id", None)
        }

        # Refresh each asset layer; collect any class layers that no longer
        # have matching assets so they can be removed below.
        emptied_classes = []
        for class_name, layer in self._layers.items():
            if class_name.startswith("_"):
                continue

            entries = assets_by_class.get(class_name, [])
            if not entries:
                emptied_classes.append(class_name)
                continue
            self._update_layer_in_place(layer, class_name, entries)
        if emptied_classes:
            ids = [self._layers[class_name].id() for class_name in emptied_classes]
            QgsProject.instance().removeMapLayers(ids)
            for class_name in emptied_classes:
                del self._layers[class_name]
                self._extra_fields.pop(class_name, None)

        # Refresh connections layer
        self._rebuild_connections(assets_by_class)

    def _update_layer_in_place(self, layer, class_name: str, entries: list) -> None:
        """
        Make asset *layer* show exactly the assets in *entries* ({"asset", "area_name"}
        dicts), changing as little as possible: features of assets that are gone are
        deleted, new assets get a feature, and features whose cells or geometry differ
        from the model are updated. Everything else, including feature ids, stays as it
        is. That matters when the layer is open for editing: the pending edits of the
        user refer to feature ids and stay valid, and an unsaved cell value keeps
        showing (and is applied when saved) over the value written here.
        Changes go straight to the data provider, not through the edit buffer.
        """
        provider = layer.dataProvider()
        extra_names = self._extra_fields.get(class_name)
        if extra_names is None:
            extra_names = [name for name, *_ in _get_esdl_attr_fields(entries[0]["asset"])]
        # Features the user deleted in an open edit session stay for the save to delete
        buffer = layer.editBuffer() if layer.isEditable() else None
        pending_deletes = set(buffer.deletedFeatureIds()) if buffer is not None else set()

        existing = {feat["id"]: feat for feat in provider.getFeatures()}
        wanted = {}
        for entry in entries:
            feat = _asset_feature(
                layer.fields(), entry["asset"], class_name, entry["area_name"], extra_names
            )
            if feat is not None:
                wanted[entry["asset"].id] = feat

        gone = [
            feat.id()
            for asset_id, feat in existing.items()
            if asset_id not in wanted and feat.id() not in pending_deletes
        ]
        new = [feat for asset_id, feat in wanted.items() if asset_id not in existing]
        changed_cells, changed_geometries = {}, {}
        for asset_id, feat in wanted.items():
            old = existing.get(asset_id)
            if old is None or old.id() in pending_deletes:
                continue
            cells = {
                idx: value
                for idx, (old_value, value) in enumerate(zip(old.attributes(), feat.attributes()))
                if not _cells_equal(old_value, value)
            }
            if cells:
                changed_cells[old.id()] = cells
            if old.geometry().isNull() or not old.geometry().equals(feat.geometry()):
                changed_geometries[old.id()] = feat.geometry()

        if gone:
            provider.deleteFeatures(gone)
        if changed_cells:
            provider.changeAttributeValues(changed_cells)
        if changed_geometries:
            provider.changeGeometryValues(changed_geometries)
        if new:
            provider.addFeatures(new)
        layer.updateExtents()
        layer.triggerRepaint()

    def refresh_connections(self):
        """
        Rebuild only the Connections layer from the current model, e.g. after
        an asset geometry was moved. Unlike refresh_layers() this leaves the
        asset layers untouched, so it is safe while they are in edit mode.
        """
        assets_by_class = {}
        try:
            root_area = self._es.instance[0].area
        except (IndexError, AttributeError):
            return
        _collect_assets(root_area, assets_by_class, [])
        self._rebuild_connections(assets_by_class)

    def _rebuild_connections(self, assets_by_class: dict):
        if "_connections" in self._layers:
            conn_layer = self._layers["_connections"]
            pr = conn_layer.dataProvider()
            pr.deleteFeatures([f.id() for f in conn_layer.getFeatures()])
            conn_list = _collect_connections(assets_by_class)
            if conn_list:
                feats = []
                for c in conn_list:
                    f = QgsFeature(conn_layer.fields())
                    f.setGeometry(
                        QgsGeometry.fromPolylineXY(
                            [
                                QgsPointXY(c["from_lon"], c["from_lat"]),
                                QgsPointXY(c["to_lon"], c["to_lat"]),
                            ]
                        )
                    )
                    f.setAttributes(
                        [
                            c["in_port_id"],
                            c["in_asset_id"],
                            c["out_port_id"],
                            c["out_asset_id"],
                        ]
                    )
                    feats.append(f)
                pr.addFeatures(feats)
            conn_layer.updateExtents()
            conn_layer.triggerRepaint()

    def remove_layers(self):
        """Remove all managed layers and the layer group from QgsProject."""
        ids = [layer.id() for layer in self._layers.values()]
        QgsProject.instance().removeMapLayers(ids)
        self._layers.clear()
        if self._group is not None and not sip.isdeleted(self._group):
            QgsProject.instance().layerTreeRoot().removeChildNode(self._group)
        self._group = None
