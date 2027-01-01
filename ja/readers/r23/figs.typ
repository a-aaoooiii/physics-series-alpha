// 読み物第23巻の図（CeTZ）
// 曲線はすべて式から描く。式と、図に書いた数は checks/check_r23.py で確かめる。
// 色の意味は本編第23巻と同じ：電場＝青、磁場＝緑、光の進む向きと山の目印＝赤、力＝紫、かたまりの形と吸収＝橙。
// 可視光の帯（図1.4）と、赤い光・青い光（図6.2）だけは、光の色そのものを使う。
// 章のファイルからは、使う図の名前だけを import する（companion.typ の部品を上書きしないように）。

#import "@preview/cetz:0.5.3"
#import "/template/common/physics.typ": c
#import "/template/common/figs.typ": arr, curve, lab, xy-axes, fplot

// 手前向きの矢印（◎）と、奥向きの矢印（⊗）
#let outof(p, col, r: 0.12) = {
  import cetz.draw: *
  circle(p, radius: r, fill: white, stroke: (paint: col, thickness: 0.9pt))
  circle(p, radius: r * 0.33, fill: col, stroke: none)
}
#let into(p, col, r: 0.12) = {
  import cetz.draw: *
  circle(p, radius: r, fill: white, stroke: (paint: col, thickness: 0.9pt))
  let d = r * 0.7
  line((p.at(0) - d, p.at(1) - d), (p.at(0) + d, p.at(1) + d), stroke: (paint: col, thickness: 0.8pt))
  line((p.at(0) - d, p.at(1) + d), (p.at(0) + d, p.at(1) - d), stroke: (paint: col, thickness: 0.8pt))
}

// ── 見取り図（はじめに図0.1、おわりに図0.2）─────────────────
// route: true のとき、この巻でたどった道を、章の番号つきの太い線で重ねる
#let map-draw(route: false) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let hh = 0.36
  let node(p, w, body, col, fc) = {
    rect((p.at(0) - w, p.at(1) - hh), (p.at(0) + w, p.at(1) + hh), radius: 0.12, fill: fc, stroke: (paint: col, thickness: 1pt))
    content(p, text(size: 9pt, weight: "bold", fill: col, body))
  }
  // 上の段（真空）と下の段（物質の中）の地
  rect((-0.35, -1.2), (13.75, 1.75), fill: c.gray-l, stroke: none, radius: 0.12)
  rect((-0.35, -3.4), (13.75, -1.32), fill: c.blue-l.lighten(35%), stroke: none, radius: 0.12)
  content((-0.2, 1.62), anchor: "north-west", lab(size: 8.5pt, fill: c.sub)[真空])
  content((-0.2, -3.28), anchor: "south-west", lab(size: 8.5pt, fill: c.sub)[物質の中])
  let M = (1.35, -0.65)
  let E = (1.35, 0.85)
  let W = (5.9, 0.1)
  let P = (11.95, 0.85)
  let Q = (11.95, -0.65)
  let D = (5.9, -2.45)
  let N = (9.35, -2.45)
  let U = (12.8, -2.45)
  let st = (paint: c.sub, thickness: 0.8pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  if route {
    let rt = (paint: c.purple.transparentize(45%), thickness: 5pt, cap: "round")
    line((2.75, 0.1), (4.7, 0.1), stroke: rt)
    line((7.1, 0.25), (10.3, 0.85), stroke: rt)
    line((7.1, -0.05), (10.3, -0.65), stroke: rt)
    line((5.6, -0.26), (5.6, -2.09), stroke: rt)
    line((6.2, -2.09), (6.2, -0.26), stroke: rt)
    line((7.25, -2.45), (8.25, -2.45), stroke: rt)
    line((10.45, -2.45), (12.0, -2.45), stroke: rt)
  }
  // 電場と磁場の支え合い
  line((0.48, 0.45), (0.48, -0.25), stroke: st, mark: mk)
  line((2.22, -0.25), (2.22, 0.45), stroke: st, mark: mk)
  content((1.35, 0.1), lab(size: 8pt)[渦をつくる])
  node(E, 1.05, [変わる電場], c.blue, c.blue-l)
  node(M, 1.05, [変わる磁場], c.green, c.green-l)
  // 2つを囲むかっこ
  line((2.52, 1.2), (2.66, 1.2), (2.66, -1.0), (2.52, -1.0), stroke: st)
  line((2.66, 0.1), (4.72, 0.1), stroke: st, mark: mk)
  content((3.67, 0.2), anchor: "south", lab(size: 8pt)[進める速さは])
  content((3.67, 0.0), anchor: "north", lab(size: 8pt)[1つだけ])
  node(W, 1.15, [光（電磁波）], c.red, c.red-l)
  line((7.1, 0.25), (10.28, 0.85), stroke: st, mark: mk)
  content((8.25, 0.76), anchor: "south", lab(size: 8pt)[進む向きに垂直])
  line((7.1, -0.05), (10.28, -0.65), stroke: st, mark: mk)
  content((8.25, -0.5), anchor: "north", lab(size: 8pt)[運んで、押す])
  node(P, 1.6, [横波と偏光], c.ink, white)
  node(Q, 1.6, [エネルギーと運動量], c.purple, c.purple-l)
  // 物質へ
  line((5.6, -0.3), (5.6, -2.05), stroke: st, mark: mk)
  content((5.5, -1.62), anchor: "east", lab(size: 8pt)[電子をゆさぶる])
  line((6.2, -2.05), (6.2, -0.3), stroke: st, mark: mk)
  content((6.3, -1.62), anchor: "west", lab(size: 8pt)[波を出して足される])
  node(D, 1.3, [揺れる電子], c.ink, white)
  line((7.25, -2.45), (8.23, -2.45), stroke: st, mark: mk)
  content((7.72, -2.57), anchor: "north", lab(size: 8pt)[共鳴])
  node(N, 1.08, [屈折率と吸収], c.orange, c.orange-l)
  line((10.46, -2.45), (12.01, -2.45), stroke: st, mark: mk)
  content((11.22, -2.57), anchor: "north", lab(size: 8pt)[色ごとの])
  content((11.22, -2.88), anchor: "north", lab(size: 8pt)[速さの違い])
  node(U, 0.75, [パルス], c.orange, c.orange-l)
  if route {
    let tag(p, n) = {
      circle(p, radius: 0.2, fill: c.purple, stroke: none)
      content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
    }
    tag((3.67, 0.82), 1)
    tag((9.75, 1.12), 2)
    tag((9.75, -0.95), 3)
    tag((5.9, -1.05), 4)
    tag((7.72, -2.1), 5)
    tag((11.22, -2.1), 6)
  }
})
#let figmap = map-draw(route: false)
#let figmap2 = map-draw(route: true)

// ── 第1章 ─────────────────────────────────────────────
// 図1.1：右へ速さ v で進む電場と磁場の先頭と、目印の枠
// (a) 横から（右 = z、上 = x、手前 = y）。電場は上向き、磁場は手前向き。
// (b) 上から（右 = z、下 = y、手前 = x）。電場は手前向き、磁場は図の下向き。
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let zf = 3.5     // 先頭の位置
  let H = 2.6
  let panel(ox, title, side) = {
    rect((ox, 0), (ox + zf, H), fill: if side { c.blue-l } else { c.green-l }, stroke: none)
    line((ox + zf, -0.1), (ox + zf, H + 0.1), stroke: (paint: c.red, thickness: 1.2pt))
    for i in range(5) {
      let x = ox + 0.3 + i * 0.72
      if side {
        arr((x, 0.2), (x, H - 0.2), color: c.blue, w: 1pt, s: 0.5)
        if i < 4 { for y in (0.65, 1.3, 1.95) { outof((x + 0.33, y), c.green, r: 0.1) } }
      } else {
        arr((x, H - 0.2), (x, 0.2), color: c.green, w: 1pt, s: 0.5)
        if i < 4 { for y in (0.65, 1.3, 1.95) { outof((x + 0.33, y), c.blue, r: 0.1) } }
      }
    }
    // 枠
    rect((ox + 2.28, 0.4), (ox + 5.45, H - 0.4), stroke: (paint: c.ink, thickness: 1.3pt, dash: "densely-dashed"))
    line((ox + 2.28, 0.4), (ox + 2.28, H - 0.4), stroke: (paint: if side { c.blue } else { c.green }, thickness: 2.6pt))
    arr((ox + zf + 0.05, H + 0.02), (ox + zf + 1.1, H + 0.02), color: c.red, w: 1.1pt)
    content((ox + zf + 1.15, H + 0.02), anchor: "west", lab(size: 8.5pt, fill: c.red)[速さ $v$])
    content((ox + zf + 0.98, 1.3), lab(size: 8pt, fill: c.sub)[まだ何もない])
    content((ox + 5.53, 1.3), anchor: "west", lab(size: 8pt)[1 m])
    content((ox + 2.8, -0.28), anchor: "north", lab(size: 8.5pt)[#title])
  }
  panel(0, [横から見た図（縦の枠）], true)
  panel(7.6, [上から見た図（水平な枠）], false)
})

// 図1.2：E = 300 V/m のとき、2つの条件が出す磁場。1つ目 B = E/v（実線）、2つ目 B = μ₀ε₀vE（破線）
// 横軸は速さ（10⁸ m/s）、縦軸は磁場（10⁻⁶ T）。2.99792…で交わる
#let C12 = 2.99792458
#let B12a(v) = 3 / v
#let B12b(v) = 3 * v / (C12 * C12)
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.25, 0.95)
  xy-axes(x1: 6.3, y1: 3.2, sx: sx, sy: sy, xt: (1, 2, 3, 4, 5, 6), yt: (1, 2, 3), xl: [速さ $v$（$10^8$~m/s）], yl: [磁場 $B$（$10^(-6)$~T）])
  fplot(B12a, 0.93, 6.4, sx: sx, sy: sy, stroke: (paint: c.green, thickness: 1.3pt))
  fplot(B12b, 0, 6.4, sx: sx, sy: sy, stroke: (paint: c.green, thickness: 1.3pt, dash: "dashed"))
  content((1.2 * sx, 2.95 * sy), anchor: "west", lab(size: 8pt, fill: c.green)[ファラデーの法則が求める磁場 $E \/ v$])
  content((6.4 * sx, 2.28 * sy), anchor: "south-east", lab(size: 8pt, fill: c.green)[電場の変化がつくる磁場 $mu_0 epsilon_0 v E$])
  // 足りない・余る
  for (v, name, dx, an) in ((1, [足りない], 0.1, "west"), (6, [余る], -0.1, "east")) {
    line((v * sx, B12a(v) * sy), (v * sx, B12b(v) * sy), stroke: (paint: c.ink, thickness: 0.7pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.4))
    content((v * sx + dx, 1.25 * sy), anchor: an, lab(size: 8pt)[#name])
  }
  circle((C12 * sx, B12a(C12) * sy), radius: 0.09, fill: c.red, stroke: none)
  line((C12 * sx, 1.5 * sy), (C12 * sx, B12a(C12) * sy + 0.12), stroke: (paint: c.red, thickness: 0.6pt))
  content((C12 * sx, 1.55 * sy), anchor: "south", lab(size: 8.5pt, fill: c.red)[ここだけ合う])
})

// 図1.3：2つの波を同じ長さだけ平行移動する。赤い点は各波形の同じ部分。
#let fig13 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let dx = 4.7
  for (y, step) in ((2.25, true), (0, false)) {
    line((-2, y), (dx + 2, y), stroke: 0.55pt + c.sub)
    for x in (0, dx) {
      let st = if x == 0 { (paint: c.blue, thickness: 1pt, dash: "dashed") } else { 1.15pt + c.blue }
      if step {
        line((x - 2, y), (x - 1, y), (x - 1, y + 0.94), (x + 1, y + 0.94), (x + 1, y), (x + 2, y), stroke: st)
      } else {
        curve(t => (x + t, y + 0.47 * (1 + calc.cos(calc.pi * t / 2))), -2, 2, stroke: st)
      }
      circle((x, y + 0.94), radius: 0.083, stroke: none, fill: c.red)
    }
    arr((0, y + 1.23), (dx, y + 1.23), w: 0.85pt, color: c.red)
    content((dx / 2, y + 1.56), lab(fill: c.red)[3 m])
  }
  content((0, -0.44), lab[初め])
  content((dx, -0.44), lab[10 ns 後])
})

// 図1.4：電磁波の波長の目安（本編図1.1 と同じ帯と目盛り）。横軸は波長の常用対数、1けた 0.72 cm
#let fig14 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let u = 0.72
  let X(e) = (e + 12) * u
  let h = 0.55
  for (e0, e1, col, name) in (
    (-12.6, -11, c.purple, [γ線]),
    (-11, -8, c.blue, [X線]),
    (-8, -6.42, c.purple.lighten(30%), [紫外線]),
    (-6.11, -4, c.red, [赤外線]),
    (-4, 3, c.orange, [電波]),
  ) {
    rect((X(e0), 0), (X(e1), h), fill: col.lighten(78%), stroke: (paint: col, thickness: 0.6pt))
    content(((X(e0) + X(e1)) / 2, h / 2), anchor: "center", lab(size: 8pt, fill: col.darken(10%))[#name])
  }
  let vis = gradient.linear((rgb("#6b3fa0"), 0%), (rgb("#2456d6"), 24%), (rgb("#1fb3c8"), 35%), (rgb("#3fb54a"), 46%), (rgb("#f2d41f"), 59%), (rgb("#ee8a1d"), 66%), (rgb("#d62a1e"), 77%), (rgb("#a81616"), 100%))
  rect((X(-6.42), 0), (X(-6.11), h), fill: vis, stroke: (paint: c.ink, thickness: 0.4pt))
  let gx = calc.log(530e-9)
  line((X(gx), h), (X(gx), h + 0.4), stroke: (paint: c.sub, thickness: 0.5pt))
  content((X(gx), h + 0.45), anchor: "south", lab(size: 8pt)[目に見える光（緑は 530 nm）])
  let fx = calc.log(3.75)
  line((X(fx), h), (X(fx), h + 0.4), stroke: (paint: c.sub, thickness: 0.5pt))
  content((X(fx), h + 0.45), anchor: "south", lab(size: 8pt)[FM 放送（3.8 m）])
  line((X(-12.6), 0), (X(3), 0), stroke: (paint: c.ink, thickness: 0.6pt))
  for (e, t) in ((-12, [1 pm]), (-9, [1 nm]), (-6, [1 μm]), (-3, [1 mm]), (0, [1 m]), (3, [1 km])) {
    line((X(e), 0), (X(e), -0.12), stroke: (paint: c.ink, thickness: 0.6pt))
    content((X(e), -0.18), anchor: "north", lab(size: 8pt)[#t])
  }
  for e in range(-12, 4) { line((X(e), 0), (X(e), -0.06), stroke: (paint: c.ink, thickness: 0.4pt)) }
  content((X(-12.6), -0.72), anchor: "north-west", lab(size: 8pt, fill: c.sub)[波長が短い])
  content((X(3), -0.72), anchor: "north-east", lab(size: 8pt, fill: c.sub)[波長が長い])
})

// ── 第2章 ─────────────────────────────────────────────
// 図2.1：z の向きに進む平面電磁波のある時刻の姿（本編図2.1 と同じ向き）。電場は上、磁場は手前（左下へ斜めに描く）
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let L = 8.2
  let lam = 4.0
  let Ea = 1.0
  let Ba = 0.85
  let oy = (-0.5, -0.32)
  let P(x, y, z) = (z + y * oy.at(0), x + y * oy.at(1))
  line(P(0, 0, -0.2), P(0, 0, L + 0.3), stroke: (paint: c.ink, thickness: 0.6pt), mark: (end: "stealth", fill: c.ink, scale: 0.5))
  let n = 27
  for i in range(n + 1) {
    let z = 0.15 + i * (L - 0.3) / n
    let ph = calc.cos(2 * calc.pi * z / lam)
    if calc.abs(ph) > 0.12 {
      line(P(0, 0, z), P(Ea * ph, 0, z), stroke: (paint: c.blue, thickness: 0.6pt), mark: (end: "stealth", fill: c.blue, scale: 0.3))
      line(P(0, 0, z), P(0, Ba * ph, z), stroke: (paint: c.green, thickness: 0.6pt), mark: (end: "stealth", fill: c.green, scale: 0.3))
    }
  }
  curve(z => P(Ea * calc.cos(2 * calc.pi * z / lam), 0, z), 0.15, L - 0.15, n: 130, stroke: (paint: c.blue, thickness: 0.9pt))
  curve(z => P(0, Ba * calc.cos(2 * calc.pi * z / lam), z), 0.15, L - 0.15, n: 130, stroke: (paint: c.green, thickness: 0.9pt, dash: "dashed"))
  content(P(Ea + 0.1, 0, 4.0), anchor: "south", lab(size: 8.5pt, fill: c.blue)[電場])
  content(P(0, Ba + 0.3, 4.0), anchor: "north", lab(size: 8.5pt, fill: c.green)[磁場])
  arr(P(1.35, 0, 5.2), P(1.35, 0, 7.0), color: c.red, w: 1.1pt, s: 0.5)
  content(P(1.45, 0, 6.1), anchor: "south", lab(size: 8.5pt, fill: c.red)[進む向き（速さ $c$）])
  // 同時に 0 になるところ
  circle(P(0, 0, 3.0), radius: 0.06, fill: c.ink, stroke: none)
  line(P(0, 0, 3.0), P(-1.25, 0, 3.0), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  content(P(-1.28, 0, 3.0), anchor: "north", lab(size: 8pt)[どちらも0])
})

// 図2.2：ある場所での時間変化。左：進む波（E = cos ωt、cB = cos ωt）。
// 右：行きと帰りを重ねた定在波で kz = π/4 のところ（E ∝ sin ωt、cB ∝ cos ωt。大きさは同じ）。
// 線が重なって見えなくならないように、磁場の縦の目盛りは 0.7 倍で描く
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.62
  let panel(ox, fe, fb, title) = {
    group({
      translate((ox, 0))
      line((-0.15, 0), (5.35, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
      content((5.4, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[時刻])
      line((0, -1.05), (0, 1.2), stroke: (paint: c.sub, thickness: 0.5pt))
      curve(t => (t * sx, 0.95 * fe(t)), 0, 8.2, n: 160, stroke: (paint: c.blue, thickness: 1.2pt))
      curve(t => (t * sx, 0.665 * fb(t)), 0, 8.2, n: 160, stroke: (paint: c.green, thickness: 1.2pt, dash: "dashed"))
      content((2.6, 1.35), anchor: "south", lab(size: 8.5pt)[#title])
    })
  }
  panel(0, t => calc.cos(t), t => calc.cos(t), [1つの向きに進む波])
  panel(7.2, t => calc.sin(t), t => calc.cos(t), [行きと帰りを重ねた定在波])
  content((0.25, 1.0), anchor: "south-west", lab(size: 8pt, fill: c.blue)[電場])
  content((1.05, -0.62), anchor: "north-east", lab(size: 8pt, fill: c.green)[磁場])
  content((7.2 + calc.pi / 2 * sx + 0.45, 0.85), anchor: "south-west", lab(size: 8pt, fill: c.blue)[電場])
  content((7.2 + calc.pi * sx, -0.75), anchor: "north", lab(size: 8pt, fill: c.green)[磁場])
  // 山のずれ
  let y = -1.25
  line((7.2 + calc.pi / 2 * sx, 0.95), (7.2 + calc.pi / 2 * sx, y), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  line((7.2, -1.05), (7.2, y), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  line((7.2, y), (7.2 + calc.pi / 2 * sx, y), stroke: (paint: c.ink, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((7.2 + calc.pi / 2 * sx + 0.1, y), anchor: "west", lab(size: 8pt)[4分の1周期])
})

// 図2.3：波が向かってくる側から見た、電場の先端の動き。横 cos ωt、縦 cos(ωt − δ)、大きさはどちらも 1。
// 点は 12 分の 1 周期ごと。δ = 0、π/2（4分の1周期）、π/3（6分の1周期）
#let fig23 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let r = 1.0
  let panel(ox, title, sub, dl, line-only) = {
    let ax = (paint: c.sub, thickness: 0.5pt)
    line((ox - 1.35, 0), (ox + 1.4, 0), stroke: ax, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((ox, -1.35), (ox, 1.4), stroke: ax, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((ox + 1.45, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[横])
    content((ox, 1.45), anchor: "south", lab(size: 8pt, fill: c.sub)[縦])
    let g(t) = (ox + r * calc.cos(t), r * calc.cos(t - dl))
    curve(g, 0, 2 * calc.pi, n: 120, stroke: (paint: c.blue, thickness: 0.9pt))
    for i in range(12) { circle(g(i * calc.pi / 6), radius: 0.045, fill: c.blue, stroke: none) }
    if not line-only {
      line(g(2.62), g(2.76), stroke: (paint: c.blue, thickness: 1pt), mark: (end: "stealth", fill: c.blue, scale: 0.6))
    }
    let a = if line-only { 0 } else { calc.pi / 6 }
    arr((ox, 0), g(a), color: c.blue, w: 1.2pt, s: 0.5)
    content((ox, -1.5), anchor: "north", lab(size: 8.5pt)[#title])
    content((ox, -1.88), anchor: "north", lab(size: 8pt, fill: c.sub)[#sub])
  }
  panel(0, [ずれなし], [直線偏光], 0, true)
  panel(4.3, [縦が4分の1周期遅れ], [円偏光], calc.pi / 2, false)
  panel(8.6, [縦が6分の1周期遅れ], [楕円偏光], calc.pi / 3, false)
})

// 図2.4：直交した2枚の偏光板（上）と、あいだに 45° の1枚をはさんだもの（下）。光は左から右へ進む。
// 円の中は、進む向きから見た電場の揺れ（矢印の長さは振幅 1、0.71、0.5 に比例）
#let fig24 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let plate(x, y, ang, name) = {
    // 透過軸の向きの縞
    let s = 0.55
    rect((x - s, y - s), (x + s, y + s), fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.8pt), radius: 2pt)
    let (ux, uy) = (calc.cos(ang), calc.sin(ang))
    for k in (-2, -1, 0, 1, 2) {
      let o = k * 0.17
      let L = if ang == 45deg { 0.66 - calc.abs(o) } else { 0.46 }
      line((x - ux * L - uy * o, y - uy * L + ux * o), (x + ux * L - uy * o, y + uy * L + ux * o), stroke: (paint: c.sub, thickness: 0.6pt))
    }
    content((x, y - s - 0.08), anchor: "north", lab(size: 8pt)[#name])
  }
  let light(x, y, ang, a, name) = {
    circle((x, y), radius: 0.6, fill: white, stroke: (paint: c.line, thickness: 0.6pt))
    if a > 0 {
      let (ux, uy) = (calc.cos(ang) * a * 0.55, calc.sin(ang) * a * 0.55)
      line((x - ux, y - uy), (x + ux, y + uy), stroke: (paint: c.blue, thickness: 1.5pt), mark: (start: "stealth", end: "stealth", fill: c.blue, scale: 0.42))
    }
    content((x, y - 0.68), anchor: "north", lab(size: 8pt, fill: c.blue)[#name])
  }
  let go(x0, x1, y) = arr((x0, y), (x1, y), color: c.red, w: 0.8pt, s: 0.4)
  let (y1, y2) = (2.4, 0)
  go(-0.65, -0.05, y1)
  plate(0.6, y1, 0deg, [1枚目])
  go(1.25, 1.7, y1)
  light(2.4, y1, 0deg, 1, [振幅 1])
  go(3.1, 9.0, y1)
  plate(9.65, y1, 90deg, [2枚目])
  go(10.3, 10.75, y1)
  light(11.45, y1, 0deg, 0, [振幅 0])
  go(-0.65, -0.05, y2)
  plate(0.6, y2, 0deg, [1枚目])
  go(1.25, 1.7, y2)
  light(2.4, y2, 0deg, 1, [振幅 1])
  go(3.1, 4.4, y2)
  plate(5.05, y2, 45deg, [はさんだ1枚])
  go(5.7, 6.3, y2)
  light(7.0, y2, 45deg, calc.cos(45deg), [振幅 0.71])
  go(7.7, 9.0, y2)
  plate(9.65, y2, 90deg, [2枚目])
  go(10.3, 10.75, y2)
  light(11.45, y2, 90deg, 0.5, [振幅 0.5])
})

// ── 第3章 ─────────────────────────────────────────────
// 図3.1：光の中の電子。電場の力で上下に動く電子に、磁場から、いつも光の進む向きの力がはたらく。
// 左：電場は上、磁場は手前、電子は下へ。右（半周期後）：電場は下、磁場は奥、電子は上へ。
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let panel(ox, s, title) = {
    rect((ox - 2.35, -1.45), (ox + 3.65, 1.5), fill: none, stroke: (paint: c.line, thickness: 0.6pt), radius: 3pt)
    // 光の進む向き
    arr((ox - 2.2, 1.15), (ox - 1.0, 1.15), color: c.red, w: 1.1pt)
    content((ox - 0.92, 1.15), anchor: "west", lab(size: 8pt, fill: c.red)[光の進む向き])
    // 電場
    arr((ox - 1.75, -0.6 * s), (ox - 1.75, 0.6 * s), color: c.blue, w: 1.3pt)
    content((ox - 1.75, -0.85), anchor: "north", lab(size: 8pt, fill: c.blue)[電場])
    // 磁場
    if s > 0 { outof((ox - 0.85, 0), c.green, r: 0.17) } else { into((ox - 0.85, 0), c.green, r: 0.17) }
    content((ox - 0.85, -0.85), anchor: "north", lab(size: 8pt, fill: c.green)[磁場])
    // 電子
    circle((ox + 0.35, 0), radius: 0.2, fill: white, stroke: (paint: c.ink, thickness: 1pt))
    content((ox + 0.35, 0), lab(size: 9pt)[$-$])
    arr((ox + 0.35, -0.24 * s), (ox + 0.35, -0.85 * s), color: c.ink, w: 1.2pt)
    content((ox + 0.47, -0.66 * s), anchor: "west", lab(size: 8pt)[電子の速度])
    arr((ox + 0.6, 0), (ox + 1.45, 0), color: c.purple, w: 1.6pt, s: 0.6)
    content((ox + 1.5, 0), anchor: "west", lab(size: 8pt, fill: c.purple)[磁場からの力])
    content((ox + 0.65, -1.6), anchor: "north", lab(size: 8.5pt)[#title])
  }
  panel(0, 1, [ある瞬間])
  panel(6.6, -1, [半周期あと])
})

// 図3.2：面に垂直に当たる光（本編図4.1 と同じ）。力（紫）の長さの比は 1：2
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let panel(ox, refl) = {
    rect((ox + 2.6, -1.0), (ox + 2.85, 1.0), fill: if refl { c.sub.lighten(60%) } else { c.ink.lighten(30%) }, stroke: (paint: c.ink, thickness: 0.6pt))
    for yy in (-0.55, 0.0, 0.55) {
      arr((ox + 0.0, yy + 0.12), (ox + 2.45, yy + 0.12), color: c.red, w: 0.9pt, s: 0.45)
      if refl { arr((ox + 2.45, yy - 0.12), (ox + 0.4, yy - 0.12), color: c.red.lighten(35%), w: 0.9pt, s: 0.45) }
    }
    let L = if refl { 1.5 } else { 0.75 }
    arr((ox + 2.9, 0), (ox + 2.9 + L, 0), color: c.purple, w: 1.6pt, s: 0.6)
    content((ox + 2.95 + L, 0), anchor: "west", lab(size: 8.5pt, fill: c.purple)[#if refl [$2 I \/ c$] else [$I \/ c$]])
    content((ox + 1.9, -1.2), anchor: "north", lab(size: 8.5pt)[#if refl [すべてはね返す面] else [すべて吸収する面]])
  }
  panel(0, false)
  panel(6.0, true)
})

// ── 第4章 ─────────────────────────────────────────────
// 図4.1：真空からガラス（n = 1.5）へ進む光のある時刻の姿（本編図5.1 と同じ波）。波長は 1.8 と 1.2（図の cm）
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let x0 = 5.4
  let x1 = 10.8
  let lam0 = 1.8
  let n = 1.5
  rect((x0, -1.45), (x1, 1.05), fill: c.blue-l, stroke: none)
  line((x0, -1.45), (x0, 1.05), stroke: (paint: c.sub, thickness: 0.6pt))
  line((0, 0), (x1, 0), stroke: (paint: c.sub, thickness: 0.4pt))
  curve(x => (x, 0.75 * calc.cos(2 * calc.pi * (x - x0) / lam0)), 0, x0, n: 140, stroke: (paint: c.blue, thickness: 1.1pt))
  curve(x => (x, 0.75 * calc.cos(2 * calc.pi * n * (x - x0) / lam0)), x0, x1, n: 180, stroke: (paint: c.blue, thickness: 1.1pt))
  let y1 = -0.95
  for (a, b, t) in ((x0 - 2 * lam0, x0 - lam0, [真空での波長]), (x0 + 2 * lam0 / n, x0 + 3 * lam0 / n, [その $1 \/ n$])) {
    line((a, y1), (b, y1), stroke: (paint: c.ink, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
    content(((a + b) / 2, y1 - 0.12), anchor: "north", lab(size: 8pt)[#t])
  }
  content((1.9, 1.1), anchor: "south", lab(size: 8.5pt)[真空：速さ $c$])
  content((x0 + 2.7, 1.1), anchor: "south", lab(size: 8.5pt)[ガラス：速さ $c \/ n$])
  arr((3.4, 1.3), (4.9, 1.3), color: c.red, w: 1pt, s: 0.45)
})

// 図4.2：もとの波 cos θ、電子の波 0.35 cos(θ − 90°)（見やすいように大きくした）、足した波
// = √(1 + 0.35²) cos(θ − 19.3°)
#let A42 = 0.35
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.95
  let sy = 0.85
  let te = 8.3
  let row(y, f, col, w, d, name) = {
    line((-0.4, y), (te * sx + 0.3, y), stroke: (paint: c.sub, thickness: 0.4pt), mark: (end: "stealth", fill: c.sub, scale: 0.35))
    curve(t => (t * sx, y + sy * f(t)), -0.4, te, n: 170, stroke: (paint: col, thickness: w, dash: d))
    content((-0.6, y), anchor: "east", lab(size: 8.5pt, fill: col)[#name])
  }
  row(2.55, t => calc.cos(t), c.sub, 1.1pt, none, [もとの波])
  row(1.05, t => A42 * calc.sin(t), c.ink, 1.1pt, "dashed", [電子が出した波])
  row(-0.75, t => calc.cos(t) + A42 * calc.sin(t), c.blue, 1.4pt, none, [足した波])
  content((te * sx + 0.35, -0.75), anchor: "west", lab(size: 8pt, fill: c.sub)[時刻])
  let ph = calc.atan(A42).rad()
  let tp = 2 * calc.pi
  line((tp * sx, 2.55 + sy), (tp * sx, -1.75), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  line(((tp + ph) * sx, -0.75 + sy * calc.sqrt(1 + A42 * A42)), ((tp + ph) * sx, -1.75), stroke: (paint: c.blue, thickness: 0.6pt, dash: "dotted"))
  circle((tp * sx, 2.55 + sy), radius: 0.06, fill: c.red, stroke: none)
  circle(((tp + ph) * sx, -0.75 + sy * calc.sqrt(1 + A42 * A42)), radius: 0.06, fill: c.red, stroke: none)
  line((tp * sx - 0.55, -1.72), (tp * sx - 0.02, -1.72), stroke: (paint: c.red, thickness: 0.8pt), mark: (end: "stealth", fill: c.red, scale: 0.4))
  line(((tp + ph) * sx + 0.55, -1.72), ((tp + ph) * sx + 0.02, -1.72), stroke: (paint: c.red, thickness: 0.8pt), mark: (end: "stealth", fill: c.red, scale: 0.4))
  content(((tp + ph) * sx + 0.62, -1.72), anchor: "west", lab(size: 8.5pt, fill: c.red)[山の遅れ])
})

// ── 第5章 ─────────────────────────────────────────────
// 図5.1：ばねにつながれた電子を、ω = 0.2ω₀・ω₀・3ω₀ でゆさぶる（γ = 0.1ω₀）。
// 横軸は、それぞれのゆさぶりの周期ではかった時刻。力（紫の破線）は cos ωt、ずれ（黒）は cos(ωt − φ)、
// tan φ = γω/(ω₀² − ω²)：φ = 1.2°、90°、177.9°。ずれの振幅は見やすい大きさに描く（本当は 1.04、10、0.125 倍）
#let phi51(r) = calc.atan2(1 - r * r, 0.1 * r).rad()
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // 左端：電子とばね
  let (bx, by) = (-2.75, 0.0)
  line((bx - 0.75, by - 0.45), (bx - 0.75, by + 0.45), stroke: (paint: c.ink, thickness: 1.2pt))
  let n = 8
  let pts = ((bx - 0.75, by),)
  for i in range(n) { pts.push((bx - 0.6 + i * 0.11, by + (if calc.even(i) { 0.13 } else { -0.13 }))) }
  pts.push((bx + 0.3, by))
  line(..pts, stroke: (paint: c.ink, thickness: 0.8pt))
  circle((bx + 0.48, by), radius: 0.18, fill: white, stroke: (paint: c.ink, thickness: 1pt))
  content((bx + 0.48, by), lab(size: 9pt)[$-$])
  content((bx + 0.0, by + 0.6), anchor: "south", lab(size: 8pt)[ばねと電子（$omega_0$）])
  line((bx + 0.1, by - 0.5), (bx + 0.86, by - 0.5), stroke: (paint: c.purple, thickness: 1.3pt), mark: (start: "stealth", end: "stealth", fill: c.purple, scale: 0.45))
  content((bx + 0.3, by - 0.62), anchor: "north", lab(size: 8pt, fill: c.purple)[光の電場の力])
  let sx = 0.42
  let panel(ox, r, amp, t1, t2) = {
    group({
      translate((ox, 0))
      line((-0.1, 0), (3.2, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
      curve(t => (t * sx, 0.6 * calc.cos(t)), 0, 7.2, n: 140, stroke: (paint: c.purple, thickness: 1.0pt, dash: "dashed"))
      curve(t => (t * sx, amp * calc.cos(t - phi51(r))), 0, 7.2, n: 140, stroke: (paint: c.ink, thickness: 1.3pt))
      content((1.5, 1.15), anchor: "south", lab(size: 8.5pt)[#t1])
      content((1.5, -1.12), anchor: "north", lab(size: 8pt, fill: c.sub)[#t2])
    })
  }
  panel(-0.75, 0.2, 0.8, [ゆっくり], [遅れなし])
  panel(2.9, 1.0, 1.0, [ちょうど $omega_0$], [4分の1周期の遅れ])
  panel(6.55, 3.0, 0.3, [速く], [半周期の遅れ])
  content((9.85, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[時刻])
})

// 図5.2：共鳴の近くの屈折率と吸収（本編図6.1 と同じ式）。横軸は x = (ω − ω₀)/(γ/2)、
// n − 1 = −x/(x² + 1)（青）、吸収 1/(x² + 1)（橙）。縦の目盛りは2つで同じ
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.72
  let sy = 1.35
  rect((-1 * sx, -0.95 * sy), (1 * sx, 1.1 * sy), fill: c.orange-l, stroke: none)
  line((-6.3 * sx, 0), (6.4 * sx, 0), stroke: (paint: c.ink, thickness: 0.6pt), mark: (end: "stealth", fill: c.ink, scale: 0.45))
  content((6.5 * sx, 0), anchor: "west", lab(size: 8pt)[光の角振動数 $omega$])
  line((0, -0.06), (0, 0.06), stroke: (paint: c.ink, thickness: 0.6pt))
  content((-0.08, -0.1), anchor: "north-east", lab(size: 8pt)[$omega_0$])
  fplot(x => -x / (x * x + 1), -6, 6, sx: sx, sy: sy, n: 200, stroke: (paint: c.blue, thickness: 1.2pt))
  fplot(x => 1 / (x * x + 1), -6, 6, sx: sx, sy: sy, n: 200, stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  content((-2.6 * sx, 0.5 * sy), anchor: "south", lab(size: 8.5pt, fill: c.blue)[屈折率 $n - 1$])
  content((1.25 * sx, 0.9 * sy), anchor: "west", lab(size: 8.5pt, fill: c.orange)[吸収の強さ])
  content((-3.9 * sx, -0.42 * sy), lab(size: 8pt, fill: c.sub)[$omega_0$ に近づくほど\ 屈折率が大きい])
  content((4.2 * sx, -0.62 * sy), lab(size: 8pt, fill: c.sub)[屈折率は1より小さい])
  content((0, -0.68 * sy), anchor: "north", lab(size: 8pt, fill: c.orange)[吸われる])
})

// 図5.3：水の中で、どの応え方が、どの速さの揺れまでついていけるか。横軸は1秒に揺れる回数の常用対数（6 から 17）、1けた 0.85 cm。
// 分子の向き：およそ 10¹⁰ 回まで。電子のずれ：紫外線（およそ 10¹⁵〜10¹⁶ 回）まで。目に見える光は 3.8〜7.9 ×10¹⁴ 回
#let fig53 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let u = 0.85
  let X(e) = (e - 6) * u
  let vis0 = calc.log(3.0e8 / 780e-9)
  let vis1 = calc.log(3.0e8 / 380e-9)
  let vis = gradient.linear((rgb("#a81616"), 0%), (rgb("#d62a1e"), 23%), (rgb("#f2d41f"), 41%), (rgb("#3fb54a"), 54%), (rgb("#2456d6"), 76%), (rgb("#6b3fa0"), 100%))
  rect((X(vis0), -0.15), (X(vis1), 2.1), fill: c.gray-l, stroke: none)
  rect((X(vis0), -0.15), (X(vis1), 0.08), fill: vis, stroke: none)
  content((X((vis0 + vis1) / 2), 2.15), anchor: "south", lab(size: 8pt)[目に見える光])
  let bar(y, e1, col, name) = {
    let g = gradient.linear((col.lighten(70%), 0%), (col.lighten(70%), 88%), (white, 100%))
    rect((X(6), y), (X(e1), y + 0.6), fill: g, stroke: none)
    line((X(e1) - 1.0, y + 0.6), (X(6), y + 0.6), (X(6), y), (X(e1) - 1.0, y), stroke: (paint: col, thickness: 0.8pt))
    content((X(6) + 0.2, y + 0.3), anchor: "west", lab(size: 8.5pt, fill: col.darken(10%))[#name])
  }
  bar(1.35, 10.4, c.ink, [分子の向き（重い）])
  bar(0.5, 16.0, c.blue, [電子のずれ（軽い）])
  line((X(6) - 0.1, -0.15), (X(17) + 0.2, -0.15), stroke: (paint: c.ink, thickness: 0.6pt), mark: (end: "stealth", fill: c.ink, scale: 0.45))
  for e in (6, 8, 10, 12, 14, 16) {
    line((X(e), -0.15), (X(e), -0.25), stroke: (paint: c.ink, thickness: 0.6pt))
    content((X(e), -0.32), anchor: "north", lab(size: 8pt)[$10^#e$])
  }
  content((X(17) + 0.25, -0.15), anchor: "west", lab(size: 8pt)[1秒に\ 揺れる回数])
  content((X(6) + 0.1, 2.05), anchor: "south-west", lab(size: 8.5pt)[比誘電率 80])
  content((X(vis1) + 0.15, 1.65), anchor: "west", lab(size: 8.5pt)[比誘電率 1.77])
})

// ── 第6章 ─────────────────────────────────────────────
// 図6.1：正常分散の物質の中のパルス（本編図7.1 と同じ）。かたまりは 3.0、同じ山は 3.6 進む
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let env(x, x0) = calc.exp(-calc.pow((x - x0) / 0.9, 2))
  let k = 6.0
  let panel(y0, x0, ph, label) = {
    line((-0.2, y0), (8.2, y0), stroke: (paint: c.sub, thickness: 0.4pt))
    curve(x => (x, y0 + 0.7 * env(x, x0) * calc.cos(k * x - ph)), 0, 8, n: 400, stroke: (paint: c.blue, thickness: 0.9pt))
    curve(x => (x, y0 + 0.7 * env(x, x0)), 0, 8, n: 200, stroke: (paint: c.orange, thickness: 0.9pt, dash: "dashed"))
    content((-0.3, y0), anchor: "east", lab(size: 8.5pt)[#label])
  }
  let g = (paint: c.sub, thickness: 0.4pt, dash: "dotted")
  panel(1.7, 2.0, k * 2.0, [はじめ])
  circle((2.0, 1.7 + 0.7), radius: 0.07, fill: c.red, stroke: none)
  panel(0, 5.0, k * 5.6, [少しあと])
  circle((5.6, 0.7 * calc.exp(-calc.pow(0.6 / 0.9, 2))), radius: 0.07, fill: c.red, stroke: none)
  line((2.0, 1.7), (2.0, -1.4), stroke: g)
  line((5.0, 0), (5.0, -0.95), stroke: g)
  line((5.6, 0.45), (5.6, -1.4), stroke: g)
  arr((2.0, -0.95), (5.0, -0.95), color: c.orange, w: 1pt, s: 0.4)
  content((5.75, -0.95), anchor: "west", lab(size: 8.5pt, fill: c.orange)[かたまりが進んだ分])
  arr((2.0, -1.4), (5.6, -1.4), color: c.red, w: 1pt, s: 0.4)
  content((5.75, -1.4), anchor: "west", lab(size: 8.5pt, fill: c.red)[同じ山が進んだ分])
})

// 図6.2：入口で重なっていた赤い光と青い光のかたまりが、進むにつれて前後にずれる。
// 3つの場所で、時刻ごとの明るさを描く（右ほどあとに届く）。まん中の時刻は、赤 0・0.55・1.1、青 0・1.1・2.2 遅れ
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let red-l = rgb("#d62a1e")
  let blue-l = rgb("#2456d6")
  let g(t, t0) = calc.exp(-calc.pow((t - t0) / 0.55, 2))
  let panel(ox, d, title) = {
    group({
      translate((ox, 0))
      let (ta, tb) = (1.35 - d / 2, 1.35 + d / 2)
      line((-0.1, 0), (3.15, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
      curve(t => (t, 0.65 * (g(t, ta) + g(t, tb)) + 0.02), 0, 2.9, n: 140, stroke: (paint: c.orange, thickness: 1.0pt, dash: "dashed"))
      curve(t => (t, 0.65 * g(t, ta)), 0, 2.9, n: 140, stroke: (paint: red-l, thickness: 1.3pt))
      curve(t => (t, 0.65 * g(t, tb) + (if d == 0 { 0.045 } else { 0 })), 0, 2.9, n: 140, stroke: (paint: blue-l, thickness: 1.3pt))
      content((1.4, -0.15), anchor: "north", lab(size: 8.5pt)[#title])
    })
  }
  panel(0, 0, [入口])
  panel(4.2, 0.55, [途中])
  panel(8.4, 1.1, [出口])
  content((11.65, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[時刻])
  content((8.4 + 0.72, 0.72), anchor: "south-east", lab(size: 8pt, fill: red-l)[赤が先])
  content((8.4 + 2.05, 0.72), anchor: "south-west", lab(size: 8pt, fill: blue-l)[青があと])
  for x in (3.35, 7.55) { arr((x, 0.4), (x + 0.6, 0.4), color: c.red, w: 0.9pt, s: 0.4) }
})
