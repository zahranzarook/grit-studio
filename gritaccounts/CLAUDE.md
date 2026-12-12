# GritAccounts

A local-first business app that is the system of record for a small company. Go server, vanilla TypeScript and Vite client in `web/`, Tauri 2 shell in `src-tauri/`. Apache-2.0, Copyright 2026 NodeAgentc, Inc. Built and released for macOS, Windows and Linux.

## Repo layout notes

- `internal/app` is the module seam: every feature is a `Module` with `ID()` and `Mount(r *httpx.Router, d *Deps)`.
- `embed.go` embeds `web/dist` into the binary. `src-tauri/` starts the server as the sidecar `binaries/gritaccounts-server`.
- `docs/BEHAVIOURS.md` is the specification; every phase's exit criterion traces to it. Outside reference products are never opened or copied.
- `gritaccounts`, `gritaccounts_oc_install` and `build_app` at the root are the scripts the repo ships, not build output.
- Agents reach the app through `./gritaccounts cli mcp` (stdio MCP, a client of the server with an app token), the engine's `internal/agent` module (`/api/agent/*` and the `/api/live` stream) and the window's command registry. Every new user action is a registered command with typed params; money-moving, destructive and people actions stay behind the owner's approval. See `docs/ledger/agents.md`. There is no `.mcp.json`: the server needs the user's own app token.
- The planning documents (`DEV_PLAN.md`, `BUILD_NOTES.md`) live in a planning sidecar outside the repo.

## Skills

- `gritaccounts-harness`: the repo map, commands, ports and environment, the rules of the build, the ledger invariants the code must never break, and how work is handed back. Use it for any change to this repository.

## Commits

Commits are made under GRIT Technologies' own git identity. Keep the licence files, notices and every copyright line as they are, and add GRIT's own changes beside them.

