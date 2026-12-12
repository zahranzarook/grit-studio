# GritDepth Link for Blender

A Blender add-on that brings what GritDepth sends to Blender into the scene: a plane of the picture's shape displaced by its depth map, a textured relief mesh, or a point cloud, each with a camera matched to the picture.

## Install

1. In GritDepth, the Blender add-on button (Depth module, Send) saves `gritdepth_link-<version>.zip`, or zip this folder yourself.
2. In Blender, Edit > Preferences > Extensions, then Install from Disk, and pick the zip.
3. The 3D Viewport's sidebar (N) has a GritDepth tab.

Tested with Blender 5.3.0. GritDepth must be running (the window, `./gritdepth`, or the desktop app). The add-on finds it through GritDepth's data folder, where GritDepth writes its address (`engine.json`) and its agent key (`agent.token`) while it runs. Left empty in the add-on's preferences, the data folder is GritDepth's default for the system (Application Support/GritDepth on macOS, AppData/Roaming/GritDepth on Windows, ~/.local/share/GritDepth on Linux); set it when GritDepth runs with `GRITDEPTH_DATA_DIR` or as a portable build.

## Use

- In GritDepth, Send to Blender writes the chosen result as a plane, a mesh or points.
- **Import Latest** brings in the last send.
- **Import Project Item** lists GritDepth's pictures and their depth results, and brings in the one chosen as a displaced plane, a relief mesh or a point cloud (In metres places a metric model's mesh or points in metres).
- **Live** brings in each new send as it arrives while GritDepth runs (Interval in the preferences). A send of something already in the scene updates it in place.

A mesh or points send is a GLB read by Blender's own glTF importer: a mesh with the picture as its texture and GritDepth's normals, points shown through a geometry-nodes modifier (Mesh to Points, Point size in the preferences) coloured by the picture. A metric send stands in metres in front of a camera at the origin; a relief stands like the plane.

A plane is a grid of the picture's aspect, one unit high, standing upright facing the camera, with a Displace modifier reading GritDepth's 16-bit depth map (near is high) at the strength GritDepth sent, and the picture as its material. The modifier stays live, so its strength can be changed in Blender. The camera stands in front of the plane at the distance where its field of view frames the plane exactly, with its focal length set on a 36 mm sensor from GritDepth's camera for that picture; the scene's render size is set to the picture's (turn off Match render size in the preferences to keep yours). Bringing in the same send again updates the plane and its camera in place.

## How it talks

The add-on calls GritDepth's MCP server on this computer (`POST /mcp`, a `tools/call` with the agent key in `X-GritDepth-Token`; a send waits until the person allows it in GritDepth's window) and reads files from GritDepth's hand-off folder (`handoff/blender/` in its data folder):

- `bridge.blender_latest` gives the last send: item, result, `what` (plane, mesh or points), `files`, `camera` (normalised intrinsics, field of view, size), `lensMm`, `aspect`, `units` and a `stamp` that changes with each send.
- `project.list` gives the pictures and their results for Import Project Item.
- `bridge.send_blender {item, result, what, metric}` makes a send and answers with the same record.

Blender is z up; GritDepth's planes and files are y up (glTF's convention), so a picture's up is Blender's +Z and the camera looks along +Y, the same turn Blender's glTF importer makes.

## License

Apache-2.0, like the rest of GritDepth, and written for GritDepth: no Blender code is copied into it. Blender's license page asks that published add-ons using its Python API be under a GPL-compliant license; the Apache Software Foundation records that the FSF considers Apache-2.0 compatible with GPL version 3, so the add-on can be combined with Blender under GPL-3.0. This is a reading of those two pages, not legal advice.
