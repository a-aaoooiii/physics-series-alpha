// 読み物第5巻の図（CeTZ）
// 曲線はすべて式から描く。式と、図に書いた数は checks/check_r05.py で確かめる。
// 色の意味（この巻の中で変えない）：位置・形・タイル＝青、速度＝赤、運動量＝橙、力＝緑、重心＝紫、角運動量＝黒の太い矢印。
// 章のファイルからは、使う図の名前だけを import する（companion.typ の部品を上書きしないように）。

#import "@preview/cetz:0.5.3"
#import "/template/common/physics.typ": c
#import "/template/common/figs.typ": arr, curve, lab, xy-axes, fplot

// 重心の印（丸に十字。本編第5巻の図8.2・図10.1と同じ形）
#let gmark(p, r: 0.11) = {
  import cetz.draw: *
  circle(p, radius: r, fill: white, stroke: (paint: c.purple, thickness: 0.9pt))
  line((p.at(0) - r, p.at(1)), (p.at(0) + r, p.at(1)), stroke: (paint: c.purple, thickness: 0.7pt))
  line((p.at(0), p.at(1) - r), (p.at(0), p.at(1) + r), stroke: (paint: c.purple, thickness: 0.7pt))
}

// ── 見取り図（はじめに図0.1、おわりに図0.2）─────────────────
// route: true のとき、この巻でたどった道を、章の番号つきの太い線で重ねる
#let map-draw(route: false) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.8pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  let y1 = -1.5
  let y2 = -3.2
  let y3 = -4.8
  let (xa, xb, xc) = (0, 4.9, 10.0)
  let A = ((xa + xb) / 2, 0)
  let h1 = 0.36
  let h2 = 0.55
  let node(p, w, h, body, col, fc) = {
    rect((p.at(0) - w, p.at(1) - h), (p.at(0) + w, p.at(1) + h), radius: 0.12, fill: fc, stroke: (paint: col, thickness: 1pt))
    content(p, { set par(leading: 0.5em); align(center, text(size: 9.5pt, weight: "bold", fill: col, body)) })
  }
  // 矢印の道すじ（始まり、終わり）
  let ways = (
    a: ((A.at(0) - 0.6, -h1), (xa + 0.35, y1 + h1)),
    b: ((A.at(0) + 0.6, -h1), (xb - 0.35, y1 + h1)),
    d: ((xa, y1 - h1), (xa, y2 + h2)),
    e: ((xb, y1 - h1), (xb, y2 + h2)),
    f: ((xc, y1 - h1), (xc, y2 + h2)),
    g: ((xa + 0.5, y2 - h2), (xb - 2.0, y3 + h1)),
    h: ((xb, y2 - h2), (xb, y3 + h1)),
    i: ((xc - 0.5, y2 - h2), (xb + 2.0, y3 + h1)),
  )
  if route {
    for (k, w) in ways {
      line(..w, stroke: (paint: c.purple.transparentize(45%), thickness: 5pt, cap: "round"))
    }
  }
  node(A, 1.15, h1, [運動方程式], c.ink, c.gray-l)
  node((xa, y1), 1.25, h1, [運動量と力積], c.orange, c.orange-l)
  node((xb, y1), 1.55, h1, [角運動量とトルク], c.orange, c.orange-l)
  node((xc, y1), 0.95, h1, [重積分], c.blue, c.blue-l)
  node((xa, y2), 1.25, h2, [運動量保存則\ 重心の動き], c.green, c.green-l)
  node((xb, y2), 1.4, h2, [角運動量保存則\ 面積速度], c.green, c.green-l)
  node((xc, y2), 1.4, h2, [重心と\ 慣性モーメント], c.blue, c.blue-l)
  node((xb, y3), 2.6, h1, [重心の動き＋重心から見た動き], c.purple, c.purple-l)
  for (k, w) in ways {
    line(..w, stroke: st, mark: mk)
  }
  let t(p, anchor, body) = content(p, anchor: anchor, lab(size: 8.5pt, body))
  t((0.85, -0.72), "east", [時間で足す])
  t((4.05, -0.72), "west", [位置との外積をとる])
  t((xa + 0.15, (y1 + y2) / 2 + 0.1), "west", [内力は打ち消し合う])
  t((xb + 0.15, (y1 + y2) / 2 + 0.1), "west", [トルクが0なら])
  t((xc + 0.15, (y1 + y2) / 2 + 0.1), "west", [質量を足す])
  t((xb + 0.15, (y2 + y3) / 2 - 0.1), "west", [重心から見る])
  if route {
    let tag(p, n) = {
      circle(p, radius: 0.2, fill: c.purple, stroke: none)
      content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
    }
    tag((0.95, -1.03), 1)
    tag((-0.32, (y1 + y2) / 2 + 0.1), 2)
    tag((xb - 0.32, (y1 + y2) / 2 + 0.1), 3)
    tag((xc - 1.27, y1), 4)
    tag((xc - 0.32, (y1 + y2) / 2 + 0.1), 5)
    tag((xb - 0.32, (y2 + y3) / 2 - 0.1), 6)
  }
})
#let figmap = map-draw(route: false)
#let figmap2 = map-draw(route: true)

// ── 第1章 ─────────────────────────────────────────────
// 図1.1：ボールがバットから受ける力（横軸 ms、縦軸 kN）。形の違う2つの山と、平均の力の長方形。面積はどれも 10.5 N·s
#let F11a(t) = if t < 0 or t > 1 { 0 } else { 21 * calc.pow(calc.sin(180deg * t), 2) }
#let F11b(t) = if t < 0 or t > 1 { 0 } else { 210 * t * calc.pow(1 - t, 3) }
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (5.6, 0.13)
  line(..range(61).map(i => (i / 60 * sx, F11a(i / 60) * sy)), close: true, fill: c.green-l, stroke: none)
  xy-axes(x0: 0, x1: 1.22, y0: 0, y1: 23, sx: sx, sy: sy, xt: (), yt: (), xl: [時刻], yl: [力の大きさ])
  fplot(F11b, 0, 1, sx: sx, sy: sy, n: 100, stroke: (paint: c.green, thickness: 1pt, dash: "dotted"))
  fplot(F11a, 0, 1, sx: sx, sy: sy, n: 100, stroke: (paint: c.green, thickness: 1.4pt))
  rect((0, 0), (1 * sx, 10.5 * sy), fill: none, stroke: (paint: c.ink, thickness: 0.9pt, dash: "dashed"))
  content((1 * sx + 0.1, 10.5 * sy), anchor: "west", lab(size: 8.5pt)[平均の力約10000 N])
  content((0.47 * sx, 2.0 * sy), lab(size: 8.5pt, fill: c.green)[面積 = 力積 10.5 N·s])
  // 触れている時間
  line((0, -0.3), (1 * sx, -0.3), stroke: (paint: c.ink, thickness: 0.7pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.4))
  content((0.5 * sx, -0.4), anchor: "north", lab(size: 8.5pt)[触れている時間 1.0 ms])
})

// 図1.2：氷の上で押し合う2人。左：押し合っているとき（力）。右：離れたあと（速度。1 m/s を 0.9 cm）
#let person(x, s, name, arm: true) = {
  import cetz.draw: *
  let st = (paint: c.ink, thickness: 1.1pt)
  line((x, 1.5), (x, 0.72), stroke: st)
  line((x, 0.72), (x - 0.26, 0.02), stroke: st)
  line((x, 0.72), (x + 0.26, 0.02), stroke: st)
  line((x, 1.3), (x + s * if arm { 0.72 } else { 0.4 }, if arm { 1.25 } else { 0.95 }), stroke: st)
  circle((x, 1.72), radius: 0.21, fill: c.gray-l, stroke: st)
  content((x, 1.72), lab(size: 8pt)[#name])
}
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // 左：押し合う
  line((-0.4, 0), (4.8, 0), stroke: (paint: c.sub, thickness: 1pt))
  person(1.45, 1, [A])
  person(2.95, -1, [B])
  arr((2.17, 0.95), (1.1, 0.95), color: c.green, w: 1.4pt)
  arr((2.23, 0.95), (3.3, 0.95), color: c.green, w: 1.4pt)
  content((1.02, 0.95), anchor: "east", lab(size: 8pt, fill: c.green)[A が受ける力])
  content((3.38, 0.95), anchor: "west", lab(size: 8pt, fill: c.green)[B が受ける力])
  content((1.45, -0.12), anchor: "north", lab(size: 8pt)[70 kg])
  content((2.95, -0.12), anchor: "north", lab(size: 8pt)[50 kg])
  content((2.2, -0.55), anchor: "north", lab(size: 8.5pt)[押し合っているとき])
  // 右：離れたあと。位置の変化は速度に比例（A は 1.0、B は 1.4）
  let o = 9.2
  let k = 0.9
  line((o - 2.7, 0), (o + 2.9, 0), stroke: (paint: c.sub, thickness: 1pt))
  person(o - 0.75 - 0.5 * 1.0, 1, [A], arm: false)
  person(o + 0.75 + 0.5 * 1.4, -1, [B], arm: false)
  let (pa, pb) = (o - 1.25, o + 1.45)
  arr((pa - 0.15, 2.2), (pa - 0.15 - k * 1.0, 2.2), color: c.red, w: 1.4pt)
  arr((pb + 0.1, 2.2), (pb + 0.1 + k * 1.4, 2.2), color: c.red, w: 1.4pt)
  content((pa - 0.6, 2.3), anchor: "south", lab(size: 8pt, fill: c.red)[1.0 m/s])
  content((pb + 0.73, 2.3), anchor: "south", lab(size: 8pt, fill: c.red)[1.4 m/s])
  content((pa, -0.12), anchor: "north", lab(size: 8pt)[70 kg])
  content((pb, -0.12), anchor: "north", lab(size: 8pt)[50 kg])
  content((o + 0.1, -0.55), anchor: "north", lab(size: 8.5pt)[離れたあと])
})

// 図1.3：2.0 kg の台車（3.0 m/s）が、止まっている 1.0 kg の台車にぶつかる。弾み方の違う3通り（速度 1 m/s を 0.5 cm）
#let rows13 = (
  // 反発係数, あとの速度1, あとの速度2, 運動エネルギー
  ([1], 1.0, 4.0, [9.0 J]),
  ([0.50], 1.5, 3.0, [6.75 J]),
  ([0], 2.0, 2.0, [6.0 J]),
)
#let fig13 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let k = 0.5
  let xr = 6.4
  let cart(x, y, w, body) = {
    rect((x - w, y + 0.09), (x + w, y + 0.55), fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.7pt), radius: 1.5pt)
    for s in (-0.55, 0.55) { circle((x + s * w, y + 0.06), radius: 0.06, fill: c.ink, stroke: none) }
    content((x, y + 0.32), lab(size: 8pt)[#body])
  }
  let rail(y) = line((-0.2, y), (xr, y), stroke: (paint: c.sub, thickness: 0.8pt))
  let vel(x, y, v) = {
    if v == 0 { content((x, y + 0.85), lab(size: 8pt, fill: c.red)[静止]) } else {
      arr((x - k * v / 2, y + 0.72), (x + k * v / 2, y + 0.72), color: c.red, w: 1.3pt)
      content((x, y + 0.78), anchor: "south", lab(size: 8pt, fill: c.red)[#{ let s = str(v); if s.contains(".") { s } else { s + ".0" } } m/s])
    }
  }
  // 右の列の見出し
  let (c1, c2, c3) = (7.45, 9.35, 11.5)
  let yh = 0.95
  content((c1, yh), lab(size: 8.5pt)[反発係数])
  content((c2, yh), { set par(leading: 0.4em); align(center, lab(size: 8.5pt)[離れる\ 速さ]) })
  content((c3, yh), { set par(leading: 0.4em); align(center, lab(size: 8.5pt)[運動エネルギー\ の和]) })
  // 前
  rail(0)
  cart(1.0, 0, 0.62, [2.0 kg])
  cart(4.2, 0, 0.45, [1.0 kg])
  vel(1.0, 0, 3.0)
  vel(4.2, 0, 0)
  content((-0.35, 0.3), anchor: "east", lab(size: 8.5pt)[前])
  content((c3, 0.25), lab(size: 8.5pt)[9.0 J])
  content((c1 + 0.95, 0.25), lab(size: 8.5pt)[（近づく速さ 3.0 m/s）])
  line((-1.0, -0.28), (12.6, -0.28), stroke: (paint: c.line, thickness: 0.7pt))
  // あと
  for (i, r) in rows13.enumerate() {
    let y = -1.6 - 1.35 * i
    rail(y)
    let (e, v1, v2, kk) = r
    // くっつくときは並べ、離れるほど間をあける（間は離れる速さに比例）
    let x1 = 2.0
    let x2 = x1 + 0.62 + 0.45 + 0.5 * (v2 - v1)
    cart(x1, y, 0.62, [2.0 kg])
    cart(x2, y, 0.45, [1.0 kg])
    if v1 == v2 {
      arr(((x1 + x2) / 2 - k * v1 / 2, y + 0.72), ((x1 + x2) / 2 + k * v1 / 2, y + 0.72), color: c.red, w: 1.3pt)
      content(((x1 + x2) / 2, y + 0.78), anchor: "south", lab(size: 8pt, fill: c.red)[2.0 m/s])
    } else {
      vel(x1, y, v1)
      vel(x2, y, v2)
    }
    content((-0.35, y + 0.3), anchor: "east", lab(size: 8.5pt)[あと])
    content((c1, y + 0.35), lab(size: 8.5pt)[#e])
    content((c2, y + 0.35), lab(size: 8.5pt)[#{ ("3.0", "1.5", "0").at(i) } m/s])
    content((c3, y + 0.35), lab(size: 8.5pt)[#kk])
  }
})

// ── 第2章 ─────────────────────────────────────────────
// 図2.1：5つの質点。内力は2本1組で逆向き、外力は3本。右：足すと外力の和だけが残る
#let P21 = ((0.6, 2.1), (2.3, 2.75), (3.6, 1.7), (2.6, 0.4), (0.9, 0.5))
#let pairs21 = ((0, 1), (0, 4), (1, 2), (2, 3), (3, 4), (1, 3))
#let ext21 = ((0, (-0.45, 0.5)), (2, (0.95, 0.15)), (3, (0.5, -0.75)))
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for (i, j) in pairs21 {
    let (p, q) = (P21.at(i), P21.at(j))
    let d = calc.sqrt(calc.pow(q.at(0) - p.at(0), 2) + calc.pow(q.at(1) - p.at(1), 2))
    let u = ((q.at(0) - p.at(0)) / d, (q.at(1) - p.at(1)) / d)
    line(p, q, stroke: (paint: c.line, thickness: 0.5pt, dash: "dotted"))
    let (a, b) = (0.13, 0.62)
    arr((p.at(0) + a * u.at(0), p.at(1) + a * u.at(1)), (p.at(0) + b * u.at(0), p.at(1) + b * u.at(1)), color: c.sub, w: 0.9pt, s: 0.42)
    arr((q.at(0) - a * u.at(0), q.at(1) - a * u.at(1)), (q.at(0) - b * u.at(0), q.at(1) - b * u.at(1)), color: c.sub, w: 0.9pt, s: 0.42)
  }
  for (i, f) in ext21 {
    let p = P21.at(i)
    arr(p, (p.at(0) + f.at(0), p.at(1) + f.at(1)), color: c.green, w: 1.5pt)
  }
  for p in P21 { circle(p, radius: 0.1, fill: c.ink, stroke: none) }
  content((4.65, 1.9), anchor: "west", lab(size: 8.5pt, fill: c.green)[外力])
  content((1.62, 1.42), lab(size: 8.5pt, fill: c.sub)[内力])
  // 足す
  arr((5.5, 1.2), (6.9, 1.2), color: c.ink, w: 0.9pt)
  content((6.2, 1.3), anchor: "south", lab(size: 8.5pt)[全部足す])
  // 右：重心に外力の和
  let n = P21.len()
  let G = (7.0 + P21.map(p => p.at(0)).sum() / n, P21.map(p => p.at(1)).sum() / n)
  let S = (ext21.map(e => e.at(1).at(0)).sum(), ext21.map(e => e.at(1).at(1)).sum())
  for p in P21 { circle((7.0 + p.at(0), p.at(1)), radius: 0.1, fill: c.line, stroke: none) }
  arr(G, (G.at(0) + S.at(0), G.at(1) + S.at(1)), color: c.green, w: 1.7pt)
  gmark(G)
  content((G.at(0) - 0.18, G.at(1) + 0.05), anchor: "east", lab(size: 8.5pt, fill: c.purple)[重心])
  content((G.at(0) + S.at(0) + 0.1, G.at(1) + S.at(1)), anchor: "west", lab(size: 8.5pt, fill: c.green)[外力の和])
})

// 図2.2：最高点（50 m 先、高さ 25 m）で同じ質量の2つに割れた花火の玉（本編図3.1と同じ数値）
#let Z22(x) = 25 - 25 * calc.pow((x - 50) / 50, 2)
#let Z22b(x) = 25 - 25 * calc.pow((x - 50) / 100, 2)
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.056, 0.082)
  line((-0.3, 0), (162 * sx, 0), stroke: (paint: c.sub, thickness: 0.8pt))
  fplot(Z22, 0, 50, sx: sx, sy: sy, stroke: (paint: c.ink, thickness: 1.3pt))
  fplot(Z22, 50, 100, sx: sx, sy: sy, stroke: (paint: c.purple, thickness: 1.5pt, dash: "dashed"))
  fplot(Z22b, 50, 150, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.2pt))
  line((50 * sx, 25 * sy), (50 * sx, 0.1), stroke: (paint: c.blue, thickness: 1.2pt))
  // 同じ時刻（割れてから落ちるまでの時間の 0.7 倍）の、2つのかけらと重心
  let u = 0.7
  let zz = 25 * (1 - u * u) * sy
  line((50 * sx, zz), ((50 + 100 * u) * sx, zz), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  for x in (50, 50 + 100 * u) { circle((x * sx, zz), radius: 0.1, fill: c.blue, stroke: none) }
  gmark(((50 + 50 * u) * sx, zz))
  for (x, s) in ((50, 0), (100, 0), (150, 0)) {
    line((x * sx, -0.06), (x * sx, 0.06), stroke: (paint: c.sub, thickness: 0.6pt))
  }
  circle((50 * sx, 25 * sy), radius: 0.08, fill: c.ink, stroke: none)
  content((50 * sx, 25 * sy + 0.14), anchor: "south", lab(size: 8.5pt)[ここで割れる])
  content((50 * sx, -0.14), anchor: "north", { set par(leading: 0.5em); align(center, lab(size: 8pt, fill: c.blue)[かけら1\ 50 m]) })
  content((100 * sx, -0.14), anchor: "north", { set par(leading: 0.5em); align(center, lab(size: 8pt, fill: c.purple)[重心\ 100 m]) })
  content((150 * sx, -0.14), anchor: "north", { set par(leading: 0.5em); align(center, lab(size: 8pt, fill: c.blue)[かけら2\ 150 m]) })
  content((0, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[打ち上げ])
})

// ── 第3章 ─────────────────────────────────────────────
// 図3.1：点 O のまわりの角運動量（本編図4.2と同じ形）
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let P3(x, y, z) = (x + 0.5 * y, z + 0.38 * y)
  let O = P3(0, 0, 0)
  line(P3(-0.4, -0.4, 0), P3(4.4, -0.4, 0), P3(4.4, 2.8, 0), P3(-0.4, 2.8, 0), close: true, fill: c.gray-l, stroke: (paint: c.line, thickness: 0.5pt))
  let Pt = P3(2.6, 0.5, 0)
  let Q = P3(2.6, 2.4, 0)
  // r と p がつくる平行四辺形
  line(O, Pt, Q, (Q.at(0) - Pt.at(0), Q.at(1) - Pt.at(1)), close: true, fill: c.line.transparentize(45%), stroke: none)
  arr(O, Pt, color: c.blue, w: 1.4pt)
  arr(Pt, Q, color: c.orange, w: 1.4pt)
  arr(O, P3(0, 0, 2.3), color: c.ink, w: 2pt, s: 0.65)
  circle(O, radius: 0.06, fill: c.ink, stroke: none)
  circle(Pt, radius: 0.09, fill: c.ink, stroke: none)
  content((O.at(0) - 0.12, O.at(1)), anchor: "east", lab(size: 8.5pt)[O])
  content(((O.at(0) + Pt.at(0)) / 2 + 0.1, (O.at(1) + Pt.at(1)) / 2 - 0.12), anchor: "north-west", lab(size: 8.5pt, fill: c.blue)[位置 $bold(r)$])
  content(((Pt.at(0) + Q.at(0)) / 2 + 0.22, (Pt.at(1) + Q.at(1)) / 2 - 0.1), anchor: "west", lab(size: 8.5pt, fill: c.orange)[運動量 $bold(p)$])
  content((0.14, 2.2), anchor: "west", lab(size: 8.5pt)[角運動量 $bold(L) = bold(r) times bold(p)$])
})

// 図3.2：上から見た2つのおもり（1 m を 1.9 cm）。半径 0.80 m・角速度 2.0 rad/s と、0.40 m・8.0 rad/s。
// 扇形は、同じ 0.20 s のあいだに回る角（0.40 rad と 1.6 rad）。速度の矢印は 1 m/s を 0.45 cm
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sc = 1.9
  let panel(ox, r, om, vtxt, ttl) = {
    let R = r * sc
    let dphi = om * 0.20 * 1rad
    let pts = range(25).map(i => (ox + R * calc.cos(dphi * i / 24), R * calc.sin(dphi * i / 24)))
    line((ox, 0), ..pts, close: true, fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.8pt))
    circle((ox, 0), radius: R, stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"))
    line((ox - R, 0), (ox, 0), stroke: (paint: c.ink, thickness: 0.8pt))
    circle((ox, 0), radius: 0.06, fill: c.ink, stroke: none)
    let v = r * om * 0.45
    for s in (1, -1) {
      arr((ox + s * R, 0), (ox + s * R, s * v), color: c.red, w: 1.3pt)
      circle((ox + s * R, 0), radius: 0.12, fill: c.ink, stroke: none)
    }
    content((ox + R + 0.17, v * 0.72), anchor: "west", lab(size: 8pt, fill: c.red)[#vtxt])
    content((ox, -1.65), anchor: "north", { set par(leading: 0.5em); align(center, lab(size: 8.5pt, ttl)) })
  }
  panel(0, 0.80, 2.0, [1.6 m/s], [腕を広げたとき（0.80 m）\ 1秒に 2.0 rad])
  panel(6.6, 0.40, 8.0, [3.2 m/s], [腕を縮めたとき（0.40 m）\ 1秒に 8.0 rad])
  arr((2.95, 0), (4.3, 0), color: c.ink, w: 0.9pt)
  content((3.6, 0.1), anchor: "south", lab(size: 8.5pt)[縮める])
})

// 図3.3：太陽のまわりの道すじと、同じ時間に掃く2つの扇形（本編図5.2 と同じ曲線。a = 2.6、離心率 0.6）
#let S33a = ((0.688, -1.045), (0.785, -0.899), (0.870, -0.739), (0.942, -0.567), (0.995, -0.384), (1.029, -0.194), (1.040, 0.000), (1.029, 0.194), (0.995, 0.384), (0.942, 0.567), (0.870, 0.739), (0.785, 0.899), (0.688, 1.045))
#let S33b = ((-4.134, 0.292), (-4.142, 0.243), (-4.149, 0.195), (-4.154, 0.146), (-4.157, 0.097), (-4.159, 0.049), (-4.160, 0.000), (-4.159, -0.049), (-4.157, -0.097), (-4.154, -0.146), (-4.149, -0.195), (-4.142, -0.243), (-4.134, -0.292))
#let fig33 = cetz.canvas(length: 0.92cm, {
  import cetz.draw: *
  line((0, 0), ..S33a, close: true, fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.8pt))
  line((0, 0), ..S33b, close: true, fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.8pt))
  circle((-1.56, 0), radius: (2.6, 2.08), stroke: (paint: c.ink, thickness: 0.9pt))
  arr((1.04, 0), (1.04, 1.2), color: c.red, w: 1.4pt)
  arr((-4.16, 0), (-4.16, -0.3), color: c.red, w: 1.4pt, s: 0.42)
  circle((0, 0), radius: 0.15, fill: c.ink, stroke: none)
  content((-0.32, 0.2), anchor: "south", lab(size: 8.5pt)[太陽])
  content((1.16, 0.9), anchor: "west", lab(size: 8.5pt, fill: c.red)[近いところでは速い])
  content((-4.38, -0.15), anchor: "east", lab(size: 8.5pt, fill: c.red)[遠いところでは\ ゆっくり])
  content((0.62, 0), lab(size: 8.5pt, fill: c.blue)[$A$])
  content((-2.5, 0.36), anchor: "south", lab(size: 8.5pt, fill: c.blue)[$A$（同じ面積）])
})

// ── 第4章 ─────────────────────────────────────────────
// 図4.2：同じ円板（半径 1.6）を、四角いタイル（1辺 0.4）と、中心からの距離と角（0.4 ごと、22.5° ごと）で分ける
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.6
  let a = 0.4
  // 左：四角いタイル。円に全部入るもの（青）と、縁で切れるもの（灰）
  for i in range(-4, 4) {
    for j in range(-4, 4) {
      let cs = ((i, j), (i + 1, j), (i, j + 1), (i + 1, j + 1)).map(p => calc.sqrt(p.at(0) * p.at(0) + p.at(1) * p.at(1)) * a)
      if calc.max(..cs) <= R + 1e-6 {
        rect((i * a, j * a), ((i + 1) * a, (j + 1) * a), fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.5pt))
      } else if calc.min(..cs) < R - 1e-6 {
        rect((i * a, j * a), ((i + 1) * a, (j + 1) * a), fill: c.line, stroke: (paint: c.sub, thickness: 0.5pt))
      }
    }
  }
  circle((0, 0), radius: R, stroke: (paint: c.ink, thickness: 1.1pt))
  content((0, -1.8), anchor: "north", lab(size: 8.5pt)[四角いタイル：縁で半端になる（灰色）])
  // 右：距離と角
  let ox = 7.0
  let pt(r, t) = (ox + r * calc.cos(t), r * calc.sin(t))
  circle((ox, 0), radius: R, fill: c.blue-l, stroke: none)
  let (r1, r2, t1, t2) = (0.8, 1.2, 22.5deg, 45deg)
  let N = 12
  line(..range(N + 1).map(i => pt(r1, t1 + (t2 - t1) * i / N)), ..range(N + 1).map(i => pt(r2, t2 - (t2 - t1) * i / N)), close: true, fill: c.blue.transparentize(45%), stroke: none)
  for k in range(1, 4) { circle((ox, 0), radius: a * k, stroke: (paint: c.blue, thickness: 0.5pt)) }
  for k in range(16) { line((ox, 0), pt(R, 22.5deg * k), stroke: (paint: c.blue, thickness: 0.5pt)) }
  circle((ox, 0), radius: R, stroke: (paint: c.ink, thickness: 1.1pt))
  // 1枚のタイルの2辺
  line(pt(r1, t1), pt(r2, t1), stroke: (paint: c.ink, thickness: 1.6pt))
  line(..range(N + 1).map(i => pt(r1, t1 + (t2 - t1) * i / N)), stroke: (paint: c.ink, thickness: 1.6pt))
  let m1 = pt(1.0, t1)
  let m2 = pt(r1, 33deg)
  line(m1, (ox + 2.0, 0.25), stroke: (paint: c.ink, thickness: 0.5pt))
  content((ox + 2.05, 0.25), anchor: "west", lab(size: 8.5pt)[$Delta r$])
  line(m2, (ox + 1.75, 1.45), stroke: (paint: c.ink, thickness: 0.5pt))
  content((ox + 1.8, 1.5), anchor: "west", lab(size: 8.5pt)[$r Delta phi$])
  content((ox, -1.8), anchor: "north", lab(size: 8.5pt)[距離と角：縁までぴったり])
})

// 図4.3：左：経線と緯線（15° ごと）で分けた球面。θ が 75°〜90° と 15°〜30° の、同じ角の幅のタイル。右：小さな箱の3辺
#let fig43 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.95
  let tilt = 28deg
  // 球面の点（θ は北極から、φ は手前から右へ）を、斜め上（tilt）から見た図に写す。返り値の3つ目が正なら手前側
  let pj(t, p) = {
    let (x, y, z) = (calc.sin(t) * calc.cos(p), calc.sin(t) * calc.sin(p), calc.cos(t))
    (R * y, R * (z * calc.cos(tilt) - x * calc.sin(tilt)), x * calc.cos(tilt) + z * calc.sin(tilt))
  }
  let vis(g, n: 72) = {
    // 見えている側だけを、続いた線ごとに描く
    let run = ()
    for i in range(n + 1) {
      let q = g(i / n)
      if q.at(2) >= -0.001 { run.push((q.at(0), q.at(1))) } else {
        if run.len() > 1 { line(..run, stroke: (paint: c.sub, thickness: 0.4pt)) }
        run = ()
      }
    }
    if run.len() > 1 { line(..run, stroke: (paint: c.sub, thickness: 0.4pt)) }
  }
  circle((0, 0), radius: R, fill: white, stroke: (paint: c.ink, thickness: 1pt))
  let tile(t0, t1, p0, p1) = {
    let N = 10
    let g(t, p) = { let q = pj(t, p); (q.at(0), q.at(1)) }
    line(..range(N + 1).map(i => g(t0, p0 + (p1 - p0) * i / N)), ..range(N + 1).map(i => g(t0 + (t1 - t0) * i / N, p1)),
      ..range(N + 1).map(i => g(t1, p1 - (p1 - p0) * i / N)), ..range(N + 1).map(i => g(t1 - (t1 - t0) * i / N, p0)),
      close: true, fill: c.blue.transparentize(40%), stroke: (paint: c.blue, thickness: 0.8pt))
  }
  tile(75deg, 90deg, 15deg, 30deg)
  tile(15deg, 30deg, 15deg, 30deg)
  for k in range(1, 12) { vis(s => pj(15deg * k, -180deg + 360deg * s)) }
  for k in range(24) { vis(s => pj(180deg * s, 15deg * k)) }
  let np = pj(0deg, 0deg)
  circle((np.at(0), np.at(1)), radius: 0.06, fill: c.ink, stroke: none)
  line((np.at(0), np.at(1)), (np.at(0), np.at(1) + 0.55), stroke: (paint: c.ink, thickness: 0.8pt))
  content((0.1, np.at(1) + 0.5), anchor: "west", lab(size: 8.5pt)[北極])
  let ta = pj(22.5deg, 30deg)
  line((ta.at(0), ta.at(1)), (2.15, 1.45), stroke: (paint: c.blue, thickness: 0.6pt))
  content((2.2, 1.45), anchor: "west", lab(size: 8.5pt, fill: c.blue)[東西がせまい])
  let tb = pj(82.5deg, 30deg)
  line((tb.at(0), tb.at(1)), (2.15, -0.45), stroke: (paint: c.blue, thickness: 0.6pt))
  content((2.2, -0.45), anchor: "west", lab(size: 8.5pt, fill: c.blue)[東西が広い])
  // 右：小さな箱
  let (bx, by) = (6.1, -0.95)
  let (w, h) = (1.7, 1.35)
  let (dx, dy) = (0.7, 0.55)
  line((bx, by + h), (bx + dx, by + h + dy), (bx + w + dx, by + h + dy), (bx + w, by + h), close: true, fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.8pt))
  line((bx + w, by), (bx + w + dx, by + dy), (bx + w + dx, by + h + dy), (bx + w, by + h), close: true, fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.8pt))
  rect((bx, by), (bx + w, by + h), fill: c.blue.transparentize(40%), stroke: (paint: c.blue, thickness: 0.8pt))
  content((bx - 0.1, by + h / 2), anchor: "east", { set par(leading: 0.5em); align(right, lab(size: 8.5pt)[南北\ $r Delta theta$]) })
  content((bx + w / 2, by - 0.1), anchor: "north", lab(size: 8.5pt)[東西 $r sin theta Delta phi$])
  content((bx + w + dx / 2 + 0.22, by - 0.02), anchor: "west", { set par(leading: 0.5em); lab(size: 8.5pt)[中心から離れる\ 向き $Delta r$] })
})

// 図4.4：方眼の取りかえ x = u(1 + 0.25v)、y = v(1 + 0.2u) + 0.1u²。面積の倍率は 1 + 0.25v + 0.2u − 0.05u²
#let M43(u, v) = (u * (1 + 0.25 * v), v * (1 + 0.2 * u) + 0.1 * u * u)
#let fig44 = cetz.canvas(length: 0.85cm, {
  import cetz.draw: *
  let grid-st = (paint: c.sub, thickness: 0.5pt)
  let cells = ((0, 0, [1.1倍]), (2.0, 1.5, [1.6倍]))
  // 左：方眼
  for (u, v, t) in cells { rect((u, v), (u + 0.5, v + 0.5), fill: c.blue.transparentize(45%), stroke: none) }
  for i in range(7) { line((0.5 * i, 0), (0.5 * i, 2), stroke: grid-st) }
  for j in range(5) { line((0, 0.5 * j), (3, 0.5 * j), stroke: grid-st) }
  content((1.5, -0.2), anchor: "north", lab(size: 8.5pt)[方眼（どのマスも同じ大きさ）])
  arr((3.7, 1.0), (5.2, 1.0), color: c.ink, w: 0.9pt)
  content((4.45, 1.12), anchor: "south", lab(size: 8.5pt)[取りかえる])
  // 右：行き先
  let ox = 6.2
  let g(u, v) = { let q = M43(u, v); (ox + q.at(0), q.at(1)) }
  let K = 8
  for (u, v, t) in cells {
    let e = 0.5
    line(..range(K + 1).map(i => g(u + e * i / K, v)), ..range(K + 1).map(i => g(u + e, v + e * i / K)),
      ..range(K + 1).map(i => g(u + e - e * i / K, v + e)), ..range(K + 1).map(i => g(u, v + e - e * i / K)),
      close: true, fill: c.blue.transparentize(45%), stroke: none)
  }
  for i in range(7) { line(..range(21).map(k => g(0.5 * i, 2 * k / 20)), stroke: grid-st) }
  for j in range(5) { line(..range(31).map(k => g(3 * k / 30, 0.5 * j)), stroke: grid-st) }
  let p1 = g(0.25, 0.25)
  line(p1, (ox + 1.2, -0.42), stroke: (paint: c.blue, thickness: 0.6pt))
  content((ox + 1.25, -0.42), anchor: "west", lab(size: 8.5pt, fill: c.blue)[面積 1.1倍])
  let p2 = g(2.25, 1.75)
  line(p2, (ox + 1.7, 3.55), stroke: (paint: c.blue, thickness: 0.6pt))
  content((ox + 1.65, 3.6), anchor: "east", lab(size: 8.5pt, fill: c.blue)[面積 1.6倍])
})

// ── 第5章 ─────────────────────────────────────────────
// 図5.1：一様な半円板。左右の同じ高さのタイルは、横の位置が打ち消し合う。重心は高さ 4R/(3π) = 0.42R
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 2.4
  line(..range(61).map(i => (R * calc.cos(3deg * i), R * calc.sin(3deg * i))), close: true, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.9pt))
  line((0, -0.25), (0, R + 0.35), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"))
  let (tx, ty) = (1.3, 1.35)
  for s in (-1, 1) {
    rect((s * tx - 0.15, ty - 0.15), (s * tx + 0.15, ty + 0.15), fill: c.blue.transparentize(45%), stroke: (paint: c.blue, thickness: 0.8pt))
    line((0, ty), (s * (tx - 0.17), ty), stroke: (paint: c.blue, thickness: 0.7pt), mark: (start: "stealth", end: "stealth", fill: c.blue, scale: 0.35))
  }
  content((0.68, ty + 0.06), anchor: "south", lab(size: 8pt, fill: c.blue)[同じ])
  content((-0.68, ty + 0.06), anchor: "south", lab(size: 8pt, fill: c.blue)[同じ])
  let gy = 4 * R / (3 * calc.pi)
  gmark((0, gy), r: 0.13)
  content((-0.2, gy - 0.12), anchor: "north-east", lab(size: 8.5pt, fill: c.purple)[重心])
  // 高さ
  let hx = R + 0.35
  line((0.15, gy), (hx + 0.1, gy), stroke: (paint: c.purple, thickness: 0.5pt, dash: "dotted"))
  line((hx, 0), (hx, gy), stroke: (paint: c.purple, thickness: 0.8pt), mark: (start: "stealth", end: "stealth", fill: c.purple, scale: 0.4))
  content((hx + 0.12, gy / 2), anchor: "west", lab(size: 8.5pt, fill: c.purple)[半径の約 0.42 倍])
  line((0, -0.42), (R, -0.42), stroke: (paint: c.ink, thickness: 0.7pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.4))
  content((R / 2, -0.5), anchor: "north", lab(size: 8.5pt)[半径])
})

// 図5.2：同じ角速度で回る輪と円板。速度の矢印の長さは、軸からの距離に比例（縁で 1.1 cm）
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.55
  let L = 1.1
  let vel(ox, s, t) = {
    let p = (ox + s * R * calc.cos(t), s * R * calc.sin(t))
    arr(p, (p.at(0) - s * L * calc.sin(t), p.at(1) + s * L * calc.cos(t)), color: c.red, w: 1.1pt, s: 0.42)
    circle(p, radius: 0.045, fill: c.red, stroke: none)
  }
  // 輪
  circle((0, 0), radius: R, stroke: (paint: c.blue.lighten(45%), thickness: 5pt))
  circle((0, 0), radius: 0.06, fill: c.ink, stroke: none)
  for k in range(12) { vel(0, 1, 30deg * k) }
  content((0, -2.35), anchor: "north", lab(size: 8.5pt)[輪：どこも同じ速さ])
  // 円板
  let ox = 6.6
  circle((ox, 0), radius: R, fill: c.blue-l, stroke: (paint: c.blue.lighten(45%), thickness: 1pt))
  circle((ox, 0), radius: 0.06, fill: c.ink, stroke: none)
  for k in range(4) { for s in (0.25, 0.5, 0.75, 1) { vel(ox, s, 90deg * k) } }
  content((ox, -2.35), anchor: "north", lab(size: 8.5pt)[円板：軸に近いほど遅い])
})

// ── 第6章 ─────────────────────────────────────────────
// 図6.1：長さ 0.90 m の棒を、重心の速さ 5.0 m/s（右へ 3.0、上へ 4.0）、角速度 10 rad/s で投げる。g = 9.8 m/s²。0.2 s ごと（1 m を 2.8 cm）
#let R61(t) = (3 * t, 4 * t - 4.9 * t * t)
#let A61(t) = (0.35 + 10 * t) * 1rad
#let E61(t) = { let (x, y) = R61(t); (x + 0.45 * calc.cos(A61(t)), y + 0.45 * calc.sin(A61(t))) }
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sc = 2.8
  let sp(p) = (p.at(0) * sc, p.at(1) * sc)
  curve(t => sp(E61(t)), 0, 0.8, n: 160, stroke: (paint: c.sub, thickness: 0.8pt, dash: "dotted"))
  curve(t => sp(R61(t)), 0, 0.8, stroke: (paint: c.purple, thickness: 1.3pt, dash: "dashed"))
  for k in range(5) {
    let t = 0.2 * k
    let (g, e) = (R61(t), E61(t))
    line(sp(e), sp((2 * g.at(0) - e.at(0), 2 * g.at(1) - e.at(1))), stroke: (paint: c.blue, thickness: 2.2pt, cap: "round"))
    circle(sp(e), radius: 0.09, fill: c.ink, stroke: none)
    gmark(sp(g), r: 0.1)
  }
  content((1.2 * sc, -1.5), anchor: "north", lab(size: 8.5pt)[地面から見る：重心は放物線（紫の破線）])
  // 右：重心から見る
  let o = (10.3, 0.7)
  let rr = 0.45 * sc
  circle(o, radius: rr, stroke: (paint: c.sub, thickness: 0.8pt, dash: "dotted"))
  for k in range(5) {
    let a = A61(0.2 * k)
    line((o.at(0) - rr * calc.cos(a), o.at(1) - rr * calc.sin(a)), (o.at(0) + rr * calc.cos(a), o.at(1) + rr * calc.sin(a)), stroke: (paint: c.blue.transparentize(if k == 0 { 0% } else { 55% }), thickness: 2.2pt, cap: "round"))
    circle((o.at(0) + rr * calc.cos(a), o.at(1) + rr * calc.sin(a)), radius: 0.09, fill: c.ink, stroke: none)
  }
  gmark(o, r: 0.12)
  content((o.at(0), -1.5), anchor: "north", lab(size: 8.5pt)[重心から見る：回るだけ])
  // 下段は各時刻の重心の高さをそろえ、棒の向きを比べる。
  for k in range(5) {
    let x = 0.1 + 2.65*k
    let t = k / 5
    let a = A61(t)
    let p(d) = (x + d * calc.cos(a), -2.93 + d * calc.sin(a))
    line(p(-0.77), p(0.77), stroke: c.blue + 2pt)
    circle(p(0.77), radius: 0.075, fill: c.ink, stroke: none)
    gmark(p(0), r: 0.1)
    content((x, -4), lab()[#t s])
  }
})

// 図6.2：第1章の衝突の運動エネルギー（1 J を 0.72 cm）。重心の動きの 6.0 J と、重心から見た動きの分
#let rows62 = (([ぶつかる前], 3.0, [3.0 J]), ([あと（反発係数 1）], 3.0, [3.0 J]), ([あと（反発係数 0.50）], 0.75, [0.75 J]), ([あと（反発係数 0）], 0, [0]))
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let k = 0.72
  let h = 0.52
  for (i, r) in rows62.enumerate() {
    let y = -0.85 * i
    let (name, kp, t) = r
    content((-0.15, y + h / 2), anchor: "east", lab(size: 8.5pt, name))
    rect((0, y), (6 * k, y + h), fill: c.purple-l, stroke: (paint: c.purple, thickness: 0.9pt))
    content((3 * k, y + h / 2), lab(size: 8.5pt, fill: c.purple)[6.0 J])
    if kp > 0 { rect((6 * k, y), ((6 + kp) * k, y + h), fill: c.blue.transparentize(70%), stroke: (paint: c.blue, thickness: 0.9pt)) }
    if kp >= 2 { content(((6 + kp / 2) * k, y + h / 2), lab(size: 8.5pt, fill: c.blue, t)) } else {
      content(((6 + kp) * k + 0.12, y + h / 2), anchor: "west", lab(size: 8.5pt, fill: c.blue, t))
    }
  }
  content((3 * k, h + 0.1), anchor: "south", lab(size: 8.5pt, fill: c.purple)[重心の動きの分])
  content((7.5 * k + 0.2, h + 0.1), anchor: "south", lab(size: 8.5pt, fill: c.blue)[重心から見た動きの分])
})

// 図4.1　密度はタイルの左下で評価し、濃さをそろえる。
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for (x, row, label) in ((0, true, [横に足す]), (7, false, [縦に足す])) {
    for i in range(4) {
      for j in range(2) {
        let d = 1 + 0.25 * i * j
        rect((x + i, j), (x + i + 1, j + 1), fill: c.blue.lighten(91% - (d - 1) * 66%), stroke: white + 0.8pt)
        content((x + i + 0.5, j + 0.5), lab()[$#d$])
      }
    }
    rect((x, 0), (x + 4, 2), stroke: c.blue + 0.6pt)
    if row {
      rect((x, 1), (x + 4, 2), stroke: c.ink + 1.2pt)
      arr((x, 2.26), (x + 4, 2.26), color: c.blue)
    } else {
      rect((x + 3, 0), (x + 4, 2), stroke: c.ink + 1.2pt)
      arr((x + 4.28, 0), (x + 4.28, 2), color: c.blue)
    }
    content((x + 2, -0.38), lab(fill: c.blue, label))
    content((x - 0.2, 1), anchor: "east", lab()[1 m])
    content((x + 2, 2.57), lab()[2 m])
  }
})
