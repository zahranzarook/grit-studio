---
name: gritsculpt-gof
description: Hands a GritDepth relief mesh to GritSculpt's GoF folder so GritSculpt's receivers in Blender, Unreal and GritTexture pick it up. Use for gritdepth_bridge_send_gritsculpt, gritdepth_bridge_gritsculpt_status, the GoF targets, and why Unity is refused.
---

# GritSculpt's GoF folder

GoF is GritSculpt's hand-off: a folder of mesh files plus `gof.json`, which GritSculpt's own receivers read (its Blender add-on, its Unreal script, and GritTexture through GritSculpt's engine). GritDepth writes its files there and adds its own entries in GritSculpt's format; it never changes GritSculpt's entries or files.

## Find the folder

`gritdepth_bridge_gritsculpt_status` (read only) answers `folder`, `source` (how it was found), `running` (GritSculpt answering on this computer), `objects` (entries in `gof.json`) and `sent` (GritDepth's recent entries). It is found in this order:

| Order | Where |
| --- | --- |
| 1 | `GRITSCULPT_GOF` in the engine's environment |
| 2 | the running GritSculpt's own answer, which is its data folder's GoF while it runs |
| 3 | `FSC_DATA_DIR/GoF` |
| 4 | `GritSculpt/GoF` in the home folder, GritSculpt's default |

`folder` on the send overrides all four.

## Send

`gritdepth_bridge_send_gritsculpt {item, result, target}`, asked of the person in GritDepth's window every time:

| `target` | Writes | Picked up by |
| --- | --- | --- |
| `blender` (default) | a textured GLB with normals and the camera | GritSculpt's Blender add-on (its own Import from GoF) |
| `unreal` | the same GLB | GritSculpt's Unreal receiver |
| `grittexture` | the same GLB, whose UVs GritTexture needs | GritTexture, handed over at once when GritSculpt and GritTexture run; otherwise it waits in GoF |
| `any` | an OBJ with normals and UVs | any app the person opens it in |

`unity` is refused: GritSculpt sends Unity FBX, which GritDepth does not write; offer `any` for an OBJ.

Optional: `decimate` (200,000 by default), `metric`, `step`, `scale`, a mask (`mask`, `mask_mode`, `fit`) and the adjustments. The answer gives the folder, the file's path and the `gof.json` entry: `gritdepth_[stem]` as its file, `from: gritdepth`, `item`, `result`, `id: null` and `returns: false`.

## Which bridge

The Blender add-on in this pack and GritSculpt's Blender add-on are different add-ons. GritDepth Link brings sends from GritDepth with a matched camera and a live plane; GritSculpt's add-on brings whatever is in GoF. Send to Blender directly unless the person works through GritSculpt.

## Traps

- Nothing comes back from GoF into GritDepth; `returns` is false.
- Sending the same result again replaces GritDepth's own file and entry, never a GritSculpt one.
- A GritSculpt that is not running still gets the file; its receivers find it when they next look.
