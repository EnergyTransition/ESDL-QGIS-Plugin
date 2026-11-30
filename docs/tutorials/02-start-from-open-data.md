# Tutorial 2: Start a heat network from open data

The municipality wants a first sketch of a heat network that connects greenhouses around Delft to nearby heat sources, but there is no ESDL file yet. Instead of drawing every asset by hand, you use open reference data: greenhouses as heat demands and industrial and geothermal sites as heat sources. You load them in QGIS and turn them into ESDL assets in bulk.

## What you will do

1. Create a new ESDL file and add a background map.
2. Connect QGIS to the Warmteatlas WFS and load the greenhouse and heat source layers, restricted to the map extent.
3. Create heat demands from the greenhouse layer with **Convert from Layer**.
4. Map attributes such as `name` and `power` from source fields or QGIS expressions, and use **Check** to review skipped features and warnings.
5. Create heat sources from the source layer in the same way.
6. Export the result.

## Required data

All layers come from the RVO [Warmteatlas WFS](https://www.warmteatlas.nl/geoserver/WarmteAtlas/wfs).

| Purpose | Layer | Geometry | Useful fields |
|---|---|---|---|
| Heat demand | `Kassen` (greenhouses) | Polygons | `opp_m2`, `gas_m3`, `warmte_GJ` (annual heat demand) |
| Heat sources | `MT_WarmteBronnen` | Points | `BronNaam`, `TypeBron`, `MWth`, `MWth_max`, `status` |

Notes on the data:

- `Kassen` covers all of the Netherlands (about 12,000 features). Limit the layer to the map extent or select the features of interest before converting. Around Delft and Westland this still leaves well over a thousand greenhouses, so selecting a smaller area is advisable.
- `MT_WarmteBronnen` contains candidate sources near Delft, such as `Geothermie Delft` and `DSM Delft Permit BV`.
- `Kassen` provides an annual demand in GJ, not a power. `power` has to be derived with an assumption on full-load hours, for example `"warmte_GJ" * 1e9 / (3000 * 3600)` for 3000 hours (result in W).
- The layers are in EPSG:28992 (Dutch RD). The plugin reprojects to WGS84 during conversion, and polygons are converted to points.
- There are no heat pipe lines in the Warmteatlas, so the pipes are not part of this tutorial.

## What you will learn

- Loading a WFS layer in QGIS and limiting it to the area of interest.
- Bulk conversion from a layer, including polygons to points and reprojection.
- Mapping attributes with QGIS expressions.
- Reading the **Check** preview before converting.

<!-- ## Open questions

- One HeatingDemand per greenhouse polygon, or aggregate greenhouses first (for example per cluster) so the model stays small?
- Which full-load hours do we assume to derive `power`?
- Do we connect the converted assets in this tutorial, or leave that to Tutorial 1's workflow? -->
