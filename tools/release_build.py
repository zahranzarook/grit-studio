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
import re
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


def run(cmd: list[str], cwd: Path, env: dict, check: bool = True, limit: int | None = None) -> int:
    say("$", " ".join(cmd), f"(in {cwd.name})")
    git_bash = Path(os.environ.get("ProgramFiles", "C:/Program Files")) / "Git" / "bin" / "bash.exe"
    if os.name == "nt" and cmd[0] == "bash" and git_bash.exists():
        cmd = [str(git_bash), *cmd[1:]]
    try:
        return subprocess.run(cmd, cwd=cwd, env=env, check=check, stdin=subprocess.DEVNULL, timeout=limit).returncode
    except subprocess.TimeoutExpired:
        say(f"stopped after {limit // 60} minutes (a launcher that starts the app instead of building it never ends)")
        return 124


def accepts(script: Path, flag: str) -> bool:
    """True when the script's argument parser has a case label for the flag (help text alone does not count)."""
    text = script.read_text(encoding="utf-8", errors="replace")
    return re.search(rf"(?m)^\s*(?:[-\w*]+\|)*{re.escape(flag)}(?:\|[-\w*]+)*\)", text) is not None


def launcher(app: Path, windows: bool) -> Path | None:
    for f in app.iterdir():
        stem, ext = (f.stem, f.suffix.lower()) if windows else (f.name, "")
        if f.is_file() and stem.lower() == app.name and ext == (".bat" if windows else ""):
            return f
    return None


def install(app: Path, platform: str, env: dict) -> None:
    """The app's own `install` (engine venv, window packages), so the build finds them in place."""
    win = platform == "windows"
    lf = launcher(app, win)
    if lf is None:
        return
    text = lf.read_text(encoding="utf-8", errors="replace")
    has = (re.search(r'(?i)"install"|=install\b|== *install', text) if win
           else re.search(r"(?m)^\s*(?:\S+\|)*install(?:\|\S+)*\)", text))
    if not has:                                  # a launcher without an install command would boot the app instead
        return
    cmd = ["cmd", "/c", lf.name, "install"] if win else ["bash", f"./{lf.name}", "install"]
    if run(cmd, app, env, check=False, limit=2400) != 0:
        say("warning: the app's install step failed; the build tries its own")


def python_for(app: Path) -> str:
    """3.13 for apps whose scripts ask for it, else 3.12 (the newest Python on the machine lacks wheels many apps pin)."""
    need = re.compile(r"3\.13 or newer|>= ?\(3, ?13\)|>=\s*3\.13")
    for f in [*app.glob("*.bat"), *app.glob("build_app*"), app / app.name, *app.glob("setup/*"), *app.glob("*/pyproject.toml")]:
        if f.is_file() and f.stat().st_size < 2_000_000 and need.search(f.read_text(encoding="utf-8", errors="replace")):
            return "3.13"
    return "3.12"


def use_python(app: Path, platform: str, env: dict) -> None:
    ver = python_for(app)
    say("python", ver)
    env["PY_PYTHON"] = env["PY_PYTHON3"] = ver   # Windows py launcher
    if platform == "windows":
        git_bin = Path(os.environ.get("ProgramFiles", "C:/Program Files")) / "Git" / "bin"
        if git_bin.exists():                     # bash is Git Bash, not the WSL stub in System32
            env["PATH"] = str(git_bin) + os.pathsep + env["PATH"]
        found = shutil.which(f"python{ver}") or next((str(p) for p in Path(os.environ.get("RUNNER_TOOL_CACHE", "C:/hostedtoolcache/windows")).glob(f"Python/{ver}.*/x64/python.exe")), None)
        if found:
            env["PATH"] = str(Path(found).parent) + os.pathsep + str(Path(found).parent / "Scripts") + os.pathsep + env["PATH"]
        return
    exe = shutil.which(f"python{ver}")
    if exe:
        shim = ROOT / "out" / ".python"
        shim.mkdir(parents=True, exist_ok=True)
        for n in ("python3", "python"):
            (shim / n).unlink(missing_ok=True)
            (shim / n).symlink_to(exe)
        env["PATH"] = str(shim) + os.pathsep + env["PATH"]


# Settings one app needs on one platform. GritRaw on macOS: the OpenCV wheel from PyPI carries a GPL FFmpeg
# (libx264), which GritRaw's freeze refuses to ship; its own advice is to build OpenCV from source without FFmpeg.
EXTRA_ENV = {
    ("gritraw", "mac"): {"PIP_NO_BINARY": "opencv-python,opencv-python-headless,opencv-contrib-python,opencv-contrib-python-headless",
                         "CMAKE_ARGS": "-DWITH_FFMPEG=OFF"},
}


def build(gid: str, platform: str) -> None:
    app = ROOT / gid
    env = dict(os.environ)
    # Linux: ask for both a .deb and an AppImage (apps read <GID>_BUNDLES; some also take --bundles).
    if platform == "linux":
        env[f"{gid.upper()}_BUNDLES"] = "deb,appimage"
    env.setdefault("CI", "true")
    env.update(EXTRA_ENV.get((gid, platform), {}))
    if "PIP_NO_BINARY" in env:                   # OpenCV's setup.py still calls scikit-build's CMaker, gone in 1.0
        pins = ROOT / "out" / "build-constraints.txt"
        pins.parent.mkdir(parents=True, exist_ok=True)
        pins.write_text("scikit-build<1\n", encoding="utf-8")
        env["PIP_BUILD_CONSTRAINT"] = str(pins)
    use_python(app, platform, env)
    for k in [k for k, v in env.items() if k.startswith("APPLE_") and not v.strip()]:
        del env[k]                               # an empty signing secret still makes the bundler try to sign
    install(app, platform, env)
    if platform == "windows":
        run(["rustup", "target", "add", "x86_64-pc-windows-msvc"], app, env, check=False)   # for the toolchain this app pins
        lf = launcher(app, True)
        if (app / "build_app.bat").exists():
            run(["cmd", "/c", "build_app.bat"], app, env, check=False)
        elif (app / "build_windows_app.ps1").exists():
            run(["pwsh", "-NoProfile", "-ExecutionPolicy", "Bypass", "-File", "build_windows_app.ps1"], app, env, check=False)
        elif (app / "setup" / "build_windows_app.bat").exists():
            run(["cmd", "/c", "setup\\build_windows_app.bat"], app, env, check=False)
        elif (app / "build_app").exists() and "Git Bash" in (app / "build_app").read_text(encoding="utf-8", errors="replace"):
            run(["bash", "./build_app"], app, env, check=False)
        elif lf is not None:
            run(["cmd", "/c", lf.name, "install-desktop"], app, env, check=False, limit=2400)
            run(["cmd", "/c", lf.name, "desktop", "build"], app, env, check=False, limit=5400)
        return
    script = app / "build_app"
    if script.exists():
        args = ["./build_app"]
        for flag in ("--no-install", "--yes"):
            if accepts(script, flag):
                args.append(flag)
        if platform == "linux" and accepts(script, "--bundles"):
            args += ["--bundles", "deb,appimage"]
        run(["bash", *args], app, env, check=False)
    elif (app / "setup" / f"build_{'macos' if platform == 'mac' else 'linux'}_app").exists():
        run(["bash", f"setup/build_{'macos' if platform == 'mac' else 'linux'}_app"], app, env, check=False)
    else:
        lf = launcher(app, False)
        name = lf.name if lf else gid
        run(["bash", f"./{name}", "install-desktop"], app, env, check=False, limit=2400)
        run(["bash", f"./{name}", "desktop", "build"], app, env, check=False, limit=5400)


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


# Apps without a desktop window, built their own way (the release matrix lists them beside the Tauri apps).
PORTABLE = ("gritmemory", "gritbridge")


def portable(gid: str, platform: str) -> list[Path]:
    """GritMemory: its own setup/build_release (the binary, its installer and plugin, nothing to compile).
    GritBridge: the ComfyUI add-on folder, the same on every system, packed once per system."""
    app = ROOT / gid
    out = ROOT / "out" / gid
    out.mkdir(parents=True, exist_ok=True)
    name = product_name(app).replace(" ", "")
    if gid == "gritbridge":
        dest = out / f"GritBridge-{LABEL[platform]}.zip"
        files = subprocess.run(["git", "ls-files", "-z", gid], cwd=ROOT, capture_output=True, check=True).stdout.decode().split("\0")
        with zipfile.ZipFile(dest, "w", zipfile.ZIP_DEFLATED, compresslevel=9) as z:
            for f in filter(None, files):
                if (ROOT / f).is_file():
                    z.write(ROOT / f, "Comfy-GritBridge-Suite/" + f[len(gid) + 1:])
        return [dest]
    env = dict(os.environ)
    use_python(app, platform, env)
    dist = app / "dist"
    shutil.rmtree(dist, ignore_errors=True)
    if platform == "windows":
        run(["cmd", "/c", "setup\\build_release.bat"], app, env, check=False)
        pick = {".zip": "-Windows.zip"}
    elif platform == "mac":
        run(["bash", "setup/build_release", "--dmg"], app, env, check=False)
        pick = {".dmg": "-macOS.dmg"}
    else:
        run(["bash", "setup/build_release"], app, env, check=False)
        pick = {".tar.gz": "-Linux.tar.gz"}
    copied = []
    for f in sorted(dist.glob("*")) if dist.exists() else []:
        for ext, tail in pick.items():
            if f.is_file() and f.name.endswith(ext):
                dest = out / f"{name}{tail}"
                shutil.copy2(f, dest)
                copied.append(dest)
    return copied


SHARED = {"gritfx": ["gritrender/native"]}   # folders an app builds against, unpacked beside it


def source_zip(gid: str) -> Path:
    """The app's source, as committed: everything in its folder that git tracks."""
    app = ROOT / gid
    name = product_name(app).replace(" ", "")
    out = ROOT / "out" / gid
    out.mkdir(parents=True, exist_ok=True)
    dest = out / f"{name}-Source.zip"
    with zipfile.ZipFile(dest, "w", zipfile.ZIP_DEFLATED, compresslevel=9) as z:
        for part in [gid, *SHARED.get(gid, [])]:
            files = subprocess.run(["git", "ls-files", "-z", part], cwd=ROOT, capture_output=True, check=True).stdout.decode().split("\0")
            for f in filter(None, files):
                if (ROOT / f).is_file():
                    z.write(ROOT / f, f)
    return dest


def main() -> None:
    for stream in (sys.stdout, sys.stderr):
        stream.reconfigure(encoding="utf-8", errors="replace")
    gid, platform = sys.argv[1], sys.argv[2]
    if platform == "source":
        say("source:", source_zip(gid))
        if not (ROOT / gid / "src-tauri" / "tauri.conf.json").exists():
            (ROOT / "out" / gid / "version.txt").write_text("1.0.0", encoding="utf-8")
        return
    start = time.time() - 5
    if gid in PORTABLE:
        files = portable(gid, platform)
    else:
        build(gid, platform)
        files = collect(gid, platform, start)
    if not files:
        say("no installer was made; the end of the app's own build log follows")
        for log in sorted((ROOT / gid).rglob("build*.log"))[:3]:
            say(f"--- {log.relative_to(ROOT)}")
            print("\n".join(log.read_text(encoding="utf-8", errors="replace").splitlines()[-80:]), flush=True)
        sys.exit(1)
    if gid not in PORTABLE:
        (ROOT / "out" / gid / "version.txt").write_text(version_of(ROOT / gid), encoding="utf-8")
    for f in files:
        say("installer:", f.name, f"{f.stat().st_size / 1048576:.1f} MB")


if __name__ == "__main__":
    main()
