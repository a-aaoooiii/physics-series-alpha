// 読み物 第42巻の図（CeTZ）
// 曲線はすべて式から描く。式と、図に書いた数は checks/check_r42.py で確かめる。
// 色の意味は本編 第42巻と同じ：スピンの矢印（向き・平均）＝橙、磁場と装置の向き＝青、ビーム＝青。
// 共鳴の曲線は、速さが合うとき＝青、ずれが 2ω₁ のとき＝緑。もつれ（矢印2本で書けない）＝紫。指示書＝赤。
// 章のファイルからは、使う図の名前だけを import する（companion.typ の部品を上書きしないように）。

#import "@preview/cetz:0.5.3"
#import "/template/common/physics.typ": c
#import "/template/common/figs.typ": arr, curve, lab, fplot

#let up = $lr(|arrow.t chevron.r)$
#let dn = $lr(|arrow.b chevron.r)$

// ── 見取り図（はじめに 図0.1、おわりに 図0.2）─────────────────
// route: true のとき、この巻でたどった道を、章の番号つきの太い線で重ねる
#let map-draw(route: false) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.8pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  let bold(body, col, size: 9pt) = text(size: size, weight: "bold", fill: col, body)
  let two(a, b, size: 8.5pt, col: c.ink) = box(align(center, { set par(leading: 0.5em, first-line-indent: 0em); lab(size: size, fill: col)[#a \ #b] }))
  // 道（太い線）は矢印と箱の下に敷く
  if route {
    let rt = (paint: c.purple.transparentize(45%), thickness: 5pt, cap: "round")
    line((2.9, 1.0), (4.6, 1.0), stroke: rt)
    line((9.2, 1.0), (10.8, 1.0), stroke: rt)
    line((6.7, 0), (6.7, -1.35), stroke: rt)
    curve(t => (1.45 + 0.55 * calc.cos(t), -0.12 - 0.62 * calc.sin(t)), 0.0, calc.pi, n: 40, stroke: rt)
  }
  // 箱1：1つのスピン
  rect((0, 0), (2.9, 2.0), radius: 0.12, fill: c.orange-l, stroke: (paint: c.orange, thickness: 1pt))
  content((1.45, 1.72), bold([1つのスピン], c.orange))
  circle((0.8, 0.8), radius: 0.52, stroke: 0.5pt + c.sub, fill: white)
  circle((0.8, 0.8), radius: (0.52, 0.16), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dashed"))
  arr((0.8, 0.8), (0.8 + 0.52 * calc.sin(40deg), 0.8 + 0.52 * calc.cos(40deg)), color: c.orange, w: 1.4pt, s: 0.5)
  content((2.13, 0.8), lab(size: 9pt)[矢印1本])
  content((0, 2.12), anchor: "south-west", lab(size: 8pt, fill: c.sub)[どの向きで測っても答えは2つ])
  // 自分に戻る矢印
  curve(t => (1.45 + 0.55 * calc.cos(t), -0.05 - 0.62 * calc.sin(t)), 0.08, calc.pi - 0.08, n: 40, stroke: st, mark: mk)
  content((1.45, -0.78), anchor: "north", two([磁場で回す、], [ひっくり返す], size: 8pt))
  // 1 → 2
  line((2.98, 1.0), (4.52, 1.0), stroke: st, mark: mk)
  content((3.75, 1.12), anchor: "south", lab(size: 8pt)[合わせる])
  // 箱2：2つのスピン
  rect((4.6, 0), (9.2, 2.0), radius: 0.12, fill: white, stroke: (paint: c.purple, thickness: 1pt))
  content((6.9, 1.72), bold([2つのスピン：4つの数], c.purple))
  rect((4.72, 0.15), (6.22, 1.42), radius: 0.08, fill: c.orange-l, stroke: 0.6pt + c.orange)
  content((5.47, 0.78), two([矢印2本で], [書ける], size: 8pt))
  rect((6.34, 0.15), (9.08, 1.42), radius: 0.08, fill: c.purple-l, stroke: 0.6pt + c.purple)
  content((7.71, 0.78), two([矢印2本では], [書けない（もつれ）], size: 8pt))
  // 2 → 3重項と1重項
  line((6.7, -0.08), (6.7, -1.28), stroke: st, mark: mk)
  content((6.6, -0.66), anchor: "east", lab(size: 8pt)[足し算で組み替える])
  rect((5.0, -2.0), (8.4, -1.35), radius: 0.1, fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.8pt))
  content((6.7, -1.675), bold([3重項 ＋ 1重項], c.ink))
  // 1重項 → もつれの部屋（点線）
  line((7.75, -1.3), (7.75, 0.1), stroke: (paint: c.purple, thickness: 0.8pt, dash: "dashed"), mark: (end: "stealth", fill: c.purple, scale: 0.5))
  // 2 → 3
  line((9.28, 1.0), (10.72, 1.0), stroke: st, mark: mk)
  content((10.0, 1.12), anchor: "south", lab(size: 8pt)[離して測る])
  // 箱3：測った記録
  rect((10.8, 0), (13.6, 2.0), radius: 0.12, fill: c.blue-l, stroke: (paint: c.blue, thickness: 1pt))
  content((12.2, 1.5), bold([測った記録], c.blue))
  content((12.2, 0.75), lab(size: 9pt)[相関 $-cos theta$])
  // 指示書 → 3（届かない）
  rect((10.8, -2.3), (13.6, -1.2), radius: 0.12, fill: c.red-l, stroke: (paint: c.red, thickness: 1pt))
  content((12.2, -1.5), bold([指示書], c.red))
  content((12.2, -1.95), lab(size: 8pt)[前もって決まった値])
  let xw = if route { 2.6pt } else { 1.4pt }
  line((12.2, -1.12), (12.2, -0.12), stroke: (paint: c.red, thickness: if route { 1.4pt } else { 0.8pt }), mark: (end: "stealth", fill: c.red, scale: 0.5))
  for s in (1, -1) { line((12.2 - 0.17, -0.62 - s * 0.17), (12.2 + 0.17, -0.62 + s * 0.17), stroke: (paint: c.red, thickness: xw)) }
  content((12.48, -0.62), anchor: "west", lab(size: 8pt, fill: c.red)[届かない])
  // 章の番号
  if route {
    let tag(p, n) = {
      circle(p, radius: 0.2, fill: c.purple, stroke: none)
      content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
    }
    tag((0.0, 1.62), 1)
    tag((0.0, 1.16), 2)
    tag((0.72, -0.45), 3)
    tag((3.75, 0.68), 4)
    tag((7.02, -0.95), 5)
    tag((10.0, 0.68), 6)
  }
})
#let figmap = map-draw(route: false)
#let figmap2 = map-draw(route: true)

// ── 第1章 ─────────────────────────────────────────────
// 図1.1：シュテルン-ゲルラッハの実験（本編 図1.1 と同じ形・同じ色）
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  rect((0, -0.4), (0.9, 0.4), fill: c.orange-l, stroke: 0.6pt + c.sub)
  content((0.45, 0), lab(size: 8pt)[炉])
  rect((1.35, 0.08), (1.45, 0.5), fill: c.sub, stroke: none)
  rect((1.35, -0.5), (1.45, -0.08), fill: c.sub, stroke: none)
  content((1.4, -0.62), anchor: "north", lab(size: 8pt)[すき間])
  line((0.9, 0), (2.3, 0), stroke: 1.0pt + c.blue)
  rect((2.3, 0.38), (4.9, 0.95), fill: c.gray-l, stroke: 0.6pt + c.sub)
  rect((2.3, -0.95), (4.9, -0.38), fill: c.gray-l, stroke: 0.6pt + c.sub)
  content((3.6, 1.05), anchor: "south", lab(size: 8pt)[磁石（上ほど磁場が強い）])
  let amp = 0.2
  let sl = 2 * amp / 2.6
  for sgn in (1, -1) {
    curve(t => (t, sgn * amp * calc.pow((t - 2.3) / 2.6, 2)), 2.3, 4.9, n: 30, stroke: 1.0pt + c.blue)
    line((4.9, sgn * amp), (7.0, sgn * (amp + sl * 2.1)), stroke: 1.0pt + c.blue)
    circle((7.0, sgn * (amp + sl * 2.1)), radius: 0.07, fill: c.blue, stroke: none)
  }
  content((6.0, 0.62), anchor: "south", lab(size: 8pt, fill: c.blue)[ビーム])
  line((7.0, -1.0), (7.0, 1.0), stroke: 1.4pt + c.sub)
  content((7.0, -1.1), anchor: "north", lab(size: 8pt)[スクリーン])
  for (x0, name) in ((8.2, [予想]), (10.0, [実験])) {
    rect((x0, -0.9), (x0 + 1.2, 0.9), stroke: 0.6pt + c.sub)
    content((x0 + 0.6, -1.1), anchor: "north", lab(size: 8pt)[#name])
  }
  line((8.8, -0.52), (8.8, 0.52), stroke: (paint: c.blue.lighten(45%), thickness: 4pt, cap: "round"))
  circle((10.6, 0.52), radius: 0.09, fill: c.blue, stroke: none)
  circle((10.6, -0.52), radius: 0.09, fill: c.blue, stroke: none)
})

// 図1.2：縦の成分の階段。l = 0, 1/2, 1, 3/2, 2 で、段の数 2l + 1 は 1, 2, 3, 4, 5
#let ladders12 = ((0, [$0$]), (0.5, [$1 \/ 2$]), (1, [$1$]), (1.5, [$3 \/ 2$]), (2, [$2$]))
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sy = 0.54
  let dx = 1.95
  line((-1.15, -2.2 * sy), (-1.15, 2.45 * sy), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((-1.15, 2.5 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[縦の成分（$ℏ$）])
  for v in range(-2, 3) {
    line((-1.21, v * sy), (-1.09, v * sy), stroke: 0.5pt + c.sub)
    content((-1.29, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#v$])
  }
  line((-0.95, 0), (4 * dx + 0.75, 0), stroke: (paint: c.line, thickness: 0.5pt, dash: "dashed"))
  for (i, (l, name)) in ladders12.enumerate() {
    let n = int(2 * l + 1)
    let hot = l == 0.5
    let col = if hot { c.orange } else if calc.rem(n, 2) == 0 { c.sub.lighten(35%) } else { c.sub }
    for k in range(n) {
      let m = l - k
      line((i * dx - 0.55, m * sy), (i * dx + 0.55, m * sy), stroke: (paint: col, thickness: if hot { 2.4pt } else { 1.6pt }))
    }
    content((i * dx, -2.35 * sy), anchor: "north", lab(size: 8.5pt, fill: if hot { c.orange } else { c.ink })[$l =$ #name])
    content((i * dx, -2.35 * sy - 0.42), anchor: "north", text(size: 9pt, weight: "bold", fill: if hot { c.orange } else { c.ink })[#n 本])
  }
})

// ── 第2章 ─────────────────────────────────────────────
// 図2.1：＋が出る確率 P₊ = cos²(Θ/2)。横軸は、スピンの向き（橙）と装置の向き（青）のなす角 Θ（度）
#let P21(d) = calc.pow(calc.cos(d / 2 * 1deg), 2)
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 8.6 / 180
  let sy = 1.95
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, 0), (180 * sx + 0.5, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, sy + 0.4), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((180 * sx + 0.58, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$Theta$])
  content((0, sy + 0.45), anchor: "south", lab(size: 8pt, fill: c.sub)[$+$ が出る確率])
  curve(d => (d * sx, P21(d) * sy), 0, 180, n: 90, stroke: 1.3pt + c.ink)
  for (d, t) in ((0, [$1$]), (60, [$3 \/ 4$]), (90, [$1 \/ 2$]), (120, [$1 \/ 4$]), (180, [$0$])) {
    line((d * sx, -0.06), (d * sx, 0.06), stroke: st)
    content((d * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$#d degree$])
    circle((d * sx, P21(d) * sy), radius: 0.07, fill: c.ink, stroke: none)
    content((d * sx + 0.12, P21(d) * sy + 0.06), anchor: "south-west", lab(size: 8.5pt)[#t])
    // 小さな絵：スピンの向き（橙、いつも上）と、装置の向き（青、右へ Θ だけ傾く）。本文は、装置を傾ける
    let o = (d * sx, -1.15)
    let L = 0.5
    let shift = if d == 0 or d == 180 { 0.09 } else { 0 }
    arr((o.at(0) - shift, o.at(1)), (o.at(0) - shift, o.at(1) + L), color: c.orange, w: 1.4pt, s: 0.4)
    arr((o.at(0) + shift, o.at(1)), (o.at(0) + shift + L * calc.sin(d * 1deg), o.at(1) + L * calc.cos(d * 1deg)), color: c.blue, w: 1.2pt, s: 0.4)
  }
  content((-0.35, -0.75), anchor: "east", lab(size: 8pt, fill: c.orange)[スピンの向き])
  content((-0.35, -1.12), anchor: "east", lab(size: 8pt, fill: c.blue)[装置の向き])
})

// 図2.2：球の上の矢印（本編 図2.1 と同じ見方・同じ色）
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.5
  let ex = (-calc.sin(30deg), -calc.sin(20deg) * calc.cos(30deg))
  let ey = (calc.cos(30deg), -calc.sin(20deg) * calc.sin(30deg))
  let ez = (0.0, calc.cos(20deg))
  let P(v) = (R * (v.at(0) * ex.at(0) + v.at(1) * ey.at(0) + v.at(2) * ez.at(0)), R * (v.at(0) * ex.at(1) + v.at(1) * ey.at(1) + v.at(2) * ez.at(1)))
  circle((0, 0), radius: R, stroke: 0.6pt + c.sub)
  curve(t => P((calc.cos(t), calc.sin(t), 0)), 0, 2 * calc.pi, n: 120, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  for (v, t) in (((1.25, 0, 0), [横 $x$]), ((0, 1.25, 0), [奥行き $y$]), ((0, 0, 1.3), [縦 $z$])) {
    line((0, 0), P(v), stroke: 0.6pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    let q = P(v)
    let an = if v.at(0) > 0 { "north-east" } else if v.at(1) > 0 { "west" } else { "south" }
    let off = if v.at(0) > 0 { (0, -0.04) } else if v.at(1) > 0 { (0.08, 0) } else { (0, 0.05) }
    content((q.at(0) + off.at(0), q.at(1) + off.at(1)), anchor: an, lab(size: 8pt, fill: c.sub)[#t])
  }
  let th = 0.85
  let ph = 1.2
  let n = (calc.sin(th) * calc.cos(ph), calc.sin(th) * calc.sin(ph), calc.cos(th))
  let nproj = (n.at(0), n.at(1), 0)
  line(P(n), P(nproj), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  line((0, 0), P(nproj), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  arr((0, 0), P(n), color: c.orange, w: 1.8pt, s: 0.6)
  content((P(n).at(0) + 0.1, P(n).at(1) + 0.02), anchor: "south-west", lab(size: 9pt, fill: c.orange)[$bold(n)$])
  curve(t => P((0.3 * calc.sin(t) * calc.cos(ph), 0.3 * calc.sin(t) * calc.sin(ph), 0.3 * calc.cos(t))), 0.05, th, n: 30, stroke: 0.7pt + c.ink)
  content(P((0.47 * calc.sin(th / 2) * calc.cos(ph), 0.47 * calc.sin(th / 2) * calc.sin(ph), 0.47 * calc.cos(th / 2))), lab(size: 8.5pt)[$theta$])
  curve(t => P((0.45 * calc.cos(t), 0.45 * calc.sin(t), 0)), 0.0, ph, n: 30, stroke: 0.7pt + c.ink)
  content(P((0.6 * calc.cos(ph / 2), 0.6 * calc.sin(ph / 2), 0)), anchor: "north", lab(size: 8.5pt)[$phi$])
  for (z, t, an, dy) in ((1, up, "south-east", 0.02), (-1, dn, "north-east", -0.02)) {
    circle(P((0, 0, z)), radius: 0.06, fill: c.blue, stroke: none)
    content((P((0, 0, z)).at(0) - 0.12, P((0, 0, z)).at(1) + dy), anchor: an, lab(size: 9pt, fill: c.blue)[#t])
  }
})

// 図2.3：装置を3台続けた場合（上）と、まん中をはずした場合（下）
#let fig23 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let box3(x0, y0, name, horiz) = {
    rect((x0, y0 - 0.45), (x0 + 1.3, y0 + 0.45), fill: c.gray-l, stroke: 0.6pt + c.sub)
    content((x0 + 0.42, y0), lab(size: 9pt)[#name])
    if horiz { arr((x0 + 0.7, y0), (x0 + 1.2, y0), color: c.blue, w: 1.3pt, s: 0.45) } else { arr((x0 + 0.95, y0 - 0.27), (x0 + 0.95, y0 + 0.27), color: c.blue, w: 1.3pt, s: 0.45) }
  }
  let bs = 1.1pt + c.blue
  // ＋を通し、−を黒い板で止める
  let pass(x0, y0, x1, t) = {
    line((x0, y0 + 0.14), (x0 + 0.75, y0 + 0.34), stroke: bs)
    line((x0 + 0.75, y0 + 0.34), (x1, y0), stroke: bs)
    line((x0, y0 - 0.14), (x0 + 0.55, y0 - 0.32), stroke: bs)
    rect((x0 + 0.56, y0 - 0.5), (x0 + 0.66, y0 - 0.16), fill: c.ink, stroke: none)
    content((x0 + 0.8, y0 + 0.44), anchor: "south", lab(size: 8pt)[#t])
  }
  let last(x0, y0, a, b) = {
    line((x0, y0 + 0.14), (x0 + 0.95, y0 + 0.4), stroke: bs)
    content((x0 + 1.03, y0 + 0.4), anchor: "west", lab(size: 8.5pt)[#a])
    if b.at(0) { line((x0, y0 - 0.14), (x0 + 0.95, y0 - 0.4), stroke: bs) }
    content((x0 + 1.03, y0 - 0.4), anchor: "west", lab(size: 8.5pt, fill: c.red)[#b.at(1)])
  }
  let (xa, xb, xc) = (0, 3.3, 6.6)
  for y in (0, -2.0) { line((-0.7, y), (0, y), stroke: bs) }
  box3(xa, 0, [縦], false)
  pass(xa + 1.3, 0, xb, [$+$：$1$])
  box3(xb, 0, [横], true)
  pass(xb + 1.3, 0, xc, [$+$：$1 \/ 2$])
  box3(xc, 0, [縦], false)
  last(xc + 1.3, 0, [$+$：$1 \/ 4$], (true, [$-$：$1 \/ 4$]))
  box3(xa, -2.0, [縦], false)
  line((xa + 1.3, -2.0 + 0.14), (xa + 2.05, -2.0 + 0.34), (xa + 2.9, -2.0), (xc, -2.0), stroke: bs)
  line((xa + 1.3, -2.0 - 0.14), (xa + 1.85, -2.0 - 0.32), stroke: bs)
  rect((xa + 1.86, -2.5), (xa + 1.96, -2.16), fill: c.ink, stroke: none)
  content((xa + 2.1, -2.0 + 0.44), anchor: "south", lab(size: 8pt)[$+$：$1$])
  content((xb + 0.95, -1.88), anchor: "south", lab(size: 8pt, fill: c.sub)[横の装置をはずす])
  box3(xc, -2.0, [縦], false)
  last(xc + 1.3, -2.0, [$+$：$1$], (false, [$-$：$0$]))
})

// ── 第3章 ─────────────────────────────────────────────
// 斜め上から見た図：(x, y, z) → (x, z + k y)（x は右、y は奥、z は上）。
// どちらも、上から見て時計回りに回る（こまは時計回りに回転させ、陽子は γ > 0 なので時計回り）
#let k31 = 0.32
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let P(x, y, z) = (x, z + k31 * y)
  let th = 33deg
  let ax(l, a) = P(l * calc.sin(th) * calc.cos(a), l * calc.sin(th) * calc.sin(a), l * calc.cos(th))
  let ph = -30deg
  let circ(l) = curve(t => ax(l, t * 1rad), 0, 2 * calc.pi, n: 80, stroke: (paint: c.sub, thickness: 0.7pt, dash: "dotted"))
  // 首振りの向き（上から見て時計回り）
  let turn(l) = curve(t => ax(l, t * 1deg), -62, -112, n: 14, stroke: 1.3pt + c.ink, mark: (end: "stealth", fill: c.ink, scale: 0.45))
  // こま
  group({
    line((-1.6, 0), (1.9, 0), stroke: 0.8pt + c.sub)
    line((0, 0), (0, 2.75), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
    circ(2.6)
    let g = ax(1.45, ph)
    let en = calc.sqrt(g.at(0) * g.at(0) + g.at(1) * g.at(1))
    let (ux, uy) = (g.at(0) / en, g.at(1) / en)
    line((0, 0), g, stroke: 1.6pt + c.ink)
    let pts = range(73).map(i => { let a = 5deg * i; let (u, v) = (0.68 * calc.cos(a), 0.2 * calc.sin(a)); (g.at(0) + u * uy + v * ux, g.at(1) - u * ux + v * uy) })
    line(..pts, close: true, fill: c.gray-l, stroke: 0.9pt + c.ink)
    line(g, ax(2.6, ph), stroke: 1.6pt + c.ink)
    turn(2.6)
    arr(g, (g.at(0), g.at(1) - 0.85), color: c.green, w: 1.2pt)
    content((g.at(0) + 0.12, g.at(1) - 0.72), anchor: "west", lab(size: 8pt, fill: c.green)[重力])
    circle((0, 0), radius: 0.05, fill: c.ink, stroke: none)
    content((0.1, -0.2), anchor: "north", lab(size: 8.5pt)[こま])
  })
  // スピン
  group({
    translate((6.0, 0))
    arr((-1.9, 0.1), (-1.9, 2.6), color: c.blue, w: 2pt, s: 0.7)
    content((-1.78, 1.2), anchor: "west", lab(size: 8.5pt, fill: c.blue)[磁場 $bold(B)$])
    line((0, 0), (0, 2.75), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
    circ(2.6)
    arr((0, 0), ax(2.6, ph), color: c.orange, w: 2pt, s: 0.7)
    turn(2.6)
    content((ax(1.7, ph).at(0) + 0.18, ax(1.7, ph).at(1) - 0.1), anchor: "west", lab(size: 8.5pt, fill: c.orange)[スピンの矢印])
    circle((0, 0), radius: 0.05, fill: c.ink, stroke: none)
    content((0.1, -0.2), anchor: "north", lab(size: 8.5pt)[陽子のスピン])
  })
})

// 図3.2：左は外から見た図、右は同じ速さで回る台から見た図。
// 右では、止まった弱い磁場（手前向き）のまわりを、矢印が z → 右 → 下へ回る（γ > 0：z × 手前 ＝ 右）
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let kk = 0.32
  let ell(cx, cy, r, col, d) = curve(t => (cx + r * calc.cos(t), cy + kk * r * calc.sin(t)), 0, 2 * calc.pi, n: 80, stroke: (paint: col, thickness: 0.7pt, dash: d))
  // 左：外から見る
  group({
    content((0, 2.55), anchor: "south", text(size: 8.5pt, weight: "bold")[外から見ると])
    arr((-2.0, -1.5), (-2.0, 1.7), color: c.blue, w: 2.4pt, s: 0.75)
    content((-2.12, 0.9), anchor: "east", lab(size: 8pt, fill: c.blue)[強い磁場])
    // 傾いた矢印と、その先の円
    let th = 38deg
    let L = 1.75
    let r = L * calc.sin(th)
    ell(0, L * calc.cos(th), r, c.sub, "dotted")
    let a = -35deg
    arr((0, 0), (r * calc.cos(a), L * calc.cos(th) + kk * r * calc.sin(a)), color: c.orange, w: 2pt, s: 0.7)
    curve(t => (r * calc.cos(t * 1deg), L * calc.cos(th) + kk * r * calc.sin(t * 1deg)), -62, -115, n: 14, stroke: 1.3pt + c.ink, mark: (end: "stealth", fill: c.ink, scale: 0.45))
    // 回る弱い磁場
    let R = 1.25
    ell(0, 0, R, c.blue, "dotted")
    let b = -125deg
    arr((0, 0), (R * calc.cos(b), kk * R * calc.sin(b)), color: c.blue, w: 1.1pt, s: 0.45)
    curve(t => (R * calc.cos(t * 1deg), kk * R * calc.sin(t * 1deg)), -45, -100, n: 14, stroke: 1.3pt + c.ink, mark: (end: "stealth", fill: c.ink, scale: 0.45))
    content((0.15, -0.58), anchor: "north", lab(size: 8pt, fill: c.blue)[回る弱い磁場])
    circle((0, 0), radius: 0.05, fill: c.ink, stroke: none)
  })
  // 右：台から見る
  group({
    translate((6.8, 0))
    content((0.3, 2.55), anchor: "south", text(size: 8.5pt, weight: "bold")[同じ速さで回る台から見ると])
    ell(0, 0, 2.05, c.sub, "dashed")
    let L = 1.75
    for (deg, tr) in ((0, 0%), (45, 45%), (90, 60%), (135, 75%)) {
      arr((0, 0), (L * calc.sin(deg * 1deg), L * calc.cos(deg * 1deg)), color: c.orange.transparentize(tr), w: if deg == 0 { 2pt } else { 1.5pt }, s: 0.65)
    }
    arr((0, 0), (0, -L), color: c.orange, w: 2pt, s: 0.7)
    curve(t => (1.98 * calc.sin(t * 1deg), 1.98 * calc.cos(t * 1deg)), 12, 166, n: 60, stroke: 0.9pt + c.ink, mark: (end: "stealth", fill: c.ink, scale: 0.45))
    arr((0, 0), (-0.72, -0.42), color: c.blue, w: 1.3pt, s: 0.5)
    content((-0.62, -0.78), anchor: "north-east", lab(size: 8pt, fill: c.blue)[止まった弱い磁場])
    content((-0.14, 1.45), anchor: "east", lab(size: 8pt, fill: c.orange)[はじめ])
    content((-0.14, -1.62), anchor: "east", lab(size: 8pt, fill: c.orange)[1.2 ミリ秒後])
    content((2.25, 0.75), anchor: "west", lab(size: 8pt)[倒れていく])
    circle((0, 0), radius: 0.05, fill: c.ink, stroke: none)
  })
})

// 図3.3：P↓(t) = ω₁²/(Δ² + ω₁²) sin²(√(Δ² + ω₁²) t/2)。横軸はミリ秒。
// ω₁ = γB₁ = 2.675 × 10⁸ × 1.0 × 10⁻⁵ rad/s = 2.675 rad/ms。Δ = 0（青）と 2ω₁（緑）
#let w1 = 2.675
#let P33(d, t) = {
  let W = calc.sqrt(d * d + 1) * w1
  calc.pow(calc.sin(W * t / 2), 2) / (d * d + 1)
}
#let fig33 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.75
  let sy = 2.3
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, 0), (5 * sx + 0.3, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, sy + 0.4), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((5 * sx + 0.36, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[時刻（ミリ秒）])
  content((0, sy + 0.45), anchor: "south", lab(size: 8pt, fill: c.sub)[下に見つかる確率])
  for v in range(1, 6) {
    line((v * sx, -0.06), (v * sx, 0.06), stroke: st)
    content((v * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$#v$])
  }
  for (v, t) in ((0.2, [$1 \/ 5$]), (1, [$1$])) {
    line((0, v * sy), (5 * sx, v * sy), stroke: (paint: c.line, thickness: 0.5pt, dash: "dashed"))
    content((-0.1, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[#t])
  }
  fplot(t => P33(0, t), 0, 5, sx: sx, sy: sy, n: 200, stroke: 1.4pt + c.blue)
  fplot(t => P33(2, t), 0, 5, sx: sx, sy: sy, n: 240, stroke: (paint: c.green, thickness: 1.3pt))
  let t0 = calc.pi / w1
  circle((t0 * sx, sy), radius: 0.07, fill: c.blue, stroke: none)
  content((t0 * sx + 0.02, sy + 0.1), anchor: "south", lab(size: 8pt, fill: c.blue)[1.2 ミリ秒で真下])
  content((5 * sx + 0.12, 0.95 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[速さが合うとき])
  content((5 * sx + 0.12, 0.24 * sy), anchor: "west", lab(size: 8pt, fill: c.green)[ずれが $2 omega_1$ のとき])
})

// ── 第4章 ─────────────────────────────────────────────
// 係数の表（行が粒子1、列が粒子2）。w は塗りの濃さ（|c|²。gone の行は、消えた行として白地に灰色の字）
#let tbl(ox, oy, vals, gone: none, rows: true, s: 1.05) = {
  import cetz.draw: *
  for i in range(2) {
    for j in range(2) {
      let (w, t) = vals.at(i).at(j)
      let (x, y) = (ox + j * s, oy - i * s)
      let dead = gone == i
      rect((x, y), (x + s, y + s), fill: if dead { white } else { color.mix((c.blue, w * 75%), (white, 100% - w * 75%)) }, stroke: if dead { (paint: c.line, thickness: 0.5pt, dash: "dashed") } else { 0.6pt + c.sub })
      content((x + s / 2, y + s / 2), lab(size: 9pt, fill: if dead { c.line.darken(10%) } else if w > 0.75 { white } else { c.ink })[#t])
    }
  }
  for (i, a) in ((0, $arrow.t$), (1, $arrow.b$)) {
    if rows { content((ox - 0.1, oy + s / 2 - i * s), anchor: "east", lab(size: 9pt)[#a]) }
    content((ox + s / 2 + i * s, oy + s + 0.06), anchor: "south", lab(size: 9pt)[#a])
  }
}
#let half = [$1 \/ 2$]
#let r2 = [$1 \/ sqrt(2)$]
#let mr2 = [$-1 \/ sqrt(2)$]
#let zero = [$0$]
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for (ox, vals, t, col) in (
    (0, (((0.25, half), (0.25, half)), ((0.25, half), (0.25, half))), [2つの行が比例する], c.orange),
    (5.4, (((0, zero), (0.5, r2)), ((0.5, mr2), (0, zero))), [2つの行が比例しない], c.purple),
  ) {
    tbl(ox, 0, vals)
    content((ox + 1.05, 1.55), anchor: "south", lab(size: 8pt, fill: c.sub)[粒子2])
    content((ox - 0.45, 0), anchor: "east", lab(size: 8pt, fill: c.sub)[粒子1])
    content((ox + 1.05, -1.2), anchor: "north", text(size: 8.5pt, weight: "bold", fill: col, t))
  }
})

// 図4.2：右の表（1重項の係数）で、粒子1を縦に測る前とあと
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.02
  tbl(0, 0, (((0, zero), (0.5, r2)), ((0.5, mr2), (0, zero))), s: s)
  content((s, 1.45), anchor: "south", lab(size: 8.5pt)[測る前])
  for (oy, vals, g, t, res) in (
    (1.35, (((0, zero), (1, [$1$])), ((0, mr2), (0, zero))), 1, [粒子1で $arrow.t$（確率 $1 \/ 2$）], [粒子2は必ず $arrow.b$]),
    (-1.35, (((0, zero), (0, r2)), ((1, [$-1$]), (0, zero))), 0, [粒子1で $arrow.b$（確率 $1 \/ 2$）], [粒子2は必ず $arrow.t$]),
  ) {
    let u = oy > 0
    arr((2.25, if u { 0.4 } else { -0.4 }), (5.9, oy), color: c.sub, w: 0.9pt)
    content((3.6, if u { 1.18 } else { -1.18 }), anchor: if u { "south" } else { "north" }, lab(size: 8pt)[#t])
    tbl(6.5, oy, vals, gone: g, s: s)
    content((8.75, oy), anchor: "west", text(size: 8.5pt, weight: "bold", fill: c.purple, res))
  }
})

// ── 第5章 ─────────────────────────────────────────────
// 図5.1：4つの組を縦の成分 M の高さに並べ、3段の階段と1段の階段に組み替える
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sy = 0.95
  for (m, t) in ((1, [$1$]), (0, [$0$]), (-1, [$-1$])) {
    line((-0.15, m * sy), (11.6, m * sy), stroke: (paint: c.line, thickness: 0.5pt, dash: "dashed"))
    content((-0.25, m * sy), anchor: "east", lab(size: 8.5pt, fill: c.sub)[#t])
  }
  content((-0.35, 1.5 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[縦の成分 $M$])
  let card(x, y, t) = {
    rect((x - 0.55, y - 0.25), (x + 0.55, y + 0.25), radius: 0.08, fill: c.gray-l, stroke: 0.7pt + c.sub)
    content((x, y), lab(size: 9pt)[#t])
  }
  card(1.9, sy, $lr(|arrow.t arrow.t chevron.r)$)
  card(1.2, 0, $lr(|arrow.t arrow.b chevron.r)$)
  card(2.6, 0, $lr(|arrow.b arrow.t chevron.r)$)
  card(1.9, -sy, $lr(|arrow.b arrow.b chevron.r)$)
  content((1.9, -1.55 * sy), anchor: "north", lab(size: 8.5pt)[4つの組])
  arr((3.6, 0), (5.3, 0), color: c.ink, w: 1.3pt)
  content((4.45, 0.12), anchor: "south", box(fill: white, inset: 1pt, lab(size: 8pt)[組み替える]))
  for m in (1, 0, -1) { line((6.2, m * sy), (8.0, m * sy), stroke: 2.6pt + c.orange) }
  line((9.3, 0), (11.1, 0), stroke: 2.6pt + c.blue)
  content((7.1, -1.55 * sy), anchor: "north", text(size: 8.5pt, weight: "bold", fill: c.orange)[3段（大きさ $1$）])
  content((10.2, -1.55 * sy), anchor: "north", text(size: 8.5pt, weight: "bold", fill: c.blue)[1段（大きさ $0$）])
})

// 図5.2：水素原子のいちばん低い状態。3重項（橙）と1重項（青）のあいだの差 5.87 × 10⁻⁶ eV と 21 cm の電波
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (y1, y0) = (1.5, 0)
  line((0, y1), (3.0, y1), stroke: 2.2pt + c.orange)
  line((0, y0), (3.0, y0), stroke: 2.2pt + c.blue)
  content((-0.15, y1), anchor: "east", lab(size: 8.5pt, fill: c.orange)[3重項（3つの状態）])
  content((-0.15, y0), anchor: "east", lab(size: 8.5pt, fill: c.blue)[1重項（1つの状態）])
  line((0.6, y0 + 0.08), (0.6, y1 - 0.08), stroke: 0.7pt + c.ink, mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.4))
  content((0.72, 0.75), anchor: "west", lab(size: 8pt)[$5.9 times 10^(-6)$~eV])
  arr((2.75, y1 - 0.06), (2.75, y0 + 0.08), color: c.ink, w: 1.1pt)
  curve(t => (3.0 + t, 0.75 + 0.2 * calc.sin(t * 2 * calc.pi / 0.75)), 0, 2.25, n: 120, stroke: 1.2pt + c.purple)
  arr((5.25, 0.75), (5.7, 0.75), color: c.purple, w: 1.2pt)
  content((5.8, 0.75), anchor: "west", lab(size: 8.5pt, fill: c.purple)[波長 21 cm の電波])
})

// 図5.4：|3/2, 1/2⟩ と |1/2, 1/2⟩ に混ざる、足す前の組の割合（2/3 と 1/3、1/3 と 2/3）
#let fig54 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let L = 6.6
  let h = 0.62
  for (y, p, t) in ((1.0, 2 / 3, [$J = 3 \/ 2$]), (0, 1 / 3, [$J = 1 \/ 2$])) {
    rect((0, y), (p * L, y + h), fill: c.orange-l, stroke: 0.8pt + c.orange)
    rect((p * L, y), (L, y + h), fill: c.blue-l, stroke: 0.8pt + c.blue)
    let (a, b) = if p > 0.5 { ([$2 \/ 3$], [$1 \/ 3$]) } else { ([$1 \/ 3$], [$2 \/ 3$]) }
    content((p * L / 2, y + h / 2), text(size: 9.5pt, weight: "bold", fill: c.orange, a))
    content(((1 + p) * L / 2, y + h / 2), text(size: 9.5pt, weight: "bold", fill: c.blue, b))
    content((-0.15, y + h / 2), anchor: "east", lab(size: 9pt)[#t])
  }
  for (x, t, col, cl) in ((0.1, [軌道の段が $0$、スピンが上], c.orange, c.orange-l), (4.5, [軌道の段が $1$、スピンが下], c.blue, c.blue-l)) {
    rect((x, 1.98), (x + 0.28, 2.2), fill: cl, stroke: 0.8pt + col)
    content((x + 0.38, 2.09), anchor: "west", lab(size: 8pt, fill: col)[#t])
  }
})

// ── 第6章 ─────────────────────────────────────────────
// 図6.1：源と2つの装置。装置の向きは 0°、120°、240° の3つ。右の例は、左が 0°、右が 120°
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  circle((0, 0), radius: 0.36, fill: c.purple-l, stroke: 0.9pt + c.purple)
  content((0, 0), lab(size: 8.5pt)[源])
  content((0, -0.48), anchor: "north", lab(size: 8pt, fill: c.purple)[1重項])
  for (s, name) in ((-1, [粒子1]), (1, [粒子2])) {
    arr((s * 0.45, 0), (s * 2.75, 0), color: c.ink, w: 0.9pt)
    content((s * 1.6, 0.12), anchor: "south", lab(size: 8pt)[#name])
  }
  for (cx, pick, who) in ((-4.1, 0, [左の人]), (4.1, 120, [右の人])) {
    circle((cx, 0), radius: 1.15, fill: c.blue-l, stroke: 0.9pt + c.blue)
    for d in (0, 120, 240) {
      let on = d == pick
      let e = (cx + 0.78 * calc.sin(d * 1deg), 0.78 * calc.cos(d * 1deg))
      arr((cx, 0), e, color: if on { c.blue } else { c.blue.lighten(60%) }, w: if on { 2pt } else { 1.1pt }, s: if on { 0.65 } else { 0.5 })
      let q = 1.47
      let an = if d == 0 { "center" } else if d == 120 { "west" } else { "east" }
      let r0 = if d == 0 { 1.36 } else { 1.22 }
      content((cx + r0 * calc.sin(d * 1deg), r0 * calc.cos(d * 1deg)), anchor: an, lab(size: 8pt, fill: if on { c.blue } else { c.sub })[$#d degree$])
    }
    content((cx, -1.32), anchor: "north", lab(size: 8.5pt)[#who])
    content((cx, -1.72), anchor: "north", lab(size: 8pt, fill: c.sub)[答えは $+$ か $-$])
  }
})

// 図6.2：8通りの指示書と、逆になる割合（全部同じ 2通りは 9/9、1つだけ違う 6通りは 5/9）
#let cards62 = ((1, 1, 1), (1, 1, -1), (1, -1, 1), (-1, 1, 1), (1, -1, -1), (-1, 1, -1), (-1, -1, 1), (-1, -1, -1))
#let opposite62(s) = {
  let n = 0
  for i in range(3) { for j in range(3) { if s.at(i) * (-s.at(j)) == -1 { n += 1 } } }
  n
}
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let dx = 1.2
  let sy = 2.2
  let W = 8 * dx
  // 指示書
  for (i, t) in ((0, [$0 degree$]), (1, [$120 degree$]), (2, [$240 degree$])) {
    content((-0.15, -0.55 - i * 0.42), anchor: "east", lab(size: 8pt, fill: c.sub)[#t])
  }
  content((-1.0, -0.97), anchor: "east", box(align(center, { set par(leading: 0.5em, first-line-indent: 0em); lab(size: 8pt)[粒子1の \ 指示書] })))
  for (k, s) in cards62.enumerate() {
    let x = (k + 0.5) * dx
    rect((x - 0.34, -1.66), (x + 0.34, -0.28), radius: 0.06, fill: c.red-l, stroke: 0.7pt + c.red)
    for i in range(3) {
      content((x, -0.55 - i * 0.42), text(size: 10pt, weight: "bold", if s.at(i) > 0 [$+$] else [$-$]))
    }
    let n = opposite62(s)
    rect((x - 0.34, 0), (x + 0.34, n / 9 * sy), fill: c.gray-l, stroke: 0.7pt + c.sub)
    content((x, n / 9 * sy + 0.06), anchor: "south", lab(size: 8.5pt)[$#n \/ 9$])
  }
  line((0, 0), (W + 0.1, 0), stroke: 0.6pt + c.sub)
  line((0, 0), (0, sy + 0.5), stroke: 0.6pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, sy + 0.55), anchor: "south", lab(size: 8pt, fill: c.sub)[逆になる割合])
  line((0, 5 / 9 * sy), (W + 0.1, 5 / 9 * sy), stroke: 1.3pt + c.red)
  content((W + 0.18, 5 / 9 * sy + 0.1), anchor: "west", lab(size: 8pt, fill: c.red)[指示書の下限 $5 \/ 9$])
  line((0, 0.5 * sy), (W + 0.1, 0.5 * sy), stroke: (paint: c.blue, thickness: 1.3pt, dash: "dashed"))
  content((W + 0.18, 0.5 * sy - 0.16), anchor: "west", lab(size: 8pt, fill: c.blue)[1重項 $1 \/ 2$])
})

// 図3.4　基準からの差を比較する。横の目盛りは2段で共通。
#let fig34 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for (y, title, unit, scale) in ((1.58, [磁場の増加], [μT], 100), (0, [周波数の増加], [Hz], 4257.75)) {
    content((-0.54, y + 0.46), anchor: "east", lab(fill: c.blue)[#title])
    line((0, y), (7.05, y), stroke: 0.55pt + c.sub)
    line((0, y), (6.6, y + 1.02), stroke: 1.15pt + c.blue)
    for i in range(3) {
      let x = 3.3 * i
      let h = y + i * 0.51
      circle((x, h), radius: if i == 1 { 0.094 } else { 0.055 }, fill: if i == 1 { c.orange } else { c.blue }, stroke: none)
      let dy = if i == 2 { 0.19 } else { 0.33 }
      content((x + 0.17, h + dy), anchor: "south-west", lab(size: 8pt)[#(calc.round(scale * i / 100) * 100) #unit])
      if y == 0 { content((x, -0.39), lab[#i cm]) }
    }
  }
  line((3.3, 0), (3.3, 2.09), stroke: (paint: c.orange, thickness: 0.9pt, dash: "dotted"))
  content((-0.54, -0.39), anchor: "east", lab[位置])
  content((7.45, 0.46), anchor: "west", lab(fill: c.orange)[共鳴位置は1 cm])
})

// 図5.3　左は積状態の成分の和。右は同じ成分をもつ状態の数を保存する基底変換。
#let fig53 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let cell(x, y, t, col) = {
    rect((x - 0.77, y - 0.29), (x + 0.77, y + 0.29), radius: 0.05, fill: col.lighten(88%), stroke: 0.65pt + col)
    content((x, y), lab(fill: col)[#t])
  }
  content((0, 2.49), lab[軌道])
  for (j, t) in ([$+1\/2$], [$-1\/2$]).enumerate() {
    content((1.87 + 1.85 * j, 2.49), lab[スピン #t])
  }
  let sums = ([$3\/2$], [$1\/2$], [$-1\/2$], [$-3\/2$])
  for i in range(3) {
    let y = 1.72 - 0.76 * i
    content((0, y), lab[$#(1 - i)$])
    for j in range(2) { cell(1.87 + 1.85 * j, y, sums.at(i + j), c.blue) }
  }
  arr((4.93, 1), (6.25, 1), color: c.sub)
  content((7.35, 2.49), lab[元の数])
  for (x, t) in ((9.14, [$J=3\/2$]), (11.1, [$J=1\/2$])) { content((x, 2.49), lab[#t]) }
  for (i, t) in sums.enumerate() {
    let y = 1.8 - i * 0.68
    let both = i == 1 or i == 2
    content((7.35, y), lab(if both { [2個] } else { [1個] }))
    cell(9.14, y, t, c.purple)
    if both { cell(11.1, y, t, c.orange) }
  }
})

// 図6.3　1重項で結果が逆になる確率
#let fig63 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let angles = (0, 120, 240)
  content((4, 2.82), lab(fill: c.blue)[右の装置])
  content((-0.96, 0.71), lab(fill: c.blue)[左の装置])
  for (i, deg) in angles.enumerate() {
    let y = 1.42 - 0.71 * i
    content((0.74, y), lab[$#deg degree$])
    content((2.25 + 1.75 * i, 2.13), lab[$#deg degree$])
    for (j, other) in angles.enumerate() {
      let x = 2.25 + 1.75 * j
      let same = deg == other
      rect((x - 0.83, y - 0.33), (x + 0.83, y + 0.33), fill: if same { c.purple } else { c.gray-l }, stroke: none)
      content((x, y), lab(fill: if same { white } else { c.ink }, if same { [1] } else { [$1\/4$] }))
    }
  }
  content((7.25, 1.2), anchor: "west", lab(fill: c.purple)[同じ向き　3通り])
  content((7.25, 0.3), anchor: "west", lab[違う向き　6通り])
})
