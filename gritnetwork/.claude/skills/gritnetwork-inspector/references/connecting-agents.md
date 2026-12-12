# Adding the GritNetwork MCP server to a client

`gritnetwork mcp` is an MCP server on stdio. The client starts it as a child process; it reads `[data]/endpoints.json` and `[data]/token` on every tool call, talks to the running GritNetwork on loopback, and starts no other program. GritNetwork itself has to be running already (the app, or `gritnetwork serve`).

It speaks protocol 2026-07-28 (per-request `_meta`, `server/discover`, no session) and answers the `initialize` handshake of 2025-11-25, 2025-06-18 and 2025-03-26 for clients that still send it.

## Configuration

The command is the `gritnetwork` binary with the single argument `mcp`. Give the full path when `gritnetwork` is not on the client's PATH. Set `GRITNETWORK_DATA` only when GritNetwork runs with a data folder other than `~/gritnetwork`.

A project `.mcp.json`, read by MCP clients that use that file:

```json
{
  "mcpServers": {
    "gritnetwork": {
      "command": "gritnetwork",
      "args": ["mcp"]
    }
  }
}
```

Codex, in `~/.codex/config.toml`:

```toml
[mcp_servers.gritnetwork]
command = "gritnetwork"
args = ["mcp"]
```

Cursor, in `.cursor/mcp.json` or the user-level file:

```json
{
  "mcpServers": {
    "gritnetwork": { "command": "gritnetwork", "args": ["mcp"] }
  }
}
```

With a different data folder, add `"env": {"GRITNETWORK_DATA": "[path to the data folder]"}` beside `args` (in TOML, `env = { GRITNETWORK_DATA = "[path]" }`).

## What to expect

- Read-only tools run without asking in most clients. `export_har` writes one new file under `[data]/exports`. `clear_flows`, `set_interception` and `set_passthrough` are marked destructive, so a client that honours annotations asks the person first.
- When GritNetwork is not running, every tool answers with an error that says to start it. Start it and call the tool again; nothing needs restarting on the client side.
- Nothing the server writes to stdout is anything but protocol messages. Its one start line and any warnings go to stderr.

## Checking the connection

Ask the client to call `proxy_status`. A good answer names the proxy address and the interception mode. If the client cannot list the tools at all, run `gritnetwork mcp` in a terminal: it prints its start line on stderr and waits for input; close it with Ctrl-D (Ctrl-Z then Enter on Windows).
