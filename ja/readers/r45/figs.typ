// 読み物 第45巻の図（CeTZ）
// 曲線はすべて式から描く（図3.2 の曲線だけは、式を数値で解いた表。checks/check_r45.py で同じ値になることを確かめる）。
// 式と、図に書いた数は checks/check_r45.py で確かめる。
// 色の意味（この巻を通して同じ）：フェルミ粒子（電子）＝赤、ボース粒子（原子・光子・音の波）＝青、
// 番号をつけて数えるとき（これまでの数え方・等分配則）＝灰の破線、熱（温めた分、k_BT）＝橙、重力＝緑。
// 本編 第45巻 図2.1 の色（フェルミ＝赤、ボース＝青、ボルツマン＝灰の破線）を、ほかの図にも広げた。

#import "@preview/cetz:0.5.3"
#import "/template/common/physics.typ": c, ee
#import "/template/common/figs.typ": arr, curve, lab, xy-axes, fplot

#let dash = (paint: c.sub, thickness: 1pt, dash: "dashed")

// ── 見取り図（はじめに 図0.1、おわりに 図0.2）─────────────────
// route: true のとき、この巻でたどった道を、章の番号つきの太い線で重ねる
#let map-draw(route: false) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let hh = 0.38
  let node(p, w, body, col, fc) = {
    rect((p.at(0) - w, p.at(1) - hh), (p.at(0) + w, p.at(1) + hh), radius: 0.12, fill: fc, stroke: (paint: col, thickness: 1pt))
    content(p, text(size: 9pt, weight: "bold", fill: col, body))
  }
  let (y0, y1, y2, y3) = if route { (0, -1.3, -2.55, -4.28) } else { (0, -1.6, -3.25, -5.3) }
  let xc = 7.0
  let (xf, xb) = (2.85, 9.85)
  let xs = (1.4, 4.3, 7.1, 9.85, 12.6)
  let st = (paint: c.sub, thickness: 0.8pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  if route {
    let rt = (paint: c.purple.transparentize(45%), thickness: 5pt, cap: "round")
    line((xc - 1.4, y0 - hh), (xf + 0.4, y1 + hh), stroke: rt)
    line((xc + 1.0, y0 - hh), (xb - 0.3, y1 + hh), stroke: rt)
    for i in (0, 1) { line((xf + (xs.at(i) - xf) * 0.45, y1 - hh), (xs.at(i), y2 + hh), stroke: rt) }
    for i in (2, 3, 4) { line((xb + (xs.at(i) - xb) * 0.45, y1 - hh), (xs.at(i), y2 + hh), stroke: rt) }
    line((xf, y2 - 0.92), (xf + 0.9, y3 + hh), stroke: rt)
    line((xb, y2 - 0.92), (xb - 0.7, y3 + hh), stroke: rt)
  }
  node((xc, y0), 4.1, [番号のない粒：どの状態に何個いるか], c.purple, c.purple-l)
  node((xf, y1), 1.75, [フェルミ粒子], c.red, c.red-l)
  node((xb, y1), 1.75, [ボース粒子], c.blue, c.blue-l)
  let names = ([金属の電子], [冷えた星], [冷えた原子], [熱い物の光], [固体のゆれ])
  let caps = ([熱に鈍い], [つぶれない], [1つの状態に集まる], [赤から白へ], [熱容量が減る])
  for i in range(5) {
    let (col, fc) = if i < 2 { (c.red, c.red-l) } else { (c.blue, c.blue-l) }
    node((xs.at(i), y2), 1.2, names.at(i), col, fc)
    content((xs.at(i), y2 - hh - 0.1), anchor: "north", lab(size: 8.5pt, fill: col, caps.at(i)))
  }
  node((xc, y3), 5.2, [希薄な気体では2つの分布が古典分布に近づく], c.sub, c.gray-l)
  line((xc - 1.4, y0 - hh - 0.04), (xf + 0.4, y1 + hh + 0.06), stroke: st, mark: mk)
  line((xc + 1.0, y0 - hh - 0.04), (xb - 0.3, y1 + hh + 0.06), stroke: st, mark: mk)
  content((3.75, (y0 + y1) / 2 + 0.05), anchor: "east", lab(size: 8.5pt)[1つの状態に1個まで])
  content((9.75, (y0 + y1) / 2 + 0.05), anchor: "west", lab(size: 8.5pt)[何個でも])
  for i in (0, 1) { line((xf + (xs.at(i) - xf) * 0.45, y1 - hh - 0.04), (xs.at(i), y2 + hh + 0.06), stroke: st, mark: mk) }
  for i in (2, 3, 4) { line((xb + (xs.at(i) - xb) * 0.45, y1 - hh - 0.04), (xs.at(i), y2 + hh + 0.06), stroke: st, mark: mk) }
  line((xf, y2 - 0.92), (xf + 0.9, y3 + hh + 0.06), stroke: st, mark: mk)
  line((xb, y2 - 0.92), (xb - 0.7, y3 + hh + 0.06), stroke: st, mark: mk)
  content(((xf + xb) / 2 + 0.05, (y2 - 0.92 + y3 + hh) / 2), lab(size: 8.5pt)[まばらになると、違いが消える])
  if route {
    let tag(p, n) = {
      circle(p, radius: 0.2, fill: c.purple, stroke: none)
      content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
    }
    tag((xc - 4.45, y0), 1)
    tag((xs.at(0) - 1.2, y2 + hh), 2)
    tag((xs.at(1) - 1.2, y2 + hh), 3)
    tag((xs.at(2) - 1.2, y2 + hh), 4)
    tag((xs.at(3) - 1.2, y2 + hh), 5)
    tag((xs.at(4) - 1.2, y2 + hh), 6)
    tag((xc - 5.55, y3), 6)
  }
})
#let figmap = map-draw(route: false)
#let figmap2 = map-draw(route: true)

// ── 第1章 ─────────────────────────────────────────────
// 図1.1：2つの粒を3つの箱に入れる。番号つき9通り（玉1＝黒、玉2＝白）、ボース粒子6通り、フェルミ粒子3通り。灰色の地は、2つがそろった入れ方
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (bw, bh) = (0.44, 0.42)
  let conf(x0, y0, occ, col) = {
    for j in range(3) {
      let same = occ.at(j).len() == 2
      rect((x0 + j * bw, y0), (x0 + (j + 1) * bw, y0 + bh), stroke: 0.6pt + c.sub, fill: if same { c.line } else { white })
    }
    for (j, lst) in occ.enumerate() {
      let nn = lst.len()
      for (q, lb) in lst.enumerate() {
        let cx = x0 + j * bw + bw / 2 + (if nn == 2 { (q - 0.5) * 0.2 } else { 0 })
        let f = if lb == 1 { c.ink } else if lb == 2 { white } else { col }
        circle((cx, y0 + bh / 2), radius: 0.085, fill: f, stroke: 0.7pt + (if lb == 0 { col } else { c.ink }))
      }
    }
  }
  let (dx, dy) = (1.62, 0.66)
  // 番号つき
  let k = 0
  for i in range(3) {
    for j in range(3) {
      let occ = ((), (), ())
      occ.at(i).push(1)
      occ.at(j).push(2)
      conf(j * dx, 2 * dy - i * dy, occ, c.ink)
    }
  }
  content((2.28, -0.18), anchor: "north", lab(size: 8.5pt)[番号つき：9通り])
  // ボース粒子
  let db = (((0, 0), (), ()), ((), (0, 0), ()), ((), (), (0, 0)), ((0,), (0,), ()), ((0,), (), (0,)), ((), (0,), (0,)))
  for (k, occ) in db.enumerate() {
    conf(5.5 + calc.rem(k, 3) * dx, 2 * dy - calc.floor(k / 3) * dy, occ, c.blue)
  }
  content((7.78, -0.18), anchor: "north", lab(size: 8.5pt, fill: c.blue)[番号なし、何個でも：6通り])
  // フェルミ粒子
  let dc = (((0,), (0,), ()), ((0,), (), (0,)), ((), (0,), (0,)))
  for (k, occ) in dc.enumerate() { conf(11.4, 2 * dy - k * dy, occ, c.red) }
  content((12.06, -0.18), anchor: "north", lab(size: 8.5pt, fill: c.red)[1箱に1個まで：3通り])
})

// 図1.2：1つの状態にいる粒の数の平均。横軸 x = (ε − μ)/(k_BT)。フェルミ 1/(eˣ+1)、ボース 1/(eˣ−1)、番号つき e^(−x)
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.15, 1.42)
  let top = 2.4
  let x0 = -3.2
  line((x0 * sx, 0), (5.6 * sx, 0), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, (top + 0.25) * sy), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((5.66 * sx, 0), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$(epsilon - mu) \/ (k_upright(B) T)$])
  content((-0.12, (top + 0.2) * sy), anchor: "east", lab(size: 8.5pt, fill: c.sub)[平均の個数])
  for x in (-2, 0, 2, 4) {
    line((x * sx, 0), (x * sx, -0.07), stroke: 0.5pt + c.sub)
    content((x * sx, -0.13), anchor: "north", lab(size: 8pt, fill: c.sub)[$#x$])
  }
  for y in (1, 2) {
    line((-0.06, y * sy), (0.06, y * sy), stroke: 0.5pt + c.sub)
    content((-0.12, y * sy - 0.03), anchor: "north-east", lab(size: 8pt, fill: c.sub)[$#y$])
  }
  line((x0 * sx, sy), (0, sy), stroke: (paint: c.red, thickness: 0.5pt, dash: "dotted"))
  fplot(x => calc.exp(-x), -calc.ln(top), 5.3, sx: sx, sy: sy, stroke: dash)
  fplot(x => 1 / (calc.exp(x) - 1), calc.ln(1 + 1 / top), 5.3, sx: sx, sy: sy, stroke: 1.4pt + c.blue)
  fplot(x => 1 / (calc.exp(x) + 1), x0, 5.3, sx: sx, sy: sy, stroke: 1.4pt + c.red)
  let xr = calc.ln(2)
  line((xr * sx, 0), (xr * sx, 1 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  circle((xr * sx, 1 * sy), radius: 0.075, fill: c.blue, stroke: none)
  circle((xr * sx, 0.5 * sy), radius: 0.075, fill: c.sub, stroke: none)
  circle((xr * sx, 1 / 3 * sy), radius: 0.075, fill: c.red, stroke: none)
  // 3つの点の値（重み r = 1/2 のとき）
  content((2.35 * sx, 1.62 * sy), anchor: "west", lab(size: 8.5pt)[3つの点（$r = 1\/2$）])
  for (y, col, t) in ((1.37, c.blue, [ボース粒子：1個]), (1.12, c.sub, [番号つき：$1\/2$ 個]), (0.87, c.red, [フェルミ粒子：$1\/3$ 個])) {
    circle((2.45 * sx, y * sy), radius: 0.075, fill: col, stroke: none)
    content((2.45 * sx + 0.2, y * sy), anchor: "west", lab(size: 8.5pt, fill: col, t))
  }
  content((0.5 * sx + 0.12, 2.15 * sy), anchor: "west", lab(size: 8.5pt, fill: c.blue)[ボース粒子（何個でも）])
  content((-3.2 * sx, 1.13 * sy), anchor: "west", lab(size: 8.5pt, fill: c.red)[フェルミ粒子])
  content((-1.0 * sx, 2.1 * sy), anchor: "east", lab(size: 8.5pt, fill: c.sub)[番号をつけて数えたとき])
})

// ── 第2章 ─────────────────────────────────────────────
// 図2.1：波数の格子（断面）と、半径 k_F の球の中を下から埋めた状態
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.265
  let R = 5.2
  circle((0, 0), radius: R * s, fill: c.red-l, stroke: 1pt + c.red)
  for i in range(-7, 8) {
    for j in range(-7, 8) {
      let inside = i * i + j * j <= R * R
      circle((i * s, j * s), radius: if inside { 0.056 } else { 0.036 }, fill: if inside { c.red } else { white }, stroke: if inside { none } else { 0.5pt + c.sub })
    }
  }
  let ax = (paint: c.sub, thickness: 0.5pt)
  line((-7.6 * s, 0), (8.1 * s, 0), stroke: ax, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -7.6 * s), (0, 8.1 * s), stroke: ax, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((8.2 * s, 0), anchor: "west", lab(size: 8.5pt, fill: c.sub)[横の向きの波数])
  content((0.12, 8.1 * s), anchor: "west", lab(size: 8.5pt, fill: c.sub)[縦の向きの波数])
  line((R * s * calc.cos(-40deg), R * s * calc.sin(-40deg)), (8.6 * s, -4.2 * s), stroke: 0.5pt + c.red)
  content((8.75 * s, -4.2 * s), anchor: "west", lab(size: 8.5pt, fill: c.red)[ここまで埋まっている])
  line((6 * s + 0.06, 5 * s), (8.6 * s, 5 * s), stroke: 0.5pt + c.sub)
  content((8.75 * s, 5 * s), anchor: "west", lab(size: 8.5pt, fill: c.sub)[空の状態])
  line((-R * s * calc.cos(35deg), R * s * calc.sin(35deg)), (-8.3 * s, 5.4 * s), stroke: 0.5pt + c.red)
  content((-8.45 * s, 5.4 * s), anchor: "east", lab(size: 8.5pt, fill: c.red)[表面：いちばん高い状態])
})

// 図2.2：1段に1人の階段に10人。10番だけが上がれる
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (w, h) = (0.86, 0.26)
  let pts = ()
  for k in range(12) { pts.push((k * w, k * h)); pts.push(((k + 1) * w, k * h)) }
  line(..pts, stroke: 1pt + c.sub)
  for k in range(12) {
    let p = ((k + 0.5) * w, k * h + 0.27)
    if k < 10 {
      circle(p, radius: 0.24, fill: if k == 9 { c.red } else { c.red-l }, stroke: 0.8pt + c.red)
      content(p, text(size: 8.5pt, weight: "bold", fill: if k == 9 { white } else { c.red }, str(k + 1)))
    } else {
      circle(p, radius: 0.24, fill: white, stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"))
    }
  }
  // 10番の人は上がれる
  bezier((9.5 * w - 0.02, 9 * h + 0.58), (10.5 * w - 0.05, 10 * h + 0.58), (9.7 * w, 10 * h + 1.1), (10.3 * w, 10 * h + 1.15), stroke: 1.3pt + c.orange, mark: (end: "stealth", fill: c.orange, scale: 0.55))
  content((9.75 * w, 10 * h + 1.12), anchor: "south", lab(size: 8.5pt, fill: c.orange)[1段上がれる])
  // 5番の人は上がれない
  bezier((4.5 * w - 0.02, 4 * h + 0.58), (5.5 * w - 0.12, 5 * h + 0.6), (4.7 * w, 5 * h + 1.0), (5.3 * w, 5 * h + 1.05), stroke: (paint: c.sub, thickness: 1pt, dash: "dashed"), mark: (end: "stealth", fill: c.sub, scale: 0.5))
  content((4.7 * w, 5 * h + 1.0), anchor: "south", lab(size: 8.5pt, fill: c.sub)[6番がいるので、上がれない])
  content((11.1 * w, 9 * h + 0.25), anchor: "north-west", lab(size: 8.5pt, fill: c.sub)[空いた段])
})

// 図2.3：状態密度 × 平均の個数。温度0（赤い面）と、k_BT = 0.08 ε_F（橙の線、μ = 1 − (π²/12)(0.08)²）。g(ε) = (3/2)√ε（ε_F = 1、面積1）
#let KT23 = 0.08
#let MU23 = 1 - calc.pi * calc.pi / 12 * KT23 * KT23
#let fig23 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (5.6, 1.7)
  let g(x) = 1.5 * calc.sqrt(x)
  let pts = range(61).map(i => (i / 60 * sx, g(i / 60) * sy))
  line((0, 0), ..pts, (sx, 0), close: true, fill: c.red-l, stroke: 1.3pt + c.red)
  fplot(g, 1, 1.42, sx: sx, sy: sy, stroke: (paint: c.sub, thickness: 0.7pt, dash: "dotted"))
  fplot(x => g(x) / (calc.exp((x - MU23) / KT23) + 1), 0, 1.5, n: 150, sx: sx, sy: sy, stroke: 1.5pt + c.orange)
  line((0, 0), (1.6 * sx, 0), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 1.95 * sy), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.61 * sx, 0), anchor: "west", lab(size: 8.5pt, fill: c.sub)[エネルギー])
  content((0.12, 1.93 * sy), anchor: "west", lab(size: 8.5pt, fill: c.sub)[エネルギーの幅あたりの、電子の数])
  line((sx, 0), (sx, -0.07), stroke: 0.5pt + c.sub)
  content((sx, -0.13), anchor: "north", lab(size: 8.5pt)[$epsilon_upright(F)$])
  content((0.5 * sx, 0.45 * sy), lab(size: 8.5pt, fill: c.red)[温度0と同じところにいる電子])
  // k_BT の幅
  let yk = 1.66 * sy
  line(((1 - KT23) * sx, yk), ((1 + KT23) * sx, yk), stroke: 0.7pt + c.orange, mark: (start: "stealth", end: "stealth", fill: c.orange, scale: 0.35))
  content(((1 + KT23) * sx + 0.1, yk), anchor: "west", box(fill: white, inset: 1pt, lab(size: 8.5pt, fill: c.orange)[上下に $k_upright(B) T$ ずつの幅]))
  content((1.16 * sx, 0.42 * sy), anchor: "west", lab(size: 8.5pt, fill: c.orange)[上へ移った電子])
})

// ── 第3章 ─────────────────────────────────────────────
// 図3.1：半径を2倍、もと、半分にしたときの、電子のエネルギー（赤）と重力のエネルギー（緑）。
// 左：電子が光よりずっと遅い星 1/R² と −2/R。右：電子が光の速さに近い重い星 1/R と −1.5/R
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let u = 0.34
  let panel(ox, el, gr, title, note, col) = {
    line((ox - 0.2, 0), (ox + 5.6, 0), stroke: 0.6pt + c.sub)
    content((ox + 2.7, 2.05), anchor: "south", text(size: 9pt, weight: "bold", title))
    for (k, (R, name)) in ((2, [半径2倍]), (1, [もと]), (0.5, [半径 $1\/2$])).enumerate() {
      let x = ox + 0.8 + k * 1.95
      let (a, b) = (el(R), gr(R))
      rect((x - 0.42, 0), (x - 0.04, a * u), fill: c.red-l, stroke: 1pt + c.red)
      rect((x + 0.04, 0), (x + 0.42, b * u), fill: c.green-l, stroke: 1pt + c.green)
      content((x - 0.23, a * u + 0.06), anchor: "south", lab(size: 8pt, fill: c.red)[$#a$])
      content((x + 0.23, b * u - 0.06), anchor: "north", lab(size: 8pt, fill: c.green)[$#b$])
      content((x, -1.92), anchor: "north", box(stroke: 0.6pt + col, inset: (x: 3pt, y: 2pt), radius: 2pt, lab(size: 8.5pt)[合計 $#calc.round(a + b, digits: 2)$]))
      circle((x, -2.92), radius: 0.22 * R, fill: c.gray-l, stroke: 0.8pt + c.sub)
      content((x, -3.45), anchor: "north", lab(size: 8.5pt, name))
    }
    content((ox + 2.7, -3.98), anchor: "north", lab(size: 9pt, note))
  }
  panel(0, R => 1 / (R * R), R => -2 / R, [電子が光よりずっと遅い星], [まん中がいちばん低い：ここで止まる], c.ink)
  panel(7.0, R => 1 / R, R => -1.5 / R, [電子が光の速さに近い、重い星], [縮むほど低くなる：止まらない], c.ink)
  content((0.1, 1.5), anchor: "west", lab(size: 8.5pt, fill: c.red)[電子])
  content((0.1, -1.3), anchor: "west", lab(size: 8.5pt, fill: c.green)[重力])
})

// 図3.2：白色矮星の質量と半径（一様な密度の見積もり、電子1つあたり核子2つ）。R の単位は 1000 km。
// 実線は、相対論のエネルギーを入れて E(R) を最小にした半径（数値の表。本編 第45巻 図6.2 と同じ計算）。破線は 7.247 M^(−1/3)
#let REL32 = ((0.15, 13.35), (0.2, 12.00), (0.3, 10.24), (0.4, 9.04), (0.5, 8.13), (0.6, 7.37), (0.7, 6.72), (0.8, 6.13), (0.9, 5.59), (1.0, 5.07), (1.1, 4.58), (1.2, 4.08), (1.3, 3.59), (1.4, 3.07), (1.5, 2.52), (1.55, 2.22), (1.6, 1.88), (1.65, 1.50), (1.7, 1.02), (1.73, 0.60), (1.746, 0.0))
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (4.2, 0.3)
  line((0, 6.4 * sy), (1.95 * sx, 6.4 * sy), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  content((1.96 * sx, 6.4 * sy), anchor: "west", lab(size: 8.5pt, fill: c.sub)[地球の半径])
  fplot(m => 7.247 * calc.pow(m, -1 / 3), 0.15, 1.9, sx: sx, sy: sy, stroke: dash)
  line(..REL32.map(((a, b)) => (a * sx, b * sy)), stroke: 1.5pt + c.red)
  line((1.4 * sx, 0), (1.4 * sx, 11.5 * sy), stroke: (paint: c.purple, thickness: 0.8pt, dash: "dashed"))
  content((1.4 * sx, 11.7 * sy), anchor: "south", lab(size: 8.5pt, fill: c.purple)[上限：約1.4（中の密度の違いまで入れた値）])
  circle((1.02 * sx, 5.6 * sy), radius: 0.085, fill: c.ink, stroke: none)
  content((0.95 * sx, 2.3 * sy), anchor: "north-east", lab(size: 8.5pt)[シリウスB（測った値）])
  line((1.02 * sx - 0.02, 5.6 * sy - 0.09), (0.96 * sx, 2.35 * sy), stroke: 0.5pt + c.ink)
  line((0, 0), (1.98 * sx, 0), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 14.5 * sy), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.99 * sx, 0), anchor: "west", lab(size: 8.5pt, fill: c.sub)[質量（太陽の何倍か）])
  content((0.12, 14.4 * sy), anchor: "west", lab(size: 8.5pt, fill: c.sub)[半径（1000 km）])
  for x in (0.5, 1, 1.5) {
    line((x * sx, 0), (x * sx, -0.07), stroke: 0.5pt + c.sub)
    content((x * sx, -0.13), anchor: "north", lab(size: 8pt, fill: c.sub)[$#x$])
  }
  for y in (5, 10) {
    line((-0.07, y * sy), (0, y * sy), stroke: 0.5pt + c.sub)
    content((-0.12, y * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#y$])
  }
  content((0.55 * sx, 9.7 * sy), anchor: "west", lab(size: 8.5pt, fill: c.sub)[光の速さを考えないとき])
  content((0.32 * sx, 6.4 * sy - 0.3), anchor: "north", lab(size: 8.5pt, fill: c.red)[光の速さを\ 考えたとき])
  line((0.45 * sx, 6.4 * sy - 0.32), (0.66 * sx, 6.4 * sy + 0.08), stroke: 0.4pt + c.red)
})

// ── 第4章 ─────────────────────────────────────────────
// 図4.1：温度を下げた3コマ。点1つが 2500 個。上の状態に入れるのは 40 → 14 → 5 個分（10万、3万5000、1万2500）、残りがいちばん低い状態へ
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let d = 0.27
  let W = 2.75
  for (k, (cols, rows, up, down, t, l1, l2)) in (
    (8, 5, 40, 0, [400 nK], [10万個], [ほぼ0]),
    (7, 2, 14, 26, [200 nK], [3万5000個], [6万5000個]),
    (5, 1, 5, 35, [100 nK], [1万2500個], [8万7500個]),
  ).enumerate() {
    let x = k * 4.55
    content((x, 3.3), anchor: "south-west", text(size: 9.5pt, weight: "bold", fill: c.orange, t))
    // 上の状態（入れる数に比例した広さ）
    let wx = cols * d + 0.12
    let y0 = 1.7
    rect((x, y0), (x + wx, y0 + rows * d + 0.12), stroke: 1pt + c.blue, fill: c.blue-l, radius: 0.05)
    for q in range(up) {
      circle((x + 0.06 + d * (calc.rem(q, cols) + 0.5), y0 + 0.06 + d * (calc.floor(q / cols) + 0.5)), radius: 0.075, fill: c.blue, stroke: none)
    }
    content((x + wx + 0.1, y0 + 0.2), anchor: "west", lab(size: 8.5pt, fill: c.blue, l1))
    // いちばん低い状態
    line((x, 0), (x + W, 0), stroke: 1.8pt + c.blue)
    let nr = 10
    for q in range(down) {
      circle((x + d * (calc.rem(q, nr) + 0.5), 0.16 + d * calc.floor(q / nr)), radius: 0.075, fill: c.blue, stroke: none)
    }
    content((x + W / 2, -0.1), anchor: "north", lab(size: 8.5pt, fill: c.blue, l2))
    if k < 2 {
      arr((x + 2.0, 3.48), (x + 4.3, 3.48), color: c.orange, w: 1.1pt)
      content((x + 3.15, 3.55), anchor: "south", lab(size: 8.5pt, fill: c.orange)[冷やす])
    }
  }
  content((-0.12, 1.95), anchor: "east", lab(size: 8.5pt, w: 1.2cm)[上の\ 状態])
  content((-0.12, 0.15), anchor: "east", lab(size: 8.5pt, w: 1.2cm)[いちばん\ 低い状態])
})

// 図4.2：いちばん低い状態にいる割合 1 − (T/T_c)^(3/2)。0.25T_c で 87.5%、0.5T_c で 65%。灰の破線は番号をつけて数えたとき（ほぼ0）
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (4.4, 2.5)
  let f(x) = if x < 1 { 1 - calc.pow(x, 1.5) } else { 0 }
  line((0, 0), (1.62 * sx, 0), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 1.18 * sy), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.63 * sx, 0), anchor: "west", lab(size: 8.5pt, fill: c.sub)[温度])
  content((0.12, 1.16 * sy), anchor: "west", lab(size: 8.5pt, fill: c.sub)[いちばん低い状態にいる割合])
  for (x, t) in ((0.25, [100 nK]), (0.5, [200 nK]), (1, [$T_c = 400$~nK])) {
    line((x * sx, 0), (x * sx, -0.07), stroke: 0.5pt + c.sub)
    content((x * sx, -0.13), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  for (y, t) in ((0.5, [50%]), (1, [100%])) {
    line((-0.07, y * sy), (0, y * sy), stroke: 0.5pt + c.sub)
    content((-0.12, y * sy), anchor: "east", lab(size: 8pt, fill: c.sub, t))
  }
  line((0.1 * sx, 0.035), (1.52 * sx, 0.035), stroke: dash)
  fplot(f, 0, 1, n: 120, sx: sx, sy: sy, stroke: 1.5pt + c.blue)
  line((sx, 0), (1.52 * sx, 0), stroke: 1.5pt + c.blue)
  for (x, t) in ((0.25, [87.5%]), (0.5, [65%])) {
    line((x * sx, 0), (x * sx, f(x) * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
    circle((x * sx, f(x) * sy), radius: 0.08, fill: c.blue, stroke: none)
    content((x * sx + 0.12, f(x) * sy + 0.05), anchor: "south-west", lab(size: 8.5pt, fill: c.blue, t))
  }
  content((1.08 * sx, 0.42 * sy), anchor: "west", lab(size: 8.5pt, fill: c.sub, al: left, w: 4.2cm)[番号をつけて数えると、\ 100 nK でもほぼ0（灰の破線）])
})

// ── 第5章 ─────────────────────────────────────────────
// 図5.1：小さな窓のある炉（模式図）
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (W, H, t) = (4.6, 2.6, 0.32)
  rect((0, 0), (W, H), fill: c.orange-l, stroke: 0.9pt + c.orange, radius: 0.15)
  rect((t, t), (W - t, H - t), fill: white, stroke: 0.9pt + c.orange, radius: 0.08)
  // 窓
  rect((W - t - 0.03, 1.12), (W + 0.03, 1.48), fill: white, stroke: none)
  line((W - t, 1.12), (W, 1.12), stroke: 0.9pt + c.orange)
  line((W - t, 1.48), (W, 1.48), stroke: 0.9pt + c.orange)
  // 中の光（波長の違う波）
  let wave(a, b, y, n, amp, col) = curve(s => (a + (b - a) * s, y + amp * calc.sin(2 * calc.pi * n * s)), 0, 1, n: 90, stroke: 1pt + col)
  wave(0.6, 3.2, 1.95, 2, 0.13, c.blue)
  wave(0.6, 2.6, 0.62, 4, 0.1, c.blue)
  // 外から入って、中で吸われる光
  line((6.6, 2.15), (W - 0.15, 1.33), (1.9, 0.36), (0.36, 1.05), (1.6, 2.24), (2.9, 1.1), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((6.7, 2.2), anchor: "west", lab(size: 8.5pt, fill: c.sub)[外から入った光は、中で吸われる])
  // 窓から出る光
  arr((W + 0.1, 1.28), (6.6, 1.1), color: c.blue, w: 1.2pt)
  content((6.7, 1.08), anchor: "west", lab(size: 8.5pt, fill: c.blue)[窓から出る光は、温度だけで決まる])
  content((-0.12, H / 2), anchor: "east", lab(size: 8.5pt, fill: c.orange, w: 1.7cm)[同じ温度に\ 保った壁])
})

// 図5.2：箱の多さ x² × 1つの箱のエネルギー（k_BT 単位）。光子 x³/(eˣ−1)、等分配則 x²。x = 1、3、10 に棒
#let P52(x) = if x < 0.001 { x * x } else { x * x * x / (calc.exp(x) - 1) }
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.92, 1.45)
  let top = 2.0
  line((0, 0), (11.6 * sx, 0), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 2.35 * sy), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((11.66 * sx, 0), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$ℏ omega \/ (k_upright(B) T)$])
  content((0.12, 2.32 * sy), anchor: "west", lab(size: 8.5pt, fill: c.sub)[光の強さ])
  let bar(x, y, col, fc, off) = rect((x * sx + off, 0), (x * sx + off + 0.28, y * sy), fill: fc, stroke: 0.9pt + col)
  for (x, a, b) in ((1, 1, [1]), (3, 9, [9]), (10, 100, [100])) {
    let yy = calc.min(a, top)
    bar(x, yy, c.sub, c.gray-l, -0.3)
    if a > top {
      line((x * sx - 0.16, yy * sy), (x * sx - 0.16, yy * sy + 0.35), stroke: 0.9pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
      content((x * sx - 0.28, yy * sy + 0.2), anchor: "east", lab(size: 8.5pt, fill: c.sub, b))
    } else {
      content((x * sx - 0.36, yy * sy - 0.02), anchor: "east", lab(size: 8.5pt, fill: c.sub, b))
    }
    bar(x, P52(x), c.blue, c.blue-l, 0.02)
  }
  fplot(x => x * x, 0, calc.sqrt(top), sx: sx, sy: sy, stroke: dash)
  fplot(P52, 0, 11, n: 120, sx: sx, sy: sy, stroke: 1.5pt + c.blue)
  content((1.32 * sx + 0.1, 0.42 * sy), anchor: "west", lab(size: 8.5pt, fill: c.blue)[0.58])
  content((3 * sx + 0.38, 1.02 * sy), anchor: "west", box(fill: white, inset: 1pt, lab(size: 8.5pt, fill: c.blue)[1.41]))
  content((10.35 * sx, 0.12 * sy), anchor: "south-west", lab(size: 8.5pt, fill: c.blue)[0.045])
  for x in (1, 3, 10) { content((x * sx, -0.13), anchor: "north", lab(size: 8pt, fill: c.sub)[$#x$]) }
  content((5.3 * sx, 1.02 * sy), anchor: "west", lab(size: 8.5pt, fill: c.blue)[光子で数えたとき])
  content((4.0 * sx, 1.98 * sy), anchor: "west", lab(size: 8.5pt, fill: c.sub)[どの箱にも $k_upright(B) T$ ずつ配ったとき])
})

// 図5.3：光の強さの分布 E³/(e^(E/k_BT) − 1)。3000、4500、6000 K（6000 K の山を1とした）。灰の帯は目に見える光 1.65〜3.26 eV
#let KEV = 8.617e-5
#let U53(E, T) = if E < 0.0001 { 0 } else { calc.pow(E / (KEV * 6000), 3) / (calc.exp(E / (KEV * T)) - 1) / 1.42144 }
#let fig53 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.9, 2.7)
  rect((1.65 * sx, 0), (3.26 * sx, 1.12 * sy), fill: c.gray-l, stroke: none)
  content((2.455 * sx, 1.1 * sy), anchor: "north", lab(size: 8.5pt, fill: c.sub)[目に見える光])
  content((1.67 * sx, 1.1 * sy), anchor: "north-west", lab(size: 8.5pt, fill: c.red)[赤])
  content((3.24 * sx, 1.1 * sy), anchor: "north-east", lab(size: 8.5pt, fill: c.purple)[紫])
  line((0, 0), (5.3 * sx, 0), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 1.2 * sy), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((5.33 * sx, 0), anchor: "west", lab(size: 8.5pt, fill: c.sub, al: left)[光子1個の\ エネルギー（eV）])
  content((0.12, 1.18 * sy), anchor: "west", lab(size: 8.5pt, fill: c.sub)[光の強さ])
  for x in (1, 2, 3, 4, 5) {
    line((x * sx, 0), (x * sx, -0.07), stroke: 0.5pt + c.sub)
    content((x * sx, -0.13), anchor: "north", lab(size: 8pt, fill: c.sub)[$#x$])
  }
  fplot(E => U53(E, 3000), 0, 5.1, n: 120, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.3pt, dash: "dotted"))
  fplot(E => U53(E, 4500), 0, 5.1, n: 120, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.2pt, dash: "dashed"))
  fplot(E => U53(E, 6000), 0, 5.1, n: 120, sx: sx, sy: sy, stroke: 1.6pt + c.blue)
  for (T, dx, dy, an) in ((3000, 0, 0.07, "south"), (4500, 0, 0.07, "south"), (6000, -0.1, 0.06, "south-east")) {
    let E = 2.82144 * KEV * T
    content((E * sx + dx, U53(E, T) * sy + dy), anchor: an, lab(size: 8.5pt, fill: c.blue)[#T K])
  }
})

// ── 第6章 ─────────────────────────────────────────────
// 図6.1：HD の気体の熱容量（1 mol、R 単位）。飛ぶ動き 3/2 ＋ 回転（θ_r = 65.7 K）＋ 振動（θ_v = 5490 K）。横軸は温度の対数
#let CROT(y) = if y < 0.04 { 1.0 } else {
  let (z, a, b) = (0.0, 0.0, 0.0)
  for l in range(26) {
    let s = l * (l + 1)
    let w = (2 * l + 1) * calc.exp(-y * s)
    z += w
    a += w * s
    b += w * s * s
  }
  y * y * (b / z - (a / z) * (a / z))
}
#let CVIB(x) = if x > 60 { 0.0 } else { let e = calc.exp(x); x * x * e / ((e - 1) * (e - 1)) }
#let C61(T) = 1.5 + CROT(65.7 / T) + CVIB(5490 / T)
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (2.9, 0.95)
  let Tmin = 10
  let X(T) = calc.log(T / Tmin, base: 10) * sx
  line((0, 0), (3.35 * sx, 0), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 4.0 * sy), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.37 * sx, 0), anchor: "west", lab(size: 8.5pt, fill: c.sub)[温度（K）])
  content((0.12, 3.98 * sy), anchor: "west", lab(size: 8.5pt, fill: c.sub)[1 mol の熱容量（$R$ の何倍か）])
  for (T, t) in ((10, [10]), (100, [100]), (1000, [1000]), (10000, [1万])) {
    line((X(T), 0), (X(T), -0.07), stroke: 0.5pt + c.sub)
    content((X(T), -0.13), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  for (y, t) in ((1.5, [1.5]), (2.5, [2.5]), (3.5, [3.5])) {
    line((0, y * sy), (3.25 * sx, y * sy), stroke: (paint: c.line, thickness: 0.6pt, dash: "dashed"))
    content((-0.12, y * sy), anchor: "east", lab(size: 8pt, fill: c.sub, t))
  }
  line((X(300), 0), (X(300), 3.6 * sy), stroke: (paint: c.orange, thickness: 0.8pt, dash: "dotted"))
  content((X(300) + 0.08, 0.35 * sy), anchor: "west", lab(size: 8.5pt, fill: c.orange)[室温 300 K])
  curve(s => { let T = Tmin * calc.pow(10, s); (s * sx, C61(T) * sy) }, 0, 3.2, n: 150, stroke: 1.5pt + c.ink)
  content((0.15, 1.5 * sy - 0.1), anchor: "north-west", lab(size: 8.5pt)[飛ぶ動きだけ])
  content((X(95), 2.5 * sy + 0.12), anchor: "south-west", lab(size: 8.5pt)[回る動きも起きる])
  content((X(9000), 3.5 * sy + 0.1), anchor: "south", lab(size: 8.5pt)[振動も起きる])
})

// 図6.2：左、音の波ごとの段の高さ（波の細かさに比例）と k_BT。右、固体の熱容量（3Nk_B 単位）と温度。デバイ模型（青）とアインシュタイン模型（灰の破線）
#let DEB(t) = {
  // C/(3Nk_B) = 3 t³ ∫₀^{1/t} x⁴eˣ/(eˣ−1)² dx（中点の和 80 区間）
  let X = calc.min(1 / t, 40)
  let n = 80
  let s = 0.0
  for i in range(n) {
    let x = X * (i + 0.5) / n
    let e = calc.exp(x)
    s += x * x * x * x * e / ((e - 1) * (e - 1))
  }
  3 * t * t * t * s * X / n
}
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // 左
  let (w, u) = (0.56, 0.42)
  for k in range(1, 9) {
    let x = k * w
    line((x - 0.2, 0), (x + 0.2, 0), stroke: 1.2pt + (if k <= 4 { c.blue } else { c.sub }))
    line((x - 0.2, k * u), (x + 0.2, k * u), stroke: 1.2pt + (if k <= 4 { c.blue } else { c.sub }))
    line((x, 0.03), (x, k * u - 0.03), stroke: 0.6pt + (if k <= 4 { c.blue } else { c.sub }), mark: (end: "stealth", fill: if k <= 4 { c.blue } else { c.sub }, scale: 0.3))
  }
  line((0.1, 4.5 * u), (8.7 * w, 4.5 * u), stroke: (paint: c.orange, thickness: 1.1pt))
  content((0.1, 4.5 * u + 0.05), anchor: "south-west", lab(size: 8.5pt, fill: c.orange)[いまの $k_upright(B) T$])
  line((0.1, 2.25 * u), (8.7 * w, 2.25 * u), stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
  content((8.75 * w, 2.25 * u), anchor: "west", lab(size: 8.5pt, fill: c.orange, al: left)[温度を\ 半分に])
  content((1 * w - 0.2, -0.13), anchor: "north-west", lab(size: 8.5pt, fill: c.blue)[長い波])
  content((8 * w + 0.2, -0.13), anchor: "north-east", lab(size: 8.5pt, fill: c.sub)[短い波])
  content((4.4 * w, 8.6 * u), anchor: "south", lab(size: 8.5pt)[段の高さと、$k_upright(B) T$])
  // 右
  group({
    translate((7.6, 0))
    let (sx, sy) = (8.4, 3.0)
    line((0, 0), (0.56 * sx, 0), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((0, 0), (0, 1.17 * sy), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((0.55 * sx, -0.5), anchor: "north-east", lab(size: 8.5pt, fill: c.sub)[温度（デバイ温度の何倍か）])
    content((0.12, 1.15 * sy), anchor: "west", lab(size: 8.5pt, fill: c.sub)[熱容量（$3 R$ を1とする）])
    for x in (0.1, 0.3, 0.5) {
      line((x * sx, 0), (x * sx, -0.07), stroke: 0.5pt + c.sub)
      content((x * sx, -0.13), anchor: "north", lab(size: 8pt, fill: c.sub)[$#x$])
    }
    line((-0.07, sy), (0, sy), stroke: 0.5pt + c.sub)
    content((-0.12, sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$1$])
    line((0, sy), (0.53 * sx, sy), stroke: (paint: c.line, thickness: 0.6pt, dash: "dashed"))
    fplot(t => if t < 0.02 { 0 } else { CVIB(1 / t) }, 0, 0.53, n: 70, sx: sx, sy: sy, stroke: dash)
    fplot(t => if t < 0.004 { 0 } else if t < 0.03 { 4 * calc.pow(calc.pi, 4) / 5 * t * t * t } else { DEB(t) }, 0, 0.53, n: 70, sx: sx, sy: sy, stroke: 1.5pt + c.blue)
    content((0.02 * sx, 0.74 * sy), anchor: "west", lab(size: 8.5pt, fill: c.blue)[$T^3$ で消える])
    line((0.075 * sx, 0.67 * sy), (0.1 * sx, DEB(0.1) * sy + 0.12), stroke: 0.5pt + c.blue)
    content((0.3 * sx, 0.19 * sy), anchor: "west", lab(size: 8.5pt, fill: c.sub, al: left)[全部の段が\ 同じ高さなら])
    line((0.295 * sx, 0.2 * sy), (0.205 * sx, CVIB(1 / 0.205) * sy), stroke: 0.4pt + c.sub)
  })
})

// 図6.3：1つの箱（状態）あたりの混み具合 nλ³/g_s のものさし（対数）。空気 1.7e−7、ヘリウムの気体（4.2 K、1気圧）0.13、
// ルビジウムの集まりはじめ 2.6、白色矮星の電子（10⁷ K）2.5e3、銅の電子（300 K）3.4e3
#let fig63 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.03
  let X(v) = (calc.log(v, base: 10) + 8) * s
  rect((0, -0.32), (8 * s, 0.32), fill: c.gray-l, stroke: none)
  rect((8 * s, -0.32), (12.3 * s, 0.32), fill: c.purple-l, stroke: none)
  line((0, 0), (12.45 * s, 0), stroke: 0.8pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  for k in range(0, 13, step: 2) {
    line((k * s, -0.1), (k * s, 0.1), stroke: 0.6pt + c.sub)
    content((k * s, -0.42), anchor: "north", lab(size: 8pt, fill: c.sub, if k == 8 [$1$] else [$10^(#(k - 8))$]))
  }
  line((8 * s, -0.35), (8 * s, 1.75), stroke: (paint: c.purple, thickness: 0.9pt, dash: "dashed"))
  let mark-at(v, y, body, col, an, dx) = {
    line((X(v), 0), (X(v), y), stroke: 0.6pt + col)
    circle((X(v), 0), radius: 0.09, fill: col, stroke: none)
    content((X(v) + dx, y + 0.04), anchor: an, lab(size: 8.5pt, fill: col, body))
  }
  mark-at(1.7e-7, 0.75, [室温の空気], c.ink, "south", 0)
  mark-at(0.13, 0.75, [4.2 K のヘリウムの気体], c.blue, "south-east", 0.35)
  mark-at(2.612, 1.25, [原子が集まりはじめるとき], c.blue, "south-west", -0.12)
  mark-at(2.5e3, 0.6, [白色矮星の電子], c.red, "south-east", 0.05)
  mark-at(3.4e3, 0.6, [銅の電子], c.red, "south-west", 0.02)
  content((3.8 * s, -1.0), anchor: "north", lab(size: 8.5pt, fill: c.sub)[#sym.arrow.l#sym.space.nobreak#[番号をつけて数えても、答えは同じ]])
  content((8.2 * s, -1.0), anchor: "north-west", lab(size: 8.5pt, fill: c.purple)[違いがはっきり出る#sym.space.nobreak#sym.arrow.r])
})

// 図4.3　同じ密度で温度だけを変える。山の半値全幅を熱的ド・ブロイ波長とする。
#let fig43 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let dx = 1.48
  for (i, temp) in (1600, 400).enumerate() {
    let x = i * 6.81
    let width = 0.30 * calc.sqrt(400 / temp)
    let span = dx * width / 0.22
    content((x, 2.48), lab[#temp nK])
    content((x, 2.02), lab(fill: c.blue)[波の幅　約 #if i == 0 [0.15] else [0.30] μm])
    line((x - 2.93, 0), (x + 2.93, 0), stroke: 0.6pt + c.sub)
    for j in (-1, 0, 1) {
      let pos = x + j * dx
      let peak(t) = (x + t, 1.45 * calc.exp(-4 * calc.ln(2) * calc.pow((x + t - pos) / span, 2)))
      curve(peak, -2.93, 2.93, stroke: (paint: c.blue, thickness: 1.05pt, dash: if j == 0 { "solid" } else { "dashed" }))
      circle((pos, 0), radius: 0.07, fill: c.ink, stroke: none)
    }
    line((x - span / 2, 0.725), (x + span / 2, 0.725), stroke: 1.6pt + c.blue)
    line((x - dx, -0.17), (x - dx, -0.33), (x, -0.33), (x, -0.17), stroke: 0.6pt + c.ink)
    content((x - dx / 2, -0.64), lab[約 0.22 μm])
  }
  arr((2.9, 1.97), (3.9, 1.97), color: c.orange)
})
