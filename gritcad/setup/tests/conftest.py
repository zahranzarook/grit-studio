import os
import shutil
import tempfile
from pathlib import Path

HOME_VARIABLES = ("HOME", "USERPROFILE", "LOCALAPPDATA", "APPDATA", "XDG_DATA_HOME", "XDG_CONFIG_HOME", "XDG_CACHE_HOME", "XDG_STATE_HOME", "GRITCAD_DATA_DIR", "GRITCAD_LIBRARY_DIR")


def _stand_in_home() -> tuple[Path, dict]:
    home = Path(tempfile.mkdtemp(prefix="gritcad-scripts-home-")).resolve()
    places = {"HOME": home, "USERPROFILE": home, "LOCALAPPDATA": home / "AppData" / "Local", "APPDATA": home / "AppData" / "Roaming",
              "XDG_DATA_HOME": home / ".local" / "share", "XDG_CONFIG_HOME": home / ".config", "XDG_CACHE_HOME": home / ".cache",
              "XDG_STATE_HOME": home / ".local" / "state", "GRITCAD_DATA_DIR": home / "gritcad-data", "GRITCAD_LIBRARY_DIR": home / "gritcad-data" / "Projects"}
    before = {name: os.environ.get(name) for name in HOME_VARIABLES}
    os.environ.update({name: str(places[name]) for name in HOME_VARIABLES})
    return home, before


STAND_IN_HOME, _HOME_BEFORE = _stand_in_home()


def pytest_unconfigure(config):
    for name, value in _HOME_BEFORE.items():
        if value is None:
            os.environ.pop(name, None)
        else:
            os.environ[name] = value
    shutil.rmtree(STAND_IN_HOME, ignore_errors=True)
