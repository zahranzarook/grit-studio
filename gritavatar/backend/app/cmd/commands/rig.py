from app.cmd.registry import Param, command
from app.rig import service

PATH_MAX = 4096
MOUTH_SHEET = Param("mouth_sheet", "string", "Optional: the full path of a drawn mouth sheet, a PNG of nine mouths three by three on white (closed neutral, happy, sad; half open neutral, happy, sad; ee, oh, ah), which gives the rig its mouths and visemes.", False, PATH_MAX)
CLOSED_EYES = Param("closed_eyes", "string", "Optional: the full path of the whole drawing with both eyes closed, registered to it pixel for pixel, which gives the rig its blink.", False, PATH_MAX)


@command(
    "rig.preview_gritphoto",
    "Preview a GritPhoto Document",
    "Read a GritPhoto document (.fvd) without rigging it: the part layers the rigger will use, with their places, the layers it leaves out and why, the problems that would stop a rig, and what it does not use (masks, opacity, blend modes, styles).",
    params=(Param("path", "string", "The full path of the .fvd file.", True, PATH_MAX),),
    read_only=True,
    own_state=True,
)
def preview_gritphoto(_doc, path: str) -> dict:
    return service.preview_gritphoto(path)


@command(
    "rig.gritphoto",
    "Rig a GritPhoto Document",
    "Rig a character from a GritPhoto document (.fvd), the default way in: one layer per moving part, named as the rigger reads them. The new character opens unsaved, in place of the open one.",
    params=(
        Param("path", "string", "The full path of the .fvd file.", True, PATH_MAX),
        Param("drawing", "string", "Optional: the full path of the whole character as one flat PNG (the rigger's src_img), which helps it place parts hidden behind others.", False, PATH_MAX),
        MOUTH_SHEET,
        CLOSED_EYES,
    ),
    own_state=True,
)
def rig_gritphoto(_doc, path: str, drawing: str | None = None, mouth_sheet: str | None = None, closed_eyes: str | None = None) -> dict:
    return service.rig_gritphoto(path, drawing, mouth_sheet, closed_eyes)


@command(
    "rig.psd",
    "Rig a Layered PSD",
    "Rig a character from a layered PSD, a way in after GritPhoto: one layer per moving part, named as the rigger reads them. The new character opens unsaved, in place of the open one.",
    params=(Param("path", "string", "The full path of the .psd file.", True, PATH_MAX), MOUTH_SHEET, CLOSED_EYES),
    own_state=True,
)
def rig_psd(_doc, path: str, mouth_sheet: str | None = None, closed_eyes: str | None = None) -> dict:
    return service.rig_psd(path, mouth_sheet, closed_eyes)


@command(
    "rig.folder",
    "Rig a Layer Folder",
    "Rig a character from a folder of part pictures with an info.json (the layer folder some layer-separation tools write), a way in after GritPhoto. The new character opens unsaved, in place of the open one.",
    params=(Param("path", "string", "The full path of the folder.", True, PATH_MAX), MOUTH_SHEET, CLOSED_EYES),
    own_state=True,
)
def rig_folder(_doc, path: str, mouth_sheet: str | None = None, closed_eyes: str | None = None) -> dict:
    return service.rig_folder(path, mouth_sheet, closed_eyes)


@command(
    "rig.again",
    "Rig Again from the Source",
    "Rig the open character again from the GritPhoto document (or the PSD or layer folder) it was rigged from, after the person changed it there. Edits made here since are not kept.",
    own_state=True,
)
def rig_again(_doc) -> dict:
    return service.rig_again()


@command(
    "rig.open_in_gritphoto",
    "Open in GritPhoto",
    "Open the GritPhoto document the open character was rigged from, in GritPhoto (the program this computer opens .fvd files with), to change its parts; then rig again. With a part, it also names the layer to change.",
    params=(Param("node", "string", "Optional: the part to change, as character.tree lists it.", False, 200),),
    own_state=True,
)
def open_in_gritphoto(_doc, node: str | None = None) -> dict:
    return service.open_in_gritphoto(node)
