# Tutorial 1: Explore and extend a district heating network

You are a planner at a municipality. An example heat network design already exists as an ESDL file. Before a new neighbourhood can be considered, you need to understand what is in the network. Then you connect that neighbourhood to it and hand the updated design back.

## What you will learn

- How an ESDL network can be organised: assets, ports, carriers and connections.
- The basic editing workflow: add, connect, edit, move, export.

## Before you start

- Install the plugin and its dependencies as described in the main [README](../../README.md#installation).
- Download [Delft_TPS_Delft_with_storage.esdl](data/Delft_TPS_Delft_with_storage.esdl), the example shown in the screenshots.
- Optionally add an OpenStreetMap background from **Browser > XYZ Tiles > OpenStreetMap** in QGIS. Keep it below the ESDL layers.

Hover over the plugin's toolbar icons to see the action names used below.

## 1. Open the network

Click the **ESDL** icon in the QGIS toolbar, choose **Open an ESDL file...**, and select the example file.

![Open an ESDL file from the plugin start screen](img/t1_1_open_an_esdl_file.png)

The plugin adds a layer group named after the energy system and makes its editing toolbar available. Expand the group to see separate layers for heating demands, sources, storage, joints and pipes. The **Connections** layer shows links between asset ports.

![Loaded Delft heat network with its layer group and ESDL editing toolbar](img/t1_2_load_esdl_and_toobar_available.png)

## 2. Inspect assets and topology

Choose **Edit Asset**, then click an existing heating demand such as **Buitenhof**. The ESDL Browser opens directly on the selected asset.

- Inspect its `name`, `power` and `state`. Power is expressed in watts: `15000000` means 15 MW.
- Under **References**, open the `In` and `Out` ports. Their `carrier` references distinguish heat supply from return.
- Follow `connectedTo` references to see which neighbouring assets are connected.

![Edit Asset opens the ESDL Browser on the Buitenhof heating demand](img/t1_3_inspect_asset_with_edit_asset.png)

Use **Browse ESDL** to explore the whole energy system instead of picking an asset on the map. Follow reference links and use **Back** to return.

![Browse ESDL opens the energy system and its references](img/t1_4_inspect_esdl_with_esdl_browser.png)

Inspect a source, a storage asset, a pipe and a joint in the same way. Notice that the supply and return paths use separate pipes and joints. An ESDL connection links an `OutPort` to an `InPort`; drawing two geometries so they touch does not connect them.

## 3. Add a new neighbourhood demand

Extend the network towards a new neighbourhood north of the existing demands, as shown in the screenshots.

1. Choose **Add Asset**, select **HeatingDemand**, and enter a recognisable name, such as `New Neighbourhood`.
2. Click **OK**, then click the map to place the demand.
3. In the attributes dialog, set `power`, for example `5000000` for an illustrative 5 MW demand.
4. Set `state` to `OPTIONAL` if the new demand is a candidate for an optimisation scenario, then confirm.

You can change these attributes later using **Edit Asset** or **Browse ESDL**.

![Add ESDL Asset dialog with HeatingDemand selected](img/t1_5_add_new_heating_demand_asset.png)

> Setting `state` to `OPTIONAL` describes a candidate asset; it does not run an optimisation. A compatible external workflow, such as one using the [MESIDO optimiser](https://github.com/Multi-Energy-Systems-Optimization/mesido) in OMOTES, needs additional model data and configuration.

Profiles can also be inspected and edited through the ESDL Browser, but assigning a demand profile is outside this tutorial.

## 4. Draw and adjust the pipes

1. Choose **Add Asset**, select **Pipe**, and name it `New Supply`.
2. Draw a route from an existing supply joint to the new demand: click to add vertices, including the endpoint at the demand, and right-click to finish.
3. Set the pipe's `state` to `OPTIONAL` for the candidate extension. Optionally enter its `length` in metres; note that the plugin does not calculate this from the geometry yet.
4. Add a separate pipe named `New Return`, running from the demand back to the corresponding return joint. Set its length (optional) and state as well.

Use an existing joint rather than a point along a pipe: the plugin does not yet provide an automatic split-pipe-and-insert-joint workflow.

To adjust a route, choose **Move Asset** and click the pipe. Use the controls in the QGIS message bar:

| Mode or action | Purpose |
|---|---|
| **Vertex tool** | Adjust individual vertices to refine the route. |
| **Move whole asset** | Move the entire geometry. |
| **Done** | Keep the geometry changes. |
| **Cancel** | Revert the current move session. Esc or right-click also cancels it. |

![Adjusting pipe vertices with the Move Asset tool and its mode controls](img/t1_6_move_or_adjust_asset_geometry_with_move_tool.png)

## 5. Connect the ports and assign carriers

Choose **Add Connection**, click the first asset, then the second. The selected asset is highlighted while you pick its neighbour.

![Picking assets on the map with Add Connection](img/t1_7_1_add_connection.png)

In the **Connect Ports** dialog, check the asset names and choose the appropriate `OutPort` and `InPort`.

![Connect Ports dialog linking a joint OutPort to a pipe InPort](img/t1_7_2_add_connection.png)

Repeat for all four links:

| From | To |
|---|---|
| Existing supply joint: `OutPort` | New supply pipe: `InPort` |
| New supply pipe: `OutPort` | New heating demand: `InPort` |
| New heating demand: `OutPort` | New return pipe: `InPort` |
| New return pipe: `OutPort` | Existing return joint: `InPort` |

New ports have no carrier by default. Use **Edit Asset** or **Browse ESDL**, open each port, and use the reference picker next to `carrier` to assign:

- `Supply` to both ports of the supply pipe and the demand's `InPort`.
- `Supply_ret` to both ports of the return pipe and the demand's `OutPort`.

If you linked the wrong assets, use **Delete Connection** before reconnecting them.

> **Alternative: finish the extension in the ESDL MapEditor.** Its pipe duplication and split-pipe-and-insert-joint tools make supply/return network editing easier than the current manual workflow in the plugin. You can export your work and continue there.

## 6. Export and close

Choose **Export as .esdl file** and save a new file, for example `Delft_extended.esdl`, keeping the starting file unchanged.

Inspect the exported file in the ESDL MapEditor, or close the current ESDL session before reopening the file in the plugin. Check that the new demand, both pipes, their port connections and carrier assignments are present. This checks the saved edits, not simulation or optimisation readiness: profiles, pipe properties such as cost reference, and other tool-specific inputs still need to be completed.

![Inspect edited ESDL on MapEditor](img/t1_8_1_inspect_edited_esdl_on_MapEditor.png)

When finished, choose **Close ESDL**. The confirmation offers **Save**, **Discard** and **Cancel**. Closing the ESDL session removes its generated layer group.

![Close ESDL confirmation offering to export before closing the session](img/t1_8_2_export_esdl_and_close_plugin.png)

## Known limitations

- New ports have no carrier. Assigning one is a manual step in the ESDL Browser.
- Supply and return pipes must be added individually. Unlike in the ESDL MapEditor, the plugin has no pipe duplication function yet.
- There is no automatic split-pipe-and-insert-joint function. Adding a standalone joint is possible, but splitting and reconnecting an existing pipe requires manual editing.
- Pipe length is not calculated from the drawn geometry.
- There is no dedicated profile-assignment dialog; editing profiles in the ESDL Browser remains technical.
