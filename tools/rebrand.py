#!/usr/bin/env python3
"""Rebrand one FormAI app folder into its Grit name, in place.

    python3 tools/rebrand.py <app-folder> [--dry-run]

What it changes, in file contents and in file and folder names:
  - every Form app name (FormCut, formcut, FORMCUT ...) to its Grit name, so links
    between apps follow too
  - FormAI / the form family / form suite -> Grit Studio
  - formai.studio / formai.tools -> grittech.io
  - links to the upstream app repos -> the grit-studio repo (so update checks no
    longer reach the FormAI releases)
  - bundle ids nodemode.<app> -> io.grittech.<gritid>

What it never touches (the open-source licences require these to stay intact):
  - LICENSE*, NOTICE*, LICENSES*, THIRD-PARTY-NOTICES*, CREDITS*, USE_POLICY.md,
    and folders named licenses / licence-texts / third_party / vendor / node_modules
  - any line holding a copyright or SPDX notice
  - links to zahranzarook/grit-binaries (the apps download FFmpeg and other
    tools from there; repoint them once Grit hosts its own copy)
  - binary files
"""
import os
import re
import sys

# Form repo suffix -> (grit id, display name). Suffix is what follows "form".
APPS = {
    'md': ('gritspace', 'GritSpace'),          # form.md, handled separately
    'portal': ('gritstudio', 'Grit Studio'),
    'fabric': ('grittailor', 'GritTailor'),
    'cut': ('gritcut', 'GritCut'),
    'sculpt': ('gritsculpt', 'GritSculpt'),
    'cad': ('gritcad', 'GritCAD'),
    'morpheus': ('gritanimate', 'GritAnimate'),
    'vis': ('gritphoto', 'GritPhoto'),
    'vfx': ('gritfx', 'GritFX'),
    'ref': ('gritboard', 'GritBoard'),
    'at': ('gritchat', 'GritChat'),            # FormAT, case-sensitive (never "format")
    'mcp': ('gritconnect', 'GritConnect'),
    'web': ('gritsite', 'GritSite'),
    'tools': ('gritconvert', 'GritConvert'),
    'pdf': ('gritpdf', 'GritPDF'),
    'wav': ('gritaudio', 'GritAudio'),
    'skills': ('gritskills', 'GritSkills'),
    'txt': ('gritwriter', 'GritWriter'),
    'craft': ('gritgen', 'GritGen'),
    'deck': ('gritslides', 'GritSlides'),
    'lit': ('gritraw', 'GritRaw'),
    'design': ('gritlayout', 'GritLayout'),
    'encoder': ('gritencode', 'GritEncode'),
    'substrate': ('gritcode', 'GritCode'),
    'path': ('gritvector', 'GritVector'),
    'cel': ('gritsheets', 'GritSheets'),
    'surface': ('grittexture', 'GritTexture'),
    'dam': ('gritlibrary', 'GritLibrary'),
    'publisher': ('gritpublish', 'GritPublish'),
    'slot': ('gritmemory', 'GritMemory'),
    'rec': ('gritrecord', 'GritRecord'),
    'tray': ('gritdock', 'GritDock'),
    'rig': ('gritrig', 'GritRig'),
    'promo': ('gritpromo', 'GritPromo'),
    'shot': ('gritrender', 'GritRender'),
    'net': ('gritnetwork', 'GritNetwork'),
    'blocks': ('gritbricks', 'GritBricks'),
    'ext': ('gritplugins', 'GritPlugins'),     # form.ext, handled separately
    'depth': ('gritdepth', 'GritDepth'),
    'ledger': ('gritaccounts', 'GritAccounts'),
    'chem': ('gritchem', 'GritChem'),
    'avatar': ('gritavatar', 'GritAvatar'),
    'cite': ('gritcite', 'GritCite'),
    'bridge': ('gritbridge', 'GritBridge'),    # Comfy-FormBridge-Suite
    'social': ('gritsocial', 'GritSocial'),
}
UPSTREAM_REPO = {  # repo name on github.com/zahranzarook -> grit id
    'form.md': 'gritspace', 'form.ext': 'gritplugins', 'Comfy-FormBridge-Suite': 'gritbridge',
    **{('form' + s): g for s, (g, _) in APPS.items() if s not in ('md', 'ext', 'bridge')},
}
GRIT_REPO = 'https://github.com/zahranzarook/grit-studio'

PROTECTED_NAME = re.compile(r'^(LICEN[CS]E|NOTICE|LICENSES|THIRD[-_]PARTY|CREDITS|USE_POLICY)', re.I)
PROTECTED_DIRS = {'licenses', 'licence-texts', 'license-texts', 'third_party', 'vendor', 'node_modules', '.git'}
CODE_EXT = ('.py', '.ts', '.tsx', '.js', '.mjs', '.cjs', '.rs', '.go', '.sh', '.toml', '.json', '.yml', '.yaml')
LEGAL_LINE = re.compile(r'copyright|\(c\) 20|©|SPDX-', re.I)
# Download hosts the apps use at run time (FFmpeg and other tools), plus the build pipeline: left as they are.
KEEP_URL = re.compile(r'nodemode-dev/(?:formai-binaries|form[a-z]*-binaries|formcompiler|formadaptor)[^\s"\'<>)\]`]*', re.I)


def styled(match_text, gid, display):
    """Keep the casing style of what was there: formcut -> gritcut, FORMCUT -> GRITCUT, FormCut -> GritCut."""
    if match_text.isupper():
        return gid.upper().replace(' ', '_')
    if match_text.islower():
        return gid
    return display


suffixes = sorted((s for s in APPS if s not in ('md', 'ext', 'at')), key=len, reverse=True)
# "form" at a word start (any case), or "Form" inside camelCase; then the app suffix; then no lowercase letter.
APP_RE = re.compile(
    r'(?:(?<![A-Za-z0-9])[Ff][Oo][Rr][Mm]|(?<=[a-z0-9])Form)(' + '|'.join(suffixes) + r')(?-i:(?![a-z]))', re.I)
# FormAT only exactly as written (format, FORMAT and Format are ordinary words).
AT_RE = re.compile(r'(?<![A-Za-z0-9])([Ff]orm)AT(?![A-Za-z])')
LOOSE_RE = re.compile(r'(?<![A-Za-z0-9])([Ff][Oo][Rr][Mm](' + '|'.join(suffixes) + r'))(?=[a-zà-ž])', re.I)
# Lowercase compounds such as formchemdocument or formrecclient: renamed only when what follows the app name is
# made of these code words, so ordinary words that merely start the same way (Norwegian "formvisning") stay.
TAIL_WORDS = sorted({
    's', 'es', 'd', 'document', 'dict', 'state', 'mount', 'contract', 'dock', 'client', 'role', 'desktop', 'error',
    'url', 'project', 'data', 'link', 'shared', 'player', 'agent', 'kind', 'video', 'exception', 'broadcast',
    'plugin', 'perf', 'version', 'status', 'path', 'splash', 'done', 'ocr', 'engine', 'app', 'home', 'dir', 'file',
    'files', 'config', 'cache', 'log', 'logs', 'test', 'tests', 'session', 'server', 'window', 'host', 'api', 'key',
    'token', 'render', 'media', 'store', 'settings', 'native', 'core', 'ui', 'main', 'frame', 'events', 'event',
    'bundle', 'sidecar', 'worker', 'export', 'import', 'share', 'demo', 'cli', 'daemon', 'film', 'grade', 'deliver',
    'boot', 'banner', 'install', 'portable', 'mobile', 'web', 'desk', 'mcp', 'lib', 'pkg', 'types', 'model', 'models',
}, key=len, reverse=True)
TAIL_RE = re.compile(r'(?<![A-Za-z0-9])(form(' + '|'.join(suffixes) + r'))((?:' + '|'.join(TAIL_WORDS) + r')+)(?![a-z])')
MD_RE = re.compile(r'(?<![A-Za-z0-9/._-])form\.md(?![A-Za-z0-9])', re.I)
EXT_RE = re.compile(r'(?<![A-Za-z0-9/._-])form\.ext(?![A-Za-z0-9-])', re.I)
FAMILY_RE = re.compile(r'the FormAI family of apps|the FormAI family|FormAI family|the form family|the Form family'
                       r'|form family|Form family|the form suite|form suite|Form suite', re.I)
FORMAI_RE = re.compile(r'(?<![A-Za-z0-9])(FormAI|Formai|FORMAI|formai)(?![a-z])')
SITE_RE = re.compile(r'(?:media\.)?formai\.(studio|tools)', re.I)
BUNDLE_RE = re.compile(r'\bnodemode\.form([a-z]+)\b', re.I)
REPO_URL_RE = re.compile(r'(?:https?://)?(github\.com/|raw\.githubusercontent\.com/)?nodemode-dev/(' + '|'.join(
    re.escape(r) for r in sorted(UPSTREAM_REPO, key=len, reverse=True)) + r')(?![A-Za-z0-9-])(\.git)?(/[^\s"\'<>)\]`]*)?', re.I)


# the family's own words for itself: "Form apps", "the Form family", "Form Extension Contract"
FAMILY_WORDS_RE = re.compile(r'\bForm (apps?|family|Extension Contract)\b')
UI_BRAND = [
    ('by nodemode.ai', 'by GRIT'), ('by NodeMode.ai', 'by GRIT'),
    ('FORM-DARK', 'Grit Black'), ('form-dark', 'grit-black'), ('Form-Dark', 'Grit Black'),
    ('NodeMode Dark', 'Classic Dark'), ('nodemode-dark', 'classic-dark'),
    ('NodeMode design system', 'Grit Studio design system'), ('nodemode design system', 'Grit Studio design system'),
]


def rebrand_text(s):
    keep = {}

    def stash(m):
        key = f'\x00{len(keep)}\x00'
        keep[key] = m.group(0)
        return key
    s = KEEP_URL.sub(stash, s)

    def repo_url(m):
        host, name, dotgit, rest = m.group(1), m.group(2), m.group(3), m.group(4) or ''
        gid = next(g for r, g in UPSTREAM_REPO.items() if r.lower() == name.lower())
        if host and host.lower().startswith('raw.'):  # raw/<branch>/path -> raw/main/<gid>/path
            parts = rest.split('/', 2)
            return 'https://raw.githubusercontent.com/zahranzarook/grit-studio/main/' + gid + (
                '/' + parts[2] if len(parts) > 2 else '')
        if not host:  # "zahranzarook/grit-studio" written as owner/repo
            return 'zahranzarook/grit-studio' + (dotgit or '') + rest
        if dotgit:
            return GRIT_REPO + '.git' + rest
        if rest.startswith(('/releases', '/issues', '/pulls', '/discussions', '/security', '/actions')):
            return GRIT_REPO + rest
        if rest.startswith(('/blob/', '/tree/')):  # /blob/<branch>/path -> /blob/main/<gid>/path
            parts = rest.split('/', 3)
            return f'{GRIT_REPO}/{parts[1]}/main/{gid}' + ('/' + parts[3] if len(parts) > 3 else '')
        return f'{GRIT_REPO}/tree/main/{gid}'
    s = REPO_URL_RE.sub(repo_url, s)
    s = SITE_RE.sub('grittech.io', s)
    s = BUNDLE_RE.sub(lambda m: 'io.grittech.' + APPS.get(m.group(1).lower(), ('grit' + m.group(1).lower(),))[0], s)
    s = FAMILY_RE.sub('Grit Studio', s)
    # Branding inside the interfaces. "NodeMode" on its own stays: in these apps it also names a separate
    # NodeMode app they can send work to, and renaming that integration would mislabel it.
    for a, b in UI_BRAND:
        s = s.replace(a, b)
    s = FAMILY_WORDS_RE.sub(lambda m: 'Grit ' + m.group(1), s)
    s = MD_RE.sub('GritSpace', s)
    s = EXT_RE.sub('GritPlugins', s)
    s = AT_RE.sub(lambda m: 'gritchat' if m.group(1) == 'form' else 'GritChat', s)
    s = APP_RE.sub(lambda m: styled(m.group(0), *APPS[m.group(1).lower()]), s)
    s = TAIL_RE.sub(lambda m: APPS[m.group(2)][0] + (
        '' if m.group(3) == 's' and APPS[m.group(2)][0].endswith('s') else m.group(3)), s)
    s = FORMAI_RE.sub(lambda m: {'FormAI': 'Grit Studio', 'Formai': 'Grit Studio', 'FORMAI': 'GRITSTUDIO'}.get(
        m.group(1), 'gritstudio'), s)
    for k, v in keep.items():
        s = s.replace(k, v)
    return s


COPYRIGHT_RE = re.compile(r'(?:Copyright|\(c\)|©)\s*(?:\(c\)\s*|©\s*)?\d{4}(?:\s*[-–]\s*\d{4})?[^"\'`\n]*?(?:Inc\.|LLC|Ltd\.?|FZE|(?=["\'`\n])|$)', re.I)


def rebrand_line(line, relaxed=False):
    if 'SPDX-' in line or 'Based on form' in line or 'rebranded build of' in line or 'Based on Comfy-' in line:  # SPDX tags and Grit's own attribution lines
        return line
    keep = {}

    def stash(m):
        key = f'\x01{len(keep)}\x01'
        keep[key] = m.group(0)
        return key
    s = COPYRIGHT_RE.sub(stash, line)
    s = rebrand_text(s)
    if relaxed:  # translations: inflected forms such as "formcuta"
        s = LOOSE_RE.sub(lambda m: styled(m.group(1), *APPS[m.group(2).lower()]), s)
    for k, v in keep.items():
        s = s.replace(k, v)
    return s


def rebrand_file_text(text, relaxed=False):
    return ''.join(rebrand_line(l, relaxed) for l in text.splitlines(keepends=True))


def is_binary(path):
    with open(path, 'rb') as f:
        return b'\x00' in f.read(8192)


def rename_part(name):
    if PROTECTED_NAME.match(name):
        return name
    new = APP_RE.sub(lambda m: styled(m.group(0), *APPS[m.group(1).lower()]), name)
    new = AT_RE.sub(lambda m: 'gritchat' if m.group(1) == 'form' else 'GritChat', new)
    new = FORMAI_RE.sub(lambda m: 'gritstudio' if m.group(1).islower() else 'GritStudio', new)
    return new


def main():
    root = sys.argv[1]
    dry = '--dry-run' in sys.argv
    changed_files = mentions = 0
    for dirpath, dirnames, filenames in os.walk(root):
        dirnames[:] = [d for d in dirnames if d.lower() not in PROTECTED_DIRS]
        for fn in filenames:
            if PROTECTED_NAME.match(fn) and not fn.endswith(CODE_EXT):  # licence texts, not the scripts that write them
                continue
            p = os.path.join(dirpath, fn)
            if os.path.islink(p) or is_binary(p):
                continue
            try:
                with open(p, encoding='utf-8', newline='') as f:
                    text = f.read()
            except UnicodeDecodeError:
                continue
            relaxed = any(k in p.replace(os.sep, '/') for k in ('/locales/', '/i18n/', '/lang/'))
            new = rebrand_file_text(text, relaxed)
            if new != text:
                changed_files += 1
                mentions += sum(1 for a, b in zip(text.split(), new.split()) if a != b)
                if not dry:
                    with open(p, 'w', encoding='utf-8', newline='') as f:
                        f.write(new)
    renamed = 0
    for dirpath, dirnames, filenames in os.walk(root, topdown=False):
        if any(part.lower() in PROTECTED_DIRS for part in os.path.relpath(dirpath, root).split(os.sep)):
            continue
        for name in filenames + dirnames:
            new = rename_part(name)
            if new != name:
                renamed += 1
                if not dry:
                    os.rename(os.path.join(dirpath, name), os.path.join(dirpath, new))
    print(f'{root}: {changed_files} files edited, ~{mentions} words changed, {renamed} paths renamed'
          + (' (dry run)' if dry else ''))


if __name__ == '__main__':
    main()
