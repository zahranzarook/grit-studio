---
name: gritcut-mcp
description: "Drive, connect and extend gritcut's MCP server (48 gritcut_* tools over stdio, built into the app as gritcut-engine --mcp, driving the gritcut that is running). Use whenever an agent should build, edit, render or collect a gritcut video project through MCP; when connecting it to Claude Code, Codex, Cursor, Claude Desktop, VS Code or another MCP client; when a gritcut tool call fails, the engine is not answering, the tools do not show up, or an edit is refused for a stale revision; or when adding, renaming or changing a gritcut MCP tool. Trigger on gritcut MCP, gritcut_mcp.py, gritcut_status, gritcut_add_clip, gritcut_edit, gritcut_render, render a gritcut project from an agent, cut or assemble a video with MCP, rough cut by scenes, a CLAP, VST3, LV2, AudioUnit or OFX plugin, connect gritcut to Claude, Codex or Cursor, gritcut-engine --mcp, engine.json, GRITCUT_ENGINE, or stale revision, even when MCP is not named. Route through the mcp-director sub-skill by default."
license: Apache-2.0
---

# gritcut MCP

gritcut's MCP server puts the editor in front of an agent. It is one Python module, `backend/app/agent_mcp.py`, exposing 45 workflow-shaped `gritcut_*` tools over stdio, two of them (`gritcut_extensions_list` and `gritcut_extension_command`) for the extensions loaded in the window; the installed app runs it as `gritcut-engine --mcp`, and it talks to the running gritcut engine over HTTP. This pack is the knowledge layer over it: how to connect it, how to get real work done with it, and how to change it without breaking the agents that depend on it.

The server gives access; it does not give judgment about order, preconditions or recovery. That is what these sub-skills carry.

## Facts every sub-skill relies on

- The server is stateless. Every call returns the handles the next one needs (project id, media id, job id, revision); nothing is remembered between calls, so a dropped connection loses no state.
- The person is asked before a change. The 23 read-only tools run at once; the first write of any other tool asks in the gritcut window (Deny, Allow once, Always allow), following Settings, Connections, Outside agents (Ask each time by default, or Allowed, or Blocked). A refusal comes back as a sentence: no window open means ask the person to open gritcut; "said no" or "blocked" means stop and ask the person, never retry in a loop. Only the window can change that choice. Claude Code started in gritcut's own Agent terminal is not asked.
- Edits use optimistic concurrency. Every edit carries the revision the agent last saw and returns the new one. A stale revision is refused with the current revision, and the fix is to re-read the project and retry, never to guess a number.
- Errors are results, not exceptions. A failed call returns text naming the recovery step. Read it and act on it.
- The server finds the gritcut that is running on every call: `GRITCUT_ENGINE` if set, else the address the app publishes in `engine.json` in its data folder, else `http://127.0.0.1:8040`, where `./gritcut` starts a source run. Installed or from source, an agent drives the app a person sees.
- Tool names are case sensitive and are quoted in this pack exactly as the server declares them. The current listing is in `sub-skills/mcp-workflows/references/tools.md`; when the server and that file disagree, the server wins and the file is stale.

## Routing

Start with `sub-skills/mcp-director/SUB-SKILL.md` for anything broad; it checks the engine and the connection, then decides which of the five specialists below it applies. Load one directly for a narrow question.

| The request is about | Load |
| --- | --- |
| Anything broad or unclear, or the first gritcut call of a session: check the engine and the connection, then route to one of the rows below | `sub-skills/mcp-director/SUB-SKILL.md` |
| Installing the server, registering it with a host, environment variables, the tools not appearing, the engine not answering | `sub-skills/mcp-setup/SUB-SKILL.md` |
| Doing work: importing media, building a timeline, raw edits, scene detection, rendering and collecting the file, recovering a half-finished job | `sub-skills/mcp-workflows/SUB-SKILL.md` |
| Changing the server: a new tool, a renamed or removed tool, a changed parameter, the SDK version, keeping docs and counts in sync | `sub-skills/mcp-development/SUB-SKILL.md` |
| Cutting shorter spots (:15, :30) from a master: scripts, bar-aligned joins, speech-safe cuts, frame and loudness QC | `sub-skills/cutdown/SUB-SKILL.md` |
| Removing what someone says: cut a sentence, line or filler out of the footage by its transcript, speech edges from the audio | `sub-skills/remove-speech/SUB-SKILL.md` |

Use `.claude/skills/gritcut-skillset/SKILL.md` instead when the job is changing gritcut's own code (the engine, the interface, the Tauri shell, the RPC or the render path) rather than driving gritcut through its tools; adding or changing an MCP tool stays here, under `mcp-development`.

## Evaluations

`EVALS.json` holds the evaluations this pack is checked against: realistic requests with observable expected behaviour, including one where the pack must not overreach.
