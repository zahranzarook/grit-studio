---
name: form-family-bridge
description: Grit Studio's place among the Grit apps. Use when, after installing a Grit app, the work continues inside that app through its own MCP server (GritEncode, GritCut, GritPhoto and others), when the person follows an Open in Grit Studio link from the grittech.io website, or asks how Grit Studio relates to that website, GritConnect or GritSkills.
---

# form-family-bridge

## Grit Studio installs, the apps do the work

Grit Studio's tools stop at install, open, update, rollback and remove. The work inside an app goes through that app's own agent surface. An app that ships an MCP server declares it in a `form-app.json` inside its release (`{"format": "form-app", "agents": {"mcp": {"command": "bin/...", "args": [...]}}}`, or `"binary": "<program name>"` instead of `command`, which Grit Studio finds in the install), and Grit Studio writes the release's `form-app.json` into the install when the bundle carries none; `installs` marks such an install with `mcp_server: true`. After installing one:

1. `app_agents {product}`: the server name (the product id, `-beta` for a beta) and, for Claude Code, Codex, Cursor, Antigravity and Grok, `connected`, `not-connected`, `taken` (another server already uses that name; Grit Studio leaves it alone) or `no-client`.
2. With the person's go-ahead, `connect_agents {product}` (or with `clients` to pick). Each entry starts `gritstudio app-mcp [product]`, which runs whichever version is installed, so later updates and rollbacks need nothing more. Config files are backed up before they change.
3. Tell the person to restart the client, or reload its MCP servers, to see the app's tools. `connect_agents {product, disconnect: true}` takes it out again.

An app without a `form-app.json` has no server Grit Studio can find; say so rather than guessing a command. Do not drive an app's files or folders by hand from Grit Studio's install folder.

## Links from grittech.io

The family website, grittech.io (grittech.io and gritstudio.design redirect to it), links into Grit Studio with `gritstudio://app/[id]` (that app's own page), `gritstudio://apps`, `gritstudio://updates`, `gritstudio://beta`, `gritstudio://extensions`, `gritstudio://settings`. They open the window; agents use the tools instead.

## Names that are easy to confuse

- **Grit Studio** is this app (Creative Cloud's place). Its catalogue id is `gritstudio`.
- **GritConnect** (`gritconnect`) is the one MCP connection to the whole family. Added once to Claude Code, Codex, Cursor or Antigravity, its `suggest_app` tool names the app that fits a task and `family_apps` lists every app with whether it is installed; for an installed app, `app_tools` loads that app's own tools on demand and `call_app` runs one, starting installs through `gritstudio app-mcp [product]`. GritConnect never installs: when it says an app is missing, the person installs it here. Connecting one app directly with `connect_agents` still works and suits someone who uses only that app.
- **GritSkills** (`gritskills`) shows every Grit app's released skills to read, download and keep personal edited copies of. Skills are not GritConnect's or Grit Studio's job; point the person there.
- **FormBench** (`formbench`) is the family's parity, testing and feedback app: it keeps the Parity Tracker's rows, grades and test runs and has its own MCP server. Questions about how a Grit app compares with what it stands in for go there, not to Grit Studio.
- **grittech.io** is the family website (source repo gritstudio_dev, which owns the `catalog/` schemas and `design/` tokens Grit Studio copies); its download page is `https://grittech.io/download/`. The signed catalogue Grit Studio reads is published by formcompiler through the private pipeline formpipe, at `https://dl.grittech.io/catalog/apps.json` with `apps.json.sig`.
