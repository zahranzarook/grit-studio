---
name: geometry-and-bridges
description: Makes metric geometry with MoGe-2, reads a result's camera, writes normal maps, exports textured meshes with normals and the camera, and hands results to Blender, GritSculpt and GritPhoto, through MCP or the command line. Use for depth.camera, depth.normals, geometry.export's decimate, normals, texture and camera options, bridge.send_blender, bridge.blender_latest, bridge.send_gritsculpt, bridge.gritsculpt_status, bridge.send_gritphoto and bridge.gritphoto_status.
---

# Geometry and bridges

Start with `gritdepth_status` (`sub-skills/connect-and-status/SUB-SKILL.md`). Take every argument from `gritdepth_list_commands`; this page gives the order and the traps. For the Blender and GritSculpt hand-offs in depth (the add-on, choosing plane, mesh or points, GoF targets, and what to do when something arrives wrong) use the `gritdepth-blender` pack.

## MoGe-2: metres, a camera and normals

`gritdepth_model_list` marks MoGe-2 with `geometry: true`. All three are free to use (MIT) and need the torch runtime.

| Model | For |
| --- | --- |
| `moge2-small` | a CPU; about 6 s for a 960 by 686 picture |
| `moge2-base` | finer shapes |
| `moge2-large` | the best geometry; slow without a GPU |

A MoGe-2 result is in metres (`unit: metres`), carries its camera in `extra.camera`, and keeps its own normals. Any other model's result still has a camera (from the picture's EXIF focal length, or a 26 mm guess) and normals worked out from its depth.

## The camera and normal maps

- `gritdepth_depth_camera {item, result}` (read only): the focal length in pixels and on 36 mm film (`lensMm`), both fields of view, the intrinsics as shares of the picture, the 3 by 3 matrix in pixels, and `source` (moge, exif or guess). Say which source when you report it.
- `gritdepth_depth_normals {item, result, source, style, bits}` writes `[stem]_normal_[style].png` into the result's developed folder and records it as `normalMap`. `source` auto uses the model's normals when present; model refuses a result without them. `style` opengl (Blender, glTF) or directx (green flipped). 16 bits by default.

## Meshes and points

`gritdepth_geometry_export` gains four options: `decimate` (a triangle target, at least 100; meshes only), `normals` (auto, model, depth or none), `texture` (the picture inside a GLB mesh, default on) and `camera` (a glTF camera, or intrinsics in PLY and OBJ comments, default on). With `metric` on, a metric result is placed in metres through its own camera.

## Blender

1. The person installs the GritDepth Link add-on once (the window's Add-on button, or `GET /api/integrations/blender`): Blender, Preferences, Extensions, Install from Disk.
2. `gritdepth_bridge_send_blender {item, result, what}`, asked of the person every time: `what` plane (the picture's shape displaced by the depth map, built in Blender), mesh or points (GLB). Optional `scale`, `metric` (default true), `decimate` (default 400,000), and for mesh and points `mask` and `mask_mode`. It writes into GritDepth's hand-off folder and becomes the latest send.
3. In Blender the person presses Import Latest, or has Live on, which brings each new send in by itself. Tell them which.

`gritdepth_bridge_blender_latest` (read only) shows the last send: item, result, kind, files, camera and a `stamp`.

## GritSculpt

`gritdepth_bridge_gritsculpt_status` (read only) gives the GoF folder, how it was found (GRITSCULPT_GOF, the running GritSculpt, or `GritSculpt/GoF` in the home folder) and whether GritSculpt runs. `gritdepth_bridge_send_gritsculpt {item, result, target}`, asked of the person every time, writes `gritdepth_[stem].glb` (or `.obj` for target `any`) into that folder and lists it in `gof.json`. Targets: blender and unreal (GritSculpt's receivers there import it), grittexture (handed to GritTexture at once when GritSculpt and GritTexture run), any. Unity is refused: GritSculpt sends Unity FBX, which GritDepth does not write; use any for an OBJ.

## GritPhoto

`gritdepth_bridge_gritphoto_status` (read only) says whether GritPhoto runs and allows outside agents. `gritdepth_bridge_send_gritphoto {item, what, result, mask, into}`, asked of the person every time, sends depth, colour, normals (make them first), mask or picture. The file always lands in GritDepth's hand-off folder; when GritPhoto runs and allows outside agents, GritPhoto is asked to open it as a layer (`into: layer`, default) or a new document, and asks the person. The outcome is a bridge event, not the answer.

## Traps

- Every send and export writes, so an outside agent waits for the person in GritDepth's window first; GritPhoto then asks again in its own window.
- A plane is the whole picture: masks go with mesh, points and GoF sends only.
- GritSculpt's GoF entries from GritDepth have `id: null` and `returns: false`: nothing comes back into GritDepth from GoF.
- Videos are not sent to Blender, GritSculpt or GritPhoto; send a picture result.
