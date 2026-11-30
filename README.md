# ESDL QGIS Plugin

Load or create, visualize, edit, and export [ESDL](https://energytransition.github.io/) energy system files directly in QGIS.

## Requirements

- QGIS **3.44** — the plugin is developed and tested against this version only.
  It has **not** been tested on other QGIS 3.x releases or on QGIS 4.x, and may not work there.
- The [`pyESDL`](https://pypi.org/project/pyESDL/) package (and its dependencies), see [Dependencies](#dependencies) below.

## Installation

Pick one of the following, depending on your situation.

### Option 1: Install from a ZIP file

1. Download or clone this repository and compress the [`src/`](src) folder into a `.zip` file.
2. In QGIS, go to **Plugins → Manage and Install Plugins → Install from ZIP**, then select the file.
3. Install the Python dependencies (see [Dependencies](#dependencies)) before using the plugin.

### Option 2: Install from the official QGIS Plugin Repository

The plugin is currently published on [plugins.qgis.org](https://plugins.qgis.org/) as an experimental plugin. Experimental plugins are hidden by default, so you'll need to enable them first:

1. In QGIS, go to **Plugins → Manage and Install Plugins**.
2. Open the **Settings** tab.
3. Check **Show also Experimental Plugins**.
4. Switch to the **All** tab, search for **ESDL QGIS Plugin**, and install it.

### Option 3: Development setup (local development only)

```powershell
# Run once in an elevated PowerShell
$qgisPlugins = "C:\Users\<you>\AppData\Roaming\QGIS\QGIS3\profiles\default\python\plugins"

New-Item -ItemType SymbolicLink -Path "$qgisPlugins\ESDL-QGIS-Plugin" -Target "C:\path\to\ESDL-QGIS-Plugin\src"
```

Then install the dependencies (see below) and restart QGIS.

## Dependencies

The plugin requires `pyESDL` and its dependencies to be importable by QGIS's bundled Python interpreter. Today this means installing them globally into that interpreter using the **OSGeo4W Shell** (shipped with QGIS — search for it in the Start Menu):

```bat
pip install pyESDL>=26.9
```

Alternatively, navigate to the project root directory in the OSGeo4W Shell, and then install with:

```bat
pip install -r src/requirements.txt
```

Recommended: use `pip >= 26.2.2` ([security advisory](https://discuss.python.org/t/information-for-python-users-regarding-emudhra-emsign-ca-certificate-security-incident/109576)).

Restart QGIS afterwards and enable the plugin via **Plugins → Manage and Install Plugins**.

## Project Structure

```text
src/
├── __init__.py             # Plugin entry point — wires the toolbar, dialogs, importer, and visualizer together
├── esdl_io.py              # Local .esdl file import/export dialogs and new empty energy system creation
├── esdl_model.py           # Pure ESDL domain logic: ports/connections, asset creation, class discovery
├── esdl_ecore.py           # Generic pyecore introspection helpers shared by the ESDL Browser and Table Editor
├── esdl_visualize.py       # Renders the ESDL energy system as QGIS map layers and syncs edits back
├── layer_import.py         # Convert from Layer: geometry preparation and attribute mapping of external vector layers
├── esdl.png                # Plugin toolbar/menu icon
├── metadata.txt            # QGIS plugin metadata (name, version, author, description, etc.)
├── requirements.txt        # Python dependencies (pyESDL) to install into QGIS's bundled interpreter
├── LICENSE                 # Apache 2.0 license, duplicated here so it ships inside the installable plugin ZIP
├── icons/                  # Per-ESDL-class marker icons used on the map; toolbar/ holds custom toolbar button icons
└── ui/
    ├── intro_dialog.py         # Start screen for opening a local .esdl file or creating a new one
    ├── toolbar.py              # ESDL toolbar: grouped icon buttons for asset/connection actions, ESDL Browser, Table Editor, export, log, close
    ├── action_log_dialog.py    # Non-modal action log dialog opened from the toolbar
    ├── add_asset_dialog.py     # Add Asset flow dialogs
    ├── convert_layer_dialog.py # Convert from Layer dialog: bulk-create assets from another vector layer
    ├── connection_dialogs.py   # Add/Delete Connection flow dialogs
    ├── esdl_browser_dialog.py  # Generic ESDL object browser/editor
    ├── table_editor_dialog.py  # Bulk attribute/reference editor across all assets of one type
    └── map_tools.py            # Map canvas tools for geometry capture and asset/port picking
```

## Development

### Linting & Formatting

This project uses [ruff](https://docs.astral.sh/ruff/) for linting and formatting. Configuration lives in [`pyproject.toml`](pyproject.toml).

Install it in a virtual environment, separate from the QGIS Python interpreter:

```bash
python -m venv .venv
.venv\Scripts\activate      # Windows
# source .venv/bin/activate   # macOS/Linux

pip install -r requirements-dev.txt
```

Then, from the project root, run:

```bash
ruff check .          # lint
ruff format .         # auto-format
```

### Security Scanning

This project uses [Bandit](https://bandit.readthedocs.io/) to catch common Python security issues (e.g. silently swallowed exceptions, unsafe deserialization) before publishing to the [QGIS Plugin Repository](https://plugins.qgis.org/), which runs its own Bandit scan on every upload.

With the dev dependencies installed (see [Linting & Formatting](#linting--formatting) above), run:

```bash
bandit -r src
```

A [GitHub Actions workflow](.github/workflows/lint.yml) runs ruff and Bandit on every push.

### Tests

Unit tests use `unittest` and need QGIS's Python interpreter (with pyESDL installed). From the project root, e.g. with OSGeo4W:

```bash
C:\OSGeo4W\bin\python-qgis-ltr.bat -m unittest discover -s tests -t .
```

A [GitHub Actions workflow](.github/workflows/test.yml) runs the tests on every pull request in the official `qgis/qgis` Docker image.

## Tutorials

Step-by-step tutorials for district heating design are in [docs/tutorials](docs/tutorials/README.md). They use the example ESDL file [Delft_TPSC.esdl](docs/tutorials/data/Delft_TPSC.esdl).

## Contributions

### Bug reports and feature requests

- Open an issue on GitHub with:
  - A descriptive title and clear description
  - A relevant label (`bug`, `enhancement`, `documentation`, etc.)
  - An assignee if you have write access

### Making Changes

- Submit a pull request with your changes
- Follow the existing [project structure](#project-structure) as much as possible
- Include clear commit messages
- Test your changes with QGIS before submitting
- Lint and format your code with [ruff](#linting--formatting) before submitting
- Run a [Bandit security scan](#security-scanning) before submitting

### Releases

Maintainers should follow this release workflow:

1. **Version bump**: Update the version in [`src/metadata.txt`](src/metadata.txt) following [semantic versioning](https://semver.org/)
2. **Git tag**: Create a git semantic tag
3. **Release notes**: Create a release on GitHub with a summary of changes

## License

[Apache 2.0](LICENSE)