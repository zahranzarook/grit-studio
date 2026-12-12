# gritstudio

Grit Studio, Grit Studio's app portal: it installs, opens, updates, rolls back and removes the Grit apps from the signed catalogue formcompiler (`nodemode-dev/formcompiler`) publishes. Rust engine (`gritstudio-core`), Tauri 2 shell, vanilla TypeScript and Vite interface, and a command line with an MCP server.

## Two kinds of work

**Installing or managing Grit apps with Grit Studio** (list the family, install or update an app, a beta beside stable, roll back, remove): use the `gritstudio` MCP server (`.mcp.json` runs `./gritstudio mcp`) with the `gritstudio-harness` skill in `.claude/skills/gritstudio-harness`. Start with `status` and `apps`; say what will change before `install`, `update`, `rollback` or `remove`; check with `installs`. Those four, installing, turning on or off and removing extensions, and `share`, `publish` and adding a folder, are refused unless the person has allowed outside agents (the MCP server and `./gritstudio cli` both count as outside agents): the window's Preferences, Apps, Outside agents offers "Ask: the agent asks you to do it here" (the default), "Allowed" and "Blocked", and only the window can change it. Under Ask, tell the person to do the change in the window or to allow it there.

**Changing Grit Studio's code**: route through `.claude/skills/gritstudio-skillset/SKILL.md` (subsystem map, rules, specialists) and read the living logs `core/HASHOUT_LOG.md`, `cli/HASHOUT_LOG.md`, `frontend/HASHOUT_LOG.md`, `src-tauri/HASHOUT_LOG.md` and `design/HASHOUT_LOG.md` before editing.

## Layout notes

- `catalog/` is a copy of gritstudio_dev's contract (schemas, registry, schedule, app caps); change it there first. `design/` is Grit Studio's own since v0.56.0: its tokens follow the Grit apps (gritphoto), not the website, so the site's `design/tokens.css` and this one differ on purpose.
- `frontend/family.json` is Grit Studio's own: the family size Home counts and the categories `./gritstudio family add` gave new apps. The family's dock shows a "?" for every app the registry does not hold yet. Add an app with `./gritstudio family add` (README, Adding an app to the family), not by hand.
- `assets/` holds repository art (the README capture), not app runtime assets; the interface's own files are in `frontend/public/`.
- Planning documents (DEV_PLAN, BUILD_NOTES, the root HASHOUT_LOG, the parity research) ship in the planning sidecar zip, not in this tree.
- Tests live in `tests/` folders and run in CI; write only tests this plan or its successor names. The plan is `FAMILY_TEST_PLAN.md` in the gritstudio_dev sidecar; `cargo test --locked -p gritstudio-core -p gritstudio-cli` runs them.

## Skills

- `gritstudio-harness` · using Grit Studio through MCP or the command line; route through its `harness-director` for broad jobs.
- `gritstudio-skillset` · changing Grit Studio's code; the orchestrator, with specialists for the engine, the agent substrate, the interface, the shell and release, and the contract.

Always route work through the orchestrator skill for the kind of work first, because it maps the subsystems and loads the right references.

## After changing an MCP tool

Run `./gritstudio agents sync` so `.claude/skills/gritstudio-harness/references/tools.md` and the `.agents/skills` mirror follow; `./gritstudio agents sync --check` fails while they drift.

## Trademarks, copyright and licences

- Other vendors' product names appear only to say which product a Grit app stands in for (`alt_of` in the catalogue, shown as "in place of") or for compatibility. Never as Grit Studio's own feature names, and never as "like the Creative Cloud app" or "Creative Cloud alternative" in UI text, READMEs or the wiki. Grit apps are shown with their own icons; never two-letter tiles on coloured squares. The notice in `README.md` and `NOTICE` covers the marks named.
- Never copy vendor help or documentation text, and never import or trace vendor icons.
- Every new dependency, binary, font or data file gets a row in `LICENSES.md` before it is used. GPL stays outside the distributed bundle, AGPL nowhere, LGPL dynamically linked and replaceable, MPL files unedited; CC BY credited, CC BY-SA only unmodified, CC NC and ND never.

## Commits

Commits are made under GRIT Technologies' own git identity. Keep the licence files, notices and every copyright line as they are, and add GRIT's own changes beside them.

