# GritBricks · rules for Codex, Cursor and other agents

Read `CLAUDE.md` first; its laws apply to every agent, whichever program it runs in.

## Changing GritBricks's code

- Hand-made single-region edits only, after reading the file; no scripted or applied edits. New files are written whole.
- The engine in `backend/` owns all state and commands; the window in `frontend/` renders and dispatches.
- A new command goes into the engine's registry once; then run `./gritbricks agents sync` and commit what it writes. `./gritbricks agents check` must pass.
- Write from `spec/` and the public LDraw documentation only; never open, copy or name another brick building program or its data. `spec/` wins over any plan or task.
- Never commit any part of the LDraw parts library; it is fetched by the person, never bundled.
- License every dependency before adding it and record it in `NOTICE.md`.
- Log why in the `HASHOUT_LOG.md` beside the code, in the same commit.

## Using the running app

`./gritbricks mcp` is the MCP server on stdio; `.mcp.json`, `.codex/config.toml`, `.cursor/mcp.json` and `.agents/mcp_config.json` already name it for Claude Code, Codex, Cursor and Antigravity, and Grok reads `.mcp.json` as Claude Code does. `./gritbricks claude`, `codex`, `cursor`, `antigravity` or `grok` starts that program in the current folder with the server attached, and `./gritbricks agents status` says, per program, whether it is found and where GritBricks' server and skills are installed for it.

Where the skill packs are:

| Program | In this checkout | For the person everywhere (`./gritbricks agents install`) |
| --- | --- | --- |
| Claude Code | `.claude/skills`, with `CLAUDE.md` | `~/.claude/skills` |
| Codex | `.agents/skills`, with this file | `~/.agents/skills` |
| Cursor | `.agents/skills`, with this file and `.cursor/rules/gritbricks.mdc` | `~/.agents/skills` |
| Antigravity | `.agents/skills`, with this file | `~/.gemini/config/skills` |
| Grok | `.agents/skills`, with this file | not installed by `agents install` |

The `gritbricks-driving` pack says how to use the tools: placing and seating parts, moving them along a pointer ray, steps and walking them, the parts list and its CSV, and pictures an agent saves and reads back to check its own build (they need the window open, since the window draws them). The `gritbricks-manual` pack makes a printable instruction booklet from a model's steps (a parts box per step, sub-assembly callouts, a bill of materials) and builds alongside it. The `gritbricks-harness` pack is for changing this code. `./gritbricks cli` runs any command from the shell and prints JSON. The two mirrors and `agents/manifest.json` are written by `./gritbricks agents sync` from `skills/`; never edit them by hand.

In a tab of the window's agent dock a program is the person's own and its changes run at once; outside the window its changes wait for the person's answer in the window, and its calls show in the dock's Outside agents tab. An agent never answers that question and never changes the person's standing choice. Fetching the parts library needs the person's own consent too: an agent never runs `library fetch --i-consent`, and the engine refuses a fetch an agent asks for; ask the person to use the library card or the command themselves.

## Commits

Commits are made under GRIT Technologies' own git identity. Keep the licence files, notices and every copyright line as they are, and add GRIT's own changes beside them.

