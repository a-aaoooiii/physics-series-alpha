// 読み物第21巻の図（CeTZ）
// 図に書いた数と、図3.4・図5.2の線は checks/check_r21.py で確かめる。
// 色の意味は本編第21巻と同じ：電場＝青、磁場＝緑、電流＝橙（変位電流は橙の破線）、エネルギーの流れ S と場の運動量＝赤、力＝紫、
// 袋の面＝紫の破線。電荷・物体・速度・ポテンシャル（材料）は黒と灰。
// 章のファイルからは、使う図の名前だけを import する（companion.typ の部品を上書きしないように）。

#import "@preview/cetz:0.5.3"
#import "/template/common/physics.typ": c
#import "/template/common/figs.typ": arr, curve
// 図の中の文字。2行になるときの行のあいだを詰める
#let lab(body, size: 8.5pt, fill: c.ink) = { set par(leading: 0.5em, justify: false, first-line-indent: 0em); text(size: size, fill: fill, body) }

// ── 小さな部品 ─────────────────────────────────────
// 向きの印（⊙：手前向き、⊗：奥向き）
#let odot(p, r: 0.09, col: c.green) = {
  import cetz.draw: *
  circle(p, radius: r, fill: white, stroke: (paint: col, thickness: 0.8pt))
  circle(p, radius: r * 0.3, fill: col, stroke: none)
}
#let otimes(p, r: 0.09, col: c.green) = {
  import cetz.draw: *
  let (x, y) = p
  let e = r * 0.68
  circle(p, radius: r, fill: white, stroke: (paint: col, thickness: 0.8pt))
  line((x - e, y - e), (x + e, y + e), stroke: (paint: col, thickness: 0.8pt))
  line((x - e, y + e), (x + e, y - e), stroke: (paint: col, thickness: 0.8pt))
}
// 上向きの軸を囲む輪（少し上から見る。下半分が手前）。向こう側と手前を分けて描き、軸をあいだにはさむ
#let ring-back(p, rx, ry, col, w: 1pt) = curve(t => (p.at(0) + rx * calc.cos(t * 1rad), p.at(1) + ry * calc.sin(t * 1rad)), 0, calc.pi, n: 40, stroke: (paint: col, thickness: w))
#let ring-front(p, rx, ry, col, dir: 1, w: 1pt) = {
  curve(t => (p.at(0) + rx * calc.cos(t * 1rad), p.at(1) + ry * calc.sin(t * 1rad)), calc.pi, 2 * calc.pi, n: 40, stroke: (paint: col, thickness: w))
  // dir = 1：手前で右へ（上から見て反時計回り＝上向きの軸に右ねじ）、−1：左へ
  // 矢じりは、まん中の軸と重ならないように、進む側へずらして置く
  let q(t) = (p.at(0) + rx * calc.sin(t * 1rad), p.at(1) - ry * calc.cos(t * 1rad))
  arr(q(dir * 0.35), q(dir * 0.72), color: col, w: w, s: 0.75)
}
#let plus(p, r: 0.15) = {
  import cetz.draw: *
  circle(p, radius: r, fill: white, stroke: (paint: c.ink, thickness: 0.9pt))
  content(p, text(size: 8pt, weight: "bold", fill: c.ink)[$+$])
}

// ── 見取り図（はじめに図0.1、おわりに図0.2）─────────────────
#let map-draw(route: false) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let node(p, w, body, col, fc, hh: 0.42) = {
    rect((p.at(0) - w, p.at(1) - hh), (p.at(0) + w, p.at(1) + hh), radius: 0.12, fill: fc, stroke: (paint: col, thickness: 1pt))
    content(p, align(center, text(size: 9.5pt, weight: "bold", fill: col, body)))
  }
  let Q = (4.45, 4.0)
  let E = (1.3, 1.25)
  let B = (7.6, 1.25)
  let U = (2.2, -1.75)
  let P = (6.9, -1.75)
  let A = (12.15, 1.25)
  let st = (paint: c.sub, thickness: 0.8pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  let rt = (paint: c.purple.transparentize(50%), thickness: 5pt, cap: "round")
  // 電場と磁場の組（灰色の枠）
  rect((0, 0.0), (8.9, 2.5), radius: 0.2, fill: c.gray-l, stroke: if route { rt } else { (paint: c.line, thickness: 0.8pt) })
  if route {
    line((2.45, 1.5), (6.35, 1.5), stroke: rt)       // 第1章：変わる電場 → 磁場
    line((U.at(0), -0.1), (U.at(0), -1.15), stroke: rt)   // 第3章
    line((P.at(0), -0.1), (P.at(0), -1.15), stroke: rt)   // 第4章
    line((10.75, 1.25), (9.15, 1.25), stroke: rt)    // 第5章
  }
  node(Q, 1.75, [電荷と電流 $rho$、$bold(J)$], c.orange, c.orange-l)
  node(E, 1.0, [電場 $bold(E)$], c.blue, c.blue-l)
  node(B, 1.0, [磁場 $bold(B)$], c.green, c.green-l)
  node(U, 1.85, [エネルギーとその流れ], c.red, c.red-l)
  node(P, 1.0, [運動量], c.red, c.red-l)
  node(A, 1.3, [ポテンシャル\ $phi$、$bold(A)$], c.ink, white, hh: 0.6)
  // 源 → 場
  line((3.0, 3.52), (1.5, 1.75), stroke: st, mark: mk)
  content((2.05, 3.1), anchor: "east", lab[湧き出す\ （ガウスの法則）])
  line((5.9, 3.52), (7.4, 1.75), stroke: st, mark: mk)
  content((6.85, 3.1), anchor: "west", lab[まわりを回る\ （アンペールの法則）])
  // 場 → 電荷と電流
  line((3.75, 2.55), (3.75, 3.5), stroke: st, mark: mk)
  content((3.9, 3.02), anchor: "west", lab[力を及ぼす])
  // 変わる電場 → 磁場（この巻で加わる1本）
  line((2.38, 1.5), (6.52, 1.5), stroke: (paint: c.orange, thickness: 1.6pt, dash: "dashed"), mark: (end: "stealth", fill: c.orange, scale: 0.65))
  content((4.45, 1.7), anchor: "south", lab(fill: c.orange)[この巻で加わる1本\ まわりを回る（変位電流）])
  // 変わる磁場 → 電場
  line((6.52, 1.0), (2.38, 1.0), stroke: st, mark: mk)
  content((4.45, 0.82), anchor: "north", lab[まわりを回る\ （ファラデーの法則）])
  // 場 → エネルギー・運動量
  line((U.at(0), -0.08), (U.at(0), -1.28), stroke: st, mark: mk)
  content((U.at(0) + 0.15, -0.68), anchor: "west", lab[たくわえて、運ぶ])
  line((P.at(0), -0.08), (P.at(0), -1.28), stroke: st, mark: mk)
  content((P.at(0) + 0.15, -0.68), anchor: "west", lab[場ももつ])
  // ポテンシャル → 場、ゲージ変換
  line((10.8, 1.25), (8.98, 1.25), stroke: st, mark: mk)
  content((9.88, 1.36), anchor: "south", lab[微分すると\ 場になる])
  bezier((11.65, 0.62), (12.65, 0.62), (11.3, -0.35), (13.0, -0.35), stroke: if route { rt } else { st })
  if route { bezier((11.65, 0.62), (12.65, 0.62), (11.3, -0.35), (13.0, -0.35), stroke: st) }
  line((12.72, 0.48), (12.64, 0.62), stroke: st, mark: mk)
  content((12.15, -0.25), anchor: "north", lab[ゲージ変換\ （場は変わらない）])
  if route {
    let tag(p, n) = {
      circle(p, radius: 0.2, fill: c.purple, stroke: none)
      content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
    }
    tag((4.45, 1.25), 1)
    tag((8.9, 2.5), 2)
    tag((1.85, -0.68), 3)
    tag((6.55, -0.68), 4)
    tag((9.88, 0.9), 5)
  }
})
#let figmap = map-draw(route: false)
#let figmap2 = map-draw(route: true)

// ── 第1章 ─────────────────────────────────────────────
// 図1.1：同じ輪に、平らな面と、すき間を通る袋の面を張る（本編図1.1と同じ場面。輪を極板より大きくとる）
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (g, ph, cx, R) = (0.32, 0.62, -2.7, 1.1)
  // 袋の面（横から見た輪郭）
  let bag = (paint: c.purple, thickness: 1.1pt, dash: "dashed")
  line((cx, R), (-0.45, R), stroke: bag)
  bezier((-0.45, R), (0, R - 0.45), (-0.12, R), (0, R - 0.12), stroke: bag)
  line((0, R - 0.45), (0, -R + 0.45), stroke: bag)
  bezier((-0.45, -R), (0, -R + 0.45), (-0.12, -R), (0, -R + 0.12), stroke: bag)
  line((cx, -R), (-0.45, -R), stroke: bag)
  content((-1.3, R + 0.1), anchor: "south", lab(fill: c.purple)[袋の面])
  // 輪と平らな面（向こう半分 → 導線 → 手前半分の順に描く）
  circle((cx, 0), radius: (0.3, R), fill: c.sub.lighten(70%), stroke: (paint: c.ink, thickness: 1.3pt))
  content((cx - 0.4, R - 0.1), anchor: "south-east", lab[輪])
  content((cx - 0.42, -R + 0.1), anchor: "north-east", lab[平らな面])
  line((cx - 0.4, -R + 0.0), (cx - 0.08, -0.65), stroke: (paint: c.sub, thickness: 0.5pt))
  line((-4.6, 0), (cx - 0.3, 0), stroke: (paint: c.ink, thickness: 1.4pt))
  line((cx, 0), (-g, 0), stroke: (paint: c.ink, thickness: 1.4pt))
  line((g, 0), (2.1, 0), stroke: (paint: c.ink, thickness: 1.4pt))
  circle((cx, 0), radius: 0.055, fill: c.ink, stroke: none)
  // 極板
  line((-g, -ph), (-g, ph), stroke: (paint: c.ink, thickness: 2.6pt))
  line((g, -ph), (g, ph), stroke: (paint: c.ink, thickness: 2.6pt))
  content((-g - 0.12, 0.42), anchor: "east", lab(size: 8pt)[$+$])
  content((g + 0.12, 0.42), anchor: "west", lab(size: 8pt)[$-$])
  content((g + 0.05, -ph - 0.08), anchor: "north-west", lab(size: 8pt)[極板])
  arr((-4.4, 0.2), (-3.5, 0.2), color: c.orange, w: 1.2pt)
  content((-3.95, 0.34), anchor: "south", lab(size: 8pt, fill: c.orange)[0.50 A])
  arr((1.15, 0.2), (2.0, 0.2), color: c.orange, w: 1.2pt)
  // 答えが2つ
  content((2.75, 0.95), anchor: "west", lab[平らな面で数えると])
  content((2.95, 0.5), anchor: "west", lab[電流 0.50 A、磁場 $1.0 times 10^(-6)$~T])
  content((2.75, -0.35), anchor: "west", lab(fill: c.purple)[袋の面で数えると])
  content((2.95, -0.8), anchor: "west", lab(fill: c.purple)[電流 0、磁場 0])
})

// 図1.2：ため池と極板
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // 左：川とため池
  let water = c.blue.lighten(78%)
  line((-1.5, 1.72), (0.15, 1.72), (0.15, 0.95), (0, 0.95), (0, 1.5), (-1.5, 1.5), close: true, fill: water, stroke: none)
  rect((0, 0), (3.6, 0.95), fill: water, stroke: none)
  line((-1.5, 1.5), (0, 1.5), (0, 0), (3.6, 0), (3.6, 1.75), stroke: (paint: c.ink, thickness: 1.2pt))
  line((0.15, 0.95), (3.6, 0.95), stroke: (paint: c.sub, thickness: 0.9pt))
  for y in (1.15, 1.35) { line((0.3, y), (3.6, y), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed")) }
  arr((-1.35, 1.95), (-0.35, 1.95), color: c.sub, w: 1.2pt)
  content((-0.85, 2.09), anchor: "south", lab(size: 8pt)[毎秒 3 m³])
  arr((2.9, 0.95), (2.9, 1.62), color: c.sub, w: 1.4pt)
  content((2.1, 1.75), anchor: "south", lab(size: 8.5pt)[水面が上がる])
  content((1.8, 0.45), lab(size: 8pt)[ため池])
  // 右：極板
  group({
    translate((8.0, 0))
    let (ph, y0) = (0.95, 0.85)
    line((-2.2, y0), (0, y0), stroke: (paint: c.ink, thickness: 1.4pt))
    line((1.7, y0), (3.3, y0), stroke: (paint: c.ink, thickness: 1.4pt))
    line((0, y0 - ph), (0, y0 + ph), stroke: (paint: c.ink, thickness: 2.6pt))
    line((1.7, y0 - ph), (1.7, y0 + ph), stroke: (paint: c.ink, thickness: 2.6pt))
    for y in (-0.6, 0, 0.6) { arr((0.12, y0 + y), (1.6, y0 + y), color: c.blue, w: 1.2pt) }
    for y in (-0.3, 0.3) { line((0.12, y0 + y), (1.55, y0 + y), stroke: (paint: c.blue, thickness: 0.8pt, dash: "dashed"), mark: (end: "stealth", fill: c.blue, scale: 0.45)) }
    for y in (-0.65, -0.22, 0.22, 0.65) {
      content((-0.17, y0 + y), lab(size: 8pt)[$+$])
      content((1.87, y0 + y), lab(size: 8pt)[$-$])
    }
    arr((-1.9, y0 + 0.2), (-0.8, y0 + 0.2), color: c.orange, w: 1.2pt)
    content((-1.35, y0 + 0.34), anchor: "south", lab(size: 8pt, fill: c.orange)[0.50 A])
    content((0.85, y0 + ph + 0.05), anchor: "south", lab(size: 8.5pt, fill: c.blue)[電場が強くなる])
  })
})

// 図1.3：導線のまわりの磁場は、すき間でも途切れない（極板の半径 0.56、輪の半径 1.0 は、5.6 cm と 10 cm の比）
// 右の手前から見る：輪の左半分が手前。電流は右向きなので、手前では下向き
#let fig13 = cetz.canvas(length: 1.25cm, {
  import cetz.draw: *
  let (g, pr, R, k) = (0.62, 0.56, 1.0, 0.26)
  let xs = (-3.3, -2.1, 0, 2.1, 3.3)
  let half(x, s) = curve(t => (x + s * k * R * calc.sin(t * 1rad), R * calc.cos(t * 1rad)), 0, calc.pi, n: 40, stroke: (paint: c.green, thickness: 1.2pt))
  for x in xs { half(x, 1) }
  // 導線・極板
  line((-4.3, 0), (-g, 0), stroke: (paint: c.ink, thickness: 1.6pt))
  let plate(x) = circle((x, 0), radius: (k * pr, pr), fill: c.sub.lighten(65%), stroke: (paint: c.ink, thickness: 1.1pt))
  plate(-g)
  line((-g + 0.18, 0), (g - 0.18, 0), stroke: (paint: c.orange, thickness: 1.8pt, dash: "dashed"), mark: (end: "stealth", fill: c.orange, scale: 0.6))
  plate(g)
  line((g, 0), (4.3, 0), stroke: (paint: c.ink, thickness: 1.6pt))
  for x in (-2.95, 2.45) { arr((x, 0.14), (x + 0.6, 0.14), color: c.orange, w: 1.3pt) }
  content((-2.65, 0.24), anchor: "south", lab(size: 8pt, fill: c.orange)[電流])
  content((2.75, 0.24), anchor: "south", lab(size: 8pt, fill: c.orange)[電流])
  for x in xs {
    half(x, -1)
    let q(t) = (x - k * R * calc.cos(t * 1rad), -R * calc.sin(t * 1rad))
    arr(q(0.35), q(0.62), color: c.green, w: 1.2pt, s: 0.75)
  }
  content((0, -R - 0.1), anchor: "north", lab(size: 8.5pt, fill: c.orange)[すき間（変位電流）])
  content((3.62, 0.72), anchor: "west", lab(fill: c.green)[磁場 $bold(B)$])
})

// ── 第2章 ─────────────────────────────────────────────
// 図2.1：4枚の絵
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (cw, ch) = (6.9, 2.75)
  let cell(ix, iy, title, l1, col, draw) = group({
    translate((ix * cw, iy * ch))
    rect((0, 0), (cw - 0.25, ch - 0.25), radius: 0.12, fill: none, stroke: (paint: c.line, thickness: 0.8pt))
    content((3.05, 1.75), anchor: "west", text(size: 9pt, weight: "bold", fill: col, title))
    content((3.05, 1.0), anchor: "west", lab(size: 8.5pt, l1))
    draw
  })
  // 電場の湧き出し
  cell(0, 1, [電場の湧き出し], [電荷から湧き出す], c.blue, {
    let o = (1.5, 1.25)
    for i in range(8) {
      let a = i * 45deg
      arr((o.at(0) + 0.24 * calc.cos(a), o.at(1) + 0.24 * calc.sin(a)), (o.at(0) + 0.98 * calc.cos(a), o.at(1) + 0.98 * calc.sin(a)), color: c.blue, w: 1pt)
    }
    plus(o, r: 0.17)
  })
  // 磁場の湧き出し：閉じた面に入った分だけ出ていく
  cell(1, 1, [磁場の湧き出し], [どこからも湧き出さない\ （入った分だけ出ていく）], c.green, {
    for (y, b) in ((0.72, -0.12), (1.25, 0.0), (1.78, 0.12)) {
      let g(t) = (0.2 + 2.6 * t, y + b * 4 * t * (1 - t))
      curve(g, 0, 1, n: 30, stroke: (paint: c.green, thickness: 1pt))
      arr(g(0.90), g(1.0), color: c.green, w: 1pt)
      arr(g(0.06), g(0.14), color: c.green, w: 1pt)
    }
    circle((1.5, 1.25), radius: 0.85, stroke: (paint: c.sub, thickness: 0.9pt, dash: "dashed"))
  })
  // 電場の渦：強くなっていく上向きの磁場のまわりに、手前で左向き
  cell(0, 0, [電場の渦], [変わる磁場の\ まわりに渦を巻く], c.blue, {
    let o = (1.5, 1.2)
    ring-back(o, 0.95, 0.34, c.blue, w: 1.2pt)
    arr((1.5, 0.45), (1.5, 2.05), color: c.green, w: 2pt, s: 0.7)
    ring-front(o, 0.95, 0.34, c.blue, dir: -1, w: 1.2pt)
    content((1.62, 2.0), anchor: "west", lab(size: 8pt, fill: c.green)[強くなる])
  })
  // 磁場の渦：電流と、強くなっていく上向きの電場のまわりに、手前で右向き
  cell(1, 0, [磁場の渦], [電流と、変わる電場の\ まわりに渦を巻く], c.green, {
    for (x, col, name) in ((0.8, c.orange, [電流]), (2.15, c.blue, [強くなる\ 電場])) {
      let o = (x, 1.25)
      ring-back(o, 0.56, 0.21, c.green, w: 1.2pt)
      arr((x, 0.72), (x, 2.0), color: col, w: 2pt, s: 0.65)
      ring-front(o, 0.56, 0.21, c.green, dir: 1, w: 1.2pt)
      content((x, 0.62), anchor: "north", align(center, lab(size: 8pt, fill: col, name)))
    }
  })
})

// 図2.2：3つの時刻のすき間。電流が一定なら、電荷と電場は一定の割合で増え、磁場は変わらない
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (w, gap) = (3.3, 1.75)
  let check(p) = line((p.at(0) - 0.1, p.at(1) + 0.02), (p.at(0) - 0.02, p.at(1) - 0.09), (p.at(0) + 0.13, p.at(1) + 0.12), stroke: (paint: c.ink, thickness: 1.4pt))
  for (k, n, name) in ((0, 2, [いま]), (1, 3, [少しあと]), (2, 4, [さらに少しあと])) {
    let x0 = k * (w + gap)
    let xm = x0 + w / 2
    content((xm, 2.55), anchor: "south", text(size: 9pt, weight: "bold", name))
    // 極板（上が負、下が正）
    line((x0 + 0.45, 2.2), (x0 + w - 0.45, 2.2), stroke: (paint: c.ink, thickness: 2.4pt))
    line((x0 + 0.45, 0.35), (x0 + w - 0.45, 0.35), stroke: (paint: c.ink, thickness: 2.4pt))
    ring-back((xm, 1.28), 1.45, 0.36, c.green, w: 1.2pt)
    for i in range(n) {
      let x = xm + (i - (n - 1) / 2) * 1.8 / 3.4
      arr((x, 0.48), (x, 2.08), color: c.blue, w: 1.2pt)
      content((x, 0.17), lab(size: 8pt)[$+$])
      content((x, 2.38), lab(size: 8pt)[$-$])
    }
    ring-front((xm, 1.28), 1.45, 0.36, c.green, dir: 1, w: 1.2pt)
    // 約束の印
    check((x0 + 0.35, -0.42))
    content((x0 + 0.6, -0.42), anchor: "west", lab(size: 8pt)[湧き出しの約束])
    if k < 2 {
      arr((x0 + w + 0.18, 1.28), (x0 + w + gap - 0.18, 1.28), color: c.sub, w: 1.4pt, s: 0.7)
      content((x0 + w + gap / 2, 1.46), anchor: "south", align(center, lab(size: 8pt)[渦の式が\ 決める]))
    }
  }
})

// 図2.3：電荷も電流もない場所での、2つの渦の式
#let fig23 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let one(x, col, rcol, dir, name, rname) = {
    let o = (x, 1.0)
    ring-back(o, 1.15, 0.4, rcol, w: 1.4pt)
    arr((x, 0.1), (x, 2.05), color: col, w: 2.4pt, s: 0.8)
    ring-front(o, 1.15, 0.4, rcol, dir: dir, w: 1.4pt)
    content((x, 2.12), anchor: "south", lab(fill: col, name))
    content((x, 0.0), anchor: "north", lab(fill: rcol, rname))
  }
  one(1.4, c.blue, c.green, 1, [電場が強くなる], [まわりに磁場の渦])
  one(8.0, c.green, c.blue, -1, [磁場が強くなる], [まわりに電場の渦])
  let st = (paint: c.sub, thickness: 1.2pt)
  bezier((3.0, 1.45), (6.4, 1.45), (4.1, 2.0), (5.3, 2.0), stroke: st)
  arr((6.25, 1.53), (6.45, 1.42), color: c.sub, w: 1.2pt, s: 0.6)
  content((4.7, 1.98), anchor: "south", lab(size: 8pt)[その磁場も変わっていれば])
  bezier((6.4, 0.55), (3.0, 0.55), (5.3, 0.0), (4.1, 0.0), stroke: st)
  arr((3.15, 0.47), (2.95, 0.58), color: c.sub, w: 1.2pt, s: 0.6)
  content((4.7, 0.02), anchor: "north", lab(size: 8pt)[その電場も変わっていれば])
})

// ── 第3章 ─────────────────────────────────────────────
// 図3.1：定常電流の向きと、回路全体でのエネルギーの移動先を区別する。
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let wire = 1pt + c.ink
  for s in (-1, 1) {
    line((-3.3, s * 0.12), (-3.3, s * 1.15), (3.3, s * 1.15), (3.3, s * 0.44), stroke: wire)
    let w = if s == 1 { 0.43 } else { 0.22 }
    line((-3.3 - w, s * 0.12), (-3.3 + w, s * 0.12), stroke: (if s == 1 { 1pt } else { 2.5pt }) + c.ink)
    content((-3.68, s * 0.42), lab(if s == 1 [$+$] else [$-$]))
    arr((-0.97 * s, 1.15 * s), (0.97 * s, 1.15 * s), color: c.orange, w: 1.5pt)
    content((0, 1.56 * s), lab(fill: c.orange)[0.50 A])
  }
  circle((3.3, 0), radius: 0.44, stroke: wire, fill: c.orange-l)
  for s in (-1, 1) {
    line((2.99, 0.31 * s), (3.61, -0.31 * s), stroke: wire)
  }
  content((-4.13, 0), anchor: "east", lab[電池 3 V])
  content((4.05, 0), anchor: "west", lab[電球])
  arr((-2.38, -0.16), (2.45, -0.16), color: c.red, w: 2.2pt, s: 0.6)
  content((0, 0.32), lab(fill: c.red)[電池から電球へ 1.5 W])
})

// 図3.2：場のエネルギーの家計簿
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (x0, x1, y0, y1, d) = (0, 3.8, 0, 1.45, 0.38)
  let st = (paint: c.sub, thickness: 0.9pt, dash: "dashed")
  rect((x0, y0), (x1, y1), fill: c.red-l, stroke: st)
  line((x0, y1), (x0 + d, y1 + d), (x1 + d, y1 + d), (x1 + d, y0 + d), (x1, y0), stroke: st)
  line((x1, y1), (x1 + d, y1 + d), stroke: st)
  content(((x0 + x1) / 2, 0.73), align(center, lab(size: 9pt)[箱の中の\ 場のエネルギー]))
  arr((-1.7, 0.8), (-0.12, 0.8), color: c.red, w: 1.8pt, s: 0.7)
  content((-0.95, 0.99), anchor: "south", lab(fill: c.red)[流れこむ])
  arr((x1 + d + 0.08, 0.8), (x1 + d + 1.7, 0.8), color: c.red, w: 1.8pt, s: 0.7)
  content((x1 + d + 0.95, 0.99), anchor: "south", lab(fill: c.red)[流れ出る])
  arr((1.9, -0.08), (1.9, -0.75), color: c.ink, w: 1.8pt, s: 0.7)
  content((2.1, -0.45), anchor: "west", lab[電荷を動かす仕事に使われる])
})

// 図3.3：フィラメントの側面から入ってくるエネルギー（本編図4.1と同じ描き方）
#let fig33 = cetz.canvas(length: 1.2cm, {
  import cetz.draw: *
  let hw = 0.32
  rect((-2.9, -hw), (2.9, hw), fill: c.orange.lighten(85%), stroke: (paint: c.ink, thickness: 0.9pt))
  arr((-2.7, -0.13), (-1.9, -0.13), color: c.orange, w: 1.3pt, s: 0.5)
  content((-2.35, -0.05), anchor: "south", lab(size: 8pt, fill: c.orange)[電流])
  for xx in (-1.3, 0.1, 1.5) {
    for y in (0, hw + 0.14, -hw - 0.14) { arr((xx, y), (xx + 0.8, y), color: c.blue, w: 0.9pt, s: 0.4) }
  }
  content((2.38, hw + 0.2), anchor: "west", lab(size: 8pt, fill: c.blue)[電場 $bold(E)$])
  for xx in (-1.75, -0.3, 1.1, 2.6) {
    odot((xx, hw + 0.6), r: 0.1)
    otimes((xx, -hw - 0.6), r: 0.1)
  }
  content((-1.9, hw + 0.6), anchor: "east", lab(size: 8pt, fill: c.green)[磁場 $bold(B)$])
  for xx in (-0.95, 0.42, 1.85) {
    arr((xx, hw + 1.3), (xx, hw + 0.7), color: c.red, w: 1.4pt, s: 0.55)
    arr((xx, -hw - 1.3), (xx, -hw - 0.7), color: c.red, w: 1.4pt, s: 0.55)
  }
  content((1.97, hw + 1.1), anchor: "west", lab(size: 8pt, fill: c.red)[エネルギーの流れ $bold(S)$])
})

// 図3.4：電池・2本の導線・電球の回路のまわりのエネルギーの流れ。
// 回路を 6.0 × 2.4 の長方形とみなし（上の導線の電圧を1、下を0、電池と電球の中では一様に変わる）、2次元のラプラス方程式を解いた。
// S は電場にも磁場にも垂直なので、この面の中の流れの線は、電圧の等しい線（等ポテンシャル線）にそう。内側はまっすぐな線、外側は下の点の並び。
#let flow33 = (
    // φ = 0.90
    ((-3.00, 0.96), (-3.01, 0.97), (-3.05, 1.02), (-3.10, 1.09), (-3.13, 1.21), (-3.08, 1.36), (-2.97, 1.51), (-2.80, 1.66), (-2.59, 1.80), (-2.35, 1.93), (-2.07, 2.06), (-1.77, 2.17), (-1.45, 2.27), (-1.10, 2.34), (-0.74, 2.40), (-0.37, 2.44), (0.00, 2.45), (0.37, 2.44), (0.74, 2.40), (1.10, 2.34), (1.45, 2.27), (1.77, 2.17), (2.07, 2.06), (2.35, 1.93), (2.59, 1.80), (2.80, 1.66), (2.97, 1.51), (3.08, 1.36), (3.13, 1.21), (3.10, 1.09), (3.05, 1.02), (3.01, 0.97), (3.00, 0.96)),
    // φ = 0.96
    ((-3.00, 1.10), (-3.01, 1.12), (-3.03, 1.16), (-3.03, 1.23), (-2.95, 1.29), (-2.83, 1.34), (-2.67, 1.39), (-2.49, 1.43), (-2.28, 1.48), (-2.05, 1.52), (-1.79, 1.56), (-1.52, 1.60), (-1.24, 1.63), (-0.94, 1.65), (-0.63, 1.67), (-0.32, 1.68), (0.00, 1.68), (0.32, 1.68), (0.63, 1.67), (0.94, 1.65), (1.24, 1.63), (1.52, 1.60), (1.79, 1.56), (2.05, 1.52), (2.28, 1.48), (2.49, 1.43), (2.67, 1.39), (2.83, 1.34), (2.95, 1.29), (3.03, 1.23), (3.03, 1.16), (3.01, 1.12), (3.00, 1.10)),
)
#let fig34 = cetz.canvas(length: 1.0cm, {
  import cetz.draw: *
  let (hW, hH) = (3.0, 1.2)
  let rs = (paint: c.red, thickness: 1.2pt)
  // 外側の流れ（上と、上下を逆にしたもの）
  for pts in flow33 {
    for s in (1, -1) {
      let q = pts.map(p => (p.at(0), s * p.at(1)))
      line(..q, stroke: rs)
      let m = q.at(16)
      arr((m.at(0) - 0.05, m.at(1)), (m.at(0) + 0.16, m.at(1)), color: c.red, w: 1.2pt, s: 0.55)
    }
  }
  // 内側の流れ
  for f in (0.1, 0.3, 0.5, 0.7, 0.9) {
    let y = (f - 0.5) * 2.4
    line((-hW, y), (hW, y), stroke: rs)
    arr((0.75, y), (0.96, y), color: c.red, w: 1.2pt, s: 0.55)
  }
  // 導線・電池・電球
  line((-hW, hH), (hW, hH), stroke: (paint: c.ink, thickness: 2.2pt))
  line((-hW, -hH), (hW, -hH), stroke: (paint: c.ink, thickness: 2.2pt))
  rect((-hW - 0.24, -hH - 0.05), (-hW + 0.24, hH + 0.05), radius: 0.06, fill: c.gray-l, stroke: (paint: c.ink, thickness: 1.2pt))
  content((-hW, hH - 0.25), text(size: 9pt, weight: "bold")[$+$])
  content((-hW, -hH + 0.25), text(size: 9pt, weight: "bold")[$-$])
  content((-hW - 0.42, 0), anchor: "east", lab[電池])
  rect((hW - 0.24, -hH - 0.05), (hW + 0.24, hH + 0.05), radius: 0.22, fill: c.orange-l, stroke: (paint: c.ink, thickness: 1.2pt))
  let zz = ((hW, hH), (hW, 0.75))
  for k in range(7) { zz.push((hW + (if calc.rem(k, 2) == 0 { 0.11 } else { -0.11 }), 0.63 - k * 0.21)) }
  zz.push((hW, -0.75)); zz.push((hW, -hH))
  line(..zz, stroke: (paint: c.orange, thickness: 1.3pt))
  content((hW + 0.42, 0), anchor: "west", lab[電球])
  // 電流
  arr((-2.45, hH + 0.16), (-1.65, hH + 0.16), color: c.orange, w: 1.3pt, s: 0.5)
  arr((2.45, -hH - 0.16), (1.65, -hH - 0.16), color: c.orange, w: 1.3pt, s: 0.5)
  content((-1.56, hH + 0.2), anchor: "west", lab(size: 8pt, fill: c.orange)[電流])
  content((1.56, -hH - 0.2), anchor: "east", lab(size: 8pt, fill: c.orange)[電流])
  // 電場（上の導線から下の導線へ）と磁場（輪の中では奥向き、外では手前向き）
  arr((-1.55, hH - 0.08), (-1.55, -hH + 0.1), color: c.blue, w: 1.4pt, s: 0.55)
  content((-1.48, 0.24), anchor: "west", box(fill: white, inset: 1.5pt, lab(size: 8pt, fill: c.blue)[電場]))
  for y in (0.72, -0.72) { otimes((1.75, y), r: 0.12) }
  content((1.93, 0.74), anchor: "west", box(fill: white, inset: 1.5pt, lab(size: 8pt, fill: c.green)[磁場]))
  odot((1.75, 1.95), r: 0.12)
  odot((1.75, -1.85), r: 0.12)
  content((0.55, 2.62), anchor: "south-west", lab(fill: c.red)[エネルギーの流れ $bold(S)$])
})

// ── 第4章 ─────────────────────────────────────────────
// 図4.1：直角に動く2つの正の電荷（本編図5.1と同じ場面）
#let fig41 = cetz.canvas(length: 1.25cm, {
  import cetz.draw: *
  let l = 1.75
  line((0, 0.2), (0, l - 0.2), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  plus((0, 0), r: 0.15)
  plus((0, l), r: 0.15)
  content((-0.25, 0), anchor: "east", lab[電荷1])
  content((-0.25, l), anchor: "east", lab[電荷2])
  arr((0.19, 0), (1.15, 0), color: c.ink, w: 1.2pt)
  content((1.22, 0), anchor: "west", lab(size: 8pt)[右へ動く])
  arr((0, l + 0.19), (0, l + 0.95), color: c.ink, w: 1.2pt)
  content((-0.1, l + 0.7), anchor: "east", lab(size: 8pt)[上へ動く])
  arr((0.19, l), (1.15, l), color: c.purple, w: 1.8pt, s: 0.65)
  content((1.22, l), anchor: "west", lab(size: 8.5pt, fill: c.purple)[磁場の力を受ける])
  for p in ((0.42, l + 0.42), (0.95, l + 0.42), (0.42, l - 0.42), (0.95, l - 0.42)) { odot(p, r: 0.09) }
  content((1.12, l + 0.42), anchor: "west", lab(size: 8pt, fill: c.green)[電荷1がつくる磁場])
  content((0.12, -0.24), anchor: "north-west", lab(size: 8.5pt, fill: c.green)[ここでは、電荷2がつくる磁場は0（力も0）])
})

// 図4.2：磁場の中のコンデンサーの、放電の前と後。電場は上向き、磁場は手前向きなので、E×B は右向き
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let panel(ox, after) = group({
    translate((ox, 0))
    let (w, h) = (2.0, 0.75)
    line((-w, -h), (w, -h), stroke: (paint: c.ink, thickness: 2.6pt))
    line((-w, h), (w, h), stroke: (paint: c.ink, thickness: 2.6pt))
    for x in (-2.35, -0.8, 0.8, 2.35) {
      odot((x, h + 0.42), r: 0.1)
      odot((x, -h - 0.42), r: 0.1)
    }
    content((0, h + 0.42), lab(size: 8pt, fill: c.green)[磁場])
    if not after {
      content((-w - 0.12, -h), anchor: "east", lab(size: 8pt)[$+$])
      content((-w - 0.12, h), anchor: "east", lab(size: 8pt)[$-$])
      for x in (-1.75, -1.2, 1.2, 1.75) { arr((x, -h + 0.1), (x, h - 0.1), color: c.blue, w: 1pt) }
      content((-1.12, 0.42), anchor: "west", lab(size: 8pt, fill: c.blue)[電場])
      arr((-0.85, -0.05), (0.95, -0.05), color: c.red, w: 2.4pt, s: 0.85)
      content((0.02, -0.24), anchor: "north", lab(size: 8.5pt, fill: c.red)[場の運動量])
      content((0, -h - 0.95), text(size: 9pt, weight: "bold")[放電の前])
    } else {
      // 抵抗のある導線（ジグザグ）と、下から上への電流
      let zx = -0.6
      let pts = ((zx, -h), (zx, -0.42))
      for k in range(6) { pts.push((zx + (if calc.rem(k, 2) == 0 { 0.11 } else { -0.11 }), -0.35 + k * 0.14)) }
      pts.push((zx, 0.42)); pts.push((zx, h))
      line(..pts, stroke: (paint: c.ink, thickness: 1.1pt))
      arr((zx - 0.3, -0.45), (zx - 0.3, 0.45), color: c.orange, w: 1.3pt)
      content((zx - 0.4, 0), anchor: "east", lab(size: 8pt, fill: c.orange)[電流])
      arr((zx + 0.2, 0), (zx + 1.0, 0), color: c.purple, w: 1.8pt, s: 0.65)
      content((zx + 1.05, 0), anchor: "west", lab(size: 8pt, fill: c.purple)[力])
      arr((2.75, 0), (4.55, 0), color: c.red, w: 2.4pt, s: 0.85)
      content((3.65, -0.24), anchor: "north", lab(size: 8.5pt, fill: c.red)[物体の運動量])
      content((0, -h - 0.95), text(size: 9pt, weight: "bold")[放電のあいだと、その後])
    }
  })
  panel(0, false)
  panel(6.4, true)
})

// ── 第5章 ─────────────────────────────────────────────
// 図5.1：同じ電場（右向き 3.0 V/m）を作る2組の材料。左：φ = −3.0 x、A = 0。右：φ = 0、A_x = −3.0 t
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let ax = (paint: c.sub, thickness: 0.5pt)
  // 1組目
  content((1.75, 2.35), anchor: "south", text(size: 9pt, weight: "bold")[1組目])
  line((0.35, 1.75), (3.45, 1.75), stroke: ax, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.5, 1.75), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  line((0.35, 0.35), (0.35, 2.15), stroke: ax, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.27, 2.12), anchor: "east", lab(size: 8pt)[$phi$])
  let sx = 0.85
  let sy = 0.14
  line((0.35, 1.75), (0.35 + 3 * sx, 1.75 - 9 * sy), stroke: (paint: c.ink, thickness: 1.8pt))
  for k in (1, 2, 3) {
    line((0.35 + k * sx, 1.75), (0.35 + k * sx, 1.75 - 3 * k * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
    content((0.35 + k * sx, 1.83), anchor: "south", lab(size: 8pt, fill: c.sub)[#k m])
  }
  content((0.3, 0.3), anchor: "north-west", lab(size: 8pt)[$phi$ は 1 m で 3.0 V 下がる])
  content((0.3, -0.12), anchor: "north-west", lab(size: 8pt)[$bold(A)$ は0])
  // まん中：できあがる場
  rect((4.75, -0.1), (8.55, 2.3), radius: 0.12, fill: c.blue-l, stroke: none)
  for y in (0.95, 1.35, 1.75) { for x in (5.0, 6.15, 7.3) { arr((x, y), (x + 0.95, y), color: c.blue, w: 1.3pt) } }
  content((6.65, 2.35), anchor: "south", text(size: 9pt, weight: "bold")[できあがる場])
  content((6.65, 0.72), anchor: "north", lab(size: 8.5pt, fill: c.blue)[電場 3.0 V/m])
  content((6.65, 0.33), anchor: "north", lab(size: 8.5pt, fill: c.green)[磁場は0])
  arr((3.85, 1.1), (4.65, 1.1), color: c.sub, w: 1.6pt, s: 0.7)
  arr((9.45, 1.1), (8.65, 1.1), color: c.sub, w: 1.6pt, s: 0.7)
  content((4.22, 0.92), anchor: "north", lab(size: 8pt, fill: c.sub)[微分])
  content((9.08, 0.92), anchor: "north", lab(size: 8pt, fill: c.sub)[微分])
  // 2組目
  content((11.55, 2.35), anchor: "south", text(size: 9pt, weight: "bold")[2組目])
  for k in (1, 2, 3) {
    let y = 2.0 - (k - 1) * 0.52
    circle((12.75, y), radius: 0.045, fill: c.ink, stroke: none)
    arr((12.75, y), (12.75 - k * 0.85, y), color: c.ink, w: 1.8pt, s: 0.65)
    content((12.88, y), anchor: "west", lab(size: 8pt, fill: c.sub)[#k s])
  }
  content((9.95, 0.52), anchor: "north-west", lab(size: 8pt)[$bold(A)$ は1秒ごとに左へのびる])
  content((9.95, 0.1), anchor: "north-west", lab(size: 8pt)[$phi$ は0])
})

// 図5.2：3.0 m 離れた点で、何がいつ変わるか（電荷は 0〜2 ns のあいだ動く。横軸の単位は 10⁻⁹ s）
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.6
  let x0 = 0
  let T = 2
  let D = 10
  let rows = (
    ([電荷が動く], 0, T, c.sub, true),
    ([クーロンゲージの $phi$], 0, T, c.sub.lighten(35%), false),
    ([クーロンゲージの $bold(A)$], 0, D + T, c.sub.lighten(35%), false),
    ([ローレンツゲージの $phi$ と $bold(A)$], D, D + T, c.sub.lighten(35%), false),
    ([電場 $bold(E)$ と磁場 $bold(B)$], D, D + T, c.blue, true),
  )
  let dy = 0.55
  for (i, r) in rows.enumerate() {
    let y = -i * dy
    line((0, y), (13.6 * sx, y), stroke: (paint: c.line, thickness: 0.6pt))
    rect((r.at(1) * sx, y - 0.14), (r.at(2) * sx, y + 0.14), fill: r.at(3), stroke: none, radius: 0.04)
    content((-0.25, y), anchor: "east", if r.at(4) { text(size: 8.5pt, weight: "bold", fill: if i == 4 { c.blue } else { c.ink }, r.at(0)) } else { lab(r.at(0)) })
  }
  let yb = -4 * dy - 0.42
  line((0, yb), (14.2 * sx, yb), stroke: (paint: c.sub, thickness: 0.6pt), mark: (end: "stealth", fill: c.sub, scale: 0.45))
  for k in (0, 2, 4, 6, 8, 10, 12) {
    line((k * sx, yb - 0.06), (k * sx, yb + 0.06), stroke: (paint: c.sub, thickness: 0.6pt))
    content((k * sx, yb - 0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[#k])
  }
  content((14.2 * sx, yb - 0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[時刻（$10^(-9)$~s）])
  line((D * sx, 0.42), (D * sx, yb), stroke: (paint: c.red, thickness: 0.8pt, dash: "dashed"))
  content((D * sx, 0.46), anchor: "south", lab(size: 8pt, fill: c.red)[光が 3.0 m 進む時間])
})
