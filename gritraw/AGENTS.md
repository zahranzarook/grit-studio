# gritraw

A photo library and raw developer (a Lightroom Classic alternative) for the web and the desktop: vanilla TypeScript and Vite frontend, Python and FastAPI engine, Tauri 2 shell. Two kinds of work happen here; pick the one the person asked for.

## Working on photos (natural language)

When the person wants photos imported, culled, rated, keyworded, developed, masked, merged, exported, printed, made into a book, slideshow or web gallery, or published, use the `gritraw` MCP server's tools, guided by the `gritraw-driving` skill in `.agents/skills/gritraw-driving` (its `references/tools.md` lists every tool). Start with `get_catalog` and `find_photos`, and check develop changes with `get_preview`. Reading tools run without a question; other calls ask the person in gritraw's window; when a call is refused, say they can change it in gritraw under Preferences, AI agents, and stop instead of retrying.

The MCP server is configured for this repository in `.codex/config.toml` (Codex) and `.cursor/mcp.json` (Cursor); both run `./gritraw mcp`, which starts the gritraw engine when it is not running. From any other folder, `./gritraw agents install` sets Claude Code, Codex, Cursor, Antigravity and Grok Build up for the user account. Deleting photos or folders and opening catalogs stay with the person in the gritraw window unless `GRITRAW_MCP_ALLOW_DELETE=1`.

## Changing gritraw's code

Read `CLAUDE.md` and `.claude/skills/gritraw-harness/SKILL.md` first: they map the subsystems, the laws that apply everywhere, and the specialist sub-skills. After changing the MCP tools in `backend/app/routers/mcp.py`, run `./gritraw agents sync` so the driving skill's tool reference and its mirror follow.
