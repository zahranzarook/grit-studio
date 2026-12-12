#!/usr/bin/env python3
"""Write a temporary Grit app icon SVG: the Matte Tactile tile from brand/icon-template.svg with a
mark: one capital letter in soft white with a lime 45-degree notch (the wordmark's cut), drawn as outlines from Manrope ExtraBold so it renders the
same everywhere. Placeholder until the Grit icon set is drawn.

    python3 tools/make_icon.py <out.svg> <Letter>      e.g. make_icon.py brand/gritphoto-icon.svg P
Two letters on a square tile is Adobe's icon style; these stay one letter to keep clear of it.
Needs: pip install fonttools brotli
"""
import pathlib
import re
import sys

from fontTools.pens.boundsPen import BoundsPen
from fontTools.pens.svgPathPen import SVGPathPen
from fontTools.pens.transformPen import TransformPen
from fontTools.ttLib import TTFont
from fontTools.varLib.instancer import instantiateVariableFont

ROOT = pathlib.Path(__file__).resolve().parent.parent
FONT = ROOT / 'brand' / 'fonts' / 'manrope-latin-wght-normal.woff2'


def outline(letters, size, weight=800, tracking=-0.02):
    font = instantiateVariableFont(TTFont(FONT), {'wght': weight})
    gs, cmap, upm = font.getGlyphSet(), font.getBestCmap(), font['head'].unitsPerEm
    scale = size / upm
    x, parts, bounds = 0.0, [], BoundsPen(gs)
    for ch in letters:
        name = cmap[ord(ch)]
        pen = SVGPathPen(gs)
        gs[name].draw(TransformPen(pen, (scale, 0, 0, -scale, x, 0)))
        gs[name].draw(TransformPen(bounds, (scale, 0, 0, -scale, x, 0)))
        parts.append(pen.getCommands())
        x += gs[name].width * scale + tracking * size
    return parts, bounds.bounds  # bounds: xmin, ymin, xmax, ymax (y down)


def main():
    out, letters = sys.argv[1], sys.argv[2][:1].upper()
    parts, (x0, y0, x1, y1) = outline(letters, 520)
    dx, dy = 492 - (x0 + x1) / 2, 500 - (y0 + y1) / 2
    paths = f'    <path fill="#E9ECE7" transform="translate({dx:.1f} {dy:.1f})" d="{parts[0]}"/>\n'
    paths += '    <path fill="#83A94B" d="M660 742 L742 660 L742 742 Z"/>\n'  # lime 45-degree notch, bottom right
    glyph = f'  <g id="GLYPH">\n    <!-- Temporary mark "{letters}" until the Grit icon set is drawn -->\n{paths}  </g>\n'
    template = (ROOT / 'brand' / 'icon-template.svg').read_text()
    pathlib.Path(out).write_text(re.sub(r'  <g id="GLYPH".*?</g>\n', glyph, template, flags=re.S))


if __name__ == '__main__':
    main()
