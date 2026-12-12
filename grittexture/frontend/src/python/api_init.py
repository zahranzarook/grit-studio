"""GritTexture Python API, embedded in the editor: the same modules and validated tools as ./grittexture script, run inside the page.

Modules follow the usual texture-painter scripting layout: project, textureset, layerstack, baking, export, resource and display, plus event and ui, which only exist embedded.
Every call raises GritTextureError when the editor refuses it. tool() reaches any grittexture_* tool by name.
"""

import server as _server

__all__ = ["GritTextureError", "tool", "tools", "project", "textureset", "layerstack", "baking", "export", "resource", "display", "event", "ui"]


class GritTextureError(RuntimeError):
    pass


def tools() -> list[str]:
    """Names of every tool the API can call."""
    return _server.server.names()


def tool(tool_name: str, /, **args):
    """Call a grittexture_* tool (the prefix is optional). Returns its result as a dict, or PNG bytes for screenshots."""
    full = tool_name if tool_name.startswith("grittexture_") else f"grittexture_{tool_name}"
    clean = {k: v for k, v in args.items() if v is not None}
    try:
        return _server.server.call(full, clean)
    except Exception as error:
        raise GritTextureError(str(error)) from error


from . import baking, display, event, export, layerstack, project, resource, textureset, ui  # noqa: E402
