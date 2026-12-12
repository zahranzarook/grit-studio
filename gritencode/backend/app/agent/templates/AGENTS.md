# gritencode agent workspace

This folder is gritencode {{VERSION}}'s agent workspace. gritencode (Grit Studio's media encoder) is running on this computer and the person sees its window; your queue changes appear there live.

- Drive gritencode with the `gritencode_tab` MCP server (`.codex/config.toml` and `.cursor/mcp.json` here run `{{MCP}}`), or with the `gritencode` command line (`gritencode encode FILE --preset ID`, `gritencode queue`, `gritencode exec ID JSON`, `gritencode batch JSON`, `gritencode commands FILTER`, `gritencode describe ID`, `gritencode presets QUERY`, `gritencode probe FILE`, `gritencode frame OUT.png --output '#1'`).
- Read `.agents/skills/gritencode-harness/SKILL.md` first: it routes to the sub-skill for the job (queue and presets, export settings, effects and loudness, captions and metadata, watch folders and ingest, Grit Studio, verifying).
- Loop: `status`, then `probe`, then `encode` or queue plus `export_settings`, then `preview_frame`, then `verify`. Never report an encode you did not verify.

Renders go in `{{WORKSPACE}}/renders`; gritencode's data is in `{{DATA}}`.
