# Getting Started

## Requirements

- Rust (stable) for the engine, the command line and the shell.
- Node 20.19 or newer for the window.
- On Linux, WebKitGTK 4.1 and its build packages for the window (the installer names them). The command line does not need them.

## From source

```bash
./gritskills_oc_install       # checks the tools, installs the window's packages, fetches the crates
./gritskills                  # the window: Vite on localhost:5630 and the Tauri shell
./gritskills cli apps         # the apps that ship skills, as JSON
./gritskills cli app gritphoto  # one app
```

On Windows: `gritskills_oc_install.bat`, then `gritskills.bat`, `gritskills.bat cli apps`.

## Released skills

```bash
./gritskills cli catalog          # can the signed family catalogue be used now, and if not, why
./gritskills cli skills           # every app's skills and where they came from
./gritskills cli skills gritphoto   # one app
./gritskills cli fetch            # download every app's latest release again
./gritskills cli where            # the folder released skills are kept in
./gritskills cli search colour grading                      # skills holding every word, best first
./gritskills cli check gritpdf                              # its skills against the SKILL.md format
./gritskills cli check gritphoto gritphoto-harness --edit       # your copy of one skill
./gritskills cli pin gritphoto 1.97.1                         # keep an earlier release; pin gritphoto latest follows again
./gritskills cli pins                                       # what you pinned
./gritskills cli new tidy-notes Tidies meeting notes        # your own skill from the template
./gritskills cli own                                        # your own skills
./gritskills cli edit write yours tidy-notes SKILL.md my.md # edit it (read, download and discard work the same)
./gritskills cli check yours tidy-notes                     # check it
./gritskills cli read gritphoto gritphoto-harness/SKILL.md      # one file, as text
./gritskills cli download gritphoto                           # the app's set as a zip in Downloads
./gritskills cli download gritphoto gritphoto-harness --to .    # one skill, into this folder
```

A download is shaped like the release asset (`<skill folder>/<files>`, fixed dates) and never replaces a file: the next free name gets ` (2)`. In the window, open an app for Download all, or a skill for Download skill; the status line says where it was saved.

Each app's source is `release` (its latest released skills asset, digest checked), `kept` (an earlier release kept on this computer, with why the latest could not be read), `dev` (a checkout, dev mode only) or `missing` (with the reason). The window shows the same on each card and in the detail pane; Refresh downloads again.

## Your own copies

In the window, open a skill and press Edit a copy. Your copy is saved as you type (or at once with Ctrl or Cmd+S); Preview shows it formatted, Original shows the released file beside it. When a newer release changes the original, the skill card and the button say "original updated", the edit bar names the changed files, and Mark as seen records the new original without touching your text. Download your copy saves `<skill>-edited.zip`; Discard copy deletes it after a second click.

```bash
./gritskills cli edits                                       # your copies and their state
./gritskills cli edit start gritphoto gritphoto-harness          # make a copy
./gritskills cli edit read gritphoto gritphoto-harness SKILL.md  # one file of your copy
./gritskills cli edit write gritphoto gritphoto-harness SKILL.md my.md   # replace it with my.md (- for stdin)
./gritskills cli edit seen gritphoto gritphoto-harness           # follow the original's current version
./gritskills cli edit download gritphoto gritphoto-harness --to .
./gritskills cli edit discard gritphoto gritphoto-harness
```

Copies live in `edits/` in gritskills' data folder (beside `released/`), one folder per skill with a small record next to it. Only files the skill already has can be edited.

## Installing into an agent

In the window, open a skill and press Install, or press Install all on an app. Tick Claude Code, Codex, Cursor or Grok Build, choose Just me (the folders in your home) or One project folder, and press Install; the page shows where each skill goes before you press it. When you are editing a copy, Install puts your copy in, under the skill's own name. Installed, in the header, lists everything gritskills put in an agent's folder, and updates or removes it. Agents read new skills the next time they start.

```bash
./gritskills cli install gritphoto --to claude,codex                      # every gritphoto skill, for you
./gritskills cli install gritphoto gritphoto-harness --to claude --project ~/work/site
./gritskills cli install gritphoto gritphoto-harness --to claude --copy     # your edited copy
./gritskills cli install yours tidy-meeting-notes --to cursor           # your own skill
./gritskills cli installed                                              # what was installed, and its state
./gritskills cli update gritphoto-harness --for claude
./gritskills cli uninstall gritphoto-harness --from claude                # add --force to lose changes made there
```

gritskills writes only folders it made. It refuses a folder of the same name that it did not install, and keeps any change made inside an installed skill: installing again or removing it then needs `--force` (Install anyway, or Remove, losing changes, in the window). Cursor also reads `.claude/skills` and `.agents/skills`, so a skill installed for Claude Code or Codex already shows there.

## Dev mode

```bash
./gritskills dev                  # the window, reading checkouts in the folder that holds this one
./gritskills dev cli skills       # the same on the command line
```

A checkout counts when `<folder>/<app repository name>/<skills folder>` exists (for example `../gritphoto/.claude/skills`); apps without one still come from their release. Dev mode shows unreleased work, so it is off unless asked for.

## Settings

| Variable | What it does |
| --- | --- |
| `GRITSKILLS_HOME` | gritskills' data folder (default: Application Support `io.grittech.gritskills` on macOS, `%LOCALAPPDATA%\gritskills` on Windows, `~/.local/share/gritskills` elsewhere) |
| `GRITSKILLS_CATALOG` | the catalogue's address: https, loopback http or a file (default: `https://dl.grittech.io/catalog/apps.json`, formcompiler's public download store) |
| `GRITSTUDIO_CATALOG_PUBKEY` | extra trusted catalogue keys, comma separated (shared with Grit Studio and GritConnect) |
| `GRITSKILLS_OFFLINE` | `1`: read only Grit Studio's kept copy of the catalogue |
| `GRITSTUDIO_ROOT` | where Grit Studio keeps its data, for that copy |
| `GRITSKILLS_ALLOW_UNSIGNED` | `1`: accept an unsigned catalogue (development only) |
| `GRITSKILLS_DEV`, `GRITSKILLS_DEV_ROOTS` | dev mode, and the folders holding checkouts (`./gritskills dev` sets both) |
| `GRITSKILLS_DOWNLOADS` | where downloads are saved (default: the Downloads folder, else home) |

## Refreshing the list

The list is generated from the family spec, `family.json` on formadaptor's `spec` branch (public apps only; an app is listed when its `agents.skills` names a folder, and apps without one are left out):

```bash
./gritskills apps --family PATH          # writes core/data/apps.json, and setup/family.spec.json when the list changed
./gritskills apps --family PATH --check  # writes nothing; exits 1 naming the file while it drifts
```

`setup/family.spec.json` is the copy of the spec the committed list was built from. The generator writes it itself, and only when the spec it was given changes the list: the same spec again, or one that differs only in fields the list does not use (such as `generated`), leaves both files as they are. CI runs `--check` against the copy, so a list edited by hand, or a generator change that moves the output, fails the build.

The list names the registry's repository and no version: the registry version moves with every release of the compiler repository, so a list that carried it would drift on releases that change nothing listed. The registry version the list was built from is in `setup/family.spec.json` (`source.registry_version`); the window's footer shows the repository only.

## Building the app

`./build_app` builds the desktop app and its installers on macOS and Linux (`--no-install`, `--install`, `--open`, `--clean`, `--bundles deb,rpm,appimage`; the log is `build_app.log`); `build_app.bat` on Windows. formcompiler runs the same scripts for releases.

## Ports

| Port | Service |
| --- | --- |
| 5630 | Vite dev server (localhost only) |
| 5631 | Vite preview (localhost only) |
