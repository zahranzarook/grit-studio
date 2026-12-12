# Grit Studio

gritencode is the family's delivery end. It finds the other apps running on the same computer (their engines on 8040, 8250, 8060 and 8190, or their discovery records) and treats their work as sources.

| App | Source | How it arrives |
| --- | --- | --- |
| gritcut | a project | gritcut renders it through its own renderer at full quality, then gritencode encodes the result |
| gritfx | a composition | Live Link: frames and audio are pulled from gritfx's renderer, nothing is rendered in gritfx first; a `.fvxlink` file queues the same way |
| gritaudio | a session | gritaudio mixes it down, then gritencode encodes the mix |
| gritphoto | an image | the flattened image, as a still or the frames of a sequence |

The Family panel lists what each running app offers, each with a Queue button; agents use `family {action: add}`. A family output shows Preparing while the app produces the media, and re-encoding it pulls again, so changes made in the app show up.

An app does not have to be open. When gritencode needs one that is not running, it starts that app's engine headless (its `gritcut-engine`, `gritfx-engine` and so on, from the installed app or the PATH, or `GRITCUT_ENGINE` and its siblings), renders through it, and stops it when gritencode quits, the way Media Encoder starts a headless Premiere.

Receive Exports on gritcut's row (or `family {action: linkGritCut, preset}`) registers gritencode with gritcut's signed webhooks: every export finished in gritcut arrives in the queue and encodes with that preset while the editor keeps working. gritencode checks gritcut's signature and the file's SHA-256 before it queues anything. Stop Receiving removes the webhook from gritcut.

Finished files go back the other way: Send to gritcut or Send to gritfx (a finished output's menu in the Queue) imports them into the running app, and a publish destination of type family does it automatically after an encode. Grit Studio presets are the formats each app imports best.
