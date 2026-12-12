def hf_hub_download(*args, **kwargs):
    raise RuntimeError("GritDepth downloads models itself, pinned; give MoGe a local checkpoint.")
