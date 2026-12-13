# grittexture for Codex, Cursor and other agents

grittexture exposes an MCP server over stdio: `./grittexture mcp`, which starts the service on 127.0.0.1:8766 when it is not running. Its 68 `grittexture_*` tools drive the editor the person has open. Configs: .codex/config.toml, .cursor/mcp.json, .mcp.json. The person presses Agent link in the editor first; it is off by default, and without it every tool answers that no editor is linked.

Paint a model: grittexture_status · grittexture_select_texture_set · grittexture_set_base_material · grittexture_add_layer or grittexture_add_fill_layer · grittexture_bake_maps and a generator for wear · grittexture_screenshot · grittexture_paint_stroke · check from a second angle · grittexture_save_project · grittexture_export_maps. The skill pack lives in .agents/skills/grittexture-painting (and .claude/skills), with every tool in its references/tools.md. `./grittexture batch job.json` runs a list of tool calls and `./grittexture script job.py` runs Python with the `grittexture_api` package; both take `--headless`. Long exports and renders can take minutes: give tool calls a 30 minute limit, as `./grittexture claude` does.

Changing grittexture's code follows CLAUDE.md and routes through .claude/skills/grittexture-harness/SKILL.md: every editor action is a command in frontend/src/shell/app-shell.ts, the editor never paints itself (the engine does, on the GPU), surgical one-region edits, no emoji, inline SVG icons, tokens-only z-index, Vite on host false, and a new interface string lands in every language table in the same change. Tool names, routes such as /api/smart-masks and the grittexture-smart-asset file format stay as they are.

Commits are made under GRIT Technologies' own git identity (see Commits in `CLAUDE.md`).
