# Desktop

The desktop app is a Tauri 2 shell that runs the engine as a sidecar and shows the interface it serves.

## Build locally

```bash
./gritfx install            # if not done
./gritfx install-desktop    # PyInstaller, the Tauri CLI; checks Rust and the Linux webview packages
./gritfx desktop dev        # freeze the engine if needed, then run the app
./gritfx desktop build      # bundles in src-tauri/target/release/bundle
```

On Debian or Ubuntu the shell needs `libwebkit2gtk-4.1-dev build-essential libxdo-dev libssl-dev libayatana-appindicator3-dev librsvg2-dev patchelf`. On Windows use `gritfx.bat` with the same verbs.

## How it starts

1. The splash window appears.
2. The shell starts `gritfx-engine` with port 0; the engine picks a free port, prints its per-launch window key and its URL, and serves the built interface from inside the binary. The shell hands the key to the main window only; if the key does not arrive within 10 seconds of the URL, the shell does not open the window.
3. The shell opens the main window on that URL and closes the splash. Opening an `.fvxproj` file (or an `.ecproj` from an earlier release) passes it to the engine, which opens it.
4. Quitting the app stops the engine.

## The frozen engine

`./gritfx freeze` builds `src-tauri/binaries/gritfx-engine-[target triple]` with PyInstaller: the engine service, the compositing engine, the built interface, the agent templates and the skills, in one file. It runs `--selfcheck` after building. Freeze a release build of the engine; the development build carries about a gigabyte of debug information.
