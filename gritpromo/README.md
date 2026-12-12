<p align="center">
  <img src="assets/app-icon/gritpromo-256.png" width="128" height="128" alt="GritPromo icon: a card wall with a cursor">
</p>

<h1 align="center">GritPromo</h1>

<p align="center">
  <b>Promo films from your own media, style and sourced claims, from Grit Studio.</b><br>
  Pick a template, render a film or hand off an editable project; agents drive it over MCP.<br>
  Free and open-source under GPL-3.0.
</p>

<p align="center">
  <img alt="Status: Live - v2.13.0" src="https://img.shields.io/badge/status-Live%20--%20v2.13.0-2ea043?style=flat-square">
  <img alt="version v2.13.0" src="https://img.shields.io/badge/version-v2.13.0-eef0f4?style=flat-square">
  <img alt="Python" src="https://img.shields.io/badge/Python-3776ab?style=flat-square&logo=python&logoColor=white">
  <img alt="TypeScript" src="https://img.shields.io/badge/TypeScript-3178c6?style=flat-square&logo=typescript&logoColor=white">
  <img alt="macOS, Windows, Linux" src="https://img.shields.io/badge/macOS%20%C2%B7%20Windows%20%C2%B7%20Linux-native-2f7bf5?style=flat-square">
  <img alt="License: GPL-3.0-only" src="https://img.shields.io/badge/license-GPL--3.0--only-3a3a3a?style=flat-square">
</p>

<p align="center">
  <a href="https://gritpromo.grittech.io/"><b>Download GritPromo on grittech.io</b></a> ·
  <a href="#run-it-from-source">Run it from source</a>
</p>

<br>

<p align="center">
  <img src="docs/images/gritpromo-hero.jpg" alt="The Feature card wall template previewed in 16:9, 9:16 and 1:1, with the line And everything else. over a tilted wall of app cards" width="100%">
  <br>
  <sub>The Feature card wall template previewed in three aspects, built from a launch kit.</sub>
</p>

<p align="center">
  <a href="#features">Features</a> ·
  <a href="#everything-in-the-box">In the box</a> ·
  <a href="#built-for-agents">Agents</a> ·
  <a href="#under-the-hood">Under the hood</a> ·
  <a href="#download">Download</a> ·
  <a href="#run-it-from-source">Run from source</a>
</p>

<br>

<table>
  <tr>
    <td width="25%" valign="top"><h3>76 templates</h3>Teasers, launch films, end cards, loops and more, each cut for the aspect ratios it supports.</td>
    <td width="25%" valign="top"><h3>Sourced claims</h3>Every claim needs a source: a claim without one stops the film from building, and a claim still under check is marked Not yet verified on screen. Copy text is not checked.</td>
    <td width="25%" valign="top"><h3>Real projects</h3>Render an MP4, or hand off a GritCut project, GritFX project or GritEncode delivery. The target app must be installed, because it writes the project.</td>
    <td width="25%" valign="top"><h3>Agent-ready</h3>The same engine from the window, the command line and an MCP server with 37 tools.</td>
  </tr>
</table>

<br>

## Features

<table>
  <tr>
    <td width="50%" valign="top"><img src="docs/images/gritpromo-templates.png" alt="The Templates page showing a grid of built-in templates with preview thumbnails" width="100%"><br><sub>Templates: 76 films, filtered by tag, aspect and host.</sub><h3>Pick a film</h3>Search the built-in templates, preview one in every aspect, then use it or duplicate it to make it yours.</td>
    <td width="50%" valign="top"><img src="docs/images/gritpromo-kits.png" alt="The Kits page listing the sample kit's assets with thumbnails, roles and licences" width="100%"><br><sub>Kits: images, video, audio and logos, each with a licence.</sub><h3>Fill a kit</h3>Drop in your media and give every file a licence. The kit holds the style, the music and the claims too.</td>
  </tr>
  <tr>
    <td width="50%" valign="top"><img src="docs/images/gritpromo-claims.png" alt="The Info and claims page with the product card and a list of verified claims and their sources" width="100%"><br><sub>Info and claims: what the film says, and where each line comes from.</sub><h3>Claims with sources</h3>Each claim is tied to a document, code, a measurement or a note from you. A claim with no source, or one still marked to be checked, stops the film from building.</td>
    <td width="50%" valign="top"><h3>Many outputs, one build</h3>A build writes one promo document. From it GritPromo plays a preview, renders the MP4, writes a GritCut or GritFX project, or has GritEncode deliver every aspect. The GritCut, GritFX or GritEncode app must be installed, because it writes the project.</td>
  </tr>
</table>

## Everything in the box

<table>
  <tr>
    <td width="33%" valign="top"><h4>76 templates</h4>Agent act · Before and after · End card and CTA · Feature card wall · Feature spotlight · Launch film · Logo sting</td>
    <td width="33%" valign="top"><h4>Kit contents</h4>Images · Takes · Still sets · Logos · Audio · Palette and type · Targets and motion · Evidence and charts</td>
    <td width="33%" valign="top"><h4>Formats</h4>Aspects: 16:9 · 9:16 · 1:1 · 4:5 · 3:4 · 9:19 · Exports: MP4 · GIF · SRT · <code>.fc</code> · <code>.fvxproj</code> · Template: <code>.fptemplate</code></td>
  </tr>
</table>

## Built for agents

The window, the command line and the MCP server all call the same engine, and the MCP server exposes 37 tools. With `wait: false`, `export_film`, `export_gritcut`, `export_gritfx` and `encode` start a job in the render queue and return its id at once; `job_status` reports its state, progress and output file, and `job_cancel` stops a job the agent started.

```sh
./gritpromo serve                      # the engine on http://127.0.0.1:8350, this computer only
./gritpromo mcp                        # MCP server on stdio for Claude Code, Codex, Cursor, Antigravity and Grok
./gritpromo agents install             # add the server and the harness skill to Claude Code, Codex, Cursor, Antigravity (~/.gemini/config/mcp_config.json) and Grok (~/.grok/config.toml)
./gritpromo template list              # built-in and your own templates
./gritpromo export film --kit my-app --template feature-spotlight --cut s30 --out ~/Promos/spotlight.mp4
```

`.mcp.json`, `.codex/config.toml` and `.cursor/mcp.json` are already wired in this repo. In the window, the terminal dock opens Claude Code, Codex, Cursor, Antigravity or Grok in a tab with the GritPromo server already connected, and installs a missing one with one click, showing the maker's install command as it runs. A changing tool asks in the GritPromo window on each call (deny, once, or always for that tool until GritPromo restarts). See [`AGENTS.md`](AGENTS.md).

## Under the hood

- **Engine:** a Python FastAPI service; the window is vanilla TypeScript and Vite, served by the engine at `/`.
- **Desktop:** a Tauri shell starts the frozen (PyInstaller) engine on a free port with a fresh launch token.
- **Films:** a deterministic HTML timeline rendered frame by frame in headless Chromium, with the music deciding every cut.
- **Contracts:** the kit, template and promo document are JSON Schemas in [`contracts/`](contracts).
- **Panel:** `plugins/gritfx-panel` lays a promo into an open GritFX project, built as a byte-identical `.formpkg`.
- **Tested:** engine and interface suites (request guard, consent, MCP, versions, boot, release profiles, window smoke), run in CI.

## Download

| Platform | Download | Release |
|---|---|---|
| macOS | [Download GritPromo for macOS](https://grittech.io/get/gritpromo/macos) | [GritPromo releases](https://github.com/zahranzarook/grit-studio/releases) |
| Windows | [Download GritPromo for Windows](https://grittech.io/get/gritpromo/windows) | [GritPromo releases](https://github.com/zahranzarook/grit-studio/releases) |
| Linux | [Download GritPromo for Linux](https://grittech.io/get/gritpromo/linux) | [GritPromo releases](https://github.com/zahranzarook/grit-studio/releases) |

All GritPromo builds are compiled and released from [FormCompiler](https://github.com/nodemode-dev/formcompiler); this repo holds the source.

## Run it from source

Prefer it in your browser, or want to contribute? Run the web UI straight from this repo.

**Requires:** Python 3.11 or newer, Node 20.19 or newer, and ffmpeg on your PATH (Film export also uses Chromium from Playwright, which `./gritpromo install-desktop` adds).

```sh
git clone git@github.com:zahranzarook/grit-studio.git
cd gritpromo
./gritpromo_oc_install   # engine venv and window packages
./gritpromo              # builds the window if needed, then opens it
```

`./gritpromo dev` runs the engine (port 8350, `GRITPROMO_PORT`) and Vite (port 5350) together, and `./gritpromo desktop dev` opens the desktop shell. On Windows use `gritpromo_oc_install.bat` and `gritpromo.bat`. Footage, music, kits and renders live in the workspace (`GRITPROMO_WORKSPACE`, default `workspace/`, ignored by git).

**Contributing:** branch from `main`, keep changes to source here, and leave packaging and releases to formcompiler. Branches go to `main`. See [`CONTRIBUTING.md`](CONTRIBUTING.md), [`CODE_OF_CONDUCT.md`](CODE_OF_CONDUCT.md), [`.docs/BRANCHING.md`](.docs/BRANCHING.md) and [`AGENTS.md`](AGENTS.md). Report security issues privately as [`SECURITY.md`](SECURITY.md) describes.

## Repository

| Path | What it is |
|---|---|
| `backend/app/` | The engine: kits, templates, resolver, music, outputs, and the agent stack |
| `frontend/` | The window: vanilla TypeScript and Vite |
| `src-tauri/` | The desktop shell (Tauri, Rust) |
| `templates/builtin/` | The 76 built-in templates, one folder each |
| `pipeline/` | Capture, audio, timeline and render scripts behind the films |

Docs: [`.docs/wiki`](.docs/wiki) · Agents: [`CLAUDE.md`](CLAUDE.md), [`AGENTS.md`](AGENTS.md) · Contributing: [`.docs/BRANCHING.md`](.docs/BRANCHING.md)

## Code size

Lines that are not blank, in files git tracks, by area (`./gritpromo counts` prints this table and `--check` fails in CI when it is out of date):

| Area | Files | Lines |
| --- | ---: | ---: |
| Engine service (Python) | 72 | 10,213 |
| Interface (TypeScript) | 68 | 15,440 |
| Interface styles (CSS) | 23 | 1,952 |
| Desktop shell (Rust, Tauri) | 8 | 747 |
| GritFX panel | 10 | 1,124 |
| Setup and CLI | 31 | 1,941 |
| Film pipeline (v1, Python and HTML) | 71 | 10,100 |
| Contracts (JSON Schema) | 4 | 15,604 |
| Total | 287 | 57,121 |

<br>

---

## Maintainers

| Maintainer | Role |
|---|---|
| [@nodemode-ai](https://github.com/nodemode-ai) | Owner |
| [@gbarnai](https://github.com/gbarnai) | Co-owner |

Code owners are set in [`.github/CODEOWNERS`](.github/CODEOWNERS).

## License

GritPromo is licensed under the GNU General Public License v3.0 only ([`LICENSE`](LICENSE), SPDX `GPL-3.0-only`). Copyright 2026 NodeAgentc, Inc. Third-party notices: [`NOTICE.md`](NOTICE.md), [`LICENSES.md`](LICENSES.md) (what each component is and why) and [`THIRD-PARTY-NOTICES.txt`](THIRD-PARTY-NOTICES.txt) (their full licence texts, written and checked by `./gritpromo notices`). Footage, music and stock photos belong to their owners and are not in this repo.

<sub>Claude Code, Codex, Cursor, Antigravity, Grok, Chromium and FFmpeg are trademarks of their respective owners. GritPromo is an independent project and is not affiliated with or endorsed by them.</sub>

<sub>GritPromo is built and released for macOS, Windows and Linux.</sub>
