#!/usr/bin/env python3
"""Cut the app tile out of a generated icon render (tile on a dark backdrop, name label below) and save it as a
1024px PNG with a transparent outside.  Usage: cut_icon.py <render.jpg> <out.png>"""
import sys
import numpy as np
from PIL import Image, ImageDraw, ImageFilter
from scipy import ndimage


def tile_box(im):
    g = np.asarray(im.convert('L')).astype(int)
    h, w = g.shape
    bg = np.median(np.concatenate([g[:15].ravel(), g[-15:].ravel(), g[:, :15].ravel(), g[:, -15:].ravel()]))
    m = g > bg + 9
    m[int(h * 0.80):] = False  # the name label sits below the tile
    m = ndimage.binary_opening(m, iterations=2)
    m = ndimage.binary_fill_holes(m)
    lab, n = ndimage.label(m)
    k = int(np.argmax(ndimage.sum(m, lab, range(1, n + 1)))) + 1
    ys, xs = np.where(lab == k)
    x0, x1, y0, y1 = xs.min(), xs.max(), ys.min(), ys.max()
    # the sides and the top edge are crisp; the bottom fades into the backdrop, so the tile is the square that
    # hangs from the top edge across the full width
    s = x1 - x0 + 1
    top = int(np.median([ys[xs == x].min() for x in range(x0 + s // 3, x1 - s // 3) if (xs == x).any()]))
    return (int(x0), top, int(x0 + s), top + s)


def cut(src, out, size=1024):
    im = Image.open(src).convert('RGB')
    box = tile_box(im)
    t = im.crop(box).resize((size, size), Image.LANCZOS).filter(ImageFilter.UnsharpMask(2, 60, 2))
    big = size * 4
    mask = Image.new('L', (big, big), 0)
    ImageDraw.Draw(mask).rounded_rectangle((6, 6, big - 6, big - 6), radius=int(big * 0.225), fill=255)
    t.putalpha(mask.resize((size, size), Image.LANCZOS))
    t.save(out)
    return box


if __name__ == '__main__':
    print(cut(sys.argv[1], sys.argv[2]))
