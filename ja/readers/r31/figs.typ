// 読み物第31巻の図（CeTZ）
// 曲線と点はすべて式から描く。式と、図に書いた数は checks/check_r31.py で確かめる。
// 色の意味（章をまたいで変えない）：正の電荷・陽イオンと、その速度・道すじ・電流＝橙、電子＝灰、ポテンシャル＝紫、
// 電場＝青、磁場＝緑、力＝赤。物体（磁石・輪・板・弦）は黒。
// 本編第31巻の図と違うところ：本編の図1.1は電子が青、図7.1はベクトルポテンシャルが青、図9.1は橙・青・緑。
// ここでは青を電場、緑を磁場にとっておくため、電子を灰、ポテンシャルを紫、図5.3を灰と赤にした。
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
// 陽イオン（＋）と電子（−）の印
#let ion(p, size: 9pt) = cetz.draw.content(p, text(size: size, weight: "bold", fill: c.orange)[$+$])
#let ele(p, size: 9pt) = cetz.draw.content(p, text(size: size, weight: "bold", fill: c.sub)[$-$])
// 正の電荷の粒
#let pos(p, r: 0.13) = {
  import cetz.draw: *
  circle(p, radius: r, fill: c.orange, stroke: none)
  content(p, text(size: 8pt, weight: "bold", fill: white)[$+$])
}

// ── 見取り図（はじめに図0.1、おわりに図0.2）─────────────────
#let map-draw(route: false) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let node(p, w, body, col, fc, hh: 0.55) = {
    rect((p.at(0) - w, p.at(1) - hh), (p.at(0) + w, p.at(1) + hh), radius: 0.12, fill: fc, stroke: (paint: col, thickness: 1pt))
    content(p, align(center, { set par(leading: 0.45em, first-line-indent: 0em); text(size: 9.5pt, weight: "bold", fill: col, body) }))
  }
  let J = (1.0, 0)
  let A = (4.75, 0)
  let F = (8.75, 0)
  let P = (13.05, 0)
  let T = (9.6, 2.3)
  let S = (8.8, -2.1)
  let st = (paint: c.sub, thickness: 0.8pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  let rt = (paint: c.purple.transparentize(50%), thickness: 5pt, cap: "round")
  // 各章の関係（太い線）は、矢印の下に敷く
  if route {
    line((2.15, 0), (3.45, 0), stroke: rt)             // 第1章
    line((6.05, 0), (7.2, 0), stroke: rt)             // 第2章：ポテンシャル → 表
    line((10.3, 0), (11.95, 0), stroke: rt)           // 第2章：表 → 力
    bezier((7.75, 0.62), (8.6, 0.62), (7.55, 1.5), (8.8, 1.5), stroke: rt)   // 第3章
    line((13.05, -1.55), (13.05, -0.7), stroke: rt)   // 第4章
    line((8.75, -1.55), (8.75, -0.7), stroke: rt)     // 第5章
    line((9.35, 0.65), (9.52, 1.65), stroke: rt)
    line((11.4, 1.95), (12.45, 0.75), stroke: rt)
  }
  node(J, 1.0, [電荷と電流\ $J^mu$], c.orange, c.orange-l)
  node(A, 1.15, [ポテンシャル\ $A^mu$], c.purple, c.purple-l)
  node(F, 1.4, [電場と磁場の表\ $F^(mu nu)$], c.blue, c.blue-l)
  node(P, 0.95, [荷電粒子], c.orange, c.orange-l)
  node(T, 1.7, [エネルギーと\ 運動量の表 $T^(mu nu)$], c.ink, c.gray-l)
  node(S, 5.2, [1つの作用（粒子の項 ＋ 結びつきの項 ＋ 場の項）], c.ink, white, hh: 0.45)
  // 上の段の矢印
  line((2.08, 0), (3.52, 0), stroke: st, mark: mk)
  content((2.8, 0.14), anchor: "south", lab(size: 8pt)[光の速さで\ 伝わる])
  line((5.98, 0), (7.27, 0), stroke: st, mark: mk)
  content((6.62, 0.14), anchor: "south", lab(size: 8pt)[微分して\ 組む])
  line((10.23, 0), (12.02, 0), stroke: st, mark: mk)
  content((11.15, 0.14), anchor: "south", lab(size: 8pt)[速度と組む\ （力）])
  // 見る人を変える（自分にもどる輪）
  bezier((7.75, 0.62), (8.6, 0.62), (7.55, 1.5), (8.8, 1.5), stroke: st)
  line((8.66, 0.86), (8.6, 0.64), stroke: st, mark: mk)
  content((7.6, 1.35), anchor: "south-east", lab(size: 8pt)[見る人を変えると、\ 電場と磁場がまざる])
  // エネルギーと運動量
  line((9.35, 0.63), (9.53, 1.68), stroke: st, mark: mk)
  content((9.6, 1.12), anchor: "west", lab(size: 8pt)[2つかけて組む])
  line((11.36, 2.0), (12.5, 0.63), stroke: st, mark: mk)
  content((12.1, 1.55), anchor: "west", lab(size: 8pt)[減った分を\ 渡す])
  // 作用から
  line((8.75, -1.6), (8.75, -0.63), stroke: st, mark: mk)
  content((8.9, -1.1), anchor: "west", lab(size: 8pt)[場を少しずらす])
  line((13.05, -1.6), (13.05, -0.63), stroke: st, mark: mk)
  content((12.9, -1.1), anchor: "east", lab(size: 8pt)[道すじを\ 少しずらす])
  // 輪がとじる
  line((13.8, 0.63), (13.8, 3.1), (1.0, 3.1), (1.0, 0.63), stroke: st, mark: mk)
  content((4.6, 3.2), anchor: "south", lab(size: 8pt)[動く電荷は、電流でもある])
  if route {
    let tag(p, n) = {
      circle(p, radius: 0.2, fill: c.purple, stroke: none)
      content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
    }
    tag((2.8, -0.36), 1)
    tag((6.62, -0.36), 2)
    tag((11.15, -0.36), 2)
    tag((8.18, 1.52), 3)
    tag((13.35, -1.1), 4)
    tag((8.45, -1.1), 5)
    tag((9.1, 1.2), 5)
  }
})
#let figmap = map-draw(route: false)
#let figmap2 = map-draw(route: true)

// ── 第1章 ─────────────────────────────────────────────
// 図1.1：1 m の導線を2人で見る。1つの印が5個分（導線の系：20と20、電子の系：25と16）
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let L = 8.0
  let row(y0, np, nm, name, r1, r2, r3) = {
    rect((0, y0 - 0.42), (L, y0 + 0.42), stroke: none, fill: c.gray-l)
    line((-0.15, y0 - 0.42), (L + 0.15, y0 - 0.42), stroke: 0.8pt + c.ink)
    line((-0.15, y0 + 0.42), (L + 0.15, y0 + 0.42), stroke: 0.8pt + c.ink)
    for k in range(np) { ion(((k + 0.5) * L / np, y0 + 0.17)) }
    for k in range(nm) { ele(((k + 0.5) * L / nm, y0 - 0.19)) }
    content((-0.3, y0), anchor: "east", lab(name))
    content((L + 0.35, y0 + 0.36), anchor: "west", lab(fill: c.orange, r1))
    content((L + 0.35, y0 - 0.04), anchor: "west", lab(fill: c.sub, r2))
    content((L + 0.35, y0 - 0.46), anchor: "west", text(size: 8.5pt, weight: "bold", r3))
  }
  // 1 m
  line((0, 3.55), (L, 3.55), stroke: 0.6pt + c.ink, mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.4))
  content((L / 2, 3.62), anchor: "south", lab(size: 8pt)[1 m])
  row(2.75, 20, 20, [導線の横に\ 立つ人], [陽イオン 100個], [電子 100個], [中性])
  arr((3.0, 2.05), (5.0, 2.05), color: c.sub, w: 1.2pt)
  content((5.1, 2.05), anchor: "west", lab(size: 8pt, fill: c.sub)[電子 $0.60 c$])
  row(0.6, 25, 16, [電子と並んで\ 走る人], [陽イオン 125個], [電子 80個], [正に帯電])
  arr((5.0, 1.3), (3.0, 1.3), color: c.orange, w: 1.2pt)
  content((5.1, 1.3), anchor: "west", lab(size: 8pt, fill: c.orange)[陽イオン $0.60 c$])
})

// 図1.2：電荷密度と電流密度の平面。右へ 0.60c で走る人から見た移り方。
// 止まった電荷 (4, 0) → (5, −3)、導線 (0, −4) → (3, −5)。双曲線 (cρ)² − J² = ±16 の上を動く
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.56
  let ax = (paint: c.sub, thickness: 0.6pt)
  line((-0.5, 0), (7.4 * s, 0), stroke: ax, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -5.9 * s), (0, 1.6 * s), stroke: ax, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((7.5 * s, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[電荷密度 $c rho$])
  content((0, 1.7 * s), anchor: "south", lab(size: 8pt, fill: c.sub)[電流密度 $J_x$])
  line((0, 0), (5.6 * s, -5.6 * s), stroke: (paint: c.line, thickness: 0.8pt))
  let hy = (paint: c.sub, thickness: 0.8pt, dash: "dashed")
  curve(q => (4 * calc.cosh(q) * s, -4 * calc.sinh(q) * s), 0, 1.05, n: 40, stroke: hy)
  curve(q => (4 * calc.sinh(q) * s, -4 * calc.cosh(q) * s), 0, 0.85, n: 40, stroke: hy)
  // 動き（矢印は双曲線の少し外側に、弧にそって）
  let q1 = calc.ln(2)   // tanh q = 0.60
  curve(q => (4 * calc.cosh(q) * s, -4 * calc.sinh(q) * s), 0, q1, n: 20, stroke: (paint: c.orange, thickness: 1.6pt))
  curve(q => (4 * calc.sinh(q) * s, -4 * calc.cosh(q) * s), 0, q1, n: 20, stroke: (paint: c.orange, thickness: 1.6pt))
  arr((4 * calc.cosh(0.45) * s, -4 * calc.sinh(0.45) * s), (4 * calc.cosh(0.56) * s, -4 * calc.sinh(0.56) * s), color: c.orange, w: 1.6pt, s: 0.7)
  arr((4 * calc.sinh(0.45) * s, -4 * calc.cosh(0.45) * s), (4 * calc.sinh(0.56) * s, -4 * calc.cosh(0.56) * s), color: c.orange, w: 1.6pt, s: 0.7)
  for p in ((4, 0), (0, -4)) { circle((p.at(0) * s, p.at(1) * s), radius: 0.085, fill: white, stroke: 1.2pt + c.orange) }
  for p in ((5, -3), (3, -5)) { circle((p.at(0) * s, p.at(1) * s), radius: 0.085, fill: c.orange, stroke: none) }
  content((4 * s, 0.14), anchor: "south", lab[止まった電荷 $(4, 0)$])
  content((5 * s + 0.2, -3 * s), anchor: "west", lab[$(5, -3)$：密度が上がり、\ 電流が現れる])
  content((-0.16, -4 * s), anchor: "east", lab[中性の導線 $(0, -4)$])
  content((0.14, -5 * s - 0.42), anchor: "north-west", lab[$(3, -5)$：電荷が現れる])
})

// 図1.3：「その場で」の保存
#let fig13 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let bx(x, w: 1.9) = rect((x, 0), (x + w, 1.7), stroke: 1pt + c.ink, fill: c.gray-l)
  // 左：消えて、遠くに現れる
  content((2.95, 2.45), lab(size: 9pt)[ここで消えて、遠くに現れる])
  bx(0)
  bx(4.0)
  for p in ((0.45, 1.2), (0.5, 0.45)) { pos(p) }
  circle((1.4, 1.1), radius: 0.14, stroke: (paint: c.orange, thickness: 0.8pt, dash: "dashed"), fill: white)
  content((1.4, 0.82), anchor: "north", lab(size: 8pt, fill: c.orange)[消えた])
  for p in ((4.5, 0.5), (4.6, 1.25)) { pos(p) }
  pos((5.35, 1.1))
  content((5.35, 0.86), anchor: "north", lab(size: 8pt, fill: c.orange)[現れた])
  content((2.95, 0.85), lab(size: 8pt)[すき間は\ 通らない])
  content((2.95, -0.35), text(size: 9pt, weight: "bold", fill: c.red)[起こらない])
  // 右：壁を通って流れ出る
  group({
    translate((8.0, 0))
    content((1.75, 2.45), lab(size: 9pt)[壁を通って、流れ出る])
    bx(0)
    for p in ((0.45, 1.2), (0.6, 0.45)) { pos(p) }
    pos((1.45, 0.95))
    arr((1.65, 0.95), (2.75, 0.95), color: c.orange, w: 1.3pt)
    pos((3.0, 0.95))
    content((3.0, 1.25), anchor: "south", lab(size: 8pt, fill: c.orange)[すぐ外へ])
    content((1.75, -0.35), text(size: 9pt, weight: "bold", fill: c.blue)[これだけが起こる])
  })
})

// 図1.4：0.60c で右へ動く 1.0 nC の電荷のまわりの等ポテンシャル線（楕円）と、止まった電荷の円（破線）。
// 18 V、9.0 V、6.0 V の線。止まった電荷の半径 0.5、1.0、1.5 m、楕円は横の半径がその 1.25 倍
#let fig14 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.0
  let g = 1.25
  let ax = (paint: c.sub, thickness: 0.5pt)
  line((-2.1, 0), (2.4, 0), stroke: ax)
  line((0, -2.05), (0, 2.1), stroke: ax)
  for a in (0.5, 1.0, 1.5) {
    circle((0, 0), radius: a * s, stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"))
    curve(q => (a * calc.cos(q * 1rad) * s, g * a * calc.sin(q * 1rad) * s), 0, 2 * calc.pi, n: 120, stroke: 1.2pt + c.purple)
  }
  pos((0, 0))
  arr((0.2, 0), (0.85, 0), color: c.orange, w: 1.4pt)
  // 測った2点
  circle((1.0 * s, 0), radius: 0.065, fill: c.ink, stroke: none)
  circle((0, 1.0 * s), radius: 0.065, fill: c.ink, stroke: none)
  line((1.0 * s + 0.05, 0.06), (2.55, 0.95), stroke: 0.5pt + c.ink)
  content((2.6, 0.98), anchor: "west", lab[前へ 1.0 m：9.0 V（止まっているときと同じ）])
  line((0.06, 1.0 * s + 0.05), (2.0, 1.85), stroke: 0.5pt + c.ink)
  content((2.05, 1.88), anchor: "west", lab[真横へ 1.0 m：11 V（1.25倍）])
  content((2.6, -0.95), anchor: "west", lab(fill: c.purple)[実線：$0.60 c$ で動く電荷])
  content((2.6, -1.4), anchor: "west", lab(fill: c.sub)[破線：止まっている電荷])
  content((2.6, -0.42), anchor: "west", lab(size: 8pt, fill: c.orange)[電荷の速度は右向き])
})

// ── 第2章 ─────────────────────────────────────────────
// 図2.1：コンデンサーの極板を、横に立つ人と、板にそって右へ 0.60c で走る人が見る（電荷の数と矢印の数は 4：5）
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let panel(ox, n, ne, title, note) = {
    group({
      translate((ox, 0))
      let L = 4.2
      line((-0.1, 0), (L + 0.1, 0), stroke: 2pt + c.ink)
      line((-0.1, 2.0), (L + 0.1, 2.0), stroke: 2pt + c.ink)
      for k in range(n) {
        ion(((k + 0.5) * L / n, -0.22), size: 8.5pt)
        ele(((k + 0.5) * L / n, 2.2), size: 8.5pt)
      }
      for k in range(ne) { arr(((k + 0.5) * L / ne, 0.15), ((k + 0.5) * L / ne, 1.85), color: c.blue, w: 1.2pt) }
      content((L / 2, 2.95), anchor: "south", lab(size: 9pt, title))
      content((L / 2, -0.5), anchor: "north", text(size: 9pt, weight: "bold", fill: c.blue, note))
    })
  }
  panel(0, 8, 4, [板の横に立つ人], [電場 4])
  panel(7.2, 10, 5, [右へ $0.60 c$ で走る人], [電場 5])
  arr((8.9, 2.55), (7.6, 2.55), color: c.ink, w: 1.1pt)
  content((9.0, 2.55), anchor: "west", lab(size: 8pt)[板は左へ動く])
})

// 図2.2：16マスの表。電場＝青、磁場＝緑。左下は、右上を折り返して符号を逆にしたもの
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (w, h) = (1.35, 0.86)
  let cells = (
    ([$0$], [$E_x \/ c$], [$E_y \/ c$], [$E_z \/ c$]),
    ([$-E_x \/ c$], [$0$], [$B_z$], [$-B_y$]),
    ([$-E_y \/ c$], [$-B_z$], [$0$], [$B_x$]),
    ([$-E_z \/ c$], [$B_y$], [$-B_x$], [$0$]),
  )
  let names = ([時], [$x$], [$y$], [$z$])
  for i in range(4) {
    content(((i + 0.5) * w, 0.14), anchor: "south", lab(size: 9pt, names.at(i)))
    content((-0.18, -(i + 0.5) * h), anchor: "east", lab(size: 9pt, names.at(i)))
    for j in range(4) {
      let k = if i == j { 0 } else if i == 0 or j == 0 { 1 } else { 2 }
      let (fc, tc) = ((white, c.sub), (c.blue-l, c.blue), (c.green-l, c.green)).at(k)
      rect((j * w, -i * h), ((j + 1) * w, -(i + 1) * h), fill: fc, stroke: 0.5pt + c.sub)
      content(((j + 0.5) * w, -(i + 0.5) * h), text(size: 9.5pt, fill: tc, weight: if j > i { "bold" } else { "regular" }, cells.at(i).at(j)))
    }
  }
  // 自由な6マスを太く囲む
  line((w, 0), (4 * w, 0), (4 * w, -3 * h), (3 * w, -3 * h), (3 * w, -2 * h), (2 * w, -2 * h), (2 * w, -h), (w, -h), close: true, stroke: 2pt + c.ink)
  let X = 4 * w + 0.35
  content((X, -0.35), anchor: "west", lab(fill: c.blue)[青：電場（時間と空間の組）])
  content((X, -0.85), anchor: "west", lab(fill: c.green)[緑：磁場（空間どうしの組）])
  content((X, -1.75), anchor: "west", lab[太い枠：自由に決まる6マス])
  content((X, -2.65), anchor: "west", lab(fill: c.sub)[左下の6マス：枠の中を折り返し、\ 符号を逆にしたもの])
})

// ── 第3章 ─────────────────────────────────────────────
// 図3.1：輪を右へ動かす／磁石を左へ動かす。磁場は手前向き。左の辺の電子は、どちらでも上へ押される
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let panel(ox, title, which) = {
    group({
      translate((ox, 0))
      content((2.6, 3.1), anchor: "south", lab(size: 9pt, title))
      // 磁場のある範囲
      rect((0, 0), (2.7, 2.7), fill: c.green-l, stroke: none)
      for i in range(4) { for j in range(4) { odot((0.4 + 0.63 * i, 0.4 + 0.63 * j)) } }
      // 磁石を動かすときの電場（範囲の中で下向き）
      if which == 2 { for x in (0.72, 1.98) { arr((x, 2.45), (x, 0.3), color: c.blue, w: 1.3pt) } }
      // 輪（左の辺が磁場の中、右の辺は外）
      rect((1.35, 0.45), (4.6, 2.25), stroke: 1.8pt + c.ink)
      arr((2.95, 0.22), (4.0, 0.22), color: c.orange, w: 1.3pt)
      content((4.1, 0.2), anchor: "west", lab(size: 8pt, fill: c.orange)[電流])
      // 電子と力
      circle((1.35, 1.15), radius: 0.15, fill: c.sub, stroke: none)
      content((1.35, 1.15), text(size: 8pt, weight: "bold", fill: white)[$-$])
      arr((1.35, 1.32), (1.35, 2.08), color: c.red, w: 1.8pt, s: 0.7)
      if which == 1 {
        arr((4.75, 1.35), (5.6, 1.35), color: c.ink, w: 1.3pt)
        content((5.2, 1.5), anchor: "south", lab(size: 8pt)[輪])
      } else {
        arr((-0.1, 1.35), (-0.95, 1.35), color: c.ink, w: 1.3pt)
        content((-0.5, 1.5), anchor: "south", lab(size: 8pt)[磁石])
      }
    })
  }
  panel(0, [輪を右へ：電子を押すのは磁場の力], 1)
  panel(8.1, [磁石を左へ：電子を押すのは電場の力], 2)
})

// 図3.2：電場と磁場の平面（横 cB_z、縦 E_y）。右へ 0.60c で走ると (0,4) → (−3,5)、(5,3) → (4,0)
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.55
  let ax = (paint: c.sub, thickness: 0.6pt)
  // 45°の線で分かれた2つの側
  line((0, 0), (6.4 * s, 6.4 * s), (-5.2 * s, 6.4 * s), (-5.2 * s, 5.2 * s), close: true, fill: c.blue-l, stroke: none)
  line((0, 0), (6.4 * s, 6.4 * s), (6.4 * s, -1.6 * s), (1.6 * s, -1.6 * s), close: true, fill: c.green-l, stroke: none)
  line((-5.2 * s, 5.2 * s), (1.6 * s, -1.6 * s), stroke: 0.8pt + c.line)
  line((0, 0), (6.4 * s, 6.4 * s), stroke: 0.8pt + c.line)
  line((-5.4 * s, 0), (7.0 * s, 0), stroke: ax, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.6 * s), (0, 7.0 * s), stroke: ax, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((7.1 * s, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[磁場 $c B$])
  content((0, 7.1 * s), anchor: "south", lab(size: 8pt, fill: c.sub)[電場 $E$])
  let hy = (paint: c.sub, thickness: 0.8pt, dash: "dashed")
  let up(q) = (4 * calc.sinh(q) * s, 4 * calc.cosh(q) * s)
  let rg(q) = (4 * calc.cosh(q) * s, 4 * calc.sinh(q) * s)
  curve(up, -1.02, 1.02, n: 50, stroke: hy)
  let q1 = calc.ln(2)
  curve(rg, -0.38, q1, n: 50, stroke: hy)
  curve(up, 0, -q1, n: 20, stroke: 1.8pt + c.blue)
  arr(up(-0.36), up(-0.47), color: c.blue, w: 1.8pt, s: 0.75)
  curve(rg, q1, 0, n: 20, stroke: 1.8pt + c.green)
  arr(rg(0.36), rg(0.25), color: c.green, w: 1.8pt, s: 0.75)
  circle(up(0), radius: 0.085, fill: white, stroke: 1.2pt + c.blue)
  circle(up(-q1), radius: 0.085, fill: c.blue, stroke: none)
  circle(rg(q1), radius: 0.085, fill: white, stroke: 1.2pt + c.green)
  circle(rg(0), radius: 0.085, fill: c.green, stroke: none)
  content((0.14, 3.75 * s), anchor: "north-west", lab(fill: c.blue)[電場 4 だけ])
  content((-3 * s - 0.15, 5 * s - 0.1), anchor: "north-east", lab(fill: c.blue)[電場 5\ 磁場 3（奥向き）])
  content((5 * s + 0.2, 3 * s), anchor: "west", lab(fill: c.green)[電場 3\ 磁場 5])
  content((4 * s + 0.12, -0.1), anchor: "north-west", lab(fill: c.green)[磁場 4 だけ])
  content((6.6 * s, 6.3 * s), anchor: "west", lab(fill: c.blue)[青の側：電場が勝つ])
  content((6.6 * s, 5.45 * s), anchor: "west", lab(fill: c.green)[緑の側：磁場が勝つ])
})

// 図3.3：導線のそばの電荷。左は導線の系（磁場の力）、右は電荷の系（電場の力）
#let fig33 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let panel(ox, np, nm, title) = {
    group({
      translate((ox, 0))
      let L = 5.0
      content((L / 2, 3.2), anchor: "south", lab(size: 9pt, title))
      rect((0, -0.4), (L, 0.4), stroke: none, fill: c.gray-l)
      line((-0.1, -0.4), (L + 0.1, -0.4), stroke: 0.8pt + c.ink)
      line((-0.1, 0.4), (L + 0.1, 0.4), stroke: 0.8pt + c.ink)
      for k in range(np) { ion(((k + 0.5) * L / np, 0.16), size: 8.5pt) }
      for k in range(nm) { ele(((k + 0.5) * L / nm, -0.18), size: 8.5pt) }
      arr((L / 2, 1.75), (L / 2, 2.75), color: c.red, w: 1.8pt, s: 0.75)
      content((L / 2 + 0.15, 2.5), anchor: "west", lab(fill: c.red)[力])
      if np == nm {
        for x in (0.5, 1.5, 3.5, 4.5) { otimes((x, 1.05)); otimes((x, 1.85)) }
        arr((L / 2 + 0.18, 1.55), (L / 2 + 1.15, 1.55), color: c.orange, w: 1.4pt)
        arr((1.7, -0.68), (3.3, -0.68), color: c.sub, w: 1.2pt)
        content((L / 2, -0.8), anchor: "north", lab(size: 8pt, fill: c.sub)[電子は右へ。導線は中性])
      } else {
        for x in (0.7, 1.6, 3.4, 4.3) { arr((x, 0.6), (x, 1.75), color: c.blue, w: 1.3pt) }
        arr((3.3, -0.68), (1.7, -0.68), color: c.orange, w: 1.2pt)
        content((L / 2, -0.8), anchor: "north", lab(size: 8pt, fill: c.orange)[陽イオンは左へ。導線は正に帯電])
      }
      pos((L / 2, 1.55), r: 0.16)
    })
  }
  panel(0, 12, 12, [導線の横に立つ人：磁場の力])
  panel(7.6, 15, 10, [電荷と並んで走る人：電場の力])
})

// 図3.4：(a) 止まった電荷と (b) 右へ 0.80c で動く電荷の電気力線（どちらも16本、tan θ = γ tan θ′）。
// (c) 点 P に届いている知らせは、4 m 手前から 5 m 進んできた（3：4：5）
#let fig34 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let panel(cx, g, title) = {
    for k in range(16) {
      let a = k * 22.5deg
      let ang = calc.atan2(calc.cos(a), g * calc.sin(a))
      line((cx + 0.2 * calc.cos(ang), 0.2 * calc.sin(ang)), (cx + 1.45 * calc.cos(ang), 1.45 * calc.sin(ang)), stroke: 1pt + c.blue)
    }
    pos((cx, 0))
    content((cx, -1.75), anchor: "north", lab(title))
  }
  panel(0, 1.0, [(a) 止まった電荷])
  panel(4.0, 5 / 3, [(b) $0.80 c$ で右へ動く電荷])
  arr((5.5, -0.55), (6.2, -0.55), color: c.orange, w: 1.3pt)
  // (c) 1 m = 0.72 cm
  group({
    translate((11.2, -0.95))
    let u = 0.72
    let R = (-4 * u, 0)
    let P = (0, 3 * u)
    line((-4 * u - 0.4, 0), (1.3, 0), stroke: 0.6pt + c.line)
    line(R, P, stroke: (paint: c.ink, thickness: 0.9pt, dash: "dashed"), mark: (end: "stealth", fill: c.ink, scale: 0.5))
    line((0, 0.2), (0, 3 * u - 0.05), stroke: 0.6pt + c.line)
    circle(R, radius: 0.13, fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.8pt, dash: "dashed"))
    pos((0, 0))
    arr((0.2, 0), (0.95, 0), color: c.orange, w: 1.3pt)
    circle(P, radius: 0.06, fill: c.ink, stroke: none)
    arr((0, 3 * u + 0.05), (0, 3 * u + 0.75), color: c.blue, w: 1.6pt, s: 0.7)
    content((0.14, 3 * u + 0.5), anchor: "west", lab(fill: c.blue)[P の電場])
    content((0.12, 3 * u - 0.12), anchor: "north-west", lab[P])
    content((-2 * u - 0.12, 1.5 * u + 0.14), anchor: "south-east", lab[知らせ\ 5 m])
    content((0.12, 1.35 * u), anchor: "west", lab(size: 8pt)[3 m])
    content((-2 * u, -0.1), anchor: "north", lab(size: 8pt)[4 m])
    content((-4 * u, -0.22), anchor: "north", lab(size: 8pt, fill: c.orange)[手前])
    content((0, -0.22), anchor: "north", lab(size: 8pt, fill: c.orange)[いま])
    content((-1.3, -0.8), anchor: "north", lab[(c) P に届いている知らせ])
  })
})

// ── 第4章 ─────────────────────────────────────────────
// 図4.1：同じ2点を結ぶ2本の道と、そのあいだを貫く磁場（手前向き）。実際の道は上にふくらんだ円弧（時計回り）
// 弦の半分 a = 3.4、ふくらみ h：円の半径 (a² + h²)/(2h)
#let arc41(h, x) = { let a = 3.4; let r = (a * a + h * h) / (2 * h); calc.sqrt(r * r - x * x) - (r - h) }
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 3.4
  let (h1, h2) = (2.0, 0.85)
  let N = 60
  let xs = range(N + 1).map(i => -a + 2 * a * i / N)
  line(..xs.map(x => (x, arc41(h1, x))), ..xs.rev().map(x => (x, arc41(h2, x))), close: true, fill: c.purple-l, stroke: none)
  for i in range(9) { for j in range(4) { odot((-3.6 + 0.9 * i, -0.2 + 0.8 * j), r: 0.075) } }
  line(..xs.map(x => (x, arc41(h1, x))), stroke: 1.8pt + c.orange)
  line(..xs.map(x => (x, arc41(h2, x))), stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  arr((0.15, arc41(h1, 0.15)), (0.5, arc41(h1, 0.5)), color: c.orange, w: 1.8pt, s: 0.8)
  arr((0.15, arc41(h2, 0.15)), (0.5, arc41(h2, 0.5)), color: c.orange, w: 1.2pt, s: 0.7)
  for (x, n) in ((-a, [始まり]), (a, [終わり])) {
    circle((x, 0), radius: 0.08, fill: c.ink, stroke: none)
    content((x, -0.38), anchor: "north", lab(n))
  }
  arr((-1.7, arc41(h1, -1.7) - 0.02), (-1.35, arc41(h1, -1.7) - 0.78), color: c.red, w: 1.5pt, s: 0.7)
  content((-1.26, 1.05), anchor: "west", lab(size: 8pt, fill: c.red)[磁場の力])
  content((4.0, 2.2), anchor: "west", lab(fill: c.orange)[実線：実際の道])
  content((4.0, 1.78), anchor: "west", lab(fill: c.orange)[破線：少しずらした道])
  content((4.0, 0.85), anchor: "west", lab(fill: c.purple)[塗った面を貫く磁束に、\ 電荷をかけたものが、\ $q bold(A)$ の足し算の差])
  content((4.0, -0.1), anchor: "west", lab(fill: c.green)[磁場は手前向き])
})

// 図4.2：A = (0, Bx, 0) の矢印（紫）と、原点から上へ動き出した陽子の円軌道（橙）。1 cm = 図の 0.62 cm、半径 2.1 cm
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let u = 0.62
  let R = 2.1 * u
  let ax = (paint: c.sub, thickness: 0.6pt)
  line((-1.9, 0), (4.2, 0), stroke: ax, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.9), (0, 2.1), stroke: ax, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4.3, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 2.2), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  // A の矢印：長さは x に比例
  for xg in (-1.5, -0.75, 0.75, 1.5, 2.25, 3.0, 3.75) {
    for yg in (-1.75, 0.0, 1.75) {
      let ln = 0.17 * xg
      arr((xg, yg - ln), (xg, yg + ln), color: c.purple, w: 1pt, s: 0.5)
    }
  }
  circle((R, 0), radius: R, stroke: 1.7pt + c.orange)
  arr((R - 0.1, R), (R + 0.18, R), color: c.orange, w: 1.7pt, s: 0.8)
  pos((0, 0))
  arr((0, 0.18), (0, 1.0), color: c.orange, w: 1.7pt, s: 0.7)
  circle((2 * R, 0), radius: 0.07, fill: c.orange, stroke: none)
  arr((2 * R, -0.08), (2 * R, -0.95), color: c.orange, w: 1.7pt, s: 0.7)
  let X = 5.0
  content((X, 1.55), anchor: "west", lab(fill: c.purple)[紫：ベクトルポテンシャル $bold(A)$\ （右へ行くほど大きい）])
  content((X, 0.75), anchor: "west", lab(fill: c.orange)[左端 $x = 0$：上向きに $m v$、$q bold(A)$ は0])
  content((X, 0.2), anchor: "west", lab(fill: c.orange)[まん中 $x = 2.1$~cm：$m v_y$ は0、$q bold(A)$ が $m v$])
  content((X, -0.35), anchor: "west", lab(fill: c.orange)[右端 $x = 4.2$~cm：下向きに $m v$、$q bold(A)$ が $2 m v$])
  content((X, -0.95), anchor: "west", text(size: 8.5pt, weight: "bold")[足すと、どこでも $m v$])
  odot((X + 0.1, -1.55))
  content((X + 0.3, -1.55), anchor: "west", lab(fill: c.green)[磁場は手前向き、0.50 T])
})

// ── 第5章 ─────────────────────────────────────────────
// 図5.1：座標が無数にある弦と、時刻と場所の範囲の中だけでのずらし
#let U51(x) = 0.55 * calc.sin(2 * calc.pi * x / 5.6 * 1rad) * calc.exp(-calc.pow((x - 2.8) / 2.6, 2))
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  content((2.8, 2.35), anchor: "south", lab(size: 9pt)[点ごとに、座標が1つ])
  line((0, 1.0), (5.6, 1.0), stroke: (paint: c.line, thickness: 0.8pt, dash: "dashed"))
  curve(x => (x, 1.0 + U51(x)), 0, 5.6, n: 90, stroke: 1.6pt + c.ink)
  for k in range(1, 14) {
    let x = 0.4 * k
    circle((x, 1.0 + U51(x)), radius: 0.055, fill: c.ink, stroke: none)
    line((x, 1.0 + U51(x) - 0.32), (x, 1.0 + U51(x) + 0.32), stroke: 0.7pt + c.sub, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.3))
  }
  content((2.8, 0.05), anchor: "north", lab(size: 8pt, fill: c.sub)[どの点も、上下に動ける])
  group({
    translate((8.0, 0))
    content((2.4, 2.35), anchor: "south", lab(size: 9pt)[この範囲の中だけで、ずらす])
    line((0, 0), (4.9, 0), stroke: 0.6pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((0, 0), (0, 2.2), stroke: 0.6pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((4.9, -0.1), anchor: "north-east", lab(size: 8pt, fill: c.sub)[場所])
    content((-0.1, 2.2), anchor: "north-east", lab(size: 8pt, fill: c.sub)[時刻])
    rect((0.6, 0.35), (4.2, 1.95), stroke: 1pt + c.ink, fill: white)
    for (r, k) in ((0.62, 82%), (0.42, 65%), (0.22, 45%)) {
      circle((2.4, 1.15), radius: (r * 2.1, r), fill: c.sub.transparentize(k), stroke: none)
    }
    content((2.4, 1.15), lab(size: 8pt)[ずらす])
    content((4.3, 1.75), anchor: "west", lab(size: 8pt)[ふちでは\ ずらさない])
  })
})

// 図5.3：エネルギーと運動量の、16マスの表
#let fig53 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (w, h) = (1.05, 0.72)
  let top = c.sub.lighten(45%)
  let mid = c.gray-l
  rect((0, 0), (w, -h), fill: top, stroke: 0.5pt + c.ink)
  for j in range(1, 4) { rect((j * w, 0), ((j + 1) * w, -h), fill: mid, stroke: 0.5pt + c.ink) }
  for i in range(1, 4) { rect((0, -i * h), (w, -(i + 1) * h), fill: mid, stroke: 0.5pt + c.ink) }
  for i in range(1, 4) { for j in range(1, 4) { rect((j * w, -i * h), ((j + 1) * w, -(i + 1) * h), fill: c.red-l, stroke: 0.5pt + c.ink) } }
  content((w / 2, -h / 2), text(size: 9pt, weight: "bold")[$T^(0 0)$])
  for (j, m) in ((1, $T^(0 1)$), (2, $T^(0 2)$), (3, $T^(0 3)$)) { content(((j + 0.5) * w, -h / 2), lab(size: 9pt, m)) }
  for (i, m) in ((1, $T^(1 0)$), (2, $T^(2 0)$), (3, $T^(3 0)$)) { content((w / 2, -(i + 0.5) * h), lab(size: 9pt, m)) }
  content((2.5 * w, -2.5 * h), box(fill: c.red-l, inset: (x: 3pt, y: 3pt), text(size: 9pt, fill: c.red, weight: "bold")[押す力・引く力]))
  let X = 4 * w + 0.4
  line((w / 2, 0.02), (w / 2, 0.38), (X - 0.1, 0.38), stroke: 0.5pt + c.ink)
  content((X, 0.38), anchor: "west", lab[左上：そこにあるエネルギー（1 m³ あたり）])
  content((X, -0.5 * h - 0.05), anchor: "west", lab[1行目：そこにある運動量（$times c$）])
  content((X, -1.5 * h), anchor: "west", lab[1列目：エネルギーの流れ（$div c$）])
  content((X, -2.75 * h), anchor: "west", lab(fill: c.red)[右下の9マス：運動量の流れ。\ 面を押す力、引く力として現れる])
})

// 図5.4：長いコイルの中の磁場。横へ押し、磁場の向きには引く。矢印の長さは同じ
#let fig54 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (L, H) = (7.6, 1.8)
  rect((0, 0), (L, H), fill: c.green-l, stroke: none)
  for y in (0.36, 0.9, 1.44) {
    line((0.1, y), (L - 0.1, y), stroke: 0.9pt + c.green)
    arr((0.75, y), (1.15, y), color: c.green, w: 0.9pt)
    arr((L - 0.75, y), (L - 0.35, y), color: c.green, w: 0.9pt)
  }
  // 巻き線（磁場が右向きなので、上は手前向き、下は奥向き）
  for k in range(20) {
    let x = 0.19 + 0.38 * k
    odot((x, H + 0.15), r: 0.13, col: c.orange)
    otimes((x, -0.15), r: 0.13, col: c.orange)
  }
  let d = 0.85
  for x in (1.7, 5.9) {
    arr((x, H + 0.32), (x, H + 0.32 + d), color: c.red, w: 1.8pt, s: 0.75)
    arr((x, -0.32), (x, -0.32 - d), color: c.red, w: 1.8pt, s: 0.75)
  }
  // 切り口の両側が引き合う
  line((L / 2, 0.02), (L / 2, H - 0.02), stroke: (paint: c.ink, thickness: 0.9pt, dash: "dashed"))
  arr((L / 2 - 0.12 - d, 0.63), (L / 2 - 0.12, 0.63), color: c.red, w: 1.8pt, s: 0.75)
  arr((L / 2 + 0.12 + d, 1.17), (L / 2 + 0.12, 1.17), color: c.red, w: 1.8pt, s: 0.75)
  content((L + 0.35, H + 0.75), anchor: "west", lab(fill: c.red)[磁場に垂直な向きには、\ 巻き線を外へ押す])
  content((L + 0.35, H / 2), anchor: "west", lab(fill: c.red)[磁場の向きには、\ 切り口の両側が\ 引き合う])
  content((L + 0.35, -0.5), anchor: "west", lab(fill: c.orange)[巻き線の電流])
})

// 図2.3　電荷あたりの力。速度の向きが右なら磁場による力は下向き。
#let fig-force = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  arr((-1, -0.44), (-1, 0.85), color: c.blue, w: 1.55pt)
  content((-0.7, 0.27), anchor: "west", lab([電場 3], fill: c.blue))
  odot((-1, -1.03), r: 0.14)
  content((-0.7, -1.03), anchor: "west", lab([$c B = 5$], fill: c.green))
  for (j, speed) in (0, 0.6, 0.8).enumerate() {
    let x = 2.95 + j * 3.64
    let f = 3 - 5 * speed
    let y = 0.39 * f
    line((x - 0.83, 0), (x + 1.23, 0), stroke: c.line + 0.5pt)
    if speed > 0 { arr((x, 0), (x + 1.65 * speed, 0), color: c.orange, w: 1.2pt) }
    if f != 0 {
      arr((x, 0), (x, y), color: c.red, w: 1.55pt, s: 0.43)
    } else {
      circle((x, 0), radius: 0.25, stroke: c.red + 1pt)
    }
    pos((x, 0))
    content((x, 1.56), lab(( [静止], [$0.60 c$], [$0.80 c$] ).at(j)))
    content((x, -1.03), lab(([上向き 3], [合力 0], [下向き 1]).at(j), fill: c.red))
  }
})

// 図5.2　面積は2乗。両方の慣性系で同じ大きさのマスを使う。
#let fig-area = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let u = 0.34
  let square-grid(x, n, col, fc) = {
    let a = n * u / 2
    if n > 0 {
      rect((x - a, 0), (x + a, 2 * a), stroke: col + 0.95pt, fill: fc)
      for i in range(1, n) {
        let d = i * u
        line((x - a + d, 0), (x - a + d, 2 * a), stroke: col + 0.55pt)
        line((x - a, d), (x + a, d), stroke: col + 0.55pt)
      }
    } else {
      circle((x, 0), radius: 0.04, fill: col, stroke: none)
    }
    content((x, -0.31), lab([#n × #n], fill: col))
  }
  for (j, (e, b, label)) in ((3, 5, [横に立つ人]), (0, 4, [$0.60 c$ で走る人])).enumerate() {
    let x = 2.5 + 6.25 * j
    content((x, 2.21), lab(label))
    square-grid(x - 1.24, e, c.blue, c.blue-l)
    square-grid(x + 1.24, b, c.green, c.green-l)
    let a = e * e
    let d = b * b
    content((x, -1), lab([#a ＋ #d ＝ #(a + d)]))
    content((x, -1.62), lab([#a − #d ＝ −#(d - a)], fill: c.ink))
  }
  content((-0.73, -1), lab([和]))
  content((-0.73, -1.62), lab([差]))
  line((-1.12, -0.65), (11.29, -0.65), stroke: c.line + 0.7pt)
  line((5.62, 2.44), (5.62, -1.88), stroke: c.line + 0.7pt)
})
