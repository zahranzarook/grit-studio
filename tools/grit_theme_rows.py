#!/usr/bin/env python3
"""Grit skins for the apps whose themes.ts holds THEMES rows of [id, label, light, [9 colours]] and whose
index.html boot holds 'id': [light, 9 colours] (GritRender, GritTexture). Usage: grit_theme_rows.py <app>"""
import pathlib, re, sys
sys.path.insert(0, str(pathlib.Path(__file__).parent))
from grit_theme import SKINS, ACCENT, files, font

ORDER = ['--bg-primary', '--bg-secondary', '--bg-tertiary', '--border-color', '--border-light', '--text-primary',
         '--text-secondary', '--text-muted', '--canvas-bg']
app = pathlib.Path(sys.argv[1])
notes = []
ts = next(p for p in files(app, 'themes.ts') if "['grit-black', 'Grit Black'" in p.read_text())
t = ts.read_text()
if "'grit-matte'" not in t:
    old_accent = re.search(r"DEFAULT_ACCENT\s*=\s*'(#[0-9a-fA-F]{6})'", t).group(1)
    rows = ''.join(f"  ['{tid}', '{sk['label']}', {str(sk['light']).lower()}, [" + ', '.join(f"'{sk['vars'][k]}'" for k in ORDER) + ']],\n'
                   for tid, sk in SKINS.items())
    t = re.sub(r"(export const THEMES[^=]*=\s*\[\n)", lambda m: m.group(1) + rows, t, count=1)
    t = re.sub(r"((?:export )?const DEFAULT_THEME\s*=\s*)'[^']*'", r"\1'grit-matte'", t)
    t = re.sub(r"((?:export )?const DEFAULT_ACCENT\s*=\s*)'[^']*'", rf"\1'{ACCENT}'", t)
    ts.write_text(t)
    notes.append(f'{ts.relative_to(app)}: 3 skins')
    for p in files(app, 'index.html'):
        h = p.read_text()
        if "'grit-black': [0," not in h:
            continue
        brows = ''.join(f"          '{tid}': [{int(sk['light'])}, " + ', '.join(f"'{sk['vars'][k]}'" for k in ORDER) + '],\n'
                        for tid, sk in SKINS.items())
        h = re.sub(r"(var THEMES = \{\n)", lambda m: m.group(1) + brows, h, count=1)
        h = re.sub(r": 'grit-black';", ": 'grit-matte';", h)
        h = h.replace(f"!== '{old_accent}'", f"!== '{ACCENT}'")
        p.write_text(h)
        notes.append(f'{p.relative_to(app)}: first paint')
    for p in files(app, '*.css'):
        c = p.read_text()
        if re.search(rf'--accent(-color)?:\s*{old_accent}', c, re.I):
            p.write_text(re.sub(rf'(--accent(?:-color)?:\s*){old_accent}', rf'\g<1>{ACCENT}', c, flags=re.I))
            notes.append(f'{p.relative_to(app)}: accent')
font(app, notes)
print(app.name + ': ' + '; '.join(notes))
