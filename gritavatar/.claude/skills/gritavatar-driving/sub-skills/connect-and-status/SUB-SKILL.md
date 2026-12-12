---
name: connect-and-status
description: Connects an agent program to GritAvatar's MCP server, makes the first calls and explains when a change waits for the person. Use when registering the gritavatar server, when a call is refused or waits, and to read status, the command list and the document.
---

# Connect and status

## Registering the server

The server is the launcher's `mcp` command: `[checkout]/gritavatar mcp` on stdio (`gritavatar.bat mcp` on Windows). The checkout already carries the registration for agent programs started inside it: `.mcp.json`, `.codex/config.toml` and `.cursor/mcp.json` name the server `gritavatar`. To register it for an agent program everywhere, the person runs `./gritavatar agents install` (with `--dry-run` first to see what would change); it writes the same entry into each program's own settings.

`./gritavatar mcp` is a bridge to the running engine when one answers on this computer, so the window shows every change; when none answers it works alone on the same data folder (headless). `--connect HOST:PORT` (or `auto`) insists on a running engine and never falls back; `--headless` never looks for one; `--settings-dir ''` gives a throwaway data folder for a trial. A program started from a tab of the window's agent dock is already connected over HTTP; see `sub-skills/agent-dock/SUB-SKILL.md`.

## The first calls

1. `gritavatar_status`: `app`, `version`, `revision`, `character` (the open character's name, or null), `commands`, `data_folder`, `engine` (`running` when the window's engine answers, `headless` when this server works alone), and `outside_agents`, the person's standing choice: `ask`, `allowed` or `blocked`.
2. `gritavatar_list_commands`: every command with its name, title, summary, parameters, read-only flag and its `cmd_` tool. This is the catalogue the window's palette shows.
3. `gritavatar_get_doc`: the open character's state (`open`, `revision`, `name`, `path`, `project`, `unsaved`, `undo`, `redo`), its `summary` (nodes, params, textures, roots) and its `clips`; with none open, `{open: false, revision}`. The revision rises by one with every change, undo and redo included, whoever made it.

## When a change waits

Reading never waits. A change (any command that is not read-only, undo and redo) from an outside agent is gated by the person:

| `outside_agents` | `engine` | What happens to a change |
| --- | --- | --- |
| `ask` | `running` | The window asks the person, showing every argument in full; the call waits up to 90 seconds for the answer. At most four questions wait at once; a fifth is refused. |
| `allowed`, or this tool always allowed | either | It runs at once. Always allows one tool for every outside agent, never a program by its name, and is never offered for `gritavatar_execute`. |
| `blocked` | either | Refused: nothing was changed. |
| `ask` | `headless` | Refused: the app is not open, so nobody can allow it. Ask the person to start GritAvatar, then try again. |

A refusal says which of these it was. Paths an agent gives (open, import, rig from, save, export) must be full paths inside the folders `gritavatar_folders` lists: the agent folder, GritAvatar's exports folder and the open project's folder. A write never replaces an existing file other than the open project the person opened; a path outside is refused before anything is asked. When the person declines, do not send the same change again another way; say what you wanted to do and let them choose.

## Results and errors

- A command's result is `{ok, command, result, revision}`; undo and redo answer `{revision, labels, label}` with the titles of the steps taken back or put back.
- A bad call is refused with one plain sentence: a missing or mistyped parameter, a node, clip or take that does not exist, empty or too long text, an unknown tool. Fix the call; do not repeat it unchanged.
- A tool the server does not list does not exist. Use `gritavatar_execute` with a name from `gritavatar_list_commands`, never a guessed tool name.
