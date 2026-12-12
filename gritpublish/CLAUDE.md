# GritPublish

GritPublish is Grit Studio's site publisher. It opens what GritSite makes (a `site-export.zip`, a publication folder, or the site currently open in a running GritSite), lists the routes, and shows them in a GritSlides-style window. It previews the site on device sizes, runs checks, builds a deterministic signed package and prepares a folder per host with the commands to run (prepare-only, it never uploads). The desktop app is built and released for macOS, Windows and Linux. Vanilla TypeScript and Vite interface, Python 3.12 FastAPI engine, Tauri 2 shell, a command line and an MCP server.

## Layout

- `frontend/src/` is the window: title bar, tabs, routes strip, inspector, bottom panel, agent dock, status bar, Home, theme boot. Styles are in `frontend/src/styles/` and every `z-index` comes from `tokens.css`, whose type scale (`--fs-*`) and frame sizes (`--cv-*`) use the family's names.
- `frontend/src/dock/` is the family's agent dock (module 2.3.1) and `backend/app/services/agent_lookup.py` the family's finder for the agent programs: both are copied from GritPhoto and never edited here (`setup/dock_check.py` and `agents sync --check` fail when their bytes differ). GritPublish's own side is `frontend/src/dock-adapter.ts`, `frontend/src/styles/dock-tokens.css`, `backend/app/services/terminal.py`, `backend/app/services/agent_programs.py` and the `terminal` and `agent_programs` routers. Each agent tab works in its own folder, `agent-tabs/[id]/`, and reaches the tools as the MCP entry `gritpublish_tab` with a key only that tab has.
- `backend/app/routers/<name>.py` each export `router`; `backend/app/main.py` includes every one it finds. Services live in `backend/app/services/`. The entry is `backend/gritpublish_engine.py` (`--selfcheck`, `cli`, `mcp`).
- `backend/app/targets/<id>.py` is one host adapter each (discovered like the routers); `backend/app/cli.py` holds the `Client` (HTTP to a running engine, else the same services in-process) and `backend/app/mcp.py` one tool per method. A new route gets a Client method, a command and a tool together; the exact tool names are in `AGENTS.md` and `.claude/skills/gritpublish-harness`.
- Ports: the interface on http://localhost:5280 (Vite, `server.host` false, preview on 5281), the engine on http://127.0.0.1:8280 (`GRITPUBLISH_PORT`).
- Data folder: `~/GritPublish`, moved with `GRITPUBLISH_HOME`.
- Scripts are named as the family's: `gritpublish` (boot), `gritpublish_oc_install`, `build_app`, each with a `.bat` twin; `./gritpublish agents install|status|sync` (`setup/agents.py`) connects Claude Code, Codex, Cursor and Antigravity; an installed app runs the same with its engine program (`gritpublish-engine agents install`, see the manual's Registering the MCP server), and the repository's `.mcp.json`, `.cursor/mcp.json` and `.codex/config.toml` run `node setup/mcp_launch.mjs`. `.claude/skills` holds the gritpublish skills; `.agents/skills` is its mirror, kept by `./gritpublish agents sync`, which also writes `docs/mcp-tools.json`, the generated list of every MCP tool and command with the counts (point at it rather than stating a count).
- Planning documents (DEV_PLAN, BUILD_NOTES, TEST_PLAN, the root HASHOUT_LOG) ship in the planning sidecar zip, not in this tree. The living logs, one `HASHOUT_LOG.md` per area (`frontend/`, `backend/`, `src-tauri/` and each module's folder), are in the tree: read them before editing.

## GritSite

GritPublish only reads GritSite. It imports exports and publication folders and may call a running GritSite's read-only routes (`GET /api/export`, `GET /api/publications`, `GET /api/releases`, `GET /api/access`, `GET /api/projects`, `GET /api/projects/{id}/file`). It never calls GritSite's `/api/load`, which replaces the document GritSite has open, and it never writes to GritSite's data.

## Rules

- Surgical, hand-made edits only; no codemods, no scripted text replacement.
- Zero DOM flash, flicker or re-render: every container exists in its final layout before the first paint, and script fills it in place.
- Every `z-index` comes from a layer token in `frontend/src/styles/tokens.css`.
- Never edit `frontend/src/dock/` or `backend/app/services/agent_lookup.py`: they are copies from GritPhoto, changed there and copied whole.
- Every chooser is the family's dropdown (`ui/dropdown.ts`), never a native `select`. Keys and settings live only in Preferences (a sheet offers a chip that opens Preferences at the panel). Accent-coloured text and icons use `--accent-ink` so they read on the light themes (fills and rings keep `--accent-color`).
- A check never starts a real agent program; use a stand-in.
- No emoji; no em dash in Markdown; no icon libraries (inline `currentColor` SVG only); no commented-out code; near-zero comments.
- Every dependency that ships gets a row in `NOTICE.md`. GritPublish is GPL-3.0-only: permissive and GPL-3.0-compatible licences are fine, AGPL is used nowhere, and LGPL code only as a separate program. Code from GritPhoto and GritSlides (Apache-2.0, the same owner) may be taken; Grit Studio and formcompiler (GPL-3.0-only, another product line) give the look and the data contracts, not code.
- Tests live in `tests/` folders and are added when the owner asks; a change in behaviour updates its tests in the same pull request; every test follows the five rules in `docs/TESTING.md`. `./gritpublish test` runs them: the engine's pytest suite is `backend/tests` (see `AGENTS.md`) and the interface's vitest suite is `frontend/tests/unit`; keep them green and fast.

## Commits

Commits are made under GRIT Technologies' own git identity. Keep the licence files, notices and every copyright line as they are, and add GRIT's own changes beside them.

