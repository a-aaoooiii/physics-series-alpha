// 読み物 第33巻の図（CeTZ）
// 曲線は式から描く（図3.3・4.3・4.4 は模式図）。式と、図に書いた数は checks/check_r33.py で確かめる。
// 色の意味：エントロピー＝青、圧力＝橙（本編 図3.1 と同じ）。熱＝赤、仕事＝緑（第32巻と同じ）。物質の移動＝橙（本編 図1.1）。
// 相：固体＝青、液体＝緑、気体＝赤（本編 図6.1）。等温線：1.1Tc＝緑、Tc＝赤、0.9Tc＝青（本編 図8.1。図6.1・6.2 の相の名前は文字で書く）。
// 章のファイルからは、使う図の名前だけを import する（companion.typ の部品を上書きしないように）。

#import "@preview/cetz:0.5.3"
#import "/template/common/physics.typ": c
#import "/template/common/figs.typ": arr, curve, lab, xy-axes, fplot

#let bl(body, col, bg: white, size: 8pt) = box(fill: bg, inset: 1.2pt, lab(size: size, fill: col, body))

// ── 見取り図（はじめに 図0.1、おわりに 図0.2）─────────────────
#let map-draw(route: false) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let hh = 0.55
  let node(p, w, a, b, col, fc) = {
    rect((p.at(0) - w, p.at(1) - hh), (p.at(0) + w, p.at(1) + hh), radius: 0.12, fill: fc, stroke: (paint: col, thickness: 1pt))
    if b == none { content(p, text(size: 9.5pt, weight: "bold", fill: col, a)) } else {
      content((p.at(0), p.at(1) + 0.2), text(size: 9.5pt, weight: "bold", fill: col, a))
      content((p.at(0), p.at(1) - 0.24), lab(size: 8pt, fill: c.ink, b))
    }
  }
  let A = (1.45, 2.0)
  let C = (6.6, 2.0)
  let D = (11.75, 2.0)
  let B = (1.45, -0.5)
  let E = (6.6, -0.5)
  let F = (11.75, -0.5)
  let G = (6.6, -2.2)
  let (wl, wm, wr) = (1.45, 1.65, 1.45)
  let st = (paint: c.sub, thickness: 0.8pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  if route {
    let rt = (paint: c.purple.transparentize(45%), thickness: 5pt, cap: "round")
    for (p, q) in (
      ((1.45, A.at(1) - hh), (1.45, B.at(1) + hh)),
      ((A.at(0) + wl, 2.0), (C.at(0) - wm, 2.0)),
      ((C.at(0) + wm, 2.0), (D.at(0) - wr, 2.0)),
      ((B.at(0) + wl, -0.5), (E.at(0) - wm, -0.5)),
      ((6.6, C.at(1) - hh), (6.6, E.at(1) + hh)),
      ((11.75, D.at(1) - hh), (11.75, F.at(1) + hh)),
      ((F.at(0) - wr, -0.5), (E.at(0) + wm, -0.5)),
      ((6.6, E.at(1) - hh), (6.6, G.at(1) + hh)),
    ) { line(p, q, stroke: rt) }
  }
  node(A, wl, [切り離された物], [$S$ は減らない], c.ink, c.gray-l)
  node(C, wm, [$F$ や $G$ が最小], [温度や圧力を決めたとき], c.blue, c.blue-l)
  node(D, wr, [測れる量], [温度・圧力・体積], c.green, c.green-l)
  node(B, wl, [物質の高さ $mu$], none, c.orange, c.orange-l)
  node(E, wm, [相図], [固体・液体・気体の地図], c.red, c.red-l)
  node(F, wr, [1つの状態方程式], [液体と気体の両方], c.green, c.green-l)
  node(G, wm, [沸点・融点の変化], none, c.red, c.red-l)
  let ar(p, q) = line(p, q, stroke: st, mark: mk)
  ar((1.45, A.at(1) - hh - 0.05), (1.45, B.at(1) + hh + 0.07))
  content((1.65, 0.75), anchor: "west", lab(size: 8.5pt)[物質の量も変える])
  ar((A.at(0) + wl + 0.05, 2.0), (C.at(0) - wm - 0.07, 2.0))
  content(((A.at(0) + wl + C.at(0) - wm) / 2, 2.15), anchor: "south", lab(size: 8.5pt, w: 2cm)[決める量を\ 取りかえる])
  ar((C.at(0) + wm + 0.05, 2.0), (D.at(0) - wr - 0.07, 2.0))
  content(((C.at(0) + wm + D.at(0) - wr) / 2, 2.15), anchor: "south", lab(size: 8.5pt, w: 2cm)[微分の順番を\ 入れかえる])
  ar((B.at(0) + wl + 0.05, -0.5), (E.at(0) - wm - 0.07, -0.5))
  content(((B.at(0) + wl + E.at(0) - wm) / 2, -0.65), anchor: "north", lab(size: 8.5pt, w: 2cm)[いちばん低い\ 相が現れる])
  ar((6.6, C.at(1) - hh - 0.05), (6.6, E.at(1) + hh + 0.07))
  content((6.8, 0.75), anchor: "west", lab(size: 8.5pt)[$G = mu n$])
  ar((11.75, D.at(1) - hh - 0.05), (11.75, F.at(1) + hh + 0.07))
  content((11.55, 0.75), anchor: "east", lab(size: 8.5pt)[2つの手直し])
  ar((F.at(0) - wr - 0.05, -0.5), (E.at(0) + wm + 0.07, -0.5))
  content(((F.at(0) - wr + E.at(0) + wm) / 2, -0.35), anchor: "south", lab(size: 8.5pt, w: 2cm)[波の部分を\ 2つの相に])
  ar((6.6, E.at(1) - hh - 0.05), (6.6, G.at(1) + hh + 0.07))
  content((6.8, -1.4), anchor: "west", lab(size: 8.5pt)[境目の線にそって動く])
  if route {
    let tag(p, n) = {
      circle(p, radius: 0.2, fill: c.purple, stroke: none)
      content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
    }
    tag((1.1, 0.75), 1)
    tag((3.92, 1.68), 2)
    tag((9.28, 1.68), 3)
    tag((3.92, -0.18), 4)
    tag((6.25, 0.75), 4)
    tag((6.25, -1.4), 5)
    tag((12.1, 0.75), 6)
    tag((9.28, -0.82), 6)
  }
})
#let figmap = map-draw(route: false)
#let figmap2 = map-draw(route: true)

// ── 第1章 ─────────────────────────────────────────────
// 図1.1：左、穴のあいた壁。右、化学ポテンシャルの高さ。高さの差は RT ln 2 ≈ 1.7×10³ J/mol
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let h = 1.9
  rect((0, 0), (2.7, h), fill: c.blue.lighten(62%), stroke: none)
  rect((2.7, 0), (5.4, h), fill: c.blue.lighten(86%), stroke: none)
  rect((0, 0), (5.4, h), fill: none, stroke: 1pt + c.ink)
  line((2.7, 0), (2.7, 0.68), stroke: 1.4pt + c.ink)
  line((2.7, 1.12), (2.7, h), stroke: 1.4pt + c.ink)
  arr((2.15, 0.9), (3.3, 0.9), color: c.orange, w: 1.5pt)
  content((1.3, 1.5), lab(size: 8.5pt)[濃さ2倍])
  content((4.1, 1.5), lab(size: 8.5pt)[濃さ1倍])
  content((1.05, 0.35), lab(size: 8.5pt)[300 K])
  content((4.35, 0.35), lab(size: 8.5pt)[300 K])
  // 高さ
  let (y1, y2) = (1.75, 0.55)
  line((6.6, -0.05), (6.6, 2.25), stroke: (paint: c.sub, thickness: 0.6pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((6.6, 2.3), anchor: "south", lab(size: 8.5pt)[$mu$])
  line((6.9, y1), (8.9, y1), stroke: 2pt + c.ink)
  line((9.3, y2), (11.3, y2), stroke: 2pt + c.ink)
  content((7.9, y1 + 0.1), anchor: "south", lab(size: 8.5pt)[濃い部屋])
  content((10.3, y2 - 0.12), anchor: "north", lab(size: 8.5pt)[薄い部屋])
  line((8.9, y1), (11.55, y1), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  arr((8.55, y1 - 0.12), (9.65, y2 + 0.15), color: c.orange, w: 1.5pt)
  line((11.0, y2 + 0.05), (11.0, y1), stroke: (paint: c.ink, thickness: 0.7pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.4))
  content((11.15, (y1 + y2) / 2), anchor: "west", lab(size: 8.5pt, w: 1.9cm)[1 mol あたり $1.7 times 10^3$~J])
})

// 図1.2：同じ状態の2つを合わせる
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let box2(x0, w, a, b) = {
    rect((x0, 0), (x0 + w, 1.5), stroke: 1pt + c.ink, fill: c.blue-l)
    content((x0 + w / 2, 1.02), lab(size: 8.5pt, a))
    content((x0 + w / 2, 0.45), lab(size: 8.5pt, fill: c.orange, b))
  }
  box2(0, 2.3, [$V, U, S, n$], [$T, P, mu$])
  box2(2.6, 2.3, [$V, U, S, n$], [$T, P, mu$])
  arr((5.15, 0.75), (6.05, 0.75), color: c.ink)
  content((5.6, 0.88), anchor: "south", lab(size: 8pt)[合わせる])
  box2(6.3, 4.6, [$2 V, 2 U, 2 S, 2 n$], [$T, P, mu$])
})

// ── 第2章 ─────────────────────────────────────────────
// 図2.1：体積を2倍にする2つのやり方（300 K、1 mol）。仕事 RT ln 2 ≈ 1.7×10³ J と 0
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let h = 1.1
  // 部屋
  for x0 in (0, 7.0) {
    rect((x0, -1.35), (x0 + 6.1, 2.0), radius: 0.1, fill: none, stroke: (paint: c.line, thickness: 0.8pt))
  }
  content((0.12, 1.9), anchor: "north-west", lab(size: 8pt, fill: c.sub)[300 K の部屋])
  content((7.12, 1.9), anchor: "north-west", lab(size: 8pt, fill: c.sub)[300 K の部屋])
  // 左：ゆっくり
  rect((0.5, 0), (3.5, h), fill: c.blue-l, stroke: none)
  line((3.9, 0), (0.5, 0), (0.5, h), (3.9, h), stroke: 1pt + c.ink)
  line((2.0, 0.04), (2.0, h - 0.04), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"))
  rect((3.5, 0.03), (3.7, h - 0.03), fill: c.gray-l, stroke: 0.8pt + c.ink)
  arr((3.8, 0.35), (4.9, 0.35), color: c.green, w: 1.6pt)
  content((3.85, 0.48), anchor: "south-west", lab(size: 8pt, fill: c.green)[仕事 $1.7 times 10^3$~J])
  arr((1.5, -0.85), (1.5, -0.06), color: c.red, w: 1.6pt)
  content((1.7, -0.6), anchor: "west", lab(size: 8pt, fill: c.red)[熱 $1.7 times 10^3$~J])
  content((2.75, h / 2), lab(size: 8pt)[$U$ は同じ])
  // 右：真空へ
  rect((7.5, 0), (9.0, h), fill: c.blue-l, stroke: none)
  rect((7.5, 0), (10.5, h), fill: none, stroke: 1pt + c.ink)
  line((9.0, 0), (9.0, h), stroke: (paint: c.ink, thickness: 1pt, dash: "dashed"))
  content((8.0, h / 2), lab(size: 8pt)[気体])
  arr((8.4, h / 2), (9.5, h / 2), color: c.blue, w: 1pt)
  content((10.0, h / 2), lab(size: 8pt)[真空])
  content((11.0, h / 2), anchor: "west", lab(size: 8pt, fill: c.green)[仕事 0])
  content((9.0, -0.6), lab(size: 8pt, fill: c.red)[熱 0])
})

// 図2.2：4つの関数の地図（本編 図2.1 と同じ配置と色）
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let card(p, name, by) = {
    rect((p.at(0) - 1.95, p.at(1) - 0.58), (p.at(0) + 1.95, p.at(1) + 0.58), stroke: 0.9pt + c.blue, fill: c.blue-l, radius: 0.08)
    content((p.at(0), p.at(1) + 0.21), lab(size: 9.5pt)[#name])
    content((p.at(0), p.at(1) - 0.27), lab(size: 8pt, fill: c.sub)[#by])
  }
  card((0, 2.3), [$U$], [エントロピーと体積])
  card((5.9, 2.3), [$F = U - T S$], [温度と体積])
  card((0, 0), [$H = U + P V$], [エントロピーと圧力])
  card((5.9, 0), [$G = U - T S + P V$], [温度と圧力])
  for y in (2.3, 0) {
    arr((2.05, y), (3.85, y), color: c.orange)
    content((2.95, y + 0.12), anchor: "south", lab(size: 8.5pt, fill: c.orange)[$- T S$])
  }
  for x in (0, 5.9) {
    arr((x, 1.68), (x, 0.65), color: c.green)
    content((x + 0.12, 1.15), anchor: "west", lab(size: 8.5pt, fill: c.green)[$+ P V$])
  }
})

// ── 第3章 ─────────────────────────────────────────────
// 図3.1：4つの角の F（説明のために作った数）。左下 100、右下 94、左上 90、右上 82（J）。1 K と 1 L のきざみ
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (W, H) = (4.6, 2.5)
  let node(p, v) = {
    rect((p.at(0) - 0.62, p.at(1) - 0.3), (p.at(0) + 0.62, p.at(1) + 0.3), radius: 0.08, fill: c.gray-l, stroke: 0.9pt + c.ink)
    content(p, lab(size: 9pt)[#v J])
  }
  arr((0, 0.36), (0, H - 0.36), color: c.blue, w: 1.3pt)
  arr((W, 0.36), (W, H - 0.36), color: c.blue, w: 1.3pt)
  arr((0.68, 0), (W - 0.68, 0), color: c.orange, w: 1.3pt)
  arr((0.68, H), (W - 0.68, H), color: c.orange, w: 1.3pt)
  node((0, 0), 100)
  node((W, 0), 94)
  node((0, H), 90)
  node((W, H), 82)
  content((-0.15, H / 2), anchor: "east", lab(size: 8.5pt, fill: c.blue)[10 減る])
  content((W + 0.15, H / 2), anchor: "west", lab(size: 8.5pt, fill: c.blue)[12 減る])
  content((W / 2, 0.1), anchor: "south", lab(size: 8.5pt, fill: c.orange)[6 減る])
  content((W / 2, H + 0.1), anchor: "south", lab(size: 8.5pt, fill: c.orange)[8 減る])
  // 右のまとめ
  content((6.6, 1.75), anchor: "west", lab(size: 8.5pt, fill: c.blue)[エントロピーの増え：$12 - 10 = 2$])
  content((6.6, 0.75), anchor: "west", lab(size: 8.5pt, fill: c.orange)[圧力の増え：$8 - 6 = 2$])
  // 軸の向き
  let st = (paint: c.sub, thickness: 0.6pt)
  line((-1.9, -0.75), (-1.9, 0.75), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((-1.9, 0.8), anchor: "south", lab(size: 8pt, fill: c.sub)[温度 $+1$~K])
  line((-1.9, -0.75), (0.3, -0.75), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.38, -0.75), anchor: "west", lab(size: 8pt, fill: c.sub)[体積 $+1$~L])
})

// 図3.3：温度0へ近づく階段（模式図）。上の線 S = T²、下の線 S = T²/3。始めは T = 1。1段ごとに温度は 1/√3 倍
#let S33a(t) = t * t
#let S33b(t) = t * t / 3
#let fig33 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (7.0, 3.0)
  xy-axes(x1: 1.08, y1: 1.02, sx: sx, sy: sy, xl: [$T$], yl: [$S$])
  fplot(S33a, 0, 1.03, sx: sx, sy: sy, stroke: 1.3pt + c.blue)
  fplot(S33b, 0, 1.08, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.3pt, dash: "dashed"))
  content((1.03 * sx + 0.1, S33a(1.03) * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[条件1])
  content((1.08 * sx + 0.1, S33b(1.08) * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[条件2])
  let t = 1.0
  for k in range(5) {
    let t2 = t / calc.sqrt(3)
    if k < 3 {
      arr((t * sx, S33a(t) * sy), (t * sx, S33b(t) * sy), color: c.orange, w: 1.1pt, s: 0.45)
      arr((t * sx, S33b(t) * sy), (t2 * sx, S33a(t2) * sy), color: c.orange, w: 1.1pt, s: 0.45)
    } else {
      line((t * sx, S33a(t) * sy), (t * sx, S33b(t) * sy), (t2 * sx, S33a(t2) * sy), stroke: 0.8pt + c.orange)
    }
    t = t2
  }
  content((1.0 * sx + 0.12, 0.62 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[エントロピーを減らす])
  content((0.79 * sx, S33b(1) * sy + 0.07), anchor: "south", lab(size: 8pt, fill: c.orange)[温度が下がる])
  content((0, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[0])
})

// ── 第4章 ─────────────────────────────────────────────
// 図4.1：氷 1 mol が融けるときの G の変化。傾き ΔH − TΔS（ΔH = 6.0×10³ J、ΔS = 6.0×10³/273 J/K）。±10 ℃ で ∓220 J
#let G41(T) = 6000 - T * 6000 / 273
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let W = 6.0
  let sy = 0.0055
  line((0, -1.45), (0, 1.6), stroke: (paint: c.sub, thickness: 0.6pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.1, 1.62), anchor: "south-west", lab(size: 8pt)[$G$ の変化（J）])
  for v in (-200, 200) {
    line((-0.06, v * sy), (0.06, v * sy), stroke: 0.5pt + c.sub)
    content((-0.12, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#v$])
  }
  content((-0.12, 0), anchor: "east", lab(size: 8pt, fill: c.sub)[0])
  line((W, -1.45), (W, 1.45), stroke: (paint: c.line, thickness: 0.5pt))
  content((0, -1.55), anchor: "north", lab(size: 8.5pt)[全部が氷])
  content((W, -1.55), anchor: "north", lab(size: 8.5pt)[全部が水])
  content((W / 2, -1.55), anchor: "north", lab(size: 8pt, fill: c.sub)[融けた割合])
  for (T, col, name, d) in ((263, c.blue, [$-10$~℃], none), (273, c.ink, [0 ℃], "dashed"), (283, c.green, [10 ℃], none)) {
    line((0, 0), (W, G41(T) * sy), stroke: (paint: col, thickness: 1.4pt, dash: d))
    content((W + 0.15, G41(T) * sy), anchor: "west", lab(size: 8.5pt, fill: col, name))
  }
  arr((3.9, G41(263) * sy * 0.65 + 0.24), (2.7, G41(263) * sy * 0.45 + 0.24), color: c.blue, w: 1pt)
  arr((2.7, G41(283) * sy * 0.45 - 0.24), (3.9, G41(283) * sy * 0.65 - 0.24), color: c.green, w: 1pt)
  circle((0, 0), radius: 0.09, fill: c.ink, stroke: none)
  circle((W, G41(283) * sy), radius: 0.09, fill: c.ink, stroke: none)
})

// 図4.2：2つの半分のあいだでエネルギーがかたよったときの、全体のエントロピー（本編 図5.1 と同じ形と色）
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (2.3, 1.0)
  line((-1.2 * sx, 0), (1.25 * sx, 0), stroke: (paint: c.sub, thickness: 0.6pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.2 * sy), (0, 1.3 * sy), stroke: (paint: c.sub, thickness: 0.6pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.28 * sx, 0), anchor: "west", lab(size: 8pt)[かたよったエネルギー])
  content((0, 1.35 * sy), anchor: "south", lab(size: 8pt)[全体のエントロピーの変化])
  fplot(x => -x * x, -1.05, 1.05, sx: sx, sy: sy, stroke: 1.4pt + c.blue)
  fplot(x => x * x, -1.05, 1.05, sx: sx, sy: sy, stroke: (paint: c.red, thickness: 1.3pt, dash: "dashed"))
  content((1.1 * sx, -1.05 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$C_V > 0$：もとに戻る])
  content((1.1 * sx, 1.05 * sy), anchor: "west", lab(size: 8pt, fill: c.red)[$C_V < 0$ なら、かたよりが育つ])
  circle((0, 0), radius: 0.08, fill: c.ink, stroke: none)
})

// 図4.3：3つの相の μ（模式図。本編 図6.1 と同じ式と色）
#let fig43 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy, t0, m0) = (2.6, 1.3, 0.45, -0.4)
  let P(t, m) = ((t - t0) * sx, (m - m0) * sy)
  let ax = (paint: c.sub, thickness: 0.6pt)
  line(P(t0, m0), P(2.95, m0), stroke: ax, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line(P(t0, m0), P(t0, 2.25), stroke: ax, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content(P(2.97, m0), anchor: "west", lab(size: 8pt)[$T$])
  content(P(t0 + 0.03, 2.27), anchor: "south-west", lab(size: 8pt)[$mu$（圧力一定）])
  let ms(t) = 1.2 - 0.25 * t
  let ml(t) = 1.6 - 0.5 * t
  let mg(t) = 2.8 - 1.1 * t
  for (f, col, name) in ((ms, c.blue, [固体]), (ml, c.green, [液体]), (mg, c.red, [気体])) {
    line(P(0.6, f(0.6)), P(2.7, f(2.7)), stroke: (paint: col, thickness: 0.7pt, dash: "dashed"))
    content(P(2.74, f(2.7)), anchor: "west", lab(size: 8.5pt, fill: col, name))
  }
  line(P(0.6, ms(0.6)), P(1.6, ms(1.6)), stroke: 2pt + c.blue)
  line(P(1.6, ml(1.6)), P(2.0, ml(2.0)), stroke: 2pt + c.green)
  line(P(2.0, mg(2.0)), P(2.7, mg(2.7)), stroke: 2pt + c.red)
  for (t, f, name) in ((1.6, ms, [融点]), (2.0, ml, [沸点])) {
    line(P(t, f(t)), P(t, m0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
    circle(P(t, f(t)), radius: 0.06, fill: c.ink, stroke: none)
    content(P(t, m0 - 0.06), anchor: "north", lab(size: 8pt, name))
  }
})

// 図4.4：相図（模式図。本編 図6.2 と同じ式）。橙は臨界点の先を回る道
#let fig44 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (3.0, 1.9)
  let ax = (paint: c.sub, thickness: 0.6pt)
  line((0, 0), (2.65 * sx, 0), stroke: ax, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 1.85 * sy), stroke: ax, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.67 * sx, 0), anchor: "west", lab(size: 8pt)[温度 $T$])
  content((0.05, 1.87 * sy), anchor: "south-west", lab(size: 8pt)[圧力 $P$])
  fplot(t => 0.25 * calc.exp(3.0 * (t - 1)), 0.35, 1.0, sx: sx, sy: sy, stroke: 1.4pt + c.ink)
  fplot(t => 0.25 * calc.exp(1.72 * (t - 1)), 1.0, 2.0, sx: sx, sy: sy, stroke: 1.4pt + c.ink)
  line((1.0 * sx, 0.25 * sy), (1.13 * sx, 1.65 * sy), stroke: 1.4pt + c.ink)
  // 圧力一定で温める道
  line((0.3 * sx, 0.8 * sy), (2.2 * sx, 0.8 * sy), stroke: (paint: c.blue, thickness: 0.9pt, dash: "dashed"), mark: (end: "stealth", fill: c.blue, scale: 0.45))
  circle((1.051 * sx, 0.8 * sy), radius: 0.06, fill: c.blue, stroke: none)
  circle((1.676 * sx, 0.8 * sy), radius: 0.06, fill: c.blue, stroke: none)
  content((1.02 * sx, 0.84 * sy), anchor: "south-east", lab(size: 8pt, fill: c.blue)[融点])
  content((1.7 * sx, 0.77 * sy), anchor: "north-west", lab(size: 8pt, fill: c.blue)[沸点])
  // 臨界点の先を回る道
  line((1.55 * sx, 1.0 * sy), (1.55 * sx, 1.62 * sy), (2.4 * sx, 1.62 * sy), (2.4 * sx, 0.42 * sy), (1.98 * sx, 0.42 * sy), stroke: (paint: c.orange, thickness: 1.2pt), mark: (end: "stealth", fill: c.orange, scale: 0.5))
  circle((1.55 * sx, 1.0 * sy), radius: 0.05, fill: c.orange, stroke: none)
  // 点
  circle((1.0 * sx, 0.25 * sy), radius: 0.07, fill: c.red, stroke: none)
  circle((2.0 * sx, 0.25 * calc.exp(1.72) * sy), radius: 0.07, fill: c.red, stroke: none)
  content((1.04 * sx, 0.2 * sy), anchor: "north-west", lab(size: 8pt, fill: c.red)[三重点])
  content((2.03 * sx, 1.36 * sy), anchor: "north-west", lab(size: 8pt, fill: c.red)[臨界点])
  content((0.5 * sx, 1.2 * sy), lab(size: 9pt)[固体])
  content((1.32 * sx, 1.2 * sy), lab(size: 9pt)[液体])
  content((1.72 * sx, 0.24 * sy), lab(size: 9pt)[気体])
})

// ── 第5章 ─────────────────────────────────────────────
// 図5.2：境目の線の上の近い2点（本編 図7.1 と同じ曲線）
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (2.9, 1.75)
  let ax = (paint: c.sub, thickness: 0.6pt)
  line((0, 0), (2.25 * sx, 0), stroke: ax, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 1.5 * sy), stroke: ax, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.27 * sx, 0), anchor: "west", lab(size: 8pt)[温度])
  content((0.05, 1.52 * sy), anchor: "south-west", lab(size: 8pt)[圧力])
  let f(t) = 0.12 * calc.exp(1.25 * t)
  fplot(f, 0.25, 1.95, sx: sx, sy: sy, stroke: 1.4pt + c.ink)
  let (ta, tb) = (1.05, 1.5)
  arr((ta * sx, f(ta) * sy), (tb * sx, f(ta) * sy), color: c.blue, w: 1.1pt)
  arr((tb * sx, f(ta) * sy), (tb * sx, f(tb) * sy), color: c.orange, w: 1.1pt)
  content(((ta + tb) / 2 * sx, f(ta) * sy - 0.14), anchor: "north", lab(size: 8pt, fill: c.blue)[$1$~K 温める])
  content((tb * sx + 0.12, (f(ta) + f(tb)) / 2 * sy - 0.05), anchor: "west", lab(size: 8pt, fill: c.orange)[$3.6 times 10^3$~Pa 押す])
  circle((ta * sx, f(ta) * sy), radius: 0.07, fill: c.red, stroke: none)
  circle((tb * sx, f(tb) * sy), radius: 0.07, fill: c.red, stroke: none)
  content((ta * sx - 0.1, f(ta) * sy + 0.08), anchor: "south-east", lab(size: 8pt, fill: c.red)[100 ℃、1気圧])
  content((0.5 * sx, 1.15 * sy), lab(size: 9pt)[水])
  content((1.9 * sx, 0.2 * sy), lab(size: 9pt)[水蒸気])
  content((1.97 * sx, f(1.95) * sy), anchor: "west", lab(size: 8pt)[2つの相の $mu$ が等しい])
})

// 図5.3：水の蒸気圧 P = P0 exp(−(L/R)(1/T − 1/T0))。L = 4.07×10⁴ J/mol、T0 = 373 K、P0 = 1.013×10⁵ Pa。縦は 10⁵ Pa
#let vapor-pressure(tc) = 1.013 * calc.exp(-40700 / 8.314 * (1 / (tc + 273) - 1 / 373))
#let boiling-point(p) = 1 / (1 / 373 - 8.314 / 40700 * calc.ln(p / 1.013)) - 273
#let slope53 = 40700 / (373 * 0.030) / 100000
#let fig53 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (x0, sx, sy) = (78, 0.17, 1.5)
  let Q(t, p) = ((t - x0) * sx, p * sy)
  let ax = (paint: c.sub, thickness: 0.6pt)
  line(Q(x0, 0), Q(128, 0), stroke: ax, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line(Q(x0, 0), Q(x0, 2.45), stroke: ax, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content(Q(128.5, 0), anchor: "west", lab(size: 8pt)[温度（℃）])
  content((0, 2.5 * sy), anchor: "south", lab(size: 8pt)[圧力（$10^5$~Pa）])
  for t in (80, 90, 100, 110, 120) {
    line(Q(t, 0), (Q(t, 0).at(0), 0.07), stroke: ax)
    content((Q(t, 0).at(0), -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[#t])
  }
  for p in (1, 2) {
    line(Q(x0, p), (0.07, p * sy), stroke: ax)
    content((-0.1, p * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[#p])
  }
  line(Q(86, 1.013 + slope53 * -14), Q(117, 1.013 + slope53 * 17), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  curve(t => Q(t, vapor-pressure(t)), 79, 124, stroke: 1.5pt + c.ink)
  for (p, name) in ((0.64, [高い山 87 ℃]), (1.013, [海辺 100 ℃]), (2.0, [圧力鍋 120 ℃])) {
    let t = boiling-point(p)
    line(Q(x0, p), Q(t, p), stroke: (paint: c.red, thickness: 0.6pt, dash: "dotted"))
    line(Q(t, p), Q(t, 0), stroke: (paint: c.red, thickness: 0.6pt, dash: "dotted"))
    circle(Q(t, p), radius: 0.08, fill: c.red, stroke: none)
    if p < 1 { content((Q(t, p).at(0) + 0.12, Q(t, p).at(1) - 0.3), anchor: "north-west", lab(size: 8.5pt, fill: c.red, name)) } else { content((Q(t, p).at(0) - 0.12, Q(t, p).at(1) + 0.08), anchor: "south-east", lab(size: 8.5pt, fill: c.red, name)) }
  }
  content(Q(84.5, 1.85), lab(size: 9pt)[水])
  content(Q(124, 0.45), lab(size: 9pt)[水蒸気])
})

// ── 第6章 ─────────────────────────────────────────────
// ファン・デル・ワールスの式を、臨界点の値で割った形 P/Pc = 8(T/Tc)/(3 v/vc − 1) − 3/(v/vc)²
#let vdw(v, t) = 8 * t / (3 * v - 1) - 3 / (v * v)
// 図6.1：等温線（本編 図8.1 と同じ式と色）。0.9Tc の上に、本文で読む5点（v = 3、1.5、1、0.7、0.6）
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (x0, sx, sy) = (0.4, 2.3, 2.1)
  let Q(v, p) = ((v - x0) * sx, p * sy)
  let ax = (paint: c.sub, thickness: 0.6pt)
  line(Q(x0, 0), Q(3.5, 0), stroke: ax, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line(Q(x0, 0), Q(x0, 1.85), stroke: ax, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content(Q(3.53, 0), anchor: "west", lab(size: 8pt)[体積 $v \/ v_"c"$])
  content(Q(x0, 1.87), anchor: "south", lab(size: 8pt)[圧力 $P \/ P_"c"$])
  for vt in (1, 2, 3) {
    line(Q(vt, 0), (Q(vt, 0).at(0), 0.07), stroke: ax)
    content((Q(vt, 0).at(0), -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[#vt])
  }
  line(Q(x0, 1), (0.07, sy), stroke: ax)
  content((-0.1, sy), anchor: "east", lab(size: 8pt, fill: c.sub)[1])
  curve(v => Q(v, vdw(v, 1.1)), 0.735, 3.3, stroke: 1.2pt + c.green)
  curve(v => Q(v, vdw(v, 1.0)), 0.592, 3.3, stroke: 1.2pt + c.red)
  curve(v => Q(v, vdw(v, 0.9)), 0.5204, 0.7186, stroke: 1.5pt + c.blue)
  curve(v => Q(v, vdw(v, 0.9)), 0.7186, 1.5285, stroke: (paint: c.blue, thickness: 1.5pt, dash: "dashed"))
  curve(v => Q(v, vdw(v, 0.9)), 1.5285, 3.3, stroke: 1.5pt + c.blue)
  for v in (3, 1.5, 1, 0.7, 0.6) { circle(Q(v, vdw(v, 0.9)), radius: 0.06, fill: c.blue, stroke: none) }
  circle(Q(1, 1), radius: 0.08, fill: c.ink, stroke: none)
  content(Q(1.06, 1.07), anchor: "south-west", lab(size: 8pt)[臨界点])
  arr(Q(2.9, 0.3), Q(2.1, 0.3), color: c.ink, w: 0.9pt)
  content(Q(2.5, 0.34), anchor: "south", lab(size: 8pt)[押し縮める])
  for (i, col, txt) in ((0, c.green, [$T = 1.1 T_"c"$]), (1, c.red, [$T = T_"c"$]), (2, c.blue, [$T = 0.9 T_"c"$])) {
    let y = 1.72 - 0.2 * i
    line(Q(2.35, y), Q(2.6, y), stroke: 1.3pt + col)
    content(Q(2.65, y), anchor: "west", lab(size: 8pt, fill: col, txt))
  }
})

// 図6.2：0.9Tc の等温線と、面積の等しい横線 P*/Pc ≈ 0.647（本編 図8.2 と同じ式と色）
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (x0, y0, sx, sy) = (0.2, 0.3, 2.7, 4.2)
  let Q(v, p) = ((v - x0) * sx, (p - y0) * sy)
  let ps = 0.647
  let ax = (paint: c.sub, thickness: 0.6pt)
  line(..range(41).map(i => { let v = 0.6034 + (1.0905 - 0.6034) * i / 40; Q(v, vdw(v, 0.9)) }), close: true, fill: c.blue-l, stroke: none)
  line(..range(41).map(i => { let v = 1.0905 + (2.3488 - 1.0905) * i / 40; Q(v, vdw(v, 0.9)) }), close: true, fill: c.orange-l, stroke: none)
  line(Q(x0, y0), Q(2.95, y0), stroke: ax, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line(Q(x0, y0), Q(x0, 1.0), stroke: ax, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content(Q(2.97, y0), anchor: "west", lab(size: 8pt)[体積 $v$])
  content(Q(x0, 1.02), anchor: "south", lab(size: 8pt)[圧力 $P$])
  curve(v => Q(v, vdw(v, 0.9)), 0.572, 2.8, stroke: 1.3pt + c.blue)
  line(Q(0.6034, ps), Q(2.3488, ps), stroke: 1.3pt + c.red)
  for v in (0.6034, 2.3488) {
    circle(Q(v, ps), radius: 0.08, fill: c.red, stroke: none)
    line(Q(v, ps), Q(v, y0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  }
  line(Q(x0, ps), Q(0.6034, ps), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  content((-0.1, (ps - y0) * sy), anchor: "east", lab(size: 8pt, fill: c.red)[$P^*$])
  content(Q(0.6034, y0 - 0.02), anchor: "north", lab(size: 8pt)[$v_"液"$])
  content(Q(2.3488, y0 - 0.02), anchor: "north", lab(size: 8pt)[$v_"気"$])
  content((Q(0.6034, ps).at(0) - 0.14, Q(0.6034, ps).at(1) + 0.12), anchor: "south-east", lab(size: 8.5pt, fill: c.red)[液体])
  content((Q(2.3488, ps).at(0) + 0.08, Q(2.3488, ps).at(1) + 0.1), anchor: "south-west", lab(size: 8.5pt, fill: c.red)[気体])
  content(Q(0.79, 0.555), lab(size: 9pt)[A])
  content(Q(1.55, 0.685), lab(size: 9pt)[B])
})

// 図6.3：上、栓を通す実験（本編 図8.3）。下、逆転温度 2a/(Rb)：窒素 852 K、ヘリウム 35 K。室温 300 K
#let fig63 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let h = 1.05
  let ox = 1.6
  line((ox, 0), (ox + 8.2, 0), stroke: 1pt + c.ink)
  line((ox, h), (ox + 8.2, h), stroke: 1pt + c.ink)
  rect((ox + 1.0, 0.02), (ox + 3.8, h - 0.02), fill: c.blue.lighten(66%), stroke: none)
  rect((ox + 4.3, 0.02), (ox + 7.1, h - 0.02), fill: c.blue-l, stroke: none)
  rect((ox + 3.8, 0), (ox + 4.3, h), fill: c.gray-l, stroke: 0.6pt + c.sub)
  for i in range(5) {
    let y = 0.1 + i * 0.2
    line((ox + 3.87, y), (ox + 4.23, y + 0.12), stroke: 0.5pt + c.sub)
  }
  for x in (0.8, 7.1) { rect((ox + x, 0.03), (ox + x + 0.2, h - 0.03), fill: c.gray-l, stroke: 0.8pt + c.ink) }
  arr((ox - 0.1, h / 2), (ox + 0.75, h / 2), color: c.green, w: 1.3pt)
  arr((ox + 7.35, h / 2), (ox + 8.2, h / 2), color: c.green, w: 1.3pt)
  content((ox + 2.4, h / 2), lab(size: 8.5pt)[圧力 $P_1$（高い）])
  content((ox + 5.7, h / 2), lab(size: 8.5pt)[圧力 $P_2$（低い）])
  content((ox + 2.4, h + 0.1), anchor: "south", lab(size: 8pt, fill: c.green)[仕事 $P_1 V_1$ を受ける])
  content((ox + 5.7, h + 0.1), anchor: "south", lab(size: 8pt, fill: c.green)[仕事 $P_2 V_2$ をする])
  content((ox + 4.05, -0.08), anchor: "north", lab(size: 8pt)[栓])
  // 下の段：温度の目盛り
  let s = 0.0098
  let x(t) = ox + t * s
  for (y, name, ti) in ((-1.35, [窒素], 852), (-2.05, [ヘリウム], 35)) {
    rect((x(0), y - 0.2), (x(ti), y + 0.2), fill: c.blue-l, stroke: 0.7pt + c.blue)
    rect((x(ti), y - 0.2), (x(980), y + 0.2), fill: c.red-l, stroke: 0.7pt + c.red)
    content((ox - 0.15, y), anchor: "east", lab(size: 8.5pt, name))
  }
  content((x(560), -1.35), lab(size: 8pt, fill: c.blue)[冷える])
  content((x(916), -1.35), lab(size: 8pt, fill: c.red)[温まる])
  content((x(560), -2.05), lab(size: 8pt, fill: c.red)[温まる])
  line((x(300), -1.0), (x(300), -2.4), stroke: 1.2pt + c.ink)
  content((x(300), -2.45), anchor: "north", lab(size: 8pt)[室温 300 K])
  content((x(35), -2.45), anchor: "north", lab(size: 8pt, fill: c.sub)[35 K])
  content((x(852), -2.45), anchor: "north", lab(size: 8pt, fill: c.sub)[852 K])
  line((x(852), -1.55), (x(852), -2.42), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
})

// 図3.2　水が受け取る向きを正とする。数値は概数。
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  rect((4.1, 0), (8.8, 1.62), radius: 0.1, fill: c.blue-l, stroke: 0.9pt + c.blue)
  content((6.45, 1.16), lab()[水 1.0 kg　20 ℃ 一定])
  content((6.45, 0.52), lab()[内部エネルギーは約 600 J 減る])
  arr((0.8, 0.7), (4.05, 0.7), color: c.green, w: 1.4pt)
  arr((8.85, 0.7), (12.15, 0.7), color: c.red, w: 1.4pt)
  content((2.35, 1.15), lab(fill: c.green)[外からの仕事])
  content((2.35, 0.22), lab()[$W approx +23$~J])
  content((10.55, 1.15), lab(fill: c.red)[外に出る熱])
  content((10.55, 0.22), lab()[$Q approx -620$~J])
})

// 図5.1　図5.3と同じ蒸気圧曲線を用いる。鍋の矢印の長さは外圧に比例。
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let point(t, p) = (8.7 + (t - 80) * 0.142, (p - 0.35) * 2.45)
  let thin = (paint: c.sub, thickness: 0.6pt, dash: "dashed")
  arr((8.7, 0), (12.74, 0), color: c.sub)
  arr((8.7, 0), (8.7, 2.34), color: c.sub)
  content((8.42, 2.32), anchor: "east", lab()[圧力])
  content((12.79, 0), anchor: "west", lab()[温度])
  curve(t => point(t, vapor-pressure(t)), 80, 105, stroke: 1.2pt + c.red)
  for (x, p, name, temp) in ((1.4, 1.013, [平地], [100 ℃]), (5.04, 0.64, [高地], [約 87 ℃])) {
    rect((x - 1.05, 0), (x + 1.05, 0.93), fill: c.green-l, stroke: none)
    line((x - 1.05, 1.19), (x - 1.05, 0), (x + 1.05, 0), (x + 1.05, 1.19), stroke: 1.2pt + c.ink)
    line((x - 1.05, 0.93), (x + 1.05, 0.93), stroke: 0.7pt + c.green)
    for dx in (-0.5, 0.5) { arr((x + dx, 1 + 0.81 * p), (x + dx, 0.96), color: c.orange) }
    circle((x, 0.49), radius: 0.35, fill: white, stroke: 0.9pt + c.red)
    content((x, 0.49), lab(fill: c.red)[泡])
    content((x, 2.16), lab()[#name　#p $times 10^5$~Pa])
    content((x, -0.35), lab()[#temp])
    let t = boiling-point(p)
    line(point(80, p), point(t, p), point(t, 0.35), stroke: thin)
    circle(point(t, p), radius: 0.077, fill: c.red, stroke: none)
    content((8.5, point(t, p).at(1)), anchor: "east", lab()[#name])
    content((point(t, p).first(), -0.35), lab()[#temp])
  }
})

// 図5.4　融解に伴う体積変化の符号を反映した模式図。矢印は融点の移動。
#let fig54 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for (x, d, name) in ((0, -1, [水]), (7.1, 1, [多くの物質])) {
    let edge(y) = (x + 2.85 + d * (y - 1.12), y)
    let a = edge(0.45)
    let b = edge(1.79)
    line((x, 0), edge(0), edge(2.2), (x, 2.2), close: true, fill: c.blue-l, stroke: none)
    line(edge(0), (x + 5.7, 0), (x + 5.7, 2.2), edge(2.2), close: true, fill: c.green-l, stroke: none)
    line(edge(0), edge(2.2), stroke: 1.2pt + c.ink)
    arr((x, 0), (x, 2.38), color: c.sub)
    arr((x, 0), (x + 5.96, 0), color: c.sub)
    content((x + 0.18, 1.9), anchor: "west", lab()[圧力])
    content((x + 5.16, 0.28), lab()[温度])
    content((x + 2.85, 2.56), lab()[#name])
    content((x + 0.95, 0.98), lab(fill: c.blue)[固体])
    content((x + 4.78, 0.98), lab(fill: c.green)[液体])
    line(a, (a.first(), b.last()), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"))
    arr((a.first(), b.last()), b, color: c.orange, w: 1.25pt)
    for p in (a, b) { circle(p, radius: 0.066, fill: c.ink, stroke: none) }
  }
})
