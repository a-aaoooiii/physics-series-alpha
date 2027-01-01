// 読み物 第56巻の図（CeTZ）
// 曲線はすべて式から描く（図2.1・6.1 の点だけは、本編 第56巻 図2.1 と同じ、原子の質量の表からの値）。
// 式と、図に書いた数は checks/check_r56.py で確かめる。
// 色の意味は本編 第56巻と同じ：核力・引力の谷＝青、クーロン力の反発・壁＝橙、波動関数＝黒、特別な数（魔法数）＝青の丸。
// この読み物で足す色：電子＝緑、光（光子）＝赤、見えないもの（ニュートリノ、力の届かない範囲）＝灰。
// 章のファイルからは、使う図の名前だけを import する（companion.typ の部品を上書きしないように）。

#import "@preview/cetz:0.5.3"
#import "/template/common/physics.typ": c, ee
#import "/template/common/figs.typ": arr, curve, lab, xy-axes, fplot

// ── 見取り図（はじめに 図0.1、おわりに 図0.2）─────────────────
// route: true のとき、この巻でたどった道を、章の番号つきの太い線で重ねる
#let map-draw(route: false) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let hh = if route { 0.3 } else { 0.38 }
  let node(p, w, body, col, fc, h: hh) = {
    rect((p.at(0) - w, p.at(1) - h), (p.at(0) + w, p.at(1) + h), radius: 0.12, fill: fc, stroke: (paint: col, thickness: 1pt))
    content(p, box({
      set par(leading: 0.42em, justify: false, first-line-indent: 0em)
      align(center, text(size: 9pt, weight: "bold", fill: col, body))
    }))
  }
  let k = if route { 0.76 } else { 1.0 }
  let (xl, xm, xr) = (1.35, 6.55, 11.85)
  let (wl, wm, wr) = (1.35, 1.3, 0.95)
  let nf = (xl, -0.85 * k)
  let cf = (xl, -2.75 * k)
  let pf = (xl, -4.9 * k)
  let size = (xm, 0)
  let hill = (xm, -1.55 * k)
  let wall = (xm, -3.1 * k)
  let seat = (xm, -4.9 * k)
  let fis = (xr, -0.85 * k)
  let fus = (xr, -2.2 * k)
  let al = (xr, -3.35 * k)
  let be = (xr, -4.4 * k)
  let ga = (xr, -5.4 * k)
  let st(col) = (paint: col, thickness: 0.9pt)
  let mk(col) = (end: "stealth", fill: col, scale: 0.5)
  let edge(p, wp, q, wq, dy0: 0, dy1: 0) = ((p.at(0) + wp + 0.06, p.at(1) + dy0), (q.at(0) - wq - 0.08, q.at(1) + dy1))
  let edges = (
    (edge(nf, wl, size, wm, dy0: 0.12), c.blue, 1),
    (edge(nf, wl, hill, wm, dy0: -0.12, dy1: 0.12), c.blue, 2),
    (edge(cf, wl, hill, wm, dy0: 0.12, dy1: -0.12), c.orange, 2),
    (edge(cf, wl, wall, wm, dy0: -0.12), c.orange, 4),
    (edge(pf, wl, seat, wm), c.sub, 3),
    (edge(hill, wm, fis, wr, dy0: 0.12), c.sub, 6),
    (edge(hill, wm, fus, wr, dy0: -0.12, dy1: 0.12), c.sub, 6),
    (edge(wall, wm, fus, wr, dy0: 0.12, dy1: -0.12), c.orange, 6),
    (edge(wall, wm, al, wr, dy0: -0.12), c.orange, 4),
    (edge(seat, wm, be, wr, dy0: 0.12), c.sub, 5),
    (edge(seat, wm, ga, wr, dy0: -0.12), c.sub, 5),
  )
  if route {
    for ((a, b), col, n) in edges {
      line(a, b, stroke: (paint: c.purple.transparentize(45%), thickness: 5pt, cap: "round"))
    }
  }
  for ((a, b), col, n) in edges { line(a, b, stroke: st(col), mark: mk(col)) }
  node(nf, wl, [核力：隣だけ], c.blue, c.blue-l)
  node(cf, wl, [クーロン力：\ どこまでも], c.orange, c.orange-l, h: if route { 0.44 } else { 0.5 })
  node(pf, wl, [パウリの\ 排他原理], c.sub, c.gray-l, h: if route { 0.44 } else { 0.5 })
  node(size, wm, [大きさ], c.ink, white)
  node(hill, wm, [結びつきの丘], c.ink, white)
  node(wall, wm, [壁], c.orange, c.orange-l)
  node(seat, wm, [席と魔法数], c.ink, white)
  node(fis, wr, [核分裂], c.ink, white)
  node(fus, wr, [核融合], c.ink, white)
  node(al, wr, [α崩壊], c.ink, white)
  node(be, wr, [β崩壊], c.ink, white)
  node(ga, wr, [γ崩壊], c.ink, white)
  // 時計：半減期（3つの崩壊に共通）
  rect((13.0, al.at(1) + hh), (13.5, ga.at(1) - hh), radius: 0.1, fill: c.gray-l, stroke: (paint: c.line, thickness: 0.8pt))
  content((13.25, be.at(1)), text(size: 8pt, fill: c.sub, stack(dir: ttb, spacing: 2.2pt, .."時計は半減期".clusters())))
  let l(p, body, col: c.sub, anchor: "center") = content(p, anchor: anchor, box(fill: white, inset: (x: 1.5pt, y: 1pt), lab(size: 8pt, fill: col, body)))
  if not route {
    let gl = (xl + wl + xm - wm) / 2
    let gr = (xm + wm + xr - wr) / 2
    l((gl, -0.38 * k), [詰まり方が同じ], col: c.blue)
    l((gl, -1.2 * k), [隣の数は頭打ち], col: c.blue)
    l((gl, -2.12 * k), [陽子が多いと損], col: c.orange)
    l((gl, -2.97 * k), [山になる], col: c.orange)
    l((gl, -4.9 * k), [1つの席に1個])
    l((gr, -1.14 * k), [右から頂上へ])
    l((gr, -1.88 * k), [左から頂上へ])
    l((gr, -2.65 * k), [外から抜ける], col: c.orange)
    l((gr, -3.27 * k), [内から抜ける], col: c.orange)
    l((gr, -4.63 * k), [種類を変えて移る])
    l((gr, -5.2 * k), [光を出して移る])
  } else {
    let tag(p, n) = {
      circle(p, radius: 0.2, fill: c.purple, stroke: none)
      content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
    }
    let mid(e, f: 0.5) = (e.at(0).at(0) * (1 - f) + e.at(1).at(0) * f, e.at(0).at(1) * (1 - f) + e.at(1).at(1) * f)
    for (i, n) in ((0, 1), (1, 2), (2, 2), (3, 4), (4, 3), (5, 6), (6, 6), (7, 6), (8, 4), (9, 5), (10, 5)) {
      tag(mid(edges.at(i).at(0)), n)
    }
  }
})
#let figmap = map-draw(route: false)
#let figmap2 = map-draw(route: true)

// ── 第1章 ─────────────────────────────────────────────
// 図1.1：円い板のまわりの明暗の輪。明るさは円い板（円い穴）の回折の式 [2 J1(x)/x]²（x = π D sinθ/λ、0〜16.4 を 0.2 きざみ）。
// 暗い輪は x = 3.832、7.016、10.17（θ ≒ 1.22 λ/D、2.23 λ/D、3.24 λ/D）。明るさの差は、見やすいように 0.35 乗で縮めた。
#let airy = (1.00000, 0.99004, 0.96066, 0.91331, 0.85028, 0.77458, 0.68970, 0.59940, 0.50747, 0.41748, 0.33261, 0.25545, 0.18791, 0.13117, 0.08564, 0.05109, 0.02668, 0.01111, 0.00281, 0.00005, 0.00109, 0.00436, 0.00850, 0.01244, 0.01547, 0.01717, 0.01743, 0.01636, 0.01426, 0.01150, 0.00851, 0.00565, 0.00322, 0.00143, 0.00037, 0.00000, 0.00023, 0.00088, 0.00176, 0.00267, 0.00344, 0.00396, 0.00416, 0.00402, 0.00360, 0.00297, 0.00223, 0.00149, 0.00084, 0.00036, 0.00008, 0.00000, 0.00011, 0.00036, 0.00069, 0.00103, 0.00133, 0.00152, 0.00160, 0.00155, 0.00139, 0.00114, 0.00085, 0.00056, 0.00030, 0.00012, 0.00002, 0.00001, 0.00008, 0.00020, 0.00036, 0.00052, 0.00066, 0.00075, 0.00078, 0.00075, 0.00066, 0.00054, 0.00039, 0.00025, 0.00013, 0.00004, 0.00000)
#let rings(half, s) = {
  // half：壁の半分の幅（cm）、s：x の1あたりの半径（cm）
  let dark = rgb("#1d2433")
  let at(x) = {
    let i = calc.min(calc.floor(x / 0.2), airy.len() - 2)
    let f = x / 0.2 - i
    airy.at(i) * (1 - f) + airy.at(i + 1) * f
  }
  let xmax = calc.min(16.3, half * 1.45 / s)
  let n = 110
  box(width: 2cm * half, height: 2cm * half, fill: dark, clip: true, {
    for j in range(n, 0, step: -1) {
      let x = xmax * j / n
      let b = calc.pow(calc.max(at(x), 0), 0.35)
      place(center + horizon, circle(radius: x * s * 1cm, fill: color.mix((white, b * 100%), (dark, 100% - b * 100%)), stroke: none))
    }
  })
}
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let half = 1.5
  for (x, d, s, name) in ((0, 0.34, 0.135, [板の直径 1]), (7.2, 0.17, 0.27, [板の直径 2分の1])) {
    circle((x, 0), radius: d, fill: c.sub, stroke: none)
    content((x, 0.55), anchor: "south", lab(size: 8.5pt, name))
    content((x, -0.6), anchor: "north", lab(size: 8pt, fill: c.sub)[円い板])
    arr((x + 0.6, 0), (x + 1.35, 0), color: c.sub)
    let o = (x + 3.1, 0)
    content(o, rings(half, s))
    // 最初の暗い輪の半径
    let rr = 3.832 * s
    line((o.at(0), -half - 0.12), (o.at(0), -half - 0.36), stroke: 0.6pt + c.sub)
    line((o.at(0) + rr, -half - 0.12), (o.at(0) + rr, -half - 0.36), stroke: 0.6pt + c.sub)
    line((o.at(0), -half - 0.24), (o.at(0) + rr, -half - 0.24), stroke: 0.9pt + c.red, mark: (start: "stealth", end: "stealth", fill: c.red, scale: 0.35))
    content((o.at(0) + rr / 2, -half - 0.4), anchor: "north", lab(size: 8pt, fill: c.red)[最初の暗い輪まで])
  }
})

// 図1.2：一様な電荷の球による散乱。向きごとの |F|²（点の場合との比、縦は対数）。電子 500 MeV（pc = 500 MeV）。
// q = 2k sin(θ/2)、k = 500/197.3 fm⁻¹。半径は図1.3 の値（酸素16 が 3.48 fm、鉛208 が 7.10 fm）。
#let k12 = 500 / 197.3
#let F12(x) = if x < 0.01 { 1.0 } else { 3 * (calc.sin(x) - x * calc.cos(x)) / (x * x * x) }
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.225
  let sy = 0.54
  let ymin = -6.0
  let Y(v) = (v - ymin) * sy
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, 0), (37 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, Y(0.6)), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((37 * sx + 0.08, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[曲がった角 $theta$])
  content((-0.1, Y(0.6) + 0.05), anchor: "south-west", lab(size: 8pt, fill: c.sub)[点の場合に比べた割合])
  for x in (10, 20) {
    line((x * sx, -0.05), (x * sx, 0.05), stroke: st)
    content((x * sx, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[#x°])
  }
  for (v, l) in ((0, [$1$]), (-2, [100分の1]), (-4, [1万分の1]), (-6, [100万分の1])) {
    line((-0.05, Y(v)), (0.05, Y(v)), stroke: st)
    content((-0.1, Y(v)), anchor: "east", lab(size: 8pt, fill: c.sub, l))
  }
  let cv(R) = range(0, 701).map(i => {
    let th = 35.0 * i / 700
    let f = F12(2 * k12 * calc.sin(th / 2 * 1deg) * R)
    (th * sx, Y(calc.max(calc.log(calc.max(f * f, 1e-12)), ymin)))
  })
  line(..cv(3.484), stroke: (paint: c.sub, thickness: 1.0pt, dash: "dashed"))
  line(..cv(7.102), stroke: 1.2pt + c.green)
  for (x, col, t) in ((14.3, c.green, [鉛208：14°]), (29.5, c.sub, [酸素16：約 30°])) {
    line((x * sx, -0.52), (x * sx, -0.08), stroke: 0.7pt + col, mark: (end: "stealth", fill: col, scale: 0.4))
    content((x * sx, -0.56), anchor: "north", lab(size: 8.5pt, fill: col, t))
  }
  // 右上：曲がった角の意味
  let o = (7.3, 2.85)
  line((o.at(0) - 1.6, o.at(1)), (o.at(0) - 0.25, o.at(1)), stroke: 1.0pt + c.green, mark: (end: "stealth", fill: c.green, scale: 0.5))
  content((o.at(0) - 1.6, o.at(1) + 0.08), anchor: "south-west", lab(size: 8pt, fill: c.green)[電子])
  line(o, (o.at(0) + 1.6, o.at(1)), stroke: (paint: c.line, thickness: 0.7pt, dash: "dashed"))
  line((o.at(0) + 0.2, o.at(1) + 0.09), (o.at(0) + 1.45, o.at(1) + 0.66), stroke: 1.0pt + c.green, mark: (end: "stealth", fill: c.green, scale: 0.5))
  circle(o, radius: 0.16, fill: c.gray-l, stroke: 0.8pt + c.ink)
  content((o.at(0), o.at(1) - 0.22), anchor: "north", lab(size: 8pt)[原子核])
  arc((o.at(0) + 0.95, o.at(1)), start: 0deg, stop: 24.5deg, radius: 0.95, stroke: 0.6pt + c.sub)
  content((o.at(0) + 1.12, o.at(1) + 0.24), anchor: "center", lab(size: 8pt, fill: c.sub)[$theta$])
})

// 図1.3：核子を詰めた球（8個と64個。同じ大きさの玉を、いちばん密に詰めた並びから中心に近い順にとったもの）と、半径と A^(1/3)
#let cl8 = ((-0.31, 0.45), (0.37, -1.20), (-1.55, -0.67), (0.93, 0.60), (-0.99, 1.13), (1.61, -1.05), (-0.31, -0.52), (0.25, 1.28))
#let cl64 = ((1.46, -0.16), (-0.46, 0.37), (2.02, 1.64), (0.10, 2.17), (2.14, -1.81), (0.22, -1.28), (-1.70, -0.75), (2.70, -0.01), (0.78, 0.52), (-1.14, 1.05), (0.90, -2.93), (-3.06, 1.58), (-1.02, -2.41), (3.26, 1.79), (-2.94, -1.88), (1.34, 2.32), (3.38, -1.66), (-0.57, 2.85), (1.46, -1.13), (-2.49, 3.38), (-0.46, -0.60), (-2.38, -0.07), (-0.34, -4.06), (3.94, 0.14), (-2.26, -3.53), (2.02, 0.67), (0.10, 1.20), (2.14, -2.78), (-1.82, 1.73), (0.22, -2.25), (-3.73, 2.26), (-1.70, -1.72), (2.59, 2.47), (-3.62, -1.20), (0.67, 3.00), (2.70, -0.98), (-1.25, 3.53), (0.78, -0.45), (-1.14, 0.08), (0.90, -3.90), (-3.06, 0.61), (-1.02, -3.38), (3.26, 0.82), (-2.94, -2.85), (1.34, 1.35), (-0.57, 1.88), (1.46, -2.10), (-2.49, 2.41), (-0.46, -1.57), (-2.38, -1.04), (1.91, 3.15), (-0.01, 3.68), (2.02, -0.30), (0.10, 0.23), (-1.82, 0.76), (0.22, -3.22), (-1.70, -2.69), (2.59, 1.50), (0.67, 2.03), (-1.25, 2.56), (0.78, -1.42), (-1.14, -0.89), (1.34, 0.38), (-0.57, 0.91))
#let R-data = ((2.289, 3.189, "C"), (2.520, 3.484, "O"), (3.420, 4.490, "Ca"), (4.481, 5.511, "Zr"), (4.932, 6.006, "Sn"), (5.925, 7.102, "Pb"))
#let fig13 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.22
  let ball(o, pts, rad) = {
    for (i, p) in pts.enumerate() {
      circle((o.at(0) + p.at(0) * s, o.at(1) + p.at(1) * s), radius: s, fill: if calc.rem(i, 2) == 0 { c.orange-l } else { c.blue-l }, stroke: 0.5pt + c.sub)
    }
    line((o.at(0), o.at(1) - 1.45), (o.at(0) + rad, o.at(1) - 1.45), stroke: 0.9pt + c.ink, mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
    line((o.at(0) + rad, o.at(1) - 1.6), (o.at(0) + rad, o.at(1) - 0.1), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dashed"))
    line((o.at(0), o.at(1) - 1.6), (o.at(0), o.at(1) - 1.3), stroke: 0.4pt + c.sub)
  }
  let y0 = 2.0
  ball((0.7, y0), cl8, 0.6)
  ball((3.4, y0), cl64, 1.2)
  content((0.7, y0 + 1.35), anchor: "south", lab(size: 8.5pt)[8個])
  content((3.4, y0 + 1.35), anchor: "south", lab(size: 8.5pt)[64個])
  content((1.0, y0 - 1.6), anchor: "north", lab(size: 8pt)[半径 1])
  content((4.0, y0 - 1.6), anchor: "north", lab(size: 8pt)[半径 2])
  // 右：本物の原子核
  let (ox, sx, sy) = (6.6, 0.92, 0.44)
  let st = (paint: c.sub, thickness: 0.5pt)
  line((ox, 0), (ox + 6.5 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((ox, 0), (ox, 8.2 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((ox + 6.5 * sx, 0.1), anchor: "south-east", lab(size: 8pt, fill: c.sub)[$A^(1\/3)$])
  content((ox, 8.2 * sy + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[半径 $R$（fm）])
  for x in (1, 2, 3, 4, 5, 6) {
    line((ox + x * sx, -0.05), (ox + x * sx, 0.05), stroke: st)
    content((ox + x * sx, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[#x])
  }
  for v in (2, 4, 6) {
    line((ox - 0.05, v * sy), (ox + 0.05, v * sy), stroke: st)
    content((ox - 0.1, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[#v])
  }
  line((ox, 0), (ox + 6.3 * sx, 1.2 * 6.3 * sy), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  for (a, r, nm) in R-data { circle((ox + a * sx, r * sy), radius: 0.07, fill: c.green, stroke: none) }
  for (a, r, nm, t) in ((2.520, 3.484, "O", [酸素16]), (3.420, 4.490, "Ca", [カルシウム40]), (4.932, 6.006, "Sn", [スズ120]), (5.925, 7.102, "Pb", [鉛208])) {
    content((ox + a * sx - 0.08, r * sy + 0.1), anchor: "south-east", lab(size: 8pt, fill: c.green, t))
  }
  content((ox + 3.6 * sx, 1.2 * 2.75 * sy), anchor: "north-west", lab(size: 8pt, fill: c.sub)[$R = 1.2 A^(1\/3)$~fm])
})

// ── 第2章 ─────────────────────────────────────────────
// 核子1個あたりの結合エネルギー（MeV）。原子の質量の表（AME2020）から。本編 図2.1 と同じ値
#let ba = ((2, 1.112), (3, 2.573), (4, 7.074), (6, 5.332), (7, 5.606), (9, 6.463), (12, 7.680), (14, 7.476), (16, 7.976), (20, 8.032), (24, 8.261), (28, 8.448), (32, 8.493), (40, 8.551), (56, 8.790), (62, 8.795), (90, 8.710), (120, 8.505), (140, 8.376), (208, 7.867), (238, 7.570))
#let hill-base(sx, sy) = {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, 0), (255 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 10.4 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((255 * sx + 0.08, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[核子の数 $A$])
  content((-0.3, 10.4 * sy + 0.05), anchor: "south-west", lab(size: 8pt, fill: c.sub)[1個あたりの結合エネルギー $B \/ A$（MeV）])
  for x in (50, 100, 150, 200, 250) {
    line((x * sx, -0.05), (x * sx, 0.05), stroke: st)
    content((x * sx, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[#x])
  }
  for v in (2, 4, 6, 8) {
    line((-0.05, v * sy), (0.05, v * sy), stroke: st)
    content((-0.1, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[#v])
  }
  line(..ba.slice(6).map(((a, b)) => (a * sx, b * sy)), stroke: (paint: c.line, thickness: 0.8pt))
  line(..ba.slice(0, 7).map(((a, b)) => (a * sx, b * sy)), stroke: (paint: c.line, thickness: 0.8pt))
  for (a, b) in ba { circle((a * sx, b * sy), radius: 0.06, fill: c.ink, stroke: none) }
}
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.040, 0.42)
  hill-base(sx, sy)
  content((3 * sx + 0.12, 1.112 * sy), anchor: "west", lab(size: 8pt)[重水素])
  line((4 * sx - 0.02, 7.074 * sy + 0.08), (11 * sx, 9.15 * sy), stroke: 0.4pt + c.sub)
  content((11 * sx, 9.05 * sy), anchor: "south-west", lab(size: 8pt)[ヘリウム4])
  content((60 * sx, 8.79 * sy + 0.12), anchor: "south", lab(size: 8pt)[鉄56])
  content((206 * sx, 7.867 * sy + 0.12), anchor: "south", lab(size: 8pt)[鉛208])
  content((240 * sx, 7.57 * sy + 0.14), anchor: "south", lab(size: 8pt)[ウラン238])
  content((22 * sx, 6.4 * sy), anchor: "north-west", lab(size: 8.5pt, fill: c.blue)[表面の核子は、\ つなぐ相手が足りない])
  content((236 * sx, 6.4 * sy), anchor: "north-east", lab(size: 8.5pt, fill: c.orange)[陽子どうしの反発が、\ 積み重なる])
})

// 図2.2：サイコロの積み木（2³、3³、10³ 個）。1個あたりの、接する面と、全部の組
#let cube(o, n, e) = {
  import cetz.draw: *
  // 等角の見取り図。o は下の角
  let ux = (0.866 * e, 0.5 * e)
  let uy = (-0.866 * e, 0.5 * e)
  let uz = (0, e)
  let P(i, j, k) = (o.at(0) + i * ux.at(0) + j * uy.at(0), o.at(1) + i * ux.at(1) + j * uy.at(1) + k * uz.at(1))
  let st = 0.5pt + c.sub
  line(P(0, 0, 0), P(n, 0, 0), P(n, 0, n), P(0, 0, n), close: true, fill: c.gray-l, stroke: st)
  line(P(0, 0, 0), P(0, n, 0), P(0, n, n), P(0, 0, n), close: true, fill: c.line, stroke: st)
  line(P(0, 0, n), P(n, 0, n), P(n, n, n), P(0, n, n), close: true, fill: white, stroke: st)
  for m in range(1, n) {
    line(P(m, 0, 0), P(m, 0, n), P(m, n, n), stroke: st)
    line(P(0, m, 0), P(0, m, n), P(n, m, n), stroke: st)
    line(P(n, 0, m), P(0, 0, m), P(0, n, m), stroke: st)
  }
}
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let xs = (4.0, 7.0, 10.6)
  cube((xs.at(0), 1.55), 2, 0.34)
  cube((xs.at(1), 1.55), 3, 0.34)
  cube((xs.at(2), 1.55), 10, 0.13)
  let row(y, name, vals, col) = {
    content((0, y), anchor: "west", lab(size: 8.5pt, fill: col, name))
    for (x, v) in xs.zip(vals) { content((x, y), text(size: 10pt, weight: "bold", fill: col, v)) }
  }
  row(1.2, [], ([8個], [27個], [1000個]), c.ink)
  line((0, 0.92), (12.2, 0.92), stroke: 0.5pt + c.line)
  row(0.6, [隣とだけ引き合う], ([1.5], [2], [2.7]), c.blue)
  row(0.05, [全部の組が引き合う], ([3.5], [13], [約 500]), c.orange)
})

// 図2.3：距離 r をかけた、クーロン型と湯川型（a = 1.41 fm）。鉛の原子核の直径は 14.2 fm
#let fig23 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy, a) = (0.68, 2.3, 1.41)
  xy-axes(x1: 14.6, y1: 1.0, sx: sx, sy: sy, xt: (1, 3, 5, 10), yt: (), xl: [距離 $r$（fm）], yl: [（エネルギーの大きさ）×（距離）])
  content((-0.12, sy), anchor: "east", lab(size: 8pt, fill: c.sub)[1])
  line((0, sy), (14.3 * sx, sy), stroke: 1.2pt + c.orange)
  content((9 * sx, sy + 0.08), anchor: "south", lab(size: 8.5pt, fill: c.orange)[クーロン力：どこまでも届く])
  fplot(r => calc.exp(-r / a), 0, 14.3, sx: sx, sy: sy, stroke: 1.2pt + c.blue)
  for (r, t) in ((1, [0.49]), (3, [0.12])) {
    circle((r * sx, calc.exp(-r / a) * sy), radius: 0.06, fill: c.blue, stroke: none)
    content((r * sx + 0.1, calc.exp(-r / a) * sy + 0.05), anchor: "south-west", lab(size: 8pt, fill: c.blue, t))
  }
  circle((10 * sx, calc.exp(-10 / a) * sy), radius: 0.06, fill: c.blue, stroke: none)
  content((10 * sx, 0.12), anchor: "south", lab(size: 8pt, fill: c.blue)[0.0008])
  content((4.4 * sx, 0.42 * sy), anchor: "west", lab(size: 8.5pt, fill: c.blue)[核力（湯川の形）：隣だけ])
  line((0, -0.72), (14.2 * sx, -0.72), stroke: 0.8pt + c.sub, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.4))
  content((7.1 * sx, -0.78), anchor: "north", lab(size: 8pt, fill: c.sub)[鉛の原子核の、端から端まで])
})

// ── 第3章 ─────────────────────────────────────────────
// 図3.1：重陽子の2つの核子の距離の分布 |u(r)|²。井戸は半径 2.0 fm、深さ 36.6 MeV（本編 図4.1 と同じ値）
#let u31(r) = if r < 2.0 { 0.5626 * calc.sin(0.9100 * r) } else { 0.5626 * calc.sin(0.9100 * 2.0) * calc.exp(-0.2316 * (r - 2.0)) }
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.8, 7.6)
  let p(r) = (r * sx, u31(r) * u31(r) * sy)
  let ins = range(0, 41).map(i => p(2.0 * i / 40))
  let out = range(0, 121).map(i => p(2.0 + 10.0 * i / 120))
  line((0, 0), ..ins, (2.0 * sx, 0), close: true, fill: c.blue.lighten(72%), stroke: none)
  line((2.0 * sx, 0), ..out, (12.0 * sx, 0), close: true, fill: c.gray-l.darken(6%), stroke: none)
  xy-axes(x1: 12.2, y1: 0.39, sx: sx, sy: sy, xt: (2, 4, 6, 8, 10, 12), xl: [2つの核子の距離（fm）], yl: [見つかりやすさ])
  line(..ins, ..out, stroke: 1.2pt + c.ink)
  line((2.0 * sx, 0), (2.0 * sx, 0.36 * sy), stroke: (paint: c.blue, thickness: 0.7pt, dash: "dashed"))
  content((1.35 * sx, 0.10 * sy), text(size: 10pt, weight: "bold", fill: c.blue)[36%])
  content((4.2 * sx, 0.05 * sy), text(size: 10pt, weight: "bold", fill: c.sub)[64%])
  content((2.0 * sx - 0.08, 0.36 * sy), anchor: "east", lab(size: 8.5pt, fill: c.blue)[核力が届く])
  content((2.0 * sx + 0.1, 0.36 * sy), anchor: "west", lab(size: 8.5pt, fill: c.sub)[核力が届かない])
})

// 図3.2：左は原子の谷（−1/r の形）、右は原子核の谷（ウッズ-サクソン型、半径 7.1 fm、表面の厚さ 0.65 fm。鉛208 の例）
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // 左：原子
  let o = 2.6
  let H = 3.0
  let f(x) = -0.34 / calc.abs(x) * 1.0
  for s in (-1, 1) {
    curve(t => (o + s * t, f(t)), 0.113, 2.5, stroke: 1.2pt + c.blue)
  }
  circle((o, -H - 0.12), radius: 0.13, fill: c.orange, stroke: none)
  content((o, -H - 0.32), anchor: "north", lab(size: 8.5pt)[まん中の原子核が、電子を引く])
  for (y, n) in ((-1.9, 2), (-0.48, 8)) {
    let w = 0.34 / calc.abs(y)
    line((o - w, y), (o + w, y), stroke: 0.6pt + c.sub)
    for i in range(n) { circle((o + (i - (n - 1) / 2) * 0.165, y), radius: 0.055, fill: c.green, stroke: none) }
  }
  content((o, 0.35), anchor: "south", text(size: 9pt, weight: "bold")[原子])
  content((o + 0.55, -1.9), anchor: "west", lab(size: 8pt, fill: c.green)[電子])
  // 右：原子核
  let q = 9.6
  let sr = 0.29
  let U(r) = -2.75 / (1 + calc.exp((calc.abs(r) - 7.1) / 0.65))
  curve(t => (q + t * sr, U(t)), -10.5, 10.5, n: 160, stroke: 1.2pt + c.blue)
  for (y, n) in ((-2.35, 2), (-1.75, 6), (-1.05, 12)) {
    let r = 7.1 + 0.65 * calc.ln(2.75 / calc.abs(y) - 1)
    line((q - r * sr, y), (q + r * sr, y), stroke: 0.6pt + c.sub)
    for i in range(n) { circle((q + (i - (n - 1) / 2) * 0.24, y), radius: 0.055, fill: c.ink, stroke: none) }
  }
  content((q, 0.35), anchor: "south", text(size: 9pt, weight: "bold")[原子核])
  content((q, -H - 0.32), anchor: "north", lab(size: 8.5pt)[引っぱる中心はない。谷は、みんなでつくる])
})

// 図3.3：席の数と魔法数（高さは模式的）。左は調和振動子の段、右はスピンと軌道の相互作用を入れたもの（本編 図5.2 と同じ並び）
#let lv33 = (
  (0, 0.0, 0), (1, 0.92, 0), (1, 1.16, 0), (2, 1.69, 0), (2, 2.02, 0), (2, 2.12, 0),
  (3, 2.62, 8), (3, 3.02, 0), (3, 3.14, 0), (3, 3.26, 0), (4, 3.46, 10),
  (4, 3.88, 0), (4, 4.04, 0), (4, 4.18, 0), (4, 4.26, 0), (5, 4.40, 12),
  (5, 4.82, 0), (5, 4.94, 0), (6, 5.08, 14), (5, 5.20, 0), (5, 5.30, 0), (5, 5.38, 0),
)
#let cum33 = (2, 8, 20, 40, 70, 112)
#let fig33 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sy = 0.86
  content((1.9, 6.45 * sy), anchor: "south", lab(size: 8.5pt)[谷の形だけ])
  content((7.0, 6.45 * sy), anchor: "south", lab(size: 8.5pt)[スピンと軌道の向きを入れる])
  for n in range(0, 7) {
    line((0.9, n * sy), (2.9, n * sy), stroke: 1.3pt + c.ink)
    content((0.75, n * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[#str((n + 1) * (n + 2)) 席])
    if n < 6 {
      content((2.85, n * sy + 0.05), anchor: "south-east", lab(size: 8pt, fill: c.ink)[ここまで#cum33.at(n)])
    }
  }
  for (n, y, m) in lv33 {
    let hot = m > 0
    line((2.9, n * sy), (6.0, y * sy), stroke: (paint: if hot { c.orange } else { c.line }, thickness: if hot { 0.9pt } else { 0.4pt }, dash: if hot { none } else { "dashed" }))
    line((6.0, y * sy), (8.0, y * sy), stroke: (if hot { 1.2pt } else { 0.8pt }) + (if hot { c.orange } else { c.ink }))
    if hot { content((8.12, y * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[落ちてきた#(m)席]) }
  }
  for (y, m) in ((0.46, 2), (1.425, 8), (2.37, 20), (2.82, 28), (3.67, 50), (4.61, 82), (5.72, 126)) {
    circle((10.9, y * sy), radius: (0.34, 0.17), fill: c.blue-l, stroke: 0.7pt + c.blue)
    content((10.9, y * sy), text(size: 8pt, weight: "bold", fill: c.blue, str(m)))
    line((6.0, y * sy), (10.5, y * sy), stroke: (paint: c.blue, thickness: 0.4pt, dash: "dotted"))
  }
  content((10.9, 6.45 * sy), anchor: "south", lab(size: 8.5pt, fill: c.blue)[魔法数])
})

// ── 第4章 ─────────────────────────────────────────────
// 図4.1：1000個（40×25）の点が、半減期ごとに 500、250、125 と減る。残る点は、決まった並べかえの順位で選ぶ
#let rank41 = {
  let x = 20561.0
  let key = ()
  for i in range(1000) {
    x = calc.rem(x * 48271, 2147483647.0)
    key.push((x, i))
  }
  let r = range(1000).map(_ => 0)
  for (k, (_, i)) in key.sorted().enumerate() { r.at(i) = k }
  r
}
// 印をつける1個（まん中の近くで、最後まで残るもの）
#let mark41 = range(1000).position(i => rank41.at(i) < 125 and calc.rem(i, 40) >= 14 and calc.quo(i, 40) >= 10)
#let dots41(n) = {
  let (d, w, h) = (0.082cm, 40, 25)
  box(width: d * w, height: d * h, {
    for i in range(1000) {
      let (x, y) = (calc.rem(i, w) * d, calc.quo(i, w) * d)
      if rank41.at(i) < n and i != mark41 { place(dx: x + 0.013cm, dy: y + 0.013cm, circle(radius: 0.028cm, fill: c.ink, stroke: none)) }
    }
    let (x, y) = (calc.rem(mark41, w) * d, calc.quo(mark41, w) * d)
    place(dx: x + 0.041cm - 0.05cm, dy: y + 0.041cm - 0.05cm, circle(radius: 0.05cm, fill: c.red, stroke: none))
    place(dx: x + 0.041cm - 0.13cm, dy: y + 0.041cm - 0.13cm, circle(radius: 0.13cm, fill: none, stroke: 0.8pt + c.red))
  })
}
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for (j, n, t) in ((0, 1000, [はじめ]), (1, 500, [8日後]), (2, 250, [16日後]), (3, 125, [24日後])) {
    let x = j * 3.62
    rect((x - 1.72, -1.12), (x + 1.72, 1.12), stroke: 0.5pt + c.line, fill: white)
    content((x, 0), dots41(n))
    content((x, 1.2), anchor: "south", lab(size: 8.5pt)[#t])
    content((x, -1.22), anchor: "north", text(size: 9pt, weight: "bold")[#if n < 1000 [約] #n 個])
  }
})

// 図4.2：α粒子が抜ける壁。ウラン238（259.2/r MeV、9.3〜60.7 fm、4.27 MeV）とポロニウム212（236.2/r MeV、9.0〜26.4 fm、8.95 MeV）
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.165, 0.125)
  let (ku, ru, bu, eu) = (259.2, 9.3, 60.7, 4.27)
  let (kp, rp, bp, ep) = (236.2, 9.0, 26.4, 8.95)
  let band(k, a, b, e, fc) = line(..range(0, 121).map(i => { let r = a + (b - a) * i / 120; (r * sx, k / r * sy) }), (b * sx, e * sy), (a * sx, e * sy), close: true, fill: fc, stroke: none)
  band(ku, ru, bu, eu, c.orange-l.darken(3%))
  band(kp, rp, bp, ep, c.orange.lighten(55%))
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, 0), (72 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 31.5 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((72 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[距離（fm）])
  content((0, 31.5 * sy + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[エネルギー（MeV）])
  for x in (20, 40, 60) {
    line((x * sx, -0.05), (x * sx, 0.05), stroke: st)
    content((x * sx, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[#x])
  }
  for v in (10, 20, 30) {
    line((-0.05, v * sy), (0.05, v * sy), stroke: st)
    content((-0.1, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[#v])
  }
  line((ru * sx, 0), (ru * sx, ku / ru * sy), stroke: 1.2pt + c.blue)
  curve(t => (t * sx, ku / t * sy), ru, 70, stroke: 1.2pt + c.orange)
  curve(t => (t * sx, kp / t * sy), rp, 70, stroke: (paint: c.orange, thickness: 0.8pt, dash: "dashed"))
  for (r, b, e) in ((ru, bu, eu), (rp, bp, ep)) {
    line((0, e * sy), (r * sx, e * sy), stroke: 1.1pt + c.ink)
    line((r * sx, e * sy), (b * sx, e * sy), stroke: (paint: c.ink, thickness: 0.8pt, dash: "dashed"))
    line((b * sx, e * sy), (70 * sx, e * sy), stroke: 0.8pt + c.ink, mark: (end: "stealth", fill: c.ink, scale: 0.4))
  }
  content((37 * sx, ep * sy + 0.08), anchor: "south-west", lab(size: 8.5pt)[ポロニウム212：壁は 26 fm まで])
  content((38 * sx, eu * sy - 0.08), anchor: "north", lab(size: 8.5pt)[ウラン238：壁は 61 fm まで])
  content((ru * sx + 0.15, 28.2 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[約 28 MeV])
  content((ru * sx / 2, 17 * sy), lab(size: 8pt, fill: c.blue)[核の中])
})

// ── 第5章 ─────────────────────────────────────────────
// 図5.1：左は2つに分かれるとき（電子やα粒子のエネルギーは1通り）、右は3つに分かれるとき（x²(1−x)²。Q がずっと大きいときの形）
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (w, h) = (4.6, 2.5)
  let ax(ox, t) = {
    let st = (paint: c.sub, thickness: 0.5pt)
    line((ox, 0), (ox + w + 0.45, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((ox, 0), (ox, h + 0.45), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((ox, h + 0.5), anchor: "south", lab(size: 8pt, fill: c.sub)[数])
    content((ox + w / 2 + 0.2, h + 0.55), anchor: "south", text(size: 9pt, weight: "bold", t))
  }
  ax(0, [2つに分かれる])
  line((0.97 * w, 0), (0.97 * w, h), stroke: 2.2pt + c.sub)
  content((0.97 * w - 0.12, 0.62 * h), anchor: "east", lab(size: 8.5pt, fill: c.sub)[決まった値])
  content((w / 2, -0.55), anchor: "north", lab(size: 8pt, fill: c.sub)[α粒子のエネルギー])
  let ox = 6.9
  ax(ox, [3つに分かれる])
  let g(x) = 16 * x * x * (1 - x) * (1 - x)
  let pts = range(0, 121).map(i => { let x = i / 120; (ox + x * w, g(x) * h) })
  line(..pts, close: true, fill: c.green-l, stroke: none)
  line(..pts, stroke: 1.2pt + c.green)
  for (x, n, an, dx) in ((0.25, [9], "south-east", -0.06), (0.5, [16], "south", 0), (0.75, [9], "south-west", 0.06)) {
    line((ox + x * w, 0), (ox + x * w, g(x) * h), stroke: (paint: c.green, thickness: 0.6pt, dash: "dashed"))
    circle((ox + x * w, g(x) * h), radius: 0.06, fill: c.green, stroke: none)
    content((ox + x * w + dx, g(x) * h + 0.09), anchor: an, text(size: 9pt, weight: "bold", fill: c.green, n))
  }
  for (x, t) in ((0.25, [$1\/4$]), (0.5, [$1\/2$]), (0.75, [$3\/4$]), (1, [全部])) {
    line((ox + x * w, -0.05), (ox + x * w, 0.05), stroke: 0.5pt + c.sub)
    content((ox + x * w, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  content((ox + w / 2, -0.55), anchor: "north", lab(size: 8pt, fill: c.sub)[電子がもらう分け前])
})

// 図5.2：上は、1 MeV の光の波（波長 1240 fm）と直径 10 fm の原子核を、同じ縮尺で。
// 下は、角運動量ごとの平均の待ち時間（ワイスコップの見積もり、電気的な放射 E1〜E4、質量数 137、0.662 MeV。縦は対数）と、バリウム137 の実際の値 221 秒
#let wait52 = ((1, 1.3e-15, [$10^(-15)$ 秒]), (2, 1.53e-10, [$10^(-10)$ 秒]), (3, 2.81e-5, [10万分の3秒]), (4, 7.46, [7秒]))
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // 波：1波長 = 8.68 cm（1 cm = 143 fm）、原子核の直径 10 fm = 0.07 cm
  let s = 8.68 / 1240
  let y0 = 4.65
  curve(t => (0.9 + t, y0 + 0.5 * calc.sin(t / 8.68 * 360deg)), 0, 10.6, n: 160, stroke: 1.2pt + c.red)
  circle((0.9 + 5.4, y0), radius: 5 * s, fill: c.ink, stroke: none)
  line((0.9 + 5.65, y0 + 0.75), (0.9 + 5.43, y0 + 0.08), stroke: 0.4pt + c.sub)
  content((0.9 + 5.7, y0 + 0.72), anchor: "south", lab(size: 8.5pt)[原子核（直径 10 fm）])
  line((0.9, y0 - 0.75), (0.9 + 8.68, y0 - 0.75), stroke: 0.8pt + c.red, mark: (start: "stealth", end: "stealth", fill: c.red, scale: 0.4))
  content((0.9 + 4.34, y0 - 0.81), anchor: "north", lab(size: 8.5pt, fill: c.red)[1 MeV の光の波長 1240 fm])
  // 棒：log10（秒）。−16 から 4
  let X(v) = 2.7 + (v + 16) * 0.42
  let st = (paint: c.sub, thickness: 0.5pt)
  line((X(-16), 0), (X(4) + 0.4, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  for (v, t) in ((-15, [$10^(-15)$]), (-10, [$10^(-10)$]), (-5, [$10^(-5)$]), (0, [1])) {
    line((X(v), -0.05), (X(v), 0.05), stroke: st)
    line((X(v), 0.05), (X(v), 2.85), stroke: 0.4pt + c.line)
    content((X(v), -0.1), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  content((X(4) + 0.45, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[平均の\ 待ち時間（秒）])
  for (L, t, name) in wait52 {
    let y = 2.6 - (L - 1) * 0.52
    rect((X(-16), y - 0.17), (X(calc.log(t)), y + 0.17), fill: c.red.lighten(60%), stroke: 0.6pt + c.red)
    content((X(-16) - 0.12, y), anchor: "east", lab(size: 8.5pt)[角運動量 #L])
    content((X(calc.log(t)) + 0.1, y), anchor: "west", box(fill: white, inset: 1pt, lab(size: 8pt, fill: c.red, name)))
  }
  let yb = 2.6 - 4 * 0.52
  circle((X(calc.log(221)), yb), radius: 0.08, fill: c.ink, stroke: none)
  content((X(calc.log(221)) - 0.15, yb), anchor: "east", box(fill: white, inset: 1pt, lab(size: 8.5pt)[バリウム137（磁石の揺れ、実際の値）221秒]))
  content((X(-16) - 0.12, yb), anchor: "east", lab(size: 8.5pt)[角運動量 4])
})

// ── 第6章 ─────────────────────────────────────────────
// 図6.1：図2.1 の丘に、割る・くっつける向きを重ねる
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.040, 0.42)
  hill-base(sx, sy)
  content((60 * sx, 8.79 * sy + 0.12), anchor: "south", lab(size: 8pt)[頂上は鉄の付近])
  content((240 * sx, 7.57 * sy + 0.14), anchor: "south", lab(size: 8pt)[ウラン])
  arr((8 * sx, 4.6 * sy), (43 * sx, 7.4 * sy), color: c.blue, w: 2pt, s: 0.8)
  content((29 * sx, 5.5 * sy), anchor: "north-west", text(size: 9pt, weight: "bold", fill: c.blue)[くっつける（核融合）])
  arr((236 * sx, 6.75 * sy), (122 * sx, 7.6 * sy), color: c.orange, w: 2pt, s: 0.8)
  content((180 * sx, 6.8 * sy), anchor: "north", text(size: 9pt, weight: "bold", fill: c.orange)[割る（核分裂）])
})

// 図6.3：太陽の中心（k_B T = 1.29 keV）での、陽子どうしの反応。e^(−E/kT)、e^(−√(493/E))、その積。縦はそれぞれ見やすい大きさにそろえた
#let kt62 = 1.29
#let eg62 = 493.0
#let fig63 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, h) = (0.62, 2.9)
  let st = (paint: c.sub, thickness: 0.5pt)
  let boltz(e) = calc.exp(-e / kt62)
  let tun(e) = calc.exp(-calc.sqrt(eg62 / e))
  let es = range(1, 321).map(i => 16.0 * i / 320)
  let pr = es.map(e => (e * sx, boltz(e) * tun(e) / 1.11e-6 * h * 0.8))
  line((0, 0), ..pr, (16 * sx, 0), close: true, fill: c.gray-l, stroke: none)
  line((0, 0), (16.6 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, h + 0.3), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((16.6 * sx + 0.08, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[エネルギー（keV）])
  for x in (1.3, 5.9, 10, 15) {
    line((x * sx, -0.05), (x * sx, 0.05), stroke: st)
    content((x * sx, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[#x])
  }
  line((0, h), ..es.map(e => (e * sx, boltz(e) * h)), stroke: 1.1pt + c.blue)
  line((0, 0), ..es.filter(e => tun(e) * 900 <= 1.05).map(e => (e * sx, tun(e) * 900 * h)), stroke: 1.1pt + c.orange)
  line((0, 0), ..pr, stroke: 1.4pt + c.ink)
  line((5.9 * sx, 0), (5.9 * sx, h * 0.8), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  content((1.05, h - 0.1), anchor: "west", lab(size: 8.5pt, fill: c.blue)[そのエネルギーの組の割合])
  content((10.9 * sx, h * 0.98), anchor: "west", lab(size: 8.5pt, fill: c.orange)[壁を抜ける割合])
  content((9.5 * sx, h * 0.45), anchor: "west", lab(size: 8.5pt)[かけ算の山（ガモフの窓）])
})

// 図6.2　変形に伴うエネルギーの模式図。高さだけを比較する。
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let y(t) = 1.55 * calc.pow(calc.sin(t * 90deg), 2) - 0.47 * calc.pow(calc.max(t - 1, 0), 2)
  arr((-0.38, -0.62), (-0.38, 2.06), color: c.sub, s: 0.4)
  arr((-0.38, -0.62), (8.4, -0.62), color: c.sub, s: 0.4)
  content((-0.54, 1.8), anchor: "east", lab()[エネルギー])
  content((8.56, -0.62), anchor: "west", lab()[核の変形])
  line((0, 0), (6.24, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  curve(t => (4 * t, y(t)), 0, 1.92, stroke: 1.25pt + c.blue)
  for t in (0, 1) { circle((4 * t, y(t)), radius: 0.09, fill: if t == 0 { c.blue } else { c.orange }, stroke: none) }
  content((0.39, 0.67), lab(fill: c.blue)[初め])
  content((4, 1.94), lab(fill: c.orange)[障壁])
  line((4.15, 1.55), (6.24, 1.55), stroke: (paint: c.orange, thickness: 0.6pt, dash: "dashed"))
  line((6.24, 0), (6.24, 1.55), stroke: 0.9pt + c.orange, mark: (start: "stealth", end: "stealth", fill: c.orange, scale: 0.42))
  content((6.48, 0.88), anchor: "west", lab(fill: c.orange)[約 6 MeV])
  content((8.16, 0.12), anchor: "west", lab()[分裂へ])
})
