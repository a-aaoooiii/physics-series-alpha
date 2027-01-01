// 読み物第8巻の図（CeTZ）
// 図形と曲線はすべて式から描く。式と、図に書いた数は checks/check_r08.py で確かめる。
// 色の意味（章をまたいで同じ）：1本目（表の1列目、横1歩、1本目の軸、1つ目の形）＝青、2本目＝橙、
//   注目する矢印・形＝赤、方眼と足の線＝緑の破線、もとのもの・補助＝黒と灰。
// 章のファイルからは、使う図の名前だけを import する（companion.typ の部品を上書きしないように）。

#import "@preview/cetz:0.5.3"
#import "/template/common/physics.typ": c, ii
#import "/template/common/figs.typ": arr, curve, lab, xy-axes, fplot

#let c1 = c.blue     // 1本目
#let c2 = c.orange   // 2本目
#let cx = c.red      // 注目する矢印・形
#let cg = c.green    // 方眼・足の線

#let gridst = (paint: c.green, thickness: 0.5pt, dash: "dashed")
#let axst = (paint: c.sub, thickness: 0.5pt)
#let dot(p, col: c.ink, r: 0.055) = cetz.draw.circle(p, radius: r, fill: col, stroke: none)

// 2行2列の表を、列ごとに色をつけて描く（1列目＝青、2列目＝橙）。o は表のまん中
#let tab2(o, a, b, cc, d, dx: 0.62, dy: 0.5, size: 9.5pt) = {
  import cetz.draw: *
  let (ox, oy) = o
  let (hx, hy) = (dx / 2, dy / 2)
  rect((ox - dx + 0.06, oy - dy + 0.04), (ox - 0.04, oy + dy - 0.04), fill: c.blue-l, stroke: none, radius: 2pt)
  rect((ox + 0.04, oy - dy + 0.04), (ox + dx - 0.06, oy + dy - 0.04), fill: c.orange-l, stroke: none, radius: 2pt)
  content((ox - hx, oy + hy), text(size: size, fill: c1, a))
  content((ox + hx, oy + hy), text(size: size, fill: c2, b))
  content((ox - hx, oy - hy), text(size: size, fill: c1, cc))
  content((ox + hx, oy - hy), text(size: size, fill: c2, d))
  // 大きなかっこ
  let ps = (paint: c.ink, thickness: 0.8pt)
  bezier((ox - dx + 0.02, oy + dy + 0.02), (ox - dx + 0.02, oy - dy - 0.02), (ox - dx - 0.16, oy), stroke: ps)
  bezier((ox + dx - 0.02, oy + dy + 0.02), (ox + dx - 0.02, oy - dy - 0.02), (ox + dx + 0.16, oy), stroke: ps)
}

// ── 見取り図（はじめに図0.1、おわりに図0.2）─────────────────
// route: true のとき、この巻でたどった道を、章の番号つきの太い線で重ねる
#let map-draw(route: false) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let hw = 1.2
  let hh = 0.5
  let node(p, a, b, col, fc) = {
    rect((p.at(0) - hw, p.at(1) - hh), (p.at(0) + hw, p.at(1) + hh), radius: 0.12, fill: fc, stroke: (paint: col, thickness: 1pt))
    content(p, box(width: 2.35cm, align(center, par(leading: 0.5em, justify: false, first-line-indent: 0em, {
      text(size: 9pt, weight: "bold", fill: col, a)
      linebreak()
      text(size: 8pt, fill: col, b)
    }))))
  }
  let xs = (1.2, 5.2, 9.2, 13.2)
  let (ya, yb, yc) = (0, -1.8, -3.65)
  let A = xs.map(x => (x, ya))
  let D = (xs.at(1), yb)
  let C = xs.map(x => (x, yc))
  let st = (paint: c.sub, thickness: 0.8pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  let g = 0.06
  // 矢印の両端
  let segs = (
    (((A.at(0).at(0) + hw, ya), (A.at(1).at(0) - hw, ya)), 1),
    (((A.at(1).at(0) + hw, ya), (A.at(2).at(0) - hw, ya)), 1),
    (((A.at(2).at(0) + hw, ya), (A.at(3).at(0) - hw, ya)), 4),
    (((A.at(2).at(0) - 0.55, ya - hh), (D.at(0) + hw, yb + 0.12)), 3),
    (((D.at(0) - hw, yb + 0.12), (A.at(0).at(0) + 0.55, ya - hh)), 3),
    (((C.at(0).at(0) + hw, yc), (C.at(1).at(0) - hw, yc)), 2),
    (((C.at(1).at(0) + hw, yc), (C.at(2).at(0) - hw, yc)), 4),
    (((C.at(2).at(0) + 0.55, yc + hh), (A.at(3).at(0) - 0.55, ya - hh)), 4),
    (((C.at(2).at(0) + hw, yc), (C.at(3).at(0) - hw, yc)), 5),
  )
  if route {
    let rt = (paint: c.purple.transparentize(45%), thickness: 5pt, cap: "round")
    for (s, _) in segs { line(s.at(0), s.at(1), stroke: rt) }
  }
  node(A.at(0), [つり合いの式], [わからない力], c.ink, c.gray-l)
  node(A.at(1), [行列], [数の表], c.blue, c.blue-l)
  node(A.at(2), [線形変換], [動かす操作], c.blue, c.blue-l)
  node(A.at(3), [ほどけた動き], [ばらばらの単振動], c.red, c.red-l)
  node(D, [行列式と階数], [つぶれるか], c.orange, c.orange-l)
  node(C.at(0), [ベクトル空間], [足せて数倍できる], c.green, c.green-l)
  node(C.at(1), [基底と成分], [軸と、数の組], c.green, c.green-l)
  node(C.at(2), [内積], [大きさと直角], c.green, c.green-l)
  node(C.at(3), [絵のない相手], [複素数の組、関数], c.green, c.green-l)
  for (s, _) in segs {
    let (p, q) = s
    let (dx, dy) = (q.at(0) - p.at(0), q.at(1) - p.at(1))
    let n = calc.sqrt(dx * dx + dy * dy)
    line((p.at(0) + g * dx / n, p.at(1) + g * dy / n), (q.at(0) - g * dx / n, q.at(1) - g * dy / n), stroke: st, mark: mk)
  }
  // 矢印の名前
  let nm(p, body, anchor: "south") = content(p, anchor: anchor, box(fill: white, inset: 1pt, lab(size: 8pt, al: center, w: 1.45cm, body)))
  nm((3.2, 0.12), [係数を\ 並べる])
  nm((7.2, 0.12), [動かすと\ 読む])
  nm((11.2, 0.12), [軸を\ 取りかえる])
  nm((3.2, yc - 0.12), [むだなく\ 足りる組], anchor: "north")
  nm((7.2, yc - 0.12), [直角に\ そろえる], anchor: "north")
  nm((11.2, yc - 0.12), [同じ決まり\ で広げる], anchor: "north")
  content((7.75, -1.3), anchor: "north-west", lab(size: 8pt)[面積の倍率を見る])
  content((2.5, -1.3), anchor: "north-east", lab(size: 8pt, w: 2.3cm)[0でなければ\ 答えはただ1つ])
  content((11.4, -2.0), anchor: "north-west", lab(size: 8pt)[うまい軸を選ぶ])
  // 章の番号
  if route {
    let tag(p, n) = {
      circle(p, radius: 0.2, fill: c.purple, stroke: none)
      content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
    }
    tag((3.2, -0.32), 1)
    tag((7.2, -0.32), 1)
    tag((3.2, yc + 0.32), 2)
    tag((7.52, -1.09), 3)
    tag((2.87, -1.09), 3)
    tag((7.2, yc + 0.32), 4)
    tag((11.2, -0.32), 4)
    tag((11.2, -1.825), 4)
    tag((11.2, yc + 0.32), 5)
  }
})
#let figmap = map-draw(route: false)
#let figmap2 = map-draw(route: true)

// ── 第1章 ─────────────────────────────────────────────
// 図1.1：板と2つの支点。式から名前を抜くと、数の表になる
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.3
  // 板（長さ 4.0 m を 5.2 cm で描く）
  rect((0, 0), (4 * s, 0.2), fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.8pt))
  for x in (0, 4 * s) {
    line((x - 0.22, -0.4), (x + 0.22, -0.4), (x, 0), close: true, fill: white, stroke: (paint: c.ink, thickness: 0.7pt))
  }
  arr((0, -1.3), (0, -0.46), color: c1, w: 1.4pt)
  content((0.12, -1.05), anchor: "west", lab(size: 9pt, fill: c1)[$F_1$])
  arr((4 * s, -1.3), (4 * s, -0.46), color: c2, w: 1.4pt)
  content((4 * s - 0.12, -1.05), anchor: "east", lab(size: 9pt, fill: c2)[$F_2$])
  // 重さ
  arr((2 * s, 0.1), (2 * s, -0.85), color: c.sub, w: 1.1pt)
  content((2 * s + 0.12, -0.65), anchor: "west", lab(size: 8pt, fill: c.sub)[板 200 N])
  // 人
  let px = 1 * s
  circle((px, 1.32), radius: 0.15, fill: white, stroke: (paint: c.ink, thickness: 0.9pt))
  line((px, 1.17), (px, 0.62), stroke: (paint: c.ink, thickness: 1pt))
  line((px, 0.62), (px - 0.16, 0.2), stroke: (paint: c.ink, thickness: 1pt))
  line((px, 0.62), (px + 0.16, 0.2), stroke: (paint: c.ink, thickness: 1pt))
  line((px - 0.22, 0.85), (px, 1.05), (px + 0.22, 0.85), stroke: (paint: c.ink, thickness: 1pt))
  content((px + 0.32, 1.0), anchor: "west", lab(size: 8pt, fill: c.sub)[人 600 N])
  // 寸法
  line((0, 1.75), (px, 1.75), stroke: (paint: c.sub, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((px / 2, 1.8), anchor: "south", lab(size: 8pt, fill: c.sub)[1.0 m])
  line((0, -1.55), (4 * s, -1.55), stroke: (paint: c.sub, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((2 * s, -1.6), anchor: "north", lab(size: 8pt, fill: c.sub)[4.0 m])
  // 右：式と表。列の帯
  let X = (7.7, 9.5, 11.5)
  let (y1, y2) = (1.45, 0.85)
  let (t1, t2) = (-0.75, -1.35)
  rect((X.at(0) - 0.62, 0.52), (X.at(0) + 0.5, 1.78), fill: c.blue-l, stroke: none, radius: 2pt)
  rect((X.at(1) - 0.72, 0.52), (X.at(1) + 0.55, 1.78), fill: c.orange-l, stroke: none, radius: 2pt)
  rect((X.at(0) - 0.45, -1.68), (X.at(0) + 0.45, -0.42), fill: c.blue-l, stroke: none, radius: 2pt)
  rect((X.at(1) - 0.45, -1.68), (X.at(1) + 0.45, -0.42), fill: c.orange-l, stroke: none, radius: 2pt)
  let tx(p, body, col: c.ink) = content(p, text(size: 10pt, fill: col, body))
  tx((X.at(0), y1), $1 F_1$, col: c1)
  tx((8.63, y1), $+$)
  tx((X.at(1), y1), $1 F_2$, col: c2)
  tx((10.45, y1), $=$)
  tx((X.at(2), y1), $800$)
  tx((X.at(0), y2), $0 F_1$, col: c1)
  tx((8.63, y2), $+$)
  tx((X.at(1), y2), $4.0 F_2$, col: c2)
  tx((10.45, y2), $=$)
  tx((X.at(2), y2), $1000$)
  arr((X.at(1), 0.35), (X.at(1), -0.28), color: c.sub, w: 1pt)
  content((X.at(1) + 0.15, 0.04), anchor: "west", lab(size: 8.5pt)[名前を抜く])
  tx((X.at(0), t1), $1$, col: c1)
  tx((X.at(1), t1), $1$, col: c2)
  tx((X.at(2), t1), $800$)
  tx((X.at(0), t2), $0$, col: c1)
  tx((X.at(1), t2), $4.0$, col: c2)
  tx((X.at(2), t2), $1000$)
  line((10.45, -0.42), (10.45, -1.68), stroke: (paint: c.ink, thickness: 0.7pt))
  content((X.at(0), -1.76), anchor: "north", lab(size: 8pt, fill: c1)[$F_1$ の列])
  content((X.at(1), -1.76), anchor: "north", lab(size: 8pt, fill: c2)[$F_2$ の列])
  content((X.at(2), -1.76), anchor: "north", lab(size: 8pt)[右辺])
})

// 図1.2：2本の直線の3通り（単位は 100 円）。1つ目の式 x + y = 2、2つ目は x = y／x + y = 2.5／x + y = 2
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.95
  let panel(ox, kind, t1, t2, r) = group({
    translate((ox, 0))
    xy-axes(x1: 2.6, y1: 2.6, sx: s, sy: s, xt: (1, 2), yt: (1, 2), xl: [$x$], yl: [$y$], pad: 0.15)
    if kind == 3 {
      line((0, 2 * s), (2 * s, 0), stroke: (paint: cx.transparentize(55%), thickness: 5pt))
    }
    line((0, 2 * s), (2 * s, 0), stroke: (paint: c.ink, thickness: 1.3pt))
    if kind == 1 {
      line((0, 0), (2.3 * s, 2.3 * s), stroke: (paint: c.ink, thickness: 1.3pt, dash: "dashed"))
      dot((s, s), col: cx, r: 0.09)
      content((s + 0.18, s), anchor: "west", lab(size: 8.5pt, fill: cx)[$(1, 1)$])
    }
    if kind == 2 {
      line((0, 2.5 * s), (2.5 * s, 0), stroke: (paint: c.ink, thickness: 1.3pt, dash: "dashed"))
    }
    if kind == 3 {
      line((0, 2 * s), (2 * s, 0), stroke: (paint: white, thickness: 1.5pt, dash: "dashed"))
    }
    content((1.2 * s, -0.62), anchor: "north", lab(size: 8.5pt)[2つ目：#t1])
    content((1.2 * s, -1.02), anchor: "north", text(size: 9.5pt, weight: "bold", fill: cx, r))
    if t2 != none { t2 }
  })
  panel(0, 1, [同じ値段], none, [ただ1つ])
  panel(4.9, 2, [2個ずつで 500 円], none, [ない])
  panel(9.8, 3, [2個ずつで 400 円], none, [無数])
})

// 図1.3：行列 A = (2 1; 0.5 1.5) で、方眼が動く。i, j = −1〜2 の線。赤：(2, 1) → (5, 2.5)
#let A13 = ((2, 1), (0.5, 1.5))
#let ap(A, p) = (A.at(0).at(0) * p.at(0) + A.at(0).at(1) * p.at(1), A.at(1).at(0) * p.at(0) + A.at(1).at(1) * p.at(1))
#let fig13 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.7
  let draw(o, f, named) = {
    let P(x, y) = { let q = f((x, y)); (o.at(0) + s * q.at(0), o.at(1) + s * q.at(1)) }
    line(P(0, 0), P(1, 0), P(1, 1), P(0, 1), close: true, fill: c.gray-l, stroke: none)
    for k in (-1, 0, 1, 2) {
      line(P(k, -1), P(k, 2), stroke: gridst)
      line(P(-1, k), P(2, k), stroke: gridst)
    }
    arr(P(0, 0), P(2, 1), color: cx, w: 1.2pt)
    arr(P(0, 0), P(1, 0), color: c1, w: 1.6pt)
    arr(P(0, 0), P(0, 1), color: c2, w: 1.6pt)
    dot(P(0, 0), r: 0.07)
  }
  // 左：動かす前
  let o1 = (0, 0)
  draw(o1, p => p, false)
  content((s * 0.5, -0.12), anchor: "north", lab(size: 8.5pt, fill: c1)[$bold(e)_x$])
  content((-0.1, s * 0.62), anchor: "east", lab(size: 8.5pt, fill: c2)[$bold(e)_y$])
  content((s * 2.06, s * 1.05), anchor: "west", box(fill: white, inset: 1pt, lab(size: 8.5pt, fill: cx)[$(2, 1)$]))
  // まん中：表
  arr((2.25, 0.1), (5.25, 0.1), color: c.sub, w: 1pt)
  tab2((3.7, 1.05), $2$, $1$, $0.5$, $1.5$, dx: 0.72, dy: 0.52, size: 10pt)
  content((3.7, -0.05), anchor: "north", lab(size: 8.5pt)[この表で動かす])
  // 右：動かしたあと
  let o2 = (7.6, 0)
  draw(o2, p => ap(A13, p), true)
  content((o2.at(0) + s * 2.0 + 0.08, s * 0.5 - 0.1), anchor: "north-west", box(fill: white, inset: 1pt, lab(size: 8.5pt, fill: c1)[$(2, 0.5)$]))
  content((o2.at(0) + s * 1.0 - 0.05, s * 1.5 + 0.08), anchor: "south-east", box(fill: white, inset: 1pt, lab(size: 8.5pt, fill: c2)[$(1, 1.5)$]))
  content((o2.at(0) + s * 5.0 + 0.1, s * 2.5 - 0.02), anchor: "west", box(fill: white, inset: 1pt, lab(size: 8.5pt, fill: cx)[$(5, 2.5)$]))
})

// 図1.4：同じ旗に、2つの操作を順番を変えて続ける。S：横に2倍、R：反時計回りに 90° 回す
#let S14(p) = (2 * p.at(0), p.at(1))
#let R14(p) = (-p.at(1), p.at(0))
#let flag14 = ((0, 0), (0, 1.3), (0.65, 1.05), (0, 0.8))
#let fig14 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.8
  let pan(o, f, w0, w1, h1, tip) = {
    let P(p) = { let q = f(p); (o.at(0) + s * q.at(0), o.at(1) + s * q.at(1)) }
    line((o.at(0) - s * w0, o.at(1)), (o.at(0) + s * w1, o.at(1)), stroke: axst)
    line((o.at(0), o.at(1) - 0.12), (o.at(0), o.at(1) + s * h1), stroke: axst)
    line(P(flag14.at(1)), P(flag14.at(2)), P(flag14.at(3)), close: true, fill: c.sub.lighten(55%), stroke: (paint: c.ink, thickness: 0.8pt))
    line(P((0, 0)), P(flag14.at(1)), stroke: (paint: c.ink, thickness: 1.6pt))
    arr(P((0, 0)), P((1, 0)), color: c1, w: 1.6pt)
    dot(o, r: 0.06)
    let e = f((1, 0))
    let anc = if e.at(1) == 0 { "north" } else { "west" }
    let off = if e.at(1) == 0 { (0, -0.1) } else { (0.12, 0) }
    content((P((1, 0)).at(0) + off.at(0), P((1, 0)).at(1) + off.at(1)), anchor: anc, lab(size: 8.5pt, fill: c1)[$(#e.at(0), #e.at(1))$])
  }
  let id(p) = p
  let xs = (0.4, 5.1, 11.9)
  for (row, f, g, nf, ng) in (
    (0, S14, R14, [横に2倍], [$90 degree$ 回す]),
    (1, R14, S14, [$90 degree$ 回す], [横に2倍]),
  ) {
    let y = -row * 2.55
    pan((xs.at(0), y), id, 0.4, 1.7, 1.75, none)
    pan((xs.at(1) + (if row == 1 { 0.9 } else { 0 }), y), f, if row == 0 { 0.4 } else { 1.7 }, if row == 0 { 2.5 } else { 0.9 }, 1.75, none)
    pan((xs.at(2), y), p => g(f(p)), if row == 0 { 1.7 } else { 2.9 }, 0.9, if row == 0 { 2.35 } else { 1.75 }, none)
    arr((2.35, y + 0.6), (3.85, y + 0.6), color: c.sub, w: 1pt)
    content((3.1, y + 0.7), anchor: "south", lab(size: 8.5pt)[#nf])
    arr((7.45, y + 0.6), (8.95, y + 0.6), color: c.sub, w: 1pt)
    content((8.2, y + 0.7), anchor: "south", lab(size: 8.5pt)[#ng])
  }
})

// ── 第2章 ─────────────────────────────────────────────
// 図2.1：両端を固定した弦の形 f = sin(πx/L)（青）、g = 0.5 sin(2πx/L)（橙の破線）と、その和（赤）
#let f21(u) = calc.sin(calc.pi * u)
#let g21(u) = 0.5 * calc.sin(2 * calc.pi * u)
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (W, H) = (8.0, 1.5)
  line((-0.2, 0), (W + 0.4, 0), stroke: axst)
  fplot(f21, 0, 1, sx: W, sy: H, stroke: (paint: c1, thickness: 1.2pt))
  fplot(g21, 0, 1, sx: W, sy: H, stroke: (paint: c2, thickness: 1.2pt, dash: "dashed"))
  fplot(u => f21(u) + g21(u), 0, 1, sx: W, sy: H, stroke: (paint: cx, thickness: 1.7pt))
  for x in (0, W) { dot((x, 0), r: 0.08) }
  let x0 = W / 4
  arr((x0 - 0.05, 0), (x0 - 0.05, H * f21(0.25)), color: c1, w: 1.1pt)
  arr((x0 - 0.05, H * f21(0.25)), (x0 - 0.05, H * (f21(0.25) + g21(0.25))), color: c2, w: 1.1pt)
  content((x0 - 0.15, H * 0.2), anchor: "east", box(fill: white, inset: 1pt, lab(size: 8.5pt, fill: c1)[$0.71$]))
  content((x0 - 1.0, H * 0.92), anchor: "east", lab(size: 8.5pt, fill: c2)[$0.50$ を足す])
  line((x0 - 0.97, H * 0.92), (x0 - 0.12, H * 0.92), stroke: (paint: c2, thickness: 0.5pt))
  dot((x0 - 0.05, H * (f21(0.25) + g21(0.25))), col: cx, r: 0.07)
  content((x0 - 0.18, H * 1.21 + 0.06), anchor: "south-east", lab(size: 8.5pt, fill: cx)[$1.21$])
  content((0, -0.14), anchor: "north", lab(size: 8.5pt)[$0$])
  content((x0, -0.14), anchor: "north", lab(size: 8.5pt)[$L \/ 4$])
  content((W, -0.14), anchor: "north", lab(size: 8.5pt)[$L$])
  content((W + 0.46, 0), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$x$])
  content((W * 0.66 + 0.12, H * f21(0.66) + 0.05), anchor: "south-west", lab(fill: c1)[青い形])
  content((W * 0.80, H * g21(0.80) - 0.08), anchor: "north", lab(fill: c2)[橙の形])
  content((W * 0.42, H * (f21(0.42) + g21(0.42)) + 0.05), anchor: "south-west", lab(fill: cx)[足した形])
})

// 図2.2：床の上の3本と、床から出る1本（斜めから見た図：x 軸は左下へ、y 軸は右へ、z 軸は上へ）
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.75
  let P(x, y, z) = (s * (y - 0.55 * x), s * (z - 0.42 * x))
  line(P(-0.45, -0.75, 0), P(1.5, -0.75, 0), P(1.5, 2.6, 0), P(-0.45, 2.6, 0), close: true, fill: c.gray-l, stroke: (paint: c.line, thickness: 0.6pt))
  line(P(1, 0, 0), P(1, 1, 0), stroke: gridst)
  line(P(0, 1, 0), P(1, 1, 0), stroke: gridst)
  arr(P(0, 0, 0), P(1, 0, 0), color: c1, w: 1.5pt)
  arr(P(0, 0, 0), P(0, 1, 0), color: c2, w: 1.5pt)
  arr(P(0, 0, 0), P(1, 1, 0), color: c.ink, w: 1.5pt)
  arr(P(0, 0, 0), P(0, 0, 1), color: cx, w: 1.5pt)
  dot(P(0, 0, 0), r: 0.06)
  content((P(1, 0, 0).at(0) - 0.08, P(1, 0, 0).at(1)), anchor: "east", lab(size: 8.5pt, fill: c1)[$(1, 0, 0)$])
  content((P(0, 1, 0).at(0) + 0.1, P(0, 1, 0).at(1)), anchor: "west", lab(size: 8.5pt, fill: c2)[$(0, 1, 0)$])
  content((P(1, 1, 0).at(0) + 0.1, P(1, 1, 0).at(1)), anchor: "west", lab(size: 8.5pt)[$(1, 1, 0)$])
  content((P(0, 0, 1).at(0) + 0.12, P(0, 0, 1).at(1) - 0.1), anchor: "west", lab(size: 8.5pt, fill: cx)[$(0, 0, 1)$：届かない])
  content(P(1.25, 2.35, 0), lab(size: 8.5pt, fill: c.sub)[床])
})

// 図2.3：同じ矢印 (3, 1) を、ふつうの方眼と、(1, 1)・(1, −1) に沿った方眼で
#let fig23 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.88
  let pan(ox, u, v, rng, a, b, ttl) = {
    let Q(p, q) = (ox + s * (p * u.at(0) + q * v.at(0)), s * (p * u.at(1) + q * v.at(1)))
    let (i0, i1, j0, j1) = rng
    let e = 0.3
    for i in range(i0, i1 + 1) { line(Q(i, j0 - e), Q(i, j1 + e), stroke: gridst) }
    for j in range(j0, j1 + 1) { line(Q(i0 - e, j), Q(i1 + e, j), stroke: gridst) }
    // 歩き方
    line(Q(0, 0), Q(a, 0), stroke: (paint: c1.transparentize(65%), thickness: 4pt))
    line(Q(a, 0), Q(a, b), stroke: (paint: c2.transparentize(65%), thickness: 4pt))
    arr(Q(0, 0), Q(a, b), color: cx, w: 1.6pt)
    arr(Q(0, 0), Q(1, 0), color: c1, w: 1.6pt)
    arr(Q(0, 0), Q(0, 1), color: c2, w: 1.6pt)
    dot(Q(0, 0), r: 0.06)
    content((ox + 1.5 * s, -1.5), anchor: "north", lab(size: 9pt)[#ttl])
  }
  pan(0, (1, 0), (0, 1), (0, 3, -1, 1), 3, 1, [成分は #text(fill: cx)[$(3, 1)$]])
  content((0.5 * s, -0.1), anchor: "north", box(fill: white, inset: 1pt, lab(size: 8.5pt, fill: c1)[$(1, 0)$]))
  content((-0.1, 0.6 * s), anchor: "east", box(fill: white, inset: 1pt, lab(size: 8.5pt, fill: c2)[$(0, 1)$]))
  let ox = 7.2
  pan(ox, (1, 1), (1, -1), (0, 2, 0, 1), 2, 1, [成分は #text(fill: cx)[$(2, 1)$]])
  content((ox + 0.42 * s, 0.62 * s), anchor: "south-east", box(fill: white, inset: 1pt, lab(size: 8.5pt, fill: c1)[$(1, 1)$]))
  content((ox + 0.42 * s, -0.62 * s), anchor: "north-east", box(fill: white, inset: 1pt, lab(size: 8.5pt, fill: c2)[$(1, -1)$]))
})

// ── 第3章 ─────────────────────────────────────────────
// 図3.1：図1.3の表で、正方形と円の面積がどちらも 2.5 倍になる。右：上下を裏返すと、行列式は −1
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.85
  let circ(o, f, ctr, r, col) = {
    let pts = range(73).map(k => {
      let t = 2 * calc.pi * k / 72
      let q = f((ctr.at(0) + r * calc.cos(t), ctr.at(1) + r * calc.sin(t)))
      (o.at(0) + s * q.at(0), o.at(1) + s * q.at(1))
    })
    line(..pts, close: true, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.9pt))
  }
  let sq(o, f) = {
    let P(p) = { let q = f(p); (o.at(0) + s * q.at(0), o.at(1) + s * q.at(1)) }
    line(P((0, 0)), P((1, 0)), P((1, 1)), P((0, 1)), close: true, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.9pt))
    arr(P((0, 0)), P((1, 0)), color: c1, w: 1.6pt)
    arr(P((0, 0)), P((0, 1)), color: c2, w: 1.6pt)
    dot(o, r: 0.06)
  }
  // 左：もとの図形
  let o1 = (1.45, 0)
  circ(o1, p => p, (-1, 0.5), 0.5, c.ink)
  sq(o1, p => p)
  content((o1.at(0), -0.55), anchor: "north", lab(size: 8.5pt)[もとの図形])
  // まん中：動かしたあと
  arr((2.75, 0.55), (4.05, 0.55), color: c.sub, w: 1pt)
  content((3.4, 0.63), anchor: "south", lab(size: 8.5pt)[図1.3の表])
  let o2 = (6.65, 0)
  rect(o2, (o2.at(0) + 3 * s, 2 * s), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dotted"))
  for (p, q) in (((2, 0), (2, 0.5)), ((2, 0.5), (3, 0.5)), ((0, 1.5), (1, 1.5)), ((1, 1.5), (1, 2))) {
    line((o2.at(0) + s * p.at(0), s * p.at(1)), (o2.at(0) + s * q.at(0), s * q.at(1)), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  }
  circ(o2, p => ap(A13, p), (-1, 0.5), 0.5, c.ink)
  sq(o2, p => ap(A13, p))
  content((o2.at(0) + 1.5 * s, 2 * s + 0.08), anchor: "south", lab(size: 8pt, fill: c.sub)[$3$])
  content((o2.at(0) + 3 * s + 0.1, 1 * s), anchor: "west", lab(size: 8pt, fill: c.sub)[$2$])
  content((o2.at(0) + 0.2, -0.55), anchor: "north", lab(size: 8.5pt)[どちらも面積は 2.5 倍])
  // 右：裏返し
  let o3 = (11.9, 0.55)
  line((10.7, o3.at(1)), (13.6, o3.at(1)), stroke: axst)
  for (sg, fillc) in ((1, c.sub.lighten(55%)), (-1, white)) {
    let P(p) = (o3.at(0) + 0.9 * p.at(0), o3.at(1) + 0.9 * sg * p.at(1))
    line(P(flag14.at(1)), P(flag14.at(2)), P(flag14.at(3)), close: true, fill: fillc, stroke: (paint: c.ink, thickness: 0.8pt))
    line(P((0, 0)), P(flag14.at(1)), stroke: (paint: c.ink, thickness: 1.6pt))
  }
  dot(o3, r: 0.06)
  content((12.15, -0.9), anchor: "north", lab(size: 8.5pt)[裏返し：行列式 $-1$])
})

// 図3.2：買い物の表 (1 1; 2 2)。x + y = 1、2、3 の線が、それぞれ1点 (1, 2)、(2, 4)、(3, 6) に重なる
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.6
  // 左：値段の組
  xy-axes(x1: 3.3, y1: 3.3, sx: s * 1.35, sy: s * 1.35, xt: (1, 2, 3), yt: (1, 2, 3), xl: [りんご], yl: [みかん], pad: 0.15)
  let q = s * 1.35
  for k in (1, 3) { line((0, k * q), (k * q, 0), stroke: gridst) }
  line((0, 2 * q), (2 * q, 0), stroke: (paint: cx, thickness: 1.2pt, dash: "dashed"))
  for p in ((0, 2), (1, 1), (2, 0)) { dot((p.at(0) * q, p.at(1) * q), col: cx, r: 0.09) }
  for p in ((0, 1), (1, 0), (0, 3), (1, 2), (2, 1), (3, 0)) { dot((p.at(0) * q, p.at(1) * q), col: c.sub, r: 0.06) }
  content((1.7 * q, -0.6), anchor: "north", lab(size: 8.5pt)[1個の値段])
  // 赤い破線上の3点を右の座標に移す。
  for (i, item) in ([$(0,2)$], [$(1,1)$], [$(2,0)$]).enumerate() {
    let y = 2.6 - i * 0.8
    content((4.6, y), anchor: "east", lab(fill: cx, item))
    arr((4.76, y), (6.08, 1.8 + (1 - i) * 0.08), color: cx)
  }
  dot((6.17, 1.8), col: cx, r: 0.09)
  content((6.37, 1.8), anchor: "west", lab(fill: cx)[$(2,4)$])
  // 右：合計の組
  group({
    translate((8.6, 0))
    let r = 0.45   // 縦の縮尺（横は s）
    xy-axes(x1: 3.6, y1: 6.3, sx: s, sy: r, xt: (1, 2, 3), yt: (2, 4, 6), xl: [1個ずつ], yl: [2個ずつ], pad: 0.15)
    line((0, 0), (3.3 * s, 6.6 * r), stroke: (paint: c.ink, thickness: 1.4pt))
    dot((1 * s, 2 * r), col: c.sub, r: 0.06)
    dot((3 * s, 6 * r), col: c.sub, r: 0.06)
    dot((2 * s, 4 * r), col: cx, r: 0.1)
    content((2 * s + 0.16, 4 * r - 0.08), anchor: "west", lab(size: 8.5pt, fill: cx)[$(2, 4)$])
    circle((2 * s, 5 * r), radius: 0.09, fill: white, stroke: (paint: c.ink, thickness: 1pt))
    content((2 * s - 0.15, 5 * r + 0.05), anchor: "east", box(fill: white, inset: 1pt, lab(size: 8.5pt)[$(2, 5)$]))
    content((1.7 * s, -0.6), anchor: "north", lab(size: 8.5pt)[買い物の合計])
  })
})

// ── 第4章 ─────────────────────────────────────────────
// 図4.1：同じ矢印 (3, 1) と、直角にそろえた軸 e1 = (0.8, −0.6)、e2 = (0.6, 0.8)。新しい成分は (1.8, 2.6)
#let E1 = (0.8, -0.6)
#let E2 = (0.6, 0.8)
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.1
  let P(x, y) = (s * x, s * y)
  let Q(a, b) = P(a * E1.at(0) + b * E2.at(0), a * E1.at(1) + b * E2.at(1))
  // ふつうの軸
  line(P(-0.3, 0), P(3.8, 0), stroke: axst)
  line(P(0, -1.5), P(0, 2.2), stroke: axst)
  line(P(3, 1), P(3, 0), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  line(P(3, 1), P(0, 1), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  content(P(3, -0.08), anchor: "north", lab(size: 8.5pt, fill: c.sub)[$3$])
  content(P(-0.08, 1), anchor: "east", lab(size: 8.5pt, fill: c.sub)[$1$])
  // 新しい軸
  line(Q(-0.3, 0), Q(2.5, 0), stroke: (paint: c1, thickness: 0.6pt))
  line(Q(0, -0.3), Q(0, 3.0), stroke: (paint: c2, thickness: 0.6pt))
  line(Q(1.8, 2.6), Q(1.8, 0), stroke: (paint: cg, thickness: 0.8pt, dash: "dashed"))
  line(Q(1.8, 2.6), Q(0, 2.6), stroke: (paint: cg, thickness: 0.8pt, dash: "dashed"))
  // 直角の印
  for (a, b, da, db) in ((1.8, 0, -0.13, 0.13), (0, 2.6, 0.13, -0.13)) {
    line(Q(a + da, b), Q(a + da, b + db), Q(a, b + db), stroke: (paint: c.sub, thickness: 0.5pt))
  }
  dot(Q(1.8, 0), col: c1, r: 0.06)
  dot(Q(0, 2.6), col: c2, r: 0.06)
  arr(P(0, 0), P(3, 1), color: cx, w: 1.7pt)
  arr(P(0, 0), Q(1, 0), color: c1, w: 1.8pt)
  arr(P(0, 0), Q(0, 1), color: c2, w: 1.8pt)
  dot(P(0, 0), r: 0.06)
  content((Q(0.5, 0).at(0) - 0.08, Q(0.5, 0).at(1) - 0.1), anchor: "north-east", lab(fill: c1)[$bold(e)_1$])
  content((Q(0, 0.75).at(0) + 0.14, Q(0, 0.75).at(1) - 0.02), anchor: "west", lab(fill: c2)[$bold(e)_2$])
  content((Q(1.8, 0).at(0) - 0.05, Q(1.8, 0).at(1) - 0.12), anchor: "north-east", lab(size: 9pt, fill: c1)[$1.8$])
  content((Q(0, 2.6).at(0) - 0.1, Q(0, 2.6).at(1) + 0.05), anchor: "south-east", lab(size: 9pt, fill: c2)[$2.6$])
  content((P(3, 1).at(0) + 0.1, P(3, 1).at(1) + 0.02), anchor: "west", lab(fill: cx)[矢印 $bold(x)$])
  // 右に、2通りの成分
  let tx = 6.3
  content((tx, 1.75), anchor: "west", lab(size: 8.5pt, fill: c.sub)[ふつうの軸で])
  content((tx, 1.3), anchor: "west", text(size: 10pt)[$(3, 1)$])
  content((tx, 0.6), anchor: "west", lab(size: 8.5pt, fill: c.sub)[新しい軸で])
  content((tx, 0.15), anchor: "west", text(size: 10pt)[(#text(fill: c1)[$1.8$], #text(fill: c2)[$2.6$])])
  content((tx, -0.55), anchor: "west", lab(size: 8.5pt, fill: c.sub)[長さの2乗は、どちらも])
  content((tx, -1.0), anchor: "west", text(size: 10pt, fill: cx)[$10$])
})

// 図4.2：斜めの2本 v1 = (4, −3)、v2 = (3, −1) から、直角な2本 e1 = (0.8, −0.6)、e2 = (0.6, 0.8) を作る
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.05
  let pan(ox, body, ttl) = group({
    translate((ox, 0))
    body
    content((1.9, -3.4), anchor: "north", lab(size: 8.5pt)[#ttl])
  })
  let P(x, y) = (s * x, s * y)
  let Q(a, b) = P(a * E1.at(0) + b * E2.at(0), a * E1.at(1) + b * E2.at(1))
  pan(0, {
    arr(P(0, 0), P(4, -3), color: c.sub, w: 1.4pt)
    arr(P(0, 0), P(3, -1), color: c.ink, w: 1.6pt)
    arr(P(0, 0), Q(1, 0), color: c1, w: 2pt)
    dot(P(0, 0), r: 0.06)
    content((P(3.6, -2.7).at(0) - 0.1, P(3.6, -2.7).at(1) - 0.12), anchor: "north-east", lab(size: 8.5pt, fill: c.sub)[1本目 $(4, -3)$])
    content((P(2.0, -0.55).at(0), P(2.0, -0.55).at(1) + 0.02), anchor: "south-west", lab(size: 8.5pt)[2本目 $(3, -1)$])
    content((Q(0.5, 0).at(0) - 0.08, Q(0.5, 0).at(1) - 0.08), anchor: "north-east", lab(fill: c1)[$bold(e)_1$])
  }, [長さで割って、$bold(e)_1$ にする])
  pan(7.4, {
    line(P(0, 0), P(4, -3), stroke: (paint: c.line, thickness: 0.7pt))
    arr(P(0, 0), Q(3, 0), color: c1.lighten(45%), w: 4pt, s: 0.4)
    arr(P(0, 0), P(3, -1), color: c.ink, w: 1.6pt)
    arr(P(0, 0), Q(1, 0), color: c1, w: 2pt)
    arr(Q(3, 0), Q(3, 1), color: c2, w: 2pt)
    line(Q(2.82, 0), Q(2.82, 0.18), Q(3, 0.18), stroke: (paint: c.sub, thickness: 0.6pt))
    dot(P(0, 0), r: 0.06)
    content((Q(1.9, 0).at(0) - 0.12, Q(1.9, 0).at(1) - 0.14), anchor: "north-east", lab(size: 8.5pt, fill: c1)[$bold(e)_1$ の向きの分 $3 bold(e)_1$])
    content((Q(3, 0.3).at(0) + 0.22, Q(3, 0.3).at(1) - 0.02), anchor: "west", lab(fill: c2)[残り $bold(e)_2$])
    content((P(2.0, -0.55).at(0), P(2.0, -0.55).at(1) + 0.02), anchor: "south-west", lab(size: 8.5pt)[2本目])
  }, [重なりを引くと、直角な残りが出る])
})

// 図4.4：3本の同じばねと2つのおもり。左：そろって動く形・逆に動く形。右：左だけを a 引いて放したときの x1
// x1/a = (1/2) cos(2πτ) + (1/2) cos(2π√3 τ)、τ は「そろって動く」単振動の周期を1とした時刻
#let fig44 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let W = 5.6
  let spring(x0, x1, y) = {
    let pts = ((x0, y), (x0 + 0.13, y))
    let n = 8
    for k in range(n) {
      let x = x0 + 0.13 + (x1 - x0 - 0.26) * (k + 0.5) / n
      pts.push((x, y + if calc.rem(k, 2) == 0 { 0.13 } else { -0.13 }))
    }
    pts.push((x1 - 0.13, y)); pts.push((x1, y))
    line(..pts, stroke: (paint: c.ink, thickness: 0.7pt))
  }
  let row(y, d1, d2, col, fc, ttl, sub) = {
    for x in (0, W) { line((x, y - 0.38), (x, y + 0.38), stroke: (paint: c.sub, thickness: 1.6pt)) }
    let b = 0.56
    let m1 = W / 3 - b / 2 + d1 - 0.05
    let m2 = 2 * W / 3 - b / 2 + d2 + 0.05
    spring(0, m1, y)
    spring(m1 + b, m2, y)
    spring(m2 + b, W, y)
    for (m, d) in ((m1, d1), (m2, d2)) {
      rect((m, y - 0.26), (m + b, y + 0.26), fill: fc, stroke: (paint: col, thickness: 1pt), radius: 1.5pt)
      let sg = if d > 0 { 1 } else { -1 }
      arr((m + b / 2 - sg * 0.3, y + 0.45), (m + b / 2 + sg * 0.32, y + 0.45), color: col, w: 1.4pt)
    }
    content((0, y + 0.68), anchor: "south-west", lab(size: 8.5pt, fill: col)[#ttl])
    content((W / 2, y - 0.42), anchor: "north", lab(size: 8pt, fill: c.sub)[#sub])
  }
  row(0.95, 0.22, 0.22, c1, c.blue-l, [そろって動く $(1, 1)$], [まん中のばねは、伸び縮みしない])
  row(-1.45, 0.22, -0.22, c2, c.orange-l, [逆に動く $(1, -1)$], [まん中のばねは、ずれの2倍だけ縮む])
  // 右：グラフ
  let ox = 7.1
  let (sx, sy) = (2.05, 0.95)
  let w2 = calc.sqrt(3)
  let q1(t) = 0.5 * calc.cos(2 * calc.pi * t)
  let q2(t) = 0.5 * calc.cos(2 * calc.pi * w2 * t)
  let plot(y, f, col, w, ttl) = group({
    translate((ox, y))
    line((0, 0), (3.0 * sx + 0.25, 0), stroke: axst, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    fplot(f, 0, 3, sx: sx, sy: sy, n: 240, stroke: (paint: col, thickness: w))
    content((0, 0.62), anchor: "south-west", lab(size: 8.5pt, fill: col)[#ttl])
  })
  plot(1.15, q1, c1, 1.2pt, [そろって動く分])
  plot(-0.35, q2, c2, 1.2pt, [逆に動く分])
  group({
    translate((ox, -2.35))
    line((0, 0), (3.0 * sx + 0.25, 0), stroke: axst, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    fplot(t => q1(t) + q2(t), 0, 3, sx: sx, sy: sy, n: 240, stroke: (paint: cx, thickness: 1.6pt))
    content((0.35, 0.86), anchor: "south-west", lab(size: 8.5pt, fill: cx)[足すと、左のおもりの動き $x_1$])
    content((3.0 * sx + 0.3, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[時刻])
  })
})

// ── 第5章 ─────────────────────────────────────────────
// 図5.1：複素振幅の組 (1, i) と (1, −i) の円運動と、2つを足した (2, 0) の往復。点は ωt = 50° の瞬間
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 0.95
  let a = 50deg
  let ax(ox, w) = {
    line((ox - w, 0), (ox + w, 0), stroke: axst)
    line((ox, -1.3), (ox, 1.3), stroke: axst)
  }
  let turn(ox, a0, a1, col) = arc((ox, 0), start: a0, stop: a1, radius: R, anchor: "origin", stroke: (paint: col, thickness: 1.4pt), mark: (end: "stealth", fill: col, scale: 0.6))
  // (1, i)：反時計回り
  let o1 = 1.3
  ax(o1, 1.3)
  circle((o1, 0), radius: R, stroke: (paint: c1, thickness: 1pt))
  turn(o1, a, a + 45deg, c1)
  arr((o1, 0), (o1 + R * calc.cos(a), R * calc.sin(a)), color: c1, w: 1.6pt)
  content((o1, -1.45), anchor: "north", lab(size: 9pt, fill: c1)[$(1, ii)$：反時計回り])
  content((3.15, 0), text(size: 13pt)[$+$])
  // (1, −i)：時計回り
  let o2 = 5.0
  ax(o2, 1.3)
  circle((o2, 0), radius: R, stroke: (paint: c2, thickness: 1pt, dash: "dashed"))
  turn(o2, -a, -a - 45deg, c2)
  arr((o2, 0), (o2 + R * calc.cos(a), -R * calc.sin(a)), color: c2, w: 1.6pt)
  content((o2, -1.45), anchor: "north", lab(size: 9pt, fill: c2)[$(1, -ii)$：時計回り])
  content((6.85, 0), text(size: 13pt)[$=$])
  // 和：横の往復
  let o3 = 9.75
  ax(o3, 2.3)
  line((o3 - 2 * R, 0), (o3 + 2 * R, 0), stroke: (paint: cx.lighten(45%), thickness: 3pt, cap: "round"))
  let p = (o3 + R * calc.cos(a), R * calc.sin(a))
  arr((o3, 0), p, color: c1, w: 1.1pt)
  arr(p, (o3 + 2 * R * calc.cos(a), 0), color: c2, w: 1.1pt)
  arr((o3, 0), (o3 + 2 * R * calc.cos(a), 0), color: cx, w: 1.8pt)
  content((o3, -1.45), anchor: "north", lab(size: 9pt, fill: cx)[$(2, 0)$：横だけの往復])
})

// 図5.2：左、s1·s2 のグラフ（正と負の面積が等しい）。右、弦の形 f = 2 s1 + 0.5 s3 と、その成分 (2, 0, 0.5)
#let sn(m, u) = calc.sin(m * calc.pi * u)
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // 左
  let (W, H) = (4.3, 1.45)
  let area(u0, u1, col) = {
    let pts = range(61).map(j => { let u = u0 + (u1 - u0) * j / 60; (W * u, H * sn(1, u) * sn(2, u)) })
    line((W * u0, 0), ..pts, (W * u1, 0), close: true, fill: col, stroke: none)
  }
  area(0, 0.5, c.sub.lighten(60%))
  area(0.5, 1, c.sub.lighten(85%))
  line((-0.15, 0), (W + 0.3, 0), stroke: axst)
  fplot(u => sn(1, u) * sn(2, u), 0, 1, sx: W, sy: H, stroke: (paint: c.ink, thickness: 1.3pt))
  for (u, label) in ((0.25, [$+$]), (0.5, [$0$]), (0.75, [$-$])) {
    let y = H * sn(1, u) * sn(2, u)
    if u != 0.5 { line((W * u, 0), (W * u, y), stroke: gridst) }
    dot((W * u, y), col: cx, r: 0.08)
    let dx = if u < 0.5 { -0.45 } else { 0.45 }
    let dy = if u == 0.5 { 0.25 } else { 0 }
    content((W * u + dx, y + dy), lab(fill: cx, label))
  }
  content((0, -0.1), anchor: "north", lab(size: 8pt)[$0$])
  content((W / 2 - 0.05, -0.1), anchor: "north-east", lab(size: 8pt)[$L \/ 2$])
  content((W, 0.1), anchor: "south", lab(size: 8pt)[$L$])
  content((W * 0.5, 1.45), anchor: "south", lab(size: 8.5pt)[$s_1$ と $s_2$ の積])
  // 右：形
  let ox = 6.2
  let (W2, H2) = (4.2, 0.62)
  line((ox - 0.15, 0), (ox + W2 + 0.2, 0), stroke: axst)
  group({
    translate((ox, 0))
    fplot(u => 2 * sn(1, u) + 0.5 * sn(3, u), 0, 1, sx: W2, sy: H2, n: 120, stroke: (paint: cx, thickness: 1.7pt))
    for (u, v, nm) in ((0.25, [$1.77$], [$L \/ 4$]), (0.5, [$1.50$], [$L \/ 2$]), (0.75, [$1.77$], [$3 L \/ 4$])) {
      let y = H2 * (2 * sn(1, u) + 0.5 * sn(3, u))
      line((W2 * u, 0), (W2 * u, y), stroke: gridst)
      dot((W2 * u, y), col: cx, r: 0.06)
      content((W2 * u, y + 0.1), anchor: "south", lab(size: 8pt, fill: cx)[#v])
      content((W2 * u, -0.1), anchor: "north", lab(size: 8pt)[#nm])
    }
    for x in (0, W2) { dot((x, 0), r: 0.07) }
  })
  content((ox + W2 / 2, 1.6), anchor: "south", lab(size: 8.5pt, fill: cx)[弦の形 $f$])
  // 右：成分の棒
  let bx = 11.9
  arr((ox + W2 + 0.35, 0.55), (bx - 0.4, 0.55), color: c.sub, w: 1pt)
  line((bx - 0.15, 0), (bx + 2.2, 0), stroke: axst)
  for (k, v, col, nm) in ((0, 2, c1, [$s_1$]), (1, 0, c2, [$s_2$]), (2, 0.5, c.ink, [$s_3$])) {
    let x = bx + 0.3 + 0.72 * k
    if v > 0 { rect((x - 0.18, 0), (x + 0.18, H2 * v), fill: col, stroke: none) }
    content((x, H2 * v + 0.07), anchor: "south", lab(size: 8.5pt, fill: col)[$#v$])
    content((x, -0.1), anchor: "north", lab(size: 8.5pt, fill: col)[#nm])
  }
  content((bx + 1.02, 1.6), anchor: "south", lab(size: 8.5pt)[成分])
})

// 図4.3　各方眼を同じ縮尺で描く。赤の終点はすべて (3, 1)。
#let fig43 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for (x, u, v, a, b, name) in (
    (0, (1, 0), (0, 1), 3, 1, [通常の方眼]),
    (4.6, (1, 1), (1, -1), 2, 1, [斜めの方眼]),
    (9.2, E1, E2, 1.8, 2.6, [回した直交軸]),
  ) {
    let pt(i, j) = (x + 0.89 * (u.at(0) * i + v.at(0) * j), 0.89 * (u.at(1) * i + v.at(1) * j))
    for i in range(calc.ceil(a) + 1) { line(pt(i, 0), pt(i, b), stroke: gridst) }
    for j in range(calc.ceil(b) + 1) { line(pt(0, j), pt(a, j), stroke: gridst) }
    arr(pt(0, 0), pt(a, 0), color: c1, w: 1.3pt)
    arr(pt(a, 0), pt(a, b), color: c2, w: 1.3pt)
    arr(pt(0, 0), pt(a, b), color: cx, w: 1.3pt)
    content((x + 1.33, 2.34), lab(name))
    content((x + 1.33, -1.4), lab()[$(#a, #b)$])
  }
})
