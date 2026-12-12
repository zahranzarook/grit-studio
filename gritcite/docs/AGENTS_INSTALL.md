# Agents install

`./gritcite agents install` registers GritCite's MCP server with the agent clients on this computer, for the person running it, and copies the `gritcite` skill (`.claude/skills/gritcite/`) where those clients read skills. It writes only under the home folder of the person who runs it, and only the files below. `gritcite.bat agents install` does the same on Windows.

## Commands

| Command | What it does |
| --- | --- |
| `./gritcite agents install --dry-run` | Prints every file it would write or copy and changes nothing |
| `./gritcite agents install` | Registers the server read-only with all four clients |
| `./gritcite agents install codex cursor` | Only the clients named (`claude`, `codex`, `cursor`, `antigravity`) |
| `./gritcite agents install --allow-write` | Registers `./gritcite mcp --allow-write`, so the write tools are listed. Only with this flag |
| `./gritcite agents check` | Reports, per client, whether `gritcite` is registered and whether it is read-only or write-enabled, and whether the skill copies are present |

Running install twice changes nothing the second time: each line reads "already". Running it with `--allow-write` after a read-only install switches the existing `gritcite` entry to the write-enabled one, and running it again without the flag switches it back.

## What it writes, per client

The server command is the absolute path of this checkout's `gritcite` launcher (`gritcite.bat` on Windows) with the argument `mcp`.

| Client | File | Entry |
| --- | --- | --- |
| Claude Code | its own user config, through `claude mcp add --scope user gritcite -- [path]/gritcite mcp` | When the `claude` command is not on the path (or `GRITCITE_CLAUDE_BIN`), nothing is run and the command is printed for the person |
| Claude Code skill | `~/.claude/skills/gritcite/` | A copy of the skill folder |
| Codex | `$CODEX_HOME/config.toml`, else `~/.codex/config.toml` | A `[mcp_servers.gritcite]` table with `command`, `args`, `startup_timeout_sec = 90`, `tool_timeout_sec = 600` |
| Codex and Cursor skill | `~/.agents/skills/gritcite/` | A copy of the skill folder |
| Cursor | `~/.cursor/mcp.json` | `mcpServers.gritcite` = `{"command": ..., "args": ["mcp"]}` |
| Antigravity | `~/.gemini/config/mcp_config.json` | `mcpServers.gritcite`, the same shape. An older `~/.gemini/antigravity-cli/mcp_config.json` is reported and left alone |

## What it never touches

- Any other server in the same file. Only the `gritcite` key or table is added or replaced.
- A `gritcite` entry GritCite did not write (one whose command is not this launcher): install says "left alone" and moves on.
- A file that is not valid JSON or not an MCP servers file: reported, left alone.
- Anything in this repository, and anything outside the files above.

Before a config file that already exists is changed, a copy is kept beside it as `[file].bak-YYYYMMDD-HHMMSS`.

## How to undo it

- Claude Code: `claude mcp remove gritcite --scope user`, and delete `~/.claude/skills/gritcite/`.
- Codex: delete the `[mcp_servers.gritcite]` table from the config file, or restore the `.bak-` copy; delete `~/.agents/skills/gritcite/`.
- Cursor and Antigravity: delete the `gritcite` key under `mcpServers`, or restore the `.bak-` copy.

There is no uninstall verb; the undo is these edits by hand. `./gritcite agents check` confirms the result.

## Trying it safely

Point `HOME` at an empty folder to see the whole effect without touching a real home:

```bash
HOME=/tmp/fc-home ./gritcite agents install --dry-run
HOME=/tmp/fc-home ./gritcite agents install
HOME=/tmp/fc-home ./gritcite agents check
```

The server it registers is the one `./gritcite mcp` starts. It answers on stdio and is read-only unless the person passed `--allow-write` at install.
