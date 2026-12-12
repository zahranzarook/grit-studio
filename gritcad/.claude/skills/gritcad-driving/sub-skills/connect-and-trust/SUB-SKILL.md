---
name: connect-and-trust
description: Registers the GritCAD MCP server, chooses headless or live mode, and explains granted folders, barred commands and result handling. Use when connecting an agent, seeing refusals, or choosing core versus all tools.
---

# Connect and trust

## Register

- Checkout: `claude mcp add gritcad -- /path/to/GritCAD/backend/venv/bin/python /path/to/GritCAD/backend/gritcad_engine.py mcp` (or `./GritCAD mcp`).
- Installed app: `claude mcp add gritcad -- "[install-dir]/gritcad-engine" mcp`.
- `.mcp.json`: `{"mcpServers": {"gritcad": {"command": "[install-dir]/gritcad-engine", "args": ["mcp"]}}}` with an absolute path; Claude Desktop uses the same block in its config and needs a restart.
- `GET /api/automation/status` on a running engine returns these strings filled in.

Modes: headless (default, in-process drawings, no window); `--connect auto` or `--connect HOST:PORT` bridges to the running app so edits appear in the window (loopback only; reads `engine.port` and `session.token` from the data folder, or `GRITCAD_URL` and `GRITCAD_TOKEN`); the server lists the core tools by default (the fixed `gritcad_*` tools plus the curated drafting `cmd_*` tools) and every other command stays reachable through `gritcad_execute`; `--tools all` lists one tool per command, which is hundreds of schemas, so ask for it only when a client needs them listed. `--settings-dir DIR` picks a data folder (empty means throwaway). HTTP `POST /mcp` also exists behind the token guard.

## First call

Call `gritcad_status` before planning. It returns the app version, `kernel` and `mesher` (each with `state` installed, installing or not installed, a `version`, a `message`, and `how` a person installs a missing one), `granted_folders`, the `settings_file` where a person grants more, and the open documents. Plan from it: without the kernel only 2D drafting, meshes and non-solid graph nodes work; without the mesher no study runs. An agent cannot install either: tell the person which button to press and stop that branch of the plan.

## Tools

The fixed `gritcad_*` tools (status, documents, command line, script, execute, list_commands, inspect, query_entities, find_text, render, select, undo, redo, export, display_list, variables, graph_run, and the job tools sim_start, cam_start, job_status, job_cancel) plus `cmd_[id]` tools. The read tools see the model as data: `gritcad_bodies`, `gritcad_interference`, `gritcad_feature_tree`, `gritcad_assembly`, `gritcad_topology`, `gritcad_checks`, `gritcad_changes`, and `gritcad_read` for any other document view (`list=true` names them; views that name files or folders, such as vault, xrefs, export and save, are refused to agents). `gritcad_render_3d` draws the 3D bodies without a window; `gritcad_window_state` and `gritcad_window_capture` read the window itself and need one connected. A command id with a dot or a dash is written with underscores in its tool name (`layer.new` is `cmd_layer_new`); the old spelling is still accepted when called. A `cmd_` tool that is not in the list can still be called by name, or run through `gritcad_execute` with the command id. Every tool carries a title and all four hints. Destructive means a change undo cannot take back (saving, exporting, closing, cancelling a job, setting a variable, or running commands that may do any of these); undo and redo are not destructive. Results are text plus structuredContent; `ok` false sets `isError`.

## Permission and profiles

The person chooses in Settings, Agents whether outside agents are asked (the default), allowed or blocked. When asked, every tool that is not read-only waits up to 90 seconds for Deny, Allow once or Always allow in the window, once per call; batch changes with `gritcad_script` so the person is asked once. Read-only tools never ask. A refusal says what happened: blocked (do not retry unless asked), declined (do not retry unless asked), nobody answered or no window open (ask the person to open GritCAD and allow agents, then retry). With no window at all (headless stdio), the "When no window is open" setting allows or refuses changes. Agent tabs inside GritCAD are the person's own and are not asked, but blocked refuses them too.

The tool profile sets what `tools/list` offers: standard (the default: the `gritcad_*` tools, the curated drafting commands and every read-only command), full (every command) or restricted (standard without tools that take files or folders the agent chooses, or free command input: no execute, command line, script, export, graph run or open, and no path arguments). Send `X-GritCAD-MCP-Profile` or `?profile=` to ask for a narrower one; asking for a wider one than the person chose has no effect. Agent tabs always get full. Only the person in the window can answer a permission question or change these settings; never try to answer one yourself. A tool outside the profile is an invalid-params error naming the profile. Send `X-GritCAD-Agent` with your name (the stdio bridge sends `clientInfo.name` for you); it is shown in the permission question and in the window's Agent activity tab, which lists every call, its time and any refusal.

Long work is a job: `gritcad_sim_start` and `gritcad_cam_start` return a job id at once. Poll `gritcad_job_status` every few seconds until `finished` is true, then read `result` (a study) or `results` (toolpaths). `gritcad_job_cancel` stops one. Never wait inside a single call.

## Trust model

An outside agent is a lower trust class than the window.

- Granted folders: every path argument (open, save, export, graph_path, doc_path, bake_path, any `path`, `file`, `out`) must lie inside a folder in the `agentFolders` list of `automation.json` in the engine data folder. With none, all file access is refused ("outside the folders granted to this agent"). Ask the user to add a folder; never write that setting yourself and never copy files around the check.
- Barred to agents (use the window): `vaultcreate vaultstate vaultrevise vaultgc vaultlock vaultpin pluginenable aliasedit reinit appload macrosave macroplay materiallib modeltol gdtstyle docprops asmsearch analysisramp matesettings motionsettings graph gerberexport drillexport idfexport boardstep ecadsync ecadpush`. LISP is unavailable. Vault commands refuse `vault`, `author` and `force` arguments.
- A drawing view cannot point at another file (`source.doc`); put the model in the document and use a layout.
- Output extensions are forced and an existing file of another kind is never overwritten. `gritcad_export` writes pdf, png, svg, dxf, dwg; saving writes fcad, dxf, dwg, dwt; 3D formats go through `cmd_export`.
- Job caps (triangles, frames, samples, time) are lower for agents and checked before work starts.

## Recovering

Read `error` and `output`; fix the cause (a missing sketch, a refused path); do not retry blindly. `gritcad_undo` rolls a step back. For a failure with no message, `gritcad_command_line` shows the prompt text.
