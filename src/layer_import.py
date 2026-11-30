"""
Convert features of a user-loaded QGIS vector layer into ready-to-create
ESDL asset records (Convert from Layer flow). No UI code lives here.

The flow is split in two so the dialog can preview the outcome before
anything touches the energy system:

1. build_import_plan()  evaluates the attribute mapping and prepares the
                        geometry of every source feature, collecting
                        per-feature warnings and skip reasons.
2. The caller creates pyESDL assets from the plan's records.
"""

import logging
import uuid
from dataclasses import dataclass, field

from qgis.core import (
    Qgis,
    QgsCoordinateReferenceSystem,
    QgsCoordinateTransform,
    QgsCsException,
    QgsExpression,
    QgsExpressionContext,
    QgsExpressionContextUtils,
    QgsFeatureRequest,
    QgsGeometry,
    QgsProject,
    QgsWkbTypes,
)

from .esdl_ecore import coerce_for_eattribute, is_empty_value, settable_eattributes
from .esdl_visualize import qgs_geom_to_esdl

logger = logging.getLogger(__name__)

ESDL_CRS = "EPSG:4326"

# Attributes never offered for mapping: every converted asset gets a new UUID.
EXCLUDED_ATTRIBUTES = frozenset({"id"})

# Compatibility of a source layer geometry with the target asset geometry.
GEOM_MATCH = "match"
GEOM_CONVERT = "convert"  # polygon/line -> point via point-on-surface
GEOM_INCOMPATIBLE = "incompatible"

_HINT_TO_GEOMETRY_TYPE = {
    "Point": Qgis.GeometryType.Point,
    "Line": Qgis.GeometryType.Line,
    "Polygon": Qgis.GeometryType.Polygon,
}

_GEOMETRY_TYPE_LABELS = {
    Qgis.GeometryType.Point: "Point",
    Qgis.GeometryType.Line: "Line",
    Qgis.GeometryType.Polygon: "Polygon",
}


class GeometrySkip(Exception):
    """Raised when a source geometry cannot become the target ESDL geometry."""


def geometry_type_label(geometry_type) -> str:
    return _GEOMETRY_TYPE_LABELS.get(geometry_type, "No geometry")


def geometry_compatibility(source_type, geom_hint: str) -> str:
    """
    Classify how a source *source_type* (Qgis.GeometryType) maps onto an ESDL
    asset with *geom_hint* ('Point', 'Line', 'Polygon'): GEOM_MATCH,
    GEOM_CONVERT (line/polygon reduced to a point) or GEOM_INCOMPATIBLE.
    """
    target = _HINT_TO_GEOMETRY_TYPE.get(geom_hint)
    if target is None or source_type not in _GEOMETRY_TYPE_LABELS:
        return GEOM_INCOMPATIBLE
    if source_type == target:
        return GEOM_MATCH
    if target == Qgis.GeometryType.Point:
        return GEOM_CONVERT
    return GEOM_INCOMPATIBLE


def make_transform(source_crs):
    """Return a transform from *source_crs* to WGS84, or None if not needed/possible."""
    target = QgsCoordinateReferenceSystem(ESDL_CRS)
    if source_crs is None or not source_crs.isValid() or source_crs == target:
        return None
    return QgsCoordinateTransform(source_crs, target, QgsProject.instance())


def prepare_geometry(qgs_geom, geom_hint: str, transform=None):
    """
    Return a single-part QgsGeometry in WGS84 matching *geom_hint*, ready for
    esdl_visualize.qgs_geom_to_esdl(). Raises GeometrySkip with a readable
    reason when the feature cannot be converted.
    """
    if qgs_geom is None or qgs_geom.isNull() or qgs_geom.isEmpty():
        raise GeometrySkip("feature has no geometry")

    geom = QgsGeometry(qgs_geom)
    if QgsWkbTypes.isCurvedType(geom.wkbType()):
        geom = QgsGeometry(geom.constGet().segmentize())

    if geom.isMultipart():
        parts = geom.constGet().numGeometries()
        if parts != 1:
            raise GeometrySkip(f"multi-part geometry with {parts} parts")
        if not geom.convertToSingleType():
            raise GeometrySkip("could not convert multi-part geometry to single-part")

    compat = geometry_compatibility(geom.type(), geom_hint)
    if compat == GEOM_INCOMPATIBLE:
        raise GeometrySkip(
            f"{geometry_type_label(geom.type())} geometry cannot be used for a {geom_hint} asset"
        )
    if compat == GEOM_CONVERT:
        # Computed before reprojecting, so it is taken in the (usually
        # projected) source CRS; point-on-surface stays inside polygons.
        geom = geom.pointOnSurface()
        if geom is None or geom.isEmpty():
            raise GeometrySkip("could not derive a point from the geometry")

    if transform is not None:
        try:
            if geom.transform(transform) != Qgis.GeometryOperationResult.Success:
                raise GeometrySkip("could not reproject geometry to WGS84")
        except QgsCsException as exc:
            raise GeometrySkip(f"could not reproject geometry to WGS84: {exc}") from None
    return geom


def target_attributes(class_name: str):
    """EAttributes of *class_name* offered for mapping: 'name' first, then the rest."""
    eattributes = settable_eattributes(class_name, exclude=EXCLUDED_ATTRIBUTES)
    return sorted(eattributes, key=lambda eattribute: eattribute.name != "name")


@dataclass
class ImportRecord:
    """One source feature, ready to become an ESDL asset."""

    source_fid: int
    asset_id: str
    name: str
    esdl_geom: object
    attrs: dict  # EAttribute name -> coerced Python value
    warnings: list = field(default_factory=list)


@dataclass
class ImportPlan:
    class_name: str
    records: list = field(default_factory=list)
    skipped: list = field(default_factory=list)  # [(fid, reason)]

    @property
    def warning_count(self) -> int:
        return sum(len(r.warnings) for r in self.records)


def parse_mapping_expressions(mapping: dict) -> dict:
    """
    Parse *mapping* (attr name -> QGIS expression string; blank = unmapped)
    into {attr name: QgsExpression}. Raises ValueError listing every
    expression that fails to parse.
    """
    parsed, errors = {}, []
    for attr_name, text in mapping.items():
        if not text or not text.strip():
            continue
        expr = QgsExpression(text)
        if expr.hasParserError():
            errors.append(f"{attr_name}: {expr.parserErrorString()}")
            continue
        parsed[attr_name] = expr
    if errors:
        raise ValueError("Invalid expression(s):\n" + "\n".join(errors))
    return parsed


def default_asset_name(class_name: str, asset_id: str) -> str:
    """Default name '<class_name>_<first 4 chars of id>', as in the ESDL MapEditor."""
    return f"{class_name}_{asset_id[:4]}"


def build_import_plan(
    layer,
    class_name: str,
    geom_hint: str,
    mapping: dict,
    feature_ids=None,
    progress_callback=None,
) -> ImportPlan:
    """
    Evaluate *mapping* for the features of *layer* (all of them, or only
    *feature_ids*) and return an ImportPlan.

    *mapping* maps ESDL attribute names to QGIS expression strings (a bare
    field reference such as '"power"' is a valid expression). Values that
    cannot be converted to the attribute type are left at the ESDL default
    and reported as warnings; features whose geometry cannot be used are
    skipped. Every record gets a new UUID; features without a mapped name
    get default_asset_name().

    *progress_callback(done, total)* may return False to cancel; the plan
    built so far is then returned.
    """
    expressions = parse_mapping_expressions(mapping)
    eattributes = {eattribute.name: eattribute for eattribute in target_attributes(class_name)}
    unknown = set(expressions) - set(eattributes)
    if unknown:
        raise ValueError(f"Unknown {class_name} attribute(s): {', '.join(sorted(unknown))}")

    context = QgsExpressionContext()
    context.appendScopes(QgsExpressionContextUtils.globalProjectLayerScopes(layer))
    for expr in expressions.values():
        expr.prepare(context)

    request = QgsFeatureRequest()
    if feature_ids is not None:
        request.setFilterFids(list(feature_ids))
    total = len(feature_ids) if feature_ids is not None else layer.featureCount()

    transform = make_transform(layer.crs())
    plan = ImportPlan(class_name)

    for done, feature in enumerate(layer.getFeatures(request), start=1):
        if progress_callback is not None and progress_callback(done, total) is False:
            break
        try:
            record = _convert_feature(
                feature, geom_hint, transform, context, expressions, eattributes
            )
        except GeometrySkip as exc:
            plan.skipped.append((feature.id(), str(exc)))
            continue
        if is_empty_value(record.name):
            record.name = default_asset_name(class_name, record.asset_id)
        plan.records.append(record)
    return plan


def _convert_feature(feature, geom_hint, transform, context, expressions, eattributes):
    """
    Convert one QGIS *feature* (a row of the source layer) into an ImportRecord.
    *eattributes* maps attribute name -> EAttribute definition (see target_attributes).
    """
    geom = prepare_geometry(feature.geometry(), geom_hint, transform)
    esdl_geom = qgs_geom_to_esdl(geom, geom_hint)
    if esdl_geom is None:
        raise GeometrySkip("geometry has too few vertices")

    context.setFeature(feature)
    attrs, warnings = {}, []
    if geom_hint == "Polygon" and len(geom.asPolygon()) > 1:
        warnings.append("interior rings (holes) are not converted")
    for attr_name, expr in expressions.items():
        raw = expr.evaluate(context)
        if expr.hasEvalError():
            warnings.append(f"{attr_name}: {expr.evalErrorString()}")
            continue
        try:
            value = coerce_for_eattribute(eattributes[attr_name], raw)
        except ValueError as exc:
            warnings.append(f"{attr_name}: {exc}")
            continue
        if value is not None:
            attrs[attr_name] = value

    name = attrs.pop("name", None)
    return ImportRecord(feature.id(), str(uuid.uuid4()), name, esdl_geom, attrs, warnings)
