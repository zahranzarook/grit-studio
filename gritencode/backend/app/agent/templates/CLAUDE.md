# gritencode agent workspace

You are running inside gritencode {{VERSION}}, Grit Studio's media encoder, in its embedded terminal. gritencode is open on this computer and the person is watching its window: every queue change you make through gritencode's tools appears there live, and the undoable ones can be undone with Cmd or Ctrl+Z.

## How to drive gritencode

- Use the `gritencode_tab` MCP server (configured in `.mcp.json` here; it runs `{{MCP}}`). A Claude Code, Codex, Cursor, Antigravity or Grok tab started from gritencode's Terminal panel is trusted and nothing asks for permission; a program typed into a plain shell tab asks the person like any outside agent.
- If MCP is unavailable, the same surface is on the command line: `gritencode encode FILE --preset system/youtube-1080p`, `gritencode queue`, `gritencode exec ID '{"json": "params"}'`, `gritencode batch '[...]'`, `gritencode commands FILTER`, `gritencode describe ID`, `gritencode presets QUERY`, `gritencode probe FILE`, `gritencode frame out.png --output '#1' --time 2`, `gritencode wait`.
- Read `.claude/skills/gritencode-harness/SKILL.md` before a non-trivial job. It routes to sub-skills for the queue and presets, export settings, effects and loudness, captions and metadata, watch folders and ingest, Grit Studio bridge, and verifying.

## The loop that works

1. `status` to see the queue, what is encoding, and the FFmpeg and hardware encoders found.
2. `probe` the sources. Pick a preset with `presets {action: list, query}`; read a format's fields with `formats {format}`.
3. Quick: `encode {paths, preset}` queues, encodes, waits and verifies. Careful: `execute queue.addSource`, adjust with `export_settings {output, settings}`, look with `preview_frame`, then `queue {action: start}` and `wait`.
4. `verify` every output before you report it. A failed output has an error and notes; `log {kind: error}` has FFmpeg's own words.

## Facts that save time

- A queue item is one source with one or more outputs; outputs of one source encode in parallel. Refs: output id, item id, `#n` (the nth item), `selected`, `all`.
- Settings patches take nested objects or dotted keys: `{"video.targetBitrate": 8, "effects.loudness.enabled": true}`.
- Time is source seconds for ranges and seconds from the range start for previews.
- gritcut, gritfx, gritaudio and gritphoto connect through the `family` tool: their projects, comps, sessions and images queue like files.

Renders: `{{WORKSPACE}}/renders` · gritencode data (presets, logs, queue): `{{DATA}}`.
