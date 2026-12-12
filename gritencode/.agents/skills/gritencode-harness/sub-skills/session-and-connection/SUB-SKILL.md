---
name: session-and-connection
description: How an agent reaches gritencode. Use when the gritencode MCP server or its tools are missing, a tool reports that the engine is not running, a permission prompt or refusal appears, FFmpeg is missing, the agent runs outside gritencode's Terminal panel, or the work should go through the gritencode command line instead of MCP.
---

# session-and-connection

## The pieces

- **The engine** is a local service (default `http://127.0.0.1:8270`) that holds the queue and runs the encodes. The gritencode window, the MCP server and the command line all talk to the same engine, so they all see the same queue.
- **The MCP server** `gritencode` is reachable two ways: `./gritencode mcp` (stdio; the Claude Code, Codex and Cursor configs in this repository and in the agent workspace use it) and Streamable HTTP at `http://127.0.0.1:8270/mcp`. The stdio relay finds the running engine (`GRITENCODE_MCP_URL`, then `GRITENCODE_URL`, then the discovery record the engine writes, then the default port) and starts one in the background when none is running.
- **The command line** `gritencode` (or `./gritencode` in the repository) has the same surface: `gritencode encode FILE --preset ID`, `gritencode queue`, `gritencode commands FILTER`, `gritencode describe ID`, `gritencode exec ID 'JSON'`, `gritencode batch 'JSON'`, `gritencode presets QUERY`, `gritencode probe FILE`, `gritencode frame OUT.png --output '#1' --time 2`, `gritencode wait`. Use it when MCP tools are not loaded in this session. `references/tools.md` maps each tool to its shell form.

## Where agents run

| Started from | Trust | Configuration |
| --- | --- | --- |
| gritencode's Terminal panel, a Claude Code, Codex, Cursor, Antigravity or Grok tab (its buttons or the ask line; the MCP server is named `gritencode_tab` there) | trusted while the tab is open: the program carries the tab's token, nothing asks; a program typed into a plain shell tab asks like any other | the agent workspace: `CLAUDE.md`, `AGENTS.md`, `.mcp.json`, `.codex/config.toml`, `.cursor/mcp.json` and this skill |
| The gritencode repository | asks once per client in the window | `.mcp.json`, `.codex/config.toml`, `.cursor/mcp.json` at the repository root |
| Any other folder | asks in the window, per call and per tool | `./gritencode agents install` (or the Agents panel) adds the MCP server and this skill to the user's Claude Code, Codex and Cursor setup, and the MCP server to Antigravity's |

## Permission

- Reads (`status`, `probe`, `preview_frame`, `contact_sheet`, `verify`, `wait`, `log`, `formats`, `list_commands` and every query command) never ask, unless they name a file or folder outside the agent folders.
- Each change from an outside agent opens a dialog in the gritencode window showing the tool and its arguments: **Deny**, **Allow once**, or **Always allow this tool** (for any outside agent, until gritencode restarts; never offered for `execute`, `batch`, terminal and extension tools). It waits 90 seconds. Tell the person a prompt is waiting in gritencode.
- Paths must be absolute. A file or folder outside the agent folders (the agent workspace, gritencode's imports folder and the folders the person lists in the window) asks every time, with Deny and Allow once only.
- Outside agents reach the engine with the agent key gritencode writes to `agent.key` in its data folder at each start; `./gritencode mcp` and the command line send it. Calls without it are refused.
- `GRITENCODE_AGENTS=deny` on the engine refuses every change from every agent, Terminal agents included (reads still work). Any other value, `allow` included, leaves the person's stored choice in charge: the engine asks, and only the person can answer in the window.
- The Agents panel shows which tools are always allowed and can forget them.

## FFmpeg

gritencode encodes with an LGPL FFmpeg build it pins (the same builds gritcut ships). `status` says which FFmpeg is in use and which hardware encoders work.

- The desktop app carries it. A source checkout downloads it on first boot into the per-person data folder, checking every file against the pinned record.
- When `status` reports FFmpeg missing, no encode can run. Ask the person to choose Help, Download gritencode's FFmpeg (LGPL) in the window, or set the `ffmpegDir` preference (`execute prefs.set {values: {ffmpegDir: "/abs/folder"}}`) to a folder holding `ffmpeg` and `ffprobe`.
- The LGPL build has no software H.264, HEVC or AV1 encoder and no MP3 encoder. H.264 and HEVC go through the machine's hardware encoder: VideoToolbox on every Mac, Media Foundation, NVENC or AMF on Windows, NVENC or VA-API on Linux. `formats {format}` and `execute format.encoders` show what works here. On a machine with none, an H.264 output fails with a sentence that says so: offer ProRes, DNxHR or VP9 instead, or ask the person to point `ffmpegDir` at an FFmpeg they installed that has libx264 (their own install, not shipped by gritencode).
- A system FFmpeg is used only when neither is present; it may lack encoders formats expect, and `formats {format}` then shows them as missing.

## When something is wrong

| Message | What to do |
| --- | --- |
| `The gritencode engine is not running and could not be started` | Ask the person to run `./gritencode boot` in the gritencode folder or open the desktop app, then retry. |
| `No gritencode window is open to ask the person for permission` | The policy is `ask` and no window is open. Ask the person to open gritencode (or start the agent from its Terminal panel), then retry. |
| `Nobody answered the permission request` | The dialog timed out. Ask the person to answer it in the gritencode window. |
| `Outside agents are turned off (GRITENCODE_AGENTS=deny)` | No agent may change the queue, Terminal agents included; reads still work. Only the person can change this, by starting gritencode without that setting. |
| `The gritencode engine stopped answering` | The engine exited or is busy past the timeout. `status` again; if it fails, ask the person to restart gritencode. |

## Several windows

More than one gritencode window can watch the same engine (`status` reports `windows`). They all show the same queue and follow the same selection. Changes from any window, agent or command line appear in all of them.
