import json
import os
import shutil
import threading
import urllib.error
import urllib.request
from pathlib import Path

from app import __version__
from app.doc import events

DEFAULT_PORT = 8190
PROBE_TIMEOUT = 1.5
CALL_TIMEOUT = 300.0
PROTOCOL = "2025-11-25"
_OPENER = urllib.request.build_opener(urllib.request.ProxyHandler({}))


class Unreachable(RuntimeError):
    pass


def url() -> str:
    given = os.environ.get("GRITPHOTO_URL", "").strip().rstrip("/")
    return given or "http://127.0.0.1:%d" % DEFAULT_PORT


def handoff() -> Path:
    from app.core import config

    return config.data_dir() / "handoff" / "gritphoto"


def find() -> dict:
    try:
        with _OPENER.open(url() + "/api/mcp/status", timeout=PROBE_TIMEOUT) as reply:
            status = json.loads(reply.read().decode("utf-8"))
    except (urllib.error.URLError, OSError, ValueError):
        return {"running": False, "url": url(), "folder": str(handoff())}
    return {"running": True, "url": url(), "live": bool(status.get("live")), "allowed": bool(status.get("allowed")), "folder": str(handoff())}


def _post(body: dict, session: str | None, timeout: float) -> tuple[dict, str | None]:
    headers = {"Content-Type": "application/json", "Accept": "application/json", "MCP-Protocol-Version": PROTOCOL}
    if session:
        headers["Mcp-Session-Id"] = session
    request = urllib.request.Request(url() + "/mcp", data=json.dumps(body).encode("utf-8"), method="POST", headers=headers)
    try:
        with _OPENER.open(request, timeout=timeout) as reply:
            return json.loads(reply.read().decode("utf-8") or "{}"), reply.headers.get("Mcp-Session-Id") or session
    except urllib.error.HTTPError as error:
        raise Unreachable("GritPhoto refused the request (%d): %s" % (error.code, error.read().decode("utf-8", "replace")[:300]))
    except (urllib.error.URLError, OSError, ValueError) as error:
        raise Unreachable("GritPhoto did not answer at %s: %s" % (url(), error))


def open_in_gritphoto(path: str, into: str) -> dict:
    hello, session = _post({"jsonrpc": "2.0", "id": 1, "method": "initialize", "params": {"protocolVersion": PROTOCOL, "capabilities": {}, "clientInfo": {"name": "gritdepth", "version": __version__}}}, None, PROBE_TIMEOUT * 4)
    if "error" in hello:
        raise Unreachable("GritPhoto would not start a session: %s" % hello["error"].get("message"))
    answer, _ = _post({"jsonrpc": "2.0", "id": 2, "method": "tools/call", "params": {"name": "open_file", "arguments": {"path": path, "into": into}}}, session, CALL_TIMEOUT)
    if "error" in answer:
        raise Unreachable(answer["error"].get("message") or "GritPhoto refused it.")
    result = answer.get("result") or {}
    text = " ".join(c.get("text", "") for c in result.get("content", []) if isinstance(c, dict)).strip()
    if result.get("isError"):
        raise Unreachable(text or "GritPhoto could not open it.")
    return {"text": text[:500]}


def stage(source: str, name: str) -> Path:
    folder = handoff()
    folder.mkdir(parents=True, exist_ok=True)
    target = folder / name
    temp = target.with_name(name + ".part")
    shutil.copyfile(source, temp)
    os.replace(temp, target)
    return target


def send(source: str, name: str, label: str, into: str = "layer", live: bool = True) -> dict:
    staged = stage(source, name)
    found = find()
    if not live or not found["running"]:
        note = "GritPhoto is not running; the file waits in GritDepth's hand-off folder: open it in GritPhoto, or place it as a layer." if not found["running"] else "Written to GritDepth's hand-off folder."
        return {"app": "gritphoto", "status": "written", "file": str(staged), "note": note, **found}
    if not found.get("allowed"):
        return {"app": "gritphoto", "status": "written", "file": str(staged), "note": "GritPhoto is running but does not allow outside agents, so it cannot be asked to open the file; turn on Allow outside agents in GritPhoto (Preferences, Plugins), or open the file there by hand.", **found}

    def work() -> None:
        try:
            result = open_in_gritphoto(str(staged), into)
            events.publish({"type": "bridge", "app": "gritphoto", "status": "sent", "label": label, "files": 1, "result": result})
        except Unreachable as exc:
            events.publish({"type": "bridge", "app": "gritphoto", "status": "failed", "label": label, "error": str(exc)})

    threading.Thread(target=work, name="gritphoto-send", daemon=True).start()
    events.publish({"type": "bridge", "app": "gritphoto", "status": "asking", "label": label, "files": 1})
    return {"app": "gritphoto", "status": "asking", "file": str(staged), "note": "GritPhoto asks the person to allow it; the outcome arrives as a bridge event.", **found}
