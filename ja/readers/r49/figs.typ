// 読み物 第49巻の図（CeTZ）
// 曲線はすべて式から描く。式と、図に書いた数は checks/check_r49.py で確かめる。
// 色の意味は本編 第49巻と同じ：その場の人・落ちる人の時計＝青、別の人・遠くの時計＝橙、地平線＝赤。
// 物質＝青、光（放射）＝橙。＋の偏り＝青、×の偏り＝橙。k = 1 は青、0 は緑、−1 は橙（どれも図の中に言葉を添える）。
// 章のファイルからは、使う図の名前だけを import する（companion.typ の部品を上書きしないように）。

#import "@preview/cetz:0.5.3"
#import "/template/common/physics.typ": c
#import "/template/common/figs.typ": arr, curve, lab, xy-axes, fplot

// ── 見取り図（はじめに 図0.1、おわりに 図0.2）─────────────────
// route: true のとき、この巻でたどった道を、章の番号つきの太い線で重ねる
#let map-draw(route: false) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.8pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  let node(p, w, hh, body, col, fc) = {
    rect((p.at(0) - w, p.at(1) - hh), (p.at(0) + w, p.at(1) + hh), radius: 0.12, fill: fc, stroke: (paint: col, thickness: 1pt))
    content(p, body)
  }
  let big(col, t, s) = align(center, { set par(leading: 0.5em, first-line-indent: 0em); text(size: 9.5pt, weight: "bold", fill: col, t); linebreak(); text(size: 8pt, fill: col, s) })
  let one(col, t) = text(size: 9pt, weight: "bold", fill: col, t)
  let M = (2.35, 0)
  let G = (9.9, 0)
  let B = ((2.15, -2.25), (6.65, -2.25), (11.2, -2.25))
  let C = ((6.65, -4.0), (11.2, -4.0))
  // 矢印の両端（下敷きの太い線と、細い矢印で共通）
  let ways = (
    ((4.45, 0.17), (8.05, 0.17)),
    ((8.6, -0.66), (3.0, -1.78)),
    ((9.4, -0.66), (7.0, -1.78)),
    ((10.5, -0.66), (11.0, -1.78)),
    ((6.65, -2.71), (6.65, -3.53)),
    ((11.2, -2.71), (11.2, -3.53)),
  )
  if route {
    for (a, b) in ways { line(a, b, stroke: (paint: c.purple.transparentize(45%), thickness: 5pt, cap: "round")) }
  }
  node(M, 2.05, 0.6, big(c.orange, [中身], [エネルギー・運動量・圧力]), c.orange, c.orange-l)
  node(G, 1.8, 0.6, big(c.blue, [時空の曲がり], [時計と物差しの表（計量）]), c.blue, c.blue-l)
  for (p, t) in (B.at(0), B.at(1), B.at(2)).zip(([光も出られない面], [走るゆがみ：重力波], [ふくらむ宇宙])) { node(p, 1.75, 0.4, one(c.ink, t), c.sub, c.gray-l) }
  for (p, t) in C.zip(([連星の合体を聞く], [膨張の行く末])) { node(p, 1.75, 0.4, one(c.ink, t), c.sub, c.gray-l) }
  for (a, b) in ways { line(a, b, stroke: st, mark: mk) }
  line((8.05, -0.2), (4.45, -0.2), stroke: st, mark: mk)
  content((6.25, 0.27), anchor: "south", lab(size: 8pt)[アインシュタイン方程式])
  content((6.25, -0.3), anchor: "north", lab(size: 8pt)[曲がりが、動き方を決める])
  content((3.25, -1.36), anchor: "south", lab(size: 8pt)[小さく詰めこむ])
  content((8.15, -1.5), anchor: "west", lab(size: 8pt)[源が動く])
  content((11.0, -1.25), anchor: "west", lab(size: 8pt)[宇宙の全体])
  content((6.8, -3.12), anchor: "west", lab(size: 8pt)[2本の腕で])
  content((11.05, -3.12), anchor: "east", lab(size: 8pt)[中身が速さを決める])
  // 同じ方程式が、最後にもう一度
  line((0.3, 0), (-0.05, 0), (-0.05, -4.85), (11.2, -4.85), (11.2, -4.47), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dotted"), mark: mk)
  content((2.6, -4.77), anchor: "south", lab(size: 8pt, fill: c.sub)[同じ方程式が、最後にもう一度])
  if route {
    let tag(p, n) = {
      circle(p, radius: 0.2, fill: c.purple, stroke: none)
      content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
    }
    tag((6.25, 0.86), 1)
    tag((0.4, -1.85), 2)
    tag((4.9, -1.85), 3)
    tag((4.9, -3.6), 4)
    tag((12.95, -1.85), 5)
    tag((12.95, -3.6), 6)
  }
})
#let figmap = map-draw(route: false)
#let figmap2 = map-draw(route: true)

// ── 第1章 ─────────────────────────────────────────────
// 図1.1：同じ粒の集まり。左は止まって見た箱、右は光の速さの80%で走りながら見た箱（γ = 5/3、間隔は 0.6 倍）
#let fig11 = cetz.canvas(length: 1.1cm, {
  import cetz.draw: *
  let d = 0.5
  let r = 0.065
  let g = 5 / 3
  rect((0, 0), (2.0, 2.0), stroke: 0.6pt + c.sub)
  for i in range(4) { for j in range(4) { circle((0.25 + i * d, 0.25 + j * d), radius: r, fill: c.blue, stroke: none) } }
  line((0.25, -0.18), (0.75, -0.18), stroke: 0.5pt + c.sub, mark: (start: "|", end: "|", scale: 0.4))
  content((0.9, -0.18), anchor: "west", lab(size: 8pt)[間隔 1])
  content((1.0, 2.15), anchor: "south", lab(size: 8.5pt, fill: c.blue)[止まって見た箱])
  content((1.0, -0.5), anchor: "north", lab(size: 8pt)[1粒のエネルギー 1])
  content((1.0, -0.88), anchor: "north", lab(size: 8pt)[エネルギーの密度 1])
  let x0 = 4.6
  rect((x0, 0), (x0 + 2.0, 2.0), stroke: 0.6pt + c.sub)
  for i in range(7) { for j in range(4) { circle((x0 + 0.1 + i * d / g, 0.25 + j * d), radius: r, fill: c.orange, stroke: none) } }
  line((x0 + 0.1, -0.18), (x0 + 0.1 + d / g, -0.18), stroke: 0.5pt + c.sub, mark: (start: "|", end: "|", scale: 0.4))
  content((x0 + 0.55, -0.18), anchor: "west", lab(size: 8pt)[間隔 0.6])
  for j in (0.75, 1.25) { arr((x0 + 2.15, j), (x0 + 2.8, j), color: c.orange) }
  content((x0 + 2.9, 1.0), anchor: "west", lab(size: 8pt, fill: c.orange)[粒が流れて見える])
  content((x0 + 1.0, 2.15), anchor: "south", lab(size: 8.5pt, fill: c.orange)[光の速さの80%で走って見た箱])
  content((x0 + 1.0, -0.5), anchor: "north", lab(size: 8pt)[1粒のエネルギー $5 \/ 3$])
  content((x0 + 1.0, -0.88), anchor: "north", lab(size: 8pt)[エネルギーの密度 $25 \/ 9$（約2.8）])
})

// 図1.2：エネルギー運動量テンソルの16の欄。左：欄の意味。中：止まったちり（密度1）。右：同じちりを0.8の速さで走って見た表
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let w = 0.78
  let h = 0.6
  let fills = (c.blue.transparentize(65%), c.orange.transparentize(70%), c.purple.transparentize(70%), c.green.transparentize(70%))
  let kind(i, j) = if i == 0 and j == 0 { 0 } else if i == 0 { 1 } else if j == 0 { 2 } else { 3 }
  let tb(x0, cell, title) = {
    for i in range(4) { for j in range(4) {
      rect((x0 + j * w, -i * h), (x0 + (j + 1) * w, -(i + 1) * h), fill: fills.at(kind(i, j)), stroke: 0.6pt + white)
      content((x0 + (j + 0.5) * w, -(i + 0.5) * h), lab(size: 8.5pt, cell(i, j)))
    } }
    content((x0 + 2 * w, 0.15), anchor: "south", lab(size: 8.5pt, title))
  }
  tb(0, (i, j) => $T^(#i #j)$, [欄の名前])
  tb(4.4, (i, j) => if i == 0 and j == 0 { $1$ } else { $0$ }, [止まった人の表])
  tb(8.8, (i, j) => if i == 0 and j == 0 { $25\/9$ } else if (i, j) in ((0, 1), (1, 0)) { $20\/9$ } else if (i, j) == (1, 1) { $16\/9$ } else { $0$ }, [走る人の表])
  let names = ([エネルギーの密度], [運動量の密度], [エネルギーの流れ], [運動量の流れ（圧力もここ）])
  for (k, nm) in names.enumerate() {
    let x = (0, 0, 4.4, 4.4).at(k)
    let y = -4 * h - (0.4, 0.82, 0.4, 0.82).at(k)
    rect((x, y - 0.13), (x + 0.3, y + 0.13), fill: fills.at(k), stroke: none)
    content((x + 0.42, y), anchor: "west", lab(size: 8pt)[#nm])
  }
})

// 図1.3：止まった小さな粒の球を放した直後。真空では体積を変えずに縦長（縦 1.24 倍、横 1/√1.24 倍）、
// ちりの中では丸いまま縮み（半径 −12%）、同じエネルギーの密度の光の中では2倍の勢いで縮む（−24%）。
#let S13 = (vac: 1.24, dust: 0.12, light: 0.24)
#let fig13 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let r0 = 1.0
  let ell(x0, a, b) = {
    circle((x0, 0), radius: r0, stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"))
    circle((x0, 0), radius: (a, b), stroke: (paint: c.ink, thickness: 1.1pt))
    for k in range(12) {
      let th = k * 30deg
      circle((x0 + a * calc.cos(th), b * calc.sin(th)), radius: 0.055, fill: c.ink, stroke: none)
    }
  }
  let panels = ((0, [何もないところ（真空）], [体積は同じ、形は縦長に]), (4.3, [ちりの中（圧力0）], [丸いまま縮む]), (8.6, [光の中（圧力は密度の3分の1）], [2倍の勢いで縮む]))
  for (x0, t, s) in panels {
    let fc = if x0 == 0 { white } else if x0 < 5 { c.blue-l } else { c.orange-l }
    rect((x0 - 1.65, -1.55), (x0 + 1.65, 1.55), fill: fc, stroke: 0.6pt + c.line)
    content((x0, 1.65), anchor: "south", lab(size: 8.5pt, t))
    content((x0, -1.65), anchor: "north", lab(size: 8.5pt, fill: c.red, s))
  }
  let q = 1 / calc.sqrt(S13.vac)
  ell(0, r0 * q, r0 * S13.vac)
  ell(4.3, r0 * (1 - S13.dust), r0 * (1 - S13.dust))
  ell(8.6, r0 * (1 - S13.light), r0 * (1 - S13.light))
  arr((-1.42, 0.55), (-1.42, -0.75), color: c.sub, w: 0.7pt)
  content((-1.42, 0.62), anchor: "south", lab(size: 8pt, fill: c.sub)[星へ])
})

// ── 第2章 ─────────────────────────────────────────────
// 図2.1：縮んでいく星と、変わらない軌道。赤の破線は r_s の大きさ（大きさの比は、実物どおりではない）
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let rs = 0.2
  for (k, R) in ((0, 0.9), (1, 0.5), (2, 0)) {
    let x0 = k * 4.2
    circle((x0, 0), radius: 1.5, stroke: 0.8pt + c.blue)
    circle((x0 + 1.5 * calc.cos(50deg), 1.5 * calc.sin(50deg)), radius: 0.1, fill: c.blue, stroke: none)
    if R > 0 {
      circle((x0, 0), radius: R, fill: c.orange.transparentize(70%), stroke: 0.9pt + c.orange)
      circle((x0, 0), radius: rs, stroke: (paint: c.red, thickness: 0.8pt, dash: "dashed"))
      content((x0, -R - 0.06), anchor: "north", lab(size: 8pt, fill: c.orange)[星])
    } else {
      circle((x0, 0), radius: rs, fill: c.ink, stroke: 1.2pt + c.red)
      content((x0, -rs - 0.1), anchor: "north", lab(size: 8pt, fill: c.red)[地平線 $r_"s"$])
    }
    if k < 2 { arr((x0 + 1.75, 0), (x0 + 2.45, 0), color: c.sub, w: 0.8pt) }
  }
  content((0.0, 1.62), anchor: "south", lab(size: 8.5pt, fill: c.blue)[惑星の軌道])
  content((4.2, 1.62), anchor: "south", lab(size: 8.5pt, fill: c.blue)[同じ軌道])
  content((8.4, 1.62), anchor: "south", lab(size: 8.5pt, fill: c.blue)[同じ軌道])
})

// 図2.2：遠くの時計 t と番地 r の時空図での光円錐（単位 r_s）。灰の破線は光の世界線 t = ±r* + 定数、r* = r + ln|r − 1|。
// 円錐は dr/dt = ±(1 − 1/r)。r = 4、2、4/3 で 3/4、1/2、1/4。r < 1 では r の減る向きに開く。
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.9
  let sy = 1.0
  let ty0 = 0.0
  let tmax = 5.0
  let P(x, y) = (x * sx, (y - ty0) * sy)
  line(P(0, ty0), P(5.3, ty0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  line(P(0, ty0), P(0, 5.2), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content(P(5.35, ty0), anchor: "west", lab(size: 8pt, fill: c.sub)[番地 $r$])
  content(P(0, 5.28), anchor: "south", lab(size: 8pt, fill: c.sub)[遠くの時計の時刻])
  for (k, t) in ((1, [$r_"s"$]), (4 / 3, [$4 r_"s" \/ 3$]), (2, [$2 r_"s"$]), (4, [$4 r_"s"$])) {
    line(P(k, ty0), (k * sx, -0.08), stroke: 0.5pt + c.sub)
    content((k * sx + (if k == 1 { -0.12 } else if k < 1.5 { 0.12 } else { 0 }), -0.12), anchor: "north", lab(size: 8pt, fill: if k == 1 { c.red } else { c.sub }, t))
  }
  let rst(x) = x + calc.ln(calc.abs(x - 1))
  let gst = (paint: c.sub, thickness: 0.6pt, dash: "dashed")
  for C in (-3.0, -1.0, 1.0) {
    let pts = range(0, 121).map(j => { let x = 1.005 + j * (5.2 - 1.005) / 120; (x, rst(x) + C) }).filter(q => q.at(1) > ty0 and q.at(1) < tmax)
    line(..pts.map(q => P(q.at(0), q.at(1))), stroke: gst)
  }
  for C in (4.0, 6.0, 8.0) {
    let pts = range(0, 121).map(j => { let x = 1.005 + j * (5.2 - 1.005) / 120; (x, -rst(x) + C) }).filter(q => q.at(1) > ty0 and q.at(1) < tmax)
    line(..pts.map(q => P(q.at(0), q.at(1))), stroke: gst)
  }
  line(P(1, ty0), P(1, tmax), stroke: (paint: c.red, thickness: 1.1pt, dash: "dashed"))
  let t0 = 2.0
  let s0 = 0.85
  for (x, nm) in ((4.0, [$plus.minus 3 / 4$]), (2.0, [$plus.minus 1 / 2$]), (4 / 3, [$plus.minus 1 / 4$])) {
    let f = 1 - 1 / x
    line(P(x, t0), P(x + f * s0, t0 + s0), P(x - f * s0, t0 + s0), close: true, fill: c.blue.transparentize(60%), stroke: 0.9pt + c.blue)
    circle(P(x, t0), radius: 0.045, fill: c.blue, stroke: none)
    content(P(x, t0 + s0 + 0.08), anchor: "south", box(fill: white, inset: 1.5pt, lab(size: 8.5pt, fill: c.blue, nm)))
  }
  // 内側（r = 0.62）：光の向きは (Δr, Δt) = (−|f| s, ±s)。そのあいだ（r が減る向き）を塗る
  let x = 0.62
  let f = calc.abs(1 - 1 / x)
  let s = 0.6
  line(P(x, t0), P(x - f * s, t0 + s), P(x - f * s, t0 - s), close: true, fill: c.red.transparentize(65%), stroke: 0.9pt + c.red)
  circle(P(x, t0), radius: 0.045, fill: c.red, stroke: none)
  content(P(0.5, 4.75), anchor: "north", lab(size: 8pt, fill: c.red, w: 1.7cm)[内側では\ 中心の向き\ だけが未来])
  content(P(4.0, t0 - 0.1), anchor: "north", box(fill: white, inset: 1.5pt, lab(size: 8pt, fill: c.blue)[光円錐]))
})

// 図2.3：遠くで止まっていた物体が 6 r_s から落ちるときの r（単位 r_s、時間の単位 r_s/c）。
// 固有時：τ = (2/3)(6^{3/2} − r^{3/2})。遠くの時計：t = F(√6) − F(√r)、F(y) = 2(y³/3 + y) + ln((y − 1)/(y + 1))。
#let fig23 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.46
  let sy = 0.6
  xy-axes(x0: 0, x1: 20.5, y0: 0, y1: 6.3, sx: sx, sy: sy, xt: (), yt: (2, 4, 6), xl: [たった時間], yl: [番地 $r$（$r_"s"$ の何倍か）])
  let x0 = 6.0
  let taus = range(0, 81).map(j => { let x = x0 - j * x0 / 80; ((2 / 3) * (calc.pow(x0, 1.5) - calc.pow(x, 1.5)) * sx, x * sy) })
  line(..taus, stroke: 1.4pt + c.blue)
  let F(y) = 2 * (y * y * y / 3 + y) + calc.ln((y - 1) / (y + 1))
  let y0 = calc.sqrt(x0)
  let tt = range(0, 121).map(j => { let x = 1.0003 + (x0 - 1.0003) * calc.pow(1 - j / 120, 3); (x, F(y0) - F(calc.sqrt(x))) }).filter(q => q.at(1) <= 20.3)
  line(..tt.map(q => (q.at(1) * sx, q.at(0) * sy)), stroke: (paint: c.orange, thickness: 1.4pt, dash: "dashed"))
  line((0, 1 * sy), (20.3 * sx, 1 * sy), stroke: (paint: c.red, thickness: 0.8pt, dash: "dotted"))
  content((20.4 * sx, 1 * sy), anchor: "west", lab(size: 8pt, fill: c.red)[地平線 $r_"s"$])
  circle(((2 / 3) * calc.pow(x0, 1.5) * sx, 0), radius: 0.07, fill: c.blue, stroke: none)
  content(((2 / 3) * calc.pow(x0, 1.5) * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.blue)[中心に着く])
  content((6.4 * sx, 2.6 * sy), anchor: "east", lab(size: 8.5pt, fill: c.blue)[落ちる人の時計])
  content((13.4 * sx, 1.6 * sy), anchor: "south-west", lab(size: 8.5pt, fill: c.orange)[遠くの時計（いつまでも着かない）])
})

// ── 第3章 ─────────────────────────────────────────────
// 図3.1：源が動いた知らせが、光の速さで球の形に広がる（1年後と3年後。半径は 1光年と 3光年で、1光年を 0.6 cm で描く）
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let ly = 0.62
  let you = (4 * ly, 0)
  for (k, yr) in ((0, 1), (1, 3)) {
    let x0 = k * 6.4
    let R = yr * ly
    if yr == 3 { circle((x0, 0), radius: R - 0.14, fill: c.gray-l, stroke: none) }
    circle((x0, 0), radius: R, stroke: 2.6pt + c.blue.transparentize(35%))
    circle((x0 - 0.13, 0), radius: 0.1, fill: c.orange, stroke: none)
    circle((x0 + 0.13, 0), radius: 0.1, fill: c.orange, stroke: none)
    circle((x0 + you.at(0), 0), radius: 0.09, fill: c.ink, stroke: none)
    content((x0 + you.at(0), 0.16), anchor: "south", lab(size: 8pt)[私たち])
    content((x0 + you.at(0), -0.16), anchor: "north", lab(size: 8pt, fill: c.sub)[4光年])
    for a in (60deg, 120deg, 240deg, 300deg) {
      arr((x0 + (R + 0.08) * calc.cos(a), (R + 0.08) * calc.sin(a)), (x0 + (R + 0.42) * calc.cos(a), (R + 0.42) * calc.sin(a)), color: c.blue, s: 0.45)
    }
    content((x0, -2.35), anchor: "north", lab(size: 8.5pt)[ぶつかってから #yr 年後])
  }
  content((-0.75, 0), anchor: "east", lab(size: 8pt, fill: c.blue)[知らせ])
  content((1.2, 1.55), anchor: "south-west", lab(size: 8pt, fill: c.sub)[外はまだ、前のまま])
  content((6.4, 0.32), anchor: "south", lab(size: 8pt, fill: c.orange)[源])
  content((0, -0.18), anchor: "north", lab(size: 8pt, fill: c.orange)[源])
})

// 図3.2：左：目盛りの線だけがゆがみ、粒の間隔は同じ。右：粒の間隔が本当に変わる（横 1.2 倍、縦 0.8 倍。大げさに描いた）
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let d = 0.62
  let n = 5
  let gst = (paint: c.blue.transparentize(45%), thickness: 0.7pt)
  let warp(u, v) = (u + 0.2 * calc.sin(1.9 * v + 0.6), v + 0.2 * calc.sin(1.7 * u + 0.2))
  for k in range(n) {
    let a = (k - 2) * d
    line(..range(41).map(j => warp(a, (-2.4 + 4.8 * j / 40) * d)), stroke: gst)
    line(..range(41).map(j => warp((-2.4 + 4.8 * j / 40) * d, a)), stroke: gst)
  }
  for i in range(n) { for j in range(n) { circle(((i - 2) * d, (j - 2) * d), radius: 0.075, fill: c.ink, stroke: none) } }
  content((0, 1.72), anchor: "south", lab(size: 8.5pt, fill: c.blue)[ゆがんだのは、目盛りだけ])
  content((0, -1.72), anchor: "north", lab(size: 8pt)[粒の間隔は同じ：見かけ])
  let x0 = 5.6
  for i in range(n) { for j in range(n) { circle((x0 + (i - 2) * d, (j - 2) * d), radius: 0.075, fill: none, stroke: (paint: c.sub, thickness: 0.5pt)) } }
  let (ax, ay) = (1.2, 0.8)
  for k in range(n) {
    let a = (k - 2) * d
    line((x0 + a * ax, -2.4 * d * ay), (x0 + a * ax, 2.4 * d * ay), stroke: gst)
    line((x0 - 2.4 * d * ax, a * ay), (x0 + 2.4 * d * ax, a * ay), stroke: gst)
  }
  for i in range(n) { for j in range(n) { circle((x0 + (i - 2) * d * ax, (j - 2) * d * ay), radius: 0.075, fill: c.ink, stroke: none) } }
  content((x0, 1.72), anchor: "south", lab(size: 8.5pt, fill: c.blue)[粒の間隔が変わった])
  content((x0, -1.72), anchor: "north", lab(size: 8pt)[白い丸が前の位置：本物の波])
})

// 図3.3：紙面の手前向きに進む重力波が通るときの、粒の輪（12個）。＋：h_+ = A cos ωt、×：h_× = A cos ωt。A = 0.4 と大げさに描いた
#let A33 = 0.4
#let fig33 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let A = A33
  let r0 = 0.66
  let dx = 2.4
  let plab = ([はじめ], [4分の1周期], [半周期], [4分の3周期])
  for (row, kind) in ((0, "plus"), (1, "cross")) {
    let y0 = -row * 1.95
    let col = if kind == "plus" { c.blue } else { c.orange }
    for k in range(4) {
      let x0 = 1.6 + k * dx
      let h = A * calc.cos(k * calc.pi / 2)
      let mv(th) = {
        let (cx, cy) = (calc.cos(th), calc.sin(th))
        if kind == "plus" { (x0 + r0 * cx * (1 + h / 2), y0 + r0 * cy * (1 - h / 2)) } else { (x0 + r0 * (cx + h / 2 * cy), y0 + r0 * (cy + h / 2 * cx)) }
      }
      circle((x0, y0), radius: r0, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
      line(..range(0, 73).map(j => mv(j * 2 * calc.pi / 72)), stroke: 1pt + col)
      for j in range(12) { circle(mv(j * 2 * calc.pi / 12), radius: 0.055, fill: c.ink, stroke: none) }
      if row == 0 { content((x0, y0 + 0.92), anchor: "south", lab(size: 8pt)[#plab.at(k)]) }
    }
    content((0.6, y0), anchor: "east", lab(size: 8.5pt, fill: col)[#(if kind == "plus" { [$+$ の偏り] } else { [$times$ の偏り] })])
  }
})

// ── 第4章 ─────────────────────────────────────────────
// 図4.1：連星が1周するあいだの並び方（4分の1周ごと）と、真上に届く波 h_+ ∝ −cos 2φ（φ は回った角。遅れは省いて描いた）
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let dx = 2.7
  let a = 1.15
  let names = ([はじめ], [4分の1周], [半周], [4分の3周], [1周])
  for k in range(5) {
    let ph = k * 90deg
    let x0 = k * dx
    circle((x0, 0), radius: a / 2, stroke: (paint: c.line, thickness: 0.6pt))
    let u = (calc.cos(ph) * a / 2, calc.sin(ph) * a / 2)
    line((x0 - u.at(0), -u.at(1)), (x0 + u.at(0), u.at(1)), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
    circle((x0 + u.at(0), u.at(1)), radius: 0.17, fill: c.blue, stroke: none)
    circle((x0 - u.at(0), -u.at(1)), radius: 0.17, fill: c.orange, stroke: none)
    content((x0, 0.9), anchor: "south", lab(size: 8.5pt)[#names.at(k)])
  }
  let yb = -2.0
  let H = 0.62
  line((-0.5, yb), (4 * dx + 0.6, yb), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line(..range(161).map(j => { let u = j / 160; (4 * dx * u, yb - H * calc.cos(4 * calc.pi * u)) }), stroke: 1.3pt + c.purple)
  for k in range(5) { line((k * dx, -0.85), (k * dx, yb - H), stroke: (paint: c.line, thickness: 0.5pt, dash: "dotted")) }
  for k in (1, 3) { content((k * dx, yb + H + 0.04), anchor: "south", box(fill: white, inset: 1pt, lab(size: 8.5pt, fill: c.purple)[山])) }
  content((4 * dx + 0.66, yb), anchor: "west", lab(size: 8pt, fill: c.sub)[時間])
  content((-0.35, yb + 0.1), anchor: "south-east", lab(size: 8.5pt, fill: c.purple)[波])
})

// 図4.2：円軌道の連星が合体する直前の波（見積もり）。合体までの時間 τ で、振動数 35 Hz × (τ/0.2 s)^(−3/8)、振幅 ∝ f^(2/3)、
// 位相 −(16π/5) f0 τ0 (τ/τ0)^(5/8)。τ = 0.2 s から 0.005 s まで（本編 図7.1 と同じ式と範囲）
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 52.0
  let sy = 1.1
  let t0 = 0.2
  let f0 = 35.0
  let fend = f0 * calc.pow(0.005 / t0, -3 / 8)
  line((-0.205 * sx, 0), (0.012 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((0.013 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[時刻])
  for (k, t) in ((-0.2, [0.2 秒前]), (-0.15, [0.15 秒前]), (-0.1, [0.1 秒前]), (-0.05, [0.05 秒前]), (0, [合体])) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: 0.5pt + c.sub)
    content((k * sx, -1.25), anchor: "north", lab(size: 8pt, fill: if k == 0 { c.red } else { c.sub }, t))
  }
  line((0, -1.15), (0, 1.15), stroke: (paint: c.red, thickness: 0.7pt, dash: "dotted"))
  line((-0.205 * sx, -1.15), (-0.205 * sx, 1.25), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((-0.205 * sx, 1.3), anchor: "south", lab(size: 8pt, fill: c.sub)[波の大きさ])
  let pts = range(0, 601).map(j => {
    let tau = t0 * calc.pow(0.005 / t0, j / 600)
    let f = f0 * calc.pow(tau / t0, -3 / 8)
    let ph = -(16 * calc.pi / 5) * f0 * t0 * calc.pow(tau / t0, 5 / 8)
    let amp = calc.pow(f / fend, 2 / 3)
    (-tau * sx, amp * calc.cos(ph) * sy)
  })
  line(..pts, stroke: 1pt + c.purple)
  content((-0.18 * sx, 0.72 * sy), anchor: "west", lab(size: 8pt, fill: c.purple)[約 35 Hz])
  content((-0.004 * sx, 1.1 * sy), anchor: "south-east", lab(size: 8pt, fill: c.purple)[約 140 Hz])
})

// 図4.3：重力波干渉計（マイケルソン型）。本編 図7.2 と同じ形
#let fig43 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let red = 1.1pt + c.red.transparentize(30%)
  rect((-2.9, -0.25), (-1.6, 0.25), fill: c.red-l, stroke: 0.7pt + c.red)
  content((-2.25, 0.0), lab(size: 8pt)[レーザー])
  line((-1.6, 0), (4.3, 0), stroke: red)
  line((0, 0), (0, 2.75), stroke: red)
  line((0, 0), (0, -0.95), stroke: red)
  line((-0.3, -0.3), (0.3, 0.3), stroke: 1.8pt + c.blue)
  content((0.35, -0.28), anchor: "north-west", lab(size: 8pt, fill: c.blue)[半透明の鏡])
  rect((4.3, -0.4), (4.45, 0.4), fill: c.ink, stroke: none)
  rect((-0.4, 2.75), (0.4, 2.9), fill: c.ink, stroke: none)
  rect((4.62, -0.4), (4.77, 0.4), fill: none, stroke: (paint: c.ink, thickness: 0.6pt, dash: "dashed"))
  rect((-0.4, 2.43), (0.4, 2.58), fill: none, stroke: (paint: c.ink, thickness: 0.6pt, dash: "dashed"))
  content((4.55, 0.48), anchor: "south", lab(size: 8pt)[鏡])
  content((-0.5, 2.83), anchor: "east", lab(size: 8pt)[鏡])
  arr((4.4, -0.58), (4.75, -0.58), color: c.orange, s: 0.4)
  arr((0.58, 2.85), (0.58, 2.5), color: c.orange, s: 0.4)
  content((4.58, -0.7), anchor: "north", lab(size: 8.5pt, fill: c.orange)[のびる])
  content((0.72, 2.67), anchor: "west", lab(size: 8.5pt, fill: c.orange)[縮む])
  line((0.15, 0.55), (4.2, 0.55), stroke: 0.5pt + c.sub, mark: (start: "|", end: "|", scale: 0.4))
  content((2.2, 0.62), anchor: "south", lab(size: 8pt)[腕 4 km])
  line((-0.55, 0.15), (-0.55, 2.4), stroke: 0.5pt + c.sub, mark: (start: "|", end: "|", scale: 0.4))
  content((-0.65, 1.3), anchor: "east", lab(size: 8pt)[腕 4 km])
  rect((-0.3, -1.25), (0.3, -0.95), fill: c.gray-l, stroke: 0.7pt + c.ink)
  content((0.42, -1.1), anchor: "west", lab(size: 8pt)[光検出器（明るさを測る）])
})

// ── 第5章 ─────────────────────────────────────────────
// 図5.1：格子と銀河。左：前。中・右：格子ごと1.5倍。矢印は、そのあいだに遠ざかった距離（銀河 A、銀河 B から見たもの）を
// 0.8 倍に縮めて描いた。下は同じ光の波で、波長も 1.5 倍
#let gal = ((0.5, 0.6), (1.7, 0.4), (3.5, 0.7), (0.6, 1.9), (3.3, 2.6), (0.4, 3.4), (1.5, 3.3), (2.6, 3.6), (2.6, 1.3))
#let galA = (1.6, 1.7)
#let galB = (3.6, 1.7)
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s1 = 0.62
  let s2 = 0.93
  let panel(ox, s, from, title, col) = {
    for k in range(5) {
      line((ox + k * s, 0), (ox + k * s, 4 * s), stroke: 0.5pt + c.line)
      line((ox, k * s), (ox + 4 * s, k * s), stroke: 0.5pt + c.line)
    }
    if from != none {
      for g in (..gal, galA, galB) {
        let (dx, dy) = (g.at(0) - from.at(0), g.at(1) - from.at(1))
        if dx * dx + dy * dy > 0.01 {
          // 遠ざかった距離は (s2 − s1)·(dx, dy)。それを 0.8 倍で、銀河から描く
          let q = 0.8 * (s2 - s1)
          let (x0, y0) = (ox + g.at(0) * s, g.at(1) * s)
          arr((x0, y0), (x0 + q * dx, y0 + q * dy), color: c.orange, w: 0.9pt, s: 0.42)
        }
      }
    }
    for g in gal { circle((ox + g.at(0) * s, g.at(1) * s), radius: 0.06, fill: c.blue, stroke: none) }
    for (g, nm, cl) in ((galA, [A], c.red), (galB, [B], c.green)) {
      circle((ox + g.at(0) * s, g.at(1) * s), radius: 0.09, fill: cl, stroke: none)
      content((ox + g.at(0) * s - 0.09, g.at(1) * s - 0.06), anchor: "north-east", text(size: 8.5pt, weight: "bold", fill: cl, nm))
    }
    content((ox + 2 * s, 4 * s + 0.14), anchor: "south", lab(size: 8.5pt, fill: col, title))
    // 光の波（下）。波長は、格子の1ますと同じ
    let yb = -0.62
    line(..range(201).map(j => { let u = 4 * j / 200; (ox + u * s, yb + 0.2 * calc.sin(2 * calc.pi * u)) }), stroke: 1.1pt + (if from == none { c.blue } else { c.red }))
  }
  panel(0, s1, none, [前], c.ink)
  panel(3.55, s2, galA, [1.5倍：A から見ると], c.red)
  panel(8.75, s2, galB, [1.5倍：B から見ると], c.green)
  arr((2.65, 1.2), (3.2, 1.2), color: c.sub, w: 0.8pt)
  content((1.24, -0.92), anchor: "north", lab(size: 8pt)[光の波])
  content((3.55 + 1.86, -0.92), anchor: "north", lab(size: 8pt)[波長も 1.5 倍])
  content((8.75 + 1.86, -0.92), anchor: "north", lab(size: 8pt)[波長も 1.5 倍])
})

// 図5.2：隣り合う山を原点にそろえる。上下で長さの尺度を共通にし、格子と波長を3倍にする。
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let unit = 2.12
  for (y, f, label, nm) in ((1.28, 1, [放出時], [656.3 nm]), (0, 3, [到着時], [1969 nm])) {
    let w = f * unit
    content((-1.15, y), anchor: "east", lab(label))
    for k in range(5) {
      let x = k * w / 4
      line((x, y - 0.37), (x, y + 0.37), stroke: 0.6pt + c.line)
    }
    line((0, y), (w, y), stroke: 0.55pt + c.sub)
    curve(t => (t * w, y + 0.27 * calc.cos(360deg * t)), -0.12, 1.12, stroke: 1.45pt + c.orange)
    for x in (0, w) { circle((x, y + 0.27), radius: 0.06, fill: c.orange, stroke: none) }
    line((0, y + 0.43), (0, y + 0.55), (w, y + 0.55), (w, y + 0.43), stroke: 0.8pt + c.orange)
    content((w + 1, y + 0.22), anchor: "west", lab(fill: c.orange, nm))
  }
})

// ── 第6章 ─────────────────────────────────────────────
// 図6.1：物質と光（放射）の密度と、倍率（両対数）。物質は a^(−3)、光は a^(−4)。今の光を物質の 10^(−4) 倍とした（本編 図9.1 と同じ）
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.7
  let sy = 0.2
  let P(u, v) = ((u + 5) * sx, (v + 4) * sy)
  let st = (paint: c.sub, thickness: 0.5pt)
  line(P(-5, -4), P(0.3, -4), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line(P(-5, -4), P(-5, 17.4), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content(P(0.35, -4), anchor: "west", lab(size: 8pt, fill: c.sub)[倍率（いまを1）])
  content(P(-5.1, 17.8), anchor: "south-west", lab(size: 8pt, fill: c.sub)[密度（いまの物質を1）])
  for (u, t) in ((-5, [10万分の1]), (-4, [1万分の1]), (-3, [1000分の1]), (-2, [100分の1]), (-1, [10分の1]), (0, [いま])) {
    line(P(u, -4), ((u + 5) * sx, -0.07), stroke: st)
    content(((u + 5) * sx, -0.24), anchor: "north", lab(size: 8pt, fill: c.sub)[#t])
  }
  for (v, t) in ((-4, [$10^(-4)$]), (0, [1]), (4, [$10^4$]), (8, [$10^8$]), (12, [$10^12$]), (16, [$10^16$])) {
    line(P(-5, v), (-0.07, (v + 4) * sy), stroke: st)
    content((-0.1, (v + 4) * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[#t])
  }
  line(P(-5, 15), P(0, 0), stroke: 1.4pt + c.blue)
  line(P(-5, 16), P(0, -4), stroke: (paint: c.orange, thickness: 1.4pt, dash: "dashed"))
  line(P(-4, 12), P(-4, -4), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  circle(P(-4, 12), radius: 0.07, fill: c.ink, stroke: none)
  content(P(-3.92, 12.4), anchor: "south-west", lab(size: 8.5pt)[ここで入れかわる（これより昔は、光が主役）])
  content(P(-1.75, 5.6), anchor: "south-west", lab(size: 8.5pt, fill: c.blue)[物質：2倍にふくらむと $1 \/ 8$])
  content(P(-1.95, 3.2), anchor: "north-east", lab(size: 8.5pt, fill: c.orange)[光：2倍にふくらむと $1 \/ 16$])
})

// 図6.2：物質だけの宇宙の a/a_0。いまの膨張率をそろえ、密度を臨界密度の 2倍（k = 1）、1倍（k = 0）、0.3倍（k = −1）にした（本編 図9.2 と同じ式）
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.3
  let sy = 1.0
  let ymax = 3.1
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-1.15 * sx, 0), (6.1 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 3.35 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((6.15 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[時間])
  content((0.3, 3.4 * sy), anchor: "south-east", lab(size: 8pt, fill: c.sub)[倍率（いまを1）])
  content((0, -0.12), anchor: "north", lab(size: 8.5pt)[いま])
  for (k, t) in ((1, none), (2, [2]), (3, [3])) {
    line((-0.06, k * sy), (0.06, k * sy), stroke: st)
    if t != none { content((-0.12, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub, t)) }
  }
  let t1p = calc.pi / 2 - 1
  let kp = range(0, 121).map(j => { let e = j * 2 * calc.pi / 120; ((e - calc.sin(e) - t1p) * sx, (1 - calc.cos(e)) * sy) })
  line(..kp, stroke: 1.4pt + c.blue)
  let k0 = range(0, 121).map(j => { let tau = -2 / 3 + j * (3.0 + 2 / 3) / 120; (tau * sx, calc.pow(1 + 1.5 * tau, 2 / 3) * sy) })
  line(..k0, stroke: (paint: c.green, thickness: 1.4pt))
  let A = 0.3 / 1.4
  let B = 0.3 / (2 * calc.pow(0.7, 1.5))
  let e1 = calc.ln(1 + 1 / A + calc.sqrt(calc.pow(1 + 1 / A, 2) - 1))
  let t1m = B * ((calc.exp(e1) - calc.exp(-e1)) / 2 - e1)
  let km = range(0, 121).map(j => { let e = j * 3.6 / 120; ((B * ((calc.exp(e) - calc.exp(-e)) / 2 - e) - t1m) * sx, A * ((calc.exp(e) + calc.exp(-e)) / 2 - 1) * sy) }).filter(q => q.at(1) <= ymax * sy)
  line(..km, stroke: (paint: c.orange, thickness: 1.4pt, dash: "dashed"))
  circle((0, 1 * sy), radius: 0.075, fill: c.ink, stroke: none)
  content((1.65 * sx, 3.2 * sy), anchor: "south", lab(size: 8.5pt, fill: c.orange)[密度が境目の0.3倍])
  content((3.05 * sx, 2.95 * sy), anchor: "west", lab(size: 8.5pt, fill: c.green)[ちょうど境目の密度])
  content((3.75 * sx, 2.18 * sy), anchor: "west", lab(size: 8.5pt, fill: c.blue)[2倍：止まって、縮む])
})
