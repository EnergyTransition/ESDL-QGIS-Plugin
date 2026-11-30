# Tutorial 1: Explore and extend a district heating network

You are a planner at the municipality of Delft. A heat network design already exists as an ESDL file. Before a new neighbourhood can be considered, you need to understand what is in the network. Then you connect that neighbourhood to it and hand the updated design back.

## What you will do

1. Open `Delft_TPSC.esdl` and find your way around the map layers.
2. Inspect demands, sources, storage, pipes and joints with **Edit Asset** and the ESDL Browser.
3. Read the topology: ports, supply and return carriers, connections.
4. Add a new heating demand with **Add Asset**.
5. Add supply and return pipes and wire them into the network with **Add Connection**.
6. Export the result as a new `.esdl` file.

## What you will learn

- How an ESDL network is organised: assets, ports, carriers and connections.
- The basic editing workflow: add, connect, edit, move, export.

## Known limitations to mention

- New ports have no carrier. Assigning one is a manual step in the ESDL Browser.
- Supply and return pipes must be added individually. Unlike in the ESDL MapEditor, the plugin has no pipe duplication function yet.
- Pipe length is not calculated from the drawn geometry.
- Profiles are only visible and editable in the ESDL Browser.
