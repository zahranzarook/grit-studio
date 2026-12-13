"""GritRender Link: keep a GritRender scene in step with Blender through GritRender's local scripting channel."""

bl_info = {
    "name": "GritRender Link",
    "author": "GRIT Technologies",
    "version": (0, 13, 0),
    "blender": (4, 2, 0),
    "location": "3D Viewport > Sidebar > GritRender",
    "description": "Send meshes, placement, first materials and the camera to GritRender running on this computer",
    "doc_url": "https://github.com/zahranzarook/grit-studio/tree/main/gritrender/integrations/blender",
    "category": "Import-Export",
}


def register():
    from . import blender

    blender.register()


def unregister():
    from . import blender

    blender.unregister()
