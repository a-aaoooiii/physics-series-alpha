// 読み物第9巻の図（CeTZ）
// 曲線はすべて式から描く。式と、図に書いた数は checks/check_r09.py で確かめる。
// 色の意味（この巻の中で変えない）：
//   (1, 1) の向き・形＝赤、(1, −1) の向き・形＝紫。残る直線＝緑の破線。動かす前＝灰、動かしたあと＝青。
//   2つのもの（おもり・振り子・温度）は、1つ目＝青、2つ目＝橙（お湯と水だけは、お湯＝橙、水＝青）。力＝黒。
// 章のファイルからは、使う図の名前だけを import する（companion.typ の部品を上書きしないように）。

#import "@preview/cetz:0.5.3"
#import "/template/common/physics.typ": c
#import "/template/common/figs.typ": arr, curve, lab, xy-axes, fplot

#let r2 = calc.sqrt(2)

// 2行以上の文字を、まん中にそろえて置く
#let labm(body, size: 8.5pt, fill: c.ink) = box(align(center, par(leading: 0.55em, justify: false, first-line-indent: 0em, text(size: size, fill: fill, body))))

// ばね（折れ線）。a から b まで、山の数 n、振れ h
#let spring(a, b, n: 8, h: 0.1, lead: 0.12) = {
  let (x0, y0) = a
  let (x1, y1) = b
  let dx = x1 - x0
  let dy = y1 - y0
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  let pts = (a, (x0 + lead * ux, y0 + lead * uy))
  for j in range(n) {
    let f = lead + (len - 2 * lead) * (j + 0.5) / n
    let sg = if calc.rem(j, 2) == 0 { 1 } else { -1 }
    pts.push((x0 + f * ux - sg * h * uy, y0 + f * uy + sg * h * ux))
  }
  pts.push((x1 - lead * ux, y1 - lead * uy))
  pts.push(b)
  cetz.draw.line(..pts, stroke: (paint: c.ink, thickness: 0.6pt))
}

// ── 見取り図（はじめに図0.1、おわりに図0.2）─────────────────
#let map-draw(route: false) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let hh = 0.55
  let node(p, w, body, col, fc) = {
    rect((p.at(0) - w, p.at(1) - hh), (p.at(0) + w, p.at(1) + hh), radius: 0.12, fill: fc, stroke: (paint: col, thickness: 1pt))
    content(p, box(width: 2 * w * 1cm - 4pt, align(center, par(leading: 0.5em, justify: false, first-line-indent: 0em, text(size: 9pt, weight: "bold", fill: col, body)))))
  }
  let M = (1.5, 0)
  let V = (6.45, 0)
  let D = (11.75, 0)
  let S = (1.6, -2.35)
  let T = (6.05, -2.35)
  let N = (11.75, -2.35)
  let W = (8.0, -4.25)
  let R = (12.4, -4.25)
  let st = (paint: c.sub, thickness: 0.8pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  let segs = (
    ((M.at(0) + 1.5, 0), (V.at(0) - 1.35, 0)),
    ((V.at(0) + 1.35, 0), (D.at(0) - 1.6, 0)),
    ((D.at(0) - 1.2, -hh), (S.at(0) + 1.0, S.at(1) + hh)),
    ((D.at(0) - 0.6, -hh), (T.at(0) + 0.9, T.at(1) + hh)),
    ((D.at(0), -hh), (N.at(0), N.at(1) + hh)),
    ((N.at(0) - 0.5, N.at(1) - hh), (W.at(0) + 0.7, W.at(1) + hh)),
    ((N.at(0) + 0.2, N.at(1) - hh), (R.at(0), R.at(1) + hh)),
  )
  if route {
    let rt = (paint: c.purple.transparentize(50%), thickness: 5pt, cap: "round")
    for (a, b) in segs { line(a, b, stroke: rt) }
  }
  for (a, b) in segs { line(a, b, stroke: st, mark: mk) }
  node(M, 1.5, [からみ合った関係\ （行列）], c.ink, c.gray-l)
  node(V, 1.35, [固有ベクトルと\ 固有値], c.green, c.green-l)
  node(D, 1.6, [向きごとに\ 何倍するか、だけ], c.blue, c.blue-l)
  node(S, 1.6, [つり合いは\ 保てるか], c.ink, c.gray-l)
  node(T, 1.75, [変化はおさまるか、\ 振動するか], c.ink, c.gray-l)
  node(N, 1.25, [基準振動], c.orange, c.orange-l)
  node(W, 1.75, [波長で決まる\ 角振動数], c.ink, c.gray-l)
  node(R, 1.5, [形ごとの共鳴], c.ink, c.gray-l)
  // 矢印の名前
  content(((M.at(0) + 1.5 + V.at(0) - 1.35) / 2, 0.13), anchor: "south", labm(size: 8pt)[かけても残る\ 直線を探す])
  content(((V.at(0) + 1.35 + D.at(0) - 1.6) / 2, 0.13), anchor: "south", labm(size: 8pt)[それを\ 軸にする])
  content((3.3, -1.4), anchor: "south-east", lab(size: 8pt)[2乗の和に直す])
  content((9.3, -1.3), anchor: "north-west", lab(size: 8pt)[$upright(e)^(lambda t)$ 倍する])
  content((N.at(0) + 0.12, -1.18), anchor: "west", lab(size: 8pt, al: left)[固有値は\ 角振動数の2乗])
  content((9.6, -3.35), anchor: "south-east", lab(size: 8pt)[たくさん並べる])
  content((12.4, -3.3), anchor: "west", lab(size: 8pt)[外からゆさぶる])
  // 札
  content((V.at(0), 1.32), box(fill: c.green-l, inset: (x: 5pt, y: 3pt), radius: 2pt, lab(size: 8pt, fill: c.green)[対称な行列なら、軸は必ず直角にそろえられる]))
  line((V.at(0), 1.1), (V.at(0), hh), stroke: (paint: c.green, thickness: 0.6pt, dash: "dotted"))
  if route {
    let tag(p, n) = {
      circle(p, radius: 0.2, fill: c.purple, stroke: none)
      content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
    }
    tag((4.05, -0.4), 1)
    tag((9.0, -0.4), 1)
    tag((2.95, 1.32), 2)
    tag((4.9, -1.35), 3)
    tag((8.4, -1.2), 3)
    tag((11.45, -1.18), 4)
    tag((10.5, -3.5), 5)
    tag((11.8, -3.5), 5)
  }
})
#let figmap = map-draw(route: false)
#let figmap2 = map-draw(route: true)

// ── 第1章 ─────────────────────────────────────────────
// 図1.1：A = (2 1; 1 2)。長さ1の16本の矢印を動かす。(1, 1) と (1, −1) の2本の直線の上だけが残る
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.84
  let panel(ox, f, moved, ttl) = {
    let P(x, y) = (ox + s * x, s * y)
    let L = if moved { 2.55 } else { 1.25 }
    let L2 = if moved { 1.25 } else { 1.25 }
    line(P(-L, -L), P(L, L), stroke: (paint: c.green, thickness: 0.7pt, dash: "dashed"))
    line(P(-L2, L2), P(L2, -L2), stroke: (paint: c.green, thickness: 0.7pt, dash: "dashed"))
    line(..range(97).map(k => { let t = 2 * calc.pi * k / 96; P(..f(calc.cos(t), calc.sin(t))) }), stroke: (paint: if moved { c.blue } else { c.sub }, thickness: 0.8pt))
    for k in range(16) {
      let t = 2 * calc.pi * k / 16
      let q = f(calc.cos(t), calc.sin(t))
      let on1 = k == 2 or k == 10
      let on2 = k == 6 or k == 14
      let col = if on1 { c.red } else if on2 { c.purple } else if k == 0 { c.ink } else if moved { c.blue.lighten(35%) } else { c.sub.lighten(35%) }
      arr(P(0, 0), P(..q), color: col, w: if on1 or on2 or k == 0 { 1.3pt } else { 0.7pt }, s: if on1 or on2 or k == 0 { 0.5 } else { 0.35 })
    }
    content((ox, -2.3), anchor: "north", lab(size: 8.5pt)[#ttl])
  }
  panel(0, (x, y) => (x, y), false, [動かす前（長さ1の16本）])
  panel(6.4, (x, y) => (2 * x + y, x + 2 * y), true, [動かしたあと])
  content((s * 1.05, -0.02), anchor: "west", box(fill: white, inset: 1pt, lab(size: 8pt)[$(1, 0)$]))
  content((6.4 + s * 2.08, s * 1.0), anchor: "west", box(fill: white, inset: 1pt, lab(size: 8pt)[$(2, 1)$]))
  content((6.4 + s * 2.32, s * 1.98), anchor: "west", lab(size: 8pt, fill: c.red)[3倍])
  content((6.4 - s * 1.0, s * 0.72), anchor: "east", lab(size: 8pt, fill: c.purple)[そのまま])
  arr((2.0, 0.25), (3.7, 0.25), color: c.sub, w: 0.9pt)
  content((2.85, 0.42), anchor: "south", lab(size: 9pt)[#math.equation(math.mat((2, 1), (1, 2)))])
  content((2.85, 0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[をかける])
})

// 図1.3：(1, 0) を、赤の向き (1/2, 1/2) と紫の向き (1/2, −1/2) に分ける。A をかけると、赤だけが3倍になる
#let fig13 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.25
  let panel(ox, k, imax, col, ttl) = {
    let P(a, b) = (ox + s * (a * k * 0.5 + b * 0.5), s * (a * k * 0.5 - b * 0.5))
    // ます目（赤の向きに a、紫の向きに b）
    let a0 = if k == 1 { -1 } else { 0 }
    for a in range(a0, imax + 1) {
      line(P(a, -1), P(a, 2), stroke: (paint: c.line, thickness: 0.6pt))
    }
    for b in range(-1, 3) {
      line(P(a0, b), P(imax, b), stroke: (paint: c.line, thickness: 0.6pt))
    }
    line(P(0, 0), P(1, 0), P(1, 1), P(0, 1), close: true, fill: col, stroke: (paint: c.sub, thickness: 0.6pt))
    arr(P(0, 0), P(1, 0), color: c.red, w: 1.4pt)
    arr(P(0, 0), P(0, 1), color: c.purple, w: 1.4pt)
    arr(P(0, 0), P(1, 1), color: c.ink, w: 1.2pt)
    content((ox + s * 0.4, -s * 1.62), anchor: "north", lab(size: 8.5pt)[#ttl])
    circle(P(0, 0), radius: 0.05, fill: c.ink, stroke: none)
  }
  panel(0, 1, 2, c.gray-l, [動かす前])
  panel(5.6, 3, 1, c.blue-l, [動かしたあと])
  content((s * 1.04, 0), anchor: "west", box(fill: white, inset: 1pt, lab(size: 8pt)[$(1, 0)$]))
  content((s * 0.22, s * 0.42), anchor: "south-east", box(fill: white, inset: 0.5pt, lab(size: 8pt, fill: c.red)[赤の分]))
  content((s * 0.2, -s * 0.42), anchor: "north-east", box(fill: white, inset: 0.5pt, lab(size: 8pt, fill: c.purple)[紫の分]))
  content((5.6 + s * 2.05, s * 1.0), anchor: "west", box(fill: white, inset: 1pt, lab(size: 8pt)[$(2, 1)$]))
  content((5.6 + s * 0.68, s * 0.92), anchor: "south-east", box(fill: white, inset: 0.5pt, lab(size: 8pt, fill: c.red)[3倍]))
  content((5.6 + s * 0.2, -s * 0.42), anchor: "north-east", box(fill: white, inset: 0.5pt, lab(size: 8pt, fill: c.purple)[そのまま]))
  arr((2.95, 0), (3.95, 0), color: c.sub, w: 0.9pt)
})

// 図1.4：左は (1 1; 0 2)。残る直線は2本で、45° しか開いていない。右は横ずらし (1 1; 0 1)。残る直線は1本だけ
#let fig14 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.15
  let panel(ox, g, two, ttl) = {
    let P(x, y) = (ox + s * x, s * y)
    line(P(-0.75, 0), P(2.55, 0), stroke: (paint: c.green, thickness: 0.8pt, dash: "dashed"))
    if two { line(P(-0.5, -0.5), P(2.3, 2.3), stroke: (paint: c.green, thickness: 0.8pt, dash: "dashed")) }
    line(P(0, 0), P(1, 0), P(1 + g.at(0), g.at(1)), P(..g), close: true, fill: c.blue.transparentize(88%), stroke: (paint: c.blue, thickness: 0.8pt))
    rect(P(0, 0), P(1, 1), fill: none, stroke: (paint: c.sub, thickness: 0.7pt, dash: "dotted"))
    arr(P(0, 0), P(0, 1), color: c.sub, w: 1.1pt)
    arr(P(0, 0), P(..g), color: c.blue, w: 1.1pt)
    arr(P(0, 0), P(1, 0), color: c.green, w: 1.5pt)
    content((ox + s * 0.9, -0.78), anchor: "north", lab(size: 8.5pt)[#ttl])
  }
  panel(0, (1, 2), true, [残る直線は2本。直角ではない])
  panel(6.4, (1, 1), false, [残る直線は1本だけ])
  arr((0, 0), (s, s), color: c.green, w: 1.5pt)
  arc((0, 0), start: 0deg, stop: 45deg, radius: 0.42, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((0.52, 0.2), anchor: "west", box(fill: white, inset: 0.5pt, lab(size: 8pt)[$45 degree$]))
  for (ox, y1) in ((0, 2), (6.4, 1)) {
    content((ox - 0.08, s * 0.9), anchor: "east", lab(size: 8pt, fill: c.sub)[$(0, 1)$])
    content((ox + s * 0.95, -0.08), anchor: "north", box(fill: white, inset: 0.5pt, lab(size: 8pt, fill: c.green)[$(1, 0)$]))
    content((ox + s * 0.95, s * y1 + 0.06), anchor: "south-east", lab(size: 8pt, fill: c.blue)[$(1, #y1)$])
  }
  content((2.3 * s + 0.02, 2.3 * s - 0.15), anchor: "north-west", lab(size: 8pt, fill: c.green)[2倍になる直線])
  content((2.55 * s, 0.08), anchor: "south-east", lab(size: 8pt, fill: c.green)[1倍])
  content((6.4 + 2.55 * s, 0.08), anchor: "south-east", lab(size: 8pt, fill: c.green)[1倍])
})

// ── 第2章 ─────────────────────────────────────────────
// 図2.1：3本の同じばねと2つのおもり。1だけをずらしたとき2が受ける力と、2だけをずらしたとき1が受ける力
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let W = 9.0
  let r = 0.26
  let row(y, d1, d2, ttl) = {
    for (x, sg) in ((0, -1), (W, 1)) {
      line((x, y - 0.42), (x, y + 0.42), stroke: (paint: c.sub, thickness: 1.5pt))
    }
    let (a, b) = (3 + d1, 6 + d2)
    for x0 in (3, 6) { line((x0, y - 0.5), (x0, y + 0.62), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted")) }
    spring((0, y), (a - r, y))
    spring((a + r, y), (b - r, y))
    spring((b + r, y), (W, y))
    circle((a, y), radius: r, fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.9pt))
    circle((b, y), radius: r, fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.9pt))
    content((a, y), lab(size: 8pt, fill: c.blue)[1])
    content((b, y), lab(size: 8pt, fill: c.orange)[2])
    content((W + 0.25, y), anchor: "west", lab(size: 8pt, al: left)[#ttl])
  }
  row(0, 0.7, 0, [1だけを\ ずらす])
  row(-1.75, 0, 0.7, [2だけを\ ずらす])
  // ずれ（灰）と力（黒）
  for (x, y, col) in ((3, 0, c.blue), (6, -1.75, c.orange)) {
    arr((x, y + 0.5), (x + 0.7, y + 0.5), color: col, w: 1pt)
    content((x + 0.35, y + 0.56), anchor: "south", lab(size: 8pt, fill: col)[1 cm])
  }
  arr((6, 0.45), (7.0, 0.45), color: c.ink, w: 1.8pt)
  content((7.1, 0.45), anchor: "west", lab(size: 8pt)[1 N])
  arr((3, -1.3), (4.0, -1.3), color: c.ink, w: 1.8pt)
  content((4.1, -1.3), anchor: "west", lab(size: 8pt)[1 N])
})

// 図2.3：なめらかな輪に通した3つのおもりの、3つの固有ベクトル。(1, 1, 1) は固有値0、(1, −1, 0) と (1, 1, −2) は固有値3
#let fig23 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.0
  let th = (90, 210, 330)
  let ring(ox, comps, col, ttl) = {
    let P(r, a) = (ox + r * calc.cos(a * 1deg), r * calc.sin(a * 1deg))
    circle((ox, 0), radius: R, stroke: (paint: c.line, thickness: 0.8pt))
    for k in range(3) {
      let a0 = th.at(k) + 13
      let a1 = th.at(k) + 120 - 13
      let n = 9
      let pts = (P(R, a0),)
      for j in range(n) {
        pts.push(P(R + if calc.rem(j, 2) == 0 { 0.08 } else { -0.08 }, a0 + (a1 - a0) * (j + 0.5) / n))
      }
      pts.push(P(R, a1))
      line(..pts, stroke: (paint: c.ink, thickness: 0.6pt))
    }
    for k in range(3) {
      circle(P(R, th.at(k)), radius: 0.17, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.8pt))
      content(P(R - 0.4, th.at(k)), lab(size: 8pt)[#(k + 1)])
      let u = comps.at(k)
      if u != 0 {
        let a = th.at(k) * 1deg
        let (cx, cy) = (ox + (R + 0.36) * calc.cos(a), (R + 0.36) * calc.sin(a))
        let (tx, ty) = (-calc.sin(a), calc.cos(a))
        let L = 0.42 * u
        arr((cx - tx * L / 2, cy - ty * L / 2), (cx + tx * L / 2, cy + ty * L / 2), color: col, w: 1.4pt)
      }
    }
    content((ox, -R - 0.42), anchor: "north", labm(ttl))
  }
  ring(0, (1, 1, 1), c.red, [$(1, 1, 1)$\ 固有値 0])
  ring(4.1, (1, -1, 0), c.purple, [$(1, -1, 0)$\ 固有値 3])
  ring(8.2, (1, 1, -2), c.purple, [$(1, 1, -2)$\ 固有値 3])
})

// 図2.4：平面を 50° だけ回す。往復の動きは別の向きになるが、円を回る動きは同じ円のまま、出発点だけが動く
#let fig24 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let r = 1.0
  let th = 50
  let pt(ox, a) = (ox + r * calc.cos(a * 1deg), r * calc.sin(a * 1deg))
  let axes(ox) = {
    line((ox - 1.3, 0), (ox + 1.3, 0), stroke: (paint: c.line, thickness: 0.5pt))
    line((ox, -1.3), (ox, 1.3), stroke: (paint: c.line, thickness: 0.5pt))
  }
  axes(0)
  line(pt(0, 180), pt(0, 0), stroke: (paint: c.sub, thickness: 1.5pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.4))
  line(pt(0, 180 + th), pt(0, th), stroke: (paint: c.blue, thickness: 1.5pt), mark: (start: "stealth", end: "stealth", fill: c.blue, scale: 0.4))
  arc((0, 0), start: 0deg, stop: th * 1deg, radius: 0.5, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt), mark: (end: "stealth", fill: c.ink, scale: 0.4))
  content((0.72 * calc.cos(25deg), 0.72 * calc.sin(25deg)), lab(size: 8pt)[$theta$])
  content((0, -1.45), anchor: "north", labm[往復の動き\ 別の向きになる])
  let circ(ox, ccw, ttl) = {
    axes(ox)
    circle((ox, 0), radius: r, stroke: (paint: c.blue, thickness: 1.2pt))
    if ccw {
      arc((ox, 0), start: 130deg, stop: 165deg, radius: r, anchor: "origin", stroke: (paint: c.blue, thickness: 1.2pt), mark: (end: "stealth", fill: c.blue, scale: 0.6))
    } else {
      arc((ox, 0), start: 165deg, stop: 130deg, radius: r, anchor: "origin", stroke: (paint: c.blue, thickness: 1.2pt), mark: (end: "stealth", fill: c.blue, scale: 0.6))
    }
    arc((ox, 0), start: 4deg, stop: (th - 5) * 1deg, radius: r + 0.17, anchor: "origin", stroke: (paint: c.ink, thickness: 0.8pt), mark: (end: "stealth", fill: c.ink, scale: 0.45))
    circle(pt(ox, 0), radius: 0.09, fill: c.sub, stroke: none)
    circle(pt(ox, th), radius: 0.09, fill: c.blue, stroke: none)
    content((ox, -1.45), anchor: "north", labm(ttl))
  }
  circ(4.2, true, [反時計回り\ 同じ円。出発点が先へ進む])
  circ(8.8, false, [時計回り\ 同じ円。出発点が後ろへ戻る])
})

// ── 第3章 ─────────────────────────────────────────────
// 図3.1：ポテンシャルエネルギーの等高線。軸は3つとも (1, 1) と (1, −1) の向き。p = (x1 + x2)/√2、q = (x1 − x2)/√2 として
// 左：p² + 3q²（2x1² − 2x1x2 + 2x2²）、中：3p² − q²（x1² + 4x1x2 + x2²）、右：2q²（(x1 − x2)²）
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.0
  let B = 1.6
  let st = (paint: c.blue, thickness: 0.9pt)
  let frame(ox, ttl) = {
    rect((ox - s * B, -s * B), (ox + s * B, s * B), stroke: (paint: c.line, thickness: 0.6pt))
    line((ox - s * B, 0), (ox + s * B, 0), stroke: (paint: c.line, thickness: 0.5pt))
    line((ox, -s * B), (ox, s * B), stroke: (paint: c.line, thickness: 0.5pt))
    content((ox + s * B + 0.05, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x_1$])
    content((ox, s * B + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[$x_2$])
    content((ox, -s * B - 0.15), anchor: "north", labm(ttl))
  }
  let P(ox, p, q) = (ox + s * (p + q) / r2, s * (p - q) / r2)
  // 枠の中に入っている部分だけをつないで描く
  let clipped(ox, f, u0, u1, n, stl) = {
    let seg = ()
    for i in range(n + 1) {
      let (p, q) = f(u0 + (u1 - u0) * i / n)
      if calc.abs(p + q) / r2 <= B and calc.abs(p - q) / r2 <= B { seg.push(P(ox, p, q)) } else {
        if seg.len() > 1 { line(..seg, stroke: stl) }
        seg = ()
      }
    }
    if seg.len() > 1 { line(..seg, stroke: stl) }
  }
  let ball(ox, p, q, col) = circle(P(ox, p, q), radius: 0.075, fill: col, stroke: none)
  let push(ox, p, q, dp, dq, col) = arr(P(ox, p, q), P(ox, p + dp, q + dq), color: col, w: 1.5pt)
  // 左：お椀
  frame(0, [お椀の形\ どちらへずれても戻る])
  for u in (0.35, 1.2, 2.6) {
    clipped(0, t => (calc.sqrt(u) * calc.cos(t), calc.sqrt(u / 3) * calc.sin(t)), 0, 2 * calc.pi, 160, st)
  }
  for sg in (1, -1) {
    ball(0, sg * 1.3, 0, c.red); push(0, sg * 1.3, 0, -sg * 0.45, 0, c.red)
    ball(0, 0, sg * 1.3, c.purple); push(0, 0, sg * 1.3, 0, -sg * 0.85, c.purple)
  }
  // 中：鞍
  let ox = 4.4
  frame(ox, [鞍の形\ 紫の向きへ逃げていく])
  for sg in (1, -1) {
    clipped(ox, t => (t, sg * calc.sqrt(3) * t), -1.4, 1.4, 60, (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
    for u in (0.45, 2.0) {
      clipped(ox, t => (sg * calc.sqrt(u / 3) * calc.cosh(t), calc.sqrt(u) * calc.sinh(t)), -2.2, 2.2, 200, st)
    }
    for u in (0.35, 1.2) {
      clipped(ox, t => (calc.sqrt(u / 3) * calc.sinh(t), sg * calc.sqrt(u) * calc.cosh(t)), -2.2, 2.2, 200, (paint: c.blue, thickness: 0.9pt, dash: "dotted"))
    }
    ball(ox, sg * 1.3, 0, c.red); push(ox, sg * 1.3, 0, -sg * 0.85, 0, c.red)
    ball(ox, 0, sg * 0.8, c.purple); push(ox, 0, sg * 0.8, 0, sg * 0.5, c.purple)
  }
  // 右：谷
  let ox2 = 8.8
  frame(ox2, [谷の形\ 赤の向きには力が0])
  for u in (0.25, 1.0, 2.4) {
    for sg in (1, -1) {
      clipped(ox2, t => (t, sg * calc.sqrt(u / 2)), -2.3, 2.3, 200, st)
    }
  }
  clipped(ox2, t => (t, 0), -2.3, 2.3, 200, (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  for sg in (1, -1) {
    ball(ox2, sg * 1.3, 0, c.red)
    ball(ox2, 0, sg * 1.3, c.purple); push(ox2, 0, sg * 1.3, 0, -sg * 0.75, c.purple)
  }
})

// 図3.2：お湯 80℃ と水 20℃。T = 50 ± 30 e^(−0.1 t)（t は分）。平均（赤の破線）は動かず、差（紫）だけが縮む
#let F32(t) = 30 * calc.exp(-0.1 * t)
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.2, 0.042)
  xy-axes(x1: 42, y1: 88, sx: sx, sy: sy, xt: (10, 20, 30, 40), yt: (20, 50, 80), xl: [時間（分）], yl: [温度（℃）])
  line((0, 50 * sy), (42 * sx, 50 * sy), stroke: (paint: c.red, thickness: 1pt, dash: "dashed"))
  content((42 * sx + 0.1, 50 * sy), anchor: "west", lab(size: 8pt, fill: c.red)[平均 50℃])
  for t in (0, 5, 10, 20) {
    let X = if t == 0 { 0.02 } else { t * sx }
    if t > 0 {
      line((X, (50 - F32(t)) * sy), (X, (50 + F32(t)) * sy), stroke: (paint: c.purple, thickness: 1pt), mark: (start: "stealth", end: "stealth", fill: c.purple, scale: 0.4))
    }
  }
  content((5 * sx + 0.1, 58 * sy), anchor: "west", box(fill: white, inset: 1pt, lab(size: 8pt, fill: c.purple)[差]))
  fplot(t => 50 + F32(t), 0, 42, sx: sx, sy: sy, stroke: (paint: c.orange, thickness: 1.4pt))
  fplot(t => 50 - F32(t), 0, 42, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.4pt))
  content((3 * sx, 75 * sy), anchor: "south-west", lab(size: 8.5pt, fill: c.orange)[お湯])
  content((3 * sx, 25.5 * sy), anchor: "north-west", lab(size: 8.5pt, fill: c.blue)[水])
  content((20 * sx + 0.08, 56 * sy), anchor: "south-west", lab(size: 8pt, fill: c.orange)[約 54℃])
  content((20 * sx + 0.08, 44 * sy), anchor: "north-west", lab(size: 8pt, fill: c.blue)[約 46℃])
})

// 図3.3：固有値の実部（負・0・正）と虚部（0・0でない）。e^(αt) と e^(αt) cos βt（α = −0.35、0、0.16。β = 3）
#let fig33 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (w, h) = (3.1, 1.0)
  let T = 8
  let col = ((-0.35, [実部が負]), (0, [実部が0]), (0.16, [実部が正]))
  let names = (([消えていく], [変わらない], [育っていく]), ([揺れながら消える], [揺れ続ける], [揺れながら育つ]))
  for i in range(3) {
    let ox = i * (w + 0.75)
    let (al, ttl) = col.at(i)
    let am = calc.max(1, calc.exp(al * T))
    let sy = 0.85 * h / am
    content((ox + w / 2, h + 0.3), anchor: "south", text(size: 8.5pt, weight: "bold", ttl))
    for j in range(2) {
      let oy = -j * 2.45
      line((ox, oy), (ox + w + 0.15, oy), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.35))
      line((ox, oy - if j == 0 { 0.1 } else { h }), (ox, oy + h), stroke: (paint: c.sub, thickness: 0.5pt))
      if j == 1 {
        for sg in (1, -1) {
          curve(t => (ox + t / T * w, oy + sg * calc.exp(al * t) * sy), 0, T, n: 60, stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
        }
        curve(t => (ox + t / T * w, oy + calc.exp(al * t) * calc.cos(3 * t) * sy), 0, T, n: 200, stroke: (paint: c.blue, thickness: 1.1pt))
      } else {
        curve(t => (ox + t / T * w, oy + calc.exp(al * t) * sy), 0, T, n: 60, stroke: (paint: c.blue, thickness: 1.1pt))
      }
      content((ox + w / 2, oy - if j == 0 { 0.2 } else { h + 0.05 }), anchor: "north", lab(size: 8.5pt)[#names.at(j).at(i)])
    }
  }
  content((-0.2, h / 2), anchor: "east", lab(size: 8.5pt)[*虚部が0*])
  content((-0.2, -2.45), anchor: "east", labm[*虚部が*\ *0でない*])
})

// ── 第4章 ─────────────────────────────────────────────
// 図4.1：ばねでつないだ2つの振り子の、2つの基準振動
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let L = 2.0
  let panel(ox, a1, a2, col, ttl) = {
    line((ox - 0.1, 0), (ox + 3.1, 0), stroke: (paint: c.sub, thickness: 1.5pt))
    let p1 = (ox + 0.7, 0)
    let p2 = (ox + 2.3, 0)
    for p in (p1, p2) { line(p, (p.at(0), -L - 0.1), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted")) }
    let b1 = (p1.at(0) + L * calc.sin(a1 * 1deg), -L * calc.cos(a1 * 1deg))
    let b2 = (p2.at(0) + L * calc.sin(a2 * 1deg), -L * calc.cos(a2 * 1deg))
    line(p1, b1, stroke: (paint: c.ink, thickness: 0.8pt))
    line(p2, b2, stroke: (paint: c.ink, thickness: 0.8pt))
    spring((b1.at(0) + 0.18, b1.at(1)), (b2.at(0) - 0.18, b2.at(1)))
    circle(b1, radius: 0.18, fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.9pt))
    circle(b2, radius: 0.18, fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.9pt))
    content(b1, lab(size: 8pt, fill: c.blue)[1])
    content(b2, lab(size: 8pt, fill: c.orange)[2])
    let sg(v) = if v > 0 { 1 } else { -1 }
    for (b, a) in ((b1, a1), (b2, a2)) {
      arr((b.at(0) - 0.25 * sg(a), b.at(1) - 0.36), (b.at(0) + 0.3 * sg(a), b.at(1) - 0.36), color: col, w: 1.4pt)
    }
    content((ox + 1.5, -L - 0.6), anchor: "north", labm(ttl))
  }
  panel(0, 11, 11, c.red, [同じ向き $(1, 1)$\ ばねは伸びない。周期 2.00 s])
  panel(5.6, -11, 11, c.purple, [逆向き $(1, -1)$\ ばねが余分に引きもどす。周期 1.92 s])
})

// 図4.3：振り子1だけを 4 cm 引いてはなす。x1 = 2cos ω1t + 2cos ω2t、x2 = 2cos ω1t − 2cos ω2t（周期 2.00 s と 1.92 s）
// 下の段：全体を1としたエネルギー。振り子ごと（ばねの分を除く）は行き来し、基準振動ごと（赤・紫）は変わらない
#let w1 = 2 * calc.pi / 2.00
#let w2 = 2 * calc.pi / 1.92
#let fig43 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.215
  let T = 48
  let ax(y0, h0, h1, last) = {
    line((0, y0), (T * sx + 0.35, y0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((0, y0 - h0), (0, y0 + h1), stroke: (paint: c.sub, thickness: 0.5pt))
    for t in (12, 24, 36, 48) {
      line((t * sx, y0 - 0.06), (t * sx, y0 + 0.06), stroke: (paint: c.sub, thickness: 0.5pt))
      if last { content((t * sx, y0 - 0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$#t$]) }
    }
    if last { content((T * sx + 0.42, y0), anchor: "west", lab(size: 8pt, fill: c.sub)[時間（s）]) }
  }
  // はなしてから 24 s（ゆれが移りきるとき）
  line((24 * sx, 0.95), (24 * sx, -4.55), stroke: (paint: c.green, thickness: 0.8pt, dash: "dashed"))
  let sy = 0.17
  let d = (w2 - w1) / 2
  let row(y0, f, env, col, name) = {
    ax(y0, 0.75, 0.75, false)
    for sg in (1, -1) {
      curve(t => (t * sx, y0 + sg * env(t) * sy), 0, T, n: 160, stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
    }
    curve(t => (t * sx, y0 + f(t) * sy), 0, T, n: 900, stroke: (paint: col, thickness: 0.8pt))
    content((-0.15, y0), anchor: "east", lab(size: 8.5pt, fill: col)[#name])
  }
  row(0, t => 2 * calc.cos(w1 * t) + 2 * calc.cos(w2 * t), t => 4 * calc.abs(calc.cos(d * t)), c.blue, [振り子1\ のずれ])
  row(-1.85, t => 2 * calc.cos(w1 * t) - 2 * calc.cos(w2 * t), t => 4 * calc.abs(calc.sin(d * t)), c.orange, [振り子2\ のずれ])
  // エネルギー
  let y0 = -4.55
  let h = 1.45
  let Et = 4 * w1 * w1 + 4 * w2 * w2
  let en(t, s) = {
    let x = 2 * calc.cos(w1 * t) + s * 2 * calc.cos(w2 * t)
    let v = -2 * w1 * calc.sin(w1 * t) - s * 2 * w2 * calc.sin(w2 * t)
    (0.5 * v * v + 0.5 * w1 * w1 * x * x) / Et
  }
  ax(y0, 0.1, h + 0.2, true)
  curve(t => (t * sx, y0 + en(t, 1) * h), 0, T, n: 700, stroke: (paint: c.blue, thickness: 0.9pt))
  curve(t => (t * sx, y0 + en(t, -1) * h), 0, T, n: 700, stroke: (paint: c.orange, thickness: 0.9pt))
  let (e1, e2) = (4 * w1 * w1 / Et, 4 * w2 * w2 / Et)
  line((0, y0 + e1 * h), (T * sx, y0 + e1 * h), stroke: (paint: c.red, thickness: 1.2pt, dash: "dashed"))
  line((0, y0 + e2 * h), (T * sx, y0 + e2 * h), stroke: (paint: c.purple, thickness: 1.2pt, dash: "dashed"))
  content((T * sx + 0.12, y0 + e2 * h + 0.02), anchor: "south-west", lab(size: 8pt, fill: c.purple)[$(1, -1)$ の分])
  content((T * sx + 0.12, y0 + e1 * h - 0.02), anchor: "north-west", lab(size: 8pt, fill: c.red)[$(1, 1)$ の分])
  content((-0.15, y0 + h / 2), anchor: "east", lab(size: 8.5pt)[エネルギー])
  content((0.6 * sx, y0 + h * 1.03), anchor: "south-west", lab(size: 8pt, fill: c.blue)[振り子1])
  content((24 * sx, y0 + h + 0.02), anchor: "south", box(fill: white, inset: 1pt, lab(size: 8pt, fill: c.orange)[振り子2]))
  content((24 * sx, 0.97), anchor: "south", lab(size: 8pt, fill: c.green)[24 s でそっくり移る])
})

// 図4.4：質量が1対2の2つの原子。上：そろって動く。下：逆向きに 2 対 1 で動き、重心（×）は動かない
#let fig44 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (ra, rb) = (0.3, 0.42)
  let (a, b) = (0.9, 3.9)
  let row(y, d1, d2, col, ttl) = {
    spring((a + ra, y), (b - rb, y), h: 0.13)
    circle((a, y), radius: ra, fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.9pt))
    circle((b, y), radius: rb, fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.9pt))
    content((a, y), lab(size: 8pt, fill: c.blue)[$m$])
    content((b, y), lab(size: 8pt, fill: c.orange)[$2 m$])
    arr((a - d1 / 2, y + 0.6), (a + d1 / 2, y + 0.6), color: col, w: 1.5pt)
    arr((b - d2 / 2, y + 0.6), (b + d2 / 2, y + 0.6), color: col, w: 1.5pt)
    content((4.9, y), anchor: "west", lab(size: 8.5pt, al: left)[#ttl])
  }
  row(0, 0.6, 0.6, c.red, [$(1, 1)$：そろって動く。\ ばねは伸びず、戻す力がない])
  row(-1.65, 1.1, -0.55, c.purple, [$(2, -1)$：逆向きに動く。\ 軽いほうが2倍大きく動く])
  let xg = a + (b - a) * 2 / 3
  for y in (-1.65,) {
    line((xg - 0.09, y - 0.42), (xg + 0.09, y - 0.24), stroke: (paint: c.ink, thickness: 0.9pt))
    line((xg - 0.09, y - 0.24), (xg + 0.09, y - 0.42), stroke: (paint: c.ink, thickness: 0.9pt))
    content((xg, y - 0.56), anchor: "north", lab(size: 8pt)[重心（動かない）])
  }
})

// ── 第5章 ─────────────────────────────────────────────
// 図5.1：両端を壁につないだ5つのおもりの基準振動 j = 1〜5。ずれを縦に描く。破線は sin(nθ)、θ = 30° × j
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let N = 5
  let sx = 1.0
  let sy = 0.36
  let gap = 1.02
  content(((N + 1) * sx + 1.15, 0.5), anchor: "south", labm(size: 8pt, fill: c.sub)[となりへ\ 進む角 $theta$])
  content(((N + 1) * sx + 3.3, 0.5), anchor: "south", labm(size: 8pt, fill: c.sub)[角振動数\ （$sqrt(k \/ m)$ の何倍か）])
  for j in range(1, N + 1) {
    let y0 = -(j - 1) * gap
    let th = j * calc.pi / (N + 1)
    line((0, y0), ((N + 1) * sx, y0), stroke: (paint: c.line, thickness: 0.6pt))
    for e in (0, N + 1) {
      line((e * sx, y0 - 0.3), (e * sx, y0 + 0.3), stroke: (paint: c.sub, thickness: 1.6pt))
    }
    curve(u => (u * sx, y0 + calc.sin(u * th) * sy), 0, N + 1, n: 120, stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
    for n in range(1, N + 1) {
      let v = calc.sin(n * th)
      line((n * sx, y0), (n * sx, y0 + v * sy), stroke: (paint: c.blue, thickness: 0.9pt))
      circle((n * sx, y0 + v * sy), radius: 0.1, fill: c.blue, stroke: none)
    }
    content(((N + 1) * sx + 1.15, y0), lab(size: 8.5pt)[$#(30 * j) degree$])
    content(((N + 1) * sx + 3.3, y0), lab(size: 8.5pt)[#("0.52", "1.00", "1.41", "1.73", "1.93").at(j - 1)])
  }
})

// 図5.2：分散関係 ω = 2√(k/m) sin(θ/2)。黒い点は図5.1の5つの基準振動。破線は θ が小さいときの直線
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.045   // 1° を 0.045 cm
  let sy = 1.35
  let f(d) = 2 * calc.sin(d / 2 * 1deg)
  xy-axes(x1: 188, y1: 2.05, sx: sx, sy: sy, xt: (), yt: (1, 2), xl: [$theta$], yl: [$omega \/ sqrt(k \/ m)$])
  let wl = ([$12 a$], [$6 a$], [$4 a$], [$3 a$], [$2.4 a$], [$2 a$])
  for j in range(1, 7) {
    line((30 * j * sx, -0.06), (30 * j * sx, 0.06), stroke: (paint: c.sub, thickness: 0.5pt))
    content((30 * j * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$#(30 * j) degree$])
    content((30 * j * sx, -0.55), anchor: "north", lab(size: 8pt)[#wl.at(j - 1)])
  }
  content((-0.2, -0.55), anchor: "north-east", lab(size: 8pt)[波長])
  line((0, 0), (112 * sx, 112 * calc.pi / 180 * sy), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"))
  line((0, 2 * sy), (180 * sx, 2 * sy), stroke: (paint: c.line, thickness: 0.6pt, dash: "dotted"))
  fplot(f, 0, 180, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.4pt))
  for j in range(1, 6) { circle((30 * j * sx, f(30 * j) * sy), radius: 0.08, fill: c.ink, stroke: none) }
  content((0.2, 1.52 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[波長が長いと、ほぼ直線])
  content((183 * sx, 1.93 * sy), anchor: "north-west", lab(size: 8pt, fill: c.blue, al: left)[いちばん細かい形で\ 頭打ち])
})

// 図5.3：2つのおもりの、おもり1だけを押したときの振幅（k/m = 1、F0/k = 1、抵抗 γ = 0.1）
#let amp53(w, s) = {
  let g = 0.1
  let (d1r, d2r, di) = (1 - w * w, 3 - w * w, -g * w)
  let n1 = d1r * d1r + di * di
  let n2 = d2r * d2r + di * di
  let re = 0.5 * (d1r / n1 + s * d2r / n2)
  let im = 0.5 * (-di / n1 - s * di / n2)
  calc.sqrt(re * re + im * im)
}
#let fig53 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (4.0, 0.62)
  xy-axes(x1: 2.3, y1: 5.3, sx: sx, sy: sy, xt: (), yt: (1, 5), xl: [$omega \/ sqrt(k \/ m)$], yl: [振れ幅（$F_0 \/ k$ の何倍か）])
  for (w, name, col) in ((1.0, [1], c.red), (r2, [1.41], c.green), (calc.sqrt(3), [1.73], c.purple)) {
    line((w * sx, 0), (w * sx, 5.35 * sy), stroke: (paint: col, thickness: 0.8pt, dash: "dashed"))
    content((w * sx, -0.14), anchor: "north", lab(size: 8pt, fill: col)[#name])
  }
  fplot(w => amp53(w, 1), 0, 2.3, sx: sx, sy: sy, n: 700, stroke: (paint: c.blue, thickness: 1.3pt))
  fplot(w => amp53(w, -1), 0, 2.3, sx: sx, sy: sy, n: 700, stroke: (paint: c.orange, thickness: 1.3pt, dash: "dashed"))
  content((1.0 * sx, 5.4 * sy), anchor: "south", lab(size: 8pt, fill: c.red)[$(1, 1)$ の形])
  content((calc.sqrt(3) * sx, 5.4 * sy), anchor: "south", lab(size: 8pt, fill: c.purple)[$(1, -1)$ の形])
  content((r2 * sx, 3.3 * sy), box(fill: white, inset: 1.5pt, labm(size: 8pt, fill: c.green)[おもり1が\ 止まる]))
  line((2.02 * sx, 4.5 * sy), (2.14 * sx, 4.5 * sy), stroke: (paint: c.blue, thickness: 1.3pt))
  content((2.17 * sx, 4.5 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[おもり1（押されている）])
  line((2.02 * sx, 3.75 * sy), (2.14 * sx, 3.75 * sy), stroke: (paint: c.orange, thickness: 1.3pt, dash: "dashed"))
  content((2.17 * sx, 3.75 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[おもり2])
})

// 図1.2　2通りの根と、対応する矢印。灰色を太く描き、重なりを残す。
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for (x, sign, scale, col) in ((0, -1, 1, c.purple), (6.9, 1, 3, c.red)) {
    let p(t) = (x + 0.75 * t, sign * (t - 1.5) * 0.75)
    line(p(-0.3), p(3.35), stroke: (paint: col, dash: "dashed"))
    arr(p(0), p(1), color: c.sub, w: 3.2pt, s: 0.42)
    arr(p(0), p(scale), color: c.blue, w: 1pt)
    content((x + 4.4, 0.42), lab(fill: col)[$2-lambda = #(-sign)$])
    content((x + 4.4, -0.27), lab(fill: col)[$lambda = #scale$])
    content((x + 1.125, -1.78), lab(fill: col)[$(1,#sign)$ の向き])
  }
})

// 図2.2　横の矢印と縦の矢印のどちらに行列をかけるか。
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for (x, a, b, u, v, label) in ((0, 2, 1, 0, 1, [横を変換]), (6.6, 1, 2, 1, 0, [縦を変換])) {
    let p(i,j) = (x + 0.95*i, 0.95*j)
    line(p(u,v), p(a,b), stroke: (paint: c.green, dash: "dashed"))
    arr(p(0,0), p(u,v), color: c.ink)
    arr(p(0,0), p(1-u,1-v), color: c.sub)
    arr(p(0,0), p(a,b), color: c.blue, w: 1.3pt)
    content((x + 2.5, 1.54), anchor: "west", lab(label))
    content((x + 2.5, 0.9), anchor: "west", lab()[$(#a,#b) dot (#u,#v)$])
    content((x + 2.5, 0.3), anchor: "west", lab(fill: c.green)[内積は1])
  }
})

// 図4.2　同じ縮尺で2個の変位の和を示す。
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for (x, a, b, col, label) in ((0, 4, 0, c.blue, [初めのずれ]), (4.7, 2, 2, c.red, [同じ向き]), (9.4, 2, -2, c.purple, [逆向き])) {
    for (i, delta) in (a, b).enumerate() {
      let p = x + i * 2.22
      circle((p, 0), radius: 0.16, fill: col, stroke: none)
      if delta != 0 { arr((p, 0.34), (p + 0.36 * delta, 0.34), color: col, w: 1.3pt) }
    }
    content((x + 1.11, 0.9), lab(fill: col, label))
    content((x + 1.11, -0.56), lab(fill: col)[$(#a,#b)$])
  }
  content((3.46, 0), lab()[$=$])
  content((8.15, 0), lab()[$+$])
})
