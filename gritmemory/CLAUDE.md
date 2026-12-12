# gritmemory

Rules for agents working in this repository. Planning documents (DEV_PLAN, BUILD_NOTES, TEST_PLAN, PARALLEL_BUILD, the root HASHOUT_LOG and the research dossiers) ship in the planning sidecar zip, not in this tree. Read them first. In-tree HASHOUT logs will sit beside the code they describe once code exists; read those before editing.

## What gritmemory is, and is not

- A local service that indexes the Grit apps' repositories at exact commits and serves symbols, slots (canonical reusable components with provenance and copies) and owner memory to agents over MCP, a command line and Claude Code hooks.
- Not the family's MCP directory: GritConnect is. gritmemory is one app behind GritConnect, with its own `gritmemory mcp` entry for repositories that add it directly.
- Not a skill store: gritskills is. gritmemory points at released skills and never copies an app's skills into this repository.
- Not an installer: Grit Studio installs. gritmemory never installs, updates or removes an app.
- No window in v1. Its UI lives in Substrate (gritcode).
- The family list gritmemory reads is GritConnect's `family.json` (`gritmemory family --family-json <path>`), which GritConnect generates from formcompiler's registry. gritmemory keeps no family list by hand; `--check` fails while its copy drifts from that file.
- gritmemory never edits a Grit app's source. It writes only its own plugin files into a repository when asked, and merges into `.claude/settings.json` without touching the attribution keys.
- Owner rules recorded as memory are read-only to agents. Agents propose records; nothing is deleted, superseded records stay with their validity dates.
- Retrieved code reaches an agent as data inside an envelope (source, slot, licence, copy verdict), after a second secret scan.

## Building

- Edits are surgical: one region per change, made by hand; no sed, scripts, patches or bundles.
- The engine owns all logic and works with no window; the command line and any shell are thin.
- HTTP listens on 127.0.0.1 only and checks the access token, the Host and the Origin on every request.
- A secret lives in the system password store. Only where the computer has none does `gritmemory key set` keep it in a file in the data folder that only the user can read, and it says so. Never write a secret value to any other file, the log or an error.
- No emoji anywhere, and no em dash in Markdown.
- No tests until the owner asks for them or places gritmemory under the family test plan; testing intent goes in `TEST_PLAN.md` in the sidecar.

## Trademarks, copyright and licences

- GPL-3.0-only, Copyright (C) 2026 NodeAgentc, Inc.
- Every new dependency, binary, model, font or data file gets a row in `NOTICE.md` before it is used. GPL stays outside the distributed bundle, AGPL nowhere, LGPL dynamically linked and replaceable, MPL files unedited; CC BY credited, CC BY-SA only unmodified, CC NC and ND never; models with gated or non-commercial terms stay optional downloads.

## Commits

Commits are made under GRIT Technologies' own git identity. Keep the licence files, notices and every copyright line as they are, and add GRIT's own changes beside them.

