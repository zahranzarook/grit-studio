---
name: rigging
description: "Rigging a GritAvatar character through the cmd_rig tools: from a GritPhoto document first, from a layered PSD or a layer folder after it; previewing, fixing problems in GritPhoto, rigging again, and keeping the result."
---

# Rigging

A character is made layer by layer in GritPhoto, one layer for each part that moves, named the way the rigger reads names (face, front hair, back hair, neck, eyewhite-l, irides-r, eyebrow-l, mouth, and so on). GritAvatar rigs it: meshes, turns, blinks and hair. The GritPhoto document is the default way in; a layered PSD or a folder of part pictures is accepted after it, when the person has one.

## Order of operations

1. `cmd_rig_preview_gritphoto` with `{path}` (read): the part layers that will be used, with their places; what is left out (hidden layers, layers without pixels); `problems` that would stop the rig; `notes` on settings the rigger does not use (masks, opacity, blend modes, layer styles).
2. If there are problems, tell the person which layers and why, in their words; they fix them in GritPhoto and save. Do not try to repair a GritPhoto document yourself.
3. `cmd_rig_gritphoto` with `{path}`: rigs and opens the character, unsaved, in place of the open one. Ask first if the open character has unsaved edits.
4. Look at it: `cmd_character_summary`, `cmd_character_check`. The person sees it on the Stage at once.
5. Keep it: `cmd_project_save` with a `.fav` path (`sub-skills/projects/SUB-SKILL.md`). The project remembers the GritPhoto document it came from.
6. To change a part: `cmd_rig_open_in_gritphoto` opens the document in GritPhoto for the person; with `{node}` it also names the layer that part comes from (a part the rigger made itself is refused, with the reason). After they save, `cmd_rig_again` rebuilds from it. Edits made here since the last rig are not kept; say so before rigging again.

The artist's own mouths and blink: pass `mouth_sheet` (a PNG of nine mouths, three by three on white) and `closed_eyes` (the whole drawing with both eyes shut) to `cmd_rig_gritphoto`, `cmd_rig_psd` or `cmd_rig_folder`. They are kept with the source and used again by `cmd_rig_again`. How to draw them, and how to lay out the layers, is the `gritavatar-rigging` pack.

Only when the person has a PSD or a layer folder instead: `cmd_rig_psd` or `cmd_rig_folder` with `{path}`. Offer GritPhoto first whenever the person is choosing.

## Approval

Previewing never asks. Rigging, rigging again and opening in GritPhoto change what the person sees or start a program, so from outside the window each waits for the person to allow it.

## Traps

- One rig at a time; a second is refused while one runs. Rigging takes seconds.
- A rotated or flipped layer, an adjustment, shape or fill layer, two layers with one name, or a picture whose size does not match its layer stops the rig; the sentence names the layer.
- A rigged character comes with its standard controls mapped (about two dozen, such as head_yaw and eye_left_open) and its head and full_body zones marked; pose it by control (`sub-skills/posing/SUB-SKILL.md`).
