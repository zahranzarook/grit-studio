# Getting Started

1. Install Node 20.19 or newer and Rust stable. On Linux, also WebKitGTK 4.1 and its build packages.
2. `./gritstudio_oc_install` (Windows: `gritstudio_oc_install.bat`).
3. `./gritstudio` (Windows: `gritstudio.bat`). The first start compiles the shell.

To try Grit Studio without the published catalogue (`https://dl.grittech.io/catalog/apps.json`, mirrored at `https://dl.grittech.io/catalog/apps.json`), point it at a local catalogue: run gritstudio_dev's site (`./gritstudio_dev`), then in Settings set the catalogue address to `http://127.0.0.1:8240/catalog/v1/apps.json` and tick Developer.

Where installs go: macOS `~/Library/Application Support/io.grittech.gritstudio`, Windows `%LOCALAPPDATA%\Grit Studio`, Linux `~/.local/share/gritstudio`. `GRITSTUDIO_ROOT` moves it.
