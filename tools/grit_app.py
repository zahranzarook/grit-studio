#!/usr/bin/env python3
"""Bring one FormAI app into Grit Studio: copy, rebrand, set its identity, give it Grit icons, credit upstream.

    python3 tools/grit_app.py <upstream-checkout> [<upstream-checkout> ...]

For each checkout (a clone of github.com/zahranzarook/<repo>):
  1. copies it to grit-studio/<grit id>/ without its .git folder
  2. runs tools/rebrand.py on it (names, links, IDs; licence files and copyright lines untouched)
  3. sets every tauri*.conf.json to identifier io.grittech.<id>, publisher GRIT Technologies FZE LLC, and adds
     GRIT's modification line to its copyright (NodeAgentc's line kept)
  4. replaces the app icon files (Tauri icon set, favicons, web app icons) with a Grit icon from tools/make_icon.py
     (brand/<id>-icon.svg is used as it is when it already exists)
  5. appends GRIT's modifications to the app's NOTICE, rewrites any commit rule naming upstream's git identity
  6. records the upstream commit in tools/upstream.json
Theme and type are per app (each app has its own token system) and are done by hand afterwards.
Needs: node with playwright, npx (for @tauri-apps/cli icon), fonttools + brotli.
"""
import json
import os
import pathlib
import re
import shutil
import struct
import subprocess
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
TOOLS = ROOT / 'tools'
sys.path.insert(0, str(TOOLS))
import rebrand  # noqa: E402

PUBLISHER = 'GRIT Technologies FZE LLC'
COPYRIGHT = f'Copyright 2026 {PUBLISHER}. Portions copyright 2026 NodeAgentc, Inc.'
RENDER = TOOLS / 'render_icon.js'
CACHE = pathlib.Path(os.environ.get('GRIT_CACHE', '/tmp/grit-icon-cache'))


def grit_id(repo):
    gid = rebrand.UPSTREAM_REPO.get(repo) or next(
        g for r, g in rebrand.UPSTREAM_REPO.items() if r.lower() == repo.lower())
    display = next(d for g, d in rebrand.APPS.values() if g == gid)
    return gid, display


def sh(*cmd, cwd=None):
    r = subprocess.run(cmd, cwd=cwd, capture_output=True, text=True)
    if r.returncode:
        raise RuntimeError(f'{" ".join(map(str, cmd))} failed:\n{r.stdout[-800:]}\n{r.stderr[-800:]}')
    return r.stdout


def png_size(p):
    with open(p, 'rb') as f:
        head = f.read(24)
    return struct.unpack('>II', head[16:24]) if head[:8] == b'\x89PNG\r\n\x1a\n' else None


def walk(root):
    for dirpath, dirnames, filenames in os.walk(root):
        dirnames[:] = [d for d in dirnames if d not in ('node_modules', '.git', 'dist', 'target')]
        for fn in filenames:
            yield pathlib.Path(dirpath) / fn


def set_identity(app, gid):
    old_ids = {}
    for conf in [p for p in walk(app) if re.fullmatch(r'tauri(\..+)?\.conf\.json', p.name)]:
        text = conf.read_text()
        m = re.search(r'"identifier"\s*:\s*"([^"]+)"', text)
        if m:
            suffix = '.mobile' if ('mobile' in m.group(1) or 'mobile' in str(conf)) else ''
            new_id = f'io.grittech.{gid}{suffix}'
            if m.group(1) != new_id:
                old_ids[m.group(1)] = new_id
            text = text.replace(m.group(0), f'"identifier": "{new_id}"')
        text = re.sub(r'"publisher"\s*:\s*"[^"]*"', f'"publisher": "{PUBLISHER}"', text)
        if 'NodeAgentc' in text:
            text = re.sub(r'"copyright"\s*:\s*"[^"]*"', f'"copyright": "{COPYRIGHT}"', text)
        conf.write_text(text)
    if old_ids:  # the old identifier also appears in code (data folders, deep links) and docs
        pat = re.compile('|'.join(re.escape(k) for k in sorted(old_ids, key=len, reverse=True)))
        for p in walk(app):
            if rebrand.PROTECTED_NAME.match(p.name) or rebrand.is_binary(p):
                continue
            try:
                t = p.read_text(encoding='utf-8')
            except (UnicodeDecodeError, OSError):
                continue
            n = pat.sub(lambda mm: old_ids[mm.group(0)], t)
            if n != t:
                p.write_text(n, encoding='utf-8')
    return old_ids


def render(svg, out, size):
    sh('node', str(RENDER), str(svg), str(out), str(size))


ICON_NAME = re.compile(r'^(favicon.*|icon(-\d+)?(@\dx)?\.(png|ico|icns|svg)|apple-touch-icon.*\.png|'
                       r'\d+x\d+(@\dx)?\.png|Square\d+x\d+Logo\.png|StoreLogo\.png|'
                       r'(grit[a-z]+|app)-icon\.(svg|png)|grit[a-z]+-\d+\.png|android-chrome-\d+x\d+\.png)$', re.I)


def set_icons(app, gid, display):
    svg = ROOT / 'brand' / f'{gid}-icon.svg'
    if not svg.exists():
        letter = display.replace('Grit', '').strip()[:1]
        sh(sys.executable, '-I', str(TOOLS / 'make_icon.py'), str(svg), letter)
    work = CACHE / gid
    shutil.rmtree(work, ignore_errors=True)
    work.mkdir(parents=True)
    render(svg, work / 'icon-1024.png', 1024)
    sh('npx', '-y', '@tauri-apps/cli@2', 'icon', str(work / 'icon-1024.png'), '-o', str(work / 'set'))
    tauri_set = {p.name: p for p in (work / 'set').iterdir() if p.is_file()}
    replaced = []
    for p in walk(app):
        if not ICON_NAME.match(p.name) or 'category-icons' in p.parts:
            continue
        in_tauri_icons = p.parent.name == 'icons' and any(part.startswith('src-tauri') for part in p.parts)
        if in_tauri_icons and p.name in tauri_set:
            shutil.copyfile(tauri_set[p.name], p)
        elif p.suffix.lower() == '.svg':
            shutil.copyfile(svg, p)
        elif p.suffix.lower() == '.png' and png_size(p):
            w, h = png_size(p)
            if w != h or w > 2048:
                continue
            render(svg, p, w)
        elif p.suffix.lower() == '.ico':
            shutil.copyfile(tauri_set['icon.ico'], p)
        elif p.suffix.lower() == '.icns':
            shutil.copyfile(tauri_set['icon.icns'], p)
        else:
            continue
        replaced.append(str(p.relative_to(app)))
    return replaced


def credit(app, repo, display):
    notice = next((app / n for n in ('NOTICE', 'NOTICE.md', 'NOTICES.md', 'NOTICE.txt') if (app / n).exists()), None)
    block = f'\n\nModified in 2026 by {PUBLISHER} as {display}.\n'
    if notice is None:
        notice = app / 'NOTICE'
        notice.write_text(f'{display}\nCopyright 2026 NodeAgentc, Inc.' + block)
    elif f'as {display}.' not in notice.read_text():
        with open(notice, 'a') as f:
            f.write(block)
    for guide in ('CLAUDE.md', 'AGENTS.md'):
        g = app / guide
        if not g.exists():
            continue
        t = g.read_text()
        m = re.search(r'^## Commits\n.*?(?=^## |\Z)', t, flags=re.M | re.S)
        if m and ('nodemode' in m.group(0).lower() or 'co-authored' in m.group(0).lower()):
            t = t[:m.start()] + (
                "## Commits\n\nCommits are made under GRIT Technologies' own git identity. Keep the licence files, "
                "notices and every copyright line as they are, and add GRIT's own changes beside them.\n\n") + t[m.end():]
            g.write_text(t)


def main():
    upstream_file = TOOLS / 'upstream.json'
    upstream = json.loads(upstream_file.read_text()) if upstream_file.exists() else {}
    for src in map(pathlib.Path, sys.argv[1:]):
        repo = src.name
        gid, display = grit_id(repo)
        dst = ROOT / gid
        if dst.exists():
            print(f'{gid}: already there, skipped')
            continue
        sha = sh('git', '-C', str(src), 'rev-parse', 'HEAD').strip()
        shutil.copytree(src, dst, ignore=shutil.ignore_patterns('.git', 'node_modules'), symlinks=True)
        out = sh(sys.executable, '-I', str(TOOLS / 'rebrand.py'), str(dst)).strip()
        ids = set_identity(dst, gid)
        icons = set_icons(dst, gid, display)
        credit(dst, repo, display)
        upstream[gid] = {'repo': f'zahranzarook/grit-studio', 'commit': sha, 'name': display}
        print(f'{display}: {out.split(": ", 1)[1]}; ids {list(ids.values()) or "unchanged"}; {len(icons)} icon files')
        upstream_file.write_text(json.dumps(upstream, indent=2) + '\n')


if __name__ == '__main__':
    main()
