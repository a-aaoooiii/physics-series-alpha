#!/usr/bin/env python3
"""PDF のページを、横に並べた1枚の画像にする（組み上がりを目で見るための道具。日本語版でも英語版でも使える）。

使い方: python3 tools/sheet.py 組んだもの.pdf 出力.png 1-3 [解像度]
        ページは 1,2,3 か 4-6 の形。1枚に3ページまでが見やすい。解像度は省くと 100 dpi
"""
import sys

import pymupdf
from PIL import Image


def main():
    pdf, out, pages = sys.argv[1:4]
    dpi = int(sys.argv[4]) if len(sys.argv) > 4 else 100
    nums = []
    for x in pages.split(","):
        a, _, b = x.partition("-")
        nums += range(int(a), int(b or a) + 1)
    d = pymupdf.open(pdf)
    ims = []
    for n in nums:
        if n > len(d):
            break
        px = d[n - 1].get_pixmap(dpi=dpi)
        ims.append(Image.frombytes("RGB", (px.width, px.height), px.samples))
    if not ims:
        raise SystemExit(f"ページがありません（全{len(d)}ページ）")
    sheet = Image.new("RGB", (sum(i.width for i in ims) + 8 * (len(ims) - 1), max(i.height for i in ims)), (120, 120, 120))
    x = 0
    for i in ims:
        sheet.paste(i, (x, 0))
        x += i.width + 8
    sheet.save(out)
    print(f"{out}（全{len(d)}ページのうち {pages}）")


if __name__ == "__main__":
    main()
