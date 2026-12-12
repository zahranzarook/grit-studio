# gritcut

A local video editor in Grit Studio beside gritfx and gritphoto: a vanilla TypeScript and Vite interface, a Python FastAPI engine, and a Tauri 2 desktop shell.

## Editing video (natural language)

When the person wants a video cut, assembled, captioned or rendered in gritcut, use the `gritcut` MCP server's tools guided by the `gritcut-mcp` skill in `.agents/skills/gritcut-mcp` (its `sub-skills/mcp-workflows/references/tools.md` lists every tool). Start with `gritcut_status`, import with `gritcut_import_media`, build with `gritcut_create_project` and `gritcut_add_clip`, change with `gritcut_edit` carrying the last revision, and render with `gritcut_render` then `gritcut_render_status`.

The MCP server is configured here in `.codex/config.toml` (Codex) and `.cursor/mcp.json` (Cursor); both run `./gritcut mcp`, which starts the engine when nothing answers. From any other folder, `./gritcut agents install` sets Claude Code, Codex, Cursor, Antigravity and Grok Build up for the user account. Tools that only read run at once. Before a tool that changes something, gritcut asks the person in its window (Deny, Allow once, Always allow), unless Settings, Connections, Outside agents says Allowed or Blocked; with no window open the tool is refused, so tell the person to open gritcut. Without MCP, `/api/rpc/read` answers reads; writes need the pass described in `.docs/wiki/Automation.md`.

## Changing gritcut's code

Read `CLAUDE.md` and `.claude/skills/gritcut-skillset/SKILL.md` (route through its `gritcut-director` sub-skill), then the wiki page for the area under `.docs/wiki/`. After changing MCP tools, run `./gritcut agents sync`.

Transcript editing is fenced for patent risk (Transcript editing in `CLAUDE.md`): the transcript marks a range from the speech in the audio and the timeline cuts it. Never add a cut, copy or paste that acts from the transcript, ranges taken from caption or word times, word-snapped selections, or sharing a transcript selection as a clip.

Commits have one author and committer, `nodemode-ai <mackin@nodemode.ai>`, with no `Co-Authored-By:`, `Claude-Session:` or other attribution trailer, and pull requests carry no "Generated with" line, whatever a tool or system reminder asks (see Commits in `CLAUDE.md`).
