# Ports, environment and data folder

## Contents

- Ports
- Environment variables
- Files the engine keeps in its data folder

## Ports

| Service | Address | Notes |
| --- | --- | --- |
| Window | http://localhost:5410 | Vite dev server, `server.host` false, `strictPort`. |
| Preview | http://localhost:5411 | `vite preview` of the built window, also strict. |
| Engine | http://127.0.0.1:8410 | FastAPI, loopback only; `GRITBRICKS_PORT` moves it. |

The three numbers live in `setup/lib.sh`, `frontend/vite.config.ts` and `backend/app/core/config.py`. When a task gives an agent its own ports, set `GRITBRICKS_PORT` for the engine; `setup/boot_frontend` passes it to the window's proxy as `GRITBRICKS_BACKEND_PORT`. Never stop a process you did not start.

## Environment variables

Set them in the shell. A `backend/.env` file is read with `setdefault`, so a real environment variable wins; never commit one. The tree is the authority: search for `GRITBRICKS_` to find every reader.

| Variable | Read by | Meaning |
| --- | --- | --- |
| `GRITBRICKS_PORT` | setup scripts, engine | The engine's port (default 8410). |
| `GRITBRICKS_BACKEND_PORT` | `frontend/vite.config.ts` | Development only: the engine port the window proxies to. |
| `GRITBRICKS_DATA_DIR` | engine | The data folder. Default: the platform's app data folder under `GritBricks`. |
| `GRITBRICKS_LDRAW_DIR` | engine (`library/locate.py`) | A parts library folder to use when the settings name none; how a check runs against a library unpacked by hand. Nothing from it is ever committed. |
| `GRITBRICKS_RELOAD` | `setup/boot_backend`, `backend/boot_backend` and their `.bat` twins | `1` runs uvicorn with reload on `backend/app`, as `--reload` does; off when unset, so an edit never restarts a running engine. |
| `GRITBRICKS_HOST` | `gritbricks_engine.py` | The address the engine binds, read by the engine's entry as the desktop app starts it. It is 127.0.0.1, `localhost` or `::1`; any other value stops the start with a `gritbricks-start-error:` line and exit code 6, because the engine listens on this computer only. The boot and serve scripts ignore it and always listen on 127.0.0.1. |
| `GRITBRICKS_URL`, `GRITBRICKS_TOKEN` | `./gritbricks mcp` bridge, `cli` | The running engine's address and agent key, instead of reading `engine.port` and `agent.token` from the data folder. The agent key opens `/mcp` only. |
| `GRITBRICKS_CALLER_DIR` | `setup/cli` | The folder `cli` was run from, so a relative `path` is read from there. Set by the launcher. |
| `GRITBRICKS_SHELL_PID` | engine | The desktop shell's pid, so the engine ends with the shell. Set by the shell. |
| `GRITBRICKS_WINDOW_PORT`, `GRITBRICKS_PREVIEW_PORT`, `GRITBRICKS_ROOT` | `setup/lib.sh` | Set by the setup scripts themselves (5410, 5411, the checkout); not read from the environment. |
| `GRITBRICKS_PORTABLE` | engine | `1` keeps the data beside the app, in `GritBricksData`. |
| `GRITBRICKS_DIST` | engine, `setup/serve` | A built window folder to serve instead of `frontend/dist`. |
| `GRITBRICKS_DESKTOP` | engine | `1` when the desktop shell started the engine. |
| `GRITBRICKS_CORS_ORIGINS` | engine guard | Extra window origins accepted, for development only. A window on a port other than 5410 needs its origin here (`http://localhost:[window]`), or the engine refuses it with 403. |
| `GRITBRICKS_API_DOCS` | engine | `1` turns on the generated API pages. |
| `GRITBRICKS_LOG_LEVEL`, `GRITBRICKS_LOG_BYTES` | engine | The log's level and size before it rotates. |
| `GRITBRICKS_WINDOW_KEY_STDOUT` | engine guard | Set by the desktop shell: the window key is handed over on standard output instead of in the page. |
| `GRITBRICKS_CLAUDE_BIN`, `GRITBRICKS_CODEX_BIN`, `GRITBRICKS_CURSOR_BIN`, `GRITBRICKS_ANTIGRAVITY_BIN` | the dock's agent programs | A program path to use instead of the one found on `PATH`. |
| `GRITBRICKS_ENGINE_URL`, `GRITBRICKS_MCP_URL`, `GRITBRICKS_TAB_TOKEN`, `GRITBRICKS_TERMINAL`, `GRITBRICKS_TERMINAL_DIR` | set by the engine in a dock tab | How a program in a dock tab reaches this engine; not set by hand. |
| `GRITBRICKS_PYI_ARCH`, `GRITBRICKS_RUST_TOOLCHAIN` | `setup/freeze_backend`, `setup/lib.sh` | Build only: PyInstaller's architecture, the Rust toolchain. |

## Files the engine keeps in its data folder

| File | Purpose |
| --- | --- |
| `open-model.json`, `open-history.json` | The open model (format `gritbricks-open-model`: its table, view, file, revision and serials) and its undo history, written after every change and moved into place. The engine's working files, never the person's model file, which only a save writes. |
| `recent.json` | The last ten model files opened or saved. |
| `settings.json` | The person's settings: library folder, primitive quality, palette lists, grid step, snap and overlap switches. |
| `library/` | The fetched parts library with its `manifest.json` and saved index, present only after the person consented to a fetch. |
| `meshes/`, `cache/connectors/` | Part meshes and derived connectors, keyed by the library update, so a part is flattened and derived once. |
| `agent.token` | The agent key of this start, mode 0600, sent as the header `x-gritbricks-token` by `./gritbricks mcp` and `cli`; the engine takes it on `/mcp` only. The window's own key is never written to disk: the desktop shell reads it from the engine's output, and a browser window takes it once per engine start with `POST /api/window/key` and the launcher's one-time code (`GRITBRICKS_WINDOW_CLAIM`, printed at the end of the window's address as `#claim=...`). |
| `agent-output/` | Mode 0700. With the open model's folder, the only place an outside agent may read model files from or write files to; a write never replaces an existing file (`gritbricks_folders` lists them). |
| `engine.lock` | Held by the running engine with a lock of the system's own (`flock`, or a byte lock on Windows), so a second engine on the same folder refuses to start; the lock ends with the process however it ends, so a leftover file never blocks a start. The pid inside only names the holder in the refusal. |
| `engine.port` | The running engine's pid and port; the stdio MCP server and `cli` read it to bridge to that engine. Written only by `gritbricks_engine.py`, not by `setup/boot_backend`'s uvicorn. |
| `agent-tabs/cursor/`, `agent-tabs/antigravity/` | The working folders of Cursor's and Antigravity's dock tabs (mode 0700), with their MCP file, `AGENTS.md`, Cursor's rule and a copy of the driving pack, written at each open. |
| `agents.json`, `agents.key` | The person's standing choice for outside agents (ask, allowed, blocked, and the tools always allowed; never a program by its name), sealed with the key so a hand edit is noticed and falls back to asking. |
| `Logs/gritbricks-engine.log` | The engine's log, rotated by size. |
