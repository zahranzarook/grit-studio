# GritAvatar · rules for Codex, Cursor and other agents

Read `CLAUDE.md` first; its laws apply to every agent, whichever program it runs in.

## Changing GritAvatar's code

- Hand-made single-region edits only, after reading the file; no scripted or applied edits. New files are written whole.
- The engine in `backend/` owns all state and commands; the window in `frontend/` renders and dispatches.
- Characters are made layer by layer in GritPhoto, and the GritPhoto document (`.fvd`) is the default input; the Grit apps come first in every import and export, and other formats (a layered PSD, video and the like) are secondary choices after them. `CLAUDE.md`'s layout notes say more.
- Rigging starts from a GritPhoto document (`rig.gritphoto`); a PSD or a layer folder only after it. The Stage in the window is catchlight's player; see the harness pack's `stage-and-rig` sub-skill before changing either.
- Pose a character by its standard controls (`character.pose_controls`), one undoable step per call; the driving pack's `posing` sub-skill. The window keeps Grit Studio's look: tokens only, never a colour literal; the harness pack's `family-look` sub-skill.
- Animate with the `clip.*` commands, one undoable step each; `clip.sample` reads a clip at a time as the window plays it. The driving pack's `animating` and `layers-and-motion` sub-skills; the harness pack's `timeline` sub-skill before changing the code.
- Give it a voice with `voice.speak` (a local voice server only), `take.import`, `take.place` and `take.bake`; `character.add_standard_visemes` first when Bake asks for visemes. The driving pack's `voice` sub-skill; the harness pack's `voice-and-lipsync` sub-skill before changing the code.
- Get it out with `export.send` to GritFX or GritCut first, or `export.video`, `export.frames`, `export.still`, `export.clm` and `export.web`; follow a job with `export.status` and `wait`. The driving pack's `exporting` sub-skill; the harness pack's `export-and-handoff` sub-skill before changing the code.
- A GritAvatar project is a `.fav` file, read and written only by `backend/app/project/service.py`; an edit to a character goes through the native history so undo takes it back.
- Character files are read and written only by the Rust module in `native/favatar-core/`, through `backend/app/character/service.py`; after changing the crate, `./gritavatar install-native` rebuilds it.
- A new command goes into the engine's registry once; then run `./gritavatar agents sync` and commit what it writes. `./gritavatar agents check` must pass.
- Write from functional specs only; never copy or name another vendor's product.
- License every dependency before adding it and record it in `NOTICE.md`.
- Log why in the `HASHOUT_LOG.md` beside the code, in the same commit.

## Using the running app

`./gritavatar mcp` is the MCP server on stdio; `.mcp.json`, `.codex/config.toml`, `.cursor/mcp.json` and `.agents/mcp_config.json` already name it for Claude Code, Codex, Cursor and Antigravity (Grok reads the same `.mcp.json` as Claude Code), and `.cursor/rules/gritavatar.mdc` points Cursor here. `./gritavatar claude`, `codex`, `cursor`, `antigravity` or `grok` starts that program in the current folder with the server attached (a first message may follow `--`, or come in `GRITAVATAR_MESSAGE` or in a file named by `GRITAVATAR_MESSAGE_FILE`, which no command interpreter reads, so on Windows the words arrive exactly as written), and `./gritavatar agents status` says, per program, whether it is found and where GritAvatar's server and skills are installed for it. The `gritavatar-driving` skill pack says how to use its tools, and `gritavatar-rigging` how to name and draw a character's layers, mouth sheet and closed eyes so the rigger takes them. Several characters can be open in the window's tabs; every tool acts on the open one, so read `gritavatar_get_doc` (its `tabs`) before you start and switch with `cmd_character_switch` only when the person asks for another.

## Commits

Commits are made under GRIT Technologies' own git identity. Keep the licence files, notices and every copyright line as they are, and add GRIT's own changes beside them.

