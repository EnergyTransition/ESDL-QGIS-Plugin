"""
Non-modal dialog holding the action log. It lives as long as the loaded ESDL;
closing it only hides it, so earlier entries are kept.
"""

from datetime import datetime

from qgis.PyQt.QtWidgets import (
    QApplication,
    QDialog,
    QHBoxLayout,
    QPushButton,
    QTextEdit,
    QVBoxLayout,
)


class ActionLogDialog(QDialog):
    def __init__(self, energy_system_name: str = "", parent=None):
        super().__init__(parent)
        self.setWindowTitle(f"ESDL action log \u2014 {energy_system_name or '(unnamed)'}")
        self.setModal(False)
        self.resize(560, 360)

        layout = QVBoxLayout(self)
        self._log = QTextEdit()
        self._log.setReadOnly(True)
        layout.addWidget(self._log)

        buttons = QHBoxLayout()
        buttons.addStretch()
        copy_btn = QPushButton("Copy")
        copy_btn.setToolTip("Copy the whole log to the clipboard")
        copy_btn.clicked.connect(self._copy)
        buttons.addWidget(copy_btn)
        close_btn = QPushButton("Close")
        close_btn.clicked.connect(self.hide)
        buttons.addWidget(close_btn)
        layout.addLayout(buttons)

    def append_change(self, msg: str):
        """Append a timestamped entry to the action log."""
        ts = datetime.now().strftime("%Y-%m-%d %H:%M:%S")
        self._log.append(f"{ts}  {msg}")

    def _copy(self):
        QApplication.clipboard().setText(self._log.toPlainText())

    def show_log(self):
        self.show()
        self.raise_()
        self.activateWindow()
