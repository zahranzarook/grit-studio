import os
import sys
import tempfile
from pathlib import Path

import pytest

BACKEND = Path(__file__).resolve().parents[1]
REPO = BACKEND.parent
if str(BACKEND) not in sys.path:
    sys.path.insert(0, str(BACKEND))

ISOLATED = ("GRITRENDER_HOME", "GRITRENDER_DATA", "GRITRENDER_PROJECTS", "GRITRENDER_HEADLESS", "FSH_HEADLESS", "GRITRENDER_AGENT_PATHS",
            "FSH_AGENT_PATHS", "GRITRENDER_SERVICE", "FSH_SERVICE", "GRITRENDER_PORT", "FSH_PORT")


@pytest.fixture
def scratch(tmp_path, monkeypatch):
    for name in ISOLATED:
        monkeypatch.delenv(name, raising=False)
    home, data, projects, temp = tmp_path / "home", tmp_path / "data", tmp_path / "projects", tmp_path / "temp"
    for folder in (home, data, projects, temp):
        folder.mkdir()
    monkeypatch.setattr(tempfile, "tempdir", str(temp))
    monkeypatch.setenv("GRITRENDER_HOME", str(home))
    monkeypatch.setenv("GRITRENDER_DATA", str(data))
    monkeypatch.setenv("GRITRENDER_PROJECTS", str(projects))
    return {"root": tmp_path, "home": home, "data": data, "projects": projects, "temp": temp}


def engine_program() -> Path | None:
    chosen = os.environ.get("GRITRENDER_ENGINE", "").strip()
    if chosen:
        return Path(chosen) if Path(chosen).is_file() else None
    name = "gritrender-engine" + (".exe" if os.name == "nt" else "")
    for kind in ("release", "debug"):
        found = REPO / "native" / "target" / kind / name
        if found.is_file():
            return found
    return None
