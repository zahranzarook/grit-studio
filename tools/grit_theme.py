#!/usr/bin/env python3
"""Give an app built on the shared "stylized-nodemode" theme kit (themes.ts with THEMES / DEFAULT_THEME, and an
index.html boot script with a PROFILES table) the three Grit skins from grittech.io, make Grit Matte the default,
and set the interface type to Manrope.

    python3 tools/grit_theme.py <app-folder>

Prints what it changed, or why it skipped the app (another theme system: those are done by hand).
"""
import pathlib
import re
import shutil
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
ACCENT = '#83a94b'
# grittech.io skins (src/main.css: matte, maroon, light) mapped onto the kit's variables.
SKINS = {
    'grit-matte': dict(label='Grit Matte', light=False, vars={
        '--bg-primary': '#101211', '--bg-secondary': '#171c18', '--bg-tertiary': '#252a26', '--bg-node': '#1d221e',
        '--border-color': '#2d332e', '--border-light': '#3a413b', '--text-primary': '#e9ece7',
        '--text-secondary': '#aab1a9', '--text-muted': '#8f968e', '--canvas-bg': '#0d0f0e',
        '--grid-color': 'rgba(233,236,231,0.05)'}),
    'grit-maroon': dict(label='Grit Maroon', light=False, vars={
        '--bg-primary': '#140b0d', '--bg-secondary': '#201215', '--bg-tertiary': '#321e22', '--bg-node': '#281619',
        '--border-color': '#3f262b', '--border-light': '#50323a', '--text-primary': '#eee4e3',
        '--text-secondary': '#bcaaa9', '--text-muted': '#a08c8e', '--canvas-bg': '#100809',
        '--grid-color': 'rgba(238,228,227,0.05)'}),
    'grit-light': dict(label='Grit Light', light=True, vars={
        '--bg-primary': '#f5f5f7', '--bg-secondary': '#ffffff', '--bg-tertiary': '#ececef', '--bg-node': '#ffffff',
        '--border-color': '#d9d9de', '--border-light': '#c4c4cb', '--text-primary': '#1d1d1f',
        '--text-secondary': '#4a4a4f', '--text-muted': '#636368', '--canvas-bg': '#ececef',
        '--grid-color': 'rgba(29,29,31,0.08)'}),
}
IDS = list(SKINS)
FONT_FACE = '''/* Grit Studio type: Manrope, as on grittech.io (SIL OFL 1.1, fonts/manrope/OFL.txt). */
@font-face {
  font-family: "Manrope";
  src: url("/fonts/manrope/manrope-latin-wght-normal.woff2") format("woff2-variations");
  font-weight: 200 800;
  font-display: swap;
  unicode-range: U+0000-00FF, U+0131, U+0152-0153, U+02BB-02BC, U+02C6, U+02DA, U+02DC, U+0304, U+0308, U+0329, U+2000-206F, U+20AC, U+2122, U+2191, U+2193, U+2212, U+2215, U+FEFF, U+FFFD;
}
@font-face {
  font-family: "Manrope";
  src: url("/fonts/manrope/manrope-latin-ext-wght-normal.woff2") format("woff2-variations");
  font-weight: 200 800;
  font-display: swap;
  unicode-range: U+0100-02BA, U+02BD-02C5, U+02C7-02CC, U+02CE-02D7, U+02DD-02FF, U+0304, U+0308, U+0329, U+1D00-1DBF, U+1E00-1E9F, U+1EF2-1EFF, U+2020, U+20A0-20AB, U+20AD-20C0, U+2113, U+2C60-2C7F, U+A720-A7FF;
}

'''


def files(app, name):
    return [p for p in app.rglob(name) if not {'node_modules', 'dist', '.git', 'target'} & set(p.parts)]


def theme_ts(path, notes):
    s = path.read_text()
    if "'grit-matte'" in s:
        return
    m = re.search(r"export const THEMES[^=]*=\s*\{\n", s)
    known = re.search(r"'grit-black':\s*\{[^\n]*vars:\s*\{([^}]*)\}", s)
    if not m or not known:
        raise ValueError('no THEMES table with a grit-black entry')
    keys = re.findall(r"'(--[a-z0-9-]+)'", known.group(1))
    entries = ''
    for tid, skin in SKINS.items():
        vs = ', '.join(f"'{k}': '{skin['vars'][k]}'" for k in keys if k in skin['vars'])
        light = ', light: true' if skin['light'] else ''
        entries += f"  '{tid}': {{ label: '{skin['label']}'{light}, vars: {{ {vs} }} }},\n"
    s = s[:m.end()] + '  // Grit Studio skins, from grittech.io (Matte Tactile: matte, maroon, light).\n' + entries + s[m.end():]
    s = re.sub(r"(export const DEFAULT_THEME\s*=\s*)'[^']*'", r"\1'grit-matte'", s)
    s = re.sub(r"(export const DEFAULT_ACCENT\s*=\s*)'[^']*'", rf"\1'{ACCENT}'", s)
    s = re.sub(r"(export const OFFERED[^=]*=\s*\[)", r"\1'grit-matte', 'grit-maroon', 'grit-light', ", s)
    path.write_text(s)
    notes.append(f'{path.name}: 3 skins, default grit-matte')


def boot_script(path, notes):
    s = path.read_text()
    if "'grit-matte'" in s or 'var PROFILES' not in s:
        return
    names = re.search(r"var NAMES\s*=\s*\[([^\]]*)\]", s)
    if not names:
        return
    order = re.findall(r"'(--[a-z0-9-]+)'", names.group(1))
    rows = ''
    for tid, skin in SKINS.items():
        vals = [skin['vars'].get(k, skin['vars']['--bg-primary']) for k in order] + [skin['vars']['--bg-node']]
        rows += f"    '{tid}': [" + ', '.join(f"'{v}'" for v in vals) + '],\n'
    s = re.sub(r"(var PROFILES\s*=\s*\{\n)", lambda m: m.group(1) + rows, s, count=1)
    s = re.sub(r"(var DEFAULT_THEME\s*=\s*)'[^']*'", r"\1'grit-matte'", s)
    s = re.sub(r"(var DEFAULT_ACCENT\s*=\s*)'[^']*'", rf"\1'{ACCENT}'", s)
    s = re.sub(r"(var LIGHT\s*=\s*\{)", r"\1 'grit-light': 1,", s, count=1)
    path.write_text(s)
    notes.append(f'{path.relative_to(path.parents[1])}: first-paint table')


def font(app, notes):
    toks = sorted((p for p in files(app, 'tokens.css') if not any(x.startswith('.') for x in p.relative_to(app).parts)),
                  key=lambda p: ('styles' not in p.parts, len(p.parts)))
    if not toks:
        return
    tok = toks[0]
    s = tok.read_text()
    if 'Manrope' in s:
        return
    s, n = re.subn(r'(--font(?:-ui|-sans|-family|-body|-base|-text)?\s*:\s*)', r'\1"Manrope", ', s, count=1)
    if not n:
        notes.append('font: no font variable found, left as is')
        return
    tok.write_text(FONT_FACE + s)
    pub = next((p for p in (tok.parents[2] / 'public', tok.parents[3] / 'public' if len(tok.parents) > 3 else None)
                if p and p.is_dir()), None) or (tok.parents[2] / 'public')
    dst = pub / 'fonts' / 'manrope'
    dst.mkdir(parents=True, exist_ok=True)
    for f in (ROOT / 'brand' / 'fonts').iterdir():
        shutil.copyfile(f, dst / f.name)
    notice = next((app / n for n in ('NOTICE', 'NOTICE.md', 'NOTICES.md') if (app / n).exists()), None)
    if notice and 'Manrope typeface' not in notice.read_text():
        with open(notice, 'a') as f:
            f.write(f'- Manrope typeface, Copyright 2019 The Manrope Project Authors (https://github.com/googlefonts/manrope),\n'
                    f'  SIL Open Font License 1.1. Shipped as {dst.relative_to(app)}/*.woff2 with OFL.txt beside it.\n')
    notes.append(f'font: Manrope in {tok.relative_to(app)}')


FALLBACK = {'--raise': '--bg-node', '--main': '--bg-primary', '--bar': '--bg-secondary', '--surface': '--bg-secondary',
            '--panel': '--bg-secondary', '--canvas': '--canvas-bg'}


def css_kit(app, notes):
    """Theme kit where themes.ts is an array of {id, label, light, oled, swatch} and themes.css holds the colours."""
    css = next((p for p in files(app, 'themes.css') if ':root[data-theme="grit-black"]' in p.read_text()), None)
    ts = next((p for p in files(app, '*.ts') if "{ id: 'grit-black'" in p.read_text()), None)
    if not css or not ts:
        return False
    s = css.read_text()
    if 'grit-matte' in s:
        return True
    block = re.search(r':root\[data-theme="grit-black"\] \{\n(.*?)\n\}', s, re.S).group(1)
    keys = re.findall(r'^\s*(--[a-z0-9-]+):', block, re.M)
    out = '/* Grit Studio skins, from grittech.io (Matte Tactile: matte, maroon, light). */\n'
    for tid, skin in SKINS.items():
        v = skin['vars']
        lines = [f"  color-scheme: {'light' if skin['light'] else 'dark'};"]
        lines += [f'  {k}: {v.get(k) or v.get(FALLBACK.get(k, ""), v["--bg-secondary"])};' for k in keys]
        out += f':root[data-theme="{tid}"] {{\n' + '\n'.join(lines) + '\n}\n\n'
    css.write_text(out + s)
    t = ts.read_text()
    model = re.search(r"\{ id: 'grit-black'[^}]*\}", t).group(0)
    rows = ''
    for tid, sk in SKINS.items():
        v = sk['vars']
        row = f"{{ id: '{tid}', label: '{sk['label']}'"
        if 'light:' in model:
            row += f", light: {str(sk['light']).lower()}"
        elif sk['light']:
            row += ', light: true'
        if 'oled:' in model:
            row += ', oled: false'
        if 'swatch:' in model:
            row += f", swatch: ['{v['--bg-primary']}', '{v['--bg-tertiary']}', '{v['--text-primary']}']"
        rows += '  ' + row + ' },\n'
    t = re.sub(r'(export const THEMES[^=]*=\s*\[\n)', lambda m: m.group(1) + rows, t, count=1)
    ts.write_text(t)
    for p in files(app, '*.ts'):
        u = p.read_text()
        if 'export const DEFAULT_THEME' not in u:
            continue
        u = re.sub(r"(export const DEFAULT_THEME\s*=\s*)'[^']*'", r"\1'grit-matte'", u)
        if re.search(r"export const DEFAULT_ACCENT\s*=\s*'", u):
            u = re.sub(r"(export const DEFAULT_ACCENT\s*=\s*)'[^']*'", rf"\1'{ACCENT}'", u)
        else:
            u = re.sub(r"(export const ACCENTS[^=]*=\s*\[)", rf"\1['{ACCENT}', 'Grit lime'], ", u)
        p.write_text(u)
    for p in files(app, 'index.html'):
        u = p.read_text()
        if 'var KNOWN' not in u:
            continue
        u = u.replace('var KNOWN = /^(', 'var KNOWN = /^(grit-matte|grit-maroon|grit-light|', 1)
        u = re.sub(r"(var LIGHT\s*=\s*\{)", r"\1 'grit-light': 1,", u, count=1)
        u = re.sub(r"(var mode\s*=\s*)'[^']*'", r"\1'grit-matte'", u, count=1)
        u = re.sub(r"(var accent\s*=\s*)'[^']*'", rf"\1'{ACCENT}'", u, count=1)
        p.write_text(u)
    notes.append(f'{css.relative_to(app)}: 3 skins, default grit-matte')
    return True


def tuple_kit(app, notes):
    """Theme kit with FAMILY_THEMES = [[id, label, [values in VARS order, optional --bg-node]], ...]."""
    ts = next((p for p in files(app, '*.ts') if 'export const FAMILY_THEMES' in p.read_text()), None)
    if not ts:
        return False
    t = ts.read_text()
    if "'grit-matte'" in t:
        return True
    order = re.findall(r"'(--[a-z0-9-]+)'", re.search(r"const VARS\s*=\s*\[([^\]]*)\]", t).group(1))
    rows = ''
    for tid, sk in SKINS.items():
        vals = [sk['vars'][k] for k in order] + [sk['vars']['--bg-node']]
        rows += f"  ['{tid}', '{sk['label']}', [" + ', '.join(f"'{v}'" for v in vals) + ']],\n'
    t = re.sub(r'(export const FAMILY_THEMES[^=]*=\s*\[\n)', lambda m: m.group(1) + rows, t, count=1)
    t = re.sub(r"(export const DEFAULT_FAMILY_THEME\s*=\s*)'[^']*'", r"\1'grit-matte'", t)
    t = re.sub(r"(export const DEFAULT_ACCENT\s*=\s*)'[^']*'", rf"\1'{ACCENT}'", t)
    t = re.sub(r"(export const OFFERED[^=]*=\s*\[)", r"\1'grit-matte', 'grit-maroon', 'grit-light', ", t)
    t = re.sub(r"(export const FAMILY_LIGHT\s*=\s*new Set\(\[)", r"\1'grit-light', ", t)
    ts.write_text(t)
    notes.append(f'{ts.relative_to(app)}: 3 skins, default grit-matte')
    for p in files(app, 'index.html') + files(app, 'theme-boot.js'):
        boot_script(p, notes)
    return True


def main():
    app = pathlib.Path(sys.argv[1])
    notes = []
    ts = [p for p in files(app, '*.ts') if re.search(r"export const THEMES[^=]*=\s*\{", p.read_text())
          and "'grit-black'" in p.read_text() and 'vars' in p.read_text()]
    if not ts and tuple_kit(app, notes):
        font(app, notes)
        print(f'{app.name}: ' + '; '.join(notes))
        return
    if not ts and css_kit(app, notes):
        font(app, notes)
        print(f'{app.name}: ' + '; '.join(notes))
        return
    if not ts:
        print(f'{app.name}: skipped, not the shared theme kit')
        return
    for p in ts:
        theme_ts(p, notes)
    for p in files(app, 'index.html') + files(app, 'theme-boot.js'):
        boot_script(p, notes)
    font(app, notes)
    print(f'{app.name}: ' + '; '.join(notes))


if __name__ == '__main__':
    main()
