"""組み上がった PDF の図の範囲で、文字の箱と線（直線・曲線・多角形の辺）の最短距離を測る。
使い方: python3 -I fig_overlap.py <pdf> <page> <x0> <top> <x1> <bottom>   （座標は pt、上から）
出力: 文字ごとに、いちばん近い線までの距離（pt、箱に重なれば 0）。"""
import sys
import math
import pdfplumber

pdf, pg = sys.argv[1], int(sys.argv[2])
X0, T0, X1, B0 = map(float, sys.argv[3:7])


def seg_box_dist(p, q, box):
    # 線分 pq と長方形 box の距離（交われば 0）。細かく刻んで近似
    (x0, t0, x1, b0) = box
    n = max(2, int(math.hypot(q[0] - p[0], q[1] - p[1]) / 0.2))
    best = 1e9
    for i in range(n + 1):
        s = i / n
        x = p[0] + (q[0] - p[0]) * s
        y = p[1] + (q[1] - p[1]) * s
        dx = max(x0 - x, 0, x - x1)
        dy = max(t0 - y, 0, y - b0)
        best = min(best, math.hypot(dx, dy))
    return best


with pdfplumber.open(pdf) as doc:
    page = doc.pages[pg - 1]
    H = page.height
    segs = []
    for obj in page.objects.get("curve", []) + page.objects.get("line", []):
        pts = obj.get("pts") or []
        # pdfplumber の pts は (x, top) の組
        pts = [(float(a), float(b)) for a, b in pts]
        for a, b in zip(pts, pts[1:]):
            if X0 - 5 <= a[0] <= X1 + 5 and T0 - 5 <= a[1] <= B0 + 5:
                segs.append((a, b, obj.get("stroking_color"), obj.get("linewidth")))
    for r in page.objects.get("rect", []):
        x0, t0, x1, b0 = r["x0"], r["top"], r["x1"], r["bottom"]
        if X0 <= x0 <= X1 and T0 <= t0 <= B0:
            for a, b in (((x0, t0), (x1, t0)), ((x1, t0), (x1, b0)), ((x1, b0), (x0, b0)), ((x0, b0), (x0, t0))):
                segs.append((a, b, r.get("stroking_color"), r.get("linewidth")))
    chars = [c for c in page.chars if X0 <= c["x0"] <= X1 and T0 <= c["top"] <= B0]
    print(f"線分 {len(segs)}、文字 {len(chars)}")
    for c in chars:
        box = (c["x0"], c["top"], c["x1"], c["bottom"])
        best = (1e9, None)
        for a, b, col, lw in segs:
            d = seg_box_dist(a, b, box)
            if d < best[0]:
                best = (d, (col, lw, a, b))
        col = best[1][0] if best[1] else None
        print(f"{c['text']!r:6} x={c['x0']:.1f} top={c['top']:.1f} size={c['size']:.1f}  最短 {best[0]:.2f} pt  線の色 {col}")
