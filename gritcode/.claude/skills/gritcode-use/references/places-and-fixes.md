# Places, shortcuts and fixes

## Contents

- The data folder
- Inside a project
- Ports
- Shortcuts for these tasks
- Common failures

## The data folder

Chosen in this order: `GRITCODE_DATA_DIR` if set; `GritCodeData` beside the app in portable mode; `~/GritCode` if it exists; else `~/Library/Application Support/gritcode` on macOS, `%APPDATA%\gritcode` on Windows, `~/.local/share/gritcode` on Linux. Help > About GritCode shows the folder in use.

It holds, among others: `recent.json`, `identity.json`, `worktrees/` (one folder per session), `run-worktrees.json`, `runs/` (saved graph runs, one folder per workspace), `mcp-clients.json` (approved outside clients, token hashes only), `keybindings.json` (the shortcuts the person changed), `agent-paths.json` (program paths from Preferences > Agents), `gritnetwork.json` and a `gritnetwork/` folder (the Route through GritNetwork switch and its certificate bundles), `ide.json` (the Claude Code in the editor switch), `engine.port`, and `Logs/gritcode-engine.log`. Secrets are not in these files: they live in the system keyring under the service name `gritcode`; only on a computer without a keyring are the Preferences and Cogentics keys kept in `secrets-local.json`, readable by the user only.

## Inside a project

GritCode writes only to `.gritcode/` (graphs, recipes, plugins, MCP settings, the task file `tasks.json` and the launch file `launch.json`) and, for sessions and runs, to their worktrees. The person's working copy changes only when they accept a hunk or save a file.

## Ports

From a source checkout the window is 5650 and the engine 5655 (`GRITCODE_PORT` moves the engine). The desktop app picks a free engine port and writes it to `engine.port`, which is how the MCP launcher finds it.

## Shortcuts for these tasks

`Ctrl` is `Cmd` and `Alt` is `Option` on macOS. These are the defaults; the person may have changed them under Preferences > Keys, so name the command as well as the key.

| Action | Windows and Linux |
| --- | --- |
| Open Folder | `Ctrl+O` |
| Preferences | `Ctrl+,` |
| Command palette | `Shift+Ctrl+P` or `Ctrl+K` |
| Toggle Terminal | `Ctrl+J` |
| New Claude Code Session | `Shift+Ctrl+A` |
| Answer Existing Slot Prompt | `Alt+Ctrl+G` |
| Studio | `Alt+Shift+S` |
| Run Graph | `Alt+Ctrl+R` |
| Run Build Task | `Shift+Ctrl+B` |
| Commit (in the commit box) | `Ctrl+Enter` |

## Common failures

- The engine does not start: the packaged app says "The GritCode engine failed to start. Please relaunch the app." From a checkout run `./gritcode doctor`, then `./gritcode install`. Read `Logs/gritcode-engine.log`. Home shows "Engine offline" when the window cannot reach it.
- A port is in use: `./gritcode doctor` names it; start with another `GRITCODE_PORT`.
- Actions fail with 403 after the engine restarted in a browser development build: reload the window to fetch a new window token.
- A session cannot start: the folder must be a git repository with at least one commit, and the agent program must be found (give its path under Preferences > Agents > Agent programs, or set `GRITCODE_CLAUDE_BIN`, `GRITCODE_CODEX_BIN`, `GRITCODE_CURSOR_BIN` or `GRITCODE_ANTIGRAVITY_BIN`).
- The task list says the workspace must be trusted: use File > Trust This Workspace. A task shown greyed out carries the reason (a variable other than `${workspaceFolder}` or `${workspaceFolderBasename}`, or a field GritCode cannot use).
- A shortcut cannot be changed: the engine is offline, or the key has no `Ctrl`, `Cmd` or `Alt` and is not a function key. The editor's own keys (folding, the find panel) are not in the list.
- A Codex, Cursor, Antigravity or Grok session shows no gate cards: that is expected, gate cards need Claude Code.
- A project's language server or a custom language server does not start (the status bar says it needs trust): trust the workspace, then Go > Restart Language Servers if it still does not start. GritCode never installs a server; Go > Language Servers... shows the install line.
- Node.js debugging says js-debug was not found: download js-debug-dap from the vscode-js-debug releases page on GitHub, unpack it, and set the folder under Preferences > Language Servers > Run and Debug. GritCode never downloads it. Python debugging needs debugpy in the Python it runs.
- An outside MCP client says GritCode is not running or did not accept it: see `connect-mcp-client`.
- gritmemory is not found: Home shows "gritmemory is not installed"; use Install gritmemory or set its folder under Preferences > gritmemory. `gritmemory_slot` needs the gritmemory service running and does not start it.
