# Extensions

GritConnect loads extensions made to the Grit Extension Contract, API 1. Grit Studio installs them and GritPlugins runs one straight from a folder; GritConnect itself never installs anything. An extension adds commands and panels to GritConnect's window and works on GritConnect's own settings (which apps each agent sees, which apps always show their tools, start policies, tools turned off, profiles), never on the other Grit apps.

## Using them

- **Extensions** in the filter row, beside Profiles and Safety, opens a menu: one item per command an extension adds (`Name: Title`), then Extensions Panel, Reload Extensions and Manage in Grit Studio.
- **The Extensions panel** has one row per extension: name, version, where it came from (Catalogue, File, Development), the permissions it asks for, and its state: Ready, Needs Permission, or Refused with the reason (made for another app, needs a newer GritConnect, a native extension, a broken manifest). Open shows its panels; a development extension shows its folder.
- **The first time** a version of an extension runs, GritConnect asks you to allow what it asks for (read and change GritConnect's settings, open files you choose, save files where you choose). Not Now leaves it closed, and GritConnect asks again the next time. A new version, or one that asks for more, asks again.
- **Undo**: whatever an extension changes in one go is one step. Undo in the filter row puts the settings back as they were before it, until you change something yourself.
- **Panels** open under the filter row, titled with the extension's name, or as a dialog. Close ends them.
- GritConnect checks for new or changed extensions every 2 s while its window has focus; Reload Extensions checks at once. Only the rows that changed are redrawn.

## Not open to extensions

Secrets, hooks, tracing, the HTTP server and its token, the safety switches, connecting agents, and exporting or importing profiles stay with you in the window. GritConnect's window never reaches the internet, so extensions cannot either.

## Agents

`extensions_list` lists the extensions with their state and commands; `extension_command` runs one command in the window, which must be open, with the same consent. On the command line: `./gritconnect cli extensions` and `./gritconnect cli extension <id> <command> [args as JSON]`.

## Making one

The API, with the document GritConnect returns and the commands it accepts, is `docs/EXTENSIONS.md` in the repository. GritPlugins's Run in App writes `extensions/gritconnect/dev.json` in Grit Studio's folder; set `GRITSTUDIO_ROOT` to try one in a folder of your own. In a browser, `npm run dev` in `frontend` (or the demo, `npx vite --config vite.demo.config.ts`) serves the same list and files through `gritconnect-cli`, so a development extension can be tried without the desktop app.
