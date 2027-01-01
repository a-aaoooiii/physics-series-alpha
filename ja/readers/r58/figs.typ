// 読み物 第58巻の図（CeTZ）
// 曲線と縮尺はすべて式から描く。式と、図に書いた数は checks/check_r58.py で確かめる。
// 色の意味：光と熱＝橙、重力とそれを生む重さ＝青、圧力＝緑、全体のエネルギー（と、薄まらないエネルギー）＝紫、
// 中性子＝赤、陽子＝白ぬき。灰と黒は、くらべる相手と目盛り。
// 章のファイルからは、使う図の名前だけを import する（companion.typ の部品を上書きしないように）。

#import "@preview/cetz:0.5.3"
#import "/template/common/physics.typ": c
#import "/template/common/figs.typ": arr, curve, lab

// ── 見取り図（はじめに 図0.1、おわりに 図0.2）─────────────────
// 上の列は星（左から右）、下の列は宇宙（右から左）。route: true のとき、たどった道を、章の番号つきの太い線で重ねる
#let map-draw(route: false) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let hh = 0.62
  let node(p, w, body, col, fc) = {
    rect((p.at(0) - w, p.at(1) - hh), (p.at(0) + w, p.at(1) + hh), radius: 0.12, fill: fc, stroke: (paint: col, thickness: 1pt))
    content(p, { set par(leading: 0.5em, first-line-indent: 0em, justify: false); align(center, text(size: 9pt, weight: "bold", fill: col, body)) })
  }
  let w = 1.12
  let (x1, x2, x3, x4, x5) = (0, 2.95, 5.9, 8.85, 11.8)
  let (yt, yb) = (0, -2.9)
  let st = (paint: c.sub, thickness: 0.8pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  if route {
    let rt = (paint: c.purple.transparentize(45%), thickness: 5pt, cap: "round")
    for (a, b) in ((x1, x2), (x2, x3), (x3, x4), (x4, x5)) { line((a + w, yt), (b - w, yt), stroke: rt) }
    line((x5, yt - hh), (x5, yb + hh), stroke: rt)
    for (a, b) in ((x5, x4), (x4, x3), (x3, x2)) { line((a - w, yb), (b + w, yb), stroke: rt) }
    line((x2, yt - hh), (x2, yb + hh), stroke: rt)
  }
  node((x1, yt), w, [届く光\ （量・色）], c.orange, c.orange-l)
  node((x2, yt), w, [星の距離・\ 大きさ・重さ], c.blue, c.blue-l)
  node((x3, yt), w, [つり合い\ 重力と圧力], c.green, c.green-l)
  node((x4, yt), w, [ゆっくり\ 燃える水素], c.orange, c.orange-l)
  node((x5, yt), w, [終わりの姿\ 熱なしの支え], c.blue, c.blue-l)
  node((x5, yb), w, [遠ざかる\ 銀河], c.ink, c.gray-l)
  node((x4, yb), w, [宇宙の時計\ 年齢と温度], c.ink, c.gray-l)
  node((x3, yb), w, [2.7 K の光\ ヘリウム], c.orange, c.orange-l)
  node((x2, yb), w, [見えない\ 95%], c.purple, c.purple-l)
  // 横の矢印
  for (a, b) in ((x1, x2), (x2, x3), (x3, x4), (x4, x5)) { line((a + w + 0.05, yt), (b - w - 0.05, yt), stroke: st, mark: mk) }
  for (a, b) in ((x5, x4), (x4, x3), (x3, x2)) { line((a - w - 0.05, yb), (b + w + 0.05, yb), stroke: st, mark: mk) }
  // 縦の2本
  line((x5, yt - hh - 0.05), (x5, yb + hh + 0.05), stroke: st, mark: mk)
  line((x2, yt - hh - 0.05), (x2, yb + hh + 0.05), stroke: st, mark: mk)
  content((x5 - 0.3, (yt + yb) / 2), anchor: "east", lab(size: 8.5pt, al: right, w: 4.1cm)[明るさのそろった爆発が、\ 距離のものさしになる])
  content((x2 + 0.3, (yt + yb) / 2), anchor: "west", lab(size: 8.5pt, al: left, w: 3.0cm)[回る速さから、\ 重さを量る])
  // 列の名前
  content((x1, yt + hh + 0.12), anchor: "south", lab(size: 8.5pt, fill: c.sub)[上の列：星])
  content((x1, yb), lab(size: 8.5pt, fill: c.sub)[下の列：宇宙])
  // 章の番号
  if route {
    let tag(p, n) = {
      circle(p, radius: 0.2, fill: c.purple, stroke: none)
      content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
    }
    tag(((x1 + x2) / 2, yt + 0.42), 1)
    tag(((x2 + x3) / 2, yt + 0.42), 2)
    tag(((x3 + x4) / 2, yt + 0.42), 3)
    tag(((x4 + x5) / 2, yt + 0.42), 4)
    tag(((x4 + x5) / 2, yb + 0.42), 5)
    tag(((x2 + x3) / 2, yb + 0.42), 6)
  }
})
#let figmap = map-draw(route: false)
#let figmap2 = map-draw(route: true)

// ── 第1章 ─────────────────────────────────────────────
// 図1.1：年周視差（本編 図1.1 と同じ形。角は大げさに描いた）。背景の位置は、地球と近い星を結ぶ直線をのばして決める
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (ax, sy, by) = (1.3, 2.45, 3.5)
  let bx = ax * (by - sy) / sy
  circle((0, 0), radius: (ax, 0.52), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  circle((0, 0), radius: 0.15, fill: c.orange, stroke: none)
  content((-0.2, 0), anchor: "east", lab(size: 8pt, fill: c.orange)[太陽])
  let (E1, E2, S) = ((-ax, 0), (ax, 0), (0, sy))
  line(E1, (bx, by), stroke: (paint: c.blue, thickness: 0.6pt, dash: "dashed"))
  line(E2, (-bx, by), stroke: (paint: c.blue, thickness: 0.6pt, dash: "dashed"))
  line(E1, S, stroke: (paint: c.blue, thickness: 0.9pt))
  line(E2, S, stroke: (paint: c.blue, thickness: 0.9pt))
  line((0, 0.15), S, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  for q in (E1, E2) { circle(q, radius: 0.09, fill: c.blue, stroke: none) }
  content((-ax - 0.15, 0), anchor: "east", lab(size: 8pt, fill: c.blue)[1月の地球])
  content((ax + 0.15, 0), anchor: "west", lab(size: 8pt, fill: c.blue)[7月の地球])
  line((0.15, 0), (ax - 0.09, 0), stroke: (paint: c.red, thickness: 1.2pt))
  content((ax / 2, -0.07), anchor: "north", lab(size: 8pt, fill: c.red)[1 au])
  circle(S, radius: 0.09, fill: c.ink, stroke: none)
  content((0.2, sy), anchor: "west", lab(size: 8.5pt)[近い星])
  let half = calc.atan(ax / sy)
  arc(S, start: 270deg, stop: 270deg + half, radius: 0.9, anchor: "origin", stroke: (paint: c.red, thickness: 1.2pt))
  content((0.72, sy - 0.95), anchor: "west", lab(size: 8.5pt, fill: c.red)[年周視差])
  for q in ((bx, by), (-bx, by)) { circle(q, radius: 0.08, stroke: (paint: c.blue, thickness: 0.8pt), fill: white) }
  content((bx + 0.15, by), anchor: "west", lab(size: 8pt, fill: c.blue)[1月に見える位置])
  content((-bx - 0.15, by), anchor: "east", lab(size: 8pt, fill: c.blue)[7月に見える位置])
  for (x, y) in ((-3.0, 3.8), (-2.0, 3.95), (-0.9, 3.87), (0.15, 4.0), (1.2, 3.85), (2.3, 3.97), (3.1, 3.83)) {
    circle((x, y), radius: 0.04, fill: c.sub, stroke: none)
  }
  content((3.3, 3.9), anchor: "west", lab(size: 8pt, fill: c.sub)[遠い星々])
})

// 図1.2：電球の光は、2倍遠いところで4倍の面積に広がる。距離 D の正方形の角を (D, ±D/2, ±D/2) として斜めに写す
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let P(D, y, z) = (D * 3.0 + z * 0.55, y * 0.95 + z * 0.4)
  let sq(D) = ((D, -D / 2, -D / 2), (D, D / 2, -D / 2), (D, D / 2, D / 2), (D, -D / 2, D / 2))
  let pp(q) = P(q.at(0), q.at(1), q.at(2))
  for q in sq(2) { line((0, 0), pp(q), stroke: (paint: c.orange, thickness: 0.6pt)) }
  line(..sq(2).map(pp), close: true, fill: c.orange-l, stroke: (paint: c.orange, thickness: 1pt))
  line(P(2, 0, -1), P(2, 0, 1), stroke: (paint: c.orange, thickness: 0.7pt))
  line(P(2, -1, 0), P(2, 1, 0), stroke: (paint: c.orange, thickness: 0.7pt))
  line(..sq(1).map(pp), close: true, fill: c.orange.lighten(55%), stroke: (paint: c.orange, thickness: 1pt))
  circle((0, 0), radius: 0.17, fill: c.orange, stroke: none)
  content((0, -0.28), anchor: "north", lab(size: 8.5pt, fill: c.orange)[電球 100 W])
  content((2.55, -1.1), anchor: "north", lab(size: 8.5pt)[10 m：面積 1 つ分\ 1 m² に 0.080 W])
  content((6.0, -1.5), anchor: "north", lab(size: 8.5pt)[20 m：面積 4 つ分\ 1 m² に 0.020 W])
})

// ── 第2章 ─────────────────────────────────────────────
// 図2.1：小さな柱を支える圧力の差（本編 図2.1）。矢印の長さは、上向き 1.3 ＝ 下向き 0.8 ＋ 重力 0.5
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 3.45
  let (r0, r1) = (1.85, 2.45)
  arc((0, 0), start: 50deg, stop: 130deg, radius: R, anchor: "origin", mode: "PIE", fill: c.orange-l, stroke: none)
  arc((0, 0), start: 50deg, stop: 130deg, radius: r0, anchor: "origin", mode: "PIE", fill: c.blue.lighten(82%), stroke: none)
  arc((0, 0), start: 50deg, stop: 130deg, radius: R, anchor: "origin", stroke: (paint: c.orange, thickness: 0.9pt))
  for a in (50deg, 130deg) { line((0, 0), (R * calc.cos(a), R * calc.sin(a)), stroke: (paint: c.line, thickness: 0.6pt)) }
  circle((0, 0), radius: 0.06, fill: c.ink, stroke: none)
  content((0.12, -0.02), anchor: "north-west", lab(size: 8.5pt)[星の中心])
  content((0, 1.28), lab(size: 8.5pt, fill: c.blue)[内側の質量\ $M(r)$])
  rect((-0.4, r0), (0.4, r1), fill: white, stroke: (paint: c.ink, thickness: 1pt))
  content((0, (r0 + r1) / 2), lab(size: 8.5pt)[柱])
  content((-1.6, 3.15), anchor: "south-east", lab(size: 8.5pt, fill: c.orange)[星の表面])
  // 右に、3つの力を取り出して並べる
  let ox = 5.6
  let oy = 0.62
  line((ox - 0.5, oy), (ox + 4.6, oy), stroke: (paint: c.line, thickness: 0.6pt))
  arr((ox, oy), (ox, oy + 1.3 * 1.7), color: c.green, w: 2pt, s: 0.7)
  content((ox, oy - 0.1), anchor: "north", lab(size: 8.5pt, fill: c.green)[下の面を\ 押し上げる力])
  arr((ox + 2.0, oy + 1.3 * 1.7), (ox + 2.0, oy + 0.5 * 1.7), color: c.green, w: 2pt, s: 0.7)
  content((ox + 2.0, oy - 0.1), anchor: "north", lab(size: 8.5pt, fill: c.green)[上の面を\ 押し下げる力])
  arr((ox + 4.0, oy + 0.5 * 1.7), (ox + 4.0, oy), color: c.blue, w: 2pt, s: 0.7)
  content((ox + 4.0, oy - 0.1), anchor: "north", lab(size: 8.5pt, fill: c.blue)[柱にはたらく\ 重力])
  content((ox + 1.0, oy + 1.1), lab(size: 12pt)[$=$])
  content((ox + 3.0, oy + 1.1), lab(size: 12pt)[$+$])
  line((0.5, (r0 + r1) / 2), (ox - 0.75, oy + 1.9), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  content((ox + 2.0, oy + 2.6), anchor: "south", lab(size: 8.5pt, fill: c.sub)[柱が動かないなら])
})

// 図2.2：エネルギーの帳簿（熱 10・重力 −20・合計 −10 → 熱 11・重力 −22・合計 −11）
#let bars22 = ((10, -20, -10), (11, -22, -11))
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.098
  let names = ([熱], [重力], [合計])
  let cols = (c.orange, c.blue, c.purple)
  let xs = (0, 6.4)
  for (g, vals) in bars22.enumerate() {
    let ox = xs.at(g)
    line((ox - 0.5, 0), (ox + 3.7, 0), stroke: (paint: c.sub, thickness: 0.6pt))
    content((ox - 0.55, 0), anchor: "east", lab(size: 8pt, fill: c.sub)[0])
    for (k, v) in vals.enumerate() {
      let x = ox + 0.2 + 1.4 * k
      rect((x - 0.42, 0), (x + 0.42, v * s), fill: cols.at(k).lighten(70%), stroke: (paint: cols.at(k), thickness: 0.9pt))
      let up = v > 0
      content((x, v * s + (if up { 0.08 } else { -0.08 })), anchor: if up { "south" } else { "north" }, text(size: 9pt, weight: "bold", fill: cols.at(k), if up { $+#v$ } else { $#v$ }))
      content((x, if up { -0.1 } else { 0.1 }), anchor: if up { "north" } else { "south" }, lab(size: 8.5pt, fill: cols.at(k), names.at(k)))
    }
    content((ox + 1.6, 1.7), text(size: 9pt, weight: "bold", if g == 0 { [前] } else { [あと] }))
  }
  arr((4.05, 0.55), (5.45, 0.55), color: c.orange, w: 1.6pt, s: 0.7)
  content((4.75, 0.68), anchor: "south", lab(size: 8.5pt, fill: c.orange)[光を 1 出す])
})

// ── 第3章 ─────────────────────────────────────────────
// 図3.1：100歩のでたらめな歩み（1歩の長さは 1、向きは毎回でたらめに選んだ例。終点までは 9.96 歩ぶん）
#let walk = ((0.00, 0.00), (-0.17, -0.99), (0.75, -0.60), (1.34, 0.21), (2.29, -0.10), (2.70, 0.81), (3.58, 1.27), (4.16, 2.09), (4.17, 1.09), (4.79, 1.87), (4.44, 0.94), (5.03, 0.12), (4.32, -0.58), (3.79, 0.28), (2.79, 0.31), (3.36, -0.52), (3.89, -1.36), (4.86, -1.63), (3.87, -1.49), (2.89, -1.29), (1.94, -0.97), (2.83, -1.42), (3.82, -1.57), (4.18, -0.63), (3.83, -1.57), (4.70, -2.08), (5.46, -1.44), (5.07, -0.52), (4.99, -1.51), (4.23, -2.17), (4.98, -1.51), (5.68, -0.79), (6.51, -1.34), (5.96, -2.18), (5.49, -3.06), (5.06, -3.96), (6.03, -3.70), (6.94, -3.30), (6.86, -2.30), (7.33, -1.42), (7.01, -2.36), (7.92, -2.79), (7.23, -2.06), (6.42, -1.47), (5.44, -1.65), (5.51, -0.65), (4.51, -0.69), (5.29, -1.32), (4.82, -0.44), (5.40, 0.37), (5.63, -0.60), (6.40, -1.24), (5.65, -1.90), (5.03, -2.69), (4.17, -2.18), (4.87, -2.89), (4.75, -1.90), (5.06, -0.95), (4.11, -0.64), (4.90, -1.25), (5.85, -0.93), (4.88, -0.68), (4.45, -1.59), (4.91, -0.69), (3.93, -0.90), (4.87, -1.22), (3.93, -0.91), (3.96, 0.09), (4.93, 0.34), (5.92, 0.44), (6.13, -0.54), (5.43, -1.25), (6.30, -0.76), (6.65, -1.70), (7.60, -2.02), (6.63, -1.79), (7.62, -1.84), (6.99, -1.07), (7.14, -2.06), (7.46, -1.12), (7.64, -0.13), (7.11, -0.98), (7.87, -0.34), (8.87, -0.41), (9.20, 0.53), (9.63, 1.44), (10.59, 1.18), (11.49, 0.74), (11.20, -0.22), (10.35, -0.75), (9.46, -1.19), (8.46, -1.12), (8.41, -0.12), (9.29, -0.60), (9.61, 0.35), (9.32, 1.30), (8.67, 0.54), (9.67, 0.54), (9.62, 1.54), (9.45, 2.53), (9.83, 1.60))
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.455
  let P(p) = (p.at(0) * s, p.at(1) * s)
  line(..walk.map(P), stroke: (paint: c.orange, thickness: 0.8pt))
  let (a, b) = (P(walk.first()), P(walk.last()))
  line(a, b, stroke: (paint: c.ink, thickness: 1.2pt, dash: "dashed"), mark: (end: "stealth", fill: c.ink, scale: 0.6))
  circle(a, radius: 0.09, fill: c.ink, stroke: none)
  content((a.at(0) - 0.15, a.at(1) + 0.05), anchor: "east", lab(size: 8.5pt)[出発])
  circle(b, radius: 0.09, fill: c.ink, stroke: none)
  content((b.at(0) + 0.95, b.at(1) + 0.35), anchor: "west", lab(size: 8.5pt)[100歩のあと])
  line((b.at(0) + 0.1, b.at(1) + 0.03), (b.at(0) + 0.9, b.at(1) + 0.33), stroke: (paint: c.sub, thickness: 0.4pt))
  content((1.2, 0.98), anchor: "south", lab(size: 8.5pt)[まっすぐなら約10歩ぶん])
  line((1.2, 0.95), (1.4, 0.27), stroke: (paint: c.sub, thickness: 0.4pt))
  // 1歩
  line((0.2, -1.45), (0.2 + s, -1.45), stroke: (paint: c.orange, thickness: 1.6pt))
  content((0.3 + s, -1.45), anchor: "west", lab(size: 8.5pt, fill: c.orange)[1歩の長さ])
})

// 図3.2：4つの陽子が、ヘリウム4 の原子核になる。陽子＝白ぬき、中性子（に変わったもの）＝赤
#let nuc(p, kind, r: 0.27) = {
  import cetz.draw: *
  if kind == "p" {
    circle(p, radius: r, fill: white, stroke: (paint: c.ink, thickness: 0.9pt))
    content(p, lab(size: 8.5pt)[$p$])
  } else {
    circle(p, radius: r, fill: c.red-l, stroke: (paint: c.red, thickness: 0.9pt))
    content(p, lab(size: 8.5pt, fill: c.red)[$n$])
  }
}
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for (x, y) in ((0, 0.75), (1.0, 0.75), (0, -0.25), (1.0, -0.25)) { nuc((x, y), "p") }
  content((0.5, -0.75), anchor: "north", lab(size: 8.5pt)[陽子 4つ])
  rect((-0.4, -0.62), (1.4, 0.12), radius: 0.12, stroke: (paint: c.red, thickness: 0.7pt, dash: "dashed"))
  content((-0.55, -0.25), anchor: "east", lab(size: 8.5pt, fill: c.red)[中性子に\ 変わる2つ])
  arr((1.75, 0.25), (3.25, 0.25), color: c.sub, w: 1.2pt)
  content((2.5, 0.35), anchor: "south", lab(size: 8.5pt, fill: c.sub)[何段も\ かけて])
  for (x, y, k) in ((4.15, 0.5, "p"), (4.67, 0.5, "n"), (4.15, 0.0, "n"), (4.67, 0.0, "p")) { nuc((x, y), k) }
  content((4.4, -0.75), anchor: "north", lab(size: 8.5pt)[ヘリウム4\ （約 0.7% 軽い）])
  content((5.55, 0.25), lab(size: 11pt)[$+$])
  circle((6.3, 0.62), radius: 0.17, fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.7pt))
  circle((6.75, 0.62), radius: 0.17, fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.7pt))
  for x in (6.3, 6.75) { content((x, 0.62), lab(size: 8pt, fill: c.sub)[$+$]) }
  content((7.05, 0.62), anchor: "west", lab(size: 8.5pt)[陽電子 2つ])
  for x in (6.3, 6.75) { circle((x, -0.02), radius: 0.06, fill: c.sub, stroke: none) }
  content((7.05, -0.02), anchor: "west", lab(size: 8.5pt)[ニュートリノ 2つ])
  content((9.75, 0.25), lab(size: 11pt)[$+$])
  arr((10.15, 0.25), (11.35, 0.25), color: c.orange, w: 2.2pt, s: 0.8)
  content((10.75, -0.75), anchor: "north", lab(size: 8.5pt, fill: c.orange)[エネルギー])
})

// ── 第4章 ─────────────────────────────────────────────
// 図4.1：HR図（模式図。本編 図6.1 と図6.2 を1枚にした）。横は log10 T、縦は log10(L/L_sun)。
// 主系列は L = M^3.5、R = M^0.8（M = 0.2〜20）。太陽の道すじの点の位置はおおよそ
#let ms41(m) = {
  let ll = 3.5 * calc.log(m)
  let lt = calc.log(5772) + (ll - 1.6 * calc.log(m)) / 4
  (lt, ll)
}
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let X(lt) = (5.15 - lt) * 5.5
  let Y(ll) = (ll + 4.4) * 0.46
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, 0), (X(3.35) + 0.1, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, Y(5.1)), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  for (tk, s) in ((100000, [10万]), (30000, [3万]), (10000, [1万]), (3000, [3000])) {
    let x = X(calc.log(tk))
    line((x, -0.05), (x, 0.05), stroke: st)
    content((x, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub, s))
  }
  content((X(4.25), -0.5), anchor: "north", lab(size: 8.5pt, fill: c.sub)[表面の温度（K）　左ほど熱い])
  for (v, s) in ((-4, [1万分の1]), (-2, [100分の1]), (0, [1]), (2, [100倍]), (4, [1万倍])) {
    line((-0.05, Y(v)), (0.05, Y(v)), stroke: st)
    content((-0.12, Y(v)), anchor: "east", lab(size: 8pt, fill: c.sub, s))
  }
  content((-0.12, Y(5.1)), anchor: "east", lab(size: 8.5pt, fill: c.sub)[光度（太陽 $= 1$）])
  let P(p) = (X(calc.log(p.at(0))), Y(p.at(1)))
  // 主系列
  let ms = range(0, 41).map(i => {
    let q = ms41(0.2 * calc.pow(100, i / 40))
    (X(q.at(0)), Y(q.at(1)))
  })
  line(..ms, stroke: (paint: c.orange.lighten(65%), thickness: 11pt, cap: "round"))
  content((X(4.13), Y(1.35)), anchor: "east", lab(size: 9pt, fill: c.orange)[主系列（水素を燃やす星）])
  // 太陽の道すじ
  let rg = ((5772, 0), (5500, 0.25), (5000, 0.45), (4600, 1.0), (4200, 2.0), (3600, 3.45))
  line(..rg.map(P), stroke: (paint: c.red, thickness: 1.3pt), mark: (end: "stealth", fill: c.red, scale: 0.6))
  let wd = ((3600, 3.55), (10000, 3.65), (100000, 3.5), (120000, 2.0), (60000, 0.0), (20000, -2.0), (8000, -3.6))
  line(..wd.map(P), stroke: (paint: c.blue, thickness: 1.2pt, dash: "dashed"), mark: (end: "stealth", fill: c.blue, scale: 0.6))
  // 10倍重い星と太陽
  let q = ms41(10)
  circle((X(q.at(0)), Y(q.at(1))), radius: 0.1, fill: c.orange, stroke: none)
  content((X(q.at(0)) + 0.15, Y(q.at(1)) + 0.14), anchor: "south-west", lab(size: 8.5pt, fill: c.orange)[10倍重い星])
  circle(P((5772, 0)), radius: 0.1, fill: c.orange, stroke: none)
  content((P((5772, 0)).at(0) - 0.2, P((5772, 0)).at(1) - 0.12), anchor: "north-east", lab(size: 8.5pt, fill: c.orange)[今の太陽])
  content((P((4200, 2.0)).at(0) + 0.15, P((4200, 2.0)).at(1) - 0.05), anchor: "west", lab(size: 8.5pt, fill: c.red)[赤色巨星へ])
  content((X(4.76), Y(3.65) + 0.1), anchor: "south", lab(size: 8.5pt, fill: c.blue)[外側のガスを失う])
  content((P((20000, -2.0)).at(0) + 0.3, P((20000, -2.0)).at(1) + 0.22), anchor: "west", lab(size: 8.5pt, fill: c.blue)[白色矮星として冷える])
})

// 図4.2：電子の席。幅 1 の箱と、幅を 1/1.5 にした箱の準位（E ∝ n²/L²）。1つの準位に2つずつ、下から8個
#let E42(n, L) = 0.075 * n * n / (L * L)
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let W = 3.0
  for (ox, L, name) in ((0, 1, [広いところ]), (6.0, 1 / 1.5, [押しこめたところ])) {
    let w = W * L
    line((ox, 3.1), (ox, 0), (ox + w, 0), (ox + w, 3.1), stroke: (paint: c.sub, thickness: 1.2pt))
    for n in range(1, 5) {
      let y = E42(n, L)
      line((ox, y), (ox + w, y), stroke: (paint: c.line, thickness: 0.9pt))
      for d in (-0.22, 0.22) { circle((ox + w / 2 + d, y), radius: 0.09, fill: c.green, stroke: none) }
    }
    content((ox + w / 2, -0.12), anchor: "north", text(size: 9pt, weight: "bold", name))
    let top = E42(4, L)
    line((ox + w + 0.25, 0), (ox + w + 0.25, top), stroke: (paint: c.green, thickness: 1pt), mark: (end: "stealth", fill: c.green, scale: 0.5))
  }
  content((3.4, 0.65), anchor: "west", lab(size: 8.5pt, fill: c.green, al: left, w: 2.1cm)[遅い席で\ 足りる])
  content((8.4, 1.4), anchor: "west", lab(size: 8.5pt, fill: c.green, al: left, w: 3.6cm)[速く動く席にまで\ 入るしかない])
  arr((4.35, 2.4), (5.75, 2.4), color: c.blue, w: 1.4pt)
  content((5.05, 2.52), anchor: "south", lab(size: 8.5pt, fill: c.blue)[重力で縮む])
  content((-0.12, 3.1), anchor: "east", lab(size: 8.5pt, fill: c.sub, al: right, w: 1.7cm)[上ほど\ 速く動く席])
})

// 図4.3：大きさ比べ。区切りごとに縮尺がちがう（区切りの中では、半径の比をそのまま描く）
#let R43 = (sun: 6.957e5, earth: 6.37e3, wd: 5.9e3, ns: 11, bh: 29.5) // km
#let fig43 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // 1：太陽 1.3 cm
  let k1 = 1.3 / R43.sun
  circle((1.3, 0), radius: 1.3, fill: c.orange-l, stroke: (paint: c.orange, thickness: 1pt))
  content((1.3, 0), lab(size: 8.5pt, fill: c.orange)[太陽\ 70万 km])
  circle((3.15, 0), radius: R43.earth * k1, fill: c.ink, stroke: none)
  line((3.15, 0.55), (3.15, 0.1), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.35))
  content((3.15, 0.6), anchor: "south", lab(size: 8.5pt)[地球\ （この点）])
  // 2：地球 1.1 cm
  let k2 = 1.1 / R43.earth
  let o2 = 5.75
  circle((o2, 0), radius: R43.earth * k2, fill: c.gray-l, stroke: (paint: c.ink, thickness: 1pt))
  content((o2, 0), lab(size: 8.5pt)[地球\ 6400 km])
  circle((o2 + 2.35, 0), radius: R43.wd * k2, fill: c.blue-l, stroke: (paint: c.blue, thickness: 1pt))
  content((o2 + 2.35, 0), lab(size: 8.5pt, fill: c.blue)[白色矮星\ 5900 km])
  // 3：ブラックホール 1.15 cm
  let k3 = 1.15 / R43.bh
  let o3 = 10.6
  circle((o3, 0), radius: R43.ns * k3, fill: c.red-l, stroke: (paint: c.red, thickness: 1pt))
  content((o3, -0.55), anchor: "north", lab(size: 8.5pt, fill: c.red)[中性子星\ 11 km])
  circle((o3 + 2.0, 0), radius: R43.bh * k3, fill: c.ink, stroke: none)
  content((o3 + 2.0, 0), lab(size: 8.5pt, fill: white)[ブラック\ ホール\ 30 km])
  for x in (4.15, 9.65) { line((x, -1.35), (x, 1.35), stroke: (paint: c.line, thickness: 0.8pt)) }
  for (x, s) in ((1.95, [縮尺 1]), (6.9, [縮尺 2：約100倍に拡大]), (11.8, [縮尺 3：さらに約200倍])) {
    content((x, -1.55), anchor: "north", lab(size: 8.5pt, fill: c.sub, s))
  }
})

// 図4.4：降着円盤（本編 図8.1）。いちばん内側の安定な円軌道は 3 r_s
#let fig44 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let rs = 0.36
  let f = 0.3
  for (k, a) in (4.0, 3.2, 2.45, 1.75).enumerate() {
    let col = (c.orange.lighten(85%), c.orange.lighten(65%), c.orange.lighten(40%), c.orange.lighten(10%)).at(k)
    circle((0, 0), radius: (a, a * f), fill: col, stroke: none)
  }
  circle((0, 0), radius: (3 * rs, 3 * rs * f), fill: white, stroke: (paint: c.ink, thickness: 0.8pt, dash: "dashed"))
  circle((0, 0), radius: rs, fill: c.ink, stroke: none)
  arc((0, 0), start: 205deg, stop: 330deg, radius: (2.85, 2.85 * f), anchor: "origin", stroke: (paint: c.ink, thickness: 0.8pt), mark: (end: "stealth", fill: c.ink, scale: 0.5))
  line((rs * 0.7, rs * 0.7), (1.5, 1.35), stroke: (paint: c.sub, thickness: 0.5pt))
  content((1.55, 1.4), anchor: "west", lab(size: 8.5pt)[事象の地平線（光も出られない）])
  line((-3 * rs * 0.8, 3 * rs * f * 0.6), (-1.5, 1.35), stroke: (paint: c.sub, thickness: 0.5pt))
  content((-1.55, 1.4), anchor: "east", lab(size: 8.5pt)[円盤の内側の端（地平線の3倍の半径）])
  content((4.15, 0), anchor: "west", lab(size: 8.5pt, fill: c.orange)[内側ほど熱く、\ 明るい])
  content((-4.15, 0), anchor: "east", lab(size: 8.5pt, al: right)[回りながら、\ 少しずつ落ちる])
})

// ── 第5章 ─────────────────────────────────────────────
// 図5.1：距離と速さ。直線は v = 70 km/s/Mpc × D。点は、直線のまわりに数百 km/s ずつばらつかせて作った例
#let gal51 = ((25, 2150), (45, 2800), (62, 4700), (80, 5250), (118, 8650), (135, 9100), (160, 11600), (178, 12100), (222, 15900), (245, 16800), (268, 19100), (290, 20000), (320, 22700), (345, 23900))
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 8.0 / 380
  let sy = 2.95 / 26600
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.15, 0), (390 * sx + 0.1, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.15), (0, 28500 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((390 * sx + 0.2, 0), anchor: "west", lab(size: 8.5pt, fill: c.sub)[距離（Mpc）])
  content((0.12, 28500 * sy), anchor: "west", lab(size: 8.5pt, fill: c.sub)[遠ざかる速さ（km/s）])
  for d in (100, 200, 300) {
    line((d * sx, -0.05), (d * sx, 0.05), stroke: st)
    content((d * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[#d])
  }
  for v in (7000, 14000, 21000) {
    line((-0.05, v * sy), (0.05, v * sy), stroke: st)
    content((-0.12, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[#v])
  }
  line((0, 0), (375 * sx, 70 * 375 * sy), stroke: (paint: c.red, thickness: 1.1pt))
  for (d, v) in gal51 { circle((d * sx, v * sy), radius: 0.06, fill: c.ink, stroke: none) }
  for d in (100, 200) {
    let p = (d * sx, 70 * d * sy)
    line((d * sx, 0), p, stroke: (paint: c.red, thickness: 0.6pt, dash: "dotted"))
    line((0, 70 * d * sy), p, stroke: (paint: c.red, thickness: 0.6pt, dash: "dotted"))
    circle(p, radius: 0.09, fill: c.red, stroke: none)
  }
  content((100 * sx + 0.2, 7000 * sy - 0.15), anchor: "north-west", lab(size: 8.5pt, fill: c.red)[100 $div$ 7000])
  content((200 * sx + 0.2, 14000 * sy - 0.15), anchor: "north-west", lab(size: 8.5pt, fill: c.red, al: left, w: 4cm)[200 $div$ 14000\ どちらも約140億年])
})

// 図5.2：宇宙の時計。横は始まりからの時刻、縦は光の温度（どちらも対数）。
// 物質と放射の宇宙の解 t = t1[(y − 2)√(1 + y) + 2]（y = a/a_eq）と、物質と暗黒エネルギーの解をつなぐ。T = 2.725/a。
// 電子と陽電子が消える前（t < 5 s）は、本編の 0.86 MeV の式に合わせて 0.748 倍（5 s から 100 s のあいだで1倍へつなぐ）
#let H52 = 67.7e3 / 3.086e22
#let aeq52 = 9.1e-5 / 0.31
#let t52(a) = {
  let y = a / aeq52
  if a < 0.05 {
    let g = if y < 0.001 { 0.75 * y * y } else { (y - 2) * calc.sqrt(1 + y) + 2 }
    2 / 3 * calc.pow(aeq52, 1.5) / (H52 * calc.sqrt(0.31)) * g
  } else {
    let u = calc.sqrt(0.69 / 0.31) * calc.pow(a, 1.5)
    2 / (3 * H52 * calc.sqrt(0.69)) * calc.ln(u + calc.sqrt(u * u + 1))
  }
}
#let T52(a) = {
  let lt = calc.log(t52(a))
  let lo = calc.log(5)
  let g = calc.log(0.748) * (1 - calc.max(0, calc.min(1, (lt - lo) / (2 - lo))))
  calc.log(2.725 / a) + g
}
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let X(lt) = (lt + 0.8) * 0.56
  let Y(lT) = lT * 0.46
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, 0), (X(18.6), 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, Y(11.1)), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  let yr = calc.log(3.156e7)
  for (l, s) in ((0, [1秒]), (calc.log(86400), [1日]), (yr, [1年]), (yr + 4, [1万年]), (yr + 8, [1億年])) {
    line((X(l), -0.05), (X(l), 0.05), stroke: st)
    content((X(l), -0.12), anchor: "north", lab(size: 8pt, fill: c.sub, s))
  }
  content((X(18.6), -0.12), anchor: "north-east", lab(size: 8.5pt, fill: c.sub)[時刻])
  for (l, s) in ((0, [1 K]), (3, [1000 K]), (6, [100万 K]), (9, [10億 K])) {
    line((-0.05, Y(l)), (0.05, Y(l)), stroke: st)
    content((-0.12, Y(l)), anchor: "east", lab(size: 8pt, fill: c.sub, s))
  }
  content((-0.12, Y(11.1)), anchor: "east", lab(size: 8.5pt, fill: c.sub)[光の温度])
  let la0 = -10.15
  line(..range(0, 121).map(i => { let a = calc.pow(10, la0 * (1 - i / 120)); (X(calc.log(t52(a))), Y(T52(a))) }), stroke: (paint: c.orange, thickness: 1.6pt))
  let pts = (
    (0, 10.0, [1秒：中性子と陽子の入れかわりが止まる]),
    (calc.log(240), calc.log(8.2e8), [4分：ヘリウムができる]),
    (yr + calc.log(3.8e5), calc.log(3000), [38万年：光がまっすぐ\ 飛びはじめる]),
    (yr + calc.log(1.38e10), calc.log(2.725), [138億年：今]),
  )
  for (k, (lt, lT, s)) in pts.enumerate() {
    circle((X(lt), Y(lT)), radius: 0.1, fill: c.red, stroke: none)
    if k < 3 {
      content((X(lt) + 0.2, Y(lT) + 0.05), anchor: "south-west", lab(size: 8.5pt, al: left, s))
    } else {
      content((X(lt) + 0.2, Y(lT) + 0.08), anchor: "south-west", lab(size: 8.5pt, s))
    }
  }
})

// 図5.3：中性子2つと陽子14個から、ヘリウム4 が1つと、余った陽子12個
#let fig53 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let d = 0.62
  for i in range(16) {
    let (col, row) = (calc.rem(i, 4), calc.quo(i, 4))
    nuc((col * d, -row * d), if i in (5, 10) { "n" } else { "p" }, r: 0.25)
  }
  content((1.5 * d, 0.45), anchor: "south", lab(size: 8.5pt)[中性子 2、陽子 14])
  arr((3.0, -1.5 * d), (4.5, -1.5 * d), color: c.sub, w: 1.2pt)
  // ヘリウム4
  let hx = 5.6
  circle((hx + 0.27, -1.5 * d), radius: 0.68, fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.9pt))
  for (x, y, k) in ((0, 0.27, "p"), (0.54, 0.27, "n"), (0, -0.27, "n"), (0.54, -0.27, "p")) { nuc((hx + x, -1.5 * d + y), k, r: 0.25) }
  content((hx + 0.27, -1.5 * d - 0.8), anchor: "north", lab(size: 8.5pt, fill: c.orange)[ヘリウム4：重さ 4])
  content((7.5, -1.5 * d), lab(size: 11pt)[$+$])
  for i in range(12) {
    let (col, row) = (calc.rem(i, 4), calc.quo(i, 4))
    nuc((8.6 + col * d, -0.5 * d - row * d), "p", r: 0.25)
  }
  content((8.6 + 1.5 * d, -1.5 * d - 1.0), anchor: "north", lab(size: 8.5pt)[陽子（水素）：重さ 12])
})

// ── 第6章 ─────────────────────────────────────────────
// 図6.1：回転曲線（本編 図12.1 と同じ式）。G = 4.30e-6 kpc (km/s)²/M_sun
// 光る物質 M_vis = 6e10[1 − (1 + r/3)e^(−r/3)]、暗黒物質 M_h = (200²/G)(r − 5 arctan(r/5))
#let G61 = 4.30e-6
#let Mvis(r) = 6e10 * (1 - (1 + r / 3) * calc.exp(-r / 3))
#let Mh(r) = 200 * 200 / G61 * (r - 5 * calc.atan(r / 5).rad())
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.29, 0.0118)
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, 0), (sx * 31.5, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, sy * 285), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  for r in (10, 20, 30) {
    line((sx * r, -0.05), (sx * r, 0.05), stroke: st)
    content((sx * r, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[#r])
  }
  content((sx * 31.5 + 0.1, 0), anchor: "west", lab(size: 8.5pt, fill: c.sub, al: left, w: 2.4cm)[中心からの\ 距離（kpc）])
  for v in (100, 200) {
    line((-0.05, sy * v), (0.05, sy * v), stroke: st)
    content((-0.12, sy * v), anchor: "east", lab(size: 8pt, fill: c.sub)[#v])
  }
  content((0.12, sy * 285), anchor: "west", lab(size: 8.5pt, fill: c.sub)[回る速さ（km/s）])
  let rs = range(1, 121).map(i => 0.25 * i)
  line(..rs.map(r => (sx * r, sy * calc.sqrt(G61 * Mvis(r) / r))), stroke: (paint: c.orange, thickness: 1.3pt, dash: "dashed"))
  line(..rs.map(r => (sx * r, sy * calc.sqrt(G61 * (Mvis(r) + Mh(r)) / r))), stroke: (paint: c.blue, thickness: 1.6pt))
  content((sx * 19, sy * 82), anchor: "north", lab(size: 8.5pt, fill: c.orange)[光る物質の重さだけなら、外ほど遅い])
  content((sx * 19, sy * 222), anchor: "south", lab(size: 8.5pt, fill: c.blue)[測った速さは、外でもほとんど落ちない])
})

// 図6.2：宇宙の中身の帯。今と、38万年後（1 + z = 1101）。値は Ω から計算（光とニュートリノ 9.1e-5、物質 0.31（うちふつう 0.049）、暗黒エネルギー 0.69）
#let comp62(q) = {
  let v = (0.049 * calc.pow(q, 3), 0.261 * calc.pow(q, 3), 9.1e-5 * calc.pow(q, 4), 0.69)
  let s = v.sum()
  v.map(x => 100 * x / s)
}
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let W = 11.5
  let cols = (c.ink, c.blue, c.orange, c.purple)
  let fills = (c.line, c.blue-l, c.orange-l, c.purple-l)
  let band(y, vals, names, title) = {
    let x = 0
    for k in range(4) {
      let w = vals.at(k) / 100 * W
      if w > 0.05 {
        rect((x, y), (x + w, y + 0.8), fill: fills.at(k), stroke: (paint: cols.at(k), thickness: 0.9pt))
        if names.at(k) != none { content((x + w / 2, y + 0.425), lab(size: 8.5pt, fill: cols.at(k), names.at(k))) }
      }
      x = x + w
    }
    content((-0.15, y + 0.425), anchor: "east", text(size: 9pt, weight: "bold", title))
  }
  band(1.35, comp62(1101), ([12%], [暗黒物質 64%], [光など 24%], none), [38万年後])
  band(0, comp62(1), (none, [暗黒物質 26%], none, [暗黒エネルギー 69%]), [今])
  content((0.29, -0.12), anchor: "north-west", lab(size: 8.5pt)[ふつうの物質 5%])
  line((0.29, 0.2), (0.29, -0.2), stroke: (paint: c.ink, thickness: 0.6pt))
  content((0.0, 2.22), anchor: "south-west", lab(size: 8.5pt)[ふつうの物質])
  content((W, 2.22), anchor: "south-east", lab(size: 8.5pt, fill: c.purple)[暗黒エネルギーは、ほぼ 0%])
})

// 図1.3　円軌道で模式化。2つの軌道の半径の和が相対軌道の半径。
#let fig13 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for (r, sign, name) in ((0.65, -1, [主星]), (1.3, 1, [伴星])) {
    let st = if sign < 0 { 1pt + c.blue } else { (thickness: 0.95pt, paint: c.blue, dash: "dashed") }
    circle((0, 0), radius: r, stroke: st)
    circle((sign * r, 0), radius: if sign < 0 { 0.12 } else { 0.085 }, fill: c.blue, stroke: none)
    let t = if sign < 0 { 220deg } else { 40deg }
    arr((r * calc.cos(t), r * calc.sin(t)), (r * calc.cos(t + 10deg), r * calc.sin(t + 10deg)), color: c.blue, s: 0.4)
    line((sign * r, -0.2), (sign * r, -1.76), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
    content((2.35 * sign, 0), lab(fill: c.blue)[#name])
    line((sign * 1.91, 0), (sign * (r + 0.16), 0), stroke: 0.55pt + c.sub)
  }
  circle((0, 0), radius: 0.065, fill: c.ink, stroke: none)
  line((0, 0.12), (0, 1.68), (0.58, 1.68), stroke: 0.55pt + c.ink)
  content((0.68, 1.68), anchor: "west", lab()[重心])
  line((-0.65, -1.67), (1.3, -1.67), stroke: 0.65pt + c.sub, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.4))
  content((0.33, -2.03), lab()[約 20 au])
  for (y, label, val) in ((0.91, [軌道の長半径の和], [約 20 au]), (0.0, [公転周期], [約50年]), (-0.91, [合計の質量], [約3.2太陽質量])) {
    content((3.88, y), anchor: "west", lab()[#label])
    content((9.47, y), anchor: "east", lab(fill: c.blue)[#val])
  }
})
