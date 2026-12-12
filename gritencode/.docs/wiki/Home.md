# gritencode

The media encoder of Grit Studio, beside gritcut (video), gritfx (motion graphics), gritaudio (audio) and gritphoto (images). A queue of sources with several outputs each, 93 encoding presets and 5 ingest presets, 40 formats from H.264, HEVC, AV1 and WebM to ProRes, DNxHR, XDCAM MXF, AS-10, AS-11, P2, Blu-ray and DCP, image sequences, GIF and audio, watch folders, card ingest with checksums, proxies, LUTs, HDR to SDR conform, overlays, Fit Tuning, loudness normalisation, captions with speech to text, metadata, Content Credentials, plug-ins and publishing to storage, YouTube, Vimeo and Facebook, on macOS, Windows and Linux.

Every action in gritencode is a command with an id, so people and agents use the same tools: Claude Code, Codex, Cursor, Antigravity and Grok drive gritencode from its embedded terminal through MCP, with a skill that teaches them the workflow.

## Pages

- [Getting Started](Getting-Started) · install, run, the first encode
- [Encoding](Encoding) · the queue, export settings, effects, watch folders, ingest, publish
- [Agents](Agents) · MCP, the Terminal panel, the command line, permissions
- [Grit Studio](Form-Family) · gritcut, gritfx, gritaudio and gritphoto as sources and destinations
- [Architecture](Architecture) · the Rust encoding engine, the engine service, the interface
- [Desktop](Desktop) · the Tauri app, the frozen engine, the bundled FFmpeg
- [Releasing](Releasing) · versions, tags, CI
- [Parity](https://github.com/zahranzarook/grit-studio/blob/main/gritencode/docs/PARITY.md) · gritencode against Media Encoder, row by row
