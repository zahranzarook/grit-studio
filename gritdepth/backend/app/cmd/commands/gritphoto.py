from app.cmd.registry import CommandError, Param, command

WHAT = ("depth", "colour", "normals", "mask", "picture")
INTO = ("layer", "document")


@command(
    "bridge.gritphoto_status",
    "GritPhoto Link Status",
    "Whether GritPhoto is running on this computer, whether it allows outside agents (needed for GritDepth to ask it to open a file), and GritDepth's hand-off folder for GritPhoto.",
    read_only=True,
)
def gritphoto_status(doc) -> dict:
    from app.bridges import gritphoto

    return gritphoto.find()


@command(
    "bridge.send_gritphoto",
    "Send to GritPhoto",
    "Hand a depth map, its colour version, its normal map, a mask's matte or the original picture to GritPhoto as a layer of its open document (or as a new document). The file is written to GritDepth's hand-off folder for GritPhoto first; when GritPhoto runs and allows outside agents, GritDepth asks it to open the file there, which GritPhoto asks the person to allow, and the outcome arrives as a bridge event.",
    params=(
        Param("item", "string", "The item's id from project.list.", True, 20),
        Param("result", "string", "The picture result's id (model@size); for depth, colour and normals.", False, 80),
        Param("what", "string", "depth (the developed 16-bit map when there is one), colour, normals (made with depth.normals first), mask, or picture. Default depth.", False, 10),
        Param("mask", "string", "With what mask: the mask's id from project.list.", False, 20),
        Param("into", "string", "layer (into GritPhoto's open document) or document (a new one). Default layer.", False, 10),
        Param("live", "boolean", "Ask the running GritPhoto to open it. Off only writes the file. Default true.", False),
    ),
    asks=True,
)
def send_gritphoto(doc, item: str, result: str = "", what: str = "depth", mask: str = "", into: str = "layer", live: bool = True) -> dict:
    from pathlib import Path

    from app.bridges import gritphoto
    from app.cmd.commands.bridges import _picture_file
    from app.project.store import ProjectError, project

    if what not in WHAT:
        raise CommandError("what is %s, not %s." % (", ".join(WHAT), what))
    if into not in INTO:
        raise CommandError("into is layer or document, not %s." % into)
    try:
        store = project()
        entry = store.item(item)
        stem = Path(entry["name"]).stem or item
        if entry.get("frames"):
            raise ProjectError("GritPhoto edits pictures; %s is a video. Send one of its frames from GritFX, or export the depth sequence." % entry["name"])
        if what == "picture":
            source = str(store.source(item))
            name = "%s%s" % (stem, Path(source).suffix)
        elif what == "mask":
            if not mask.strip():
                raise ProjectError("Name the mask to send: mask is its id from project.list.")
            record = store.mask(item, mask.strip())
            source = record["files"]["alpha"]
            name = "%s_mask_%s.png" % (stem, mask.strip())
        else:
            found = next((r for r in store.snapshot()["results"].get(item, []) if r["id"] == result and not r.get("video")), None)
            if found is None:
                raise ProjectError("Item %s has no picture result %s." % (item, result))
            if what == "normals":
                made = found.get("normalMap") or {}
                if not made.get("file") or not Path(made["file"]).is_file():
                    raise ProjectError("%s has no normal map yet; make one with depth.normals, then send it." % result)
                source = made["file"]
            else:
                source = _picture_file(found, what)
            name = "%s_%s_%s%s" % (stem, result.replace("@", "-"), what, Path(source).suffix)
        return gritphoto.send(source, name, "%s %s" % (entry["name"], what), into, live)
    except (ProjectError, ValueError, OSError, KeyError) as exc:
        raise CommandError(str(exc))
