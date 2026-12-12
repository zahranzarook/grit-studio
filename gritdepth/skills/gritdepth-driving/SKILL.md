---
name: gritdepth-driving
description: "Use to operate a running GritDepth through its MCP server (./gritdepth mcp, or the engine's /mcp route from a dock tab) or its command line to download depth models, add pictures and videos, make depth maps with Depth Anything 3, V2 and Video Depth Anything, cut masks with SAM 2.1, develop and export them, write meshes and point clouds with MoGe-2's camera and normals, send them to Blender, GritSculpt, GritPhoto or GritFX, and run any command by name. Use when asked to make a depth map or depth video, mask or cut out an object, follow a mask through a video, list or download GritDepth's models, add pictures or videos, export 16-bit PNG, float TIFF, EXR or MP4 depth, export GLB, PLY or OBJ, make a normal map, link with Blender, GritSculpt, GritPhoto or GritFX, run a GritDepth command, register the gritdepth MCP server, or work from a dock tab. Covers the first call, the tools, approval, licences, results and refusals. Not for changing GritDepth's source code, installing or building it (gritdepth-harness)."
license: Apache-2.0
metadata:
  product: GritDepth
  pack-version: "0.8.3"
  audience: operating agent
---

# Driving GritDepth

GritDepth makes depth maps from pictures and videos on the person's computer, with models downloaded from their publishers, and turns them into developed maps, depth video, meshes and point clouds. Its engine keeps a project of pictures, videos and their maps, a catalogue of models, and the template's list of notes. The window, the command line and every agent work through the same command catalogue, so what an agent does through MCP the person sees in the window at once. This pack gives the order of operations and the traps; tool names and arguments come from the live server.

## Route first

| Task | Load |
| --- | --- |
| Registering the server, the first call, the person's approval, results and refusals | `sub-skills/connect-and-status/SUB-SKILL.md` |
| Models, licences, pictures, depth runs, exports, the depth command line and their refusals | `sub-skills/depth-and-models/SUB-SKILL.md` |
| Developing with tone and colour maps, video depth and export, meshes and point clouds, GritFX both ways | `sub-skills/video-3d-and-gritfx/SUB-SKILL.md` |
| SAM 2.1 masks on pictures and video frames, following a mask through a video, subject or background exports, mattes for GritFX | `sub-skills/masks/SUB-SKILL.md` |
| MoGe-2, a result's camera, normal maps, textured meshes with normals and the camera, Blender, GritSculpt's GoF and GritPhoto layers | `sub-skills/geometry-and-bridges/SUB-SKILL.md` |
| Adding, removing and clearing notes, running a command by name, undo and redo | `sub-skills/notes-and-commands/SUB-SKILL.md` |
| Working from a tab of the agent dock, beside a person in the open window | `sub-skills/agent-dock/SUB-SKILL.md` |

## Core loop

0. `gritdepth_status` first: the version, the document's revision and note count, whether the window's engine is running, and the person's standing choice for outside agents (ask, allowed or blocked). Plan only what it allows.
1. Discover: `gritdepth_list_commands` (with an optional `filter`), or `scripts/list_tools.py` for every tool with its arguments. Never invent a tool or an argument; `references/command-catalogue.md` is the catalogue as `agents sync` last wrote it, and the live list wins.
2. Read: `gritdepth_project_list` gives the pictures, videos, their depth results and masks; `gritdepth_view` shows any of them as an image.
3. Act with the command's own tool (`gritdepth_` and the command's name with `.` and `-` turned into `_`: `depth.run` is `gritdepth_depth_run`), or with `gritdepth_execute` and `{command, params}` for any command.
4. Check every result: a refusal comes back as an error with one sentence. Read it before the next step; a declined change is not retried.
5. Verify by reading the project again and looking with `gritdepth_view`. Only notes are undo steps (`gritdepth_undo`); project, model, depth and mask changes are not taken back.

## The tools

| Tool | What it does |
| --- | --- |
| `gritdepth_status` | What this GritDepth is and the state it is in. Read only; call it first. |
| `gritdepth_list_commands` | The command catalogue: name, title, summary, typed parameters, read-only flag, whether it asks every time, and its `gritdepth_` tool. Read only. |
| `gritdepth_view` | A picture, depth map, normal map, mask or mask overlay as an image, 768 pixels on the longer side by default. Read only. |
| `gritdepth_get_doc` | The short notes list kept beside the project and the revision (not the depth work; `gritdepth_project_list` reads that). Read only. |
| `gritdepth_folders` | The agent folder: the only place you may read pictures and videos from (`project.add`, `video.probe`) and write exports into, each into a new or empty folder. Read only. |
| `gritdepth_execute` | Runs any command by name: `{command: "depth.run", params: {model: "dav2-small"}}`. Its question offers Deny and Allow once only; prefer the command's own tool. |
| `gritdepth_undo`, `gritdepth_redo` | Take back or put back note changes, one step per command; optional `steps`. |
| `gritdepth_[group]_[command]` | One tool per command, its parameters as the schema: `gritdepth_project_add`, `gritdepth_depth_run`, `gritdepth_mask_make`, `gritdepth_bridge_send_blender` and the rest. |

## Resources and prompts

- Resources: `gritdepth://docs/manual`, `gritdepth://docs/changelog`, `gritdepth://docs/release`, and every `SKILL.md` and `SUB-SKILL.md` of this pack and `gritdepth-blender` under `gritdepth://skills/`. Read them with `resources/read` when the checkout is not at hand.
- Prompts: `picture_to_blender {path, what}`, `mask_subject {item, subject}`, `check_depth {item, result}`. In Claude Code they are the slash commands `/mcp__gritdepth__picture_to_blender` and the like.

## Traps

- A change from outside the window waits until the person allows it there. Reading never waits. Downloads and sends to other apps are asked every time, even after the person allowed agents.
- Ids are the engine's (`n1`, `n2`): read them from `gritdepth_get_doc`, never count positions.
- `note.clear` removes every note in one step; say so before you send it. One `gritdepth_undo` brings them all back.
- Undo is shared: it takes back the person's last change as readily as yours. It covers the notes only; downloads, depth runs, masks and project changes are not undone.
- A your-choice model's licence is the person's to accept, in the window. Never try `model.accept_licence`, and never present a your-choice model as the default.

## Scripts and reference

`scripts/list_tools.py` starts the server and prints each tool with a read or write tag and its arguments (exit 2 when the launcher is not found). `references/command-catalogue.md` is written from the catalogue by `./gritdepth agents sync`; never edit it by hand.
