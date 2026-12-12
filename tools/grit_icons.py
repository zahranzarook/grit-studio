#!/usr/bin/env python3
"""Put the final app icons (brand/icons/<gid>.png) everywhere an app icon appears, and take the old ones out.

    python3 tools/grit_icons.py [--dry] [gid ...]

For each app folder (tracked files only) it:

  * rebuilds the Tauri icon set (every platform size, .ico and .icns) from the final art;
  * swaps every raster that is an interim letter icon (found by comparing a small thumbnail with the 45 interim
    renders) and every raster of the old upstream art: icons, logos, marks, favicons, touch and maskable icons,
    store and catalogue icons of the other apps, menu icons, icon sources and masters;
  * draws document-type icons (a page carrying the app icon and the type label) and single-colour tray icons
    from the new art;
  * replaces every inline or standalone SVG of the interim icon with one that carries the final icon.

The app an image stands for is read from its file or folder name (old names included), else the folder's app.
The new art goes into the box the old art filled, so layouts do not move. Screenshots, posters, textures and
sample content are left alone.
"""
import base64
import io
import json
import pathlib
import re
import shutil
import subprocess
import sys

import numpy as np
from PIL import Image, ImageDraw, ImageFont

ROOT = pathlib.Path(__file__).resolve().parent.parent
CACHE = pathlib.Path('/tmp/grit-icon-cache')
RASTER = {'.png', '.webp', '.jpg', '.jpeg', '.ico', '.icns'}
TEXT = {'.svg', '.ts', '.tsx', '.js', '.mjs', '.html', '.css', '.json', '.py', '.rs', '.go', '.md'}
SVG_RE = re.compile(r'<svg\b[^>]*>(?:(?!</svg>).)*?id="[^"]*GLYPH"(?:(?!</svg>).)*?</svg>', re.S)
MONO = '/usr/share/fonts/truetype/jetbrains-mono/JetBrainsMono-Bold.ttf'

GIDS = sorted(p.stem for p in (ROOT / 'brand' / 'icons').glob('*.png'))
UP = json.loads((ROOT / 'tools' / 'upstream.json').read_text())
# names the old art is filed under: upstream repo names and short forms used in other apps' catalogues
ALIAS = {re.sub(r'[^a-z0-9]', '', v['repo'].split('/')[-1].lower()): k for k, v in UP.items()}
ALIAS.update({'formmd': 'gritspace', 'formext': 'gritplugins', 'formslide': 'gritslides', 'fchem': 'gritchem',
              'fcdb': 'gritchem', 'fcrft': 'gritgen', 'formbench': 'neutral'})
NAMES = sorted(list(GIDS) + list(ALIAS), key=len, reverse=True)

ICONY = re.compile(r'(^|[/_.-])(icons?|logos?|marks?|favicon[^/]*|brand|apple-touch[^/]*|app-?icon[^/]*|'
                   r'icon_src|masters?|glyph|splash-icon|tray[^/]*|menubar|mimetypes|documents|apps|menu|'
                   r'appiconset|[^/]*\.icon)([/_.-]|$)', re.I)
SKIP = re.compile(r'(^|/)(node_modules|dist|\.git|\.claude|\.agents|docs/images|docs/guide|shots|heroes|thumbs|'
                  r'media-src|store|polyhaven-textures|textures-ambientcg|fixtures|tests?|examples?|samples?|'
                  r'library/components|library/sections)(/|$)', re.I)


# ---------------------------------------------------------------------------------------------- art


def final(gid):
    """The final icon tile, edge to edge, 1024 px, transparent outside the rounded tile."""
    if gid == 'neutral':  # an app outside the set: the plain Grit tile with a lime square (brand/icon-template.svg)
        out = CACHE / 'neutral.png'
        if not out.exists():
            svg = (ROOT / 'brand' / 'icon-template.svg').read_text()
            svg = re.sub(r'<g id="GLYPH".*?</g>', '<g><rect x="432" y="432" width="160" height="160" rx="28" fill="#83A94B"/></g>', svg, flags=re.S)
            src = CACHE / 'neutral.svg'
            src.write_text(svg)
            subprocess.run(['node', str(ROOT / 'tools' / 'render_icon.js'), str(src), str(CACHE / 'neutral-pad.png'), '1024'],
                           check=True, capture_output=True)
            Image.open(CACHE / 'neutral-pad.png').crop((64, 64, 960, 960)).resize((1024, 1024), Image.LANCZOS).save(out)
        return Image.open(out).convert('RGBA')
    return Image.open(ROOT / 'brand' / 'icons' / f'{gid}.png').convert('RGBA')


def master(gid):
    """The final icon on the interim geometry: a 896 px tile centred in a transparent 1024 canvas."""
    c = Image.new('RGBA', (1024, 1024), (0, 0, 0, 0))
    c.alpha_composite(final(gid).resize((896, 896), Image.LANCZOS), (64, 64))
    return c


def glyph_mask(gid, size):
    """The light parts of the glyph (and its accents) as an alpha mask, for single-colour tray icons."""
    t = np.asarray(final(gid).resize((size * 4, size * 4), Image.LANCZOS)).astype(float)
    rgb, al = t[..., :3], t[..., 3]
    lum = rgb.mean(axis=2)
    sat = rgb.max(axis=2) - rgb.min(axis=2)
    m = ((lum > 120) | (sat > 60)) & (al > 200)
    img = Image.fromarray((m * 255).astype('uint8'))
    bbox = img.getbbox()
    if bbox:
        img = img.crop(bbox)
        w, h = img.size
        s = max(w, h)
        sq = Image.new('L', (s, s), 0)
        sq.paste(img, ((s - w) // 2, (s - h) // 2))
        img = sq
    return img.resize((size, size), Image.LANCZOS)


def document(gid, size, label):
    """A document-type icon: a Soft White page with a folded corner, the app icon and the type label."""
    S = 1024
    im = Image.new('RGBA', (S, S), (0, 0, 0, 0))
    d = ImageDraw.Draw(im)
    x0, y0, x1, y1, fold = 196, 72, 828, 952, 170
    page = [(x0, y0), (x1 - fold, y0), (x1, y0 + fold), (x1, y1), (x0, y1)]
    d.polygon(page, fill=(233, 236, 231, 255))
    d.polygon([(x1 - fold, y0), (x1 - fold, y0 + fold), (x1, y0 + fold)], fill=(216, 208, 190, 255))
    ic = final(gid).resize((380, 380), Image.LANCZOS)
    im.alpha_composite(ic, ((S - 380) // 2, 260 if label else 330))
    if label:
        f = ImageFont.truetype(MONO, 104)
        w = d.textlength(label, font=f)
        d.rounded_rectangle(((S - w) / 2 - 36, 700, (S + w) / 2 + 36, 836), radius=22, fill=(131, 169, 75, 255))
        d.text((S / 2, 768), label, font=f, fill=(16, 18, 17, 255), anchor='mm')
    return im.resize((size, size), Image.LANCZOS)


def folder(gid, size):
    """A folder icon: a graphite folder with a lime tab edge, the app icon on its front."""
    S = 1024
    im = Image.new('RGBA', (S, S), (0, 0, 0, 0))
    d = ImageDraw.Draw(im)
    d.rounded_rectangle((90, 190, 520, 330), radius=40, fill=(107, 143, 61, 255))
    d.rounded_rectangle((90, 250, 934, 860), radius=56, fill=(37, 42, 38, 255))
    d.rounded_rectangle((90, 300, 934, 880), radius=56, fill=(52, 58, 53, 255))
    d.line((130, 302, 894, 302), fill=(131, 169, 75, 255), width=10)
    ic = final(gid).resize((420, 420), Image.LANCZOS)
    im.alpha_composite(ic, ((S - 420) // 2, 380))
    return im.resize((size, size), Image.LANCZOS)


def tauri_set(gid):
    d = CACHE / 'tauri' / gid
    if not (d / 'icon.icns').exists():
        shutil.rmtree(d, ignore_errors=True)
        d.mkdir(parents=True)
        src = CACHE / 'master' / f'{gid}.png'
        src.parent.mkdir(parents=True, exist_ok=True)
        master(gid).save(src)
        subprocess.run(['npx', '-y', '@tauri-apps/cli@2', 'icon', str(src), '-o', str(d)], check=True,
                       capture_output=True)
    return {p.name: p for p in d.iterdir() if p.is_file()}


def interim_refs():
    refs = {}
    for g in GIDS:
        out = CACHE / 'interim' / f'{g}.png'
        if not out.exists():
            out.parent.mkdir(parents=True, exist_ok=True)
            subprocess.run(['node', str(ROOT / 'tools' / 'render_icon.js'), str(ROOT / 'brand' / f'{g}-icon.svg'),
                            str(out), '256'], check=True, capture_output=True)
        r = Image.open(out).convert('RGBA')
        refs[g] = (thumb(r), thumb(r.crop((16, 16, 240, 240))))
    return refs


def thumb(img):
    a = np.asarray(img.convert('RGBA').resize((32, 32), Image.BILINEAR)).astype(float)
    return a[..., :3] * (a[..., 3:] / 255.0)


def webp_uri(gid, size):
    b = io.BytesIO()
    master(gid).resize((size, size), Image.LANCZOS).save(b, 'WEBP', quality=90, method=6)
    return 'data:image/webp;base64,' + base64.b64encode(b.getvalue()).decode()


def svg_for(gid, open_tag, size):
    """An SVG of the final icon that keeps the original element's own attributes (class, width, height, aria)."""
    attrs = re.sub(r'^<svg\b|>$', '', open_tag.strip())
    attrs = re.sub(r'\s(viewBox|xmlns(:xlink)?|preserveAspectRatio)="[^"]*"', '', attrs).rstrip('/ ')
    return (f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1024 1024"{attrs}>'
            f'<image href="{webp_uri(gid, size)}" width="1024" height="1024"/></svg>')


# ---------------------------------------------------------------------------------------------- matching


SOURCES = {'deck': 'gritslides', 'design': 'gritlayout', 'pdf': 'gritpdf', 'more': 'neutral'}


def gid_for(rel, host):
    """The app an image stands for: from its file name, then its folders, else the app it lives in."""
    parts = rel.lower().split('/')
    m = re.search(r'icon_src/sources/([a-z]+)\.png$', rel.lower())
    if m and m.group(1) in SOURCES:
        return SOURCES[m.group(1)]
    for part in [parts[-1]] + parts[-2:0:-1]:
        flat = re.sub(r'[^a-z0-9]', '', part.rsplit('.', 1)[0] if part == parts[-1] else part)
        for n in NAMES:
            if n in flat:
                return ALIAS.get(n, n)
    return host


def load(p):
    try:  # ICO and ICNS open at their largest size
        im = Image.open(p)
        im.load()
        return im
    except Exception:
        return None


def place(old, art):
    """Draw `art` (a square tile with transparent corners) where the old image's artwork sat."""
    w, h = old.size
    o = old.convert('RGBA')
    a = np.asarray(o)[..., 3]
    opaque = (a > 250).mean() > 0.97
    out = Image.new('RGBA', (w, h), (0, 0, 0, 0))
    if opaque:
        corner = o.getpixel((0, 0))
        out = Image.new('RGBA', (w, h), corner[:3] + (255,))
        out.alpha_composite(art.resize((w, h), Image.LANCZOS))
        return out
    bbox = Image.fromarray(((a > 24) * 255).astype('uint8')).getbbox() or (0, 0, w, h)
    bw = bbox[2] - bbox[0]
    bh = bbox[3] - bbox[1]
    s = max(1, min(bw, h - bbox[1]) if bh > bw else bw)
    s = min(s, w, h)
    x = bbox[0] + (bw - s) // 2
    y = bbox[1]
    x, y = max(0, min(x, w - s)), max(0, min(y, h - s))
    out.alpha_composite(art.resize((s, s), Image.LANCZOS), (x, y))
    return out


def save(img, p, old):
    ext = p.suffix.lower()
    if ext in ('.jpg', '.jpeg'):
        bg = Image.new('RGB', img.size, (16, 18, 17))
        bg.paste(img, mask=img)
        bg.save(p, quality=92)
    elif ext == '.webp':
        img.save(p, 'WEBP', quality=90, method=6)
    elif ext == '.ico':
        sizes = [s for s in (16, 24, 32, 48, 64, 128, 256) if s <= img.size[0]] or [img.size[0]]
        img.save(p, sizes=[(s, s) for s in sizes])
    elif ext == '.icns':
        img.resize((1024, 1024), Image.LANCZOS).save(p)
    else:
        if old.mode in ('L', 'LA', 'P') and old.mode != 'RGBA':
            pass
        img.save(p, optimize=True)


def is_interim(im, refs):
    t = thumb(im)
    best = min(min(np.abs(t - a).mean(), np.abs(t - b).mean()) for a, b in refs.values())
    return best < (8 if im.size[0] <= 20 else 3)


def tray_like(rel):
    n = rel.lower()
    return bool(re.search(r'(^|/)(tray[^/]*|[^/]*template[^/]*|menubar/[^/]*)\.png$', n))


def doc_like(rel):
    n = rel.lower()
    return bool(re.search(r'/(documents|mimetypes)/|document_icon|/fcrft\.(ico|icns)$', n))


def doc_label(rel, gid):
    name = rel.lower().split('/')[-1].rsplit('.', 1)[0]
    m = re.match(r'([a-z]+)', name)
    if m and m.group(1) in ('fchem', 'fcdb', 'fcrft'):
        return m.group(1).upper()
    if 'project' in name or 'document' in name:
        return 'PROJECT'
    return gid.replace('grit', '').upper()[:6]


def handle_raster(p, rel, host, refs, tset, dry):
    im = load(p)
    if im is None:
        return None
    w, h = im.size
    if w != h or w < 12:
        return None
    gid = gid_for(rel, host)
    interim = is_interim(im, refs)
    if not interim:
        if SKIP.search(rel) or not (ICONY.search(rel) or gid_for(rel.split('/')[-1], None)):
            return None
    if dry:
        return gid
    ext = p.suffix.lower()
    if tray_like(rel):
        o = np.asarray(im.convert('RGBA')).astype(float)
        vis = o[..., 3] > 40
        col = tuple(int(c) for c in (np.median(o[vis][:, :3], axis=0) if vis.any() else (0, 0, 0)))
        m = glyph_mask(gid if gid != 'neutral' else host, int(w * 0.86))
        out = Image.new('RGBA', (w, h), col + (0,))
        layer = Image.new('RGBA', m.size, col + (255,))
        layer.putalpha(m)
        out.alpha_composite(layer, ((w - m.size[0]) // 2, (h - m.size[1]) // 2))
        out.save(p, optimize=True)
        return gid
    if doc_like(rel):
        save(document(gid, w, doc_label(rel, gid)), p, im)
        return gid
    if 'folder_icon' in rel.lower():
        save(folder(gid, w), p, im)
        return gid
    if ext == '.icns' and gid == host and 'src-tauri' in rel:
        shutil.copyfile(tset['icon.icns'], p)
        return gid
    if ext == '.ico' and gid == host and 'src-tauri' in rel:
        shutil.copyfile(tset['icon.ico'], p)
        return gid
    art = final(gid)
    if interim:
        # interim icons are a 896 tile in a 1024 canvas, or the tile edge to edge
        t = thumb(im)
        a, b = refs.get(gid, next(iter(refs.values())))
        edge = np.abs(t - b).mean() < np.abs(t - a).mean()
        new = art.resize((w, h), Image.LANCZOS) if edge else master(gid).resize((w, h), Image.LANCZOS)
    else:
        new = place(im, art)
    save(new, p, im)
    return gid


def tracked(app):
    out = subprocess.run(['git', 'ls-files', '-z', app], cwd=ROOT, capture_output=True, check=True).stdout
    return [p for p in out.decode().split('\0') if p]


def run(host, refs, dry=False):
    tset = tauri_set(host)
    n_tauri = n_raster = n_svg = 0
    changed = []
    for rel in tracked(host):
        p = ROOT / rel
        ext = p.suffix.lower()
        in_tauri = p.parent.name == 'icons' and p.parent.parent.name.startswith('src-tauri')
        if in_tauri and p.name in tset and ext in RASTER:
            if not dry:
                shutil.copyfile(tset[p.name], p)
            n_tauri += 1
        elif ext in RASTER:
            g = handle_raster(p, rel, host, refs, tset, dry)
            if g:
                n_raster += 1
                changed.append((rel, g))
        elif ext in TEXT:
            try:
                s = p.read_text()
            except (UnicodeDecodeError, OSError):
                continue
            if 'GLYPH' not in s:
                continue
            gid = gid_for(rel, host) if ext == '.svg' else host
            gid = host if gid == 'neutral' else gid
            size = 512 if ext == '.svg' and '/assets/' in f'/{rel}' else 256

            def rep(m):
                return svg_for(gid, re.match(r'<svg\b[^>]*>', m.group(0)).group(0), size)
            new, k = SVG_RE.subn(rep, s)
            if k:
                if not dry:
                    p.write_text(new)
                n_svg += k
                changed.append((rel, gid))
    print(f'{host}: tauri {n_tauri}, images {n_raster}, svg {n_svg}', flush=True)
    return changed


if __name__ == '__main__':
    args = sys.argv[1:]
    dry = '--dry' in args
    gids = [a for a in args if a != '--dry'] or GIDS
    refs = interim_refs()
    log = []
    for g in gids:
        log += run(g, refs, dry)
    if dry:
        for rel, g in log:
            print(f'  {g:13} {rel}')
