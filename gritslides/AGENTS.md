# gritslides for Codex, Cursor, Antigravity, Grok and other agents

gritslides exposes an MCP server at http://127.0.0.1:8197/mcp (stdio: `python3 setup/mcp_stdio.py`). Configs: .codex/config.toml, .cursor/mcp.json, .mcp.json (Claude Code and Grok), and for Antigravity ~/.gemini/config/mcp_config.json. Run `./gritslides agents install` to install them and the skills for your home folder too.

Build a deck: get_context · list_templates · ingest (absolute paths) · draft_spec · edit the script · build_deck · render_slides · lint_deck · fix · leave slides in review for the person. The skill packs live in .agents/skills: gritslides-harness (building decks) and gritslides-skillset (developing gritslides). The short guide is the resource gritslides://guide; the deck contract is docs/FORMAT.md.

PDF editing lives in gritpdf (https://github.com/zahranzarook/grit-studio/tree/main/gritpdf).

Declined for patent risk, 2026-10-23 (details in CLAUDE.md): no in-app content analysis, scoring or ranking for layout suggestions (Crafter Ideas lists every layout of the master in order; suggestions live only with the person's agent behind the off-by-default Agent layout ideas preference, contract in docs/LAYOUT_IDEAS.md; fallback switch `CRAFTER_PLAIN_THUMBNAILS`); ribbon groups collapse whole; Speech Rehearsal stays rule-based on text; Start from your material keeps whole-file ingest and rule-based distilling; Morph keeps browser keyframe interpolation.

Developing gritslides follows CLAUDE.md: surgical edits, near-zero comments with rationale in the HASHOUT logs, no emoji, inline SVG icons, tokens-only z-index, zero DOM flash, Conventional Commits with the version bump last.
