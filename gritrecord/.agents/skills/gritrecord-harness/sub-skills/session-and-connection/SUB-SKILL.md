---
name: session-and-connection
description: Connect GritRecord's MCP server to Claude Code, Codex, Cursor, Claude Desktop or VS Code, and diagnose a connection that fails. Use for adding the server to a client, Settings then Agents in the app, the Claude Code plugin, Grit Studio, the gritrecord tools not showing up, the server not starting, a missing build, outside-root refusals, and player links that do not open.
---

# session-and-connection

## Where the server comes from

One of, in this order of preference:

- **The installed app:** `gritrecord-desktop mcp` (macOS `/Applications/GritRecord.app/Contents/MacOS/gritrecord-desktop`, Windows `%LOCALAPPDATA%\Programs\GritRecord\gritrecord-desktop.exe`, Linux the AppImage or `/usr/bin/gritrecord-desktop`). It brings its own Node, so GUI clients started outside a shell find it. Grit Studio registers this one for every client it connects.
- **The command line:** `gritrecord mcp` where the package is installed.
- **A checkout:** `node dist/src/cli.js mcp` after `npm ci && npm run build`.

Transport: stdio. It needs no running GritRecord to validate, record, list or get; player links open only while `gritrecord serve` or the desktop app runs, and are worked out on every call, so reopening the app breaks no link.

`--codebase DIR` is optional: it names the root code anchors and walkthrough files may be read from. Recording a website needs none. Without it, `GRITRECORD_CODEBASES` (a path list, for several), else the folder the server started in (none when that is the home folder or `/`).

## A checkout is already connected

Opened in a GritRecord checkout, Claude Code reads `.mcp.json`, Codex `.codex/config.toml` and Cursor `.cursor/mcp.json` (with the rule in `.cursor/rules/gritrecord.mdc`); all three run `node dist/src/cli.js mcp --codebase` on the checkout. Build first (`npm run build`). The checkout is also a Claude Code plugin (`.claude-plugin/plugin.json`, with both skills and the server): `/plugin marketplace add <checkout or repository>` then `/plugin install gritrecord@gritrecord`.

## Set the clients up for the user account

- **In the app:** Settings, Agents. Each client has a row with the exact text to paste, a Copy button, a Connect button that writes it (with a backup), and whether it is connected.
- **From a terminal:** `gritrecord agents install` (from a checkout, `npm run agents -- install`) sets up Claude Code, Codex and Cursor; name some to choose (`claude`, `codex`, `cursor`, `desktop`, `vscode`), `--dry-run` prints what it would write, `--codebase DIR` fixes the root, `--node` registers this Node and build even when the app is installed. It backs up every config it changes and copies the skills to `~/.claude/skills` and `~/.agents/skills`. `gritrecord agents status` lists each client, whether it is here and whether it is connected (`--snippets` prints the text to paste).

By hand, with `CMD` and `ARGS` for what `gritrecord agents status --snippets` prints (the app's `gritrecord-desktop` with `mcp`, or the absolute Node with `dist/src/cli.js mcp`):

- **Claude Code:** `claude mcp add --scope user gritrecord -- CMD ARGS`, then `claude mcp list`.
- **Codex:** in `~/.codex/config.toml`, `[mcp_servers.gritrecord]` with `command`, `args` and `tool_timeout_sec = 1200` (a recording may take 15 minutes).
- **Cursor:** in `~/.cursor/mcp.json`, `mcpServers.gritrecord` with `command` and `args`.
- **Claude Desktop:** the same `mcpServers.gritrecord` entry in `claude_desktop_config.json` (macOS `~/Library/Application Support/Claude/`, Windows `%APPDATA%\Claude\`, Linux `~/.config/Claude/`); add `"--codebase", "/abs/repo"` only for code anchors; restart it.
- **VS Code:** in the user `mcp.json` (macOS `~/Library/Application Support/Code/User/`, Windows `%APPDATA%\Code\User\`, Linux `~/.config/Code/User/`) or a workspace `.vscode/mcp.json`, `servers.gritrecord` with `"type": "stdio"`, `command` and `args`.

Without a `--codebase`, a user-account server reads anchors from the folder the client started it in, which for Claude Code, Codex and Cursor is the open project.

## When it does not work

1. **The tools do not show up.** `dist/src/cli.js` missing: run `npm run build`. Then run the command by hand; it waits silently on stdin when healthy. Node 22 or later is required (the app's binary needs none). A client that starts outside a shell may not find `node`: reconnect with `gritrecord agents install`, which writes absolute paths.
2. **Every anchor is `outside-root` or `no-codebase`.** The walkthrough's `codebase.root` is not inside a root the server was given. Restart the server with `--codebase` on that repo, or set `GRITRECORD_CODEBASES`. Do not move files into the root.
3. **A walkthrough `file` is refused.** Files are read only inside the roots, as regular files of at most 1 MB, never secret-looking names.
4. **Recording fails at once.** The headless browser is missing: `npx playwright install chromium` in the checkout.
5. **A player link does not open.** GritRecord is not running (`gritrecord serve`), or it runs on another port (`GRITRECORD_PORT`) or data folder (`GRITRECORD_DATA`, which holds the token) than the MCP server.

## Gate

The client lists `gritrecord` as connected and `gritrecord_guide` returns the format.
