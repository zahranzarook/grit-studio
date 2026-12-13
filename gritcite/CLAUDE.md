# GritCite

A local-first personal research library: a Python 3.12 and FastAPI engine, a vanilla TypeScript and Vite window, and a Tauri 2 shell. GPL-3.0-only, Copyright (C) 2026 NodeAgentc, Inc. Repository `zahranzarook/grit-studio`. Status: live, built and released for macOS, Windows and Linux; the version is `__version__` in `backend/app/__init__.py`.

## Repo layout notes

- `frontend/src/engine/` is the DOM-free command registry and store; `frontend/src/ui/` only renders.
- `frontend/src/styles/` holds the one tokens file with the z-index scale.
- `setup/` holds the install, boot and build scripts behind the root `gritcite`, `gritcite_oc_install` and `build_app`.
- Each of `backend/`, `frontend/`, `setup/` and `src-tauri/` keeps a `HASHOUT_LOG.md` for the context code comments would carry.
- `DEV_PLAN.md` and `BUILD_NOTES.md` live in a planning sidecar outside this repository.

## Agents using GritCite

An agent reaches GritCite two ways: the MCP server on stdio, `./gritcite mcp` (read-only unless started with `--allow-write`; each change goes to the running engine, which asks the person in its window), and the command line, `./gritcite cli ...` (`./gritcite cli --help`). `./gritcite agents install [--dry-run]` registers the server for the person's own agent clients and `./gritcite agents check` reports what is registered; `docs/AGENTS_INSTALL.md` lists every file it writes. The repository carries no `.mcp.json`.

## Rules in brief

Existing files change only by hand-made single-region edits (no sed, scripts, patches or codemods). No DOM flash or wholesale re-render. No tests unless the owner asks in words. No emoji, no em dash. Near-zero comments. Inline `currentColor` SVG icons only. Every dependency licence-checked and listed in `NOTICE.md`, never AGPL. Outside reference products are never opened or copied. Commits: one per coherent change as `GRIT Technologies` with email `hello@grittech.io`, unsigned, with no attribution lines, on a working branch, never `main`.

## Skills

- `.claude/skills/gritcite-harness/` · the map for changing this repository: layout, commands, ports and data folder, the window key, the version sites, the rules of the build, and how work is handed back.
- `.claude/skills/gritcite/` · for an agent using GritCite on a person's library (search, add, import, cite, bibliography), not changing its code. `./gritcite agents install` copies it to the person's clients.

Route every change to this repository through `gritcite-harness` first.
