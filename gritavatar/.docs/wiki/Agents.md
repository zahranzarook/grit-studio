# Agents

The window, the command line and the MCP server call one command catalogue, so what a person can click an agent can run. A feature is a command in the engine's registry (`backend/app/cmd/`); the window's menus and palette, `./gritavatar cli` and the MCP tools all come from it.

```sh
./gritavatar cli list                          # every command
./gritavatar cli describe clip.table           # what a command takes
./gritavatar mcp                               # the MCP server on stdio
./gritavatar agents install [--dry-run]        # register with Claude Code, Codex, Cursor and Antigravity
./gritavatar agents sync | check | status      # the manifest, the command reference and the skill mirrors
```

A checkout already names the server for Claude Code (`.mcp.json`), Cursor (`.cursor/mcp.json`) and Codex (`.codex/config.toml`). Each command is a `cmd_<group>_<name>` tool; a change an agent asks for waits for the person to allow it in the window.

## Skill packs

`skills/` holds three packs, mirrored into `.claude/skills` and `.agents/skills` by `agents sync`:

- `gritavatar-harness`: for changing this code.
- `gritavatar-driving`: for using the running app, with `references/command-catalogue.md` listing every tool and command.
- `gritavatar-rigging`: for drawing a character the rigger takes.

## The dock

The agent dock in the window runs a terminal and the agent programs beside the character, each tab connected to this engine. A missing program shows the line that installs it and is never installed for you.
