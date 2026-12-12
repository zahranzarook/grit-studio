---
name: mcp-setup
description: "Connect gritcut's MCP server to Claude Code, Codex, Cursor, Claude Desktop, VS Code or another MCP client, and diagnose a connection that fails. Use for adding the server to a client, the server not appearing, gritcut not answering, and environment variables."
---

# MCP Setup

## Purpose

Get the 34 gritcut tools reachable from an MCP client and driving the gritcut that is running, and diagnose it when they are not.

## Where the server comes from

The installed app includes it: its engine, run as `gritcut-engine --mcp`, is the MCP server, over stdio. Nothing else is installed. From a checkout, `./gritcut mcp` runs the same server (`backend/app/agent_mcp.py`) with the engine's virtualenv (or `mcp/.venv` from `cd mcp && ./oc_install`), and starts the engine on 127.0.0.1:8040 first when nothing answers (`GRITCUT_MCP_NO_START=1` skips that; its log is `gritcut-engine-mcp.log` in the temp folder). `mcp/gritcut_mcp.py` is the bare launcher without the engine start.

## A checkout is already connected

Opened in a gritcut checkout, Claude Code reads `.mcp.json`, Codex `.codex/config.toml` and Cursor `.cursor/mcp.json`, and all three run `./gritcut mcp`; `./gritcut claude` starts Claude Code there with the server connected and its tools allowed. To set the clients up for the user account instead, so gritcut is reachable from any folder, run `./gritcut agents install` (or name one: `claude`, `codex`, `cursor`, `antigravity`, `grok`; `--dry-run` shows what it would write). It registers `./gritcut mcp` from that checkout and copies this skill to `~/.claude/skills` and `~/.agents/skills`; for Antigravity and Grok Build it writes the MCP server only, Grok Build's as `[mcp_servers.gritcut]` in `~/.grok/config.toml` (or `$GROK_HOME/config.toml`). `./gritcut agents status` lists the clients found.

## Add it to a client

The simplest route is in the app: **Settings, Connections, AI agents** shows, for each client, the exact command or config with this copy of gritcut's path filled in, and a Copy button. The shapes, with `[engine]` for the path it shows (on macOS inside `gritcut.app/Contents/MacOS/gritcut-engine`):

- **Claude Code:** `claude mcp add gritcut --scope user -- [engine] --mcp`, then `claude mcp list` shows whether it connects.
- **Codex:** in `~/.codex/config.toml`, a `[mcp_servers.gritcut]` table with `command = "[engine]"` and `args = ["--mcp"]`.
- **Cursor:** in `~/.cursor/mcp.json`, `mcpServers.gritcut` with `command` and `args`.
- **Claude Desktop:** the same `mcpServers` entry in `claude_desktop_config.json` (on macOS in `~/Library/Application Support/Claude/`, on Windows in `%APPDATA%\Claude\`), then restart it.
- **VS Code:** in `.vscode/mcp.json`, `servers.gritcut` with `"type": "stdio"`, `command` and `args`.
- **Any other client:** the command and `--mcp`; the transport is stdio.

## How it finds gritcut

While gritcut runs, its engine publishes its address in `engine.json` in gritcut's data folder, and withdraws it when it stops. Every call reads it afresh and checks that gritcut answers there, so quitting and reopening gritcut breaks no connection, and a file left by an engine that was killed is ignored.

| Variable | Default | What it does |
| --- | --- | --- |
| `GRITCUT_ENGINE` | none | An engine address to use instead of finding the running app. Without it: the published address, else `http://127.0.0.1:8040`, where `./gritcut` starts a source run. |
| `GRITCUT_DATA_DIR` | gritcut's data folder | Where to look for `engine.json`; set it when the app runs with a custom data folder. |
| `GRITCUT_MCP_SESSION` | `mcp` | The name the server gives itself to the engine; gritcut shows it under Settings, Connections. |
| `GRITCUT_MCP_TIMEOUT` | `120` | Seconds before a call to the engine gives up. |

## When it does not work

Work through `checklists/connection-troubleshooting.md` in order. Most failures are one of the first two steps, and neither is a problem with this skill or with the tools.

## Gate

The client lists the server as connected, and `gritcut_status` returns the engine's version and address rather than an error.
