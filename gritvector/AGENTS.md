# gritvector

A vector illustration editor for the web and the desktop, the vector member of Grit Studio: vanilla TypeScript and Vite frontend, Python and FastAPI engine service, Tauri 2 shell. Two kinds of work happen here; pick the one the person asked for.

## Drawing (natural language)

When the person wants artwork made or changed (a poster, a logo, an icon, a diagram, type set and outlined, colours changed, shapes combined, files opened, saved or exported), use the `gritvector` MCP server's tools, guided by the `gritvector-harness` skill in `.agents/skills/gritvector-harness` (its `references/tools.md` lists every tool). Start with `get_document` and `get_image`, and check each change with `get_image`.

The MCP server is configured for this repository in `.codex/config.toml` (Codex) and `.cursor/mcp.json` (Cursor); both run `./gritvector mcp`, which starts the gritvector engine when it is not running. From any other folder, `./gritvector agents install` sets Claude Code, Codex, Cursor and Antigravity (Google's `agy` program) up for the user account. The bridge sends the per-launch agent key from `mcp-agent.key` in gritvector's data folder; no config file holds it. The gritvector window asks the person about each tool call (deny, once, or always for that tool until gritvector restarts); every tool error says what to do next.

## Declined for patent risk (2026-10-23)

Never add back: a Shaper or Shape Crafter operation inferred from where or how a stroke lands (it always comes from the user's mode or held key, or the `operation` argument; a mismatch does nothing and says so); a Trace Image mode that traces between two clicked points. Leave the live re-tracing Trace Image object as it is.

## Changing gritvector's code

Read `CLAUDE.md` and `.claude/skills/gritvector-skillset/SKILL.md` first: they map the subsystems, the laws that apply everywhere, and the specialist sub-skills. After changing the MCP tools in `backend/app/routers/mcp.py`, run `./gritvector agents sync` so the harness skill's tool reference and its mirror follow; CI fails until you do.
