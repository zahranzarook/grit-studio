# gritconvert

The form* family's media and file utility belt: viewers, batch image tools, 3D viewing and conversion, file utilities and desktop utilities, for macOS, Windows and Linux. Stack: vanilla TypeScript and Vite frontend, Python and FastAPI engine (frozen one-folder sidecar), Tauri 2 shell, with the UI, theme and boot sequence shared with gritphoto.

## Stage

Released (v0.16.1), built and released for macOS, Windows and Linux: Phases 1 to 9 of the approved plan, with Phase 2b for gritphoto and the repository side of Phase 10. Run `./gritconvert agents sync` after changing a skill and `./gritconvert agents check` before committing. The plan of record (`DEV_PLAN.md`), `BUILD_NOTES.md` and the root `HASHOUT_LOG.md` ship in the planning sidecar zip; read them, then the in-tree logs (`frontend/`, `backend/`, `src-tauri/`, `setup/` `HASHOUT_LOG.md`), before changing anything. For changing the code route through `.claude/skills/gritconvert-harness`; for using the app through MCP, `.claude/skills/gritconvert-driving`.

## Layout notes

- `docs/encyclopedia/` is research: how other products' features work, paraphrased, with sources on every page. Start at `INDEX.md`; open gaps are in `GAPS.md`. Never paste vendor text, icons or presets into the product; describe outcomes and build them from published methods.
- `docs/encyclopedia/engines/engine-licensing-matrix.md` is checked before any dependency is added. GPL stays out of the distributed app, AGPL is used nowhere, LGPL is dynamically linked or a separate process and replaceable, MPL files stay unedited. Every dependency gets a `NOTICE.md` row in the same commit that adds it.
- gritconvert does not duplicate a sibling app's job: transcoding (gritencode), libraries (gritlibrary, gritraw), layered editing (gritphoto), PDF editing (gritpdf), video editing (gritcut), audio editing (gritaudio), sculpting (gritsculpt), boards (gritboard), launching the family (gritdock), installing apps (Grit Studio). It hands off with "Open in ...".
- Outside agents ask first. Every MCP tool declares its effect (`reads`, `adds` or `alters`), and a call from a program outside the app to a tool that is not read-only is asked about in the gritconvert window (Deny, Allow once, Always allow; refused when nobody answers within two minutes). Settings, Integration, Outside agents holds the choice: Ask each time (the default), Allowed or Blocked. Only the window can change it, and it is sealed with a key in the system keychain. `./gritconvert cli` and `./gritconvert mcp` are outside agents; the Claude Code, Codex, Cursor and Chat tabs in the dock are not asked, and Blocked stops every agent, those tabs included (reading still works). When you try a tool from a shell, keep a gritconvert window open and answer there, or choose Allowed in the window first: under Ask each time with no window open, a tool that is not read-only is refused at once. `agents/manifest.json` lists the tools and which of them ask; `./gritconvert agents sync` writes it.

## Rules

- Surgical, hand-made edits: one region per change; no sed, scripts, patches or bundles.
- Zero DOM flash, flicker or re-render: render once, then patch in place, with space reserved.
- Colours and z-index from tokens only; icons are inline `currentColor` SVG; no icon libraries.
- The three-star sparkle icon is banned app-wide, under any name and in any form (SVG, glyph, CSS content), including icons ported from other Grit apps; Claude Code, agents and assistants use the `agent`, `agentChat` and `terminal` icons. `./gritconvert sparkle` (also in CI) fails if it returns.
- No emoji anywhere; no U+2014 em dash in Markdown (use the interpunct); near-zero comments, with context in the `HASHOUT_LOG.md` files.
- Versions are `v*.*.*` with dots.
- Vite `server.host` stays `false` with a pinned port.
- Tests are added when the owner asks; a change in behaviour updates its tests in the same pull request; every test follows the five rules in `docs/TESTING.md`. `./gritconvert test` runs them.

## Commits

Commits are made under GRIT Technologies' own git identity. Keep the licence files, notices and every copyright line as they are, and add GRIT's own changes beside them.

