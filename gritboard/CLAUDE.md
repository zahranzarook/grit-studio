# GritBoard Claude Code guide

Follow `AGENTS.md`, then load `.claude/skills/gritboard-harness/SKILL.md`. The harness routes engine, UI shell, agent, MCP, persistence, parity, release and verification work to eight specialist files; load only the affected specialists. The actual MCP server is separate code and must be connected to edit a live board; outside agents must be allowed in GritBoard's Agent panel first.

Start a continuation by reading the matching planning sidecar and the affected subsystem `HASHOUT_LOG.md`. Read `.docs/wiki/Engine-Contract.md` before changing a public schema. Preserve real git history and Grit Studio visual system.

| Work | Entry |
| --- | --- |
| Native board commands, layout and history | `native/gritboard-core/src/` |
| Frontend canvas, inspectors and themes | `frontend/src/` |
| Asset/import/export and persistence service | `backend/app/` |
| Agent-driven board editing | `./gritboard mcp` with a running backend |
| Developer/user documentation | `README.md`, `.docs/wiki/` |
| Project workflow knowledge | `.claude/skills/gritboard-harness/` |

Use `./gritboard help` to inspect current commands. Build with `./gritboard build`, launch with `./gritboard dev` on localhost 5320 and 127.0.0.1:8320. MCP mutations must appear in the same persisted board and be confirmed by readback; tool/config source alone does not prove a client connection.

## Trademarks and copied material

Follow AGENTS.md: other products' names only for formats, provenance and the trademark notice in `README.md` and `NOTICE.md`; GritBoard's tools carry their own names and descriptions. Never bundle another product's sample boards, presets or icons; every new model, font or library gets a NOTICE.md row first.

## Commits

Commits are made under GRIT Technologies' own git identity. Keep the licence files, notices and every copyright line as they are, and add GRIT's own changes beside them.

