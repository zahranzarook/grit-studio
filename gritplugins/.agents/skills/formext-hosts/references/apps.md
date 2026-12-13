# The twelve host apps

Source: `docs/apps/[app].md` and `contract/CONTRACT.md`. The page of each app is the authority; this table is the map. "Read" is `document.read {what}`. "Change" is `document.apply` ops or `app.run` commands. Every app lists its commands with `app.commands`.

| App | Host skill to load | Read (`what`) | Change (commands, examples) | Where it appears |
| --- | --- | --- | --- | --- |
| gritphoto | `gritphoto-driving` | document, layers, selection, history, image, file | catalogue commands of the palette, and `tool:[name]` window tools | Extensions menu after Plugins; panel in the dock; palette group Extensions |
| gritcut | `gritcut-mcp` | project, timeline, selection, media, markers, full | marker.add, clip.add, text.add, captions.add and the rest of the edit commands | Extensions menu after View; Extensions tab of the left pane; no palette; tools gritcut_extensions_list and gritcut_extension_command |
| gritaudio | `gritaudio-harness` | session, selection, markers, media, transport | add-marker, add-region, set-loop, add-track, set-track-gain, move-clip, split-clip, set-clip-fades, set-tempo and more; positions in samples and seconds, levels in dB | Extensions menu between Transport and Settings; Extensions panel under More; palette (Cmd or Ctrl K) |
| gritpdf | `gritpdf-harness` | summary, text, fields, comments, selection, file | command, page_numbers, header_footer, watermark, annotate, fill, form, organize, crop, redact, metadata, compress, sanitize, ocr | Extensions menu between Tools and Window; last tab Extensions; Mod+K |
| gritslides | `gritslides-harness` | deck, slide, slide with id or number, selection, json | apply-ops (set, ins, del, move on the deck JSON), new-slide, duplicate-slide, set-font, align and distribute commands | Extensions menu between Present and Help; right side pane; Shift+Mod+P |
| gritraw | `gritraw-driving` | summary, selection, photo, catalog | photo.addKeywords, photo.rate, photo.flag, photo.label, collection.create, develop.set, develop.auto, preset.apply, library.select | Extensions menu between Window and Help; right column in every module |
| GritSpace | none (API page, then `source`) | all, blocks, markdown, selection, outline, page, file | doc.insertMarkdown, doc.replaceBlock, doc.setBlockText, doc.replaceText, doc.markText, page.new, page.newDatabase, page.find | Extensions item in the sidebar foot; Mod+Shift+P; right-side pane |
| gritencode | `gritencode-harness` | queue, selection, watch, presets, formats, history | queue.addSource, queue.setPreset, queue.setSettings, queue.start, encode.estimate, encode.verify, preset.create, captions.convert, watch.add | Extensions menu between Effects and Window; right dock group; Cmd or Ctrl K |
| gritfx | `gritfx-harness` | summary, project, comp, layers, selection, file | comp.new, layer.newSolid, layer.newText, layer.setTransform, prop.set, prop.addKey, effect.apply, keys.easyEase, time.set | Extensions menu between Window and Help; right panel group; Cmd+K |
| gritconnect | `gritconnect-harness` | its own state (see the page) | set_for, set_expose, set_start, set_tool, tool_list, profile_save, profile_use, select_agent, refresh | Extensions button in the filter row; section under the filter row; no palette |
| gritdock | none (API page, then `source`) | all, apps, board, pinned, hidden, updates, view | board.add, group.create, stack.pin, app.hide, app.open, view.show, apps.rescan | Extensions submenu of the tray menu; sheet over the panel; dock panels become Widgets tiles |
| gritskills | none (API page, then `source`) | view, selection, library, skill, file, edits, own | choose, open-skill, open-file, filter, search, read-file, check, edit-start, edit-write, own-new | Extensions button in the header; detail pane; no palette |

## Identity, licence, skill and GritConnect reach

Second table, same order, plus Grit Studio (which installs the apps and is not itself a host). Repositories are `zahranzarook/grit-studio`. The licence is the source repository's. "Reach" says whether GritConnect can drive the app through the app's own MCP server.

| Product id | App | For | Repository | Licence | Skill that teaches driving it | GritConnect reach |
| --- | --- | --- | --- | --- | --- | --- |
| gritphoto | GritPhoto | layered image editing | `gritphoto` | Apache-2.0 | `gritphoto-driving` | yes |
| gritcut | GritCut | local multi-track video editing | `gritcut` | Apache-2.0 | `gritcut-mcp` | yes |
| gritaudio | GritAudio | audio editing and music, multitrack | `gritaudio` | Apache-2.0 | `gritaudio-harness` | yes |
| gritpdf | GritPDF | PDF editing, redaction, OCR, signing, forms | `gritpdf` | Apache-2.0 | `gritpdf-harness` | yes |
| gritslides | GritSlides | presentations | `gritslides` | Apache-2.0 | `gritslides-harness` | yes |
| gritraw | GritRaw | photo library and raw developer | `gritraw` | Apache-2.0 | `gritraw-driving` | yes |
| formmd | GritSpace | workspace of documents and databases | `GritSpace` | Apache-2.0 | none: read its API page and source | yes |
| gritencode | GritEncode | media encoding queue | `gritencode` | Apache-2.0 | `gritencode-harness` | yes |
| gritfx | GritFX | motion graphics and VFX compositing | `gritfx` | Apache-2.0 | `gritfx-harness` | yes |
| gritconnect | GritConnect | agent gateway to the family | `GritConnect` | GPL-3.0 | `gritconnect-harness` | it is the hub itself |
| gritdock | GritDock | launcher for every Grit app | `gritdock` | Apache-2.0 | none: read its API page and source | no (no MCP server) |
| gritskills | GritSkills | the apps' released agent skills | `gritskills` | GPL-3.0 | none: read its API page and source | no (no MCP server) |
| gritstudio | Grit Studio | installs, updates and rolls back the apps | `gritstudio` | GPL-3.0 | `gritstudio-harness` | not checked; it has its own MCP server (`gritstudio mcp`), so use `gritstudio-harness` |

GritSpace has `contextual-compression` in its repository, but that skill is about context packing, not driving the app. The source of a GPL app may be read to learn its API; copying its code into an extension puts the extension under the GPL.

## Agents and tools per app

Each app exposes `extensions_list` and `extension_command {id, command, args}` as MCP tools (gritcut and gritaudio prefix them with the app name). Command line: `./gritslides cli extensions`, `./gritencode extensions`, `./gritraw cli extensions.list`, `./gritfx extensions`, `gritconnect cli extensions`, `./gritphoto cli extensions list`. Grit Studio's folder and `dev.json` are the same for all twelve: `extensions/[product]/dev.json`.

## Which host skill answers which question

- How the app models its document, which commands exist, how to drive it: the host skill in the table.
- Which permission an extension needs, the manifest and the sandbox: `formext-harness/sub-skills/writing-extensions`.
- Installing and updating the apps themselves: `gritstudio-harness`.
- Reaching every installed app's tools with one entry: `gritconnect-harness`.
