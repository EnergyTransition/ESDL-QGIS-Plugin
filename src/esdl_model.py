"""
Pure pyESDL model operations — no QGIS imports.

Houses ESDL domain logic that operates purely on pyESDL/pyecore objects:
port/connection topology, plus asset-creation, port/area-attachment and
class-discovery helpers used by the Add Asset flow.
"""

import logging
import uuid
from collections import OrderedDict, namedtuple

from pyecore.ecore import EReference

from esdl import esdl

from .esdl_ecore import assign_eattribute

logger = logging.getLogger(__name__)


def iter_port_connections(assets_by_class: dict):
    """
    Yield (in_port, in_asset, out_port, out_asset) for every InPort -> OutPort
    `connectedTo` link found across all assets in *assets_by_class* (a
    class_name -> [{"asset": ..., "area_name": ...}, ...] mapping, as produced
    by esdl_visualize._collect_assets).

    Each connection is yielded exactly once, even though it is discoverable
    from either port's perspective.
    """
    seen = set()
    for entries in assets_by_class.values():
        for entry in entries:
            asset = entry["asset"]
            ports = getattr(asset, "port", None)
            if not ports:
                continue
            for port in ports:
                if type(port).__name__ != "InPort":
                    continue
                connected = getattr(port, "connectedTo", None)
                # connectedTo is an EOrderedSet (iterable) or single ref
                targets = (
                    list(connected)
                    if hasattr(connected, "__iter__")
                    else ([connected] if connected is not None else [])
                )
                for out_port in targets:
                    key = (
                        getattr(port, "id", id(port)),
                        getattr(out_port, "id", id(out_port)),
                    )
                    if key in seen:
                        continue
                    seen.add(key)
                    try:
                        out_asset = out_port.eContainer()
                    except Exception:
                        out_asset = None
                    if out_asset is None:
                        continue
                    yield port, asset, out_port, out_asset


# ---------------------------------------------------------------------------
# Asset creation
# ---------------------------------------------------------------------------


def make_temp_asset(class_name: str):
    """
    Instantiate a no-arg pyESDL asset of *class_name* for attribute
    introspection only (e.g. to list its EAttributes before any geometry or
    name is known). Returns None if the class cannot be instantiated.
    """
    try:
        cls = getattr(esdl, class_name)
        return cls()
    except Exception:
        return None


def create_asset_with_geom(
    class_name: str, name: str, esdl_geom, attrs: dict = None, asset_id: str = None
):
    """
    Instantiate a new pyESDL asset of *class_name* with *asset_id* (a new
    UUID when omitted) and assign the given pre-built *esdl_geom* object
    (Point, Line, or Polygon).

    Returns the new pyESDL asset object.
    """
    cls = getattr(esdl, class_name)
    asset = cls(id=asset_id or str(uuid.uuid4()), name=name)
    asset.geometry = esdl_geom
    if attrs:
        for k, v in attrs.items():
            try:
                setattr(asset, k, v)
            except Exception as exc:
                logger.debug("Could not set attribute %r=%r on new asset: %s", k, v, exc)
    return asset


def apply_typed_attributes(asset, attrs: dict) -> None:
    """
    Assign already-converted values (see esdl_ecore.coerce_for_eattribute) to
    *asset*, keyed by attribute name. Supports multi-valued attributes.
    """
    for name, value in attrs.items():
        eattribute = asset.eClass.findEStructuralFeature(name)
        if eattribute is None:
            logger.debug("Unknown attribute %r on %s", name, asset.eClass.name)
            continue
        try:
            assign_eattribute(asset, eattribute, value)
        except Exception as exc:
            logger.debug("Could not set attribute %r=%r on new asset: %s", name, value, exc)


def add_default_ports(asset):
    """
    Inspect the asset's meta-model for a 'port' EReference and, if found,
    append one InPort and one OutPort with fresh UUIDs.

    Returns the list of added ports (may be empty if the asset has no ports).
    """
    try:
        has_port = any(
            f.name == "port" and isinstance(f, EReference)
            for f in type(asset).eClass.eAllStructuralFeatures()
        )
    except Exception:
        has_port = hasattr(asset, "port")

    if not has_port:
        return []

    in_port = esdl.InPort(id=str(uuid.uuid4()), name="In")
    out_port = esdl.OutPort(id=str(uuid.uuid4()), name="Out")
    try:
        asset.port.append(in_port)
        asset.port.append(out_port)
        return [in_port, out_port]
    except Exception:
        return []


# ---------------------------------------------------------------------------
# Area attachment
# ---------------------------------------------------------------------------


def attach_to_area(asset, area):
    """Append *asset* to the given ESDL area's asset collection."""
    area.asset.append(asset)


# ---------------------------------------------------------------------------
# Port connection wiring (Add/Delete Connection flow)
# ---------------------------------------------------------------------------


def get_connectable_ports(asset):
    """Return *(out_ports, in_ports)* lists extracted from an asset's port collection."""
    out_ports, in_ports = [], []
    try:
        for port in asset.port:
            if isinstance(port, esdl.OutPort):
                out_ports.append(port)
            elif isinstance(port, esdl.InPort):
                in_ports.append(port)
    except Exception as exc:
        logger.debug("Could not read ports from %r: %s", asset, exc)
    return out_ports, in_ports


def connect_ports(out_port, in_port):
    """
    Wire an OutPort to an InPort via the ESDL connectedTo reference.
    This is the canonical ESDL topology link: Asset\u2192OutPort\u2192InPort\u2190Asset.
    Port order is always normalised by the caller (ConnectPortsDialog).
    """
    out_port.connectedTo.append(in_port)


def disconnect_ports(out_port, in_port):
    """Remove the connectedTo link between *out_port* and *in_port*."""
    try:
        out_port.connectedTo.remove(in_port)
    except Exception as exc:
        logger.debug("Could not disconnect %r from %r: %s", out_port, in_port, exc)


def get_asset_connections(asset):
    """
    Return a list of *(out_port, in_port, out_asset, in_asset)* tuples for
    every connection involving *asset* \u2014 both outgoing (asset owns the
    OutPort) and incoming (asset owns the InPort).
    """
    out_ports, in_ports = get_connectable_ports(asset)
    connections = []

    for out_port in out_ports:
        try:
            targets = list(out_port.connectedTo)
        except Exception as exc:
            logger.debug("Could not read connectedTo on out_port %r: %s", out_port, exc)
            continue
        for in_port in targets:
            try:
                in_asset = in_port.eContainer()
            except Exception:
                in_asset = None
            connections.append((out_port, in_port, asset, in_asset))

    for in_port in in_ports:
        try:
            sources = list(in_port.connectedTo)
        except Exception as exc:
            logger.debug("Could not read connectedTo on in_port %r: %s", in_port, exc)
            continue
        for out_port in sources:
            try:
                out_asset = out_port.eContainer()
            except Exception:
                out_asset = None
            connections.append((out_port, in_port, out_asset, asset))

    return connections


# ---------------------------------------------------------------------------
# Asset removal (Delete Asset flow and deletions made with QGIS's own tools)
# ---------------------------------------------------------------------------

# Everything restore_asset() needs to put a detached asset back: the object that
# contained it (e.g. an Area), the containment reference it was held by (e.g.
# Area.asset, an EReference definition, not a QGIS feature), its position in
# that reference, and the port links it had.
DetachedAsset = namedtuple("DetachedAsset", ["asset", "container", "ereference", "index", "links"])


def detach_asset(asset) -> DetachedAsset:
    """
    Remove *asset* from the energy system and disconnect its ports from all
    other assets. Disconnecting matters: a port left pointing at a removed
    port is drawn as a ghost connection and exported as an empty
    `connectedTo=""`.

    Returns a DetachedAsset for restore_asset().
    """
    links, seen = [], set()
    for out_port, in_port, _out_asset, _in_asset in get_asset_connections(asset):
        if (id(out_port), id(in_port)) not in seen:
            seen.add((id(out_port), id(in_port)))
            links.append((out_port, in_port))
    for out_port, in_port in links:
        disconnect_ports(out_port, in_port)

    container = asset.eContainer()
    ereference = asset.eContainmentFeature()
    index = None
    if container is not None and ereference is not None:
        if ereference.many:
            collection = container.eGet(ereference)
            index = collection.index(asset)
            collection.remove(asset)
        else:
            container.eSet(ereference, None)
    return DetachedAsset(asset, container, ereference, index, links)


def restore_asset(detached: DetachedAsset) -> None:
    """Undo detach_asset(): re-insert the asset where it was and reconnect its ports."""
    if detached.container is not None and detached.ereference is not None:
        if detached.ereference.many:
            collection = detached.container.eGet(detached.ereference)
            collection.insert(min(detached.index, len(collection)), detached.asset)
        else:
            detached.container.eSet(detached.ereference, detached.asset)
    for out_port, in_port in detached.links:
        connect_ports(out_port, in_port)


# ---------------------------------------------------------------------------
# Class discovery
# ---------------------------------------------------------------------------


def list_asset_classes_grouped():
    """
    Return an OrderedDict mapping capability group name to a sorted list of
    instantiable ESDL asset class names.

    Groups follow the ESDL capability hierarchy:
      Consumer, Producer, Storage, Conversion, Transport, Other.
    """
    try:
        groups = OrderedDict(
            [
                ("Consumer", []),
                ("Producer", []),
                ("Storage", []),
                ("Conversion", []),
                ("Transport", []),
                ("Other", []),
            ]
        )
        cap_bases = [
            ("Consumer", getattr(esdl, "Consumer", None)),
            ("Producer", getattr(esdl, "Producer", None)),
            ("Storage", getattr(esdl, "Storage", None)),
            ("Conversion", getattr(esdl, "Conversion", None)),
            ("Transport", getattr(esdl, "Transport", None)),
        ]
        base = esdl.Asset
        for name in sorted(dir(esdl)):
            cls = getattr(esdl, name, None)
            if not (isinstance(cls, type) and issubclass(cls, base) and cls is not base):
                continue
            placed = False
            for group_name, group_base in cap_bases:
                if group_base is not None and issubclass(cls, group_base):
                    groups[group_name].append(name)
                    placed = True
                    break
            if not placed:
                groups["Other"].append(name)
        return OrderedDict((k, v) for k, v in groups.items() if v)
    except Exception:
        return {"All": []}


def list_present_asset_classes_grouped(energy_system):
    """
    Like list_asset_classes_grouped(), but filtered to class names that have
    at least one instance in *energy_system*. Used by the Table Editor,
    where an empty class would just produce an empty table.
    """
    present = {inst.eClass.name for inst in energy_system.eAllContents()}
    groups = list_asset_classes_grouped()
    filtered = OrderedDict()
    for group_name, class_names in groups.items():
        remaining = [c for c in class_names if c in present]
        if remaining:
            filtered[group_name] = remaining
    return filtered


# ---------------------------------------------------------------------------
# Table Editor configuration
# ---------------------------------------------------------------------------

# Each entry describes one top-level, single-valued containment reference
# that the Table Editor (ui.table_editor_dialog.TableEditorDialog) can
# flatten into a table. To support bulk-editing another reference, add an
# entry here — no other code changes are needed.
#
#   label              - shown as the tree root label.
#   ref_name           - the EReference name on the asset (e.g. "costInformation").
#   type_name          - concrete type to instantiate if the reference is unset.
#   default_child_type - concrete type to use for that reference's own
#                        single-valued containment sub-references (ESDL cost
#                        fields are typed as abstract `Cost`; SingleValue —
#                        a scalar amount + unit — is the common case).
BULK_EDIT_REFERENCES = [
    {
        "label": "Cost Information",
        "ref_name": "costInformation",
        "type_name": "CostInformation",
        "default_child_type": "SingleValue",
    },
]


# ---------------------------------------------------------------------------
# Geometry type hints
# ---------------------------------------------------------------------------

# Maps asset class names to their expected geometry type.
# Default (for any class not listed here) is 'Point'.
# Extend this dict to support new asset types without touching UI code.
ASSET_GEOM_HINTS: dict = {
    # Line geometry
    "Pipe": "Line",
    "ElectricityCable": "Line",
    "HeatNetworkPipe": "Line",
    # Polygon geometry
    "PVPark": "Polygon",
    "WindPark": "Polygon",
    "FossilFuelPlant": "Polygon",
}


def geom_hint_for_class(class_name: str) -> str:
    """Return the expected geometry type ('Point', 'Line', 'Polygon') for *class_name*."""
    return ASSET_GEOM_HINTS.get(class_name, "Point")
