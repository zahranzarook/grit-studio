# GritDepth · rules for Codex, Cursor and other agents

Read `CLAUDE.md` first; its laws apply to every agent, whichever program it runs in.

## Changing GritDepth's code

- Hand-made single-region edits only, after reading the file; no scripted or applied edits. New files are written whole.
- The engine in `backend/` owns all state and commands; the window in `frontend/` renders and dispatches.
- A new command goes into the engine's registry once; then run `./gritdepth agents sync` and commit what it writes. `./gritdepth agents check` must pass.
- Write from functional specs only; never copy or name another vendor's product.
- License every dependency before adding it and record it in `NOTICE.md`.
- Log why in the `HASHOUT_LOG.md` beside the code, in the same commit.

## Using the running app

`./gritdepth mcp` is the MCP server on stdio; `.mcp.json`, `.codex/config.toml`, `.cursor/mcp.json` and `.agents/mcp_config.json` already name it for Claude Code, Codex, Cursor and Antigravity (Grok reads the same `.mcp.json` as Claude Code), and `.cursor/rules/gritdepth.mdc` points Cursor here. `./gritdepth claude`, `codex`, `cursor`, `antigravity` or `grok` starts that program in the current folder with the server attached (a first message may follow `--`, or come in `GRITDEPTH_MESSAGE` or in a file named by `GRITDEPTH_MESSAGE_FILE`, which no command interpreter reads, so on Windows the words arrive exactly as written), and `./gritdepth agents status` says, per program, whether it is found and where GritDepth's server and skills are installed for it. The `gritdepth-driving` skill pack says how to use its tools, all named `gritdepth_` and the operation (`gritdepth_depth_run`), with `gritdepth_view` to see a picture, map or mask; the `gritdepth-blender` pack covers hand-offs to Blender and GritSculpt. Writes wait for the person in the window; downloads and sends to other apps are asked every time.

## Commits

Commits are made under GRIT Technologies' own git identity. Keep the licence files, notices and every copyright line as they are, and add GRIT's own changes beside them.

