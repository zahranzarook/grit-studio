---
name: session-and-connection
description: How an agent reaches gritfx. Use when the gritfx MCP server or its tools are missing, a tool reports that the engine is not running, a permission prompt or a refusal appears, the agent runs outside gritfx's Terminal panel, or the work should go through the gritfx command line instead of MCP.
---

# session-and-connection

## The pieces

- **The engine** is a local service (default `http://127.0.0.1:8250`) that holds the open project. The gritfx window, the MCP server and the command line all talk to the same engine, so they all see the same project.
- **The MCP server** `gritfx` is reachable two ways: `./gritfx mcp` (stdio; Claude Code, Codex and Cursor configs in this repository and in the agent workspace use it) and Streamable HTTP at `http://127.0.0.1:8250/mcp`. The stdio relay finds the running engine (the `GRITFX_URL` variable, then the discovery record the engine writes, then the default port) and starts one in the background when none is running.
- **The command line** `gritfx` (or `./gritfx` in the repository) exposes the same surface: `gritfx state`, `gritfx commands FILTER`, `gritfx describe ID`, `gritfx exec ID 'JSON'`, `gritfx batch 'JSON'`, `gritfx frame OUT.png --time S`, `gritfx render --wait`. Use it when MCP tools are not loaded in this session. The command line counts as an outside agent: reads (`state`, `commands`, `describe`, `frame`, `exec` of a query command) never ask, while `exec` or `batch` of a command that changes the project and `render` ask in the gritfx window first (see Permission), and fail with the reason when no window is open. `gritfx exec comp.list` lists the compositions. Success is exit status 0 with `"ok": true` in the JSON; a failure exits 1 and prints `{"ok": false, "error": "..."}`. A field named `error` inside a successful result belongs to the command (`prop.setExpression` reports the expression's own error there, `null` when it compiled), so judge success by `ok` and the exit status.

## Where agents run

| Started from | Trust | Configuration |
| --- | --- | --- |
| A Claude Code, Codex or Cursor tab started with gritfx's own buttons | trusted: gritfx gives the tab a token of its own that ends when the tab closes, nothing asks | the agent workspace: `CLAUDE.md`, `AGENTS.md`, `.mcp.json`, `.codex/config.toml`, `.cursor/mcp.json` and this skill |
| A program you start yourself in a plain shell tab in gritfx | asks once per client in the window, like any outside agent | the agent workspace files above; nothing is trusted because the tab is inside gritfx |
| The gritfx repository | asks once per client in the window | `.mcp.json`, `.codex/config.toml`, `.cursor/mcp.json` at the repository root |
| Any other folder | asks once per client in the window | `./gritfx agents install` (or the Agents panel) adds the MCP server and the skill to the user's Claude Code, Codex and Cursor setup |

## Permission

- Reads (status, get_comp, get_layer, render_frame, contact_sheet, list_commands and every query command) never ask.
- The first change from an outside agent opens a dialog in the gritfx window: **Deny**, **Allow once** (that call only; your next change asks again), **Always allow** (you, remembered). Tell the person a prompt is waiting in gritfx when you make the first change.
- `GRITFX_AGENTS=deny` on the engine refuses every agent's changes without asking, even from one the person set to Allow Always, and also from gritfx's own Chat and its Claude Code, Codex and Cursor tabs; reads still work. Nothing else changes the policy: there is no setting that skips the question, so an outside agent with no window open cannot change anything; the person opens gritfx, or starts the agent from gritfx's Claude Code, Codex or Cursor button.
- The Agents panel shows who is allowed and can forget them.

## When something is wrong

| Message | What to do |
| --- | --- |
| `The gritfx engine is not running and could not be started` | Ask the person to run `./gritfx boot` in the gritfx folder or open the desktop app, then retry. |
| `No gritfx window is open to ask the person for permission` | The policy is `ask` and no window is open. Ask the person to open gritfx (or start the agent from its Claude Code, Codex or Cursor button), then retry. |
| `something is listening on ... but does not answer` | A process holds the engine's port and does not answer. No second engine was started. Ask the person to stop that process (the message names the `lsof` line) or set `GRITFX_PORT`. |
| `Nobody answered the permission request` | The dialog timed out. Ask the person to answer it in the gritfx window. |
| `Agents are turned off in this gritfx (GRITFX_AGENTS=deny)` | No agent may edit, gritfx's own Chat and agent tabs included. Tell the person; they make the change in the window, or start gritfx again without that setting. |
| `The gritfx engine stopped answering` | The engine exited or is busy past the timeout. `status` again; if it fails, ask the person to restart gritfx. |

Background work (renders started with `wait: false`, tracking, roto, Selection-Aware-Fill, the watch folder, footage checks) is listed by `jobs.list`, waited for with `jobs.wait {timeout}` and stopped with `jobs.cancel {job}`. `editor.state` gives the whole editor at once (selection, open comps, Footage panel, jobs, undo). When a feature misbehaves on the person's machine, `help.systemReport {quiet: true}` checks FFmpeg, the GPU and the data folder, and `help.enableLogging {on: true}` records every command with its result in `logs/gritfx.log`.

## Several windows

More than one gritfx window can watch the same engine (`status` reports `windows`). They all show the same project and follow the same time and selection. Changes from any window, agent or command line appear in all of them.
