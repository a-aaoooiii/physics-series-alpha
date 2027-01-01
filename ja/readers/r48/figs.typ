// 読み物 第48巻の図（CeTZ）
// 曲線と点はすべて式から描く。式と、図に書いた数は checks/check_r48.py で確かめる（図を直したら、検算も直す）。
// 色の意味（どの章でも同じ）：
//   青＝物と、その道（世界線・軌道）。低いところの時計と、速さの分（損）
//   緑＝高いところの時計と、高さの分（得）
//   橙＝光、赤＝重力（落ちる加速度）と加速、紫＝潮汐力（消えない残り、道の間隔、曲がり）
//   灰＝地球・太陽・星と、くらべるためのもの（ニュートン、平らな場合）、黒＝合わせた答え
// 本編 第48巻の図では潮汐の矢印が橙だが、光の橙と混ざるので、ここでは紫にした。
// 章のファイルからは、使う図の名前だけを import する（companion.typ の部品を上書きしないように）。

#import "@preview/cetz:0.5.3"
#import "/template/common/physics.typ": c
#import "/template/common/figs.typ": arr, curve, lab, xy-axes, fplot

// 両はしに矢印のある寸法線
#let dimline(a, b, color: c.sub, w: 0.7pt) = cetz.draw.line(a, b, stroke: (paint: color, thickness: w), mark: (start: "stealth", end: "stealth", fill: color, scale: 0.4))

// 針が2本の小さな時計
#let clockface(p, r: 0.2, color: c.ink) = {
  import cetz.draw: *
  circle(p, radius: r, fill: white, stroke: (paint: color, thickness: 0.9pt))
  line(p, (p.at(0), p.at(1) + r * 0.72), stroke: (paint: color, thickness: 0.8pt, cap: "round"))
  line(p, (p.at(0) + r * 0.5, p.at(1)), stroke: (paint: color, thickness: 0.8pt, cap: "round"))
}

// ── 見取り図（はじめに 図0.1、おわりに 図0.2）─────────────────
// route: true のとき、この巻でたどった道を、章の番号つきの太い線で重ね、次の巻への問いの矢印を足す
#let map-draw(route: false) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let node(p, w, hh, col, fc) = rect((p.at(0) - w, p.at(1) - hh), (p.at(0) + w, p.at(1) + hh), radius: 0.12, fill: fc, stroke: (paint: col, thickness: 1pt))
  // 箱の中の文字（改行のある太字）
  let t(p, col, body, size: 9pt) = content(p, box(width: 4.4cm, align(center, par(leading: 0.5em, justify: false, first-line-indent: 0em, text(size: size, weight: "bold", fill: col, body)))))
  let st = (paint: c.sub, thickness: 0.8pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  let path(a, b) = {
    if route { line(a, b, stroke: (paint: c.purple.transparentize(50%), thickness: 5pt, cap: "round")) }
    line(a, b, stroke: st, mark: mk)
  }
  let (xl, xa, xb, xm, xo) = (2.9, 1.25, 4.55, 8.05, 11.95)
  let (y0, y1, y2) = (0, -1.72, -3.68)
  // 矢印
  path((xl - 0.7, y0 - 0.42), (xa + 0.35, y1 + 0.6))
  path((xl + 0.7, y0 - 0.42), (xb - 0.35, y1 + 0.6))
  path((xa + 0.35, y1 - 0.55), (xl - 0.8, y2 + 0.69))
  path((xb - 0.35, y1 - 0.55), (xl + 0.8, y2 + 0.69))
  path((xl + 2.1, y2), (xm - 1.2, y2))
  path((xm + 1.15, y2 + 0.75), (xo - 1.67, y2 + 1.5))
  path((xm + 1.15, y2), (xo - 1.67, y2))
  path((xm + 1.0, y2 - 0.95), (xo - 1.67, y2 - 1.5))
  // 矢印の名前
  content((xa + 0.45, y0 - 0.77), anchor: "east", lab(size: 8pt)[光を上へ送る])
  content((xb - 0.45, y0 - 0.77), anchor: "west", lab(size: 8pt)[箱を広げる])
  content((xa + 0.35, y1 - 0.86), anchor: "east", lab(size: 8pt)[時計の表])
  content((xb - 0.35, y1 - 0.86), anchor: "west", lab(size: 8pt)[道どうしの間隔])
  content(((xl + 2.1 + xm - 1.15) / 2 - 0.05, y2 + 0.1), anchor: "south", lab(size: 8pt)[球の形の星])
  content((9.72, y2 + 1.5), anchor: "south", lab(size: 8pt)[物の道])
  content((9.72, y2 + 0.08), anchor: "south", lab(size: 8pt)[光の道])
  content((9.65, y2 - 1.4), anchor: "north", lab(size: 8pt)[時計])
  // ニュートン極限
  line((xl, y2 - 0.64), (xl, y2 - 1.42), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"), mark: mk)
  content((xl + 0.12, y2 - 1.02), anchor: "west", lab(size: 8pt)[弱くて、ゆっくりなら])
  // 箱
  node((xl, y0), 2.15, 0.42, c.red, c.red-l)
  content((xl, y0), text(size: 9pt, weight: "bold", fill: c.red)[落ちる箱：重力が消える])
  node((xa, y1), 1.25, 0.55, c.blue, c.blue-l)
  t((xa, y1), c.blue)[低い時計は\ ゆっくり進む]
  node((xb, y1), 1.25, 0.55, c.purple, c.purple-l)
  t((xb, y1), c.purple)[消えない残り\ （潮汐力）]
  node((xl, y2), 2.1, 0.64, c.ink, white)
  t((xl, y2 + 0.24), c.ink, size: 9.5pt)[曲がった時空]
  content((xl, y2 - 0.26), lab(size: 8pt)[落ちる物は、まっすぐ進む])
  node((xl, y2 - 1.85), 1.45, 0.38, c.sub, c.gray-l)
  t((xl, y2 - 1.85), c.sub)[ニュートンの重力]
  node((xm, y2), 1.15, 1.45, c.ink, white)
  t((xm, y2 + 0.88), c.ink, size: 9.5pt)[星のまわりの\ 地図]
  for (dy, name) in ((-0.13, [物差しの欄]), (-0.95, [時間の欄])) {
    rect((xm - 0.98, y2 + dy - 0.32), (xm + 0.98, y2 + dy + 0.32), radius: 0.08, fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.7pt))
    content((xm, y2 + dy), lab(size: 8.5pt)[#name])
  }
  for (dy, a, b, col, fc) in (
    (1.5, [水星の近日点], [100年で43秒角], c.blue, c.blue-l),
    (0, [星の光], [1.75秒角], c.orange, c.orange-l),
    (-1.5, [GPS の時計], [1日で38.5マイクロ秒], c.green, c.green-l),
  ) {
    node((xo, y2 + dy), 1.62, 0.55, col, fc)
    t((xo, y2 + dy + 0.21), col)[#a]
    content((xo, y2 + dy - 0.23), lab(size: 8pt)[#b])
  }
  // 章の番号と、次の巻への問い
  if route {
    let tag(p, n) = {
      circle(p, radius: 0.2, fill: c.purple, stroke: none)
      content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
    }
    tag((xl - 2.15, y0 + 0.42), 1)
    tag((xa - 1.2, y1 + 0.55), 2)
    tag((xl - 2.1, y2 + 0.64), 3)
    tag((xm - 1.15, y2 + 1.45), 4)
    tag((xo - 1.62, y2 + 2.05), 5)
    tag((xo - 1.62, y2 - 0.95), 6)
    line((xm, y2 + 2.45), (xm, y2 + 1.52), stroke: (paint: c.red, thickness: 1.1pt, dash: "dashed"), mark: (end: "stealth", fill: c.red, scale: 0.5))
    content((xm, y2 + 2.75), text(size: 13pt, weight: "bold", fill: c.red)[？])
    content((xm + 0.3, y2 + 2.75), anchor: "west", lab(size: 8.5pt, fill: c.red)[この形を、何が決める？])
  }
})
#let figmap = map-draw(route: false)
#let figmap2 = map-draw(route: true)

// ── 第1章 ─────────────────────────────────────────────
// 棒の人。f = true なら浮いている（足が床につかない）
#let person(x, y, col: c.ink) = {
  import cetz.draw: *
  let s = (paint: col, thickness: 0.9pt, cap: "round")
  circle((x, y + 1.06), radius: 0.13, fill: white, stroke: s)
  line((x, y + 0.93), (x, y + 0.42), stroke: s)
  line((x, y + 0.42), (x - 0.15, y), stroke: s)
  line((x, y + 0.42), (x + 0.15, y), stroke: s)
  line((x, y + 0.78), (x + 0.3, y + 0.92), stroke: s)
  line((x, y + 0.78), (x - 0.24, y + 0.55), stroke: s)
}

// 図1.1：4つの箱。左の2つ（地上に置いた箱、宇宙で上へ加速する箱）ではボールが落ち、右の2つ（地上で落ちる箱、宇宙で浮く箱）では浮く
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (W, H) = (2.1, 1.95)
  let xs = (0, 3.1, 7.0, 10.1)
  let names = ([地上に置いた箱], [宇宙で上へ加速する箱], [地上で落ちる箱], [宇宙で浮く箱])
  for (i, x) in xs.enumerate() {
    let fall = i < 2
    rect((x, 0), (x + W, H), fill: c.gray-l, stroke: 1pt + c.ink)
    person(x + 0.62, if fall { 0.02 } else { 0.42 })
    let bx = x + 1.45
    let by = if fall { 1.5 } else { 1.05 }
    if fall { arr((bx, by - 0.16), (bx, by - 0.95), color: c.red, w: 1.1pt) }
    if fall { content((bx + 0.1, by - 0.62), anchor: "west", lab(size: 8.5pt, fill: c.red)[$g$]) }
    circle((bx, by), radius: 0.13, fill: c.blue, stroke: none)
    content((x + W / 2, -0.62), anchor: "north", lab(size: 8pt, w: 3.0cm)[#names.at(i)])
  }
  // 地面
  line((-0.25, 0), (W + 0.25, 0), stroke: 1.5pt + c.ink)
  for k in range(0, 9) { line((k * 0.3 - 0.1, 0), (k * 0.3 - 0.26, -0.16), stroke: 0.5pt + c.ink) }
  // 上へ加速（赤）、下へ落ちる（赤）
  arr((3.1 + W / 2, -0.52), (3.1 + W / 2, -0.06), color: c.red, w: 1.3pt)
  content((3.1 + W / 2 + 0.12, -0.32), anchor: "west", lab(size: 8.5pt, fill: c.red)[$g$])
  arr((7.0 + W + 0.25, 1.35), (7.0 + W + 0.25, 0.55), color: c.red, w: 1.3pt)
  content((7.0 + W + 0.35, 0.95), anchor: "west", lab(size: 8.5pt, fill: c.red)[$g$])
  // 組のしるし
  for (a, b) in ((0, 3.1 + W), (7.0, 10.1 + W)) {
    line((a + 0.3, H + 0.15), (a + 0.3, H + 0.3), (b - 0.3, H + 0.3), (b - 0.3, H + 0.15), stroke: 0.6pt + c.sub)
    content(((a + b) / 2, H + 0.38), anchor: "south", lab(size: 8.5pt)[中では区別できない])
  }
})

// 図1.2：上へ加速する箱を横切る光。時刻 0、1、2 で、箱は 0、0.2、0.8 だけ上がる（k²/5）。光は横へ等間隔に進む
#let up12(k) = 0.2 * k * k
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (W, H) = (3.2, 1.8)
  let yl = 1.35  // 入った高さ（はじめの箱の床から）
  // 左：外から見る
  rect((0, up12(2)), (W, up12(2) + H), fill: c.gray-l, stroke: (paint: c.ink, thickness: 1pt))
  rect((0, 0), (W, H), fill: none, stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  line((-0.7, yl), (W, yl), stroke: (paint: c.orange, thickness: 1.4pt))
  for k in range(3) { circle((k * W / 2, yl), radius: 0.07, fill: c.orange, stroke: none) }
  arr((W + 0.3, up12(0)), (W + 0.3, up12(2)), color: c.red, w: 1.2pt)
  content((W + 0.42, 0.42), anchor: "west", lab(size: 8pt, fill: c.red)[箱が上がる])
  content((W + 0.12, H - 0.12), anchor: "north-west", lab(size: 8pt, fill: c.sub)[光が入ったとき])
  content((W + 0.12, up12(2) + H - 0.12), anchor: "north-west", lab(size: 8pt)[光が当たるとき])
  content((W / 2, -0.15), anchor: "north", lab(size: 8.5pt)[外から見る])
  // 右：中から見る
  let ox = 7.2
  rect((ox, 0), (ox + W, H), fill: c.gray-l, stroke: 1pt + c.ink)
  line((ox - 0.7, yl), (ox, yl), stroke: (paint: c.orange, thickness: 1.4pt))
  curve(k => (ox + k * W / 2, yl - up12(k)), 0, 2, stroke: (paint: c.orange, thickness: 1.4pt))
  for k in range(3) { circle((ox + k * W / 2, yl - up12(k)), radius: 0.07, fill: c.orange, stroke: none) }
  line((ox, yl), (ox + W, yl), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  content((ox + W + 0.12, yl), anchor: "west", lab(size: 8pt, fill: c.sub)[入った高さ])
  content((ox + W + 0.12, yl - up12(2)), anchor: "west", lab(size: 8pt, fill: c.orange)[光が当たるところ])
  content((ox + W / 2, -0.15), anchor: "north", lab(size: 8.5pt)[中から見る])
})

// 図1.3：地球（下）へ落ちる箱の中の、輪に並べた砂つぶ。中心からの位置 (Δx, Δz) での、中心にくらべた加速度は (−Δx, 2Δz) に比例
#let fig13 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // 地球
  arc((0, -4.35), start: 55deg, stop: 125deg, radius: 2.6, anchor: "origin", fill: c.gray-l, stroke: 1pt + c.sub)
  content((0, -2.0), anchor: "north", lab(size: 8.5pt)[地球])
  let R = 0.85
  rect((-1.55, -1.95 + 0.55), (1.55, 2.0 + 0.25), stroke: 0.9pt + c.ink, radius: 0.05)
  let cz = 0.42
  circle((0, cz), radius: R, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line((-0.07, cz), (0.07, cz), stroke: 0.7pt + c.ink)
  line((0, cz - 0.07), (0, cz + 0.07), stroke: 0.7pt + c.ink)
  for k in range(0, 12) {
    let t = k * 30deg
    let (dx, dz) = (R * calc.sin(t), R * calc.cos(t))
    let s = 0.4
    arr((dx, cz + dz), (dx - dx * s, cz + dz + 2 * dz * s), color: c.purple, w: 1pt, s: 0.45)
    circle((dx, cz + dz), radius: 0.065, fill: c.blue, stroke: none)
  }
  arr((-2.1, 0.95), (-2.1, -0.15), color: c.red, w: 1.3pt)
  content((-2.25, 0.4), anchor: "east", lab(size: 8.5pt, fill: c.red)[箱ごと落ちる])
  content((1.75, 1.75), anchor: "west", lab(size: 8.5pt, fill: c.purple)[縦にのびる])
  content((1.75, 0.42), anchor: "west", lab(size: 8.5pt, fill: c.purple)[横に縮む（のびの半分）])
})

// ── 第2章 ─────────────────────────────────────────────
// 図2.1：上へ加速する箱の床（z = a t²/2）と天井（z = h + a t²/2）の世界線（c = 1、a = 0.15、h = 1.6）。
// 床から t = 0 と t = 0.9 に出た光（45°）が、天井に届く時刻は、z₁ + (t₂ − t₁) = h + a t₂²/2 を解いて求める
#let a21 = 0.15
#let h21 = 1.6
#let recv21(t1) = {
  let z1 = a21 * t1 * t1 / 2
  (1 - calc.sqrt(1 - 2 * a21 * (h21 + t1 - z1))) / a21
}
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.08
  let T = 3.55
  let P(z, t) = (z * s, t * s)
  let fl(t) = a21 * t * t / 2
  line((-0.3, 0), (4.0 * s, 0), stroke: 0.6pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4.0 * s + 0.08, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[高さ])
  line((-0.3, 0), (-0.3, T * s + 0.25), stroke: 0.6pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((-0.3, T * s + 0.3), anchor: "south", lab(size: 8pt, fill: c.sub)[時間 $c t$])
  curve(t => P(fl(t), t), 0, T, stroke: 1.5pt + c.blue)
  curve(t => P(h21 + fl(t), t), 0, T, stroke: 1.5pt + c.green)
  content((P(fl(T), T).at(0) + 0.1, T * s + 0.02), anchor: "south", lab(size: 8.5pt, fill: c.blue)[床])
  content((P(h21 + fl(T), T).at(0) + 0.1, T * s + 0.02), anchor: "south", lab(size: 8.5pt, fill: c.green)[天井])
  let ts = (0.0, 0.9)
  let rs = ts.map(recv21)
  for (t1, t2) in ts.zip(rs) {
    line(P(fl(t1), t1), P(h21 + fl(t2), t2), stroke: 1.3pt + c.orange)
    circle(P(fl(t1), t1), radius: 0.07, fill: c.blue, stroke: none)
    circle(P(h21 + fl(t2), t2), radius: 0.07, fill: c.green, stroke: none)
    line((-0.95, t1 * s), P(fl(t1), t1), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
    line(P(h21 + fl(t2), t2), (4.45, t2 * s), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  }
  dimline((-0.8, ts.at(0) * s), (-0.8, ts.at(1) * s), color: c.blue, w: 1pt)
  content((-0.95, 0.45 * s), anchor: "east", lab(size: 8.5pt, fill: c.blue)[出した間隔])
  dimline((4.3, rs.at(0) * s), (4.3, rs.at(1) * s), color: c.green, w: 1pt)
  content((4.45, (rs.at(0) + rs.at(1)) / 2 * s), anchor: "west", lab(size: 8.5pt, fill: c.green)[受けとる間隔（長い）])
  content((1.0, 0.62), anchor: "north-west", lab(size: 8.5pt, fill: c.orange)[光])
})

// 図2.2：高さ 0、150、300、450 m の時計が、いちばん下の時計にくらべて1日に進む時間（ナノ秒）。g h/c² × 86400 s
#let ns22(h) = 9.8 * h / (3.0e8 * 3.0e8) * 86400 * 1e9
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sy = 3.3 / 450
  let sx = 1.35
  // 塔
  line((-0.42, 0), (-0.12, 450 * sy + 0.35), (0.12, 450 * sy + 0.35), (0.42, 0), close: true, fill: c.gray-l, stroke: 0.9pt + c.sub)
  line((-1.4, 0), (7.4, 0), stroke: 1pt + c.sub)
  for h in (0, 150, 300, 450) {
    let y = h * sy
    let v = ns22(h)
    if h > 0 {
      rect((0.75, y - 0.13), (0.75 + v * sx, y + 0.13), fill: c.green-l, stroke: 0.9pt + c.green)
      content((0.75 + v * sx + 0.12, y), anchor: "west", lab(size: 8.5pt, fill: c.green)[#calc.round(v, digits: 1) ナノ秒進む])
    } else {
      content((0.75, y + 0.2), anchor: "west", lab(size: 8.5pt, fill: c.blue)[くらべるもとの時計])
    }
    clockface((0, y + (if h == 0 { 0.2 } else { 0 })), color: if h == 0 { c.blue } else { c.green })
    content((-0.6, y + (if h == 0 { 0.2 } else { 0 })), anchor: "east", lab(size: 8.5pt)[#h m])
  }
})

// ── 第3章 ─────────────────────────────────────────────
// 図3.1：T = 2 s で戻る道 z = k t (T − t)（最高点は k T²/4）。k = g/4、g/2、g。
// 手元の時計にくらべてふえる固有時は (T³/6)(g k − k²)/c²。g²/(12c²)·(1 s)³ = 8.9e-17 s を1点とすると、得は 16 k/g、損は 16 (k/g)²
#let gain31(q) = 16 * q
#let loss31(q) = 16 * q * q
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let g = 9.8
  let (sx, sy) = (1.75, 0.31)
  xy-axes(x1: 2, y1: 10, sx: sx, sy: sy, xt: (1, 2), yt: (5, 10), xl: [$t$（s）], yl: [高さ（m）])
  for (q, st, name) in (
    (1.0, (paint: c.sub, thickness: 1.2pt, dash: "dashed"), [9.8 m]),
    (0.5, (paint: c.blue, thickness: 1.8pt), [4.9 m]),
    (0.25, (paint: c.sub, thickness: 1.2pt, dash: "dotted"), [2.5 m]),
  ) {
    fplot(t => q * g * t * (2 - t), 0, 2, sx: sx, sy: sy, stroke: st)
    content((1 * sx, q * g * sy + 0.06), anchor: "south", lab(size: 8pt, fill: if q == 0.5 { c.blue } else { c.sub })[#name])
  }
  // 3つの最高点で高さと速さの項を同じ尺度で比較
  let y = 1.48
  line((6.1, y), (12.9, y), stroke: 0.7pt + c.sub)
  for (dy, t, col) in ((0.83, [高さ], c.green), (-0.83, [速さ], c.blue), (-1.95, [差], c.ink)) {
    content((5.68, y + dy), lab(fill: col, t))
  }
  for (i, q) in (0.25, 0.5, 1.0).enumerate() {
    let x = 7.2 + 2.25 * i
    let (a, b) = (gain31(q), loss31(q))
    content((x, y + 2.02), lab([#calc.round(q * g, digits: 1) m]))
    for (v, col, fc) in ((a, c.green, c.green-l), (-b, c.blue, c.blue-l)) {
      let dy = v * 0.085
      rect((x - 0.37, y), (x + 0.37, y + dy), fill: fc, stroke: 0.95pt + col)
      content((x, y + dy + (if v > 0 { 0.25 } else { -0.25 })), lab(fill: col)[#if v > 0 [+]#int(v)])
    }
    content((x, y - 1.95), lab(str(int(a - b)) + "点"))
  }
})

// 図3.2：球を、緯度 28° の上空から見た図（正射影）。経度 ±19° の2本の経線。間隔は cos(緯度) に比例し、北緯60° で半分
#let proj32(la, lo) = {
  let b = 28deg
  (calc.cos(la) * calc.sin(lo), calc.cos(b) * calc.sin(la) - calc.sin(b) * calc.cos(la) * calc.cos(lo))
}
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 2.0
  let P(la, lo) = { let p = proj32(la, lo); (p.at(0) * R, p.at(1) * R) }
  let L = 19deg
  circle((0, 0), radius: R, fill: c.gray-l, stroke: 0.9pt + c.sub)
  for la in (0deg, 60deg) {
    // 見える側だけ（sin b sin la + cos b cos la cos lo > 0）
    let pts = range(0, 181).map(k => -180deg + 2deg * k).filter(lo => calc.sin(28deg) * calc.sin(la) + calc.cos(28deg) * calc.cos(la) * calc.cos(lo) > -1e-6)
    line(..pts.map(lo => P(la, lo)), stroke: 0.7pt + c.sub)
  }
  for sg in (-1, 1) {
    curve(la => P(la * 1deg, sg * L), 0, 60, stroke: 1.7pt + c.blue)
    curve(la => P(la * 1deg, sg * L), 60, 90, stroke: (paint: c.blue, thickness: 0.8pt, dash: "dotted"))
    let (p, q) = (P(38deg, sg * L), P(44deg, sg * L))
    line(p, q, stroke: 1.7pt + c.blue, mark: (end: "stealth", fill: c.blue, scale: 0.6))
  }
  for la in (0deg, 60deg) {
    curve(lo => P(la, lo * 1deg), -19, 19, stroke: 2.4pt + c.purple)
    for sg in (-1, 1) { circle(P(la, sg * L), radius: 0.07, fill: c.blue, stroke: none) }
  }
  circle(P(90deg, 0deg), radius: 0.06, fill: c.ink, stroke: none)
  let np = P(90deg, 0deg)
  line((np.at(0) + 0.08, np.at(1) + 0.03), (R + 0.35, 1.85), stroke: 0.5pt + c.sub)
  content((R + 0.45, 1.85), anchor: "west", lab(size: 8.5pt)[北極])
  let p6 = P(60deg, 0deg)
  line((P(60deg, L).at(0) + 0.1, P(60deg, L).at(1) + 0.02), (R + 0.35, 1.12), stroke: 0.5pt + c.sub)
  content((R + 0.45, 1.12), anchor: "west", lab(size: 8.5pt)[北緯60°：間隔 #text(fill: c.purple)[50 km]])
  line((P(0deg, L).at(0) + 0.1, P(0deg, L).at(1) - 0.02), (R + 0.35, -0.85), stroke: 0.5pt + c.sub)
  content((R + 0.45, -0.85), anchor: "west", lab(size: 8.5pt)[赤道：間隔 #text(fill: c.purple)[100 km]])
})

// 図3.3：Φ = −1/r の同じ曲線を、3通りに読む。高さ（r = 1.6）、傾き（1/r²）、傾きの変わり方（r = 1.1 と 2.3 の接線）
#let phi33(r) = -1 / r
#let slope33(r) = 1 / (r * r)
#let fig33 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.05, 2.0)
  for (i, (name, what, col)) in (([高さ], [時計の進み方], c.blue), ([傾き], [落ちる加速度], c.red), ([傾きの変わり方], [縦の潮汐力], c.purple)).enumerate() {
    let ox = i * 4.6
    let P(r, v) = (ox + (r - 0.7) * sx, v * sy)
    line(P(0.7, 0), P(3.75, 0), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((P(3.75, 0).at(0) - 0.05, 0.08), anchor: "south", lab(size: 8pt, fill: c.sub)[遠く])
    line(P(0.7, -1.3), P(0.7, 0.12), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((ox - 0.08, 0), anchor: "east", lab(size: 8pt, fill: c.sub)[$0$])
    curve(r => P(r, phi33(r)), 0.78, 3.6, stroke: 1.4pt + c.sub)
    if i == 0 {
      dimline(P(1.6, 0), P(1.6, phi33(1.6)), color: col, w: 1.3pt)
      circle(P(1.6, phi33(1.6)), radius: 0.07, fill: col, stroke: none)
      content((P(1.6, 0).at(0) + 0.12, -0.55), anchor: "west", lab(size: 8.5pt, fill: col)[$Phi$])
    } else {
      for r0 in (if i == 1 { (1.6,) } else { (1.1, 2.3) }) {
        let d = if r0 < 1.5 { 0.36 } else { 0.62 }
        line(P(r0 - d, phi33(r0) - slope33(r0) * d), P(r0 + d, phi33(r0) + slope33(r0) * d), stroke: 1.8pt + col)
        circle(P(r0, phi33(r0)), radius: 0.07, fill: col, stroke: none)
      }
    }
    content((ox + 1.6, -1.3 * sy - 0.15), anchor: "north", text(size: 9pt, weight: "bold", fill: col, name))
    content((ox + 1.6, -1.3 * sy - 0.56), anchor: "north", lab(size: 8.5pt)[#what])
  }
})

// ── 第4章 ─────────────────────────────────────────────
// 例の中性子星：太陽の1.5倍（M = 1.5 × 1.477 km）、半径 12 km
#let m4 = 1.5 * 1.4766
#let z41(r) = calc.sqrt(8 * m4 * (r - 2 * m4))
// 図4.1：赤道面の空間を、高さ z = √(8M(r − 2M)) の回転面としてかく（縦横同じ縮尺。輪はななめ上から見て、つぶれた楕円になる）。
// 2つの輪は、長さ 80 km と 160 km（r = 12.7、25.5 km）。輪のあいだの、面に沿った長さは 14.6 km
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.155
  let (r1, r2, ro) = (80 / (2 * calc.pi), 160 / (2 * calc.pi), 31)
  let z0 = z41(12)
  let P(r, sg: 1) = (sg * r * s, (z41(r) - z0) * s)
  let el(r, ..st) = circle((0, P(r).at(1)), radius: (r * s, r * s * 0.22), ..st)
  // 面
  el(ro, stroke: 0.6pt + c.line)
  el(20, stroke: 0.5pt + c.line)
  el(12, fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"))
  for sg in (-1, 1) { curve(r => P(r, sg: sg), 12, ro, stroke: 1pt + c.sub) }
  el(r2, stroke: 1.5pt + c.blue)
  el(r1, stroke: 1.5pt + c.blue)
  curve(r => P(r), r1, r2, stroke: 2.6pt + c.purple)
  content((0, P(12).at(1)), lab(size: 8.5pt, fill: c.sub)[中性子星])
  line((-(r2 * s) * 0.8, P(r2).at(1) + r2 * s * 0.22 * 0.6), (-5.2, P(r2).at(1) + 0.95), stroke: 0.5pt + c.blue)
  content((-5.25, P(r2).at(1) + 0.95), anchor: "east", lab(size: 8.5pt, fill: c.blue)[1周 160 km])
  line((-1.0, P(r1).at(1) - 0.42), (-2.1, -0.95), stroke: 0.5pt + c.blue)
  content((-2.15, -0.98), anchor: "north", lab(size: 8.5pt, fill: c.blue)[1周 80 km])
  // 隔たり
  line(P(20), (4.5, 0.32), stroke: 0.5pt + c.purple)
  content((4.6, 0.3), anchor: "west", lab(size: 8.5pt, fill: c.purple)[面に沿って 14.6 km])
  let yb = -0.72
  for r in (r1, r2) { line(P(r), (r * s, yb - 0.08), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted")) }
  dimline((r1 * s, yb), (r2 * s, yb))
  content(((r1 + r2) / 2 * s, yb - 0.08), anchor: "north", lab(size: 8.5pt, fill: c.sub)[平らなら 12.7 km])
})

// 図4.2：止まった時計の進む速さ √(1 − 2M/r)。2M = 4.43 km。r = 12.3 km で 0.8
#let rate42(r) = calc.sqrt(1 - 2 * m4 / r)
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.155, 2.9)
  rect((0, 0), (12 * sx, 1.08 * sy), fill: c.gray-l, stroke: none)
  content((6 * sx, 0.5 * sy), lab(size: 8pt, fill: c.sub, w: 1.7cm)[中性子星の中\ （この地図は\ 使えない）])
  xy-axes(x1: 60, y1: 1.05, sx: sx, sy: sy, xt: (20, 40, 60), yt: (0.5, 1), xl: [$r$（km）], yl: [時計の進む速さ])
  line((12 * sx, sy), (60 * sx, sy), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  content((60 * sx, sy + 0.08), anchor: "south-east", lab(size: 8pt, fill: c.sub)[遠くの時計])
  fplot(rate42, 12, 60, sx: sx, sy: sy, stroke: 1.6pt + c.blue)
  let rp = 2 * m4 / 0.36
  line((rp * sx, 0), (rp * sx, 0.8 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  circle((rp * sx, 0.8 * sy), radius: 0.08, fill: c.blue, stroke: none)
  content((rp * sx + 0.2, 0.8 * sy - 0.1), anchor: "north-west", lab(size: 8.5pt, fill: c.blue)[表面のすぐ上（$2 M \/ r = 0.36$）：$0.8$ 倍])
})

// ── 第5章 ─────────────────────────────────────────────
// 図5.1：L = 4M の有効ポテンシャル（M = 1 の目盛り）。ニュートン −1/r + 8/r²（谷 r = 16）、一般相対論はさらに −16/r³（山 r = 4、谷 r = 12）
#let vn51(r) = -1 / r + 8 / (r * r)
#let vg51(r) = vn51(r) - 16 / (r * r * r)
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.29, 23.5)
  let (vlo, vhi) = (-0.078, 0.05)
  let P(r, v) = (r * sx, (v - vlo) * sy)
  let plot(f, r0, r1) = range(0, 241).map(j => { let r = r0 + (r1 - r0) * calc.pow(j / 240, 2); (r, f(r)) }).filter(q => q.at(1) >= vlo and q.at(1) <= vhi).map(q => P(q.at(0), q.at(1)))
  line(P(0, vlo), P(33.5, vlo), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((P(33.5, vlo).at(0) + 0.08, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$r \/ M$])
  line(P(0, vlo), P(0, vhi + 0.006), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, P(0, vhi + 0.006).at(1) + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[$V$])
  content((-0.12, P(0, 0).at(1)), anchor: "east", lab(size: 8pt, fill: c.sub)[$0$])
  line(P(0, 0), P(33, 0), stroke: (paint: c.line, thickness: 0.6pt))
  for k in (10, 20, 30) {
    line((k * sx, 0), (k * sx, -0.08), stroke: 0.5pt + c.sub)
    content((k * sx, -0.13), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  line(..plot(vn51, 5, 33), stroke: (paint: c.sub, thickness: 1.3pt, dash: "dashed"))
  line(..plot(vg51, 2.6, 33), stroke: 1.7pt + c.blue)
  // L² = 12 M² で dV/dr の分子が (r − 6)² になる
  let limit(r) = -1 / r + 6 / (r * r) - 12 / calc.pow(r, 3)
  line(..plot(limit, 2.6, 33), stroke: (paint: c.blue, thickness: 1.3pt, dash: "dash-dotted"))
  let p = P(6, limit(6))
  circle(p, radius: 0.085, fill: white, stroke: 1.25pt + c.blue)
  line((p.at(0), 0), (p.at(0), p.at(1) - 0.1), stroke: 0.65pt + c.sub)
  content((6 * sx, -0.13), anchor: "north", lab(fill: c.blue)[6])
  circle(P(4, vg51(4)), radius: 0.07, fill: c.blue, stroke: none)
  content((P(4, 0).at(0) - 0.05, P(4, 0).at(1) + 0.12), anchor: "south", lab(size: 8.5pt, fill: c.blue)[山])
  circle(P(12, vg51(12)), radius: 0.07, fill: c.blue, stroke: none)
  line(P(12, vg51(12) + 0.004), P(12, 0.005), stroke: 0.5pt + c.blue)
  content(P(12, 0.008), anchor: "south", lab(fill: c.blue)[谷])
  content((P(6.6, 0.042).at(0) + 0.24, P(6.6, 0.042).at(1)), anchor: "west", lab(size: 8.5pt, fill: c.sub)[ニュートン：壁がどこまでも高くなる])
  content((10 * sx, 0.32), anchor: "west", lab(fill: c.blue)[白丸で山と谷が合流　$L = sqrt(12) M$])
})

// 図5.2：近日点が進む軌道 u = (1 + e cos kφ)/p（e = 0.35、k = 0.9：1周ごとに 360°/0.9 − 360° = 40° 進む）
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (s, e, k) = (1.7, 0.35, 0.9)
  let phimax = 3 * 2 * calc.pi / k
  curve(ph => { let r = 1 / (1 + e * calc.cos(k * ph)); (r * calc.cos(ph) * s, r * calc.sin(ph) * s) }, 0, phimax, n: 500, stroke: 1.1pt + c.blue)
  let rp = 1 / (1 + e) * s
  for m in range(0, 4) {
    let ph = 2 * calc.pi * m / k
    let (cx, cy) = (calc.cos(ph), calc.sin(ph))
    line((0.3 * cx, 0.3 * cy), (rp * cx, rp * cy), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
    circle((rp * cx, rp * cy), radius: 0.075, fill: c.ink, stroke: none)
    content((0.76 * rp * calc.cos(ph + 0.2), 0.76 * rp * calc.sin(ph + 0.2)), lab(size: 8.5pt)[#(m + 1)])
  }
  circle((0, 0), radius: 0.13, fill: c.sub, stroke: none)
  content((0.02, -0.2), anchor: "north", lab(size: 8.5pt)[太陽])
})

// 図5.3：太陽のふちをかすめる光（角は大げさ）。道は y = b − tan(3°)·√(x² + w²)。目から、届いた向きへまっすぐのばすと、見える位置
#let y53(x) = 1.4 - calc.tan(3deg) * calc.sqrt(x * x + 0.64)
#let fig53 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (xe, xs) = (-4.6, 7.0)
  let slope = -calc.tan(3deg) * xe / calc.sqrt(xe * xe + 0.64)
  let ya = y53(xe) + slope * (xs - xe)
  arc((0, 0), start: 0deg, stop: 180deg, radius: 1.0, anchor: "origin", fill: c.gray-l, stroke: 1pt + c.sub)
  content((0, 0.4), lab(size: 8.5pt)[太陽])
  line((xe, y53(xe)), (xs, y53(xs)), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  curve(x => (x, y53(x)), xe, xs, stroke: 1.5pt + c.orange)
  line((xe, y53(xe)), (xs, ya), stroke: (paint: c.orange, thickness: 1pt, dash: "dashed"))
  circle((xs, y53(xs)), radius: 0.09, fill: c.orange, stroke: none)
  circle((xs, ya), radius: 0.09, fill: white, stroke: 1.1pt + c.orange)
  content((xs + 0.2, y53(xs)), anchor: "west", lab(size: 8.5pt)[本当の位置])
  content((xs + 0.2, ya), anchor: "west", lab(size: 8.5pt, fill: c.orange)[見える位置])
  circle((xe, y53(xe)), radius: 0.08, fill: c.ink, stroke: none)
  content((xe - 0.15, y53(xe)), anchor: "east", lab(size: 8.5pt)[目])
})

// 図5.4：重力レンズ（角は大げさ）。星 S、手前の星 L、目 O が一直線。右は、目から見た空の輪
#let fig54 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (xs, xl, xo, b) = (0.0, 3.9, 6.9, 0.72)
  let yi = b * (xo - xs) / (xo - xl)
  line((xs, 0), (xo, 0), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  for sg in (1, -1) {
    line((xo, 0), (xs, sg * yi), stroke: (paint: c.orange, thickness: 0.9pt, dash: "dashed"))
    line((xs, 0), (xl, sg * b), (xo, 0), stroke: 1.5pt + c.orange)
    circle((xs, sg * yi), radius: 0.09, fill: white, stroke: 1.1pt + c.orange)
    content((xs - 0.18, sg * yi), anchor: "east", lab(size: 8.5pt, fill: c.orange)[像])
  }
  circle((xs, 0), radius: 0.1, fill: c.orange, stroke: none)
  content((xs - 0.18, 0), anchor: "east", lab(size: 8.5pt)[向こうの星])
  circle((xl, 0), radius: 0.24, fill: c.sub, stroke: none)
  content((xl, -0.95), anchor: "north", lab(size: 8.5pt)[手前の星])
  circle((xo, 0), radius: 0.08, fill: c.ink, stroke: none)
  content((xo + 0.15, 0), anchor: "west", lab(size: 8.5pt)[目])
  // 目から見た空
  let cx = 9.9
  rect((cx - 1.35, -1.35), (cx + 1.35, 1.35), fill: c.gray-l, stroke: 0.7pt + c.sub, radius: 0.08)
  circle((cx, 0), radius: 0.92, stroke: 3pt + c.orange)
  circle((cx, 0), radius: 0.16, fill: c.sub, stroke: none)
  content((cx, -1.45), anchor: "north", lab(size: 8.5pt)[目から見た空])
})

// ── 第6章 ─────────────────────────────────────────────

// 図6.1：GPS衛星の時計。地上との差を1日あたりのマイクロ秒で示す。
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let u = 0.182
  let gain = 45.7
  let loss = 7.2
  for (y, t, a, b, col, v) in (
    (1.44, [高さ], 0, gain, c.green, [+45.7]),
    (0.72, [速さ], gain, gain - loss, c.blue, [−7.2]),
    (0, [合計], 0, gain - loss, c.ink, [+38.5]),
  ) {
    content((-0.45, y), anchor: "east", lab(fill: col, t))
    arr((a * u, y), (b * u, y), color: col, w: 1.95pt, s: 0.64)
    content((9.05, y), anchor: "west", lab(fill: col, v))
  }
  for (x, a, b) in ((gain, 1.44, 0.72), (gain - loss, 0.72, 0)) {
    line((x * u, a), (x * u, b), stroke: (paint: c.sub, thickness: 0.65pt, dash: "dotted"))
  }
  line((0, -0.36), (50 * u, -0.36), stroke: 0.6pt + c.sub)
  for n in range(0, 51, step: 10) {
    line((n * u, -0.36), (n * u, -0.46), stroke: 0.6pt + c.sub)
    content((n * u, -0.69), lab(fill: c.sub)[#n])
  }
  content((9.67, -0.69), lab(fill: c.sub)[μs])
})

// 図6.2：高さ h（万 km）の円軌道の時計が、地上の時計にくらべて1日に進む時間（マイクロ秒）。k = (M/R) × 1日 = 60.1、R = 0.6371 万 km。
// 高さの分 k(1 − R/r)、速さの分 −k R/(2r)、合わせて k(1 − 3R/(2r))
#let k62 = 4.43e-3 / 6.371e6 * 86400 * 1e6
#let R62 = 0.6371
#let hi62(h) = k62 * (1 - R62 / (R62 + h))
#let sp62(h) = -k62 * R62 / (2 * (R62 + h))
#let to62(h) = hi62(h) + sp62(h)
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (3.4, 0.042)
  let P(h, v) = (h * sx, v * sy)
  let st = (paint: c.sub, thickness: 0.5pt)
  line(P(0, 0), P(2.75, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.75 * sx + 0.08, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[高さ（万 km）])
  line(P(0, -35), P(0, 58), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 58 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[1日に進む時間（マイクロ秒）])
  for v in (-20, 0, 20, 40) {
    line((-0.06, v * sy), (0.06, v * sy), stroke: st)
    content((-0.12, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#v$])
  }
  for h in (1, 2) {
    line((h * sx, -0.06), (h * sx, 0.06), stroke: st)
    content((h * sx, 0.1), anchor: "south", lab(size: 8pt, fill: c.sub)[$#h$])
  }
  curve(h => P(h, hi62(h)), 0, 2.45, stroke: (paint: c.green, thickness: 1.3pt, dash: "dashed"))
  curve(h => P(h, sp62(h)), 0, 2.45, stroke: (paint: c.blue, thickness: 1.5pt, dash: "dotted"))
  curve(h => P(h, to62(h)), 0, 2.45, stroke: 1.8pt + c.ink)
  let xr = 2.45 * sx + 0.1
  content((xr, hi62(2.45) * sy + 0.06), anchor: "west", lab(size: 8.5pt, fill: c.green)[高さの分])
  content((xr, to62(2.45) * sy - 0.06), anchor: "west", text(size: 8.5pt, weight: "bold")[合わせて])
  content((xr, sp62(2.45) * sy - 0.12), anchor: "west", lab(size: 8.5pt, fill: c.blue)[速さの分])
  for (h, name, anc, dx, dy) in ((2.0189, [GPS 衛星：$+38.5$], "north", 0.1, -0.2), (0.04, [宇宙ステーション：約 $-25$], "west", 0.5, -0.12)) {
    let p = P(h, to62(h))
    circle(p, radius: 0.08, fill: c.ink, stroke: none)
    if anc == "west" { line((p.at(0) + 0.1, p.at(1) - 0.02), (p.at(0) + dx - 0.06, p.at(1) + dy), stroke: 0.5pt + c.ink) }
    content((p.at(0) + dx, p.at(1) + dy), anchor: anc, lab(size: 8.5pt)[#name])
  }
  circle(P(R62 / 2, 0), radius: 0.08, fill: white, stroke: 1.2pt + c.ink)
  content((R62 / 2 * sx + 0.1, -0.12), anchor: "north-west", lab(size: 8.5pt)[約 3200 km])
})
