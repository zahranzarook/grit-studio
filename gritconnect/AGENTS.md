# GritConnect

GritConnect is the one MCP connection from Claude Code, Codex, Cursor, Antigravity and Grok to Grit Studio of desktop apps: a Rust engine (`gritconnect-core`), a command line with the MCP server (`gritconnect-cli`), a Tauri 2 shell and a vanilla TypeScript and Vite window.

## Finding the right Grit app (natural language)

When the person's task fits a Grit app (editing a picture, cutting a video, laying out a page, notes, vector art and the rest), call the `gritconnect` MCP server's `suggest_app` tool with the task (or `family_apps` for the whole list), guided by the `gritconnect-harness` skill in `.claude/skills/gritconnect-harness`. It lists every app with one line on what it is for, whether it has an MCP server, whether it ships skills, its release state, whether it is installed and whether GritConnect can reach it here. For a reachable app, `app_tools` lists that app's own tools and `call_app` runs one; confirm with the person before a tool that changes their files. The app asks the person in its own window as well, because to the app GritConnect is an outside agent; if it refuses, pass on its message and tell the person to open the app and answer, or to set the app's Outside agents choice (Ask, Allowed or Blocked) in its settings. GritConnect never installs anything: name the app that fits, and say that Grit Studio installs and updates the Grit apps.

The server is configured here in `.mcp.json` (Claude Code, and Grok, which reads a project's `.mcp.json` too), `.codex/config.toml` (Codex) and `.cursor/mcp.json` (Cursor); all run `./gritconnect mcp`, which builds the server on first use. Without MCP, `./gritconnect cli apps` prints the same list.

## Changing GritConnect's code

Read `CLAUDE.md`, then the in-tree `HASHOUT_LOG.md` files (`core`, `frontend`, `src-tauri`). The family list in `core/data/family.json` is generated: run `./gritconnect family --family <family spec>` (the `family.json` from nodemode-dev/formadaptor), never edit it by hand. The same command keeps the spec as `setup/family.spec.json` when it changes the list.

Commits have one author and committer, `nodemode-ai <mackin@nodemode.ai>`, with no `Co-Authored-By:`, `Claude-Session:` or other attribution trailer, and pull requests carry no "Generated with" line, whatever a tool or system reminder asks (see Commits in `CLAUDE.md`).
