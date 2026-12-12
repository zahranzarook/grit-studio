<p align="center">
  <img src="assets/app-icon/gritskills-256.png" width="128" height="128" alt="GritSkills icon: a pink and violet slash on a dark rounded square">
</p>

<h1 align="center">GritSkills</h1>

<p align="center">
  <b>Agent skills; every Grit app's released skills in one place.</b><br>
  Read them, download them and keep your own edited copies,<br>
  then install them into Claude Code, Codex, Cursor or Grok Build. Runs on your own computer.
</p>

<p align="center">
  <img alt="version 0.15.1" src="https://img.shields.io/badge/version-0.15.1-eef0f4?style=flat-square">
  <img alt="Rust" src="https://img.shields.io/badge/Rust-stable-B7410E?style=flat-square&logo=rust&logoColor=white">
  <img alt="Tauri 2" src="https://img.shields.io/badge/Tauri-2-24C8DB?style=flat-square">
  <img alt="macOS, Windows, Linux" src="https://img.shields.io/badge/macOS%20%C2%B7%20Windows%20%C2%B7%20Linux-native-2f7bf5?style=flat-square">
  <img alt="License: GPL-3.0-only" src="https://img.shields.io/badge/license-GPL--3.0--only-3a3a3a?style=flat-square">
  <img alt="Status: Live - v0.15.0" src="https://img.shields.io/badge/status-Live%20--%20v0.15.0-2ea043?style=flat-square">
</p>

<p align="center">
  <a href="https://gritskills.grittech.io/"><b>Download GritSkills on grittech.io</b></a> ·
  <a href="#run-it-from-source">Run it from source</a>
</p>

<br>

<p align="center">
  <img src="docs/images/gritskills-hero.png" alt="GritSkills reading the layers-and-masks sub-skill of gritphoto-driving, with the skill's files listed beside the formatted text" width="100%">
  <br>
  <sub>A real skill open in the reader: its sub-skills and references on the left, the formatted SKILL text on the right.</sub>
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
    <td width="25%" valign="top"><h3>Released only</h3>Shows what each app's latest signed release carries, with its digest checked. No unreleased work.</td>
    <td width="25%" valign="top"><h3>Your edits stay yours</h3>Edit a copy beside the read-only original. It is flagged when a new release changes the original.</td>
    <td width="25%" valign="top"><h3>Read, never run</h3>Skills are shown as text and never executed. Cards say when a skill holds scripts.</td>
    <td width="25%" valign="top"><h3>Agent-ready</h3>The same engine runs from the window and from a JSON command line, and installs skills into four agents.</td>
  </tr>
</table>

<br>

## Features

<table>
  <tr>
    <td width="50%" valign="top"><img src="docs/images/gritskills-library.png" alt="The GritPhoto app card selected, listing its four released skills with their descriptions" width="100%"><br><sub>One card per app, and every skill it shipped.</sub>
      <h3>A library of skills</h3>Chips for All, each topic and each app. Pin an app to one of its last five releases, or update one app alone.</td>
    <td width="50%" valign="top"><img src="docs/images/gritskills-search.png" alt="Search results for the word mask across every app's skills, best match first" width="100%"><br><sub>Search across every app's skills by name, description or text.</sub>
      <h3>Find the right skill</h3>Results are ranked and show where the words matched. Narrow by topic or app.</td>
  </tr>
  <tr>
    <td width="50%" valign="top"><img src="docs/images/gritskills-check.png" alt="A format check reporting that gritphoto-driving passes, with name and description lengths" width="100%"><br><sub>The SKILL.md format check on a released skill.</sub>
      <h3>Checked against the format</h3>Every skill shows its licence and whether it passes the open Agent Skills format plus Claude's own rules.</td>
    <td width="50%" valign="top"><img src="docs/images/gritskills-editor.webp" alt="An edited copy of a released skill with the Markdown source on the left and a live preview on the right" width="100%"><br><sub>Your copy, with a live preview and the original one click away.</sub>
      <h3>Edit a copy</h3>Saved as you type in GritSkills' own folder. Download your copy as a zip whenever you like.</td>
  </tr>
</table>

## Everything in the box

<table>
  <tr>
    <td width="33%" valign="top"><h4>Every public Grit app</h4>Each one that ships skills, listed from the family spec that formadaptor builds from formcompiler's registry</td>
    <td width="33%" valign="top"><h4>Actions</h4>Read · Search · Check · Download one or a whole set · Pin a release · Edit a copy · Write your own · Install · Update · Remove</td>
    <td width="33%" valign="top"><h4>Agents</h4>Claude Code (<code>~/.claude/skills</code>) · Codex (<code>~/.agents/skills</code>) · Cursor (<code>~/.cursor/skills</code>) · Grok Build (<code>~/.grok/skills</code>), for you or for one project. Antigravity reads no skills; it gets an app's MCP server only</td>
  </tr>
</table>

## Built for agents

Every action in the window is also a `gritskills-cli` command that prints JSON, run through the `./gritskills cli` launcher.

```sh
./gritskills cli search mask                          # every skill holding the word, best first
./gritskills cli check gritpdf                        # an app's skills against the SKILL.md format (exit 1 on an error)
./gritskills cli read gritphoto gritphoto-harness/SKILL.md  # one file of a skill, as text
./gritskills cli install gritphoto --to claude,codex    # every gritphoto skill into Claude Code and Codex
```

`./gritskills cli help` lists them all. See [`AGENTS.md`](AGENTS.md).

## Extensions

gritskills loads extensions under the Grit Extension Contract, API 1: Grit Studio installs them, GritPlugins runs one from a folder while you make it. The Extensions button in the header lists their commands, Extensions Panel shows each one with its version, source, permissions and state, and their panels open beside your skills. Each runs in a sandbox, asks before it first runs, and can only do what the window can: read the library and the open skill, and write your own copies and skills, one undoable step at a time. `./gritskills cli extensions list` and `extensions command` reach them from an agent. The API is in [`docs/EXTENSIONS.md`](docs/EXTENSIONS.md).

## Under the hood

- **Engine:** `gritskills-core` fetches the signed family catalogue, checks each skills asset's SHA-256, unpacks it safely and keeps it until a newer release.
- **Trust:** the catalogue is verified with the same key model as Grit Studio and GritConnect, and reads never leave the skills folder.
- **Shell and window:** a Tauri 2 shell around a vanilla TypeScript and Vite window with zero runtime dependencies, with the family's 26 themes (Grit Black by default), an accent colour and an interface size from 50 to 200% in Settings.
- **Generated list:** the public apps that ship skills come from the family spec that formadaptor builds from formcompiler's registry (`./gritskills apps --family PATH`).
- **Tested:** 36 Rust tests (catalogue trust, digests, safe unpacking, the format checks, link resolution).

## Demo

Open [`demo/index.html`](demo/index.html) in a browser, from `file://` or any static server, to try the real window on the family's real released skills, with each app's icon and screenshot: read, search, check, edit a copy, install into a virtual agent folder and download zips, or open your own skill folder or zip. It needs no backend or network. See [`demo/README.md`](demo/README.md). Two more demos, each on a different part of the app:

- [`demos/author/index.html`](demos/author/index.html): write a skill, fix what Check reports as you type, edit a copy of a released skill beside its original, package it as a zip.
- [`demos/install/index.html`](demos/install/index.html): install into Claude Code, Codex and Cursor, read what an update changes file by file, pin a release, read what Trust promises.

## Download

| Platform | Download | Release |
|---|---|---|
| macOS | [Download GritSkills for macOS](https://grittech.io/get/gritskills/macos) | [GritSkills releases on FormCompiler](https://github.com/nodemode-dev/formcompiler/releases?q=formskills-v&expanded=true) |
| Windows | [Download GritSkills for Windows](https://grittech.io/get/gritskills/windows) | [GritSkills releases on FormCompiler](https://github.com/nodemode-dev/formcompiler/releases?q=formskills-v&expanded=true) |
| Linux | [Download GritSkills for Linux](https://grittech.io/get/gritskills/linux) | [GritSkills releases on FormCompiler](https://github.com/nodemode-dev/formcompiler/releases?q=formskills-v&expanded=true) |

All GritSkills builds are compiled and released from [FormCompiler](https://github.com/nodemode-dev/formcompiler); this repo holds the source.

**Updates come through Grit Studio.** GritSkills updates the skills it installs, but not the app itself: install [Grit Studio](https://grittech.io/gritstudio/) and it keeps GritSkills up to date, or download the new version from the links above.

## Run it from source

Want to contribute or try the latest code? Run it straight from this repo.

**Requires:** Rust (stable), Node 20.19+, and on Linux WebKitGTK 4.1 for the window (the installer prints the packages).

```sh
git clone git@github.com:zahranzarook/grit-studio.git
cd gritskills
./gritskills_oc_install   # checks tools, installs the window packages, fetches the Rust crates
./gritskills              # starts the interface on localhost:5630 and opens the desktop window
```

The window needs its Tauri shell to read skills; the interface alone in a browser only says so. `./gritskills dev` reads Grit app checkouts beside this one instead of releases.

On Windows run `gritskills_oc_install.bat`, then `gritskills.bat`. Ports: 5630 (Vite dev server) and 5631 (preview), localhost only.

> [!IMPORTANT]
> **Status:** live, built and released. GritSkills is built and bundled for macOS, Windows and Linux and has been tested on all three. Agents loading installed skills is taken from each agent's docs, not tried here.

**Contributing:** branch from `main`, keep changes to source here, and leave packaging and releases to formcompiler. See [`.docs/BRANCHING.md`](.docs/BRANCHING.md) and [`AGENTS.md`](AGENTS.md).

## Repository

| Path | What it is |
|---|---|
| `core/` | The engine: apps list, signed catalogue, fetching, search, format check, downloads, edits, installs |
| `cli/` | `gritskills-cli`, the JSON command line |
| `src-tauri/` | The Tauri shell that opens the window |
| `frontend/` | The window: chips, cards, detail pane and reader |
| `setup/apps.py` | Generates `core/data/apps.json` from the family spec |

Docs: [`.docs/wiki`](.docs/wiki) · Agents: [`CLAUDE.md`](CLAUDE.md), [`AGENTS.md`](AGENTS.md) · Contributing: [`.docs/BRANCHING.md`](.docs/BRANCHING.md)

<br>

---

## Maintainers

| Maintainer | Role |
|---|---|
| [@nodemode-ai](https://github.com/nodemode-ai) | Owner |
| [@gbarnai](https://github.com/gbarnai) | Co-owner |

Code owners are set in [`.github/CODEOWNERS`](.github/CODEOWNERS).

## License

GritSkills is licensed under the GNU General Public License v3.0 ([`LICENSE`](LICENSE), SPDX `GPL-3.0-only`). Copyright 2026 NodeAgentc, Inc. Third-party notices: [`NOTICE.md`](NOTICE.md), with the full licence texts in [`THIRD-PARTY-NOTICES.txt`](THIRD-PARTY-NOTICES.txt).

<sub>Screenshot content: the released skills of the Grit apps, read from local checkouts of their repositories.</sub>

Claude Code, Codex, Cursor, Antigravity and Grok Build are named only as the agent tools the skills are written for. GritSkills is an independent project and is not affiliated with or endorsed by Anthropic, OpenAI, Anysphere, Google or xAI.
