#!/usr/bin/env python3
"""Build one Grit Studio app for this computer and collect its installers into out/<gid>/.

    python3 tools/release_build.py <gid> <mac|windows|linux>

Runs the app's own build (./build_app, build_app.bat, or its launcher's `desktop build`), then finds the
installers the build made (.dmg, Setup .exe or .msi, .deb and .AppImage) and copies them to out/<gid>/ under
stable names, for example GritPhoto-macOS.dmg, GritPhoto-Windows-Setup.exe and GritPhoto-Linux.deb. The names
stay the same from version to version, so a new upload replaces the old file in the shop.

Used by .github/workflows/release.yml. Also works on your own computer.
"""
from __future__ import annotations

import json
import os
import shutil
import subprocess
import sys
import time
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
WANT = {
    "mac": [".dmg"],
    "windows": ["-setup.exe", ".msi"],
    "linux": [".deb", ".appimage"],
}
LABEL = {"mac": "macOS", "windows": "Windows", "linux": "Linux"}


def say(*a: object) -> None:
    print("[release]", *a, flush=True)


def conf(app: Path) -> dict:
    return json.loads((app / "src-tauri" / "tauri.conf.json").read_text(encoding="utf-8"))


def version_of(app: Path) -> str:
    v = conf(app).get("version", "1.0.0")
    if isinstance(v, str) and v.endswith(".json"):          # "version": "../frontend/package.json"
        v = json.loads((app / "src-tauri" / v).resolve().read_text(encoding="utf-8")).get("version", "1.0.0")
    return v


NAMES = {"gritbridge": "GritBridge", "gritmemory": "GritMemory"}   # no desktop shell: sold as source with its installer scripts


def product_name(app: Path) -> str:
    if not (app / "src-tauri" / "tauri.conf.json").exists():
        return NAMES.get(app.name, app.name)
    return conf(app).get("productName") or app.name


def run(cmd: list[str], cwd: Path, env: dict) -> None:
    say("$", " ".join(cmd), f"(in {cwd.name})")
    subprocess.run(cmd, cwd=cwd, env=env, check=True)


def build(gid: str, platform: str) -> None:
    app = ROOT / gid
    env = dict(os.environ)
    # Linux: ask for both a .deb and an AppImage (each app reads <GID>_BUNDLES; others take --bundles).
    env[f"{gid.upper()}_BUNDLES"] = "deb,appimage"
    env.setdefault("CI", "true")
    if platform == "windows":
        launcher = app / f"{gid}.bat"
        if (app / "build_app.bat").exists():
            run(["cmd", "/c", "build_app.bat"], app, env)
        else:
            run(["cmd", "/c", str(launcher.name), "install-desktop"], app, env)
            run(["cmd", "/c", str(launcher.name), "desktop", "build"], app, env)
        return
    if (app / "build_app").exists():
        flags = (app / "build_app").read_text(encoding="utf-8", errors="replace")
        args = ["./build_app"]
        if "--no-install" in flags:
            args.append("--no-install")
        if "--yes" in flags:
            args.append("--yes")
        if platform == "linux" and "--bundles" in flags:
            args += ["--bundles", "deb,appimage"]
        run(["bash", *args], app, env)
    else:
        run(["bash", f"./{gid}", "install-desktop"], app, env)
        run(["bash", f"./{gid}", "desktop", "build"], app, env)


def bundle_dirs(gid: str) -> list[Path]:
    home = Path.home()
    roots = [ROOT / gid, home / ".cache", home / "Library" / "Caches", Path(os.environ.get("LOCALAPPDATA", home / "AppData" / "Local")),
             Path(os.environ.get("CARGO_TARGET_DIR", ROOT / gid / "src-tauri" / "target"))]
    found = []
    for r in roots:
        if r.exists():
            found += [p for p in r.rglob("bundle") if p.is_dir() and p.parent.name == "release"]
    return found


def collect(gid: str, platform: str, since: float) -> list[Path]:
    app = ROOT / gid
    name = product_name(app).replace(" ", "")
    out = ROOT / "out" / gid
    out.mkdir(parents=True, exist_ok=True)
    picked: list[Path] = []
    for d in bundle_dirs(gid):
        for f in d.rglob("*"):
            low = f.name.lower()
            if not f.is_file() or f.stat().st_mtime < since:
                continue
            for ext in WANT[platform]:
                if low.endswith(ext) and not any(p.name.lower().endswith(ext) for p in picked):
                    picked.append(f)
    # macOS without a disk image: zip the .app instead.
    if platform == "mac" and not picked:
        for d in bundle_dirs(gid):
            for a in d.rglob("*.app"):
                if a.is_dir() and a.stat().st_mtime >= since:
                    z = out / f"{name}-macOS.zip"
                    subprocess.run(["ditto", "-c", "-k", "--keepParent", str(a), str(z)], check=True)
                    return [z]
    copied = []
    for f in picked:
        low = f.name.lower()
        ext = next(e for e in WANT[platform] if low.endswith(e))
        nice = {".dmg": ".dmg", "-setup.exe": "-Setup.exe", ".msi": ".msi", ".deb": ".deb", ".appimage": ".AppImage"}[ext]
        dest = out / f"{name}-{LABEL[platform]}{nice}"
        shutil.copy2(f, dest)
        copied.append(dest)
    return copied


def source_zip(gid: str) -> Path:
    """The app's source, as committed: everything in its folder that git tracks."""
    app = ROOT / gid
    name = product_name(app).replace(" ", "")
    out = ROOT / "out" / gid
    out.mkdir(parents=True, exist_ok=True)
    dest = out / f"{name}-Source.zip"
    files = subprocess.run(["git", "ls-files", "-z", gid], cwd=ROOT, capture_output=True, check=True).stdout.decode().split("\0")
    with zipfile.ZipFile(dest, "w", zipfile.ZIP_DEFLATED, compresslevel=9) as z:
        for f in filter(None, files):
            p = ROOT / f
            if p.is_file():
                z.write(p, f"{name}/{Path(f).relative_to(gid)}")
    return dest


def main() -> None:
    gid, platform = sys.argv[1], sys.argv[2]
    if platform == "source":
        say("source:", source_zip(gid))
        if not (ROOT / gid / "src-tauri" / "tauri.conf.json").exists():
            (ROOT / "out" / gid / "version.txt").write_text("1.0.0", encoding="utf-8")
        return
    start = time.time() - 5
    build(gid, platform)
    files = collect(gid, platform, start)
    if not files:
        say("the build finished but no installer was found")
        sys.exit(1)
    (ROOT / "out" / gid / "version.txt").write_text(version_of(ROOT / gid), encoding="utf-8")
    for f in files:
        say("installer:", f.name, f"{f.stat().st_size / 1048576:.1f} MB")


if __name__ == "__main__":
    main()
