import logging

from comfy_api.latest import ComfyExtension, io

from .gritbridge import VERSION
from .gritbridge.nodes import ALL_NODES

try:
    from .gritbridge.server import register as _register_server
    _register_server()
except Exception as exc:
    logging.exception("GritBridge: routes failed to register: %s", exc)


class GritBridgeExtension(ComfyExtension):
    async def get_node_list(self) -> list[type[io.ComfyNode]]:
        return list(ALL_NODES)


async def comfy_entrypoint() -> GritBridgeExtension:
    return GritBridgeExtension()


__all__ = ["comfy_entrypoint", "VERSION"]
