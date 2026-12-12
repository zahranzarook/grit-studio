# GritRig GoF for Unity

An editor script that imports what GritRig sends to Unity with GoF.

## Install

Copy `Editor/GritRigGoF.cs` into an `Editor` folder of the Unity project (`Assets/Editor` works). Unity compiles it and it starts watching.

## Use

In GritRig, send to Unity (File > Send to... > Unity). GritRig writes an FBX through the Unity Humanoid export profile into `GritRig/GoF` (or `<data dir>/GoF`) and records it in `gof.json` with `skin`, `joints` and `profile`. Within a second the FBX is copied into `Assets/GoF` and imported with its skeleton and skin; sending again re-imports it. The Tools > GritRig menu has Import from GoF, Watch GoF and Set GoF Folder; the folder is the one set there, then `GRITRIG_GOF`, then `GritRig/GoF` in the home folder.

## Send edits back

Copy `Editor/GritRigReturn.cs` beside `GritRigGoF.cs`. Select the character (in the Hierarchy or the model in the Project window) and choose Tools > GritRig > Send Edits Back. The script writes a GLB of every SkinnedMeshRenderer under the selection (no package needed), a `.frgreturn` manifest and a `gof.json` entry into the `Return` folder of GritRig's GoF folder (GritRig's own `Return` folder when GritRig is running, found through `engine.json` in the data folder). The GLB carries the send-record id of the FBX GritRig sent, so GritRig matches it to the open document, reports what changed (weight rows by joint, joints, shapes) and applies it on request as one undo step.

What the writer does: X is mirrored (Unity is left handed), triangle winding is reversed, V is flipped, weights come from `Mesh.GetAllBoneWeights` as float32 in up to two sets, bind matrices come from `Mesh.bindposes`, each shape contributes its last frame (earlier frames are listed as in-betweens). If GritRig is running, the script hands the manifest over at once when Agent link is on, and GritRig finds it within a second anyway. If GritRig is closed, Tools > GritRig > Set GritRig App lets the script start it with the manifest.

## Status

Not run inside Unity: written against the Unity Scripting Reference (InitializeOnLoad, EditorApplication.update, EditorPrefs, JsonUtility.FromJson, Application.dataPath, AssetDatabase.ImportAsset, MenuItem, Menu.SetChecked, EditorUtility.OpenFolderPanel, Mesh.GetAllBoneWeights, Mesh.GetBonesPerVertex, Mesh.bindposes, Mesh.GetBlendShapeFrameVertices), modelled on gritsculpt's own receiver. Both scripts compile with Mono's `mcs` against stand-in UnityEngine types, and the return writer was run on stand-in data shaped like a Unity import of a GritRig FBX; neither has met a real Unity Editor, so how Unity's FBX import sets bind poses and bone names is the part still to be confirmed there.

After importing, check the bind pose, the scale and the up axis first.

## License

Apache-2.0.
