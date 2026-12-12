---
name: verification
description: Checks GritRecord work before it is reported. Use before telling the person a walkthrough is recorded, a recording is fixed, or a demo link is right.
---

# verification

Report only what a tool returned in this session.

| Claim | Check |
| --- | --- |
| The walkthrough is valid | the last `gritrecord_validate` returned `problems: []` |
| It is recorded | `gritrecord_record` returned an `id` and `failedSteps: []` |
| It is in the library | `gritrecord_list` shows the id |
| Chapter X is at m:ss | `gritrecord_get` chapter `startMs` |
| The code is linked | `gritrecord_get` anchors with `status: ok` and a `commit` |
| Open the demo here | the `player` link from `gritrecord_demos`, and GritRecord is running |

When a check fails, say which and what GritRecord answered, in its own words. A recording with failed steps is saved and usable, but say which steps failed.
