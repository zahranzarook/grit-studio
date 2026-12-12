---
name: add-bridge
description: Adds or changes a hand-off from GritDepth to another app (Blender, GritSculpt, GritPhoto, GritFX) and the add-ons GritDepth ships for those apps under integrations/. Use when touching app/bridges/, the bridge.* commands, app/geometry/build.py, the Blender extension or its zip route.
---

# Add a bridge

Read `sub-skills/laws-and-logs/SUB-SKILL.md` first.

## The rule every bridge keeps

Bridges write files and the other app pulls, or GritDepth asks the other app through that app's own published route; no bridge reaches into another app's process or edits another app's files. GritDepth never answers another app's consent question for the person.

| Bridge | Module | How it hands over |
| --- | --- | --- |
| Blender | `app/bridges/blender.py` | `handoff/blender/[item]_[result]_[what]/` in GritDepth's data folder plus `latest.json`; the GritDepth Link add-on (`integrations/blender/gritdepth_link/`) reads them through `bridge.blender_latest` |
| GritSculpt | `app/bridges/gritsculpt.py` | `gritdepth_[stem]` files and entries in GritSculpt's GoF folder and `gof.json`, its format used read-only; never GritSculpt's own entries |
| GritPhoto | `app/bridges/gritphoto.py` | `handoff/gritphoto/`, then GritPhoto's MCP `open_file` when it runs and allows outside agents |
| GritFX | `app/bridges/gritfx.py` | GritFX's JSON-RPC `file.import` |

## Steps

1. Geometry for any bridge comes from `app/geometry/build.py` (`Options` and `make`), never built again inline, so a mesh in Blender, in GoF and in an export file are the same.
2. Write through a `.part` file and `os.replace`, folders included, so a reader never sees half a send.
3. Find the other app as it finds itself: its environment variable first, then its running service, then its default folder. Say in the status command which one was used.
4. A call that waits on a person runs on a thread and reports through `events.publish({"type": "bridge", "app": ...})`; the window's sections listen only to their own `app`.
5. Add a read-only `bridge.[app]_status` and a writing `bridge.send_[app]` declared `asks=True`, so an agent's send is asked of the person every time (`sub-skills/add-command/SUB-SKILL.md`), then the window's section and the driving pack's `geometry-and-bridges` sub-skill.
6. An add-on for another app lives in `integrations/[app]/` with its own README, is served as a zip by a route in `app/routers/integrations.py`, and is added to both freeze scripts.

## Checking

Check against the other app's real service where it can run (GritSculpt's and GritPhoto's Python engines run without their windows; a stand-in may play the window), and against Blender with the `bpy` module headless. Say in the commit which parts were real and which were stand-ins.
