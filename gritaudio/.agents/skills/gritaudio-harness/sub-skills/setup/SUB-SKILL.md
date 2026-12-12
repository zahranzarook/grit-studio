---
name: setup
description: "Connects gritaudio's MCP server to Claude Code, Codex, Cursor, Antigravity or Claude Desktop, over stdio or Streamable HTTP, and troubleshoots tools that do not appear or calls that fail. Load when setting up gritaudio with an agent or when its tools are missing."
---

# Setup

## Purpose

Get the 37 tools in front of the agent. Inside a gritaudio checkout nothing needs setting up: the repository's `.mcp.json` (Claude Code), `.codex/config.toml` (Codex, trusted project) and `.cursor/mcp.json` (Cursor) already register this server, and `.agents/skills/gritaudio-harness` mirrors this skill for agents that do not read `.claude`. The server is `backend/gritaudio_mcp/serve` in the gritaudio repository: it starts from any working directory, speaks stdio by default, and Streamable HTTP on 127.0.0.1:8061/mcp with `--http`. It reaches gritaudio's engine at `GRITAUDIO_ENGINE` (default http://127.0.0.1:8060), so gritaudio must be running.

## The quickest way

In gritaudio, Settings > Agents adds gritaudio to Claude Code, Codex, Cursor, Antigravity or Claude Desktop in one click, merging into the client's own configuration beside its other servers and keeping the previous file as a backup; it also shows each client's exact text to copy. Restart the client afterwards. In the installed desktop app the stdio command is the app's own engine with `--mcp-stdio`, which relays to the running app's session tools (the window's 37, which the six open-session tools here also reach), so the app must be open; Claude Code connects to the app over HTTP at `/mcp` instead.

## Per client, by hand

Replace GRITAUDIO with the path to the gritaudio repository.

- **Claude Code:** `claude mcp add gritaudio -- GRITAUDIO/backend/gritaudio_mcp/serve`. Over HTTP instead: start `serve --http`, then `claude mcp add --transport http gritaudio http://127.0.0.1:8061/mcp`.
- **Codex:** in `~/.codex/config.toml`, a table `[mcp_servers.gritaudio]` with `command = "GRITAUDIO/backend/gritaudio_mcp/serve"`.
- **Cursor:** in `.cursor/mcp.json` of the project (or the user's), `{"mcpServers": {"gritaudio": {"command": "GRITAUDIO/backend/gritaudio_mcp/serve"}}}`.
- **Antigravity** (Google's `agy` program): the same `mcpServers` entry, with `"args": []`, in `~/.gemini/config/mcp_config.json`.
- **Claude Desktop:** the same `mcpServers` entry in `claude_desktop_config.json`.

Then call `gritaudio_status`: it answers with the engine's version when everything is connected.

## When it does not work

Work through `checklists/connection-troubleshooting.md` in order. The first two steps resolve most cases and neither is a skill problem.
