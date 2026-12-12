import os
import secrets
import tempfile
from pathlib import Path

import pytest

_SESSION = Path(tempfile.mkdtemp(prefix="gritrig-tests-"))
os.environ["GRITRIG_DATA_DIR"] = str(_SESSION / "data")
os.environ["GRITRIG_DIST"] = str(_SESSION / "no-dist")
os.environ["GRITSCULPT_GOF"] = str(_SESSION / "gof-in")
os.environ["FRG_WINDOW_TOKEN"] = secrets.token_hex(24)
os.environ["PYTHON_KEYRING_BACKEND"] = "keyring.backends.null.Keyring"
for _name in (
    "GRITRIG_PORT",
    "GRITRIG_FRONTEND_PORT",
    "GRITRIG_CORS_ORIGINS",
    "GRITRIG_DESKTOP",
    "GRITRIG_CLIPS",
    "GRITRIG_ACCESS_LOG",
    "GRITRIG_AUDIO2FACE_SDK",
    "GRITRIG_PARENT_PID",
    "GRITRIG_CLOUD_KEY",
    "GRITRIG_LOCAL_ONLY",
    "GRITRIG_CLOUD_BASE_TRIPO",
    "GRITRIG_CLOUD_BASE_MESHY",
    "GRITRIG_CLOUD_BASE_ANYTHING_WORLD",
    "GRITRIG_AGENT_DIR",
    "GRITRIG_CLAUDE_BIN",
    "GRITRIG_CODEX_BIN",
    "GRITRIG_CURSOR_BIN",
    "GRITRIG_ANTIGRAVITY_BIN",
    "GRITGEN_SERVICE",
    "GRITGEN_PORT",
    "GRITTAILOR_SERVICE",
    "GRITTAILOR_PORT",
    "GRITTEXTURE_SERVICE",
    "GRITTEXTURE_PORT",
):
    os.environ.pop(_name, None)

LOOPBACK = "http://127.0.0.1:8370"


@pytest.fixture
def data_dir(tmp_path, monkeypatch) -> Path:
    path = tmp_path / "data"
    monkeypatch.setenv("GRITRIG_DATA_DIR", str(path))
    monkeypatch.setenv("GRITSCULPT_GOF", str(tmp_path / "gof-in"))
    path.mkdir(parents=True, exist_ok=True)
    return path


@pytest.fixture
def window_headers() -> dict:
    from app.core import config, window_guard

    return {window_guard.WINDOW_HEADER: config.window_token()}


@pytest.fixture
def client(data_dir, window_headers):
    from fastapi.testclient import TestClient

    from app.main import app

    return TestClient(app, base_url=LOOPBACK, headers=window_headers)


@pytest.fixture
def anon_client(data_dir):
    from fastapi.testclient import TestClient

    from app.main import app

    return TestClient(app, base_url=LOOPBACK)
