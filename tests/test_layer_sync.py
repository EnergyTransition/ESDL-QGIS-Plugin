"""
Tests for keeping the ESDL model in sync with edits made in QGIS (deleting
features, Attribute Table edits), and for the asset detach/restore helpers
behind them.

Run from the repository root with the QGIS Python environment, e.g.:
    C:\\OSGeo4W\\bin\\python-qgis-ltr.bat -m unittest discover -s tests -t .
"""

import datetime
import unittest

from qgis.core import NULL, QgsApplication, QgsGeometry

if QgsApplication.instance() is None:
    _app = QgsApplication([], False)
    _app.initQgis()

from esdl import esdl  # noqa: E402
from esdl.esdl_handler import EnergySystemHandler  # noqa: E402

import src  # noqa: E402
from src import esdl_model  # noqa: E402
from src.esdl_visualize import ESDLVisualizer  # noqa: E402


class _MessageBar:
    def pushMessage(self, *args, **kwargs):
        pass


class _Iface:
    def mainWindow(self):
        return None

    def messageBar(self):
        return _MessageBar()


def _build_energy_system():
    """Producer P -> demands A and B (P's OutPort feeds both InPorts)."""
    esh = EnergySystemHandler()
    es = esh.create_empty_energy_system("ES", "", "Inst", "Area")
    area = es.instance[0].area
    assets = {}
    for cls, key, lon in ((esdl.HeatProducer, "P", 5.0), (esdl.HeatingDemand, "A", 5.1)):
        assets[key] = cls(id=key.lower(), name=key, geometry=esdl.Point(lat=52.0, lon=lon))
    assets["B"] = esdl.HeatingDemand(id="b", name="B", geometry=esdl.Point(lat=52.0, lon=5.2))
    for asset in assets.values():
        esdl_model.add_default_ports(asset)
        area.asset.append(asset)
    out_port = assets["P"].port[1]
    esdl_model.connect_ports(out_port, assets["A"].port[0])
    esdl_model.connect_ports(out_port, assets["B"].port[0])
    return esh, es, area, assets


def _connectedTo_values(xml):
    return [line.strip() for line in xml.splitlines() if "connectedTo" in line]


class DetachAssetTest(unittest.TestCase):
    def test_detach_disconnects_ports_and_restore_puts_it_back(self):
        esh, es, area, assets = _build_energy_system()
        producer = assets["P"]

        detached = esdl_model.detach_asset(producer)

        self.assertNotIn(producer, list(area.asset))
        for demand in (assets["A"], assets["B"]):
            self.assertEqual(len(demand.port[0].connectedTo), 0)
        self.assertFalse(
            any('connectedTo=""' in line for line in _connectedTo_values(esh.to_string()))
        )

        esdl_model.restore_asset(detached)

        self.assertEqual([a.id for a in area.asset], ["p", "a", "b"])
        self.assertEqual(len(producer.port[1].connectedTo), 2)
        self.assertEqual(len(assets["A"].port[0].connectedTo), 1)


class _PluginLayersTestCase(unittest.TestCase):
    """A plugin with the three-asset energy system loaded and its layers hooked up."""

    def setUp(self):
        self.esh, self.es, self.area, self.assets = _build_energy_system()
        self.plugin = src.ESDLPlugin(_Iface())
        self.plugin.esh, self.plugin.energy_system = self.esh, self.es
        self.plugin.visualizer = ESDLVisualizer(self.esh, self.es)
        for layer in self.plugin.visualizer.create_and_add_layers():
            self.plugin._connect_layer_log_signals(layer)
        self.log = []
        self.plugin._log_change = self.log.append
        self.layer = next(
            lyr for lyr in self.plugin.visualizer.layers() if lyr.name() == "HeatingDemand"
        )
        self.fid = {f["id"]: f.id() for f in self.layer.getFeatures()}

    def tearDown(self):
        self.plugin.visualizer.remove_layers()

    def _asset_ids(self):
        return [a.id for a in self.area.asset]

    def _connections_layer(self):
        return next(lyr for lyr in self.plugin.visualizer.layers() if lyr.name() == "Connections")


class DeleteFeaturesInQgisTest(_PluginLayersTestCase):
    def test_delete_updates_model_connections_and_export(self):
        self.layer.startEditing()
        self.layer.deleteFeature(self.fid["a"])

        self.assertEqual(self._asset_ids(), ["p", "b"])
        self.assertIsNone(self.plugin.visualizer.get_asset_by_id("a"))
        self.assertEqual(self._connections_layer().featureCount(), 1)
        self.assertEqual(self.log, [])  # nothing is logged before the commit
        xml = self.esh.to_string()
        self.assertNotIn('id="a"', xml)
        self.assertFalse(any('connectedTo=""' in line for line in _connectedTo_values(xml)))

        self.assertTrue(self.layer.commitChanges())
        self.assertEqual(self.log, ["Deleted HeatingDemand 'A'"])

    def test_deleting_a_connection_source_leaves_no_ghost_connections(self):
        producer_layer = next(
            lyr for lyr in self.plugin.visualizer.layers() if lyr.name() == "HeatProducer"
        )
        producer_layer.startEditing()
        producer_layer.deleteFeature(next(producer_layer.getFeatures()).id())
        self.assertEqual(self._connections_layer().featureCount(), 0)

    def test_undo_and_rollback_restore_assets(self):
        self.layer.startEditing()
        self.layer.deleteFeature(self.fid["a"])
        self.layer.undoStack().undo()
        self.assertEqual(self._asset_ids(), ["p", "a", "b"])
        self.assertIsNotNone(self.plugin.visualizer.get_asset_by_id("a"))
        self.assertEqual(self._connections_layer().featureCount(), 2)

        self.layer.deleteFeature(self.fid["a"])
        self.layer.deleteFeature(self.fid["b"])
        self.assertEqual(self._asset_ids(), ["p"])
        self.layer.rollBack()
        self.assertEqual(sorted(self._asset_ids()), ["a", "b", "p"])
        self.assertEqual(self._connections_layer().featureCount(), 2)
        self.assertEqual(self.log, [])

    def test_bulk_delete_is_logged_once_per_commit(self):
        self.layer.startEditing()
        self.layer.deleteFeatures(list(self.fid.values()))
        self.assertTrue(self.layer.commitChanges())
        self.assertEqual(self._asset_ids(), ["p"])
        self.assertEqual(len(self.log), 1)
        self.assertTrue(self.log[0].startswith("Deleted 2 HeatingDemand assets: "))

    def test_log_entries_for_attribute_and_geometry_edits(self):
        self.layer.startEditing()
        self.layer.changeAttributeValue(self.fid["a"], self.layer.fields().indexOf("power"), 7.0)
        self.layer.changeGeometry(self.fid["b"], QgsGeometry.fromWkt("POINT(6 53)"))
        self.assertTrue(self.layer.commitChanges())
        self.assertIn("Changed HeatingDemand 'A': power \u2192 7.0", self.log)
        self.assertIn("Moved HeatingDemand 'B'", self.log)


class AttributeEditsInQgisTest(_PluginLayersTestCase):
    """Attribute Table edits committed in QGIS must reach the ESDL model."""

    def _edit(self, asset_id, **values):
        """Change *values* (field -> value) on the feature of *asset_id* and commit."""
        self.layer.startEditing()
        for field, value in values.items():
            idx = self.layer.fields().indexOf(field)
            self.assertGreaterEqual(idx, 0, f"layer has no field {field!r}")
            self.layer.changeAttributeValue(self.fid[asset_id], idx, value)
        self.assertTrue(self.layer.commitChanges())

    def _feature(self, asset_id):
        return next(f for f in self.layer.getFeatures() if f["id"] == asset_id)

    def test_scalar_edits_reach_the_model(self):
        self._edit("a", name="Renamed", power=7.5, description="hello")
        asset = self.assets["A"]
        self.assertEqual(asset.name, "Renamed")
        self.assertEqual(asset.power, 7.5)
        self.assertEqual(asset.description, "hello")

    def test_enum_boolean_and_date_edits_reach_the_model(self):
        self._edit("a", state="OPTIONAL", aggregated="true", commissioningDate="2024-03-01")
        asset = self.assets["A"]
        self.assertEqual(asset.state.name, "OPTIONAL")
        self.assertIs(asset.aggregated, True)
        self.assertEqual(asset.commissioningDate, datetime.datetime(2024, 3, 1))

    def test_edit_survives_a_layer_refresh(self):
        # Edit Asset, Delete Asset, Browse ESDL etc. rebuild all layers from the model
        self._edit("a", power=7.5, description="hello")
        self.plugin.visualizer.refresh_layers()
        feature = self._feature("a")
        self.assertEqual(feature["power"], 7.5)
        self.assertEqual(feature["description"], "hello")

    def test_edit_is_exported(self):
        self._edit("a", power=7.5)
        self.assertIn('power="7.5"', self.esh.to_string())

    def test_clearing_a_text_cell_clears_the_model_value(self):
        self._edit("a", description="hello")
        self.assertEqual(self.assets["A"].description, "hello")
        self._edit("a", description=NULL)
        self.assertFalse(self.assets["A"].description)

    def test_invalid_value_is_rejected_and_layer_shows_model_value(self):
        # Enum columns are plain text in the layer, so any string can be typed
        self._edit("a", state="OPTIONAL")
        self.assertEqual(self.assets["A"].state.name, "OPTIONAL")
        self._edit("a", state="BROKEN")
        self.assertEqual(self.assets["A"].state.name, "OPTIONAL")
        self.assertEqual(self._feature("a")["state"], "OPTIONAL")


if __name__ == "__main__":
    unittest.main()
