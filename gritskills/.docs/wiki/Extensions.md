# Extensions

gritskills 0.9.0 hosts extensions under the Grit Extension Contract, API 1. An extension is a small web page with a manifest; Grit Studio installs it, GritPlugins runs it from a folder while you make it, and gritskills loads it in a sandbox.

## Using one

- **Extensions** in the header opens the menu: one item per command an extension adds (`Name: Title`), then Extensions Panel, Reload Extensions and Manage in Grit Studio.
- **Extensions Panel** shows every extension Grit Studio or GritPlugins listed for gritskills: its name, version, source (Catalogue, File or Development), the permissions it asks for, and its state. Ready runs; Needs Permission asks you first; Refused says why (made for another app, a newer API, a newer gritskills, a broken manifest). Open shows its panel. A development extension shows its folder.
- **Panels** open in the detail pane, titled with the extension's name, and stay alive while you look at something else; Close ends them. Dialog panels open over the window.
- **Permissions**: the first time a version runs, gritskills lists what it asks for (read and change the open document, open files you choose, save files where you choose) and you choose Allow or Not Now. Forget permission on its row makes it ask again.
- **Undo**: when an extension changes your copies or your own skills, the status line names the change with an Undo button. One step is kept.

Released skills are never changed by an extension: it writes only your edited copies and your own skills, as the window does.

## Where they come from

Grit Studio's folder (`GRITSTUDIO_ROOT`, or the platform's Grit Studio data folder) holds `extensions/gritskills/enabled.json` (installed) and `extensions/gritskills/dev.json` (GritPlugins's Run in App). gritskills reads both at start, every 2 s while its window has focus, and on Reload Extensions; a change updates only the rows that changed.

## For agents

```sh
./gritskills cli extensions list
./gritskills cli extensions command <id> <command> ['{"key":"value"}']
```

The command runs in the open window with the same consent as the menu.

## For extension authors

The document snapshot, the commands, the events and the testing recipe are in `docs/EXTENSIONS.md` in the repository.
