# Extensions

Extensions add features to gritraw without changing gritraw: a small web page that runs in a sandboxed frame and works on the catalog through gritraw's own commands. They follow the Grit Extension Contract (API 1), the same in every Grit app. They are not the same thing as [Publish Plug-ins](Publish-Plug-ins), which are Python inside the engine.

## Getting extensions

- **Grit Studio** installs extensions from the catalogue or from a `.formpkg` file and turns them on for gritraw. Extensions, Manage in Grit Studio opens it on gritraw's page.
- **GritPlugins** makes extensions; its Run in App loads the folder you are working on into gritraw straight away (source Development).

gritraw notices a change within two seconds while its window has focus. Extensions, Reload Extensions reads everything again at once.

## In the window

- **Extensions menu** (between Window and Help): each command an extension adds, as `Name: Title`, then Extensions Panel, Reload Extensions and Manage in Grit Studio.
- **Extensions panel**: opens in the right column of every module, over that module's panels; the close button or Extensions Panel again brings them back. Each row shows the name, version, where it came from (Catalogue, File or Development), what it may do (permission chips) and its state: Ready, Needs Permission, or Refused with the reason (made for another app, needs a newer gritraw, a broken manifest). Open shows the extension's panel; a development extension shows its folder.
- **Extension panels** open under the list, titled with the extension's name, or as a dialog when the extension asks for one.

## Permissions

The first time a version of an extension runs, gritraw asks, listing what it wants: read and change the open document (the catalog, the selection), open files you choose, save files where you choose. Allow is remembered for that version; a new version that asks for more asks again. Not Now refuses this time only. Extensions cannot delete files, switch catalogs, use the terminal or reach the internet through gritraw, and every change one makes is a single step in Edit, Undo.

## Agents

With the gritraw MCP server, `extensions_list` lists the extensions and their commands and `extension_command` runs one in the window, with the same permission prompt. From a terminal: `./gritraw cli extensions.list` and `./gritraw cli extensions.run id=<id> command=<command>`. The window has to be open.

## Making one

The API page is `docs/EXTENSIONS.md` in the repository: what `document.read` returns, the commands `document.apply` takes, the events gritraw sends and how to run a folder in development.
