"""
Toolbar shown while an ESDL is loaded: one equal-size icon button per action,
grouped by function with separators.
"""

import os

from qgis.PyQt.QtGui import QIcon
from qgis.PyQt.QtWidgets import QActionGroup, QToolBar, QAction

_ICON_DIR = os.path.join(os.path.dirname(os.path.dirname(__file__)), "icons", "toolbar")

# (key, text, tooltip, checkable); each button's icon is icons/toolbar/<key>.svg.
# None entries are separators between function groups.
_ACTIONS = (
    (
        "add_asset",
        "Add Asset",
        "Add Asset: click the map to place a new ESDL asset",
        True,
    ),
    (
        "edit_asset",
        "Edit Asset",
        "Edit Asset: click an asset on the map to open it in the ESDL Browser",
        True,
    ),
    (
        "move_asset",
        "Move Asset",
        "Move Asset: click an asset on the map, then drag its vertices or the whole asset",
        True,
    ),
    (
        "delete_asset",
        "Delete Asset",
        "Delete Asset: click an asset on the map to delete it",
        True,
    ),
    (
        "convert_layer",
        "Convert from Layer",
        "Convert from Layer (Beta): create ESDL assets in bulk from the features of "
        "another vector layer",
        False,
    ),
    None,
    (
        "add_connection",
        "Add Connection",
        "Add Connection: click two assets on the map to wire their ports",
        True,
    ),
    (
        "delete_connection",
        "Delete Connection",
        "Delete Connection: click an asset on the map to remove one of its connections",
        True,
    ),
    None,
    (
        "browse_esdl",
        "Browse ESDL",
        "Browse ESDL: inspect and edit ESDL object attributes and references",
        False,
    ),
    (
        "table_editor",
        "Table Editor",
        "Table Editor: edit asset attributes and configured references (e.g. "
        "costInformation) across all assets of the same type in one table",
        False,
    ),
    None,
    (
        "export",
        "Export",
        "Export as .esdl file",
        False,
    ),
    (
        "action_log",
        "Action Log",
        "Show the action log",
        False,
    ),
    (
        "close",
        "Close ESDL",
        "Close the loaded ESDL",
        False,
    ),
)


class ESDLToolbar(QToolBar):
    """
    Exposes its buttons as QActions by key (see :meth:`action`); the plugin
    connects each action's ``triggered`` signal. Map-tool actions are
    checkable and mutually exclusive, so the active ESDL tool stays highlighted;
    the plugin attaches them to map tools with ``QgsMapTool.setAction``.
    """

    def __init__(self, energy_system_name: str, parent=None):
        super().__init__(f"ESDL: {energy_system_name or '(unnamed)'}", parent)
        # Lets QGIS remember the toolbar position.
        self.setObjectName("ESDLToolbar")
        self._actions = {}
        self._tool_group = QActionGroup(self)
        self._tool_group.setExclusive(True)

        for entry in _ACTIONS:
            if entry is None:
                self.addSeparator()
                continue
            key, text, tooltip, checkable = entry
            icon = QIcon(os.path.join(_ICON_DIR, f"{key}.svg"))
            action = QAction(icon, text, self)
            action.setToolTip(tooltip)
            action.setCheckable(checkable)
            if checkable:
                self._tool_group.addAction(action)
            self.addAction(action)
            self._actions[key] = action

    def action(self, key: str) -> QAction:
        return self._actions[key]
