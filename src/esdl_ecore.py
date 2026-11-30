"""
Pure pyecore meta-model introspection utilities — no QGIS imports.

Generic helpers for reading and writing primitive EAttribute values on any
pyecore-backed ESDL object.
"""

import datetime
import logging
import uuid
from collections import namedtuple

from pyecore.ecore import EAttribute, ECollection, EClass, EEnum, EReference

import esdl

logger = logging.getLogger(__name__)

AttributeDescriptor = namedtuple(
    "AttributeDescriptor", ["name", "value", "is_enum", "enum_options"]
)


def describe_asset_attributes(asset, exclude=frozenset()):
    """
    Introspect *asset*'s pyecore meta-model and return one AttributeDescriptor
    per primitive EAttribute, skipping names in *exclude* and derived/computed
    attributes.

    *exclude* is caller-defined (e.g. the standard, non-ESDL fields a QGIS
    layer already carries) — this module has no opinion on layer schemas.
    """
    descriptors = []
    seen = set()
    for eattribute in type(asset).eClass.eAllStructuralFeatures():
        name = eattribute.name
        if name in exclude or name in seen:
            continue
        if not isinstance(eattribute, EAttribute):
            continue  # skip EReference — those are links to other objects
        if getattr(eattribute, "derived", False):
            continue  # skip computed/derived attributes
        seen.add(name)

        value = getattr(asset, name, None)
        etype = getattr(eattribute, "eType", None)
        is_enum = isinstance(etype, EEnum)
        enum_options = [lit.name for lit in etype.eLiterals] if is_enum else None
        descriptors.append(AttributeDescriptor(name, value, is_enum, enum_options))
    return descriptors


def coerce_attr_value(value, is_enum: bool = False):
    """
    Coerce a raw ESDL attribute *value* to a plain Python value suitable for
    storage in a single text/number attribute-table cell: enum literals
    become their string name, booleans become lowercase "true"/"false"
    strings, numbers pass through unchanged, and anything else is stringified.
    """
    if is_enum:
        return getattr(value, "name", str(value)) if value is not None else ""
    if isinstance(value, bool):
        return str(value).lower()
    if isinstance(value, (int, float)):
        return value if value is not None else 0
    return str(value) if value is not None else ""


def set_esdl_attr(asset, name: str, raw_value) -> None:
    """
    Write a value back to a pyESDL asset attribute, coercing *raw_value*
    (typically a string from an edited attribute table cell) to the attribute's current
    Python type. Silently skips on error.
    """
    current = getattr(asset, name, None)
    try:
        if isinstance(current, bool):
            setattr(asset, name, str(raw_value).lower() == "true")
        elif isinstance(current, int):
            setattr(asset, name, int(raw_value))
        elif isinstance(current, float):
            setattr(asset, name, float(raw_value))
        elif current is not None and not isinstance(current, str):
            # Likely an Enum — look up by name string
            enum_cls = type(current)
            setattr(asset, name, enum_cls.from_string(str(raw_value)))
        else:
            setattr(asset, name, str(raw_value) if raw_value is not None else None)
    except Exception as exc:
        # non-critical; leave the original value unchanged
        logger.debug("Could not set attribute %r on %r: %s", name, asset, exc)


# ---------------------------------------------------------------------------
# Typed value conversion (Convert from Layer flow, Attribute Table sync)
#
# Terminology used below (the same word means different things in QGIS and ESDL):
#   asset / object   a pyESDL instance, e.g. a HeatingDemand.
#   eattribute       an attribute *definition* from the ESDL meta-model: its name,
#                    type and multiplicity, e.g. "power: EDouble". It is an
#                    EAttribute object, not a value. Get one with
#                    obj.eClass.findEStructuralFeature("power"). (pyecore calls
#                    EAttributes and EReferences "structural features", hence
#                    that method name.)
#   ereference       likewise a definition, of a link to another object, e.g.
#                    "asset" on Area or "geometry" on an asset (an EReference).
#                    Not handled by the typed value conversion below.
#   value            what an asset holds for an eattribute, e.g. 7.5.
#   raw value        a value from outside ESDL, e.g. a QGIS cell: any type, not
#                    yet converted.
#   QGIS feature     one row of a QGIS layer, i.e. one asset on the map.
#   QGIS field       one column of a layer; its cells hold the values of the
#                    eattribute with the same name, one per asset.
# ---------------------------------------------------------------------------

_TRUE_STRINGS = frozenset({"true", "t", "yes", "y", "1"})
_FALSE_STRINGS = frozenset({"false", "f", "no", "n", "0"})


def settable_eattributes(class_name: str, exclude=frozenset()):
    """
    Return the eattributes (EAttribute definitions) of ESDL class *class_name*
    that can be set from external data, skipping derived ones and the names in
    *exclude*. Inherited eattributes come first, as in the meta-model.

    *class_name*: name of an ESDL class, e.g. "HeatingDemand".
    """
    eclass = esdl.getEClassifier(class_name).eClass
    result = []
    seen = set()
    for eattribute in eclass.eAllStructuralFeatures():
        if not isinstance(eattribute, EAttribute) or getattr(eattribute, "derived", False):
            continue
        if eattribute.name in exclude or eattribute.name in seen:
            continue
        seen.add(eattribute.name)
        result.append(eattribute)
    return result


def eattribute_type_label(eattribute) -> str:
    """Short type label for *eattribute*, e.g. 'EDouble', 'enum', 'enum list'."""
    if isinstance(eattribute.eType, EEnum):
        return "enum list" if eattribute.many else "enum"
    return eattribute.eType.name


def is_empty_value(raw) -> bool:
    """True for None, Qt null variants/dates and blank strings."""
    if raw is None:
        return True
    is_null = getattr(raw, "isNull", None)
    if callable(is_null) and is_null():
        return True
    return isinstance(raw, str) and not raw.strip()


def _to_enum_literal(etype, raw):
    text = str(raw).strip()
    for lit in etype.eLiterals:
        if lit.name.upper() == text.upper():
            return lit
    raise ValueError(f"'{text}' is not one of {[lit.name for lit in etype.eLiterals]}")


def _to_bool(raw) -> bool:
    if isinstance(raw, bool):
        return raw
    if isinstance(raw, (int, float)) and raw in (0, 1):
        return bool(raw)
    text = str(raw).strip().lower()
    if text in _TRUE_STRINGS:
        return True
    if text in _FALSE_STRINGS:
        return False
    raise ValueError(f"'{raw}' is not a boolean")


def _to_int(raw) -> int:
    if isinstance(raw, bool):
        raise ValueError(f"'{raw}' is not an integer")
    if isinstance(raw, int):
        return raw
    value = float(str(raw).strip()) if not isinstance(raw, float) else raw
    if not value.is_integer():
        raise ValueError(f"'{raw}' is not a whole number")
    return int(value)


def _to_float(raw) -> float:
    if isinstance(raw, bool):
        raise ValueError(f"'{raw}' is not a number")
    if isinstance(raw, (int, float)):
        return float(raw)
    return float(str(raw).strip().replace(",", "."))


def _to_datetime(raw) -> datetime.datetime:
    if isinstance(raw, datetime.datetime):
        return raw
    if isinstance(raw, datetime.date):
        return datetime.datetime(raw.year, raw.month, raw.day)
    # QDateTime / QDate coming from QGIS date fields
    for attr in ("toPyDateTime", "toPyDate"):
        fn = getattr(raw, attr, None)
        if callable(fn):
            return _to_datetime(fn())
    try:
        return datetime.datetime.fromisoformat(str(raw).strip())
    except ValueError:
        raise ValueError(f"'{raw}' is not an ISO date (YYYY-MM-DD[THH:MM:SS])") from None


def coerce_for_eattribute(eattribute, raw):
    """
    Convert a raw value to the Python value that *eattribute* expects.

    *eattribute*: the EAttribute definition (not a value), e.g.
        asset.eClass.findEStructuralFeature("power").
    *raw*: the value to convert, e.g. a QGIS cell or expression result. Numbers,
        booleans, dates and enum literals may arrive as text.

    Returns the converted value: a float, int, bool, datetime, enum literal or
    str as declared; for a multi-valued enum a list of literals, parsed from a
    list or a comma/semicolon-separated string. Returns None when *raw* is
    empty (see is_empty_value), meaning "leave the attribute unset".

    Raises ValueError when *raw* cannot be converted.
    """
    if is_empty_value(raw):
        return None
    etype = eattribute.eType
    if isinstance(etype, EEnum):
        if eattribute.many:
            items = raw if isinstance(raw, (list, tuple)) else str(raw).replace(";", ",").split(",")
            return [_to_enum_literal(etype, item) for item in items if str(item).strip()]
        return _to_enum_literal(etype, raw)
    if eattribute.many:
        raise ValueError(f"multi-valued attribute type {etype.name} is not supported")
    py_type = getattr(etype, "eType", None)
    try:
        if py_type is bool:
            return _to_bool(raw)
        if py_type is int:
            return _to_int(raw)
        if py_type is float:
            return _to_float(raw)
        if py_type is datetime.datetime:
            return _to_datetime(raw)
    except (TypeError, ValueError) as exc:
        raise ValueError(str(exc) or f"cannot convert '{raw}' to {etype.name}") from None
    return str(raw)


def assign_eattribute(obj, eattribute, value) -> None:
    """
    Store *value* in the eattribute *eattribute* of *obj*.

    *obj*: the pyESDL object to change, e.g. a HeatingDemand.
    *eattribute*: the EAttribute definition that says which attribute to set
        (not a value), e.g. obj.eClass.findEStructuralFeature("power").
    *value*: an already converted Python value of the type *eattribute*
        declares (see coerce_for_eattribute); a list for a multi-valued
        eattribute. None resets the attribute to its ESDL default, which the
        export omits.

    Does not convert or validate: a value of the wrong type is rejected by
    pyecore with its own error. Use set_eattribute_from_value() to start from
    a raw value and an attribute name.
    """
    if eattribute.many:
        collection = obj.eGet(eattribute)
        collection.clear()
        if value is not None:
            collection.extend(value)
    else:
        obj.eSet(eattribute, eattribute.get_default_value() if value is None else value)


def set_eattribute_from_value(obj, name: str, raw) -> None:
    """
    Set the attribute called *name* on *obj* from a raw value, converting it to
    the type the ESDL meta-model declares for that attribute.

    *obj*: the pyESDL object to change, e.g. a HeatingDemand.
    *name*: the attribute's name, e.g. "power", which is also the name of the
        QGIS field (column) that holds it.
    *raw*: the value to set, e.g. a QGIS cell; text such as "7,5", "yes" or
        "2024-03-01" is converted. An empty value (None, QGIS NULL or blank
        text) resets the attribute to its ESDL default.

    Raises ValueError, leaving *obj* unchanged, when *name* is not an editable
    attribute of *obj* (unknown, derived or a reference such as "geometry") or
    when *raw* cannot be converted.
    """
    eattribute = obj.eClass.findEStructuralFeature(name)
    if not isinstance(eattribute, EAttribute) or getattr(eattribute, "derived", False):
        raise ValueError(f"{obj.eClass.name} has no editable attribute '{name}'")
    assign_eattribute(obj, eattribute, coerce_for_eattribute(eattribute, raw))


# ---------------------------------------------------------------------------
# Dict-based descriptors used by the ESDL Browser dialog (ui/esdl_browser_dialog.py)
# ---------------------------------------------------------------------------


def get_asset_attributes(asset):
    """Return a sorted list of attribute descriptor dicts for *asset*."""
    attributes = []
    for x in asset.eClass.eAllStructuralFeatures():
        if not isinstance(x, EAttribute):
            continue
        attr = {
            "name": x.name,
            "type": x.eType.name,
            "many": x.many,
            "required": x.required or x.lowerBound > 0,
            "doc": x.__doc__,
        }
        value = asset.eGet(x)
        if value is not None:
            if x.many and isinstance(value, ECollection):
                if isinstance(x.eType, EEnum):
                    attr["value"] = [v.name for v in value]
                else:
                    try:
                        attr["value"] = [x.eType.to_string(v) for v in value]
                    except Exception:
                        attr["value"] = [str(v) for v in value]
            else:
                try:
                    attr["value"] = x.eType.to_string(value)
                except Exception:
                    attr["value"] = str(value)
        else:
            attr["value"] = None

        if isinstance(x.eType, EEnum):
            attr["type"] = "EEnum"
            attr["options"] = [lit.name for lit in x.eType.eLiterals]
            dv = x.eType.default_value
            attr["default"] = dv.name if dv is not None else None
        elif x.eType.name == "EBoolean":
            attr["type"] = "EBoolean"
            attr["options"] = ["true", "false"]
            dv = x.eType.default_value
            try:
                attr["default"] = x.eType.to_string(dv) if dv is not None else "false"
            except Exception:
                attr["default"] = "false"
        else:
            dv = x.eType.default_value
            try:
                attr["default"] = x.eType.to_string(dv) if dv is not None else None
            except Exception:
                attr["default"] = None

        attributes.append(attr)

    return sorted(attributes, key=lambda a: a["name"])


def get_asset_references(asset):
    """Return a list of reference descriptor dicts for *asset*."""
    references = []
    for x in asset.eClass.eAllStructuralFeatures():
        if not isinstance(x, EReference):
            continue
        ref = {
            "name": x.name,
            "type": x.eType.eClass.name,
            "many": x.many,
            "required": x.required,
            "containment": x.containment,
            # eopposite: this reference is the non-containment side of a
            # containment pair — it is managed automatically by pyecore.
            "eopposite": bool(x.eOpposite and x.eOpposite.containment),
            "types": find_types(x),
            "doc": x.__doc__,
        }
        references.append(ref)
    return references


def find_types(reference):
    """Return a sorted list of concrete type names assignable to *reference*."""
    subtypes = []
    try:
        for eclassifier in esdl.eClass.eClassifiers:
            if isinstance(eclassifier, EClass):
                if (
                    reference.eType.eClass in eclassifier.eAllSuperTypes()
                    and not eclassifier.abstract
                ):
                    subtypes.append(eclassifier.name)
        if not reference.eType.eClass.abstract:
            name = reference.eType.eClass.name
            if name not in subtypes:
                subtypes.append(name)
    except Exception as exc:
        logger.debug("Could not resolve subtypes for reference %r: %s", reference, exc)
    subtypes.sort()
    return subtypes


def instantiate_type(class_name):
    """Return a new instance of the pyESDL class named *class_name*."""
    return esdl.getEClassifier(class_name)()


def find_reachable_of_types(root, types):
    """
    Return all EObjects in *root*'s containment tree whose eClass.name is in
    *types*. Used for building cross-reference candidate lists.
    """
    type_set = set(types)
    return [inst for inst in root.eAllContents() if inst.eClass.name in type_set]


def object_repr(obj):
    """Return a short human-readable label for an EObject."""
    if obj is None:
        return "(none)"
    name = getattr(obj, "name", None)
    if name is not None:
        return str(name)
    oid = getattr(obj, "id", None)
    if oid is not None:
        return f"{obj.eClass.name} ({str(oid)[:8]}\u2026)"
    return obj.eClass.name


# ---------------------------------------------------------------------------
# Reference-path resolution (bulk reference editing)
# ---------------------------------------------------------------------------


def resolve_path(obj, path, create_missing=False):
    """
    Walk a fixed *path* of single-valued containment references starting at
    *obj*, returning the object found at the end of the path (or None).

    *path* is a list of dicts ``{"ref_name": str, "type_name": str}`` — the
    same shape produced by the reference-path picker UI. ``type_name`` is
    the concrete type to instantiate for that segment if it is missing and
    *create_missing* is True.

    Returns None if *obj* is None, a segment's reference is not found, or a
    segment is unset and *create_missing* is False.
    """
    current = obj
    for seg in path:
        if current is None:
            return None
        ereference = current.eClass.findEStructuralFeature(seg["ref_name"])
        if ereference is None:
            return None
        value = current.eGet(ereference)
        if value is None:
            if not create_missing:
                return None
            value = instantiate_type(seg["type_name"])
            if hasattr(value, "id"):
                value.id = str(uuid.uuid4())
            current.eSet(ereference, value)
        current = value
    return current


def clear_path_leaf(obj, path):
    """
    Unset the reference at the end of *path* — i.e. resolve everything up to
    (but not including) the last segment, then clear that segment's
    containment reference on the resulting parent object.

    Returns True if the leaf was cleared, False if *path* is empty or an
    earlier segment could not be resolved (nothing to clear).
    """
    if not path:
        return False
    parent = resolve_path(obj, path[:-1], create_missing=False)
    if parent is None:
        return False
    ereference = parent.eClass.findEStructuralFeature(path[-1]["ref_name"])
    if ereference is None:
        return False
    parent.eSet(ereference, None)
    return True


# ---------------------------------------------------------------------------
# Quantity & Unit (QaU) picker support
# ---------------------------------------------------------------------------
#
# ESDL cost/profile values reference a physical quantity + unit either via an
# inline `QuantityAndUnitType` definition, or a `QuantityAndUnitReference`
# wrapper pointing at a shared `QuantityAndUnitType` registered once under
# `energySystemInformation.quantityAndUnits.quantityAndUnit`. The helpers
# below let the UI offer a dropdown of those registered definitions instead
# of generic reference-tree navigation.


def list_registered_quantity_and_units(energy_system):
    """
    Return the shared QuantityAndUnitType definitions registered at
    energySystemInformation.quantityAndUnits.quantityAndUnit, or [] if that
    container doesn't exist on *energy_system*.
    """
    esi = getattr(energy_system, "energySystemInformation", None)
    if esi is None:
        return []
    container = getattr(esi, "quantityAndUnits", None)
    if container is None:
        return []
    return list(container.quantityAndUnit)


def qau_label(qau) -> str:
    """Short human-readable label for a QuantityAndUnitType."""
    if qau is None:
        return "(none)"
    description = getattr(qau, "description", None)
    if description:
        label = description
    else:
        physical_quantity = getattr(qau, "physicalQuantity", None)
        unit = getattr(qau, "unit", None)
        label = f"{physical_quantity or '?'} [{unit or '?'}]"
    per_unit = getattr(qau, "perUnit", None)
    if per_unit and str(per_unit) != "NONE":
        label += f"  per {per_unit}"
    return label


def resolve_qau_target(qau):
    """
    Given a profileQuantityAndUnit-style value (either a
    QuantityAndUnitReference wrapper or an inline QuantityAndUnitType),
    return the actual QuantityAndUnitType in use, or None.
    """
    if qau is None:
        return None
    if isinstance(qau, esdl.QuantityAndUnitReference):
        return qau.reference
    return qau


def set_qau_reference(obj, ref_name: str, qau_type_obj):
    """
    Set obj.<ref_name> (e.g. "profileQuantityAndUnit") to reference
    *qau_type_obj* — a shared QuantityAndUnitType — by wrapping it in a
    QuantityAndUnitReference (creating one, or reusing the existing wrapper
    if the reference already holds one).
    """
    ereference = obj.eClass.findEStructuralFeature(ref_name)
    if ereference is None:
        return False
    current = obj.eGet(ereference)
    if isinstance(current, esdl.QuantityAndUnitReference):
        current.reference = qau_type_obj
    else:
        wrapper = esdl.QuantityAndUnitReference()
        wrapper.reference = qau_type_obj
        obj.eSet(ereference, wrapper)
    return True
