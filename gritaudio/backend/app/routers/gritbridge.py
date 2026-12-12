"""ComfyUI through the GritBridge pack, for the session's picture (services/gritbridge.py): the address, what the pack
answers, its workflows with whether each is ready and whether the picture alone can fill it, and runs the window polls."""

from fastapi import APIRouter, Body, HTTPException

from ..services import gritbridge

router = APIRouter()


def _fail(err: gritbridge.BridgeError) -> HTTPException:
    return HTTPException(err.status, str(err))


@router.get("/gritbridge")
def get_settings() -> dict:
    return gritbridge.settings()


@router.put("/gritbridge")
def put_settings(body: dict = Body(...)) -> dict:
    try:
        return gritbridge.save(str(body.get("base") or ""))
    except gritbridge.BridgeError as err:
        raise _fail(err) from err


@router.get("/gritbridge/handshake")
def get_handshake() -> dict:
    return gritbridge.handshake()


@router.get("/gritbridge/workflows")
def get_workflows() -> dict:
    try:
        return {"workflows": gritbridge.workflows()}
    except gritbridge.BridgeError as err:
        raise _fail(err) from err


@router.post("/gritbridge/runs", status_code=202)
def post_run(body: dict = Body(...)) -> dict:
    workflow, picture_id = str(body.get("workflow") or ""), str(body.get("picture") or "")
    slots = body.get("slots") if isinstance(body.get("slots"), dict) else {}
    try:
        at = float(body.get("at") or 0)
    except (TypeError, ValueError):
        raise HTTPException(422, "at is the time in the picture, in seconds") from None
    if not workflow or not picture_id:
        raise HTTPException(422, "send the workflow and the session's picture id")
    try:
        return gritbridge.start(workflow, picture_id, at, slots, body.get("reuse", True) is not False)
    except gritbridge.BridgeError as err:
        raise _fail(err) from err


@router.get("/gritbridge/runs/{run_id}")
def get_run(run_id: str) -> dict:
    try:
        return gritbridge.status(run_id)
    except gritbridge.BridgeError as err:
        raise _fail(err) from err


@router.post("/gritbridge/runs/{run_id}/cancel")
def cancel_run(run_id: str) -> dict:
    try:
        return gritbridge.cancel(run_id)
    except gritbridge.BridgeError as err:
        raise _fail(err) from err
