import os
import tempfile
from pathlib import Path

os.environ["GRITBRICKS_DATA_DIR"] = tempfile.mkdtemp(prefix="fb-tests-")
os.environ["GRITBRICKS_WINDOW_CLAIM"] = "launcher-secret-" + "a" * 32
os.environ.pop("GRITBRICKS_TOKEN", None)
os.environ.pop("GRITBRICKS_WINDOW_KEY_STDOUT", None)
_dist = Path(tempfile.mkdtemp(prefix="fb-tests-dist-"))
(_dist / "index.html").write_text("<html><head><title>t</title></head><body></body></html>", encoding="utf-8")
os.environ["GRITBRICKS_DIST"] = str(_dist)
