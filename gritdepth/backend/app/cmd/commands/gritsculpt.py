from app.cmd.adjust_params import PARAMS as ADJUST
from app.cmd.mask_params import PARAMS as MASK
from app.cmd.registry import CommandError, Param, command


@command(
    "bridge.gritsculpt_status",
    "GritSculpt GoF Status",
    "Where GritSculpt's GoF folder is (the shared hand-off folder its Blender, Unreal and GritTexture receivers watch), how it was found, whether GritSculpt is running, and what GritDepth has sent there.",
    read_only=True,
)
def gritsculpt_status(doc) -> dict:
    from app.bridges import gritsculpt

    return gritsculpt.status()


@command(
    "bridge.send_gritsculpt",
    "Send to GritSculpt",
    "Write a picture's depth result as a mesh into GritSculpt's GoF folder and list it in gof.json, so GritSculpt's receivers pick it up: Blender's GritSculpt add-on and Unreal for target blender or unreal, GritTexture for grittexture (handed over at once when GritSculpt and GritTexture run), any app as OBJ for any. A textured relief mesh with normals and the camera, in metres for a metric result.",
    params=(
        Param("item", "string", "The item's id from project.list.", True, 20),
        Param("result", "string", "The picture result's id (model@size).", True, 80),
        Param("target", "string", "blender, unreal, grittexture or any. Default blender.", False, 12),
        Param("decimate", "integer", "About this many triangles at most (0 keeps all). Default 200000.", False),
        Param("metric", "boolean", "Place a metric model's mesh in metres. Default true.", False),
        Param("step", "integer", "Take every n-th pixel, 1 to 16. Default 2.", False),
        Param("scale", "number", "Relief height for the nearest point, 0 to 2 picture heights. Default 0.3.", False),
        Param("folder", "string", "The GoF folder; empty finds it (GRITSCULPT_GOF, then the running GritSculpt, then GritSculpt/GoF in the home folder).", False, 1024),
        *ADJUST,
        *MASK,
    ),
    asks=True,
)
def send_gritsculpt(doc, item: str, result: str, target: str = "blender", decimate: int = 200_000, metric: bool = True, step: int = 2, scale: float = 0.3, folder: str = "", mask: str = "", mask_mode: str = "subject", fit: bool = False, **settings) -> dict:
    from app.bridges import gritsculpt
    from app.geometry import build, writers
    from app.project.store import ProjectError

    if target not in gritsculpt.TARGETS:
        raise CommandError("target is %s, not %s. Unity reads FBX, which GritDepth does not write; send Unity an OBJ with target any." % (", ".join(gritsculpt.TARGETS), target))
    fmt = gritsculpt.TARGETS[target]
    try:
        _, found = build.picture_result(item, result)
        options = build.Options(kind="mesh", step=step, scale=scale, metric=metric and found.get("unit") == "metres", decimate=decimate, mask=mask, mask_mode=mask_mode, fit=fit, settings=settings)
        made = build.make(item, result, options)
        where, source = gritsculpt.folder(folder)
        where.mkdir(parents=True, exist_ok=True)
        file = "gritdepth_%s.%s" % (gritsculpt._stem(made.name), fmt)
        path = writers.write(fmt, where / file, made.shape, made.texture if fmt == "glb" else None, made.cam, made.extras)
        entry = gritsculpt.entry_for(made.name, file, fmt, target, item, result, made.shape, made.extras["units"])
        manifest = gritsculpt.record(where, entry)
    except (ValueError, ProjectError, OSError) as exc:
        raise CommandError(str(exc))
    answer = {"folder": str(where), "found": source, "path": str(path), "manifest": str(manifest), "entry": entry}
    if target == "grittexture":
        answer["grittexture"] = gritsculpt.hand_to_grittexture(file)
    return answer
