<p align="center">
  <img src="assets/app-icon/gritdock-256.png" width="128" height="128" alt="GritDock icon: a dark rounded square with a row of small app icons floating above a purple glow">
</p>

<h1 align="center">GritDock</h1>

<p align="center">
  <b>Launcher; one dock icon for every Grit app.</b><br>
  Switch, launch and arrange the whole family from five views on glass,<br>
  with rebindable hotkeys and no network access. Rust core, on your own computer.
</p>

<p align="center">
  <img alt="version 0.20.0" src="https://img.shields.io/badge/version-0.20.0-eef0f4?style=flat-square">
  <img alt="Rust" src="https://img.shields.io/badge/Rust-stable-B7410E?style=flat-square&logo=rust&logoColor=white">
  <img alt="Tauri 2" src="https://img.shields.io/badge/Tauri-2-24C8DB?style=flat-square">
  <img alt="macOS, Windows, Linux" src="https://img.shields.io/badge/macOS%20%C2%B7%20Windows%20%C2%B7%20Linux-native-2f7bf5?style=flat-square">
  <img alt="License: Apache-2.0" src="https://img.shields.io/badge/license-Apache--2.0-3a3a3a?style=flat-square">
  <img alt="Status: Live - v0.20.0" src="https://img.shields.io/badge/status-Live%20--%20v0.20.0-2ea043?style=flat-square">
</p>

<p align="center">
  <a href="https://gritdock.grittech.io/"><b>Download GritDock on grittech.io</b></a> ·
  <a href="https://github.com/nodemode-dev/formcompiler/releases?q=formtray-v&expanded=true">Latest release</a> ·
  <a href="#run-it-from-source">Run it from source</a>
</p>

<br>

<p align="center">
  <img src="docs/images/gritdock-hero.webp" alt="GritDock's Apps view: a search box, category chips, a Recent row and a grid of Grit app icons with running dots" width="100%">
  <br>
  <sub>The Apps view, with sample running and recent state: a search field, categories, recents and every app in one panel.</sub>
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
    <td width="25%" valign="top"><h3>One icon, every released app</h3>Pin GritDock instead of an icon per app. It lists only released Grit Studio apps, so unreleased and non-family apps never show. Every view reads one state, so recents and running dots agree. The menu bar menu lists open apps and the apps chosen "In menu bar" in Settings.</td>
    <td width="25%" valign="top"><h3>Real system glass</h3>macOS 26 gets a native glass material, older macOS vibrancy, Windows acrylic and Linux solid themed panels.</td>
    <td width="25%" valign="top"><h3>Hotkeys that behave</h3>Defaults avoid each system's reserved chords. Rebind any of them in Settings; clashes are refused, not ignored.</td>
    <td width="25%" valign="top"><h3>Agent-ready</h3>The same engine runs from the window and from a command line that lists, opens and quits apps.</td>
  </tr>
</table>

<br>

## Features

<table>
  <tr>
    <td width="50%" valign="top"><img src="docs/images/gritdock-switcher.webp" alt="The Switcher: a horizontal strip of app icons with the selected app named below" width="100%"><br><sub>The Switcher, a Cmd+Tab-style strip.</sub>
      <h3>Switch in one frame</h3>Hold the modifier and tap to move along the strip. The view appears the instant the hotkey is pressed.</td>
    <td width="50%" valign="top"><img src="docs/images/gritdock-stack.webp" alt="The Stack: a three-column grid of app icons with an All Apps button" width="100%"><br><sub>The Stack, the Grit apps open right now.</sub>
      <h3>A Stack of what is open</h3>The Stack shows the Grit apps that are open right now, in launch order, with a Quit button on each: GritDock in place of the Dock for the family. Apps opened from GritDock are launched with `--gritdock-hosted` (and `GRITDOCK_HOSTED=1`), so family apps that support it stay out of the Dock; macOS lets only the app itself hide its Dock icon. The Dock icon opens the view you last chose; Widgets is the default.</td>
  </tr>
  <tr>
    <td width="50%" valign="top"><img src="docs/images/gritdock-widgets.webp" alt="The Widgets board: large and small app tiles showing running state and last opened time" width="100%"><br><sub>The Widgets board, arranged by you.</sub>
      <h3>Widgets you arrange</h3>App tiles in three sizes, groups that open as a pop-over, and a Grit Studio Updates tile that never fetches.</td>
    <td width="50%" valign="top"><img src="docs/images/gritdock-windows.webp" alt="The Windows view: cards for three running apps with run time, focus and quit buttons" width="100%"><br><sub>The Windows view, for apps that are open.</sub>
      <h3>See what is running</h3>One card per open app with how long it has run, a button to bring it forward and one to quit it.</td>
  </tr>
</table>

## Everything in the box

<table>
  <tr>
    <td width="33%" valign="top"><h4>5 views plus Settings</h4>Switcher · Stack · Apps · Windows · Widgets · Settings</td>
    <td width="33%" valign="top"><h4>Released apps, by category</h4>Image · Video and Audio · Documents · 3D · Web and Code · Family · More</td>
    <td width="33%" valign="top"><h4>Platforms</h4>macOS (Dock, menu bar) · Windows (taskbar) · Linux (X11 hotkeys, Wayland by command)</td>
  </tr>
</table>

## Built for agents

`gritdock-cli` runs the same engine as the window, without opening it. It has no MCP server.

```sh
./gritdock cli list --json      # every Grit app, whether it is installed and running
./gritdock cli open <app>       # open an app, or bring it forward if it is running
./gritdock cli updates          # updates Grit Studio has seen (read only, no network)
```

`./gritdock cli hotkeys`, `quit <app>`, `hotkey <action> <chord>`, `where`, `extensions_list`, `extension_command` and `extension_file` complete it. See [`CLAUDE.md`](CLAUDE.md).

## Extensions

GritDock loads extensions made to the Grit Extension Contract (API 1): Grit Studio installs them, GritPlugins runs one from a folder while you make it. The tray menu has an Extensions submenu with each extension's commands, the Extensions panel (also the puzzle button on the Widgets board) lists what is installed with its permissions and state, an extension's panels dock as tiles on the Widgets board or open as a card, and its commands show up in the Apps search. Each extension runs in a sandboxed frame and asks once per version before it can read or change the board, or open and quit other apps. Agents use `./gritdock cli extensions_list` and `./gritdock cli extension_command <id> <command>`. What an extension can read and change is in [`docs/EXTENSIONS.md`](docs/EXTENSIONS.md).

## Under the hood

- **Engine:** `gritdock-core` holds the app registry, discovery, open, focus, quit, running state, preferences and hotkey tables.
- **Shell:** a Tauri 2 shell for panels, glass, the menu bar, hotkeys, Dock reopen, single instance and autostart.
- **Interface:** vanilla TypeScript and Vite with zero runtime dependencies.
- **Finds apps by name:** reads Grit Studio's install record first, then every bundle identifier and name each app has shipped under.
- **Opens what Grit Studio installed (Linux and Windows):** Grit Studio keeps a list of the files of each app it installs, with a SHA-256 for each. When you open an app Grit Studio installed, GritDock compares its program file with that list first and starts it only if the file is the one Grit Studio installed. If the file has changed, is missing, or the list cannot be read, GritDock does not start the app: the window shows one sentence saying so, the command line prints it and exits with 1, and either asks you to install the app again with Grit Studio. An app with no such list (installed another way, or by an older Grit Studio) opens as before. macOS does not make this check. Only the program file is compared, not the rest of the install folder.
- **Release gated:** only Grit Studio apps whose release wave has opened (or that Grit Studio's catalogue shows as released) are listed, under their canonical names (GritPhoto, GritCut, GritAudio, GritSpace, GritSlides, FormBench, GritChat, GritConnect, GritSkills, GritLibrary and the rest). Icons are the owner's family icon pack, dark and light, following the theme.
- **Themes and size:** the 26 Grit Studio themes (Grit Black by default, six light ones, AMOLED Black in true black) with GritDock's pink accent, and an interface size from 50 to 200% (Settings, Ctrl or Cmd with + and -, or the menu bar menu). People who used GritDock before 0.20.0 keep their earlier look until they pick a theme.
- **Linux:** the AppImage uses the system's Wayland libraries when present (`GRITDOCK_BUNDLED_WAYLAND=1` keeps its own) and adds itself to the applications menu on first start; Settings can remove the entry.
- **Offline:** GritDock never touches the network. It reads, but never writes, Grit Studio's data at `studio.gritstudio.portal` (falling back to `dev.gritstudio.portal`): `installed.json` and the catalogue.
- **Tested:** the Rust tests in `core/tests/` and `cli/tests/` (registry, settings, the family contract, Grit Studio's files record and Linux launches).

## Download

| Platform | Download | Release |
|---|---|---|
| macOS | [Download GritDock for macOS](https://grittech.io/get/gritdock/macos) | [GritDock releases on FormCompiler](https://github.com/nodemode-dev/formcompiler/releases?q=formtray-v&expanded=true) |
| Windows | [Download GritDock for Windows](https://grittech.io/get/gritdock/windows) | [GritDock releases on FormCompiler](https://github.com/nodemode-dev/formcompiler/releases?q=formtray-v&expanded=true) |
| Linux | [Download GritDock for Linux](https://grittech.io/get/gritdock/linux) | [GritDock releases on FormCompiler](https://github.com/nodemode-dev/formcompiler/releases?q=formtray-v&expanded=true) |

All GritDock builds are compiled and released from [FormCompiler](https://github.com/nodemode-dev/formcompiler); this repo holds the source.

**Updates come through Grit Studio.** GritDock does not update itself: install [Grit Studio](https://grittech.io/gritstudio/) and it keeps GritDock up to date (Preferences has a Check for updates in Grit Studio button), or download the new version from the links above.

## Run it from source

Prefer it in your browser, or want to contribute? Run the interface straight from this repo.

**Requires:** Rust (stable), Node 20.19+, and on Linux WebKitGTK 4.1 for the desktop window (the installer prints the packages).

```sh
git clone git@github.com:zahranzarook/grit-studio.git
cd gritdock
./gritdock_oc_install   # checks tools, installs the interface packages, fetches the Rust crates
./gritdock              # starts the interface on port 5610 and the desktop app
```

In a browser, `cd frontend && npm run dev` then open `http://localhost:5610/?view=apps` (or `switcher`, `stack`, `windows`, `widgets`, `prefs`). The browser build shows sample running and recent state.

On Windows run `gritdock_oc_install.bat`, then `gritdock.bat`. `./build_app` builds the bundles locally.

Default hotkeys: the Switcher is Option + Tab on macOS and Alt + ` on Windows and Linux (X11). On Wayland, bind `gritdock --view apps` (or `switcher`, `stack`, `windows`, `widgets`) in your desktop's keyboard settings.

> [!IMPORTANT]
> **Status:** Live, built and released for macOS, Windows and Linux. Add a Grit app by adding one entry to `core/data/apps.json`; it shows once its release wave opens. Grit Studio installs and updates apps; GritDock only opens and switches them.

**Contributing:** branch from `main`, keep changes to source here, and leave packaging and releases to formcompiler. See [`CLAUDE.md`](CLAUDE.md).

## Demo

Three demos run the real views in any browser with no install; open each `index.html`:

- [`demo/`](demo/README.md), the overview. It has a built-in sample Grit Studio record, reads your own `installed.json` and `catalog/apps.json`, launches and quits apps in the page, rebinds hotkeys, and answers `gritdock cli` commands. Rebuild it with `npm run build:demo` in `frontend/`.
- [`demos/switcher/`](demos/switcher/README.md), keyboard first: hotkey tables for macOS, Windows and Linux, rebinding with the engine's refusals, a keystroke strip, and five keyboard flows that press real keys on the real views.
- [`demos/widgets/`](demos/widgets/README.md), widgets and layout: a workday of four boards (09:00 to 17:30) that set the tiles, sizes, groups and open apps, with Edit mode, Stack and Windows following.

## Repository

| Path | What it is |
|---|---|
| `core/` | The engine: registry (`core/data/apps.json`), discovery, open, focus, quit, running state, prefs, hotkeys |
| `cli/` | `gritdock-cli`: `list`, `open`, `quit`, `hotkeys`, `hotkey`, `updates`, `where`, `extensions_list`, `extension_command`, `extension_file` |
| `src-tauri/` | The window shell: panels, glass, menu bar, hotkeys, single instance |
| `frontend/` | The interface: the views, tokens and the layer scale (dev server on 5610) |
| `assets/` | The app icon and the icon and tray sources in `icon_src/` |
| `build_app`, `build_app.bat` | One-shot desktop builds |

<br>

---

## Maintainers

| Maintainer | Role |
|---|---|
| [@nodemode-ai](https://github.com/nodemode-ai) | Owner |
| [@gbarnai](https://github.com/gbarnai) | Co-owner |

Code owners are set in [`.github/CODEOWNERS`](.github/CODEOWNERS).

## License

GritDock is licensed under the Apache License 2.0 ([`LICENSE`](LICENSE), SPDX `Apache-2.0`). Copyright 2026 NodeAgentc, Inc. Third-party notices: [`NOTICE.md`](NOTICE.md).

<sub>Apple, macOS and Liquid Glass are trademarks of Apple Inc. Windows is a trademark of the Microsoft group of companies. GritDock is an independent project and is not affiliated with or endorsed by them.</sub>
