---
name: terminal
description: Terminals, Claude Code and connecting to GritSheets when an agent is driving it. Use when the person asks for a terminal inside GritSheets, wants GritSheets to start Claude Code, or asks how to start, stop or reconnect GritSheets so the gritsheets MCP tools work. GritSheets has a terminal dock for the person but no MCP terminal tool; this says what to ask the person to run and how to check the connection.
---

# terminal

The GritSheets window has a terminal dock for the person: shell tabs, Claude Code tabs and a Chat tab, opened with Mod+J or the title bar buttons. The shells and Claude Code run in the GritSheets engine, which owns every process. The MCP catalogue has no terminal tool, and the dock's commands (`terminal-toggle`, `terminal-new`, `claude-code`, `claude-chat`) are refused to agents. Do not claim to run shell commands inside GritSheets.

## What the person may need to run

These are for the person to run in the GritSheets folder, or for you to run in your own shell only when you have one and the person asked.

| Goal | Command |
| --- | --- |
| Start GritSheets (engine and window) | `./gritsheets` |
| Connect Claude Code, Codex, Cursor and Antigravity to GritSheets for this user | `./gritsheets agents install` (add `--dry-run` to see what it would do) |
| Run the MCP server as a client would (stdio) | `./gritsheets mcp` (it starts the engine if none is running) |
| Run a window command from a shell | `./gritsheets cli run ID` |
| Windows | the same commands through `gritsheets.bat` |

`./gritsheets mcp` is what `.mcp.json`, `.cursor/mcp.json` and `.codex/config.toml` run, so inside the GritSheets repository the tools connect without setup. `GET http://127.0.0.1:8199/api/mcp/status` reports `window` (a window is connected), `allowed` (outside agents are on) and the number of commands the window mirrored.

## Reconnect checklist when the tools do not answer

1. Call `list_commands`. An empty list with a hint means no window has mirrored its catalogue yet: ask the person to open GritSheets.
2. "No GritSheets window is open": ask the person to run `./gritsheets` or open the app, then retry.
3. "did not allow": ask the person to answer the question in the GritSheets window with Allow once; the Allow outside agents switch does not skip it. A refusal holds for two minutes.
4. No gritsheets tools at all: the server is not registered in this client. Ask the person to run `./gritsheets agents install`, then restart the client.
5. "did not answer within 60 seconds": the window is busy; wait and retry once.

## Inside the dock

A Claude Code tab runs the person's own `claude` with GritSheets's MCP server attached and a per-run token, so its calls count as the window's own and are not asked the consent question. Its working folder is the Workbooks folder of GritSheets's data folder. If Claude Code is not installed, the dock shows the install line.
