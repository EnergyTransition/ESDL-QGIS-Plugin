"""
Tests for the Convert from Layer core logic (value coercion, geometry
preparation and import-plan building).

Run from the repository root with the QGIS Python environment, e.g.:
    C:\\OSGeo4W\\bin\\python-qgis-ltr.bat -m unittest discover -s tests -t .
"""

import datetime
import unittest

from qgis.core import (
    QgsApplication,
    QgsCoordinateReferenceSystem,
    QgsFeature,
    QgsGeometry,
    QgsVectorLayer,
)

if QgsApplication.instance() is None:
    _app = QgsApplication([], False)
    _app.initQgis()

from esdl import esdl  # noqa: E402

from src.esdl_ecore import coerce_for_eattribute  # noqa: E402
from src.layer_import import (  # noqa: E402
    GEOM_CONVERT,
    GEOM_INCOMPATIBLE,
    GEOM_MATCH,
    GeometrySkip,
    build_import_plan,
    geometry_compatibility,
    make_transform,
    prepare_geometry,
)
from qgis.core import Qgis  # noqa: E402


def _attr(class_name, attr_name):
    return esdl.getEClassifier(class_name).eClass.findEStructuralFeature(attr_name)


def _memory_layer(geom_type, crs, fields, rows):
    """rows: [(wkt, {field: value})]"""
    field_spec = "&".join(f"field={name}:{ftype}" for name, ftype in fields)
    layer = QgsVectorLayer(f"{geom_type}?crs={crs}&{field_spec}", "src", "memory")
    feats = []
    for wkt, values in rows:
        f = QgsFeature(layer.fields())
        if wkt:
            f.setGeometry(QgsGeometry.fromWkt(wkt))
        for name, value in values.items():
            f[name] = value
        feats.append(f)
    layer.dataProvider().addFeatures(feats)
    return layer


class CoerceForEAttributeTest(unittest.TestCase):
    def test_numbers_and_strings(self):
        power = _attr("HeatingDemand", "power")
        self.assertEqual(coerce_for_eattribute(power, "1,5"), 1.5)
        self.assertEqual(coerce_for_eattribute(power, 3), 3.0)
        hours = _attr("Pipe", "operationalHours")
        self.assertEqual(coerce_for_eattribute(hours, "12.0"), 12)
        with self.assertRaises(ValueError):
            coerce_for_eattribute(hours, 1.5)
        with self.assertRaises(ValueError):
            coerce_for_eattribute(power, "abc")
        self.assertEqual(coerce_for_eattribute(_attr("Pipe", "owner"), 42), "42")

    def test_empty_values_are_unset(self):
        power = _attr("HeatingDemand", "power")
        self.assertIsNone(coerce_for_eattribute(power, None))
        self.assertIsNone(coerce_for_eattribute(power, "  "))

    def test_bool_date_enum(self):
        self.assertIs(coerce_for_eattribute(_attr("Pipe", "aggregated"), "Yes"), True)
        with self.assertRaises(ValueError):
            coerce_for_eattribute(_attr("Pipe", "aggregated"), "maybe")
        self.assertEqual(
            coerce_for_eattribute(_attr("Pipe", "commissioningDate"), "2024-03-01"),
            datetime.datetime(2024, 3, 1),
        )
        state = coerce_for_eattribute(_attr("Pipe", "state"), "optional")
        self.assertEqual(state.name, "OPTIONAL")
        with self.assertRaises(ValueError):
            coerce_for_eattribute(_attr("Pipe", "state"), "BROKEN")

    def test_multi_valued_enum(self):
        feature = _attr("Building", "type")
        values = coerce_for_eattribute(feature, "residential; OFFICE")
        self.assertEqual([v.name for v in values], ["RESIDENTIAL", "OFFICE"])


class GeometryTest(unittest.TestCase):
    def test_compatibility(self):
        self.assertEqual(geometry_compatibility(Qgis.GeometryType.Line, "Line"), GEOM_MATCH)
        self.assertEqual(geometry_compatibility(Qgis.GeometryType.Polygon, "Point"), GEOM_CONVERT)
        self.assertEqual(
            geometry_compatibility(Qgis.GeometryType.Point, "Polygon"), GEOM_INCOMPATIBLE
        )
        self.assertEqual(
            geometry_compatibility(Qgis.GeometryType.Line, "Polygon"), GEOM_INCOMPATIBLE
        )

    def test_polygon_to_point_stays_inside(self):
        # U-shape: its centroid falls outside, point-on-surface must not.
        u_shape = QgsGeometry.fromWkt("POLYGON((0 0, 3 0, 3 3, 2 3, 2 1, 1 1, 1 3, 0 3, 0 0))")
        point = prepare_geometry(u_shape, "Point")
        self.assertEqual(point.type(), Qgis.GeometryType.Point)
        self.assertTrue(u_shape.contains(point))

    def test_multipart(self):
        single = prepare_geometry(QgsGeometry.fromWkt("MULTILINESTRING((0 0, 1 1))"), "Line")
        self.assertFalse(single.isMultipart())
        with self.assertRaises(GeometrySkip):
            prepare_geometry(QgsGeometry.fromWkt("MULTILINESTRING((0 0, 1 1),(2 2, 3 3))"), "Line")

    def test_incompatible_and_empty(self):
        with self.assertRaises(GeometrySkip):
            prepare_geometry(QgsGeometry.fromWkt("POINT(1 1)"), "Line")
        with self.assertRaises(GeometrySkip):
            prepare_geometry(QgsGeometry(), "Point")

    def test_reprojects_to_wgs84(self):
        transform = make_transform(QgsCoordinateReferenceSystem("EPSG:28992"))
        point = prepare_geometry(QgsGeometry.fromWkt("POINT(155000 463000)"), "Point", transform)
        # Amersfoort, RD New origin area
        self.assertAlmostEqual(point.asPoint().x(), 5.387, places=2)
        self.assertAlmostEqual(point.asPoint().y(), 52.155, places=2)
        self.assertIsNone(make_transform(QgsCoordinateReferenceSystem("EPSG:4326")))


class BuildImportPlanTest(unittest.TestCase):
    def setUp(self):
        self.layer = _memory_layer(
            "MultiPolygon",
            "EPSG:4326",
            [("label", "string"), ("kw", "string")],
            [
                ("POLYGON((0 0, 1 0, 1 1, 0 1, 0 0))", {"label": "A", "kw": "10"}),
                ("POLYGON((2 2, 3 2, 3 3, 2 3, 2 2))", {"label": None, "kw": "bad"}),
                (
                    "MULTIPOLYGON(((5 5, 6 5, 6 6, 5 5)),((7 7, 8 7, 8 8, 7 7)))",
                    {"label": "C", "kw": "1"},
                ),
                (None, {"label": "D", "kw": "1"}),
            ],
        )

    def test_plan_records_warnings_and_skips(self):
        plan = build_import_plan(
            self.layer,
            "HeatingDemand",
            "Point",
            {"name": '"label"', "power": '"kw" * 1000', "state": "'OPTIONAL'"},
        )
        first, second = plan.records
        self.assertEqual(first.name, "A")
        self.assertEqual(second.name, f"HeatingDemand_{second.asset_id[:4]}")
        self.assertNotEqual(first.asset_id, second.asset_id)
        self.assertEqual(first.attrs["power"], 10000.0)
        self.assertEqual(first.attrs["state"].name, "OPTIONAL")
        self.assertEqual(type(first.esdl_geom).__name__, "Point")
        self.assertNotIn("power", second.attrs)
        self.assertEqual(len(second.warnings), 1)
        self.assertEqual(len(plan.skipped), 2)

    def test_feature_id_subset(self):
        first_fid = next(self.layer.getFeatures()).id()
        plan = build_import_plan(self.layer, "HeatingDemand", "Point", {}, [first_fid])
        self.assertEqual(len(plan.records), 1)
        self.assertEqual(plan.records[0].source_fid, first_fid)

    def test_invalid_expression_raises(self):
        with self.assertRaises(ValueError):
            build_import_plan(self.layer, "HeatingDemand", "Point", {"power": '"kw" *'})


if __name__ == "__main__":
    unittest.main()
