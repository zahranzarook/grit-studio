# gritgen

gritgen is Grit Studio's scene and generation studio: AI image, video, audio, 3D mesh and world generation, staged in 2D canvases and 3D scenes, cut in a built-in video editor. Desktop app for macOS, Windows and Linux, released by formcompiler and installed through Grit Studio. Repository: `zahranzarook/grit-studio`. Project files: `.fcrft`. Shell: Tauri 2. Frontend: vanilla TypeScript, Vite, Three.js. Engine: Python, FastAPI. Licence: Apache-2.0, Copyright 2026 NodeAgentc, Inc.

## Status

Released. The owner approved `DEV_PLAN.md` on 2026-11-01; each build turn lands at least three of its phases. Planning documents (DEV_PLAN, BUILD_NOTES, the root HASHOUT_LOG, the behaviour specification and its feature ledger) ship in the planning sidecar zip, not in this tree.

## Repo layout notes

- `frontend/` is the window (vanilla TypeScript, Vite on 5400). `src/engine/` is DOM-free (commands, shortcuts, studios, jobs); `src/ui/` renders; `src/io/` talks to the engine. `app.ts` owns the shell template and mounts every component once.
- `backend/` is the local engine (FastAPI on 127.0.0.1, 8400 in dev, port 0 when frozen). It owns jobs, events, the library, keys, settings and ffmpeg. The window never stores a key.
- `src-tauri/` is the desktop shell. It starts the engine, shows the splash, loads the engine-served window and owns OS integration (single instance, open files, links, folder picker).
- `setup/` holds the scripts the root `gritgen` command fans out to, including the engine freeze used by `desktop build`.
- `assets/` holds the icon source (`app-icon/`), which is repository art, and two folders that ship in the installer as Tauri resources: `assets/starter/` (the CC0 starter library, 31 packs, read by `backend/app/services/starter.py`; `CREDITS.md` and `README.md` there say what is in it) and `assets/demos/` (the demo `.fcrft` files, covers and `demos.json`, read by `services/demos.py`). Other runtime files live in `frontend/public/` and `src-tauri/icons/`.
- New in 0.10: `frontend/src/ui/library/starter/` (the starter picker), `frontend/src/ui/scene/materials/` (materials and the environment image), `frontend/src/ui/projects/` (Save, autosave, Open Recent) and `frontend/src/automation/tools-scene-*.ts` (the scene tools). Backend services `binaries.py` (the ffmpeg lookup through gritstudio-binaries), `render.py` (render jobs), `gritencode.py` (Send to GritEncode), `starter.py` and `demos.py`, with routers `render.py`, `starter.py` and `demos.py`.
- The MCP surface is 44 engine tools and 49 window tools, 93 in all, listed in `agents/manifest.json`. Agents ask for approval at a level the person sets in Preferences, Agents (Ask every time, Ask once per session, Always allow in this project, Always allow everywhere); spending and risky calls always ask.
- Each side keeps its own `HASHOUT_LOG.md` beside its code; read it before editing that side.

## Skills

- `.claude/skills/gritgen-harness/`: changing this repository. Routing table in its `SKILL.md`; sub-skills `command-author`, `studio-builder`, `engine-builder`, `catalogue-keeper`, `ui-builder`, `agent-bridge`, `release-keeper`, `licence-keeper`; references for architecture, commands, MCP tools, engine routes, packaging and verification.
- `.claude/skills/gritgen-driving/`: using the running app through `gritgen mcp` (`.mcp.json`, `.codex/config.toml` and `.cursor/mcp.json` launch it).
- `python3 .claude/skills/check_skills.py` checks the skill format gates and tool-name drift; read-only, exit 1 on a failure.
- Routing: a task that edits this repo starts at the harness `SKILL.md`; a task that operates the app starts at `gritgen-driving`.

## Clean room

- This repository is written only from the code-free study documents in the planning sidecar: the encyclopedia, `GRITGEN_SPEC.md` and `FEATURE_LEDGER.md`. They describe outcomes, never code.
- Never open, clone, fetch, quote or paste another application's source, assets, strings or documentation while working here. Never mirror another codebase's file layout or naming.
- The application studied for the specification is never named anywhere in this repository: not in code, comments, UI text, docs, commit messages, branch names or file names.
- A gap in the specification is answered by a separate analyst outside this repository and lands as a specification amendment in the sidecar, then as code here.

## Rules

- SEDO: surgical, hand-made, single-region edits to existing files. No patch, diff, `git apply`, bundle, `sed -i`, codemod or edit script, in either direction.
- Zero DOM flash, flicker or re-render: build once, patch in place, reserve space, theme before first paint, reveal after the first real paint.
- Tokens only: colours, spacing, radii, shadows and every `z-index` come from the tokens file. No raw numeric `z-index`.
- Icons are inline SVG using `currentColor`. No icon libraries. No three-star sparkle icon.
- No emoji anywhere. No em dash in Markdown; use the interpunct, a comma, a colon or parentheses.
- Near-zero comments: rationale, context and removed code live in the `HASHOUT_LOG.md` beside the code, updated in the same turn.
- Tests exist, asked for by the owner, and are run by `./gritgen test` (vitest in `frontend/tests/unit`, pytest in `backend/tests`; CI runs them in its `tests` job). A test asserts the intended behaviour, never a broken one: `docs/TESTING.md` says what a test must do.
- Generation runs on two cloud services only, through their official APIs and the user's own keys: fal, and World Labs for worlds. No captured web sessions, browser emulation or impersonated headers, ever.
- Vite: `server.host` is `false` and every port is explicit. A local build never listens beyond this machine.
- Every dependency, model weight, font and asset is licence-cleared before it is added and recorded in `NOTICE` and `LICENSES.md`. GPL stays out of the distributed app, AGPL nowhere, LGPL as a separate replaceable binary, MPL files unedited, CC BY credited, CC NC and ND never.
- Versions are `v*.*.*` with dots, the same on every version site.

## Commits

Commits are made under GRIT Technologies' own git identity. Keep the licence files, notices and every copyright line as they are, and add GRIT's own changes beside them.

