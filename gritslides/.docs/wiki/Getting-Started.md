# Getting Started

## Requirements

Python 3.12 or later, Node 20.19+ or 22.12+, and for desktop builds Rust with the Tauri toolchain. `./gritslides doctor` checks all of them, the backend venv and its packages, and whether ports 5197 and 8197 are free.

## Install and boot

```
./gritslides install      # backend venv and frontend packages
./gritslides              # engine on 127.0.0.1:8197, app on http://localhost:5197
```

Windows: `gritslides.bat install`, then `gritslides.bat`. One-click installers: `gritslides_oc_install` and `gritslides_oc_install.bat`.

## Every command

| Command | What it does |
| --- | --- |
| `./gritslides` or `./gritslides boot` | engine and app together |
| `./gritslides backend`, `./gritslides frontend` | one half only |
| `./gritslides build`, `./gritslides serve` | build the frontend, serve it from the engine |
| `./gritslides install-desktop`, `./gritslides desktop dev`, `./gritslides desktop build` | the Tauri desktop app |
| `./gritslides freeze` | freeze the engine into the desktop sidecar |
| `./gritslides mcp` | the MCP server over stdio |
| `./gritslides agents install`, `./gritslides agents sync` | agent configs and skills |
| `./gritslides build-deck ...` | headless deck build from files |
| `./gritslides templates export [dir]` | every built-in template as .pptx |
| `./gritslides doctor`, `./gritslides clean [--all]` | checks, cleanup |

## Ports and folders

The engine listens on 127.0.0.1:8197 (`GRITSLIDES_PORT`), the Vite app on localhost:5197. The library lives in `~/gritslides` (`GRITSLIDES_DATA_DIR`): `Decks`, `Templates`, `Media`, `Intake`, `Exports`, `settings.json` and `engine.json`. The layout is in the [manual's data folder section](https://github.com/zahranzarook/grit-studio/blob/main/gritslides/docs/MANUAL.md#the-data-folder).

## First deck

On Home choose Choose files, drop your notes, documents and pictures, write a line about what the deck is for, pick a template and press Draft the deck. Or start from a template, or open a .pptx. See [Editing](Editing) next.
