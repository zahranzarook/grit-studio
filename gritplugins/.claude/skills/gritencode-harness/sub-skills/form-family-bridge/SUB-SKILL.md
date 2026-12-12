---
name: form-family-bridge
description: gritencode's bridge to the rest of Grit Studio. Use when the media to encode lives in gritcut (an edit), gritfx (a composition, over Live Link), gritaudio (an audio session) or gritphoto (an image); when a gritfx .fvxlink file is dropped; when every gritcut export should arrive in the queue on its own; when finished files should go back into gritcut or gritfx; or when deciding which family app a file came from and where it should go next.
---

# form-family-bridge

gritencode is the family's delivery end. The other apps make the media; gritencode turns it into files for a destination. Each app is reached on this computer through its own local engine. The app does not have to be open: when gritencode needs one that is not running, it starts that app's engine headless (from the installed app, the PATH, or `GRITCUT_ENGINE` and its siblings), and stops it when gritencode quits. `discover` shows `canStart` for apps it could start.

| App | What it gives | How it arrives | Default port |
| --- | --- | --- | --- |
| gritcut (video editor) | projects (sequences) | gritcut renders the project through its own renderer at full quality, then gritencode encodes the result | 8040 |
| gritfx (motion graphics) | compositions | Live Link: frames are pulled straight from gritfx's renderer with the comp's audio; nothing is rendered in gritfx first | 8250 |
| gritaudio (audio) | sessions | gritaudio mixes the session down, then gritencode encodes the mix | 8060 |
| gritphoto (images) | projects | the flattened image, as a still or the frames of a sequence | 8190 |

## The loop

1. `family {action: discover}`: which apps are running, where, and their versions. An app that is neither running nor installed cannot be reached; ask the person to install or open it.
2. `family {action: sources, app}`: its projects, compositions, sessions or images, with ids, names, durations and sizes.
3. `family {action: add, app, id (or name), preset, settings?, folder?, in?, out?, start?}` queues it. `in` and `out` are seconds in the app's own timeline. The output shows `preparing` while the app produces the media (a gritcut render, a gritfx frame pull, a gritaudio mixdown), then `encoding`.
4. `wait` and `verify` as for any output.

A gritfx `.fvxlink` file (a Live Link descriptor saved from gritfx) queues with `family {action: addLink, path}`.

## Receiving gritcut exports

`family {action: linkGritCut, preset, folder?, start?}` registers gritencode with gritcut's signed webhooks: every export finished in gritcut then arrives in the queue and encodes with `preset` while the editor keeps working (Media Encoder's Send to Media Encoder). gritencode checks gritcut's HMAC signature and the file's SHA-256 before it queues anything. `family {action: links}` shows the link and when it was made; `unlinkGritCut` removes the webhook from gritcut. Turn it on only when the person asks, since every later export will encode.

## Sending files back

`family {action: send, app: gritcut|gritfx, files, project?}` imports finished files into a running gritcut (its media pool, or the named project) or gritfx (its project panel). Use it when the person's next step is in that app: proxies back to gritcut, a rendered plate back to gritfx. gritaudio and gritphoto do not take files this way. A publish destination of type `family` does the same automatically after an encode (see `publish`).

## Which app the media came from

- An item added through `family` carries its app in `queue {action: list}`; re-encoding it re-pulls from the app, so changes made there since show up.
- A plain file may still have come from a family app: gritcut renders, gritfx renders and gritaudio bounces land in those apps' render folders. When the person says "the edit", "the comp" or "the mix", prefer `family {action: sources}` over a file on disk, because the file may be stale.
- Grit Studio presets (`system/family-gritcut-mezzanine`, `system/family-gritaudio-audio`, `system/family-gritphoto-stills`) are the formats each app imports best; use them when the file goes back into the family.

## When it fails

- `gritcut's export failed: ...` or `gritaudio did not return the session`: the app's own error; tell the person and suggest checking the project there.
- An app that stops answering mid-pull fails the output; `queue {action: resetStatus, refs}` retries after the app is back.
- Stopping the output also stops the app's render or the frame pull.
