// 読み物第12巻の図（CeTZ）
// 曲線はすべて式から描く。式と、図に書いた数は checks/check_r12.py で確かめる。
// 色の意味は本編第12巻と同じ：実際の動き・本当の形＝青、くらべる動き・形＝橙の破線、もう1つのずらし方＝緑の破線、
// 張力＝赤、重力＝青の矢印、つり合いの点・停留の点＝赤い点。形や動き方につける数（汎関数・作用）＝紫。
// 章のファイルからは、使う図の名前だけを import する（companion.typ の部品を上書きしないように）。

#import "@preview/cetz:0.5.3"
#import "/template/common/physics.typ": c
#import "/template/common/figs.typ": arr, curve, lab, xy-axes, fplot

#let ax = (paint: c.sub, thickness: 0.5pt)
#let axm = (end: "stealth", fill: c.sub, scale: 0.4)
#let rod = (paint: c.sub.darken(30%), thickness: 0.9pt)
#let cosh(u) = (calc.exp(u) + calc.exp(-u)) / 2
#let sinh(u) = (calc.exp(u) - calc.exp(-u)) / 2

// ── 見取り図（はじめに図0.1、おわりに図0.2）─────────────────
// route: true のとき、この巻でたどった道を、章の番号つきの太い線で重ねる
#let map-draw(route: false) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let hh = 0.46
  let node(p, w, body, col, fc) = {
    rect((p.at(0) - w, p.at(1) - hh), (p.at(0) + w, p.at(1) + hh), radius: 0.12, fill: fc, stroke: (paint: col, thickness: 1pt))
    content(p, box(width: 2 * w * 1cm, align(center, par(leading: 0.4em, first-line-indent: 0em, justify: false, text(size: 9pt, weight: "bold", fill: col, body)))))
  }
  let (xa, xb, xc, xd) = (0, 4.15, 8.05, 12.0)
  let (y1, y2, y3) = (0, -1.7, -3.4)
  let (wa, wb, wc, wd) = (1.15, 1.15, 1.35, 1.3)
  let (e1, e2) = (6.3, 10.2)
  let st = (paint: c.sub, thickness: 0.8pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  if route {
    let rt = (paint: c.purple.transparentize(50%), thickness: 5pt, cap: "round")
    for y in (y1, y2) {
      line((xa + wa, y), (xb - wb, y), stroke: rt)
      line((xb + wb, y), (xc - wc, y), stroke: rt)
      line((xc + wc, y), (xd - wd, y), stroke: rt)
    }
    line((xa, y1 - hh), (xa, y2 + hh), stroke: rt)
    line((xa, y3 + hh), (xa, y2 - hh), stroke: rt)
    line((xc - 0.55, y2 - hh), (e1 + 0.45, y3 + hh), stroke: rt)
    line((xc + 0.55, y2 - hh), (e2 - 0.45, y3 + hh), stroke: rt)
  }
  node((xa, y1), wa, [形 $y(x)$], c.orange, c.orange-l)
  node((xb, y1), wb, [汎関数 $J[y]$], c.purple, c.purple-l)
  node((xc, y1), wc, [オイラー-ラグ\ ランジュ方程式], c.ink, white)
  node((xd, y1), wd, [針金・膜・鎖の\ 本当の形], c.blue, c.blue-l)
  node((xa, y2), wa, [動き方 $q(t)$], c.orange, c.orange-l)
  node((xb, y2), wb, [作用 $S$], c.purple, c.purple-l)
  node((xc, y2), wc, [ラグランジュ\ 方程式], c.ink, white)
  node((xd, y2), wd, [実際の動き], c.blue, c.blue-l)
  node((xa, y3), wa, [一般化座標 $q$], c.ink, white)
  node((e1, y3), 1.15, [変わらない量], c.green, c.green-l)
  node((e2, y3), 1.15, [拘束力], c.red, c.red-l)
  let harr(p, q, y, tx) = {
    line((p + 0.08, y), (q - 0.08, y), stroke: st, mark: mk)
    content(((p + q) / 2, y + 0.12), anchor: "south", lab(size: 8pt)[#tx])
  }
  harr(xa + wa, xb - wb, y1, [点数を足す])
  harr(xb + wb, xc - wc, y1, [停留])
  harr(xc + wc, xd - wd, y1, [解く])
  harr(xa + wa, xb - wb, y2, [$T - U$ を足す])
  harr(xb + wb, xc - wc, y2, [停留])
  harr(xc + wc, xd - wd, y2, [解く])
  line((xa, y1 - hh - 0.08), (xa, y2 + hh + 0.08), stroke: st, mark: mk)
  content((xa + 0.2, (y1 + y2) / 2), anchor: "west", lab(size: 8pt)[場所 $x$ を時刻 $t$ に、形を動き方に])
  line((xa, y3 + hh + 0.08), (xa, y2 - hh - 0.08), stroke: st, mark: mk)
  content((xa + 0.2, (y2 + y3) / 2), anchor: "west", lab(size: 8pt)[場所を言う数を選ぶ])
  line((xc - 0.55, y2 - hh - 0.06), (e1 + 0.45, y3 + hh + 0.08), stroke: st, mark: mk)
  content((xc - 1.25, (y2 + y3) / 2 + 0.05), anchor: "east", lab(size: 8pt)[入っていない座標])
  line((xc + 0.55, y2 - hh - 0.06), (e2 - 0.45, y3 + hh + 0.08), stroke: st, mark: mk)
  content((xc + 1.4, (y2 + y3) / 2 + 0.05), anchor: "west", lab(size: 8pt)[条件に $lambda$ をかけて足す])
  if route {
    let tag(p, n) = {
      circle(p, radius: 0.2, fill: c.purple, stroke: none)
      content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
    }
    tag((-0.4, (y2 + y3) / 2), 1)
    tag(((xb + wb + xc - wc) / 2, y1 + 0.72), 2)
    tag(((xc + wc + xd - wd) / 2, y1 + 0.72), 3)
    tag(((xb + wb + xc - wc) / 2, y2 + 0.72), 4)
    tag(((e1 + e2) / 2, y3 + 0.35), 5)
    tag(((xc + wc + xd - wd) / 2, y2 + 0.72), 6)
  }
})
#let figmap = map-draw(route: false)
#let figmap2 = map-draw(route: true)

// ── 第1章 ─────────────────────────────────────────────
// 図1.1：長さ 1.0 m の振り子。おもりは (0.60, −0.80) m、sin θ = 0.60、cos θ = 0.80（θ ≈ 37°）
#let th11 = calc.asin(0.6)
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let l = 2.6
  let (bx, by) = (l * 0.6, -l * 0.8)
  let dsh = (paint: c.sub, thickness: 0.4pt, dash: "dashed")
  // 左：x と y
  line((-1.7, 0), (2.9, 0), stroke: ax, mark: axm)
  line((0, -3.0), (0, 0.55), stroke: ax, mark: axm)
  content((2.96, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 0.6), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  arc((0, 0), start: -125deg, stop: -25deg, radius: l, anchor: "origin", stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  line((0, 0), (bx, by), stroke: rod)
  line((bx, by), (bx, 0), stroke: dsh)
  line((bx, by), (0, by), stroke: dsh)
  arr((bx, by), (bx - 0.95 * 0.6, by + 0.95 * 0.8), color: c.red, w: 1.1pt)
  arr((bx, by), (bx, by - 0.95), color: c.blue, w: 1.1pt)
  circle((bx, by), radius: 0.13, fill: c.sub.darken(40%), stroke: none)
  content((bx - 0.62, by + 0.62), anchor: "east", lab(size: 8pt, fill: c.red)[張力 ？])
  content((bx + 0.12, by - 0.85), anchor: "west", lab(size: 8pt, fill: c.blue)[重力])
  content((bx, 0.1), anchor: "south", lab(size: 8pt)[$0.60$])
  content((-0.1, by), anchor: "east", lab(size: 8pt)[$-0.80$])
  content((-0.1, 0.1), anchor: "south-east", lab(size: 8pt, fill: c.sub)[支点])
  content((l * calc.cos(-27deg) + 0.12, l * calc.sin(-27deg) - 0.1), anchor: "north-west", lab(size: 8pt, fill: c.sub)[動ける円])
  content((0.3, -3.25), anchor: "north", lab(size: 8.5pt)[数を2つ使う])
  // 右：角 θ
  let ox = 8.0
  let cx = ox + bx
  line((ox - 0.9, 0), (ox + 0.9, 0), stroke: (paint: c.sub, thickness: 1.2pt))
  line((ox, 0), (ox, -2.9), stroke: dsh)
  arc((ox, 0), start: -125deg, stop: -36deg, radius: l, anchor: "origin", stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  line((ox, 0), (cx, by), stroke: rod)
  circle((cx, by), radius: 0.13, fill: c.sub.darken(40%), stroke: none)
  arc((ox, 0), start: -90deg, stop: -90deg + th11, radius: 0.95, anchor: "origin", stroke: (paint: c.orange, thickness: 1pt))
  content((ox + 0.32, -1.02), anchor: "north", lab(size: 8.5pt, fill: c.orange)[$theta$])
  content((ox + 0.62 * bx + 0.12, 0.62 * by), anchor: "west", lab(size: 8pt, fill: c.sub)[$ell = 1.0$~m])
  content((ox + 0.3, -3.25), anchor: "north", lab(size: 8.5pt)[数は1つで足りる])
})

// 図1.2：4 秒で1周する棒に通したビーズ（上から見た図）。軸からの距離はいつも 0.50 m。棒の角は 90° × t
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 3.6   // 1 m を 3.6 cm
  let r = 0.5 * s
  let len = 0.72 * s
  arc((0, 0), start: 0deg, stop: 90deg, radius: r, anchor: "origin", stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  for (t, tint, name) in ((1.0, 45%, [1.0 s]), (0.5, 25%, [0.5 s]), (0, 0%, [0 s])) {
    let al = 90deg * t
    let u = (calc.cos(al), calc.sin(al))
    line((0, 0), (len * u.at(0), len * u.at(1)), stroke: (paint: c.sub.lighten(tint), thickness: 2pt))
    circle((r * u.at(0), r * u.at(1)), radius: 0.15, fill: c.blue.lighten(tint), stroke: none)
    content((len * u.at(0) + 0.12 * u.at(0), len * u.at(1) + 0.12 * u.at(1)), anchor: if t == 0 { "west" } else if t == 1.0 { "south" } else { "south-west" }, lab(size: 8.5pt)[#name])
  }
  circle((0, 0), radius: 0.09, fill: c.ink, stroke: none)
  content((-0.15, -0.05), anchor: "east", lab(size: 8pt, fill: c.sub)[軸])
  line((0, -0.35), (r, -0.35), stroke: (paint: c.ink, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((r / 2, -0.43), anchor: "north", lab(size: 8pt)[$r = 0.50$~m])
  content((r + 0.1, 0.2), anchor: "south-west", lab(size: 8pt, fill: c.blue)[ビーズ])
})

// ── 第2章 ─────────────────────────────────────────────
// 図2.2：A(0, 0) と B(2, 2) を、まん中の点 (1, u) で折れる道でつなぐ。長さ J(u) = √(1+u²) + √(1+(2−u)²)
#let J21(u) = calc.sqrt(1 + u * u) + calc.sqrt(1 + (2 - u) * (2 - u))
#let D21(u) = u / calc.sqrt(1 + u * u) - (2 - u) / calc.sqrt(1 + (2 - u) * (2 - u))
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.25
  xy-axes(x1: 2.1, y1: 2.1, sx: s, sy: s, xt: (1, 2), yt: (1, 2), xl: [$x$（m）], yl: [$y$（m）])
  line((s, 0), (s, 2.15 * s), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  line((0, 0), (2 * s, 2 * s), stroke: (paint: c.blue, thickness: 1.2pt))
  line((0, 0), (s, 1.5 * s), (2 * s, 2 * s), stroke: (paint: c.orange, thickness: 1pt, dash: "dashed"))
  for p in ((0, 0), (2, 2)) { circle((p.at(0) * s, p.at(1) * s), radius: 0.07, fill: c.sub.darken(40%), stroke: none) }
  circle((s, s), radius: 0.07, fill: c.blue, stroke: none)
  circle((s, 1.5 * s), radius: 0.07, fill: c.orange, stroke: none)
  content((2 * s + 0.1, 2 * s), anchor: "west", lab(size: 8.5pt)[B])
  content((0.3, 0.04), anchor: "south-west", lab(size: 8.5pt)[A])
  content((s + 0.1, s - 0.05), anchor: "north-west", lab(size: 8pt, fill: c.blue)[$u = 1$])
  content((s - 0.1, 1.5 * s + 0.05), anchor: "south-east", lab(size: 8pt, fill: c.orange)[$u = 1.5$])
  // 右：長さ J(u)
  group({
    translate((6.4, 0))
    let (sx, sy, y0) = (2.3, 4.7, 2.75)
    let Y(v) = (v - y0) * sy
    line((-0.2, 0), (2.25 * sx, 0), stroke: ax, mark: axm)
    line((0, -0.15), (0, Y(3.3)), stroke: ax, mark: axm)
    content((2.25 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$u$（m）])
    content((0, Y(3.3) + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[道の長さ（m）])
    for k in (1, 1.5, 2) {
      line((k * sx, -0.06), (k * sx, 0.06), stroke: ax)
      content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
    }
    for k in (2.8, 3.0, 3.2) {
      line((-0.06, Y(k)), (0.06, Y(k)), stroke: ax)
      content((-0.12, Y(k)), anchor: "east", lab(size: 8pt, fill: c.sub)[#if k == 3.0 [$3.0$] else [$#k$]])
    }
    curve(u => (u * sx, Y(J21(u))), 0, 2, n: 80, stroke: (paint: c.purple, thickness: 1.3pt))
    for (u, w, col) in ((1, 0.42, c.blue), (1.5, 0.36, c.orange)) {
      line(((u - w) * sx, Y(J21(u) - w * D21(u))), ((u + w) * sx, Y(J21(u) + w * D21(u))), stroke: (paint: col, thickness: 0.8pt, dash: "dashed"))
      circle((u * sx, Y(J21(u))), radius: 0.08, fill: col, stroke: none)
    }
    content((1 * sx, Y(J21(1)) + 0.16), anchor: "south", lab(size: 8pt, fill: c.blue)[傾き 0])
    content((1.5 * sx + 0.12, Y(J21(1.5)) - 0.08), anchor: "north-west", lab(size: 8pt, fill: c.orange)[傾きがある])
  })
})

// 図2.3：接線が水平になる点。谷 x²、山 −x²、どちらでもない x³
#let fig23 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for (k, f, w, name) in ((0, x => 0.8 * x * x, 1.15, [谷の底]), (1, x => 1.05 - 0.8 * x * x, 1.15, [山の頂上]), (2, x => 0.52 + 0.42 * x * x * x, 1.15, [坂の途中の平らなところ])) {
    let ox = k * 4.4
    curve(x => (ox + x * 1.05, f(x)), -w, w, n: 60, stroke: (paint: c.purple, thickness: 1.3pt))
    line((ox - 0.85, f(0)), (ox + 0.85, f(0)), stroke: (paint: c.red, thickness: 0.9pt, dash: "dashed"))
    circle((ox, f(0)), radius: 0.08, fill: c.red, stroke: none)
    content((ox, -0.35), anchor: "north", lab(size: 8.5pt)[#name])
  }
})

// 図2.4：両端を止めたまま、1か所だけを少し持ち上げる（橙）。別の場所なら緑
#let Y23(x) = 0.5 + 0.8 * x - 0.13 * x * x
#let B23(x, x0, w, h) = if calc.abs(x - x0) < w { h * calc.pow(1 - calc.pow((x - x0) / w, 2), 2) } else { 0 }
#let fig24 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (2.2, 1.0)
  line((-0.2, 0), (4.35 * sx, 0), stroke: ax, mark: axm)
  line((0, -0.2), (0, 2.1 * sy), stroke: ax, mark: axm)
  content((4.35 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 2.1 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  let (xa, xb) = (0.35, 4.05)
  for (x0, w, h, col) in ((1.55, 0.42, 0.4, c.orange), (3.15, 0.42, 0.4, c.green)) {
    curve(x => (x * sx, (Y23(x) + B23(x, x0, w, h)) * sy), x0 - w, x0 + w, n: 60, stroke: (paint: col, thickness: 1.1pt, dash: "dashed"))
  }
  curve(x => (x * sx, Y23(x) * sy), xa, xb, n: 100, stroke: (paint: c.blue, thickness: 1.3pt))
  for x in (xa, xb) { circle((x * sx, Y23(x) * sy), radius: 0.07, fill: c.sub.darken(40%), stroke: none) }
  content((xa * sx - 0.12, Y23(xa) * sy), anchor: "east", lab(size: 8.5pt)[A])
  content((xb * sx + 0.12, Y23(xb) * sy), anchor: "west", lab(size: 8.5pt)[B])
  arr((1.55 * sx, Y23(1.55) * sy), (1.55 * sx, (Y23(1.55) + 0.4) * sy), color: c.orange, w: 1pt)
  content((1.28 * sx - 0.12, (Y23(1.28) + 0.3) * sy), anchor: "east", lab(size: 8pt, fill: c.orange)[手前の傾きは増える])
  content((1.83 * sx + 0.1, (Y23(1.83) + 0.34) * sy), anchor: "south-west", lab(size: 8pt, fill: c.orange)[先の傾きは減る])
  content((3.15 * sx, (Y23(3.15) - 0.2) * sy), anchor: "north", lab(size: 8pt, fill: c.green)[別の場所でも同じ])
})

// ── 第3章 ─────────────────────────────────────────────
// 図3.1：A(0, 0) から B(πR, 2R) へ（R = 1.0 m、g = 9.8 m/s²）。サイクロイドは θ = √(g/R) t、まっすぐな坂は s = (1/2) g sin α t²
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 2.75
  let w = calc.sqrt(9.8)
  let P(th) = (s * (th - calc.sin(th)), -s * (1 - calc.cos(th)))
  let len = calc.sqrt(calc.pi * calc.pi + 4)
  let acc = 9.8 * 2 / len
  let Q(t) = { let d = 0.5 * acc * t * t; (s * d * calc.pi / len, -s * d * 2 / len) }
  let B = (s * calc.pi, -2 * s)
  // 同じ時刻のビーズを結ぶ線
  for t in (0.25, 0.5, 0.75, 1.0) {
    line(P(w * t), Q(t), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  }
  line((0, 0), B, stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
  curve(P, 0, calc.pi, n: 120, stroke: (paint: c.blue, thickness: 1.4pt))
  for t in (0.25, 0.5, 0.75, 1.0) {
    circle(P(w * t), radius: 0.1, fill: c.blue, stroke: none)
    circle(Q(t), radius: 0.1, fill: c.orange, stroke: none)
  }
  let tl(p, a, d, tx, col) = content((p.at(0) + d.at(0), p.at(1) + d.at(1)), anchor: a, lab(size: 8pt, fill: col)[#tx])
  tl(P(w * 0.25), "east", (-0.16, 0), [0.25 s], c.blue)
  tl(P(w * 0.5), "east", (-0.18, -0.08), [0.50 s], c.blue)
  tl(P(w * 0.75), "north-east", (-0.05, -0.15), [0.75 s], c.blue)
  tl(P(w * 1.0), "north-east", (-0.05, -0.16), [1.00 s で着く], c.blue)
  tl(Q(0.25), "south-west", (0.1, 0.08), [0.25 s], c.orange)
  tl(Q(0.5), "south-west", (0.1, 0.08), [0.50 s], c.orange)
  tl(Q(0.75), "south-west", (0.1, 0.08), [0.75 s], c.orange)
  tl(Q(1.0), "south-west", (0.1, 0.08), [1.00 s], c.orange)
  circle((0, 0), radius: 0.08, fill: c.ink, stroke: none)
  circle(B, radius: 0.08, fill: c.ink, stroke: none)
  content((-0.12, 0.06), anchor: "south-east", lab(size: 9pt)[A])
  content((B.at(0) + 0.14, B.at(1) - 0.02), anchor: "west", lab(size: 9pt)[B])
  content((B.at(0) + 0.12, B.at(1) + 0.4), anchor: "south-west", lab(size: 8pt, fill: c.orange)[1.19 s で着く])
  // 横と縦の長さ
  line((0, 0.62), (B.at(0), 0.62), stroke: (paint: c.sub, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((B.at(0) / 2, 0.7), anchor: "south", lab(size: 8pt, fill: c.sub)[横に 3.1 m])
  line((-1.75, 0), (-1.75, B.at(1)), stroke: (paint: c.sub, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((-1.85, B.at(1) / 2), anchor: "east", lab(size: 8pt, fill: c.sub)[下に 2.0 m])
})

// 図3.2：半径 10 cm の2つの輪のあいだの膜。断面は y = c cosh(x/c)。
// 左は間隔 10 cm（c = 8.483 cm）、右は張れる限界の間隔 13.25 cm（c = 5.524 cm）。1 cm を 0.17 cm で描く
#let film32(ox, a, cc, gap, waist, cyl) = {
  import cetz.draw: *
  let s = 0.17
  let Y(x) = cc * cosh(x / cc)
  let r = 10 * s
  line((ox - a * s - 0.7, 0), (ox + a * s + 0.7, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  if cyl {
    for sg in (1, -1) { line((ox - a * s, sg * r), (ox + a * s, sg * r), stroke: (paint: c.orange, thickness: 1pt, dash: "dashed")) }
  }
  for sg in (1, -1) {
    curve(x => (ox + x * s, sg * Y(x) * s), -a, a, n: 60, stroke: (paint: c.blue, thickness: 1.4pt))
    circle((ox + sg * a * s, 0), radius: (0.24, r), stroke: (paint: c.sub.darken(30%), thickness: 1.4pt))
  }
  line((ox, 0), (ox, cc * s), stroke: (paint: c.ink, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.3))
  line((ox - a * s, -r - 0.22), (ox + a * s, -r - 0.22), stroke: (paint: c.sub, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((ox, -r - 0.32), anchor: "north", lab(size: 8pt, fill: c.sub)[#gap])
  content((ox, -0.12), anchor: "north", lab(size: 8pt)[#waist])
}
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  film32(0, 5, 8.4834, [間隔 10 cm], [8.5 cm], true)
  film32(6.6, 6.6274, 5.5243, [間隔約13 cm], [5.5 cm], false)
  line((-1.65, 0), (-1.65, 1.7), stroke: (paint: c.sub, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((-1.75, 0.85), anchor: "east", lab(size: 8pt, fill: c.sub)[輪の半径\ 10 cm])
  content((1.3, 1.62), anchor: "west", lab(size: 8pt, fill: c.orange)[まっすぐな筒])
  content((1.3, 1.1), anchor: "west", lab(size: 8pt, fill: c.blue)[くびれた膜])
  content((8.15, 0.9), anchor: "west", lab(size: 8pt)[これ以上離すと\ 張れる形がない])
})

// ── 第4章 ─────────────────────────────────────────────
// 図4.1：0.20 kg のボールを投げ上げ、1.0 s 後に同じ高さで受ける。実際の動き z = (g/2)t(1 − t)。
// くらべる動き：z + 0.50 sin(πt)、z + 0.30 sin(2πt)、z = 0（手に持ったまま）
#let Z41(t) = 4.9 * t * (1 - t)
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (5.0, 1.9)
  line((-0.2, 0), (1.08 * sx + 0.2, 0), stroke: ax, mark: axm)
  line((0, -0.2), (0, 1.95 * sy), stroke: ax, mark: axm)
  content((1.08 * sx + 0.26, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$（s）])
  content((0, 1.95 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[高さ $z$（m）])
  for k in (0.5, 1) {
    line((-0.06, k * sy), (0.06, k * sy), stroke: ax)
    content((-0.12, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[#if k == 1 [$1.0$] else [$0.5$]])
    line((k * sx, -0.06), (k * sx, 0.06), stroke: ax)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[#if k == 1 [$1.0$] else [$0.5$]])
  }
  curve(t => (t * sx, (Z41(t) + 0.5 * calc.sin(calc.pi * t)) * sy), 0, 1, n: 80, stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
  curve(t => (t * sx, (Z41(t) + 0.3 * calc.sin(2 * calc.pi * t)) * sy), 0, 1, n: 80, stroke: (paint: c.green, thickness: 1.1pt, dash: "dashed"))
  line((0, 0), (sx, 0), stroke: (paint: c.sub.darken(20%), thickness: 2pt, dash: "dashed"))
  curve(t => (t * sx, Z41(t) * sy), 0, 1, n: 80, stroke: (paint: c.blue, thickness: 1.6pt))
  for t in (0, 1) { circle((t * sx, 0), radius: 0.09, fill: c.ink, stroke: none) }
  // 右：作用 S の値（1 J·s を 3.4 cm）
  let x0 = 12.2
  let k = 3.4
  line((x0, -0.1), (x0, 3.75), stroke: ax)
  content((x0, 3.8), anchor: "south", lab(size: 8pt, fill: c.sub)[0])
  content((x0 - 1.5, 3.8), anchor: "south", lab(size: 8pt, fill: c.purple)[作用 $S$（J·s）])
  for (y, v, tx, name, col) in ((3.0, 0.8003, [$-0.80$], [実際の動き], c.blue), (2.1, 0.6770, [$-0.68$], [高くふくらませる], c.orange), (1.2, 0.6227, [$-0.62$], [波うたせる], c.green), (0.3, 0, [$0$], [手に持ったまま], c.sub)) {
    content((x0 - 0.08, y + 0.17), anchor: "south-east", lab(size: 8pt, fill: col)[#name])
    if v > 0 { rect((x0 - k * v, y - 0.14), (x0, y + 0.14), fill: col.lighten(55%), stroke: (paint: col, thickness: 0.7pt)) } else { line((x0, y - 0.14), (x0, y + 0.14), stroke: (paint: col, thickness: 2pt)) }
    content((x0 + 0.1, y), anchor: "west", lab(size: 8pt, fill: col)[#tx])
  }
})

// 図4.2：ずらす大きさ ε と作用 S。左：ボール S = −0.8003 + 0.4935 ε²。
// 右：つり合いの位置に止まったばねのおもり（1.0 kg、2.0 rad/s）。1.0 s なら S = 1.467 ε²、2.0 s なら −0.766 ε²
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 7.6
  group({
    let sy = 48
    let Y(e) = 0.4935 * e * e * sy
    line((-2.6, -0.4), (2.6, -0.4), stroke: ax, mark: axm)
    line((0, -0.5), (0, 2.75), stroke: ax, mark: axm)
    content((2.66, -0.4), anchor: "west", lab(size: 8pt, fill: c.sub)[$epsilon$（m）])
    content((0, 2.8), anchor: "south", lab(size: 8pt, fill: c.sub)[$S$（J·s）])
    for k in (-0.2, 0.2) {
      line((k * sx, -0.46), (k * sx, -0.34), stroke: ax)
      content((k * sx, -0.54), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
    }
    content((0, -0.54), anchor: "north", lab(size: 8pt, fill: c.sub)[$0$])
    curve(e => (e * sx, Y(e)), -0.31, 0.31, n: 60, stroke: (paint: c.purple, thickness: 1.4pt))
    for e in (-0.2, 0.2) {
      circle((e * sx, Y(e)), radius: 0.07, fill: c.purple, stroke: none)
      content((e * sx + (if e > 0 { 0.14 } else { -0.14 }), Y(e) - 0.05), anchor: if e > 0 { "west" } else { "east" }, lab(size: 8pt, fill: c.purple)[$-0.78$])
    }
    circle((0, 0), radius: 0.09, fill: c.red, stroke: none)
    content((0.12, -0.02), anchor: "north-west", lab(size: 8pt, fill: c.red)[$-0.80$（実際の動き）])
    content((0, -1.15), anchor: "north", lab(size: 8.5pt)[投げたボール（1.0 s 間）])
  })
  group({
    translate((7.7, 1.0))
    let sy = 11
    line((-2.6, 0), (2.6, 0), stroke: ax, mark: axm)
    line((0, -1.5), (0, 1.75), stroke: ax, mark: axm)
    content((2.66, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$epsilon$（m）])
    content((0, 1.8), anchor: "south", lab(size: 8pt, fill: c.sub)[$S$（J·s）])
    for k in (-0.2, 0.2) { line((k * sx, -0.06), (k * sx, 0.06), stroke: ax) }
    for k in (-0.2, 0.2) { content((k * sx, 0.08), anchor: "south", lab(size: 8pt, fill: c.sub)[$#k$]) }
    curve(e => (e * sx, 1.4674 * e * e * sy), -0.31, 0.31, n: 60, stroke: (paint: c.purple, thickness: 1.4pt))
    curve(e => (e * sx, -0.7663 * e * e * sy), -0.31, 0.31, n: 60, stroke: (paint: c.purple, thickness: 1.4pt, dash: "dashed"))
    circle((0, 0), radius: 0.09, fill: c.red, stroke: none)
    content((0.27 * sx, 1.4674 * 0.29 * 0.29 * sy + 0.3), anchor: "south", lab(size: 8pt, fill: c.purple)[1.0 s 間])
    content((0.27 * sx, -0.7663 * 0.31 * 0.31 * sy - 0.12), anchor: "north", lab(size: 8pt, fill: c.purple)[2.0 s 間])
    content((0, -2.15), anchor: "north", lab(size: 8.5pt)[止まったままの、ばねのおもり])
  })
})

// 図4.3：支点から測った位置と角度、円の接線に垂直な張力
#let fig43 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let l = 3.1
  let (sn, cs) = (0.6, 0.8)
  let (bx, by) = (l * sn, -l * cs)
  let guide = (paint: c.sub, thickness: 0.5pt, dash: "dashed")
  let ox = -6.1
  line((ox, 0), (ox + bx + 0.55, 0), stroke: ax, mark: axm)
  line((ox, -l - 0.2), (ox, 0.42), stroke: ax, mark: axm)
  line((ox, 0), (ox + bx, by), stroke: rod)
  line((ox, by), (ox + bx, by), (ox + bx, 0), stroke: guide)
  circle((ox + bx, by), radius: 0.095, fill: c.blue, stroke: none)
  arc((ox, 0), start: -90deg, stop: -90deg + th11, radius: 1, anchor: "origin", stroke: ax)
  content((ox + 0.39, -1.28), lab[$theta$])
  content((ox + bx, 0.28), lab(fill: c.blue)[$x = ell sin theta$])
  content((ox + bx, by - 0.46), lab(fill: c.blue)[$y = -ell cos theta$])
  line((-1.0, 0), (1.0, 0), stroke: (paint: c.sub, thickness: 1.2pt))
  line((0, 0), (0, -l - 0.2), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dashed"))
  arc((0, 0), start: -115deg, stop: -22deg, radius: l, anchor: "origin", stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  line((0, 0), (bx, by), stroke: rod)
  arc((0, 0), start: -90deg, stop: -90deg + th11, radius: 0.85, anchor: "origin", stroke: (paint: c.sub, thickness: 0.7pt))
  content((0.3, -0.95), anchor: "north", lab(size: 8.5pt, fill: c.sub)[$theta$])
  arr((bx, by), (bx - 1.15 * sn, by + 1.15 * cs), color: c.red, w: 1.3pt)
  content((bx - 1.15 * sn + 0.18, by + 1.15 * cs + 0.02), anchor: "west", lab(size: 8pt, fill: c.red)[張力])
  arr((bx, by), (bx + 1.3 * cs, by + 1.3 * sn), color: c.green, w: 1.3pt)
  content((bx + 1.3 * cs + 0.1, by + 1.3 * sn), anchor: "west", lab(size: 8pt, fill: c.green)[ずらす向き（円に沿う）])
  let G = 1.35
  arr((bx, by), (bx, by - G), color: c.blue, w: 1.3pt)
  content((bx + 0.12, by - G + 0.08), anchor: "west", lab(size: 8pt, fill: c.blue)[重力])
  // 重力の、円に沿った成分（大きさ G sinθ、戻す向き）
  let (gx, gy) = (bx - G * sn * cs, by - G * sn * sn)
  arr((bx, by), (gx, gy), color: c.blue, w: 0.8pt)
  line((bx, by - G), (gx, gy), stroke: (paint: c.blue, thickness: 0.4pt, dash: "dotted"))
  content((gx + 0.05, gy - 0.42), anchor: "north-east", lab(size: 8pt, fill: c.blue)[重力の、円に沿った分])
  let q = 0.24
  line((bx + q * cs, by + q * sn), (bx + q * cs - q * sn, by + q * sn + q * cs), (bx - q * sn, by + q * cs), stroke: (paint: c.sub, thickness: 0.6pt))
  circle((bx, by), radius: 0.13, fill: c.sub.darken(40%), stroke: none)
})

// ── 第5章 ─────────────────────────────────────────────
// 図5.1：太陽のまわりの惑星。点線は太陽からの距離が同じ円（U(r) が同じ）。φ だけずらしても、距離も速さも変わらない
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for r in (0.95, 1.5, 2.15) { circle((0, 0), radius: r, stroke: (paint: c.sub.lighten(20%), thickness: 0.6pt, dash: "dotted")) }
  let R = 2.15
  line((0, 0), (2.85, 0), stroke: ax)
  for (al, col, d) in ((25deg, c.blue, none), (100deg, c.orange, "dashed")) {
    let u = (calc.cos(al), calc.sin(al))
    let e = (-calc.sin(al), calc.cos(al))
    let p = (R * u.at(0), R * u.at(1))
    line((0, 0), p, stroke: (paint: col, thickness: 0.9pt, dash: d))
    circle(p, radius: 0.14, fill: col, stroke: none)
    arr(p, (p.at(0) + 0.25 * u.at(0) + 0.85 * e.at(0), p.at(1) + 0.25 * u.at(1) + 0.85 * e.at(1)), color: col, w: 1.1pt)
  }
  circle((0, 0), radius: 0.2, fill: c.ink, stroke: none)
  content((-0.1, -0.26), anchor: "north", lab(size: 8pt)[太陽])
  arc((0, 0), start: 0deg, stop: 25deg, radius: 1.2, anchor: "origin", stroke: (paint: c.blue, thickness: 0.8pt))
  content((1.3, 0.27), anchor: "west", lab(size: 8.5pt, fill: c.blue)[$phi$])
  content((1.05, 0.62), anchor: "south", lab(size: 8.5pt, fill: c.blue)[$r$])
  content((2.35, 1.0), anchor: "west", lab(size: 8pt, fill: c.blue)[惑星])
  content((-0.6, 2.6), anchor: "south", lab(size: 8pt, fill: c.orange)[$phi$ だけをずらした惑星])
  content((3.4, -0.75), anchor: "west", lab(size: 8pt, fill: c.sub)[点線：太陽からの距離が同じ\ ところ（$U$ も同じ）])
})

// 図5.2：まっすぐな道 x + 2y = 5 と、町からの距離の2乗 f = x² + y² の等高線。接するところ (1, 2) で ∇f = (2, 4)、∇h = (1, 2)
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.15
  line((-0.4, 0), (5.7 * s, 0), stroke: ax, mark: axm)
  line((0, -0.35), (0, 3.55 * s), stroke: ax, mark: axm)
  content((5.75 * s, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$（km）])
  content((0, 3.6 * s), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$（km）])
  for v in (1, 2.5, 5, 10) {
    arc((0, 0), start: 0deg, stop: 90deg, radius: calc.sqrt(v) * s, anchor: "origin", stroke: (paint: if v == 5 { c.purple } else { c.purple.lighten(35%) }, thickness: if v == 5 { 1.2pt } else { 0.6pt }, dash: if v == 5 { none } else { "dotted" }))
  }
  line((-0.3 * s, 2.65 * s), (5.4 * s, -0.2 * s), stroke: (paint: c.blue, thickness: 1.3pt))
  content((4.25 * s, 0.42 * s + 0.12), anchor: "south-west", lab(size: 8pt, fill: c.blue)[道 $x + 2 y = 5$])
  circle((0, 0), radius: 0.09, fill: c.ink, stroke: none)
  content((-0.1, -0.1), anchor: "north-east", lab(size: 8pt)[町])
  // 勾配（同じ割合 0.26 で縮める。見やすいよう左右に少し離す）
  let k = 0.26
  let n = (0.894, -0.447)
  let d = 0.09
  arr((s - d * n.at(0), 2 * s - d * n.at(1)), (s - d * n.at(0) + 2 * k * s, 2 * s - d * n.at(1) + 4 * k * s), color: c.red, w: 1.3pt)
  arr((s + d * n.at(0), 2 * s + d * n.at(1)), (s + d * n.at(0) + k * s, 2 * s + d * n.at(1) + 2 * k * s), color: c.green, w: 1.3pt)
  content((s + 2 * k * s, 2 * s + 4 * k * s + 0.08), anchor: "west", lab(size: 8pt, fill: c.red)[$nabla f = (2, 4)$])
  content((s + k * s + 0.22, 2 * s + 2 * k * s - 0.1), anchor: "west", box(fill: white, inset: 1.5pt, lab(size: 8pt, fill: c.green)[$nabla h = (1, 2)$]))
  circle((s, 2 * s), radius: 0.09, fill: c.red, stroke: none)
  content((s - 0.12, 2 * s - 0.1), anchor: "north-east", lab(size: 8pt, fill: c.red)[$(1, 2)$])
  circle((3 * s, 1 * s), radius: 0.07, fill: c.blue, stroke: none)
  content((3 * s + 0.12, 1 * s + 0.04), anchor: "south-west", lab(size: 8pt, fill: c.blue)[ここでは、円を横切る])
})

// 図5.3：間隔 2.0 m につるした長さ 3.3 m の鎖。懸垂線 c cosh(x/c)（c = 0.55 m）と、同じ両端・最下点の放物線。
// 薄い紫の帯は、|x| ≤ 0.5894c の部分（図3.2の左の膜の断面を大きくしたもの）
#let fig53 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let cc = 0.55
  let s = 3.3
  let top = cc * cosh(1 / cc)
  let Y(x) = cc * cosh(x / cc) - top
  let sag = top - cc
  line((-1.12 * s, 0), (1.12 * s, 0), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  for sg in (-1, 1) { rect((sg * s - 0.12, 0), (sg * s + 0.12, 0.28), fill: c.sub.lighten(50%), stroke: none) }
  let xm = 0.58939 * cc
  curve(x => (x * s, Y(x) * s), -xm, xm, n: 40, stroke: (paint: c.purple.transparentize(65%), thickness: 9pt, cap: "round"))
  curve(x => (x * s, -sag * (1 - x * x) * s), -1, 1, n: 80, stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
  curve(x => (x * s, Y(x) * s), -1, 1, n: 120, stroke: (paint: c.blue, thickness: 1.4pt))
  for i in range(0, 25) {
    let u = (-1 + 2 * i / 24) * sinh(1 / cc)
    let x = cc * calc.ln(u + calc.sqrt(u * u + 1))
    circle((x * s, Y(x) * s), radius: 0.045, fill: c.blue.darken(20%), stroke: none)
  }
  line((-s, 0.55), (s, 0.55), stroke: (paint: c.sub, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((0, 0.63), anchor: "south", lab(size: 8pt, fill: c.sub)[間隔 2.0 m])
  line((0, 0), (0, -sag * s), stroke: (paint: c.sub, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((0.1, -sag * s * 0.4), anchor: "west", lab(size: 8pt, fill: c.sub)[たるみ 1.2 m])
  content((0.86 * s, Y(0.8) * s), anchor: "west", lab(size: 8pt, fill: c.blue)[鎖（懸垂線）])
  content((-0.5 * s, -sag * (1 - 0.36) * s), anchor: "west", lab(size: 8pt, fill: c.orange)[放物線])
  content((0.42 * s, -sag * s - 0.12), anchor: "west", lab(size: 8pt, fill: c.purple)[この部分は、図3.2の左の膜の断面と同じ形])
})

// ── 第6章 ─────────────────────────────────────────────
// 図6.1：左：半径 0.20 m の回る輪とビーズ。右：Ueff/(mgR) = −cos θ − (k/2) sin²θ、k = RΩ²/g。
// Ω = 5.0 rad/s（k = 0.5102、青）と Ω = 10 rad/s（k = 2.0408、橙の破線。谷は θ0 = 60.66°）
#let U61(th, k) = -calc.cos(th) - 0.5 * k * calc.pow(calc.sin(th), 2)
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.6
  let th = 60.66deg
  line((0, R + 0.75), (0, -R - 0.55), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  circle((0, 0), radius: R, stroke: (paint: c.sub.darken(30%), thickness: 1.3pt))
  arc((0, R + 0.42), start: 200deg, stop: 520deg, radius: (0.38, 0.13), anchor: "origin", stroke: (paint: c.sub, thickness: 0.7pt), mark: (end: "stealth", fill: c.sub, scale: 0.35))
  content((0.5, R + 0.46), anchor: "west", lab(size: 8pt, fill: c.sub)[$Omega$])
  let (bx, by) = (R * calc.sin(th), -R * calc.cos(th))
  line((0, 0), (bx, by), stroke: (paint: c.sub, thickness: 0.6pt))
  line((0, by), (bx, by), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  arc((0, 0), start: -90deg, stop: -90deg + th, radius: 0.45, anchor: "origin", stroke: (paint: c.orange, thickness: 0.9pt))
  content((0.2, -0.46), anchor: "north-west", lab(size: 8.5pt, fill: c.orange)[$theta$])
  circle((bx, by), radius: 0.14, fill: c.blue, stroke: none)
  content((bx + 0.2, by), anchor: "west", lab(size: 8pt, fill: c.blue)[ビーズ])
  content((0.62, by - 0.05), anchor: "north", lab(size: 8pt, fill: c.sub)[$R sin theta$])
  content((-R * 0.72, R * 0.74), anchor: "south-east", lab(size: 8pt, fill: c.sub)[輪])
  // 右：景色
  group({
    translate((7.9, 0.5))
    let (sx, sy) = (1.75, 1.75)
    line((-2.0 * sx, 0), (2.05 * sx, 0), stroke: ax, mark: axm)
    line((0, -1.5 * sy), (0, 0.65 * sy), stroke: ax, mark: axm)
    content((2.05 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$theta$])
    content((0, 0.65 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$U_"eff"$])
    curve(x => (x * sx, U61(x, 0.5102) * sy), -1.85, 1.85, n: 100, stroke: (paint: c.blue, thickness: 1.4pt))
    curve(x => (x * sx, U61(x, 2.0408) * sy), -1.85, 1.85, n: 120, stroke: (paint: c.orange, thickness: 1.4pt, dash: "dashed"))
    let t0 = 60.66deg.rad()
    for sg in (-1, 1) {
      line((sg * t0 * sx, U61(t0, 2.0408) * sy), (sg * t0 * sx, 0), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
      circle((sg * t0 * sx, U61(t0, 2.0408) * sy), radius: 0.09, fill: c.red, stroke: none)
      content((sg * t0 * sx, 0.1), anchor: "south", lab(size: 8pt)[#if sg < 0 [$-61 degree$] else [$61 degree$]])
    }
    circle((0, -sy), radius: 0.09, fill: c.red, stroke: none)
    line((0.7, -2.75), (1.2, -2.75), stroke: (paint: c.blue, thickness: 1.4pt))
    content((1.3, -2.75), anchor: "west", lab(size: 8pt, fill: c.blue)[ゆっくり（5.0 rad/s）])
    line((-3.4, -2.75), (-2.9, -2.75), stroke: (paint: c.orange, thickness: 1.4pt, dash: "dashed"))
    content((-2.8, -2.75), anchor: "west", lab(size: 8pt, fill: c.orange)[速い（10 rad/s）])
  })
})

// 図6.2：質量と長さが同じ2重振り子の2つの基準振動。下の角は上の √2 倍（同じ向き・逆向き）
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let l = 1.3
  for (sgn, ox, t1, tx) in ((1, 0, 0.30, [ゆっくり：同じ向きに振れる\ （角振動数は、棒1本の振り子の 0.77倍）]), (-1, 6.6, 0.30, [速い：逆向きに折れ曲がる\ （角振動数は、棒1本の振り子の 1.85倍）])) {
    let t2 = sgn * calc.sqrt(2) * t1
    line((ox - 0.7, 0), (ox + 0.7, 0), stroke: (paint: c.sub, thickness: 1.2pt))
    line((ox, 0), (ox, -2 * l - 0.15), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
    for (sg, col, d) in ((-1, c.blue.lighten(45%), "dashed"), (1, c.blue, none)) {
      let p1 = (ox + sg * l * calc.sin(t1), -l * calc.cos(t1))
      let p2 = (p1.at(0) + sg * l * calc.sin(t2), p1.at(1) - l * calc.cos(t2))
      line((ox, 0), p1, p2, stroke: (paint: col, thickness: 1.1pt, dash: d))
      circle(p1, radius: 0.12, fill: col, stroke: none)
      circle(p2, radius: 0.12, fill: col, stroke: none)
    }
    content((ox, -2 * l - 0.3), anchor: "north", lab(size: 8.5pt)[#tx])
  }
})

// 図6.3：棒の長さ 0.50 m の2重振り子を、2本とも 2.2 rad から静かにはなしたときの上の角（青）と、下だけ 0.001 rad ずらしたとき（橙の破線）。
// 値は本編第12巻図10.3 と同じ計算（√(ℓ/g) = 0.22588 s を単位に 0.1 ごと）。check_r12.py で計算し直して確かめる
#let dpA = (2.200, 2.196, 2.184, 2.163, 2.134, 2.097, 2.050, 1.994, 1.929, 1.855, 1.773, 1.682, 1.584, 1.480, 1.370, 1.257, 1.140, 1.022, 0.905, 0.793, 0.687, 0.593, 0.515, 0.458, 0.423, 0.405, 0.387, 0.348, 0.279, 0.181, 0.058, -0.087, -0.249, -0.426, -0.614, -0.810, -1.009, -1.199, -1.374, -1.529, -1.668, -1.790, -1.897, -1.991, -2.073, -2.144, -2.204, -2.255, -2.298, -2.333, -2.362, -2.384, -2.400, -2.412, -2.419, -2.421, -2.420, -2.414, -2.404, -2.390, -2.372, -2.349, -2.321, -2.287, -2.248, -2.202, -2.148, -2.087, -2.017, -1.938, -1.848, -1.747, -1.635, -1.512, -1.379, -1.241, -1.098, -0.955, -0.814, -0.678, -0.549, -0.432, -0.329, -0.241, -0.170, -0.109, -0.047, 0.027, 0.118, 0.227, 0.353, 0.492, 0.642, 0.799, 0.959, 1.119, 1.273, 1.418, 1.552, 1.671, 1.777, 1.871, 1.952, 2.023, 2.083, 2.135, 2.177, 2.212, 2.240, 2.260, 2.275, 2.282, 2.284, 2.280, 2.269, 2.252, 2.227, 2.196, 2.156, 2.109, 2.052, 1.987, 1.913, 1.830, 1.740, 1.642, 1.537, 1.427, 1.311, 1.191, 1.068, 0.942, 0.818, 0.696, 0.583, 0.481, 0.397, 0.337, 0.306, 0.306, 0.323, 0.326, 0.294, 0.226, 0.126, -0.000, -0.147, -0.308, -0.480, -0.663, -0.854, -1.052, -1.251, -1.439, -1.609, -1.760, -1.894, -2.015, -2.124, -2.223, -2.313, -2.395, -2.471, -2.540, -2.604, -2.664, -2.719, -2.770, -2.817, -2.861, -2.902, -2.940, -2.973, -3.003, -3.028, -3.048, -3.062, -3.068, -3.066, -3.054, -3.031, -2.996, -2.949, -2.892, -2.826, -2.756, -2.682, -2.610, -2.539, -2.472, -2.407, -2.344, -2.282, -2.221, -2.158, -2.093, -2.024, -1.952, -1.874, -1.790, -1.700, -1.603, -1.498, -1.387, -1.268, -1.144, -1.016, -0.887, -0.759, -0.638, -0.527, -0.431, -0.356, -0.307, -0.288, -0.306, -0.370, -0.477, -0.575, -0.619, -0.609, -0.554, -0.461, -0.336, -0.186, -0.021, 0.153, 0.330, 0.508, 0.685, 0.864, 1.049, 1.243, 1.445, 1.639, 1.809, 1.956, 2.084, 2.197, 2.299, 2.390, 2.473, 2.546, 2.611, 2.666, 2.711, 2.745, 2.768, 2.777, 2.775, 2.763)
#let dpB = (2.200, 2.196, 2.184, 2.163, 2.134, 2.097, 2.050, 1.994, 1.929, 1.855, 1.772, 1.682, 1.584, 1.480, 1.370, 1.256, 1.140, 1.022, 0.905, 0.792, 0.687, 0.593, 0.515, 0.458, 0.423, 0.405, 0.387, 0.348, 0.280, 0.182, 0.059, -0.086, -0.248, -0.425, -0.613, -0.809, -1.008, -1.199, -1.373, -1.529, -1.668, -1.790, -1.897, -1.992, -2.074, -2.145, -2.205, -2.257, -2.300, -2.335, -2.364, -2.386, -2.403, -2.415, -2.422, -2.425, -2.424, -2.419, -2.409, -2.396, -2.378, -2.356, -2.328, -2.296, -2.257, -2.212, -2.160, -2.101, -2.032, -1.954, -1.866, -1.766, -1.655, -1.533, -1.400, -1.260, -1.116, -0.970, -0.826, -0.687, -0.554, -0.433, -0.325, -0.234, -0.159, -0.096, -0.036, 0.033, 0.119, 0.223, 0.345, 0.480, 0.626, 0.780, 0.938, 1.097, 1.251, 1.398, 1.534, 1.656, 1.766, 1.862, 1.947, 2.020, 2.084, 2.138, 2.184, 2.222, 2.253, 2.278, 2.296, 2.308, 2.315, 2.316, 2.311, 2.301, 2.285, 2.262, 2.234, 2.198, 2.155, 2.103, 2.044, 1.975, 1.897, 1.811, 1.716, 1.613, 1.505, 1.391, 1.273, 1.152, 1.031, 0.910, 0.794, 0.685, 0.587, 0.504, 0.440, 0.397, 0.370, 0.341, 0.294, 0.221, 0.119, -0.006, -0.152, -0.314, -0.489, -0.674, -0.866, -1.057, -1.239, -1.404, -1.552, -1.683, -1.798, -1.899, -1.987, -2.062, -2.127, -2.181, -2.227, -2.263, -2.292, -2.314, -2.329, -2.339, -2.343, -2.341, -2.333, -2.321, -2.302, -2.278, -2.247, -2.210, -2.165, -2.112, -2.050, -1.980, -1.901, -1.813, -1.717, -1.614, -1.505, -1.391, -1.272, -1.150, -1.027, -0.903, -0.782, -0.667, -0.563, -0.474, -0.404, -0.360, -0.341, -0.338, -0.324, -0.283, -0.208, -0.104, 0.024, 0.173, 0.336, 0.513, 0.699, 0.894, 1.092, 1.283, 1.458, 1.615, 1.754, 1.878, 1.988, 2.087, 2.175, 2.253, 2.323, 2.385, 2.440, 2.489, 2.533, 2.573, 2.608, 2.640, 2.669, 2.694, 2.717, 2.736, 2.753, 2.766, 2.775, 2.779, 2.778, 2.771, 2.756, 2.733, 2.699, 2.653, 2.595, 2.522, 2.433, 2.329, 2.209, 2.074, 1.926, 1.767, 1.600, 1.426, 1.247)
#let fig63 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (2.3, 0.46)
  let k = 0.1 * 0.22588
  let yb = -3.35 * sy
  line((0, yb), (5.75 * sx, yb), stroke: ax, mark: axm)
  line((0, 0), (5.65 * sx, 0), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  line((0, yb), (0, 3.3 * sy), stroke: ax, mark: axm)
  content((5.75 * sx + 0.06, yb), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$（s）])
  content((0.1, 3.3 * sy + 0.05), anchor: "south-west", lab(size: 8pt, fill: c.sub)[上の棒の角（rad）])
  for v in (-3, -2, -1, 0, 1, 2, 3) {
    line((-0.06, v * sy), (0.06, v * sy), stroke: ax)
    content((-0.1, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#v$])
  }
  for T in (1, 2, 3, 4, 5) {
    line((T * sx, yb - 0.06), (T * sx, yb + 0.06), stroke: ax)
    content((T * sx, yb - 0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$#T$])
  }
  let pts(a) = a.enumerate().map(((i, v)) => (i * k * sx, v * sy))
  line(..pts(dpA), stroke: (paint: c.blue, thickness: 1.2pt))
  line(..pts(dpB), stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
})

// 図2.1：同じ落差2 m、水平距離π m。角での速さを保つ折れ線も比較する。
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.45
  let b = (s * calc.pi, -2 * s)
  let blue = (paint: c.blue, thickness: 1.4pt)
  let orange = (paint: c.orange, thickness: 1.1pt, dash: "dashed")
  let green = (paint: c.green, thickness: 1.2pt, dash: "dash-dotted")
  line((0, 0), (0, -2 * s), b, stroke: green)
  line((0, 0), b, stroke: orange)
  curve(t => (s * (t - calc.sin(t)), s * (calc.cos(t) - 1)), 0, calc.pi, stroke: blue)
  for p in ((0, 0), b) { circle(p, radius: 0.075, stroke: none, fill: c.ink) }
  content((-0.15, 0), anchor: "east", lab[A])
  content((b.at(0) + 0.15, b.at(1)), anchor: "west", lab[B])
  for (y, st, name, t) in ((-0.45, orange, [直線], [1.19 s]), (-1.45, blue, [曲線], [1.00 s]), (-2.45, green, [折れ線], [1.14 s])) {
    line((6, y), (7, y), stroke: st)
    content((7.25, y), anchor: "west", lab[#name])
    content((10.5, y), anchor: "east", lab(fill: c.purple)[#t])
  }
})
