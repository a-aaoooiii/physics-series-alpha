// 読み物 第57巻の図（CeTZ）
// 曲線はすべて式から描く。式と、図に書いた数は checks/check_r57.py で確かめる。
// 色の意味：クォークと核子・π中間子＝青、レプトン＝橙、力を伝える場とその粒＝緑、真空（ヒッグス場）＝紫、
// 赤＝とくに見てほしいところ（起こらない、変えた、1周の合計、スピン）。クォークの青とレプトンの橙は本編 第57巻 図1.1と同じ。
// 章のファイルからは、使う図の名前だけを import する（companion.typ の部品を上書きしないように）。

#import "@preview/cetz:0.5.3"
#import "/template/common/physics.typ": c, ee
#import "/template/common/figs.typ": arr, curve, lab, xy-axes, fplot

// ── 部品 ─────────────────────────────────────────────
// 波線（力を伝える粒）を a から b へ描く
#let wavy(a, b, n: 6, amp: 0.08, col: c.green, w: 1.0pt) = {
  let (x0, y0) = a
  let (x1, y1) = b
  let L = calc.sqrt((x1 - x0) * (x1 - x0) + (y1 - y0) * (y1 - y0))
  let (ux, uy) = ((x1 - x0) / L, (y1 - y0) / L)
  let pts = range(0, n * 12 + 1).map(i => {
    let s = i / (n * 12)
    let v = amp * calc.sin(2 * calc.pi * n * s)
    (x0 + ux * L * s - uy * v, y0 + uy * L * s + ux * v)
  })
  cetz.draw.line(..pts, stroke: (paint: col, thickness: w))
}
// 粒子の線（まん中に矢印つき）
#let fl(a, b, col: c.orange, w: 1.1pt) = {
  cetz.draw.line(a, b, stroke: (paint: col, thickness: w))
  let m = ((a.at(0) + b.at(0)) / 2, (a.at(1) + b.at(1)) / 2)
  let d = (b.at(0) - a.at(0), b.at(1) - a.at(1))
  let L = calc.sqrt(d.at(0) * d.at(0) + d.at(1) * d.at(1))
  cetz.draw.line((m.at(0) - 0.09 * d.at(0) / L, m.at(1) - 0.09 * d.at(1) / L), (m.at(0) + 0.09 * d.at(0) / L, m.at(1) + 0.09 * d.at(1) / L), stroke: (paint: col, thickness: w), mark: (end: "stealth", fill: col, scale: 0.5))
}
#let dot(p, r: 0.06, col: c.ink) = cetz.draw.circle(p, radius: r, fill: col, stroke: none)
#let cross(p, s: 0.16, w: 1.6pt) = {
  import cetz.draw: *
  line((p.at(0) - s, p.at(1) - s), (p.at(0) + s, p.at(1) + s), stroke: (paint: c.red, thickness: w, cap: "round"))
  line((p.at(0) - s, p.at(1) + s), (p.at(0) + s, p.at(1) - s), stroke: (paint: c.red, thickness: w, cap: "round"))
}

// ── 見取り図（はじめに 図0.1、おわりに 図0.2）─────────────────
// route: true のとき、この巻でたどった道を、章の番号つきの太い線で重ねる
#let map-draw(route: false) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let hh = 0.52
  let node(p, w, name, sub, col, fc, dash: none, h: hh) = {
    rect((p.at(0) - w, p.at(1) - h), (p.at(0) + w, p.at(1) + h), radius: 0.12, fill: fc, stroke: (paint: col, thickness: 1pt, dash: dash))
    content((p.at(0), p.at(1) + 0.2), text(size: 9.5pt, weight: "bold", fill: col, name))
    content((p.at(0), p.at(1) - 0.22), lab(size: 8pt, sub))
  }
  let S = (6.2, 0)       // 対称性
  let R = (1.75, -2.5)   // 比と禁止
  let G = (11.0, -2.5)   // 力を伝える場
  let V = (5.55, -2.9)    // 真空
  let P = (11.0, -4.95)  // 力と反応
  let O = (3.1, -4.9)   // 外
  let st = (paint: c.sub, thickness: 0.8pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  if route {
    let rt = (paint: c.red.transparentize(60%), thickness: 5pt, cap: "round")
    line((8.2, -0.55), (10.1, -1.95), stroke: rt)
    line((4.5, -0.55), (2.6, -1.95), stroke: rt)
    line((11.0, -3.05), (11.0, -4.05), stroke: rt)
    line((7.2, -2.8), (8.95, -2.65), stroke: rt)
  }
  node(S, 2.05, [対称性], [変えても、法則が同じ], c.ink, white)
  node(R, 1.75, [比と禁止], [計算しないで当てる], c.blue, c.blue-l)
  node(G, 2.0, [力を伝える場], [光子、W・Z、グルーオン], c.green, c.green-l)
  node(V, 1.6, [真空], [1つの向きを選ぶ], c.purple, c.purple-l)
  // 力と反応（中に札を2つ）
  rect((P.at(0) - 2.25, P.at(1) - 0.95), (P.at(0) + 2.25, P.at(1) + 0.85), radius: 0.12, fill: c.gray-l, stroke: (paint: c.ink, thickness: 1pt))
  content((P.at(0), P.at(1) + 0.55), text(size: 9.5pt, weight: "bold", fill: c.ink)[力と反応：図で数える])
  content((P.at(0), P.at(1) + 0.03), lab(size: 8pt)[強い力：離すほどエネルギー])
  content((P.at(0), P.at(1) - 0.47), lab(size: 8pt)[弱い力：近くだけ、左巻きだけ])
  // 外にあるもの
  let od = if route { c.ink } else { c.sub }
  rect((O.at(0) - 2.9, O.at(1) - hh), (O.at(0) + 2.9, O.at(1) + hh), radius: 0.12, fill: white, stroke: (paint: od, thickness: if route { 1.4pt } else { 0.8pt }, dash: "dashed"))
  content((O.at(0), O.at(1) + 0.2), text(size: 9.5pt, weight: "bold", fill: od)[まだ外にあるもの])
  content((O.at(0), O.at(1) - 0.22), lab(size: 8pt)[ニュートリノの質量、暗黒物質、重力])
  // 登場人物の札
  content((6.2, 1.02), lab(size: 8.5pt)[登場人物：#text(fill: c.blue, weight: "bold")[クォーク6]、#text(fill: c.orange, weight: "bold")[レプトン6]])
  // 矢印
  line((4.5, -0.6), (2.55, -1.92), stroke: st, mark: mk)
  content((3.35, -1.02), anchor: "south-east", lab(size: 8.5pt)[しるしが残る])
  line((8.15, -0.6), (10.05, -1.92), stroke: st, mark: mk)
  content((9.3, -1.05), anchor: "south-west", lab(size: 8.5pt, al: left)[場所ごとに選んでよい\ （ゲージ原理）])
  line((7.23, -2.8), (8.9, -2.64), stroke: st, mark: mk)
  content((8.08, -2.95), anchor: "north", lab(size: 8.5pt)[W・Z を\ 重くする])
  line((11.0, -3.1), (11.0, -4.02), stroke: st, mark: mk)
  content((11.15, -3.56), anchor: "west", lab(size: 8.5pt)[やりとりする])
  // 自分にもどる矢印
  bezier((13.02, -2.3), (13.05, -2.8), (13.75, -2.1), (13.75, -3.0), stroke: st, mark: mk)
  content((13.1, -1.88), anchor: "south", lab(size: 8pt)[自分も力を感じる])
  // 章の番号
  if route {
    let tag(p, n) = {
      circle(p, radius: 0.2, fill: c.red, stroke: none)
      content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
    }
    tag((3.55, 1.02), 1)
    tag((3.95, -1.5), 2)
    tag((8.75, -1.5), 3)
    tag((10.65, -3.56), 4)
    tag((8.45, -4.95), 5)
    tag((5.55, -2.12), 6)
  }
})
#let figmap = map-draw(route: false)
#let figmap2 = map-draw(route: true)

// ── 第1章 ─────────────────────────────────────────────
// 図1.1：物質をつくる粒子の表（本編 第57巻 図1.1と同じ値と色）。太い枠は、身のまわりの物質をつくる u・d・e
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (w, h, x0) = (2.7, 0.98, 3.1)
  let rows = (
    ([u], [c], [t], [2.2 MeV], [1.27 GeV], [172.6 GeV], c.blue, c.blue-l),
    ([d], [s], [b], [4.7 MeV], [93 MeV], [4.18 GeV], c.blue, c.blue-l),
    ([電子 e], [ミュー粒子 $mu$], [タウ粒子 $tau$], [0.511 MeV], [105.7 MeV], [1777 MeV], c.orange, c.orange-l),
    ([ニュートリノ $nu_e$], [ニュートリノ $nu_mu$], [ニュートリノ $nu_tau$], [1 eV 未満], [1 eV 未満], [1 eV 未満], c.orange, c.orange-l),
  )
  let charges = ([$+2 \/ 3$], [$-1 \/ 3$], [$-1$], [$0$])
  for (k, g) in ([第1世代], [第2世代], [第3世代]).enumerate() {
    content((x0 + (k + 0.5) * w, 0.12), anchor: "south", lab(size: 8.5pt, fill: c.sub, g))
  }
  content((2.3, 0.12), anchor: "south", lab(size: 8.5pt, fill: c.sub)[電荷])
  for (i, r) in rows.enumerate() {
    let y = -i * h
    for k in range(3) {
      let xa = x0 + k * w + 0.06
      let bold = k == 0 and i < 3
      rect((xa, y - h + 0.08), (xa + w - 0.12, y), fill: r.at(7), stroke: (paint: r.at(6), thickness: if bold { 2pt } else { 0.6pt }), radius: 0.07)
      content((xa + (w - 0.12) / 2, y - 0.28), text(size: 9.5pt, weight: "bold", fill: r.at(6), r.at(k)))
      content((xa + (w - 0.12) / 2, y - 0.67), lab(size: 8pt, fill: c.sub, r.at(k + 3)))
    }
    content((2.3, y - h / 2 + 0.04), lab(size: 8.5pt, charges.at(i)))
  }
  content((0.85, -h + 0.04), text(size: 9.5pt, weight: "bold", fill: c.blue)[クォーク])
  content((0.85, -3 * h + 0.04), text(size: 9.5pt, weight: "bold", fill: c.orange)[レプトン])
})

// 図1.2：4つの力の届く距離（横は対数、fm）。弱い力 197.3/80400 = 0.00245 fm、強い力は約 1 fm、光子と重力子は質量0
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.35
  let x0 = 2.2
  let X(d) = x0 + (calc.log(d, base: 10) + 4) * sx
  let xe = X(100) + 0.35
  let st = (paint: c.sub, thickness: 0.5pt)
  line((X(0.0001), 0), (xe + 0.3, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((xe + 0.36, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[距離（fm）])
  for (d, s) in ((0.0001, [$10^(-4)$]), (0.001, [$10^(-3)$]), (0.01, [$10^(-2)$]), (0.1, [$0.1$]), (1, [$1$]), (10, [$10$]), (100, [$100$])) {
    line((X(d), -0.06), (X(d), 0.06), stroke: st)
    content((X(d), -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, s))
  }
  let bar(y, name, d, note, inf) = {
    let xb = if inf { xe } else { X(d) }
    rect((X(0.0001), y - 0.15), (xb, y + 0.15), fill: c.green.lighten(72%), stroke: (paint: c.green, thickness: 0.7pt))
    if inf { line((xb, y), (xb + 0.5, y), stroke: (paint: c.green, thickness: 2pt), mark: (end: "stealth", fill: c.green, scale: 0.6)) }
    content((x0 - 0.15, y), anchor: "east", lab(size: 8.5pt, name))
    content((X(0.0001) + 0.05, y - 0.2), anchor: "north-west", box(fill: white, lab(size: 8pt, fill: c.sub, note)))
  }
  line((X(0.84), 0), (X(0.84), 3.35), stroke: (paint: c.blue, thickness: 0.8pt, dash: "dashed"))
  bar(3.0, [弱い力], 0.002454, [W ボソン（80.4 GeV）：0.0025 fm まで], false)
  bar(2.2, [強い力], 1.0, [グルーオン（質量0）：それでも約 1 fm まで（わけは第5章）], false)
  bar(1.4, [電磁気の力], none, [光子（質量0）：どこまでも], true)
  bar(0.6, [重力], none, [伝える粒子は、まだ見つかっていない：どこまでも], true)
  content((X(0.84), 3.4), anchor: "south", lab(size: 8.5pt, fill: c.blue)[陽子の半径（0.84 fm）])
})

// 図1.3：幅 120 MeV と 30 MeV の、質量の山。f(E) = (Γ/2π)/(E² + Γ²/4)（面積はどちらも1）
#let BW(e, g) = g / (2 * calc.pi) / (e * e + g * g / 4)
#let fig13 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.0235
  let sy = 116
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-215 * sx, 0), (222 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((222 * sx + 0.08, 0), anchor: "west", lab(size: 8pt, fill: c.sub, al: left)[山の中心からの\ ずれ（MeV）])
  line((-215 * sx, 0), (-215 * sx, 2.65), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((-215 * sx, 2.71), anchor: "south", lab(size: 8pt, fill: c.sub)[見つかる数])
  for e in (-200, -100, 0, 100, 200) {
    line((e * sx, -0.06), (e * sx, 0.06), stroke: st)
    content((e * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$#e$])
  }
  let f1 = range(0, 241).map(i => { let e = -210 + 420 * i / 240; (e * sx, BW(e, 120) * sy) })
  let f2 = range(0, 421).map(i => { let e = -210 + i; (e * sx, BW(e, 30) * sy) })
  line(..f2, stroke: (paint: c.blue, thickness: 1.2pt, dash: "dashed"))
  line(..f1, stroke: (paint: c.blue, thickness: 1.7pt))
  let hw(g, col) = {
    let y = BW(0, g) / 2 * sy
    line((-g / 2 * sx, y), (g / 2 * sx, y), stroke: (paint: col, thickness: 0.9pt), mark: (start: "stealth", end: "stealth", fill: col, scale: 0.4))
  }
  hw(120, c.red)
  hw(30, c.red)
  content((22 * sx, BW(0, 30) * 0.68 * sy), anchor: "west", lab(size: 8.5pt, fill: c.blue)[命が長い：山は細い（幅 30 MeV）])
  content((66 * sx, BW(0, 120) / 2 * sy + 0.2), anchor: "south-west", lab(size: 8.5pt, fill: c.blue)[命が短い（4分の1）：山は太い（幅 120 MeV）])
})

// ── 第2章 ─────────────────────────────────────────────
// 図2.1：π⁰ から光子2つ（しるし +）と3つ（しるし −）
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let pi0(x, y) = {
    circle((x, y), radius: 0.34, fill: c.blue-l, stroke: (paint: c.blue, thickness: 1pt))
    content((x, y), text(size: 9.5pt, weight: "bold", fill: c.blue)[$pi^0$])
    content((x, y + 0.42), anchor: "south", lab(size: 8.5pt)[しるし $+$])
  }
  let ph(o, ang, anc, r: 1.75) = {
    let (x, y) = o
    let (ux, uy) = (calc.cos(ang), calc.sin(ang))
    wavy((x + 0.4 * ux, y + 0.4 * uy), (x + r * ux, y + r * uy), n: 6)
    content((x + (r + 0.12) * ux, y + (r + 0.12) * uy), anchor: anc, lab(size: 8.5pt, fill: c.green)[光子 $-$])
  }
  // 2つ
  pi0(0, 0)
  ph((0, 0), 0deg, "west")
  ph((0, 0), 180deg, "east")
  content((0, -1.62), lab(size: 9pt)[$(-) times (-) = (+)$：起こる])
  // 3つ
  let X = 7.4
  pi0(X, 0)
  ph((X, 0), 12deg, "west")
  ph((X, 0), 168deg, "east")
  ph((X, 0), 270deg, "north", r: 1.15)
  cross((X + 1.25, -0.75), s: 0.22, w: 2.2pt)
  content((X, -1.92), lab(size: 9pt)[$(-) times (-) times (-) = (-)$：#text(fill: c.red, weight: "bold")[起こらない]])
})

// 図2.2：pp と pn の中身（I = 1 と I = 0 の割合）と、「重陽子＋π」への道
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (x0, W, h) = (2.6, 4.9, 0.72)
  let (y1, y2) = (1.7, 0)
  // 陽子と陽子
  rect((x0, y1), (x0 + W, y1 + h), fill: c.blue.lighten(75%), stroke: (paint: c.blue, thickness: 1pt))
  content((x0 + W / 2, y1 + h / 2), text(size: 9pt, weight: "bold", fill: c.blue)[$I = 1$（全部）])
  content((x0 - 0.15, y1 + h / 2), anchor: "east", lab(size: 8.5pt)[陽子と陽子])
  // 陽子と中性子
  rect((x0, y2), (x0 + W / 2, y2 + h), fill: c.gray-l, stroke: (paint: c.sub, thickness: 1pt, dash: "dashed"))
  content((x0 + W / 4, y2 + h / 2), text(size: 9pt, weight: "bold", fill: c.sub)[$I = 0$（半分）])
  rect((x0 + W / 2, y2), (x0 + W, y2 + h), fill: c.blue.lighten(75%), stroke: (paint: c.blue, thickness: 1pt))
  content((x0 + 3 * W / 4, y2 + h / 2), text(size: 9pt, weight: "bold", fill: c.blue)[$I = 1$（半分）])
  content((x0 - 0.15, y2 + h / 2), anchor: "east", lab(size: 8.5pt)[陽子と中性子])
  // 行き先
  let bx = 10.3
  rect((bx, 0.55), (bx + 3.0, 1.9), radius: 0.12, fill: white, stroke: (paint: c.blue, thickness: 1pt))
  content((bx + 1.5, 1.45), lab(size: 8.5pt)[重陽子と π中間子])
  content((bx + 1.5, 0.98), text(size: 9pt, weight: "bold", fill: c.blue)[$I = 1$])
  line((x0 + W + 0.1, y1 + h / 2), (bx - 0.12, 1.55), stroke: (paint: c.blue, thickness: 4pt), mark: (end: "stealth", fill: c.blue, scale: 0.7))
  line((x0 + W + 0.1, y2 + h / 2), (bx - 0.12, 0.9), stroke: (paint: c.blue, thickness: 2pt), mark: (end: "stealth", fill: c.blue, scale: 0.6))
  content((8.95, 2.14), anchor: "south", lab(size: 8.5pt)[起こりやすさ 2])
  content((8.95, 0.33), anchor: "north", lab(size: 8.5pt)[起こりやすさ 1])
  // I = 0 は使えない
  line((x0 + W / 4, y2 - 0.08), (x0 + W / 4, y2 - 0.55), stroke: (paint: c.sub, thickness: 1pt), mark: (end: "stealth", fill: c.sub, scale: 0.5))
  cross((x0 + W / 4, y2 - 0.32), s: 0.12)
  content((x0 + W / 4 + 0.3, y2 - 0.4), anchor: "west", lab(size: 8.5pt)[この反応には使えない])
})

// ── 第3章 ─────────────────────────────────────────────
// 図3.1：3つの町の時計と、道の札。左は直す前、右は B の時計を7分進めたあと
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let clock(p, name, col, dir, extra: none) = {
    circle(p, radius: 0.42, fill: white, stroke: (paint: col, thickness: 1.2pt))
    for k in range(12) {
      let a = 30deg * k
      line((p.at(0) + 0.35 * calc.cos(a), p.at(1) + 0.35 * calc.sin(a)), (p.at(0) + 0.4 * calc.cos(a), p.at(1) + 0.4 * calc.sin(a)), stroke: (paint: c.sub, thickness: 0.5pt))
    }
    let m = if extra == none { 90deg } else { 90deg - 42deg }
    line(p, (p.at(0) + 0.31 * calc.cos(m), p.at(1) + 0.31 * calc.sin(m)), stroke: (paint: col, thickness: 1pt))
    line(p, (p.at(0) + 0.2 * calc.cos(150deg), p.at(1) + 0.2 * calc.sin(150deg)), stroke: (paint: col, thickness: 1.5pt))
    if dir == "up" { content((p.at(0), p.at(1) + 0.5), anchor: "south", lab(size: 8.5pt, fill: col, name)) }
    else { content((p.at(0), p.at(1) - 0.5), anchor: "north", lab(size: 8.5pt, fill: col, name)) }
  }
  let panel(ox, ab, bc, ca, ch) = {
    let A = (ox, 0)
    let B = (ox + 2.1, 2.15)
    let C = (ox + 4.2, 0)
    let road(p, q, s, anc, off, col) = {
      let d = (q.at(0) - p.at(0), q.at(1) - p.at(1))
      let L = calc.sqrt(d.at(0) * d.at(0) + d.at(1) * d.at(1))
      let (ux, uy) = (d.at(0) / L, d.at(1) / L)
      line((p.at(0) + 0.52 * ux, p.at(1) + 0.52 * uy), (q.at(0) - 0.52 * ux, q.at(1) - 0.52 * uy), stroke: (paint: c.green, thickness: 1.6pt), mark: (end: "stealth", fill: c.green, scale: 0.6))
      content(((p.at(0) + q.at(0)) / 2 + off.at(0), (p.at(1) + q.at(1)) / 2 + off.at(1)), anchor: anc, text(size: 10pt, weight: "bold", fill: col, s))
    }
    let k = if ch { c.red } else { c.green }
    road(A, B, ab, "south-east", (-0.1, 0.02), k)
    road(B, C, bc, "south-west", (0.1, 0.02), k)
    road(C, A, ca, "north", (0, -0.14), c.green)
    clock(A, [町 A], c.ink, "down")
    if ch { clock(B, [町 B（7分進めた）], c.red, "up", extra: true) } else { clock(B, [町 B], c.ink, "up") }
    clock(C, [町 C], c.ink, "down")
  }
  panel(0, [$+20$], [$-5$], [$-10$], false)
  panel(7.6, [$+27$], [$-12$], [$-10$], true)
  content((2.1, -1.35), lab(size: 9pt)[$20 - 5 - 10 = #text(fill: c.red)[$+5$]$])
  content((9.7, -1.35), lab(size: 9pt)[$27 - 12 - 10 = #text(fill: c.red)[$+5$]$])
  arr((5.3, 1.0), (6.5, 1.0), color: c.sub, w: 1.2pt)
})

// 図3.2：波の位相を矢印の向きで表す（本編 第57巻 図5.1と同じ回し方）
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let n = 9
  let dx = 1.2
  let base(i) = 20deg + i * 35deg
  for (row, y, rot, title) in ((0, 2.0, i => 40deg, [どこでも同じ角（$40 degree$）だけ回す：となりとの角の差は、変わらない]), (1, 0.0, i => 70deg * calc.sin(i * 0.7), [場所ごとに違う角だけ回す：となりとの角の差が、変わってしまう])) {
    content((-0.1, y + 0.8), anchor: "west", lab(size: 8.5pt, title))
    line((-0.1, y), (n * dx, y), stroke: (paint: c.line, thickness: 0.6pt))
    for i in range(n) {
      let x = i * dx + 0.4
      let a0 = base(i)
      let a1 = a0 + rot(i)
      line((x, y), (x + 0.54 * calc.cos(a0), y + 0.54 * calc.sin(a0)), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dotted"))
      arr((x, y), (x + 0.58 * calc.cos(a1), y + 0.58 * calc.sin(a1)), color: c.blue, w: 1.2pt, s: 0.5)
      circle((x, y), radius: 0.03, fill: c.ink, stroke: none)
    }
  }
  content((n * dx + 0.08, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[場所])
  content((n * dx + 0.08, 2.0), anchor: "west", lab(size: 8pt, fill: c.sub)[場所])
})

// 図3.3：上向きの矢印を、2つの軸のまわりに 90° ずつ、順番を変えて回す。
// x は右、y は奥、z は上（右手系）。x 軸のまわり：(0,0,1) → (0,−1,0)（手前）、そのあと y 軸のまわりでは動かない。
// y 軸のまわり：(0,0,1) → (1,0,0)（右）、そのあと x 軸のまわりでは動かない。
#let fig33 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let pr(v) = (v.at(0) * 0.8 + v.at(1) * 0.5, v.at(1) * 0.42 + v.at(2) * 0.8)
  let frame(ox, oy, v, name) = {
    for (u, nm, off) in (((1, 0, 0), [横], (0.17, 0)), ((0, 1, 0), [奥], (0.13, 0.13)), ((0, 0, 1), [上], (0, 0.16))) {
      let p = pr(u)
      let m = pr((-u.at(0) * 0.9, -u.at(1) * 0.9, -u.at(2) * 0.35))
      line((ox + m.at(0), oy + m.at(1)), (ox + p.at(0), oy + p.at(1)), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
      content((ox + p.at(0) + off.at(0), oy + p.at(1) + off.at(1)), lab(size: 8pt, fill: c.sub, nm))
    }
    let q = pr(v)
    arr((ox, oy), (ox + q.at(0) * 0.93, oy + q.at(1) * 0.93), color: c.blue, w: 2.4pt, s: 0.75)
    content((ox, oy - 0.85), lab(size: 8.5pt, fill: c.blue, name))
  }
  let step(x, y, t) = {
    arr((x - 0.75, y), (x + 0.75, y), color: c.sub, w: 1pt)
    content((x, y + 0.1), anchor: "south", lab(size: 8.5pt, t))
  }
  let (a, b) = ([横の軸で $90 degree$], [奥の軸で $90 degree$])
  frame(0, 2.6, (0, 0, 1), [上向き])
  step(2.55, 2.6, a)
  frame(5.1, 2.6, (0, -1, 0), [手前向き])
  step(7.65, 2.6, b)
  frame(10.2, 2.6, (0, -1, 0), [#text(weight: "bold")[手前向き]])
  frame(0, 0, (0, 0, 1), [上向き])
  step(2.55, 0, b)
  frame(5.1, 0, (1, 0, 0), [右向き])
  step(7.65, 0, a)
  frame(10.2, 0, (1, 0, 0), [#text(weight: "bold")[右向き]])
})

// ── 第4章 ─────────────────────────────────────────────
// 図4.1：止まった2つの源と、途中の状態（本編 第57巻 図7.1と同じ形）。縦が時間
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let src(x) = line((x, 0), (x, 2.2), stroke: (paint: c.blue, thickness: 2.2pt))
  let names(ox, lbl) = {
    content((ox, -0.1), anchor: "north", lab(size: 8.5pt, fill: c.blue)[源1])
    content((ox + 1.7, -0.1), anchor: "north", lab(size: 8.5pt, fill: c.blue)[源2])
    content((ox + 0.85, -0.52), anchor: "north", lab(size: 8.5pt, lbl))
  }
  for (ox, lbl, p, q) in ((0, [(a) 1 が出して、2 が吸う], (0, 0.65), (1.7, 1.55)), (4.3, [(b) 2 が出して、1 が吸う], (1.7, 0.65), (0, 1.55))) {
    src(ox)
    src(ox + 1.7)
    wavy((ox + p.at(0), p.at(1)), (ox + q.at(0), q.at(1)), n: 6)
    dot((ox + p.at(0), p.at(1)))
    dot((ox + q.at(0), q.at(1)))
    names(ox, lbl)
  }
  let ox = 8.9
  src(ox)
  src(ox + 1.7)
  let pts = range(0, 121).map(i => { let s = i / 120; let a = -90deg + 180deg * s; let r = 0.48 + 0.055 * calc.sin(12 * calc.pi * s); (ox + r * calc.cos(a), 1.1 + r * calc.sin(a)) })
  line(..pts, stroke: (paint: c.green, thickness: 1pt))
  dot((ox, 0.62))
  dot((ox, 1.58))
  names(ox, [(c) 自分で出して、自分で吸う])
  line((-0.75, 0), (-0.75, 2.2), stroke: (paint: c.sub, thickness: 0.6pt), mark: (end: "stealth", fill: c.sub, scale: 0.45))
  content((-0.75, 2.27), anchor: "south", lab(size: 8pt, fill: c.sub)[時間])
  line((-0.1, -1.12), (6.1, -1.12), stroke: (paint: c.red, thickness: 0.9pt))
  content((3.0, -1.2), anchor: "north", lab(size: 8.5pt, fill: c.red)[源の距離で、エネルギーが変わる（力になる）])
  line((8.75, -1.12), (10.8, -1.12), stroke: (paint: c.sub, thickness: 0.9pt))
  content((9.75, -1.2), anchor: "north", lab(size: 8.5pt, fill: c.sub)[距離によらない])
})

// 図4.2：e⁺e⁻ → μ⁺μ⁻ と、e⁺e⁻ → クォークの対（色3つ分）
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let dia(ox, oy, col) = {
    let l = (ox + 1.0, oy)
    let r = (ox + 2.6, oy)
    fl((ox, oy + 0.95), l)
    fl(l, (ox, oy - 0.95))
    wavy(l, r, n: 5)
    fl((ox + 3.6, oy - 0.95), r, col: col)
    fl(r, (ox + 3.6, oy + 0.95), col: col)
    dot(l)
    dot(r)
  }
  let lbls(ox, oy) = {
    content((ox - 0.06, oy + 0.95), anchor: "east", lab(size: 8.5pt, fill: c.orange)[$e^-$])
    content((ox - 0.06, oy - 0.95), anchor: "east", lab(size: 8.5pt, fill: c.orange)[$e^+$])
    content((ox + 1.8, oy + 0.17), anchor: "south", lab(size: 8.5pt, fill: c.green)[光子])
  }
  // 破線内は同一の入射状態と仮想光子。終状態の重みだけを下に示す。
  for (x, col, up, dn, weight) in (
    (0, c.orange, [$mu^-$], [$mu^+$], [基準　$1^2 = 1$]),
    (7, c.blue, [クォーク], [反クォーク], [1種類につき　電荷の2乗 $times 3$ 色]),
  ) {
    rect((x - 0.78, -1.25), (x + 2.37, 1.25), radius: 0.1, stroke: (paint: c.sub, thickness: 0.65pt, dash: "dashed"))
    dia(x, 0, col)
    lbls(x, 0)
    content((x + 3.73, 0.95), anchor: "west", lab(fill: col)[#up])
    content((x + 3.73, -0.95), anchor: "west", lab(fill: col)[#dn])
    content((x + 1.35, -0.78), lab(size: 8pt, fill: c.sub)[共通])
    content((x + 2.33, -1.67), lab(fill: col)[#weight])
  }
})

// ── 第5章 ─────────────────────────────────────────────
// 図5.1：クォークと反クォークのエネルギー V = −a/r + κr（a = 0.079 GeV·fm、κ = 0.9 GeV/fm。本編 第57巻 図9.2と同じ）
#let V51(r) = -0.079 / r + 0.9 * r
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 3.4
  let sy = 1.4
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, 0), (1.72 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.75 * sy), (0, 1.55 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.72 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[距離 $r$（fm）])
  content((0, 1.55 * sy + 0.14), anchor: "south", lab(size: 8pt, fill: c.sub)[エネルギー（GeV）])
  for r in (1.0, 1.5) {
    line((r * sx, -0.06), (r * sx, 0.06), stroke: st)
    content((r * sx, 0.12), anchor: "south", lab(size: 8pt, fill: c.sub)[$#r$])
  }
  for v in (-0.5, 0.5, 1.0, 1.5) {
    line((-0.06, v * sy), (0.06, v * sy), stroke: st)
    content((-0.12, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#v$])
  }
  fplot(V51, 0.105, 1.6, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.7pt))
  fplot(r => -0.079 / r, 0.105, 1.6, sx: sx, sy: sy, stroke: (paint: c.sub, thickness: 1pt, dash: "dashed"))
  content((0.62 * sx, V51(0.72) * sy + 0.12), anchor: "south-east", lab(size: 8.5pt, fill: c.blue)[強い力])
  content((0.42 * sx, -0.5 * sy), anchor: "west", lab(size: 8.5pt, fill: c.sub)[電気の引力と同じ形なら])
  // 右：管がのびて、切れる
  let ox = 8.0
  let q(p, anti) = {
    circle(p, radius: 0.17, fill: if anti { white } else { c.blue }, stroke: (paint: c.blue, thickness: 1.4pt))
  }
  let tube(x1, x2, y) = rect((x1, y - 0.1), (x2, y + 0.1), fill: c.green.lighten(55%), stroke: (paint: c.green, thickness: 0.7pt))
  tube(ox, ox + 1.0, 2.1)
  q((ox, 2.1), false)
  q((ox + 1.0, 2.1), true)
  content((ox + 1.35, 2.1), anchor: "west", lab(size: 8.5pt)[近い])
  tube(ox, ox + 3.4, 1.2)
  q((ox, 1.2), false)
  q((ox + 3.4, 1.2), true)
  content((ox + 1.7, 1.43), anchor: "south", lab(size: 8.5pt)[管がのびる（エネルギーがたまる）])
  tube(ox, ox + 1.15, 0.1)
  tube(ox + 2.25, ox + 3.4, 0.1)
  q((ox, 0.1), false)
  q((ox + 1.15, 0.1), true)
  q((ox + 2.25, 0.1), false)
  q((ox + 3.4, 0.1), true)
  content((ox + 1.7, 0.36), anchor: "south", lab(size: 8.5pt)[新しい対ができて、切れる])
  content((ox + 1.7, -0.2), anchor: "north", lab(size: 8.5pt)[ハドロンが2つ])
  q((ox + 0.05, -0.92), false)
  content((ox + 0.3, -0.92), anchor: "west", lab(size: 8.5pt)[クォーク])
  q((ox + 1.85, -0.92), true)
  content((ox + 2.1, -0.92), anchor: "west", lab(size: 8.5pt)[反クォーク])
})

// 図5.2：ニュートリノの、進む向きとスピン（本編 第57巻 図10.3と同じ組）
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let cell(x0, y0, anti, pd, sd, name, ok) = {
    rect((x0 - 2.45, y0 - 0.75), (x0 + 2.45, y0 + 0.85), radius: 0.1, fill: if ok { c.orange-l } else { white }, stroke: (paint: if ok { c.orange } else { c.sub }, thickness: if ok { 1.6pt } else { 0.8pt }, dash: if ok { none } else { "dashed" }))
    circle((x0, y0 + 0.03), radius: 0.17, fill: if anti { white } else { c.orange }, stroke: (paint: c.orange, thickness: 1.4pt))
    line((x0 + 0.25 * pd, y0 + 0.03), (x0 + 1.35 * pd, y0 + 0.03), stroke: (paint: c.ink, thickness: 1.1pt), mark: (end: "stealth", fill: c.ink, scale: 0.55))
    line((x0 - 0.45 * sd, y0 - 0.42), (x0 + 0.45 * sd, y0 - 0.42), stroke: (paint: c.red, thickness: 2.2pt), mark: (end: "stealth", fill: c.red, scale: 0.65))
    content((x0, y0 + 0.52), text(size: 8.5pt, weight: "bold", fill: if ok { c.orange } else { c.sub }, name))
  }
  let (X, Y) = (7.0, -2.45)
  cell(0, 0, false, 1, -1, [ニュートリノ・左巻き（いる）], true)
  cell(X, 0, false, -1, -1, [ニュートリノ・右巻き（いない）], false)
  cell(0, Y, true, 1, -1, [反ニュートリノ・左巻き（いない）], false)
  cell(X, Y, true, -1, -1, [反ニュートリノ・右巻き（いる）], true)
  let st = (paint: c.sub, thickness: 0.9pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  line((2.55, 0.05), (X - 2.55, 0.05), stroke: st, mark: mk)
  content((X / 2, 0.15), anchor: "south", lab(size: 8.5pt)[空間を反転])
  line((0, -0.88), (0, Y + 0.98), stroke: st, mark: mk)
  content((-0.12, -1.18), anchor: "east", lab(size: 8.5pt)[反粒子に])
  line((1.75, -0.88), (X - 1.75, Y + 0.98), stroke: st, mark: mk)
  content((X / 2 - 0.35, -1.28), anchor: "north", lab(size: 8.5pt)[両方とも])
  // 凡例
  line((X + 2.7, 0.25), (X + 3.35, 0.25), stroke: (paint: c.ink, thickness: 1.1pt), mark: (end: "stealth", fill: c.ink, scale: 0.55))
  content((X + 3.45, 0.25), anchor: "west", lab(size: 8.5pt)[進む向き])
  line((X + 2.7, -0.25), (X + 3.35, -0.25), stroke: (paint: c.red, thickness: 2.2pt), mark: (end: "stealth", fill: c.red, scale: 0.65))
  content((X + 3.45, -0.25), anchor: "west", lab(size: 8.5pt, fill: c.red)[スピン])
})

// 図5.3：3つの力の比べの表
#let fig53 = {
  set text(size: 8.5pt)
  set par(leading: 0.5em, justify: false, first-line-indent: 0em)
  let hd(x) = text(weight: "bold", fill: c.ink, x)
  let k(x) = text(weight: "bold", fill: c.red, x)
  table(
    columns: (2.35cm, 3.35cm, 3.35cm, 3.95cm), align: center + horizon, inset: (x: 5pt, y: 4.5pt), stroke: 0.5pt + c.line,
    fill: (x, y) => if y == 0 { c.green-l } else if x == 0 { c.gray-l },
    [], hd[電磁気の力], hd[強い力], hd[弱い力],
    hd[伝える粒子], [光子], [グルーオン（8種類）], [W#super[+]・W#super[−]・Z],
    hd[自分も力を\ 感じる？], [感じない], k[感じる], [感じる],
    hd[重い？], [質量0], [質量0], k[重い（80〜91 GeV）],
    hd[相手にする\ 巻き方], [左巻きも右巻きも], [左巻きも右巻きも], k[W は左巻きだけ\ （反粒子は右巻きだけ）],
  )
}

// ── 第6章 ─────────────────────────────────────────────
// 図6.1：帽子の形のエネルギー（本編 第57巻 図11.1と同じ形）。(a) 断面 V = (x² − 1)² − 1、(b) 上から見た谷の底（半径1の円）
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.75
  let sy = 1.0
  let V(x) = (x * x - 1) * (x * x - 1) - 1
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-1.75 * sx, 0), (1.85 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.3 * sy), (0, 1.4 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.88 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[場の値])
  content((0, 1.45 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[エネルギー])
  fplot(V, -1.54, 1.54, sx: sx, sy: sy, n: 120, stroke: (paint: c.purple, thickness: 1.7pt))
  circle((1 * sx, -1 * sy + 0.15), radius: 0.13, fill: c.purple, stroke: none)
  line((0.68 * sx, -0.42 * sy), (1.26 * sx, -0.42 * sy), stroke: (paint: c.red, thickness: 1.1pt), mark: (start: "stealth", end: "stealth", fill: c.red, scale: 0.5))
  content((1.5 * sx, -0.45 * sy), anchor: "west", lab(size: 8.5pt, fill: c.red)[横切る])
  content((0.12, 0.13), anchor: "south-west", lab(size: 8.5pt)[値0は山の上])
  content((1 * sx, -1.12 * sy), anchor: "north", lab(size: 8.5pt, fill: c.purple)[真空])
  content((0, -1.95 * sy), lab(size: 8.5pt)[(a) 横から見た断面])
  // (b) 上から
  let cx = 8.1
  let r = 1.15
  line((cx - 1.6, 0), (cx + 1.75, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((cx, -1.4), (cx, 1.5), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  circle((cx, 0), radius: r, stroke: (paint: c.purple, thickness: 1.7pt))
  circle((cx + r, 0), radius: 0.13, fill: c.purple, stroke: none)
  arc((cx + (r + 0.17) * calc.cos(14deg), (r + 0.17) * calc.sin(14deg)), start: 14deg, stop: 68deg, radius: r + 0.17, stroke: (paint: c.green, thickness: 1.2pt), mark: (end: "stealth", fill: c.green, scale: 0.55))
  content((cx + 1.05, 0.95), anchor: "south-west", lab(size: 8.5pt, fill: c.green)[谷にそう])
  line((cx + r - 0.45, -0.24), (cx + r + 0.45, -0.24), stroke: (paint: c.red, thickness: 1.1pt), mark: (start: "stealth", end: "stealth", fill: c.red, scale: 0.5))
  content((cx + r + 0.5, -0.27), anchor: "north-west", lab(size: 8.5pt, fill: c.red)[横切る])
  content((cx - 0.92, -0.86), anchor: "north-east", lab(size: 8.5pt, fill: c.purple)[谷の底])
  content((cx, -1.95 * sy), lab(size: 8.5pt)[(b) 上から見た谷の底（輪になっている）])
})

// 図6.2：ミューニュートリノが残る割合（1 GeV、sin²2θ = 1、Δm² = 2.5×10⁻³ eV²）。横は距離（km、対数）
// 細い線：エネルギーがちょうど 1 GeV。太い線：エネルギーが 20% 広がったときの平均（本編 第57巻 図12.1と同じ式）
#let ph62(L) = 1.267 * 2.5e-3 * L
#let P62(L) = 1 - calc.pow(calc.sin(ph62(L)), 2)
#let Pav62(L) = 1 - (1 - calc.cos(2 * ph62(L)) * calc.exp(-2 * calc.pow(0.2 * ph62(L), 2))) / 2
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.55
  let sy = 2.05
  let X(L) = (calc.log(L, base: 10) - 0.7) * sx
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, 0), (X(30000) + 0.2, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 1.22 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((X(30000) + 0.26, 0), anchor: "west", lab(size: 8pt, fill: c.sub, al: left)[飛んだ距離\ （km）])
  content((0, 1.22 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[ミューニュートリノのまま残る割合])
  for (L, s) in ((10, [$10$]), (100, [$100$]), (1000, [$1000$]), (10000, [$10000$])) {
    line((X(L), -0.06), (X(L), 0.06), stroke: st)
    content((X(L), -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, s))
  }
  for (v, s) in ((0.5, [$0.5$]), (1.0, [$1$])) {
    line((-0.06, v * sy), (0.06, v * sy), stroke: st)
    content((-0.12, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub, s))
  }
  let lgs(a, b, i, n) = calc.pow(10, calc.log(a, base: 10) + (calc.log(b, base: 10) - calc.log(a, base: 10)) * i / n)
  line(..range(0, 601).map(i => { let L = lgs(5.02, 2500, i, 600); (X(L), P62(L) * sy) }), stroke: (paint: c.sub, thickness: 0.7pt))
  line(..range(0, 801).map(i => { let L = lgs(5.02, 28000, i, 800); (X(L), Pav62(L) * sy) }), stroke: (paint: c.orange, thickness: 1.8pt))
  for (L, s) in ((15, [空の上から\ （約 15 km）]), (13000, [地球の裏から\ （約 13000 km）])) {
    line((X(L), 0), (X(L), Pav62(L) * sy), stroke: (paint: c.red, thickness: 0.7pt, dash: "dashed"))
    circle((X(L), Pav62(L) * sy), radius: 0.09, fill: c.red, stroke: none)
  }
  content((X(15) + 0.12, 0.62 * sy), anchor: "west", lab(size: 8.5pt, fill: c.red, al: left)[空の上から\ （約 15 km）])
  content((X(13000), 0.5 * sy + 0.18), anchor: "south", lab(size: 8.5pt, fill: c.red)[地球の裏から\ （約 13000 km）])
  line((X(496), 0), (X(496), -0.52), stroke: (paint: c.ink, thickness: 0.6pt), mark: (start: "stealth", fill: c.ink, scale: 0.4))
  content((X(496), -0.55), anchor: "north", lab(size: 8.5pt)[約 500 km で入れかわりきる])
})
