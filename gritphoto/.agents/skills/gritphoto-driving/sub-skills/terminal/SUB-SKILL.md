---
name: terminal
description: Terminals, shells and running commands in relation to gritphoto when an agent is driving it. Use when the person asks for a terminal inside gritphoto, to run a shell command from gritphoto, to have gritphoto start Claude Code, or asks how to start, stop or reconnect gritphoto itself so the MCP tools work. gritphoto has a terminal dock (Mod+J) for the person but no MCP terminal tool; this explains how to start the engine, what to ask the person to run, and the command line that runs gritphoto commands.
---

# terminal

The gritphoto window has a terminal dock (Window > Terminal, Mod+J), a Claude Code panel and Agent Connect for the person, but the MCP catalogue has no terminal or shell tool: an agent drives gritphoto through the picture tools and the command tools (`list_commands`, `describe_command`, `run_command`, `run_commands`). Do not claim to run shell commands "inside gritphoto". From a shell, `./gritphoto cli` lists and runs the same commands against the open window.

## What the person may need to run

These are commands for the person to run in the gritphoto folder, or for you to run in your own shell only when you have a shell tool and the person has asked.

| Goal | Command |
| --- | --- |
| Start gritphoto (engine and web window) for development | `./gritphoto boot` |
| Start the engine serving the built app, one process | `./gritphoto serve` (after `./gritphoto build`) |
| Check the machine is ready | `./gritphoto doctor` |
| Connect Claude Code, Codex, Cursor, Antigravity and Grok to gritphoto for this user | `./gritphoto agents install` (add `--dry-run` to see what it would do first) |
| Run the MCP server as a client would (stdio) | `./gritphoto mcp` (it starts the engine if none is running) |
| Windows | the same commands as `gritphoto.bat boot`, `gritphoto.bat install` |

`./gritphoto mcp` is what `.mcp.json`, `.cursor/mcp.json` and `.codex/config.toml` already run, so inside the gritphoto repository the tools connect without setup. The engine listens on `http://127.0.0.1:8190`; `GET http://127.0.0.1:8190/api/mcp/status` reports `live` (a window is polling), `allowed` (outside agents are on) and the tool count.

## Reconnect checklist when the tools do not respond

1. Call `get_document`. If it works, the problem is not the connection.
2. "gritphoto is not open": ask the person to run `./gritphoto boot` or open the gritphoto app; gritphoto may also open a browser tab by itself.
3. "did not allow outside agents": ask them to allow it in the gritphoto window (the question offers Deny, Allow once and Always allow) or under Preferences > Plugins, Outside agents. After a Deny that agent is refused for ten minutes. "Agents are blocked in gritphoto": the person set Outside agents to Blocked; do not retry, tell them.
4. No gritphoto tools at all: the MCP server is not registered in this client. Ask the person to run `./gritphoto agents install`, then restart the client.
5. "gritphoto did not answer in time": the window is busy with a long task; wait and retry once.

## What to say when asked for more

- A shell inside gritphoto, or gritphoto launching an agent: the person has the dock and the Claude Code panel; those are theirs to use, not tools. The agent drives gritphoto through MCP. Offer to do the picture task directly with the tools.
- Scripting many pictures: gritphoto has batch processing and Actions in the window (File > Automate); an agent can instead repeat the tool recipe per file with `open_file` and `export_image`.
- For changing gritphoto's code to add such a feature, that is a development task: use `gritphoto-harness`.
