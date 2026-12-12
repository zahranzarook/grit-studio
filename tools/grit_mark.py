#!/usr/bin/env python3
"""Replace an app's in-window logo (the mark drawn on Home, the title bar and About) with its Grit icon.

    python3 tools/grit_mark.py <app-folder>

Handles the two common shapes: a brand module whose `const MARK = `<svg ...>`` literal is the artwork (ids written
as {p}... so each copy is namespaced), and logo PNGs the interface loads from its public folder. Prints what it
changed and anything it left for a hand edit.
"""
import pathlib
import re
import subprocess
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
SKIP = {'node_modules', 'dist', '.git', '.claude', '.agents', 'vendor', 'tests', 'target'}


def inline_svg(gid, prefix):
    s = (ROOT / 'brand' / f'{gid}-icon.svg').read_text()
    s = re.sub(r'<!--.*?-->', '', s, flags=re.S)
    s = re.sub(r'>\s+<', '><', s).strip()
    s = re.sub(r'\s+', ' ', s)
    ids = re.findall(r'id="([^"]+)"', s)
    for i in ids:
        s = s.replace(f'id="{i}"', f'id="{prefix}{i}"').replace(f'url(#{i})', f'url(#{prefix}{i})')
    return s


def render_png(gid, out, size):
    svg = ROOT / 'brand' / f'{gid}-icon.svg'
    subprocess.run(['node', str(ROOT / 'tools' / 'render_icon.js'), str(svg), str(out), str(size)], check=True,
                   capture_output=True)


def png_size(path):
    b = path.read_bytes()[:32]
    return int.from_bytes(b[16:20], 'big') if b[:8] == b'\x89PNG\r\n\x1a\n' else 256


def main():
    app = pathlib.Path(sys.argv[1])
    gid = app.name
    notes = []
    for p in app.rglob('*.ts'):
        if SKIP & set(p.relative_to(app).parts) or p.name not in ('brand.ts', 'icons.ts'):
            continue
        s = p.read_text()
        m = re.search(r'const MARK = `<svg.*?`;', s, flags=re.S)
        if not m:
            continue
        prefix = '{p}' if '{p}' in m.group(0) else f'gm-{gid}-'
        new = s[:m.start()] + 'const MARK = `' + inline_svg(gid, prefix) + '`;' + s[m.end():]
        p.write_text(new)
        notes.append(f'{p.relative_to(app)}: MARK')
    # PNG marks the brand modules load: '/mark.png', '/<gid>-logo.png', '/brand/<gid>-icon.png' and the like.
    names = set()
    for p in app.rglob('*.ts'):
        if SKIP & set(p.relative_to(app).parts) or p.name != 'brand.ts':
            continue
        names |= set(re.findall(r"['\"](/[^'\"]+\.png)['\"]", p.read_text()))
    for n in sorted(names):
        for pub in [q for q in app.rglob('public') if q.is_dir() and not SKIP & set(q.relative_to(app).parts)]:
            f = pub / n.lstrip('/')
            if f.exists():
                render_png(gid, f, png_size(f))
                notes.append(f'{f.relative_to(app)}: PNG')
    print(f'{gid}: ' + ('; '.join(notes) if notes else 'nothing matched, edit by hand'))


if __name__ == '__main__':
    main()
