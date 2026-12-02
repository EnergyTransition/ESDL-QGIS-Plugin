# Tutorial 2: Start a heat network from open data

The municipality is exploring whether greenhouses could be supplied by a heat network fed by nearby heat sources. There is no ESDL file yet. Instead of drawing every asset by hand, you use open reference data: greenhouses as heat demands and geothermal sites as heat sources. You load them in QGIS and turn them into ESDL assets in bulk. The result is the starting point of a network sketch: demand and supply candidates, ready to be connected with the workflow from [Tutorial 1](01-explore-and-extend.md).

## What you will learn

- Loading a WFS layer in QGIS and selecting features by hand or by expression.
- Bulk conversion from a layer, including polygons to points and reprojection.
- Mapping attributes with source fields, constants and QGIS expressions.
- Reading the **Check** preview before converting.

## Required data

All layers come from the RVO [Warmteatlas WFS](https://www.warmteatlas.nl/geoserver/WarmteAtlas/wfs).

| Purpose | Layer | Geometry | Useful fields |
|---|---|---|---|
| Heat demand | `Kassen` (greenhouses) | Polygons | `gml_id`, `opp_m2` (floor area in m²) |
| Heat sources | `MT_WarmteBronnen` | Points | `TypeBron` (source type), `MWth`, `MWth_max` (capacity in MW) |

Notes on the data:

- The layers are in EPSG:28992 (Amersfoort / RD New). The plugin reprojects to WGS84 during conversion.
- The Warmteatlas contains no heat pipe lines, so pipes are not part of this tutorial.

## 1. Add the Warmteatlas WFS connection

In the QGIS **Browser** panel, right-click **WFS / OGC API - Features** and choose **New Connection...**. Enter:

- **Name:** `WarmteAtlas`
- **URL:** `https://www.warmteatlas.nl/geoserver/WarmteAtlas/wfs`

Click **OK**. Expand the new connection to see the available layers.

![Adding the Warmteatlas WFS connection in QGIS](img/t2_1_add_wfs_connection.png)

## 2. Load the greenhouse and heat source layers

Double-click `Kassen` and `MT_WarmteBronnen` in the Browser to add them to the map. Zoom to your area of interest. The screenshots use the greenhouse area between Nootdorp and Pijnacker, east of Delft.

![Kassen and MT_WarmteBronnen loaded on top of OpenStreetMap](img/t2_2_load_wfs_layers.png)

## 3. Create a new ESDL file

Click the **ESDL** icon in the QGIS toolbar and choose **Create a new ESDL file**. The plugin creates an empty energy system named `New Energy System` and shows its editing toolbar.

![Creating a new ESDL file from the plugin start screen](img/t2_3_open_plugin_and_choose_create_a_new_esdl.png)

## 4. Select the greenhouses to convert

Select the `Kassen` layer in the **Layers** panel. Use the QGIS **Select Features** tool to click the greenhouses you want to convert. Hold **Ctrl** to add more to the selection.

![Selected example greenhouses on the Kassen layer](img/t2_4_preselect_example_greenhouses_to_be_converted_into_heating_demand.png)

> **This is an example.** To keep the tutorial short, each selected greenhouse represents a cluster of 10 similar greenhouses around it. In practice, you would aggregate neighbouring greenhouses into clusters first (for example with QGIS's **Dissolve** or **Aggregate** tools), and convert one heating demand per cluster.

## 5. Convert the greenhouses into heating demands

Choose **Convert from Layer** on the plugin toolbar. In the **Source** section, set:

- **Asset class:** `HeatingDemand`
- **Vector layer:** `Kassen`
- **Features:** **Selected features only**

The dialog shows how the geometry and CRS will be handled: each polygon becomes a point inside the greenhouse, reprojected to WGS84.

![Convert from Layer dialog with HeatingDemand, Kassen and the selected features](img/t2_5_1_convert_features_into_assets.png)

### Map the attributes

In **Attribute mapping**, pick a source field, type a constant, or click **ε** to build an expression:

| ESDL attribute | Source field / expression | Notes |
|---|---|---|
| `name` | (leave empty) | Leave empty to use the default `HeatingDemand_<id>` naming. |
| `power` | `"opp_m2" * 150 * 10` | Floor area (m²) × 150 W/m² × 10 greenhouses, in W. See [Assumptions](#assumptions). |
| `aggregated` | `true` | Optionally marks the asset as representing more than one greenhouse. |
| `aggregationCount` | `10` | Number of greenhouses in the cluster. |
| `state` | `'OPTIONAL'` | Optional: marks the demands as candidates. |

Click **Check** to evaluate the mapping without creating assets. The preview reports how many assets will be created and lists any skipped features and warnings. Then click **Convert**.

![Attribute mapping with an expression for power, and the Check preview](img/t2_5_2_perform_attribute_mapping.png)

The new heating demands appear on the map, one inside each selected greenhouse.

![Heating demands created inside the selected greenhouses](img/t2_5_3_heating_demands_created_from_features.png)

### Assumptions

The `power` expression is meant to show how attribute mapping works, not to size a heat network. It uses two illustrative assumptions:

- **150 W of peak heat per m² of greenhouse floor area.**
- **10 greenhouses per cluster**, each the same size as the selected one.

For real studies, use measured or modelled heat demand, and agree on the assumptions with an energy expert. To try different assumptions, change the numbers in the expression and click **Check** again.

## 6. Convert the heat sources

`MT_WarmteBronnen` contains several types of sources. This tutorial uses geothermal sources as an example.

1. Right-click the `MT_WarmteBronnen` layer and choose **Filter...**. In the **Query Builder**, enter `"TypeBron" = 'Geothermie'` and click **OK**. The layer now only shows geothermal sources.

   ![Filtering MT_WarmteBronnen to geothermal sources with the Query Builder](img/t2_6_filter_feature_via_query_builder_tool.png)

2. Use the **Select Features** tool to select the geothermal sources in your area of interest.
3. Choose **Convert from Layer** and set:
   - **Asset class:** `GeothermalSource`
   - **Vector layer:** `MT_WarmteBronnen`
   - **Features:** **Selected features only**
4. Map the attributes:

| ESDL attribute | Source field / expression | Notes |
|---|---|---|
| `name` | *(leave empty)* | Assets are named `GeothermalSource_<first 4 characters of id>`. |
| `power` | `coalesce("MWth", "MWth_max") * 1e6` | MW to W. Geothermal sources often have only `MWth_max`. Sources with neither value get no power; set it afterwards with **Edit Asset**. |
| `state` | `'OPTIONAL'` | Optional: marks the sources as candidates. |

5. Click **Check**, then **Convert**.

![Converting the selected geothermal sources into GeothermalSource assets](img/t2_7_convert_geothermal_sources.png)

To convert other types of sources, such as industrial residual heat, change the filter, select the features and repeat with a different asset class, for example `ResidualHeatSource`. Each conversion run creates assets of one class. To show all sources again, open **Filter...** and click **Clear**.

## 7. Rename and export

Use **Browse ESDL** to give the energy system a meaningful name instead of `New Energy System`. Then choose **Export** to save it as a `.esdl` file.


Continue in [Tutorial 1](01-explore-and-extend.md) to add pipes and connect the demands and sources, or open the file in the ESDL MapEditor.

## Known limitations

- **Convert from Layer** is in beta.
- No profiles are assigned. `power` alone is not enough for a time-based simulation.
