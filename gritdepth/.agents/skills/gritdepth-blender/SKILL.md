---
name: gritdepth-blender
description: "Use when a GritDepth depth map, mesh or point cloud has to reach Blender or GritSculpt: installing the GritDepth Link add-on, sending a displaced plane, textured relief mesh or points with a camera matched to the picture, Import Latest, Import Project Item, Live refresh, GritSculpt's GoF folder for Blender, Unreal and GritTexture, and fixing a hand-off that does not arrive, the wrong size or axis, a camera that does not frame the picture, or points that do not show. Works over GritDepth's MCP tools (gritdepth_bridge_send_blender, gritdepth_bridge_blender_latest, gritdepth_bridge_send_gritsculpt, gritdepth_bridge_gritsculpt_status) and in Blender's GritDepth sidebar. Not for making the depth map or mask itself (gritdepth-driving) or for changing the add-on's code (gritdepth-harness)."
license: Apache-2.0
metadata:
  product: GritDepth
  pack-version: "0.7.0"
  audience: operating agent
---

# GritDepth to Blender and GritSculpt

GritDepth turns a picture's depth into geometry and hands it to 3D apps on the same computer without reaching into them: Blender pulls each send from GritDepth's hand-off folder through the GritDepth Link add-on, and GritSculpt's receivers pick meshes up from its GoF folder. This pack gives the order, what the person does in Blender, and what to check when something is wrong. The depth map, its mask and its camera are made first with the gritdepth-driving pack.

## Route first

| Task | Load |
| --- | --- |
| Getting the add-on into Blender, its preferences, finding GritDepth | `sub-skills/install-addon/SUB-SKILL.md` |
| Choosing plane, mesh or points, sending, and bringing it in with Import Latest, Import Project Item or Live | `sub-skills/send-and-import/SUB-SKILL.md` |
| GritSculpt's GoF folder, its targets and GritTexture | `sub-skills/gritsculpt-gof/SUB-SKILL.md` |
| A send that does not arrive, the wrong size, axis or camera, invisible points | `sub-skills/troubleshooting/SUB-SKILL.md` |

## Core loop

0. `gritdepth_status`, then `gritdepth_project_list`: the picture's item id and the depth result to use (`model@size`). A MoGe-2 result gives metres and its own camera; any other gives a relief and an estimated camera (`gritdepth_depth_camera` says which).
1. Look before sending: `gritdepth_view {item, result}` for the depth, `gritdepth_view {item, kind: overlay, mask}` for a mask.
2. Send: `gritdepth_bridge_send_blender` or `gritdepth_bridge_send_gritsculpt`. Both are asked of the person in GritDepth's window every time; say what you are sending and why before the call.
3. The person brings it in: Import Latest or Live in Blender's GritDepth sidebar for Blender; GritSculpt's own receivers for GoF. Tell them which, in one line.
4. Confirm: `gritdepth_bridge_blender_latest` shows the send GritDepth made; `gritdepth_bridge_gritsculpt_status` lists what is in GoF.

## Facts that decide most answers

| Fact | Consequence |
| --- | --- |
| Blender is z up; GritDepth's files are y up (glTF) | the picture's up is Blender's +Z, and the camera looks along +Y |
| A plane is built in Blender from two images | its Displace modifier stays live; its strength is the relief height in picture heights |
| A mesh or points send is a GLB | Blender's own glTF importer reads it; a metric one stands in metres in front of a camera at the origin |
| The camera is on a 36 mm sensor fitted to the width | its focal length is GritDepth's `lensMm`; the scene's render size is set to the picture's |
| Sends are pictures only | a video's frame must be added to the project as a picture first |

## Traps

- Never tell the person to edit GritDepth's hand-off folder or GritSculpt's `gof.json` by hand.
- A plane cannot carry a mask; send a mesh or points for the masked part only.
- The add-on talks only to GritDepth on the same computer; Blender on another machine gets nothing.
