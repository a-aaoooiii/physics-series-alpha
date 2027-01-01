// 読み物第13巻の図（CeTZ）
// 曲線はすべて式か、scipy で解いた値から描く。式と、図に書いた数は checks/check_r13.py で確かめる。
// 色の意味（章をまたいで変えない）：
//   角速度 ω と、安定な回り方＝緑、角運動量 L とこまの軸 e3＝青、変えない動かし方・変わらない量＝青
//   変えてしまう動かし方・不安定な回り方・重力＝赤、動き（ずれと速度）＝橙、エネルギーの線＝紫
// 章のファイルからは、使う図の名前だけを import する（companion.typ の部品を上書きしないように）。

#import "@preview/cetz:0.5.3"
#import "/template/common/physics.typ": c
#import "/template/common/figs.typ": arr, curve, lab, xy-axes, fplot

// 空間の点 (x, y, z) を、斜めから見た平面の点に写す（x 軸は手前の左下へ。本編第6節の図と同じ）
#let P3(v, s: 1.0) = (s * (v.at(1) - 0.5 * v.at(0)), s * (v.at(2) - 0.3 * v.at(0)))
#let add3(a, b) = (a.at(0) + b.at(0), a.at(1) + b.at(1), a.at(2) + b.at(2))
#let mul3(k, a) = (k * a.at(0), k * a.at(1), k * a.at(2))
#let dot3(a, b) = a.at(0) * b.at(0) + a.at(1) * b.at(1) + a.at(2) * b.at(2)
#let cross3(a, b) = (a.at(1) * b.at(2) - a.at(2) * b.at(1), a.at(2) * b.at(0) - a.at(0) * b.at(2), a.at(0) * b.at(1) - a.at(1) * b.at(0))

// ── 見取り図（はじめに図0.1、おわりに図0.2）─────────────────
// route: true のとき、この巻でたどった道を、章の番号つきの太い線で重ねる
#let map-draw(route: false) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let hh = 0.44
  let (x1, x2, x3) = (1.3, 5.75, 12.35)
  let (y1, y2, y3, y4) = (2.1, 0, -2.1, -3.6)
  let (w1, w2, w3) = (1.3, 1.25, 1.35)
  let node(p, w, body, col, fc) = {
    rect((p.at(0) - w, p.at(1) - hh), (p.at(0) + w, p.at(1) + hh), radius: 0.12, fill: fc, stroke: (paint: col, thickness: 1pt))
    content(p, { set par(leading: 0.45em, spacing: 0.45em); text(size: 9pt, weight: "bold", fill: col, align(center, body)) })
  }
  let st = (paint: c.sub, thickness: 0.8pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  let sb = (paint: c.blue, thickness: 1.1pt)
  let mb = (end: "stealth", fill: c.blue, scale: 0.55)
  // 矢印（始まり、終わり、対称性から出る線かどうか）
  let ways = (
    ((x1 + w1, y2), (x2 - w2, y2), false),
    ((x2 + w2, y2), (x3 - w3, y2), true),
    ((x1 + 0.5, y2 + hh), (x2 - w2, y1 - 0.1), false),
    ((x2 + w2, y1), (x3 - w3, y1), false),
    ((x2 + 0.8, y2 + hh), (x3 - w3, y1 - 0.3), true),
    ((x1 + w1, y3), (x2 - w2, y3), false),
    ((x2, y2 - hh), (x2, y3 + hh), true),
    ((x2 + w2, y3), (x3 - w3, y3), false),
    ((x3, y2 - hh), (x3, y3 + hh), false),
    ((x2 + 0.8, y3 - hh), (x3 - w3, y4), false),
  )
  if route {
    let rt = (paint: c.purple.transparentize(45%), thickness: 5pt, cap: "round")
    for (a, b, s) in ways { line(a, b, stroke: rt) }
  }
  node((x1, y2), w1, [ラグランジアン\ $L = T - U$], c.ink, c.gray-l)
  node((x2, y2), w2, [対称性], c.blue, c.blue-l)
  node((x3, y2), w3, [変わらない量], c.purple, c.purple-l)
  node((x2, y1), w2, [谷の底での\ 小さな揺れ], c.orange, c.orange-l)
  node((x3, y1), w3, [基準振動], c.orange, c.orange-l)
  node((x1, y3), w1, [物体の向き\ （3つの角）], c.green, c.green-l)
  node((x2, y3), w2, [回りにくさ\ の表], c.green, c.green-l)
  node((x3, y3), w3, [首を振るこま], c.ink, c.gray-l)
  node((x3, y4), w3, [裏返る本], c.ink, c.gray-l)
  // 矢印は、箱から少しだけ離して描く
  for (a, b, s) in ways {
    let (dx, dy) = (b.at(0) - a.at(0), b.at(1) - a.at(1))
    let n = calc.sqrt(dx * dx + dy * dy)
    let g = 0.07
    line((a.at(0) + g * dx / n, a.at(1) + g * dy / n), (b.at(0) - g * dx / n, b.at(1) - g * dy / n), stroke: if s { sb } else { st }, mark: if s { mb } else { mk })
  }
  let L(p, anchor, body, fill: c.ink) = content(p, anchor: anchor, lab(size: 8.5pt, fill: fill, body))
  L(((x1 + w1 + x2 - w2) / 2 - 0.05, y2 - 0.24), "north", [変えない\ 動かし方])
  L((2.95, 1.5), "south-east", [底を2次まで])
  L(((x2 + w2 + x3 - w3) / 2, y1 + 0.1), "south", [2つの表でほどく])
  L((8.45, 0.9), "north-west", [揺れない動き、\ 同じ角振動数の組], fill: c.blue)
  L(((x2 + w2 + x3 - w3) / 2, y2 - 0.1), "north", [ネーターの定理], fill: c.blue)
  L((x2 + 0.28, (y2 + y3) / 2), "west", [形の対称性], fill: c.blue)
  L(((x1 + w1 + x2 - w2) / 2 - 0.05, y3 - 0.24), "north", [物体の軸\ で測る])
  L((x3 - 0.28, (y2 + y3) / 2), "east", [3つが一定])
  L((9.45, y3 + 0.1), "south", [重力を受けて回る])
  L((9.0, -3.25), "north-east", [トルクなしで回る])
  if route {
    let tag(p, n) = {
      circle(p, radius: 0.2, fill: c.purple, stroke: none)
      content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
    }
    tag((3.55, 0), 1)
    tag((7.24, 0), 1)
    tag((7.67, 0), 2)
    tag((3.2, 1.24), 3)
    tag((7.6, 2.1), 3)
    tag((7.6, 0.77), 3)
    tag((3.55, -2.1), 4)
    tag((5.75, -1.05), 4)
    tag((9.6, -3.19), 5)
    tag((7.6, -2.1), 6)
    tag((12.35, -1.05), 6)
  }
})
#let figmap = map-draw(route: false)
#let figmap2 = map-draw(route: true)

// ── 第1章 ─────────────────────────────────────────────
// 図1.1：ばねでつながれた2台の台車（1 kg と 2 kg）を、同じだけずらす。ばねの長さは同じ
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let zig(x0, x1, y) = {
    let n = 13
    let pts = ((x0, y), (x0 + 0.12, y))
    for i in range(1, n) {
      let s = x0 + 0.12 + (x1 - x0 - 0.24) * i / n
      pts.push((s, y + if calc.rem(i, 2) == 1 { 0.13 } else { -0.13 }))
    }
    pts.push((x1 - 0.12, y))
    pts.push((x1, y))
    line(..pts, stroke: (paint: c.ink, thickness: 0.7pt))
  }
  let cart(x, y, w, body) = {
    rect((x - w, y - 0.22), (x + w, y + 0.24), fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.8pt), radius: 1.5pt)
    content((x, y + 0.01), lab(size: 8.5pt, body))
  }
  let row(y, xa, xb) = {
    line((-0.3, y - 0.26), (9.4, y - 0.26), stroke: (paint: c.sub, thickness: 1pt))
    zig(xa + 0.45, xb - 0.6, y)
    cart(xa, y, 0.45, [1 kg])
    cart(xb, y, 0.6, [2 kg])
    line((xa + 0.45, y + 0.5), (xb - 0.6, y + 0.5), stroke: (paint: c.sub, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
    content(((xa + xb) / 2 - 0.07, y + 0.55), anchor: "south", lab(size: 8pt, fill: c.sub)[ばねの長さは同じ])
  }
  let (xa, xb, a) = (1.2, 4.6, 2.6)
  row(1.75, xa, xb)
  row(0, xa + a, xb + a)
  for p in (xa, xb) {
    // 下の段の文字「ばねの長さは同じ」と矢印を横切らないよう、その高さだけ切る
    line((p, 1.4), (p, 0.98), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
    line((p, 0.42), (p, -0.72), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
    arr((p, -0.62), (p + a, -0.62), color: c.blue, w: 1.1pt)
  }
  content((xa + a / 2, -0.7), anchor: "north", lab(size: 8.5pt, fill: c.blue)[同じだけずらす])
  content((xb + a / 2, -0.7), anchor: "north", lab(size: 8.5pt, fill: c.blue)[同じだけずらす])
  content((-0.4, 1.75), anchor: "east", lab(size: 8.5pt)[ずらす前])
  content((-0.4, 0), anchor: "east", lab(size: 8.5pt)[ずらしたあと])
})

// 図1.2：ポテンシャルエネルギーの等しい線（灰）と、変えない動かし方（青）・変える動かし方（赤）。本編図1.2 をもとにした
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for r in (0.55, 1.1, 1.65) {
    circle((0, 0), radius: r, stroke: (paint: c.line, thickness: 0.9pt))
  }
  circle((0, 0), radius: 0.06, fill: c.ink, stroke: none)
  content((-0.08, -0.06), anchor: "north-east", lab(size: 8.5pt)[O])
  let R = 1.1
  let p0 = 35deg
  let p1 = 120deg
  let at(a, r) = (r * calc.cos(a), r * calc.sin(a))
  arc(at(p0 + 7deg, R), start: p0 + 7deg, stop: p1 - 7deg, radius: R, stroke: (paint: c.blue, thickness: 1.2pt), mark: (end: "stealth", fill: c.blue, scale: 0.5))
  arr(at(p0, R + 0.1), at(p0, 1.57), color: c.red, w: 1.2pt)
  circle(at(p1, R), radius: 0.08, fill: c.blue, stroke: none)
  circle(at(p0, 1.65), radius: 0.08, fill: c.red, stroke: none)
  circle(at(p0, R), radius: 0.08, fill: c.ink, stroke: none)
  content((-0.62, 1.68), anchor: "south", lab(size: 8.5pt, fill: c.blue)[回す：同じ線の上])
  content(at(p0, 1.8), anchor: "west", lab(size: 8.5pt, fill: c.red)[離す：別の線へ])
  content((0, -1.85), anchor: "north", lab(size: 9pt)[1点 O に引かれる])
  let ox = 5.6
  for z in (-1.2, -0.4, 0.4, 1.2) {
    line((ox, z), (ox + 4.2, z), stroke: (paint: c.line, thickness: 0.9pt))
  }
  let P = (ox + 0.8, -0.4)
  arr((ox + 0.92, -0.4), (ox + 2.9, -0.4), color: c.blue, w: 1.2pt)
  arr((ox + 0.8, -0.28), (ox + 0.8, 0.29), color: c.red, w: 1.2pt)
  circle(P, radius: 0.08, fill: c.ink, stroke: none)
  circle((ox + 3.02, -0.4), radius: 0.08, fill: c.blue, stroke: none)
  circle((ox + 0.8, 0.4), radius: 0.08, fill: c.red, stroke: none)
  content((ox + 1.95, -0.52), anchor: "north", lab(size: 8.5pt, fill: c.blue)[横へずらす：同じ線の上])
  content((ox + 0.95, 0.52), anchor: "south-west", lab(size: 8.5pt, fill: c.red)[上へずらす：別の線へ])
  arr((ox + 4.6, 0.5), (ox + 4.6, -0.4), color: c.red, w: 1pt)
  content((ox + 4.7, 0.05), anchor: "west", lab(size: 8.5pt, fill: c.red)[重力])
  content((ox + 2.1, -1.85), anchor: "north", lab(size: 9pt)[一様な重力])
})

// 図1.3：微小変換の矢印 ξ（青）。左：そろってずらす。右：O のまわりに回す（点 (x, y) の矢印は (−y, x) に比例）
// 右の点 (4, 3) では ξ = (−3, 4)、運動量 p = (0, 2)（橙）
#let fig13 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let u = 0.42
  // 左
  for i in (-3, -1, 1, 3) {
    for j in (-3, -1, 1, 3) {
      arr((i * u, j * u), (i * u + 0.5, j * u), color: c.blue, w: 0.9pt, s: 0.4)
      circle((i * u, j * u), radius: 0.035, fill: c.blue, stroke: none)
    }
  }
  content((0.2, -2.0), anchor: "north", lab(size: 9pt)[そろってずらす])
  // 右
  let ox = 6.2
  let q = 0.2
  let Q(x, y) = (ox + x * u, y * u)
  line(Q(-4.6, 0), Q(5.9, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.35))
  line(Q(0, -4.4), Q(0, 4.9), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.35))
  content(Q(6.05, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content(Q(-0.2, 4.8), anchor: "east", lab(size: 8pt, fill: c.sub)[$y$])
  content(Q(-0.2, -0.2), anchor: "north-east", lab(size: 8.5pt)[O])
  for (r, n, off) in ((2, 6, 30deg), (4, 8, 0deg)) {
    for k in range(n) {
      let a = off + 360deg * k / n
      let (x, y) = (r * calc.cos(a), r * calc.sin(a))
      if not (r == 4 and k == 1) {
        arr(Q(x, y), Q(x - y * q * 1.5, y + x * q * 1.5), color: c.blue, w: 0.9pt, s: 0.4)
        circle(Q(x, y), radius: 0.035, fill: c.blue, stroke: none)
      }
    }
  }
  // 数で確かめる点
  line(Q(0, 0), Q(4, 3), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  arr(Q(4, 3), Q(4 - 3 * 0.55, 3 + 4 * 0.55), color: c.blue, w: 1.5pt, s: 0.55)
  arr(Q(4, 3), Q(4, 3 + 2), color: c.orange, w: 1.5pt, s: 0.55)
  circle(Q(4, 3), radius: 0.09, fill: c.ink, stroke: none)
  content(Q(4.35, 2.9), anchor: "west", lab(size: 8.5pt)[点 $(4, 3)$])
  content(Q(4.3, 4.7), anchor: "west", lab(size: 8.5pt, fill: c.orange)[運動量 $(0, 2)$])
  content(Q(3.0, 5.45), anchor: "south", lab(size: 8.5pt, fill: c.blue)[変換の矢印 $(-3, 4)$])
  content((ox, -2.0), anchor: "north", lab(size: 9pt)[O のまわりに回す])
})

// ── 第2章 ─────────────────────────────────────────────
// 図2.2：回る輪のビーズ（輪の半径 0.20 m、ビーズ 0.10 kg、Ω² R / g = 2、はじめ θ = 0.4 rad で静止）
// 力学的エネルギー E の値は、本編図3.1 と同じ数値（mgR = 0.196 J が単位、時刻は √(R/g) = 0.1429 s が単位で 0.1 おき）
#let hoopE = (-0.769, -0.767, -0.760, -0.748, -0.731, -0.708, -0.679, -0.643, -0.601, -0.550, -0.492, -0.424, -0.348, -0.263, -0.169, -0.069, 0.038, 0.148, 0.259, 0.368, 0.471, 0.566, 0.651, 0.723, 0.781, 0.827, 0.860, 0.884, 0.899, 0.908, 0.913, 0.915, 0.914, 0.910, 0.902, 0.888, 0.867, 0.835, 0.793, 0.737, 0.668, 0.587, 0.494, 0.392, 0.284, 0.174, 0.063, -0.045, -0.147, -0.242, -0.329, -0.407, -0.477, -0.537, -0.590, -0.634, -0.671, -0.702, -0.726, -0.744, -0.758, -0.766, -0.769, -0.768, -0.762, -0.751, -0.735, -0.714, -0.686, -0.652, -0.611, -0.563, -0.506, -0.440, -0.366, -0.283, -0.192, -0.092, 0.013, 0.122, 0.233, 0.343, 0.448, 0.545, 0.632, 0.707, 0.769, 0.817, 0.854, 0.879, 0.896, 0.907, 0.912, 0.915, 0.914, 0.911, 0.904, 0.892, 0.872, 0.844, 0.804, 0.751, 0.685, 0.607, 0.516, 0.416, 0.309, 0.199, 0.088, -0.020, -0.124, -0.221, -0.310, -0.390, -0.462, -0.524, -0.578, -0.625, -0.663, -0.695, -0.721)
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // 左：輪とビーズ
  let R = 1.25
  let th = 50deg
  line((0, -1.95), (0, 1.75), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  line(..range(0, 28).map(i => { let t = 200deg + 140deg * i / 27; (0.38 * calc.cos(t), 1.62 + 0.11 * calc.sin(t)) }), stroke: (paint: c.green, thickness: 1pt), mark: (end: "stealth", fill: c.green, scale: 0.45))
  content((0.5, 1.62), anchor: "west", lab(size: 8.5pt, fill: c.green)[モーターで回す])
  circle((0, 0), radius: R, stroke: (paint: c.ink, thickness: 1.2pt))
  let B = (R * calc.sin(th), -R * calc.cos(th))
  line((0, 0), B, stroke: (paint: c.sub, thickness: 0.6pt))
  arc((0, 0), start: -90deg, stop: -90deg + th, radius: 0.5, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((0.27, -0.55), anchor: "north", lab(size: 8.5pt)[$theta$])
  circle(B, radius: 0.12, fill: c.orange-l, stroke: (paint: c.orange, thickness: 1pt))
  content((B.at(0) + 0.18, B.at(1) - 0.05), anchor: "west", lab(size: 8.5pt, fill: c.orange)[ビーズ])
  // 右：E と h（縦軸 J、横軸 s）
  group({
    translate((5.4, 0.15))
    let sx = 3.7
    let sy = 7.0
    let st = (paint: c.sub, thickness: 0.5pt)
    line((0, 0), (1.85 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((0, -0.26 * sy), (0, 0.235 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((1.87 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$（s）])
    content((0, 0.24 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[エネルギー（J）])
    for (k, nm) in ((-0.2, [$-0.2$]), (-0.1, [$-0.1$]), (0.1, [$0.1$]), (0.2, [$0.2$])) {
      line((-0.06, k * sy), (0.06, k * sy), stroke: st)
      content((-0.12, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub, nm))
    }
    for (k, nm) in ((0.5, [$0.5$]), (1.0, [$1.0$]), (1.5, [$1.5$])) {
      line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
      content((k * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub, nm))
    }
    let tau = calc.sqrt(0.2 / 9.8)
    let e0 = 0.196
    line(..hoopE.enumerate().map(((i, e)) => (i * 0.1 * tau * sx, e * e0 * sy)), stroke: (paint: c.orange, thickness: 1.3pt))
    line((0, -1.0727 * e0 * sy), (12 * tau * sx, -1.0727 * e0 * sy), stroke: (paint: c.blue, thickness: 1.3pt, dash: "dashed"))
    content((12 * tau * sx - 0.05, -1.0727 * e0 * sy - 0.12), anchor: "north-east", lab(size: 8.5pt, fill: c.blue)[エネルギー関数 $h$：ずっと同じ])
    content((0.3, 0.915 * e0 * sy + 0.08), anchor: "south-west", lab(size: 8.5pt, fill: c.orange)[力学的エネルギー $T + U$])
  })
})

// ── 第3章 ─────────────────────────────────────────────
// 図3.1：台車（1 kg）と、長さ 1.0 m の糸につるしたおもり（1 kg）。
// (a) そろって進む形、(b) 逆向きに揺れる形（糸のまん中は横に動かない）、
// (c) おもりを 0.40 m/s で突いたあとの横の位置。台車 0.2t − A sin ωt、おもり 0.2t + A sin ωt（ω = √19.6、A = 0.2/ω）
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let cart(x, y, ghost) = {
    let s = if ghost { (paint: c.sub.lighten(40%), thickness: 0.7pt, dash: "dashed") } else { (paint: c.blue, thickness: 0.9pt) }
    rect((x - 0.42, y + 0.1), (x + 0.42, y + 0.42), fill: if ghost { none } else { c.blue-l }, stroke: s)
  }
  let bob(x, y, ghost) = {
    let s = if ghost { (paint: c.sub.lighten(40%), thickness: 0.7pt, dash: "dashed") } else { (paint: c.orange, thickness: 0.9pt) }
    circle((x, y), radius: 0.15, fill: if ghost { none } else { c.orange-l }, stroke: s)
  }
  let gs = (paint: c.sub.lighten(40%), thickness: 0.6pt, dash: "dashed")
  let l = 1.7
  // (a)
  line((-0.6, 0), (2.4, 0), stroke: (paint: c.sub, thickness: 1.1pt))
  cart(0.2, 0, true); line((0.2, 0.1), (0.2, -l + 0.1), stroke: gs); bob(0.2, -l, true)
  cart(1.5, 0, false); line((1.5, 0.1), (1.5, -l + 0.15), stroke: (paint: c.ink, thickness: 0.8pt)); bob(1.5, -l, false)
  arr((0.7, 0.62), (1.35, 0.62), color: c.blue, w: 1.1pt)
  arr((0.5, -l), (1.25, -l), color: c.orange, w: 1.1pt)
  content((0.9, -l - 0.35), anchor: "north", lab(size: 8.5pt)[(a) そろって進む])
  // (b)
  let ox = 4.4
  let e = 0.4
  line((ox - 1.3, 0), (ox + 1.3, 0), stroke: (paint: c.sub, thickness: 1.1pt))
  cart(ox + e, 0, true); line((ox + e, 0.1), (ox - e, -l + 0.12), stroke: gs); bob(ox - e, -l, true)
  cart(ox - e, 0, false); line((ox - e, 0.1), (ox + e, -l + 0.12), stroke: (paint: c.ink, thickness: 0.8pt)); bob(ox + e, -l, false)
  circle((ox, -l / 2 + 0.1), radius: 0.07, fill: c.red, stroke: none)
  content((ox + 0.2, -l / 2 + 0.12), anchor: "west", lab(size: 8pt, fill: c.red)[動かない])
  line((ox - e, 0.62), (ox + e, 0.62), stroke: (paint: c.blue, thickness: 1.1pt), mark: (start: "stealth", end: "stealth", fill: c.blue, scale: 0.5))
  line((ox - e - 0.05, -l - 0.3), (ox + e + 0.05, -l - 0.3), stroke: (paint: c.orange, thickness: 1.1pt), mark: (start: "stealth", end: "stealth", fill: c.orange, scale: 0.5))
  content((ox, -l - 0.45), anchor: "north", lab(size: 8.5pt)[(b) 逆向きに揺れる])
  // (c)
  group({
    translate((7.6, -l + 0.05))
    let sx = 1.72
    let sy = 3.4
    let w = calc.sqrt(19.6)
    let A = 0.2 / w
    xy-axes(x1: 3.0, y1: 0.66, sx: sx, sy: sy, xt: (1, 2, 3), yt: (0.2, 0.4, 0.6), xl: [$t$（s）], yl: [横の位置（m）], pad: 0.25)
    line((0, 0), (3.0 * sx, 0.6 * sy), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
    fplot(t => 0.2 * t - A * calc.sin(w * t), 0, 3.0, sx: sx, sy: sy, n: 150, stroke: (paint: c.blue, thickness: 1.3pt))
    fplot(t => 0.2 * t + A * calc.sin(w * t), 0, 3.0, sx: sx, sy: sy, n: 150, stroke: (paint: c.orange, thickness: 1.3pt))
    content((1.52 * sx, 0.42 * sy), anchor: "south-east", lab(size: 8.5pt, fill: c.orange)[おもり])
    content((2.15 * sx, 0.31 * sy), anchor: "north-west", lab(size: 8.5pt, fill: c.blue)[台車])
    content((1.5 * sx, -0.5), anchor: "north", lab(size: 8.5pt)[(c) おもりを突いたあと])
  })
})

// 図3.2：U = 5x² − 4xy + 8y² + 6x³ の等高線（実線、U = 0.04、0.13、0.26）と、2次の式 5x² − 4xy + 8y² の同じ値の等高線（破線）。
// データは本編図4.1 と同じ（matplotlib の contour で求めた点）
#let cU0 = ((-0.034, -0.075), (-0.042, -0.074), (-0.052, -0.073), (-0.061, -0.071), (-0.069, -0.068), (-0.076, -0.065), (-0.081, -0.061), (-0.087, -0.057), (-0.092, -0.052), (-0.096, -0.047), (-0.098, -0.041), (-0.100, -0.035), (-0.101, -0.028), (-0.101, -0.020), (-0.100, -0.013), (-0.098, -0.007), (-0.095, 0.000), (-0.092, 0.006), (-0.089, 0.011), (-0.085, 0.016), (-0.081, 0.021), (-0.076, 0.027), (-0.072, 0.031), (-0.066, 0.036), (-0.062, 0.039), (-0.056, 0.044), (-0.050, 0.048), (-0.044, 0.052), (-0.038, 0.056), (-0.032, 0.059), (-0.026, 0.062), (-0.018, 0.065), (-0.010, 0.068), (-0.002, 0.070), (0.006, 0.072), (0.016, 0.074), (0.026, 0.074), (0.038, 0.074), (0.048, 0.072), (0.056, 0.070), (0.063, 0.067), (0.069, 0.063), (0.074, 0.059), (0.078, 0.054), (0.082, 0.049), (0.085, 0.043), (0.087, 0.036), (0.089, 0.029), (0.089, 0.023), (0.089, 0.015), (0.087, 0.008), (0.086, 0.001), (0.083, -0.005), (0.080, -0.012), (0.078, -0.016), (0.074, -0.022), (0.070, -0.027), (0.066, -0.032), (0.061, -0.037), (0.056, -0.042), (0.052, -0.045), (0.046, -0.050), (0.040, -0.054), (0.034, -0.057), (0.026, -0.061), (0.020, -0.064), (0.013, -0.067), (0.005, -0.069), (-0.004, -0.072), (-0.013, -0.073), (-0.024, -0.074), (-0.034, -0.075))
#let cU1 = ((-0.072, -0.135), (-0.088, -0.133), (-0.106, -0.131), (-0.122, -0.127), (-0.136, -0.122), (-0.150, -0.116), (-0.161, -0.109), (-0.171, -0.103), (-0.180, -0.094), (-0.188, -0.084), (-0.193, -0.075), (-0.197, -0.063), (-0.198, -0.049), (-0.197, -0.037), (-0.194, -0.025), (-0.189, -0.013), (-0.184, -0.003), (-0.178, 0.007), (-0.171, 0.017), (-0.164, 0.026), (-0.156, 0.035), (-0.147, 0.044), (-0.138, 0.052), (-0.129, 0.060), (-0.119, 0.068), (-0.110, 0.075), (-0.098, 0.083), (-0.088, 0.089), (-0.077, 0.096), (-0.064, 0.103), (-0.052, 0.109), (-0.040, 0.114), (-0.026, 0.120), (-0.012, 0.124), (0.002, 0.128), (0.020, 0.132), (0.038, 0.134), (0.060, 0.134), (0.076, 0.132), (0.092, 0.127), (0.106, 0.122), (0.116, 0.116), (0.126, 0.108), (0.135, 0.099), (0.141, 0.089), (0.147, 0.079), (0.151, 0.067), (0.154, 0.055), (0.155, 0.041), (0.154, 0.027), (0.152, 0.015), (0.149, 0.003), (0.145, -0.009), (0.141, -0.020), (0.135, -0.031), (0.128, -0.041), (0.122, -0.050), (0.114, -0.060), (0.106, -0.069), (0.098, -0.076), (0.088, -0.085), (0.078, -0.092), (0.068, -0.099), (0.056, -0.106), (0.044, -0.112), (0.031, -0.117), (0.017, -0.123), (0.002, -0.127), (-0.014, -0.131), (-0.032, -0.133), (-0.050, -0.135), (-0.072, -0.135))
#let cU2 = ((-0.114, -0.191), (-0.140, -0.188), (-0.164, -0.185), (-0.188, -0.180), (-0.210, -0.173), (-0.230, -0.166), (-0.248, -0.159), (-0.266, -0.149), (-0.281, -0.139), (-0.295, -0.127), (-0.306, -0.113), (-0.313, -0.097), (-0.316, -0.079), (-0.313, -0.059), (-0.307, -0.043), (-0.299, -0.028), (-0.290, -0.013), (-0.280, 0.000), (-0.268, 0.014), (-0.256, 0.027), (-0.244, 0.039), (-0.231, 0.051), (-0.217, 0.063), (-0.204, 0.073), (-0.188, 0.085), (-0.174, 0.096), (-0.158, 0.107), (-0.144, 0.116), (-0.126, 0.127), (-0.110, 0.136), (-0.094, 0.144), (-0.075, 0.153), (-0.057, 0.161), (-0.036, 0.169), (-0.016, 0.176), (0.006, 0.182), (0.030, 0.186), (0.058, 0.189), (0.088, 0.188), (0.113, 0.184), (0.133, 0.177), (0.152, 0.168), (0.166, 0.158), (0.178, 0.147), (0.190, 0.132), (0.198, 0.118), (0.205, 0.101), (0.209, 0.084), (0.212, 0.064), (0.212, 0.045), (0.210, 0.025), (0.207, 0.008), (0.201, -0.009), (0.195, -0.025), (0.187, -0.041), (0.179, -0.056), (0.169, -0.071), (0.159, -0.084), (0.148, -0.096), (0.135, -0.109), (0.122, -0.120), (0.107, -0.132), (0.092, -0.142), (0.074, -0.152), (0.058, -0.160), (0.038, -0.168), (0.018, -0.175), (-0.004, -0.181), (-0.028, -0.186), (-0.054, -0.190), (-0.082, -0.191), (-0.114, -0.191))
#let cQ0 = ((-0.044, -0.074), (-0.052, -0.072), (-0.060, -0.070), (-0.067, -0.067), (-0.073, -0.063), (-0.079, -0.059), (-0.083, -0.055), (-0.087, -0.049), (-0.090, -0.044), (-0.092, -0.037), (-0.094, -0.029), (-0.094, -0.024), (-0.094, -0.017), (-0.092, -0.009), (-0.090, -0.003), (-0.088, 0.003), (-0.086, 0.008), (-0.082, 0.014), (-0.078, 0.020), (-0.074, 0.025), (-0.070, 0.030), (-0.066, 0.034), (-0.061, 0.039), (-0.056, 0.043), (-0.050, 0.047), (-0.044, 0.052), (-0.039, 0.055), (-0.032, 0.059), (-0.026, 0.061), (-0.018, 0.065), (-0.010, 0.068), (-0.004, 0.070), (0.006, 0.072), (0.014, 0.073), (0.026, 0.074), (0.038, 0.074), (0.046, 0.073), (0.056, 0.071), (0.064, 0.068), (0.070, 0.065), (0.076, 0.061), (0.080, 0.057), (0.085, 0.052), (0.088, 0.047), (0.091, 0.040), (0.093, 0.033), (0.094, 0.028), (0.094, 0.020), (0.093, 0.013), (0.092, 0.007), (0.089, 0.000), (0.087, -0.005), (0.084, -0.011), (0.080, -0.017), (0.076, -0.023), (0.072, -0.028), (0.068, -0.032), (0.064, -0.036), (0.058, -0.041), (0.053, -0.045), (0.047, -0.049), (0.042, -0.053), (0.036, -0.056), (0.029, -0.060), (0.022, -0.063), (0.014, -0.066), (0.008, -0.068), (0.000, -0.071), (-0.010, -0.073), (-0.020, -0.074), (-0.032, -0.075), (-0.044, -0.074))
#let cQ1 = ((-0.072, -0.133), (-0.088, -0.131), (-0.102, -0.127), (-0.116, -0.122), (-0.128, -0.116), (-0.138, -0.109), (-0.146, -0.101), (-0.154, -0.092), (-0.160, -0.083), (-0.165, -0.072), (-0.168, -0.060), (-0.170, -0.047), (-0.169, -0.032), (-0.167, -0.020), (-0.164, -0.008), (-0.160, 0.003), (-0.155, 0.013), (-0.149, 0.024), (-0.143, 0.033), (-0.136, 0.043), (-0.128, 0.052), (-0.120, 0.060), (-0.112, 0.068), (-0.103, 0.076), (-0.092, 0.084), (-0.083, 0.091), (-0.072, 0.097), (-0.060, 0.104), (-0.050, 0.109), (-0.036, 0.116), (-0.024, 0.120), (-0.008, 0.125), (0.006, 0.129), (0.022, 0.132), (0.040, 0.134), (0.060, 0.134), (0.080, 0.132), (0.095, 0.129), (0.110, 0.125), (0.122, 0.119), (0.132, 0.113), (0.142, 0.105), (0.150, 0.097), (0.158, 0.087), (0.163, 0.077), (0.167, 0.065), (0.169, 0.053), (0.170, 0.040), (0.168, 0.025), (0.166, 0.014), (0.162, 0.002), (0.158, -0.008), (0.152, -0.019), (0.146, -0.029), (0.140, -0.037), (0.132, -0.047), (0.124, -0.056), (0.116, -0.064), (0.107, -0.072), (0.098, -0.080), (0.088, -0.087), (0.078, -0.094), (0.066, -0.101), (0.055, -0.107), (0.042, -0.113), (0.030, -0.118), (0.017, -0.123), (0.002, -0.127), (-0.014, -0.131), (-0.032, -0.133), (-0.050, -0.134), (-0.072, -0.133))
#let cQ2 = ((-0.094, -0.189), (-0.117, -0.187), (-0.140, -0.182), (-0.160, -0.175), (-0.176, -0.167), (-0.192, -0.156), (-0.204, -0.146), (-0.216, -0.133), (-0.225, -0.120), (-0.232, -0.105), (-0.237, -0.088), (-0.240, -0.071), (-0.240, -0.052), (-0.238, -0.034), (-0.234, -0.017), (-0.228, 0.000), (-0.221, 0.015), (-0.214, 0.029), (-0.205, 0.043), (-0.196, 0.056), (-0.185, 0.069), (-0.174, 0.081), (-0.162, 0.093), (-0.149, 0.104), (-0.136, 0.115), (-0.121, 0.125), (-0.106, 0.135), (-0.090, 0.145), (-0.074, 0.153), (-0.056, 0.161), (-0.038, 0.169), (-0.018, 0.175), (0.004, 0.181), (0.024, 0.185), (0.050, 0.189), (0.078, 0.190), (0.106, 0.188), (0.130, 0.184), (0.150, 0.178), (0.168, 0.171), (0.184, 0.162), (0.198, 0.152), (0.210, 0.140), (0.221, 0.127), (0.228, 0.113), (0.235, 0.097), (0.239, 0.080), (0.240, 0.061), (0.239, 0.043), (0.236, 0.025), (0.231, 0.009), (0.225, -0.007), (0.218, -0.021), (0.210, -0.036), (0.200, -0.050), (0.190, -0.063), (0.180, -0.075), (0.168, -0.087), (0.155, -0.099), (0.142, -0.110), (0.128, -0.121), (0.114, -0.130), (0.098, -0.140), (0.082, -0.149), (0.065, -0.157), (0.046, -0.165), (0.028, -0.172), (0.008, -0.178), (-0.014, -0.183), (-0.038, -0.188), (-0.064, -0.190), (-0.094, -0.189))
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 7.5
  let sc(pts) = pts.map(((px, py)) => (px * s, py * s))
  for cc in (cU0, cU1, cU2) {
    line(..sc(cc), close: true, stroke: (paint: c.ink, thickness: 1pt))
  }
  for cc in (cQ0, cQ1, cQ2) {
    line(..sc(cc), close: true, stroke: (paint: c.purple, thickness: 1.1pt, dash: "dashed"))
  }
  circle((0, 0), radius: 0.06, fill: c.ink, stroke: none)
  content((2.6, -0.15), anchor: "west", lab(size: 8.5pt)[黒い点：谷の底])
  content((2.6, 0.85), anchor: "west", lab(size: 8.5pt)[実線：本当の谷の等高線])
  content((2.6, 0.35), anchor: "west", lab(size: 8.5pt, fill: c.purple)[破線：2次の式の等高線（楕円）])
})

// 図3.3：二酸化炭素 O=C=O の4つの振動。C の矢印は、O の矢印の 8/3 倍（質量 16 と 12）
#let fig33 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let u = 0.27
  let atom(p, o) = {
    circle(p, radius: if o { 0.22 } else { 0.18 }, fill: if o { c.gray-l } else { c.line }, stroke: (paint: c.ink, thickness: 0.8pt))
    content(p, lab(size: 8pt)[#if o [O] else [C]])
  }
  let mol(ox, oy) = {
    for (x0, x1) in ((0.22, 1.12), (1.48, 2.38)) {
      line((ox + x0, oy + 0.05), (ox + x1, oy + 0.05), stroke: (paint: c.sub, thickness: 0.6pt))
      line((ox + x0, oy - 0.05), (ox + x1, oy - 0.05), stroke: (paint: c.sub, thickness: 0.6pt))
    }
    atom((ox, oy), true); atom((ox + 1.3, oy), false); atom((ox + 2.6, oy), true)
  }
  let a(p, q) = arr(p, q, color: c.orange, w: 1.3pt, s: 0.5)
  let (dx, dy) = (6.2, -2.12)
  // 対称な伸び縮み
  mol(0, 0)
  a((-0.26, 0), (-0.26 - 2 * u, 0)); a((2.86, 0), (2.86 + 2 * u, 0))
  content((1.3, -0.65), anchor: "north", lab(size: 8.5pt)[対称な伸び縮み])
  // 反対称な伸び縮み
  mol(dx, 0)
  a((dx - 0.1, 0.36), (dx - 0.1 + u, 0.36)); a((dx + 2.5, 0.36), (dx + 2.5 + u, 0.36))
  a((dx + 1.42, 0.36), (dx + 1.42 - 8 / 3 * u, 0.36))
  content((dx + 1.3, -0.65), anchor: "north", lab(size: 8.5pt)[反対称な伸び縮み])
  // 曲がり（紙の面の中）
  mol(0, dy)
  a((0, dy + 0.25), (0, dy + 0.25 + u)); a((2.6, dy + 0.25), (2.6, dy + 0.25 + u))
  a((1.3, dy - 0.21), (1.3, dy - 0.21 - 8 / 3 * u))
  content((1.3, dy - 1.05), anchor: "north", lab(size: 8.5pt)[曲がり（紙の面の中で）])
  // 曲がり（紙に垂直）
  mol(dx, dy)
  let front(p) = { circle(p, radius: 0.13, fill: white, stroke: (paint: c.orange, thickness: 1.1pt)); circle(p, radius: 0.04, fill: c.orange, stroke: none) }
  let back(p) = {
    circle(p, radius: 0.13, fill: white, stroke: (paint: c.orange, thickness: 1.1pt))
    let k = 0.092
    line((p.at(0) - k, p.at(1) - k), (p.at(0) + k, p.at(1) + k), stroke: (paint: c.orange, thickness: 1pt))
    line((p.at(0) - k, p.at(1) + k), (p.at(0) + k, p.at(1) - k), stroke: (paint: c.orange, thickness: 1pt))
  }
  front((dx, dy + 0.42)); front((dx + 2.6, dy + 0.42)); back((dx + 1.3, dy + 0.42))
  content((dx, dy + 0.62), anchor: "south", lab(size: 8pt, fill: c.orange)[手前へ])
  content((dx + 2.6, dy + 0.62), anchor: "south", lab(size: 8pt, fill: c.orange)[手前へ])
  content((dx + 1.3, dy + 0.62), anchor: "south", lab(size: 8pt, fill: c.orange)[奥へ])
  content((dx + 1.3, dy - 1.05), anchor: "north", lab(size: 8.5pt)[曲がり（紙に垂直な向きで）])
  // 2つの曲がりを結ぶ
  line((3.25, dy - 0.05), (dx - 0.55, dy - 0.05), stroke: (paint: c.blue, thickness: 0.9pt), mark: (start: "stealth", end: "stealth", fill: c.blue, scale: 0.45))
  content(((3.25 + dx - 0.55) / 2, dy - 0.15), anchor: "north", lab(size: 8.5pt, fill: c.blue)[軸のまわりに\ $90 degree$ 回すと\ 重なる])
})

// ── 第4章 ─────────────────────────────────────────────
// 図4.1：立てた本（表紙がこちら）を、z 軸（鉛直）と x 軸（手前へのびる軸）のまわりに 90° ずつ、2通りの順で回す
// 面の法線が (1, 0, 0)・(0, 1, 0)・(0, 0, 1) を向くものだけが見える（P3 の見方）
#let rotz(v) = (-v.at(1), v.at(0), v.at(2))
#let rotx(v) = (v.at(0), -v.at(2), v.at(1))
#let book-draw(o, ops) = {
  import cetz.draw: *
  let (hx, hy, hz) = (0.16, 0.48, 0.68)
  let R(v) = { let w = v; for f in ops { w = f(w) }; w }
  let S(v) = { let p = P3(R(v)); (o.at(0) + p.at(0), o.at(1) + p.at(1)) }
  // 面：法線、4つの頂点、色
  let faces = (
    ((1, 0, 0), ((1, -1, -1), (1, 1, -1), (1, 1, 1), (1, -1, 1)), c.blue-l),
    ((-1, 0, 0), ((-1, -1, -1), (-1, 1, -1), (-1, 1, 1), (-1, -1, 1)), c.line),
    ((0, 1, 0), ((-1, 1, -1), (1, 1, -1), (1, 1, 1), (-1, 1, 1)), white),
    ((0, -1, 0), ((-1, -1, -1), (1, -1, -1), (1, -1, 1), (-1, -1, 1)), c.sub),
    ((0, 0, 1), ((-1, -1, 1), (1, -1, 1), (1, 1, 1), (-1, 1, 1)), white),
    ((0, 0, -1), ((-1, -1, -1), (1, -1, -1), (1, 1, -1), (-1, 1, -1)), white),
  )
  for (n, vs, col) in faces {
    let m = R(n)
    if m.at(0) + m.at(1) + m.at(2) > 0.5 {
      line(..vs.map(v => S((v.at(0) * hx, v.at(1) * hy, v.at(2) * hz))), close: true, fill: col, stroke: (paint: c.ink, thickness: 0.8pt))
      if n.at(0) == 1 {
        // 表紙の矢印（本の上の向き）
        arr(S((hx, 0, -0.42)), S((hx, 0, 0.5)), color: c.red, w: 1.6pt, s: 0.6)
      }
    }
  }
}
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let go(x, y, body) = {
    arr((x, y), (x + 1.35, y), color: c.sub, w: 0.8pt)
    content((x + 0.65, y + 0.1), anchor: "south", lab(size: 8.5pt, body))
  }
  for (y, f, g, a, b) in ((2.1, rotz, rotx, [$z$ 軸で $90 degree$], [$x$ 軸で $90 degree$]), (0, rotx, rotz, [$x$ 軸で $90 degree$], [$z$ 軸で $90 degree$])) {
    book-draw((0, y), ())
    go(1.2, y, a)
    book-draw((3.85, y), (f,))
    go(5.05, y, b)
    book-draw((7.7, y), (f, g))
  }
  // 軸
  let o = (10.1, 0.75)
  for (v, nm) in (((1, 0, 0), [$x$]), ((0, 1, 0), [$y$]), ((0, 0, 1), [$z$])) {
    let p = P3(mul3(if v.at(0) == 1 { 1.2 } else { 0.8 }, v))
    line(o, (o.at(0) + p.at(0), o.at(1) + p.at(1)), stroke: (paint: c.sub, thickness: 0.7pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((o.at(0) + 1.28 * p.at(0), o.at(1) + 1.28 * p.at(1)), lab(size: 8.5pt, fill: c.sub, nm))
  }
})

// 図4.2：こまのオイラー角。φ = 60°、θ = 40°、ψ = 55°
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.75
  let (ph, th, ps) = (60deg, 40deg, 55deg)
  let eN = (calc.cos(ph), calc.sin(ph), 0)
  let e3 = (calc.sin(ph) * calc.sin(th), -calc.cos(ph) * calc.sin(th), calc.cos(th))
  let u = cross3(e3, eN)
  let Q(v) = P3(v, s: s)
  let G = mul3(1.42, e3)      // 円板の中心
  let rr = 0.68               // 円板の半径
  let on(a, r) = add3(G, add3(mul3(r * calc.cos(a), eN), mul3(r * calc.sin(a), u)))
  // 水平な面の円と軸
  line(..range(0, 73).map(i => Q((calc.cos(5deg * i), calc.sin(5deg * i), 0))), close: true, fill: c.gray-l, stroke: (paint: c.line, thickness: 0.7pt))
  for (a, nm, k) in (((1.55, 0, 0), [$x$], 1.1), ((0, 1.35, 0), [$y$], 1.08), ((0, 0, 2.0), [$z$（鉛直）], 1.06)) {
    line(Q((0, 0, 0)), Q(a), stroke: (paint: c.sub, thickness: 0.7pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content(Q(mul3(k, a)), lab(size: 8.5pt, fill: c.sub, nm))
  }
  // 節線（水平な面の中）と φ
  line(Q((0, 0, 0)), Q(mul3(1.25, eN)), stroke: (paint: c.green, thickness: 1.2pt), mark: (end: "stealth", fill: c.green, scale: 0.5))
  content(Q(mul3(1.33, eN)), anchor: "north-west", lab(size: 8.5pt, fill: c.green)[節線 $bold(e)_upright(N)$])
  line(..range(0, 25).map(i => { let a = ph * i / 24; Q((0.55 * calc.cos(a), 0.55 * calc.sin(a), 0)) }), stroke: (paint: c.green, thickness: 1pt), mark: (end: "stealth", fill: c.green, scale: 0.35))
  content(Q((0.78 * calc.cos(ph / 2), 0.78 * calc.sin(ph / 2), 0)), lab(size: 9pt, fill: c.green)[$phi$])
  // こま：軸と円板
  line(Q((0, 0, 0)), Q(G), stroke: (paint: c.ink, thickness: 1.3pt))
  line(..range(0, 73).map(i => Q(on(5deg * i, rr))), close: true, fill: c.orange-l, stroke: (paint: c.orange, thickness: 1pt))
  arr(Q(G), Q(mul3(2.2, e3)), color: c.blue, w: 1.4pt)
  content(Q(mul3(2.2, e3)), anchor: "south", lab(size: 8.5pt, fill: c.blue)[こまの軸 $bold(e)_3$])
  // θ
  let tilt(a, r) = mul3(r, add3(mul3(calc.cos(a), (0, 0, 1)), mul3(calc.sin(a), (calc.sin(ph), -calc.cos(ph), 0))))
  line(..range(0, 25).map(i => Q(tilt(th * i / 24, 0.6))), stroke: (paint: c.blue, thickness: 1pt), mark: (end: "stealth", fill: c.blue, scale: 0.35))
  content(Q(tilt(th * 0.4, 0.78)), lab(size: 9pt, fill: c.blue)[$theta$])
  // ψ：円板の上で、節線に平行な向き（緑の破線）から、円板につけた印（赤い点）まで
  line(Q(G), Q(on(0deg, rr)), stroke: (paint: c.green, thickness: 0.9pt, dash: "dashed"))
  line(Q(G), Q(on(ps, rr)), stroke: (paint: c.red, thickness: 0.9pt))
  circle(Q(on(ps, rr)), radius: 0.075, fill: c.red, stroke: none)
  line(..range(0, 25).map(i => Q(on(ps * i / 24, 0.34))), stroke: (paint: c.red, thickness: 1pt), mark: (end: "stealth", fill: c.red, scale: 0.3))
  content(Q(on(ps * 0.42, 0.54)), lab(size: 9pt, fill: c.red)[$psi$])
  // 右の説明
  let tx = 3.6
  for (i, col, body) in ((0, c.blue, [$theta$：軸の傾き]), (1, c.green, [$phi$：軸がどの方角へ傾くか]), (2, c.red, [$psi$：自分の軸のまわりに\ 　　どれだけ回ったか])) {
    content((tx, 1.75 - 0.6 * i), anchor: "north-west", lab(size: 9pt, fill: col, al: left, w: 4.9cm, body))
  }
})

// 図4.3：45°傾けて軸に刺した棒の、両端のおもり（横から見た図、x-z の面）。おもりは ±(a, 0, a)
#let fig43 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 0.98
  line((0, -1.4), (0, 1.6), stroke: (paint: c.sub, thickness: 0.8pt))
  for y in (-1.4, 1.5) { rect((-0.17, y - 0.1), (0.17, y + 0.1), fill: c.line, stroke: (paint: c.sub, thickness: 0.7pt)) }
  content((0.28, -1.4), anchor: "west", lab(size: 8.5pt, fill: c.sub)[軸受け])
  arr((0, 0), (0, 1.25), color: c.green, w: 1.7pt)
  content((0.1, 1.1), anchor: "west", lab(size: 9pt, fill: c.green)[$bold(omega)$])
  line((-a, -a), (a, a), stroke: (paint: c.ink, thickness: 1.2pt))
  for p in ((a, a), (-a, -a)) { circle(p, radius: 0.17, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.9pt)) }
  content((a + 0.28, a), anchor: "west", lab(size: 8.5pt)[$m$])
  content((-a - 0.28, -a), anchor: "east", lab(size: 8.5pt)[$m$])
  arr((0, 0), (-1.0, 1.0), color: c.blue, w: 1.7pt)
  content((-1.08, 1.02), anchor: "east", lab(size: 9pt, fill: c.blue)[$bold(L)$])
  // 45° の印
  arc((0, 0), start: 90deg, stop: 135deg, radius: 0.62, anchor: "origin", stroke: (paint: c.sub, thickness: 0.7pt))
  content((-0.33, 0.8), lab(size: 8pt, fill: c.sub)[$45 degree$])
  // 半回転したあと
  let ox = 5.2
  line((ox, -1.4), (ox, 1.6), stroke: (paint: c.sub, thickness: 0.8pt))
  for y in (-1.4, 1.5) { rect((ox - 0.17, y - 0.1), (ox + 0.17, y + 0.1), fill: c.line, stroke: (paint: c.sub, thickness: 0.7pt)) }
  arr((ox, 0), (ox, 1.25), color: c.green, w: 1.7pt)
  content((ox - 0.1, 1.1), anchor: "east", lab(size: 9pt, fill: c.green)[$bold(omega)$])
  line((ox + a, -a), (ox - a, a), stroke: (paint: c.ink, thickness: 1.2pt))
  for p in ((ox - a, a), (ox + a, -a)) { circle(p, radius: 0.17, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.9pt)) }
  arr((ox, 0), (ox + 1.0, 1.0), color: c.blue, w: 1.7pt)
  content((ox + 1.08, 1.02), anchor: "west", lab(size: 9pt, fill: c.blue)[$bold(L)$])
  arr((2.0, 0), (3.2, 0), color: c.sub, w: 0.8pt)
  content((2.58, 0.1), anchor: "south", lab(size: 8.5pt, fill: c.sub)[半回転])
})

// ── 第5章 ─────────────────────────────────────────────
// 図5.1：上の段：本（15 × 7 × 0.8 の形）を3本の軸のまわりに回す。下の段：I1 : I2 : I3 = 1 : 2 : 3 での、ずれの動き
//   いちばん長い辺（軸1）：ω2' = ω3、ω3' = −ω2/3 → 楕円。中間（軸2）：ω1' = −ω3、ω3' = −ω1/3 → 離れていく。
//   いちばん短い辺（軸3）：ω1' = −ω2、ω2' = ω1 → 円
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let PB(v) = (v.at(1) - 0.35 * v.at(0), v.at(2) - 0.35 * v.at(0))
  let (hx, hy, hz) = (0.13, 0.95, 0.52)
  let faces = (
    ((1, -1, -1), (1, 1, -1), (1, 1, 1), (1, -1, 1)),
    ((-1, 1, -1), (1, 1, -1), (1, 1, 1), (-1, 1, 1)),
    ((-1, -1, 1), (1, -1, 1), (1, 1, 1), (-1, 1, 1)),
  )
  let w = 4.75
  let cols = (
    ([長い辺のまわり], [回りにくさ：最小], [安定], c.green, (0, 1, 0), 1.45),
    ([中間の辺のまわり], [回りにくさ：中間], [不安定], c.red, (0, 0, 1), 0.88),
    ([厚さの方向のまわり], [回りにくさ：最大], [安定], c.green, (1, 0, 0), 2.3),
  )
  for (i, (nm, big, res, col, d, len)) in cols.enumerate() {
    let ox = i * w
    let S(v) = { let p = PB(v); (ox + p.at(0), p.at(1)) }
    let p = S(mul3(len, d))
    let q = S(mul3(-len, d))
    // 奥の半分 → 本 → 手前の半分
    line(q, S((0, 0, 0)), stroke: (paint: col, thickness: 1.2pt))
    for f in faces {
      line(..f.map(v => S((v.at(0) * hx, v.at(1) * hy, v.at(2) * hz))), close: true, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.8pt))
    }
    // 各小図にも同じ向きの3軸を固定し、着目する軸を太く描く。
    for (j, (_, _, _, cc, dd, ll)) in cols.enumerate() {
      let tip = S(mul3(ll, dd))
      let off = S(mul3(-ll, dd))
      if j != i { line(off, tip, stroke: (paint: cc, thickness: 0.7pt, dash: "dashed")) }
      else { line(off, tip, stroke: (paint: cc, thickness: 1.3pt)) }
    }
    let exit = if i == 0 { S((0, hy, 0)) } else if i == 1 { S((0, 0, hz)) } else { S((hx, 0, 0)) }
    line(exit, p, stroke: (paint: col, thickness: 1.2pt), mark: (end: "stealth", fill: col, scale: 0.5))
    content((ox, 1.6), anchor: "south", text(size: 9pt, weight: "bold", nm))
    content((ox, 1.15), anchor: "south", lab(size: 8.5pt, fill: c.sub, big))
    content((ox, -1.08), anchor: "north", text(size: 9pt, weight: "bold", fill: col, res))
  }
  // 下の段
  let cy = -3.05
  let hL = ([$omega_2$], [$omega_1$], [$omega_1$])
  let vL = ([$omega_3$], [$omega_3$], [$omega_2$])
  for i in range(3) {
    let ox = i * w
    line((ox - 1.25, cy), (ox + 1.3, cy), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.35))
    line((ox, cy - 1.0), (ox, cy + 1.1), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.35))
    content((ox + 1.36, cy), anchor: "west", lab(size: 8.5pt, fill: c.sub)[#hL.at(i) のずれ])
    content((ox + 0.08, cy + 1.12), anchor: "south", lab(size: 8.5pt, fill: c.sub)[#vL.at(i) のずれ])
  }
  // 軸1：楕円（時計回り）。ω2 の半径は ω3 の √3 倍
  let k3 = calc.sqrt(3)
  for r in (0.32, 0.6) {
    line(..range(0, 73).map(i => (k3 * r * calc.cos(5deg * i), cy + r * calc.sin(5deg * i))), close: true, stroke: (paint: c.green, thickness: 1.1pt))
    arr((-0.12, cy + r), (0.12, cy + r), color: c.green, w: 1.1pt, s: 0.6)
    arr((0.12, cy - r), (-0.12, cy - r), color: c.green, w: 1.1pt, s: 0.6)
  }
  // 軸3：円（反時計回り）
  for r in (0.42, 0.8) {
    circle((2 * w, cy), radius: r, stroke: (paint: c.green, thickness: 1.1pt))
    arr((2 * w + 0.12, cy + r), (2 * w - 0.12, cy + r), color: c.green, w: 1.1pt, s: 0.6)
    arr((2 * w - 0.12, cy - r), (2 * w + 0.12, cy - r), color: c.green, w: 1.1pt, s: 0.6)
  }
  // 軸2：ω1 = a cosh s、ω3 = −(a/√3) sinh s（右左）と、ω1 = −a sinh s、ω3 = (a/√3) cosh s（上下）
  let H(f, s0, s1, sg) = {
    let pts = range(41).map(i => { let s = s0 + (s1 - s0) * i / 40; let (x, y) = f(s); (w + sg * x, cy + sg * y) })
    line(..pts, stroke: (paint: c.red, thickness: 1.1pt), mark: (end: "stealth", fill: c.red, scale: 0.5))
  }
  let (a1, a2) = (0.39, 0.64)
  for sg in (1, -1) {
    H(s => (a1 * calc.cosh(s), -a1 / k3 * calc.sinh(s)), -1.65, 1.8, sg)
    H(s => (-a2 * calc.sinh(s), a2 / k3 * calc.cosh(s)), -1.15, 1.1, sg)
  }
})

// 図5.2：中間の軸のまわりの回転（I1 : I2 : I3 = 1 : 2 : 3、はじめ ω = (0.02, 1, 0.02)Ω）の ω2（緑）と ω1（橙の破線）
// 値は本編図8.2 と同じ（scipy で解いた値。時刻は 1/Ω が単位で 0.2 おき）
#let w1d = (0.020,0.016,0.012,0.009,0.006,0.002,-0.001,-0.004,-0.008,-0.011,-0.015,-0.018,-0.022,-0.027,-0.031,-0.037,-0.042,-0.048,-0.055,-0.063,-0.071,-0.080,-0.091,-0.102,-0.115,-0.129,-0.145,-0.163,-0.183,-0.205,-0.230,-0.258,-0.288,-0.322,-0.359,-0.399,-0.444,-0.491,-0.542,-0.597,-0.653,-0.710,-0.768,-0.824,-0.875,-0.921,-0.958,-0.984,-0.998,-0.999,-0.987,-0.962,-0.927,-0.882,-0.831,-0.776,-0.719,-0.661,-0.604,-0.550,-0.498,-0.450,-0.405,-0.364,-0.327,-0.293,-0.262,-0.234,-0.209,-0.186,-0.166,-0.148,-0.132,-0.117,-0.104,-0.092,-0.082,-0.072,-0.064,-0.056,-0.049,-0.043,-0.037,-0.032,-0.027,-0.023,-0.019,-0.015,-0.012,-0.008,-0.005,-0.001,0.002,0.005,0.008,0.012,0.016,0.019,0.024,0.028,0.033,0.038,0.044,0.050,0.057,0.065,0.073,0.083,0.093,0.105,0.119,0.133,0.150,0.168,0.189,0.212,0.237,0.265,0.296,0.331,0.369,0.410,0.456,0.504,0.556,0.611,0.668,0.726,0.783,0.838,0.888,0.931,0.966,0.989,1.000,0.997,0.981,0.954,0.916,0.869,0.817,0.761,0.704,0.646,0.590,0.536,0.485,0.438,0.394,0.354,0.318,0.284,0.254,0.227,0.203,0.181,0.161,0.143,0.128,0.113,0.101,0.089,0.079,0.070,0.062,0.054,0.048,0.041,0.036,0.031,0.026,0.022,0.018,0.014,0.011,0.007,0.004,0.001,-0.003,-0.006,-0.009,-0.013,-0.017,-0.020,-0.025,-0.029,-0.034,-0.039,-0.045,-0.052,-0.059,-0.067,-0.076,-0.085,-0.096,-0.109,-0.122,-0.137,-0.154,-0.173,-0.194)
#let w2d = (1.000,1.000,1.000,1.000,1.000,1.000,1.000,1.000,1.000,1.000,1.000,1.000,1.000,1.000,1.000,1.000,0.999,0.999,0.999,0.998,0.998,0.997,0.996,0.995,0.994,0.992,0.990,0.987,0.983,0.979,0.973,0.966,0.958,0.947,0.934,0.917,0.896,0.871,0.840,0.803,0.758,0.704,0.641,0.568,0.484,0.391,0.289,0.180,0.066,-0.049,-0.164,-0.274,-0.377,-0.471,-0.556,-0.631,-0.696,-0.751,-0.797,-0.835,-0.867,-0.893,-0.914,-0.931,-0.945,-0.956,-0.965,-0.972,-0.978,-0.983,-0.986,-0.989,-0.992,-0.993,-0.995,-0.996,-0.997,-0.998,-0.998,-0.999,-0.999,-0.999,-1.000,-1.000,-1.000,-1.000,-1.000,-1.000,-1.000,-1.000,-1.000,-1.000,-1.000,-1.000,-1.000,-1.000,-1.000,-1.000,-1.000,-1.000,-1.000,-0.999,-0.999,-0.999,-0.999,-0.998,-0.998,-0.997,-0.996,-0.995,-0.993,-0.991,-0.989,-0.986,-0.982,-0.978,-0.972,-0.964,-0.955,-0.944,-0.930,-0.912,-0.890,-0.864,-0.831,-0.792,-0.745,-0.688,-0.623,-0.547,-0.461,-0.365,-0.261,-0.150,-0.036,0.079,0.193,0.301,0.402,0.494,0.577,0.649,0.711,0.763,0.808,0.844,0.874,0.899,0.919,0.935,0.948,0.959,0.967,0.974,0.979,0.984,0.987,0.990,0.992,0.994,0.995,0.996,0.997,0.998,0.998,0.999,0.999,0.999,1.000,1.000,1.000,1.000,1.000,1.000,1.000,1.000,1.000,1.000,1.000,1.000,1.000,1.000,1.000,1.000,1.000,1.000,1.000,0.999,0.999,0.999,0.998,0.998,0.997,0.997,0.996,0.994,0.993,0.991,0.988,0.985,0.981)
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.29
  let sy = 1.0
  let st = (paint: c.sub, thickness: 0.5pt)
  let yb = -1.35 * sy
  // 表向き・裏返しの帯
  for (t0, t1, up) in ((0, 9.75, true), (9.75, 26.95, false), (26.95, 40, true)) {
    rect((t0 * sx, yb), (t1 * sx, 1.35 * sy), fill: if up { white } else { c.gray-l }, stroke: none)
    content(((t0 + t1) / 2 * sx, 1.4 * sy), anchor: "south", lab(size: 8.5pt)[#if up [もとの向き] else [裏返った向き]])
  }
  line((0, 0), (40 * sx, 0), stroke: (paint: c.line, thickness: 0.6pt))
  line((0, yb), (41 * sx, yb), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, yb), (0, 1.45 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((41.3 * sx, yb), anchor: "west", lab(size: 8pt, fill: c.sub)[時刻])
  content((-0.1, 1.5 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[角速度])
  for (k, nm) in ((-1, [$-1$]), (0, [$0$]), (1, [$1$])) {
    line((-0.06, k * sy), (0.06, k * sy), stroke: st)
    content((-0.12, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub, nm))
  }
  line(..w1d.enumerate().map(((i, v)) => (i * 0.2 * sx, v * sy)), stroke: (paint: c.orange, thickness: 1pt, dash: "dashed"))
  line(..w2d.enumerate().map(((i, v)) => (i * 0.2 * sx, v * sy)), stroke: (paint: c.green, thickness: 1.5pt))
  content((3.2 * sx, 0.93 * sy), anchor: "north", lab(size: 8.5pt, fill: c.green)[$omega_2$])
  content((6.4 * sx, -0.75 * sy), anchor: "east", lab(size: 8.5pt, fill: c.orange)[$omega_1$])
})

// ── 第6章 ─────────────────────────────────────────────
// おもちゃのこま：質量 0.10 kg、支点から重心 0.040 m、I3 = 5.0e-5、支点のまわりの I1 = 2.0e-4、ω3 = 188 rad/s（1秒に30回転）
// 図6.2：軸を 50° で止めておいて放したときの、傾きの有効ポテンシャル（mJ）
#let top-ps = 9.4e-3
#let top-I1 = 2.0e-4
#let top-Mgd = 0.0392
#let Usweep(t) = calc.pow(top-ps * (calc.cos(50deg) - calc.cos(t * 1deg)), 2) / (2 * top-I1 * calc.pow(calc.sin(t * 1deg), 2)) * 1000
#let Ugrav(t) = top-Mgd * calc.cos(t * 1deg) * 1000
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.4
  let sy = 0.33
  let (x0, y0) = (43, 17.5)
  let X(t) = (t - x0) * sx
  let Y(u) = (u - y0) * sy
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, 0), (X(68.5), 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, Y(31)), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((X(68.7), 0), anchor: "west", lab(size: 8.5pt, fill: c.sub)[傾き $theta$])
  content((0, Y(31.2)), anchor: "south", lab(size: 8.5pt, fill: c.sub)[エネルギー（mJ）])
  for k in (45, 50, 55, 60, 65) {
    line((X(k), -0.06), (X(k), 0.06), stroke: st)
    content((X(k), -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k degree$])
  }
  for k in (20, 25, 30) {
    line((-0.06, Y(k)), (0.06, Y(k)), stroke: st)
    content((-0.12, Y(k)), anchor: "east", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  let pts = range(61).map(i => { let t = 50 + 9.215 * i / 60; (X(t), Y(Ugrav(t))) })
  // 横へ動く分（色をつけた部分：重力の線と谷の線のあいだ）
  let up = range(61).map(i => { let t = 50 + 9.215 * (60 - i) / 60; (X(t), Y(Ugrav(t) + Usweep(t))) })
  line(..pts, ..up, close: true, fill: c.orange-l, stroke: none)
  curve(t => (X(t), Y(Ugrav(t))), 44, 63, stroke: (paint: c.red, thickness: 1.1pt, dash: "dashed"))
  curve(t => (X(t), Y(Ugrav(t) + Usweep(t))), 44.6, 65.4, n: 140, stroke: (paint: c.ink, thickness: 1.4pt))
  let E = Ugrav(50)
  line((X(50), Y(E)), (X(59.215), Y(E)), stroke: (paint: c.purple, thickness: 1.2pt))
  for t in (50, 59.215) {
    line((X(t), Y(E)), (X(t), 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
    circle((X(t), Y(E)), radius: 0.07, fill: c.purple, stroke: none)
  }
  content((X(49.7), Y(E) - 0.12), anchor: "north-east", lab(size: 8.5pt, fill: c.purple)[放したところ])
  content((X(60.1), Y(E) - 0.02), anchor: "west", lab(size: 8.5pt, fill: c.purple)[ここまで沈む])
  circle((X(54.51), Y(Ugrav(54.51) + Usweep(54.51))), radius: 0.07, fill: c.ink, stroke: none)
  line((X(54.51), Y(E) + 0.12), (X(54.51), Y(Ugrav(54.51) + Usweep(54.51)) + 0.1), stroke: (paint: c.ink, thickness: 0.5pt))
  content((X(54.51), Y(E) + 0.15), anchor: "south", lab(size: 8.5pt)[谷の底])
  content((X(63.8), Y(30.2)), anchor: "east", lab(size: 8.5pt)[有効ポテンシャル])
  content((X(57.3), Y(19.6)), anchor: "east", lab(size: 8.5pt, fill: c.red)[重力の分だけ（破線）])
  content((X(60.0), Y(22.3)), anchor: "west", lab(size: 8.5pt, fill: c.orange)[横へ動く分])
})

// 図6.3：軸の先の3つの道筋。横は方角 φ（度）、縦は傾き θ（度、下ほど傾く）。はじめ θ = 50°、θ' = 0、φ' = 2、0、−4 rad/s
#let pA = ((0.0, 50.0), (0.5, 50.04), (0.9, 50.15), (1.5, 50.32), (2.0, 50.56), (2.6, 50.86), (3.3, 51.21), (4.1, 51.59), (5.0, 52.0), (5.9, 52.42), (6.9, 52.85), (8.1, 53.26), (9.3, 53.66), (10.6, 54.02), (11.9, 54.35), (13.3, 54.62), (14.8, 54.84), (16.3, 55.0), (17.8, 55.09), (19.3, 55.1), (20.9, 55.05), (22.4, 54.94), (23.9, 54.75), (25.3, 54.51), (26.7, 54.21), (28.0, 53.87), (29.3, 53.49), (30.4, 53.08), (31.5, 52.66), (32.5, 52.23), (33.4, 51.81), (34.3, 51.42), (35.0, 51.05), (35.6, 50.72), (36.2, 50.45), (36.8, 50.24), (37.3, 50.09), (37.7, 50.01), (38.2, 50.01), (38.7, 50.08), (39.2, 50.22), (39.7, 50.42), (40.3, 50.69), (40.9, 51.01), (41.6, 51.37), (42.5, 51.77), (43.4, 52.18), (44.3, 52.61), (45.4, 53.03), (46.6, 53.44), (47.8, 53.82), (49.1, 54.17), (50.5, 54.48), (52.0, 54.73), (53.4, 54.92), (54.9, 55.04), (56.5, 55.1), (58.0, 55.09), (59.5, 55.01), (61.0, 54.86), (62.5, 54.65), (63.9, 54.39), (65.3, 54.07), (66.6, 53.71), (67.8, 53.31), (68.9, 52.9), (70.0, 52.47), (70.9, 52.05), (71.8, 51.64), (72.6, 51.25), (73.3, 50.9), (73.9, 50.6), (74.5, 50.35), (75.0, 50.16), (75.5, 50.05), (75.9, 50.0), (76.4, 50.03), (76.9, 50.13), (77.4, 50.3), (77.9, 50.53), (78.5, 50.82), (79.2, 51.16), (80.0, 51.54), (80.8, 51.95), (81.8, 52.37), (82.8, 52.79), (83.9, 53.21), (85.1, 53.61), (86.4, 53.98), (87.7, 54.31), (89.1, 54.59), (90.6, 54.82), (92.1, 54.98), (93.6, 55.08), (95.1, 55.11), (96.7, 55.06), (98.2, 54.95), (99.7, 54.78), (101.1, 54.54), (102.5, 54.25), (103.9, 53.91), (105.1, 53.54), (106.3, 53.13), (107.4, 52.71), (108.4, 52.28), (109.3, 51.86), (110.2, 51.46), (110.9, 51.09), (111.6, 50.76), (112.2, 50.48), (112.7, 50.26), (113.2, 50.1), (113.7, 50.02), (114.1, 50.0), (114.6, 50.06), (115.1, 50.19), (115.6, 50.39), (116.2, 50.65), (116.8, 50.97), (117.5, 51.32), (118.3, 51.72), (119.2, 52.13), (120.2, 52.56), (121.3, 52.98), (122.4, 53.39), (123.7, 53.78), (125.0, 54.13), (126.3, 54.44), (127.8, 54.7), (129.3, 54.9), (130.8, 55.03), (132.3, 55.1), (133.8, 55.1), (135.3, 55.02), (136.8, 54.88), (138.3, 54.68), (139.7, 54.42), (141.1, 54.11), (142.4, 53.75), (143.6, 53.36), (144.8, 52.95))
#let pB = ((0.0, 50.0), (-0.9, 50.14), (-1.7, 50.55), (-2.4, 51.21), (-2.9, 52.1), (-3.1, 53.19), (-3.1, 54.44), (-2.8, 55.81), (-2.1, 57.25), (-1.2, 58.73), (0.0, 60.19), (1.5, 61.6), (3.3, 62.92), (5.3, 64.11), (7.4, 65.14), (9.8, 65.98), (12.2, 66.61), (14.8, 67.01), (17.3, 67.18), (19.9, 67.11), (22.5, 66.79), (25.0, 66.25), (27.4, 65.48), (29.6, 64.52), (31.7, 63.39), (33.5, 62.12), (35.1, 60.74), (36.5, 59.29), (37.5, 57.82), (38.3, 56.36), (38.7, 54.96), (38.9, 53.66), (38.7, 52.5), (38.3, 51.53), (37.7, 50.77), (36.9, 50.26), (36.0, 50.02), (35.1, 50.05), (34.3, 50.36), (33.5, 50.93), (32.9, 51.74), (32.6, 52.75), (32.5, 53.95), (32.8, 55.28), (33.3, 56.69), (34.1, 58.16), (35.2, 59.63), (36.6, 61.07), (38.3, 62.42), (40.2, 63.67), (42.3, 64.76), (44.5, 65.68), (47.0, 66.39), (49.5, 66.89), (52.0, 67.15), (54.6, 67.16), (57.2, 66.94), (59.7, 66.48), (62.2, 65.8), (64.5, 64.91), (66.6, 63.84), (68.5, 62.62), (70.2, 61.28), (71.7, 59.85), (72.8, 58.39), (73.7, 56.92), (74.3, 55.49), (74.5, 54.14), (74.5, 52.92), (74.2, 51.88), (73.7, 51.03), (72.9, 50.43), (72.1, 50.08), (71.2, 50.01), (70.3, 50.21), (69.5, 50.68), (68.8, 51.4), (68.4, 52.34), (68.2, 53.47), (68.3, 54.75), (68.7, 56.14), (69.4, 57.6), (70.5, 59.07), (71.7, 60.52), (73.3, 61.92), (75.1, 63.21), (77.1, 64.36), (79.4, 65.35), (81.7, 66.14), (84.2, 66.72), (86.7, 67.07), (89.3, 67.19), (91.9, 67.05), (94.5, 66.68), (97.0, 66.09), (99.3, 65.28), (101.5, 64.27), (103.5, 63.11), (105.3, 61.81), (106.8, 60.41), (108.1, 58.95), (109.1, 57.48), (109.8, 56.03), (110.2, 54.64), (110.2, 53.37), (110.0, 52.26), (109.6, 51.33), (108.9, 50.63), (108.1, 50.18), (107.2, 50.0), (106.3, 50.1), (105.5, 50.47), (104.8, 51.09), (104.2, 51.95), (104.0, 53.02), (103.9, 54.25), (104.2, 55.6), (104.8, 57.03), (105.7, 58.51), (106.9, 59.97), (108.4, 61.39), (110.1, 62.72), (112.0, 63.94), (114.2, 64.99), (116.5, 65.86), (118.9, 66.53), (121.5, 66.97), (124.0, 67.17), (126.6, 67.13), (129.2, 66.85), (131.7, 66.34), (134.1, 65.61), (136.4, 64.68), (138.5, 63.57), (140.3, 62.32), (142.0, 60.95), (143.4, 59.52), (144.4, 58.04), (145.2, 56.58), (145.7, 55.16), (145.9, 53.85))
#let pC = ((0.0, 50.0), (0.0, 50.07), (0.0, 50.27), (0.1, 50.6), (0.3, 51.05), (0.7, 51.61), (1.1, 52.24), (1.7, 52.95), (2.5, 53.7), (3.4, 54.47), (4.5, 55.24), (5.7, 56.0), (7.1, 56.71), (8.6, 57.36), (10.2, 57.94), (12.0, 58.42), (13.8, 58.79), (15.6, 59.05), (17.5, 59.19), (19.4, 59.21), (21.3, 59.09), (23.2, 58.86), (25.0, 58.51), (26.8, 58.05), (28.4, 57.49), (29.9, 56.85), (31.4, 56.15), (32.6, 55.41), (33.7, 54.63), (34.7, 53.86), (35.5, 53.1), (36.1, 52.39), (36.6, 51.73), (36.9, 51.16), (37.2, 50.69), (37.3, 50.33), (37.3, 50.1), (37.4, 50.0), (37.4, 50.04), (37.4, 50.22), (37.5, 50.52), (37.6, 50.95), (37.9, 51.48), (38.4, 52.1), (38.9, 52.8), (39.7, 53.54), (40.5, 54.31), (41.6, 55.08), (42.8, 55.84), (44.1, 56.56), (45.6, 57.23), (47.2, 57.82), (48.9, 58.32), (50.7, 58.72), (52.6, 59.01), (54.5, 59.17), (56.4, 59.21), (58.3, 59.13), (60.2, 58.92), (62.0, 58.59), (63.8, 58.15), (65.4, 57.61), (67.0, 56.99), (68.4, 56.3), (69.7, 55.57), (70.9, 54.8), (71.9, 54.02), (72.7, 53.26), (73.4, 52.53), (73.9, 51.87), (74.2, 51.28), (74.5, 50.78), (74.6, 50.4), (74.7, 50.14), (74.7, 50.01), (74.7, 50.02), (74.7, 50.17), (74.8, 50.45), (75.0, 50.85), (75.2, 51.36), (75.6, 51.97), (76.1, 52.64), (76.8, 53.38), (77.7, 54.14), (78.7, 54.92), (79.9, 55.68), (81.2, 56.42), (82.7, 57.09), (84.2, 57.7), (85.9, 58.23), (87.7, 58.65), (89.5, 58.96), (91.4, 59.15), (93.3, 59.21), (95.2, 59.16), (97.1, 58.97), (99.0, 58.67), (100.7, 58.25), (102.4, 57.74), (104.0, 57.13), (105.5, 56.46), (106.8, 55.73), (108.0, 54.96), (109.0, 54.19), (109.9, 53.42), (110.6, 52.68), (111.1, 52.0), (111.5, 51.39), (111.8, 50.88), (112.0, 50.47), (112.0, 50.18), (112.1, 50.03), (112.1, 50.01), (112.1, 50.13), (112.1, 50.38), (112.3, 50.76), (112.5, 51.24), (112.9, 51.83), (113.4, 52.5), (114.0, 53.22), (114.9, 53.98), (115.8, 54.75), (117.0, 55.52), (118.3, 56.26), (119.7, 56.96), (121.2, 57.58), (122.9, 58.12), (124.7, 58.57), (126.5, 58.9), (128.4, 59.12), (130.3, 59.21), (132.2, 59.18), (134.1, 59.02), (135.9, 58.74), (137.7, 58.35), (139.4, 57.85), (141.0, 57.27), (142.5, 56.6), (143.9, 55.88), (145.1, 55.13), (146.2, 54.35))
#let fig63 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.066
  let sy = 0.066
  let top = 1.55
  let row(k, pts, title) = {
    let y0 = -k * top
    let Y(t) = y0 - (t - 50) * sy
    line((-0.3, y0), (150 * sx, y0), stroke: (paint: c.line, thickness: 0.6pt, dash: "dashed"))
    content((-0.4, y0), anchor: "east", lab(size: 8pt, fill: c.sub)[$50 degree$])
    line(..pts.filter(((p, t)) => p <= 148).map(((p, t)) => (p * sx, Y(t))), stroke: (paint: c.blue, thickness: 1.3pt))
    circle((0, y0), radius: 0.07, fill: c.ink, stroke: none)
    content((150 * sx + 0.25, y0 - 0.35), anchor: "west", lab(size: 8.5pt, al: left, w: 3.0cm, title))
  }
  row(0, pA, [進む向きへ押す\ 波の形])
  row(0.75, pC, [そっと放す\ とがった形])
  row(1.75, pB, [逆向きへ押す\ 輪の形])
  let yb = -1.75 * top - 1.45
  line((-0.3, yb), (150 * sx, yb), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((150 * sx + 0.12, yb), anchor: "west", lab(size: 8.5pt, fill: c.sub)[軸の方角 $phi$])
  for k in (0, 45, 90, 135) {
    line((k * sx, yb - 0.06), (k * sx, yb + 0.06), stroke: (paint: c.sub, thickness: 0.5pt))
    content((k * sx, yb - 0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k degree$])
  }
})

// 図2.1：ばねにつないだ台車を1秒遅く放す。右では時刻の原点を各実験の開始にとる。
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for (i, label) in ([時刻], [放してからの時間]).enumerate() {
    let ox = 6.5 * i
    let axis = (paint: c.sub, thickness: 0.5pt)
    line((ox, -0.85), (ox, 0.98), stroke: axis)
    line((ox, 0), (ox + 5.4, 0), stroke: axis)
    for j in range(2) {
      let start = if i == 0 { j } else { 0 }
      let f(t) = (ox + 1.04 * (t + start), 0.72 * calc.cos(90deg * t))
      if j == 0 { curve(f, 0, 4, stroke: (paint: c.blue, thickness: 1.6pt)) }
      else { curve(f, 0, 4, stroke: (paint: c.orange, thickness: 1pt, dash: "dashed")) }
    }
    content((ox + 2.65, -1.18), lab[#label])
    content((ox - 0.12, 0.76), anchor: "east", lab[位置])
  }
  line((0, 1.16), (1.04, 1.16), stroke: c.sub + 0.6pt, mark: (start: "stealth", end: "stealth", scale: 0.35))
  content((0.52, 1.5), lab[1 s])
})

// 図6.1：図6.3と同じ数値解。1区間は0.004秒。
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 50deg
  let tip = (2.75 * calc.sin(a), 2.75 * calc.cos(a))
  line((0, 0), (0, 2.1), stroke: (paint: c.sub, dash: "dashed", thickness: 0.5pt))
  line((0, 0), (2.1, 0), stroke: c.sub + 0.5pt)
  line((0, 0), tip, stroke: c.blue + 1.3pt)
  line((0, 0), (0.65, 1.36), (1.45, 0.4), close: true, fill: c.blue-l, stroke: c.blue + 0.8pt)
  circle(tip, radius: 0.08, fill: c.orange, stroke: none)
  content((0.4, 1.89), anchor: "west", lab[$50 degree$])
  content((2.33, 1.77), anchor: "west", lab[軸先])
  let pos(p) = (5.0 + p.at(0) * 0.48, 2.15 - (p.at(1) - 50) * 0.48)
  line(..pC.slice(0, 9).map(pos), stroke: c.orange + 1.25pt)
  for (j, name) in ((0, [直前]), (4, [直後　0.016 s]), (8, [少し後　0.032 s])) {
    let (x, y) = pos(pC.at(j))
    circle((x, y), radius: 0.075, fill: c.orange, stroke: none)
    let yy = if j == 0 { 2.35 } else if j == 4 { 1.46 } else { 0.37 }
    line((x + 0.12, y), (7, yy), stroke: c.sub + 0.5pt)
    content((7.2, yy), anchor: "west", lab[#name])
  }
})
