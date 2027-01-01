// 読み物第20巻の図（CeTZ）
// 曲線と矢印の長さは式から描く。式と、図に書いた数は checks/check_r20.py で確かめる。
// 色の意味は本編第20巻と同じ：磁場＝緑、電流＝橙、電場＝青、速度＝赤、力＝紫。熱＝灰色。
// 回路の部品と ⊙・⊗ の印は、本編の volumes/v20/circuit.typ から写したもの。
// 章のファイルからは、使う図の名前だけを import する（companion.typ の部品を上書きしないように）。

#import "@preview/cetz:0.5.3"
#import "/template/common/physics.typ": c
#import "/template/common/figs.typ": arr, curve, lab, xy-axes, fplot

// ── 部品 ───────────────────────────────────────────────
#let _uv(p, q) = {
  let (x0, y0) = p
  let (x1, y1) = q
  let len = calc.sqrt((x1 - x0) * (x1 - x0) + (y1 - y0) * (y1 - y0))
  ((x1 - x0) / len, (y1 - y0) / len, len)
}
#let _at(p, ux, uy, t, nx: 0, ny: 0, h: 0) = (p.at(0) + ux * t + nx * h, p.at(1) + uy * t + ny * h)
#let wire(p, q, col: c.ink, w: 0.8pt) = cetz.draw.line(p, q, stroke: (paint: col, thickness: w))
#let resistor(p, q, len: 0.6, amp: 0.1, n: 6, col: c.ink, w: 0.8pt) = {
  import cetz.draw: *
  let (ux, uy, total) = _uv(p, q)
  let (nx, ny) = (-uy, ux)
  let a = (total - len) / 2
  let pts = (p, _at(p, ux, uy, a))
  for k in range(n) {
    let sgn = if calc.even(k) { 1 } else { -1 }
    pts.push(_at(p, ux, uy, a + len * (k + 0.5) / n, nx: nx, ny: ny, h: amp * sgn))
  }
  pts.push(_at(p, ux, uy, a + len))
  pts.push(q)
  line(..pts, stroke: (paint: col, thickness: w))
}
#let inductor(p, q, len: 0.7, n: 4, col: c.ink, w: 0.8pt) = {
  import cetz.draw: *
  let (ux, uy, total) = _uv(p, q)
  let (nx, ny) = (-uy, ux)
  let a = (total - len) / 2
  let d = len / n
  let pts = (p, _at(p, ux, uy, a))
  for k in range(n) {
    let cen = a + d * (k + 0.5)
    for j in range(13) {
      let th = calc.pi * j / 12
      pts.push(_at(p, ux, uy, cen - calc.cos(th) * d / 2, nx: nx, ny: ny, h: calc.sin(th) * d / 2 * 1.3))
    }
  }
  pts.push(_at(p, ux, uy, a + len))
  pts.push(q)
  line(..pts, stroke: (paint: col, thickness: w))
}
#let capacitor(p, q, gap: 0.14, h: 0.42, col: c.ink, w: 0.8pt) = {
  import cetz.draw: *
  let (ux, uy, total) = _uv(p, q)
  let (nx, ny) = (-uy, ux)
  let m1 = total / 2 - gap / 2
  let m2 = total / 2 + gap / 2
  line(p, _at(p, ux, uy, m1), stroke: (paint: col, thickness: w))
  line(_at(p, ux, uy, m2), q, stroke: (paint: col, thickness: w))
  for m in (m1, m2) {
    line(_at(p, ux, uy, m, nx: nx, ny: ny, h: h / 2), _at(p, ux, uy, m, nx: nx, ny: ny, h: -h / 2), stroke: (paint: col, thickness: 1.4pt))
  }
}
// 電池：q の側の長い線が正の極
#let battery(p, q, gap: 0.12, h: 0.46, col: c.ink, w: 0.8pt) = {
  import cetz.draw: *
  let (ux, uy, total) = _uv(p, q)
  let (nx, ny) = (-uy, ux)
  let m1 = total / 2 - gap / 2
  let m2 = total / 2 + gap / 2
  line(p, _at(p, ux, uy, m1), stroke: (paint: col, thickness: w))
  line(_at(p, ux, uy, m2), q, stroke: (paint: col, thickness: w))
  line(_at(p, ux, uy, m1, nx: nx, ny: ny, h: h / 4), _at(p, ux, uy, m1, nx: nx, ny: ny, h: -h / 4), stroke: (paint: col, thickness: 1.8pt))
  line(_at(p, ux, uy, m2, nx: nx, ny: ny, h: h / 2), _at(p, ux, uy, m2, nx: nx, ny: ny, h: -h / 2), stroke: (paint: col, thickness: 1pt))
}
#let acsource(p, q, r: 0.22, col: c.ink, w: 0.8pt) = {
  import cetz.draw: *
  let (ux, uy, total) = _uv(p, q)
  let (nx, ny) = (-uy, ux)
  let mid = _at(p, ux, uy, total / 2)
  line(p, _at(p, ux, uy, total / 2 - r), stroke: (paint: col, thickness: w))
  line(_at(p, ux, uy, total / 2 + r), q, stroke: (paint: col, thickness: w))
  circle(mid, radius: r, stroke: (paint: col, thickness: w), fill: white)
  let pts = range(25).map(j => {
    let t = -0.65 * r + 1.3 * r * j / 24
    let hh = 0.38 * r * calc.sin(2 * calc.pi * j / 24)
    (mid.at(0) + t, mid.at(1) + hh)
  })
  line(..pts, stroke: (paint: col, thickness: w))
}
// 向きの印（⊙：紙面の裏から表、⊗：表から裏）
#let odot(p, r: 0.08, col: c.green) = {
  import cetz.draw: *
  circle(p, radius: r, fill: white, stroke: (paint: col, thickness: 0.8pt))
  circle(p, radius: r * 0.28, fill: col, stroke: none)
}
#let otimes(p, r: 0.08, col: c.green) = {
  import cetz.draw: *
  let (x, y) = p
  let e = r * 0.68
  circle(p, radius: r, fill: white, stroke: (paint: col, thickness: 0.8pt))
  line((x - e, y - e), (x + e, y + e), stroke: (paint: col, thickness: 0.8pt))
  line((x - e, y + e), (x + e, y - e), stroke: (paint: col, thickness: 0.8pt))
}
// 正の電荷
#let plus(p, r: 0.13) = {
  import cetz.draw: *
  let (x, y) = p
  circle(p, radius: r, fill: white, stroke: (paint: c.ink, thickness: 0.9pt))
  line((x - r * 0.55, y), (x + r * 0.55, y), stroke: (paint: c.ink, thickness: 0.9pt))
  line((x, y - r * 0.55), (x, y + r * 0.55), stroke: (paint: c.ink, thickness: 0.9pt))
}

// ── 見取り図（はじめに図0.1、おわりに図0.2）─────────────────
// route: true のとき、この巻でたどった道を、章の番号つきの太い線で重ねる
#let map-draw(route: false) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let node(p, w, h, body, col, fc) = {
    rect((p.at(0) - w, p.at(1) - h), (p.at(0) + w, p.at(1) + h), radius: 0.12, fill: fc, stroke: (paint: col, thickness: 1pt))
    content(p, text(size: 9.5pt, weight: "bold", fill: col, body))
  }
  let two(a, b, col) = align(center, { set par(leading: 0.45em, first-line-indent: 0em); text(size: 9pt, weight: "bold", fill: col, a); linebreak(); text(size: 8pt, fill: col, b) })
  let A = (1.2, 1.0)
  let B = (1.2, -1.0)
  let P = (5.0, 0)
  let E = (8.55, 0)
  let I = (12.15, 0)
  let UE = (4.0, -2.75)
  let UB = (9.0, -2.75)
  let H = (12.6, -2.75)
  let st = (paint: c.sub, thickness: 0.8pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  let mk2 = (start: "stealth", end: "stealth", fill: c.sub, scale: 0.5)
  let back = ((12.15, 0.42), (12.15, 1.45), (5.0, 1.45), (5.0, 0.42))
  if route {
    let rt = (paint: c.purple.transparentize(45%), thickness: 5pt, cap: "round", join: "round")
    line((2.4, 0.95), (3.7, 0.2), stroke: rt)
    line((2.4, -0.95), (3.7, -0.2), stroke: rt)
    line((6.3, 0), (7.6, 0), stroke: rt)
    line((9.5, 0), (11.35, 0), stroke: rt)
    line(..back, stroke: rt)
    line((11.65, -0.42), (10.0, -2.2), stroke: rt)
    line((5.55, -2.75), (7.45, -2.75), stroke: rt)
  }
  node(A, 1.2, 0.42, [回路が動く], c.red, c.red-l)
  node(B, 1.2, 0.42, [磁場が変わる], c.green, c.green-l)
  node(P, 1.3, 0.42, [磁束 $Phi$ が変わる], c.green, c.green-l)
  node(E, 0.95, 0.42, [起電力 $cal(E)$], c.ink, white)
  node(I, 0.8, 0.42, [電流 $I$], c.orange, c.orange-l)
  node(UB, 1.5, 0.55, two([磁場のエネルギー], [コイル], c.green), c.green, c.green-l)
  node(UE, 1.5, 0.55, two([電場のエネルギー], [コンデンサー], c.blue), c.blue, c.blue-l)
  node(H, 0.75, 0.55, two([熱], [抵抗], c.sub), c.sub, c.gray-l)
  content((1.2, 1.55), anchor: "south", lab(size: 8pt)[押すのは磁場の力])
  content((1.2, -1.55), anchor: "north", lab(size: 8pt)[押すのは誘導電場])
  line((2.48, 0.95), (3.62, 0.24), stroke: st, mark: mk)
  line((2.48, -0.95), (3.62, -0.24), stroke: st, mark: mk)
  line((6.38, 0), (7.52, 0), stroke: st, mark: mk)
  content((6.95, -0.1), anchor: "north", lab(size: 8pt)[減る割合])
  line((9.58, 0), (11.27, 0), stroke: st, mark: mk)
  content((10.42, -0.1), anchor: "north", lab(size: 8pt)[電荷を押す])
  line(..back.slice(0, 3), (5.0, 0.5), stroke: st, mark: mk)
  content((8.45, 1.55), anchor: "south", lab(size: 8.5pt)[変化を妨げる])
  line((11.58, -0.5), (10.07, -2.12), stroke: st, mark: mk)
  content((10.55, -1.25), anchor: "east", lab(size: 8pt)[たくわえる])
  line((12.3, -0.5), (12.55, -2.12), stroke: st, mark: mk)
  content((12.52, -1.25), anchor: "west", lab(size: 8pt)[失う])
  line((5.6, -2.75), (7.4, -2.75), stroke: st, mark: mk2)
  content((6.5, -2.63), anchor: "south", lab(size: 8pt)[行き来する])
  if route {
    let tag(p, n) = {
      circle(p, radius: 0.2, fill: c.purple, stroke: none)
      content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
    }
    tag((3.2, 0.95), 1)
    tag((3.2, -0.95), 2)
    tag((7.2, 1.77), 3)
    tag((11.15, -1.5), 4)
    tag((6.5, -3.05), 5)
  }
})
#let figmap = map-draw(route: false)
#let figmap2 = map-draw(route: true)

// ── 第1章 ─────────────────────────────────────────────
// 図1.1：レールの上を右へ動く棒を上から見た図。磁場は紙面の表から裏（⊗）。v × B は棒にそって上向き、電流は反時計回り、棒が受ける力は左向き
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let h = 2.2
  let xr = 4.0
  for xx in (0.8, 1.6, 2.4, 3.2, 5.6, 6.3) {
    for yy in (0.4, 1.1, 1.8) { otimes((xx, yy), r: 0.09) }
  }
  line((0, 0), (6.6, 0), stroke: (paint: c.ink, thickness: 1pt))
  line((0, h), (6.6, h), stroke: (paint: c.ink, thickness: 1pt))
  resistor((0, 0), (0, h), len: 0.9, amp: 0.14)
  content((-0.25, h / 2), anchor: "east", lab[抵抗 $R$])
  // 棒
  rect((xr - 0.17, -0.2), (xr + 0.17, h + 0.2), fill: c.gray-l, stroke: (paint: c.ink, thickness: 1pt), radius: 2pt)
  // 棒の中の電荷と、棒にそった力
  plus((xr, 0.55), r: 0.12)
  arr((xr, 0.7), (xr, 1.45), color: c.purple, w: 1.2pt, s: 0.5)
  content((xr + 0.27, 0.95), anchor: "west", lab(size: 8pt, fill: c.purple)[$q bold(v) times bold(B)$])
  // 速度と、棒全体が受ける力
  arr((xr + 0.2, h + 0.5), (xr + 1.4, h + 0.5), color: c.red, w: 1.3pt)
  content((xr + 1.48, h + 0.5), anchor: "west", lab(fill: c.red)[棒の速度 $bold(v)$])
  arr((xr - 0.2, -0.5), (xr - 1.1, -0.5), color: c.purple, w: 1.3pt)
  content((xr - 1.18, -0.5), anchor: "east", lab(fill: c.purple)[棒が受ける力])
  // 電流
  arr((2.4, h + 0.2), (1.4, h + 0.2), color: c.orange, w: 1.2pt, s: 0.5)
  content((1.9, h + 0.28), anchor: "south", lab(fill: c.orange)[電流 $I$])
  arr((0.6, -0.2), (1.5, -0.2), color: c.orange, w: 1.2pt, s: 0.5)
  // 長さと磁場
  line((6.85, 0), (6.85, h), stroke: (paint: c.sub, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.4))
  content((6.95, h / 2), anchor: "west", lab[$ell$])
  content((5.95, 1.45), lab(fill: c.green)[磁場 $bold(B)$])
})

// 図1.2：棒の中の正の電荷1個。棒といっしょの速度 v（右）と棒にそった速度 u（上）。
// v から来る力 qvB は上向き、u から来る力 quB は左向き。合わせた力は、合わせた速度に垂直
#let V12 = 1.5
#let U12 = 0.8
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let panel(ox, a, b, col, la, lb, lsum, title, sum-anchor) = {
    // a：横の分、b：縦の分
    let o = (ox, 0)
    rect((ox - 0.42, -1.0), (ox + 0.42, 2.0), fill: c.gray-l, stroke: (paint: c.line, thickness: 0.8pt), radius: 3pt)
    let e = (ox + a, b)
    line((ox + a, 0), e, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
    line((ox, b), e, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
    arr(o, (ox + a, 0), color: col, w: 1.1pt, s: 0.5)
    arr(o, (ox, b), color: col, w: 1.1pt, s: 0.5)
    arr(o, e, color: col, w: 2pt, s: 0.65)
    plus(o, r: 0.15)
    la
    lb
    lsum
    content((ox, -1.15), anchor: "north", lab(size: 8.5pt)[#title])
  }
  panel(0, V12, U12, c.red,
    content((0.52, -0.1), anchor: "north-west", lab(size: 8pt, fill: c.red)[$bold(v)$（棒といっしょ）]),
    content((-0.5, U12), anchor: "east", lab(size: 8pt, fill: c.red)[$bold(u)$（棒にそって）]),
    content((V12 + 0.08, U12 + 0.05), anchor: "west", lab(size: 8pt, fill: c.red)[合わせた速度]),
    [電荷の速度], "west")
  let ox = 7.4
  panel(ox, -U12, V12, c.purple,
    content((ox - U12 - 0.05, -0.08), anchor: "north-east", lab(size: 8pt, fill: c.purple)[$bold(u)$ から来る力（後ろ向き）]),
    content((ox + 0.5, V12), anchor: "west", lab(size: 8pt, fill: c.purple)[$bold(v)$ から来る力（棒にそって）]),
    content((ox - U12 - 0.1, V12 + 0.02), anchor: "east", lab(size: 8pt, fill: c.purple)[合わせた力]),
    [磁場から受ける力], "east")
})

// 図1.3：左＝棒が動くと、回路の長方形が帯の分だけ広がる（1 s に 3.0 m なら 1.5 m²）。右＝平行に動く輪では、囲む磁束が変わらない
#let fig13 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let h = 1.6
  // 左
  rect((0, 0), (2.4, h), fill: c.green-l, stroke: none)
  rect((2.4, 0), (4.2, h), fill: c.green.lighten(65%), stroke: (paint: c.green, thickness: 0.6pt, dash: "dashed"))
  for xx in (0.4, 1.0, 1.6) { for yy in (0.35, 0.8, 1.25) { otimes((xx, yy), r: 0.075) } }
  line((4.7, 0), (0, 0), stroke: (paint: c.ink, thickness: 1pt))
  line((0, h), (4.7, h), stroke: (paint: c.ink, thickness: 1pt))
  resistor((0, 0), (0, h), len: 0.7, amp: 0.12)
  line((2.4, -0.15), (2.4, h + 0.15), stroke: (paint: c.ink, thickness: 2.4pt))
  line((4.2, -0.15), (4.2, h + 0.15), stroke: (paint: c.ink, thickness: 2.4pt, dash: "densely-dashed"))
  content((3.3, h / 2), lab(size: 8pt)[1 s に増える\ $1.5$~m²])
  arr((2.4, h + 0.38), (4.2, h + 0.38), color: c.red, w: 1.2pt, s: 0.5)
  content((3.3, h + 0.46), anchor: "south", lab(size: 8pt, fill: c.red)[1 s に $3.0$~m])
  content((2.1, -0.35), anchor: "north", lab(size: 8.5pt)[棒が動く：磁束が変わる])
  // 右
  let ox = 6.9
  for xx in (0.25, 0.85, 1.45, 2.05, 2.65, 3.25, 3.85, 4.45) { for yy in (0.0, 0.53, 1.07, 1.6) { otimes((ox + xx, yy), r: 0.075) } }
  rect((ox + 0.55, 0.27), (ox + 2.35, 1.33), fill: c.green.transparentize(80%), stroke: (paint: c.ink, thickness: 1.8pt))
  rect((ox + 2.05, 0.27), (ox + 3.85, 1.33), fill: none, stroke: (paint: c.ink, thickness: 1pt, dash: "densely-dashed"))
  for xx in (0.55, 2.35) {
    arr((ox + xx, 0.45), (ox + xx, 1.2), color: c.purple, w: 1.4pt, s: 0.55)
  }
  arr((ox + 1.45, h + 0.38), (ox + 2.95, h + 0.38), color: c.red, w: 1.2pt, s: 0.5)
  content((ox + 2.2, h + 0.46), anchor: "south", lab(size: 8pt, fill: c.red)[向きを変えずに動く])
  content((ox + 2.3, -0.35), anchor: "north", lab(size: 8.5pt)[輪が平行に動く：磁束は変わらない])
})

// ── 磁石と輪（図2.1・図3.1）────────────────────────────────
// 水平な輪の上に、縦の棒磁石。down: 下の極の名前。
// cur: 上から見た電流の向き（1 = 反時計回り ＝ 手前で左から右、−1 = 時計回り）
// vm・vr・fm: 磁石の速度・輪の速度・磁石が受ける力の向き（1 上、−1 下、0 なし）
#let magring(ox, down: "N", cur: 1, vm: 0, vr: 0, fm: 0, ind: true, cap: [], sub: none, vlab: true) = {
  import cetz.draw: *
  let (rx, ry) = (0.98, 0.27)
  let pt(t) = (ox + rx * calc.cos(t), ry * calc.sin(t))
  let up = if down == "N" { "S" } else { "N" }
  let fc(n) = if n == "N" { c.sub.lighten(55%) } else { white }
  rect((ox - 0.22, 1.0), (ox + 0.22, 1.65), fill: fc(down), stroke: (paint: c.ink, thickness: 0.8pt))
  rect((ox - 0.22, 1.65), (ox + 0.22, 2.3), fill: fc(up), stroke: (paint: c.ink, thickness: 0.8pt))
  content((ox, 1.32), lab(size: 8.5pt)[#down])
  content((ox, 1.98), lab(size: 8.5pt)[#up])
  // 磁石の磁場（N が下なら下向き）
  for xx in (-0.32, 0.0, 0.32) {
    let (p, q) = ((ox + xx * 0.8, 0.9), (ox + xx * 1.35, 0.42))
    if down == "N" { arr(p, q, color: c.green, w: 0.9pt, s: 0.42) } else { arr(q, p, color: c.green, w: 0.9pt, s: 0.42) }
  }
  // 奥の弧、誘導電流の磁場（破線）、手前の弧
  let ost = (paint: c.orange, thickness: 1.5pt)
  line(..range(37).map(i => pt(calc.pi * i / 36)), stroke: ost)
  if ind {
    let (y0, y1) = if cur > 0 { (-0.85, -0.02) } else { (-0.02, -0.85) }
    line((ox, y0), (ox, y1), stroke: (paint: c.green, thickness: 1.1pt, dash: "densely-dashed"), mark: (end: "stealth", fill: c.green, scale: 0.5))
  }
  line(..range(37).map(i => pt(calc.pi + calc.pi * i / 36)), stroke: ost)
  for t in (-2.2, -0.75) {
    let d = 0.17 * cur
    arr(pt(t - d), pt(t + d), color: c.orange, w: 1.5pt, s: 0.55)
  }
  if vm != 0 {
    arr((ox - 0.55, 1.65 - 0.4 * vm), (ox - 0.55, 1.65 + 0.4 * vm), color: c.red, w: 1.3pt, s: 0.55)
    if vlab { content((ox - 0.63, 1.65), anchor: "east", lab(size: 8pt, fill: c.red)[動き]) }
  }
  if vr != 0 {
    arr((ox - rx - 0.25, -0.4 * vr), (ox - rx - 0.25, 0.4 * vr), color: c.red, w: 1.3pt, s: 0.55)
    if vlab { content((ox - rx - 0.33, 0), anchor: "east", lab(size: 8pt, fill: c.red)[動き]) }
  }
  if fm != 0 {
    arr((ox + 0.55, 1.65 - 0.4 * fm), (ox + 0.55, 1.65 + 0.4 * fm), color: c.purple, w: 1.3pt, s: 0.55)
    if vlab { content((ox + 0.63, 1.65), anchor: "west", lab(size: 8pt, fill: c.purple)[力]) }
  }
  content((ox, 2.45), anchor: "south", text(size: 8.5pt, weight: "bold", cap))
  if sub != none { content((ox, -1.0), anchor: "north", lab(size: 8.5pt)[#sub]) }
}

// ── 第2章 ─────────────────────────────────────────────
// 図2.1：輪が磁石へ近づく場合と、磁石が輪へ近づく場合。同じ電流が流れる
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  magring(0, cur: 1, vr: 1, ind: false, cap: [輪を近づける])
  magring(5.6, cur: 1, vm: -1, ind: false, cap: [磁石を近づける])
  content((0, -0.6), anchor: "north", lab(size: 8.5pt)[電荷を押すのは、磁場の力])
  content((5.6, -0.6), anchor: "north", lab(size: 8.5pt)[電荷を押すのは、何？])
  content((1.12, -0.05), anchor: "west", lab(size: 8.5pt, fill: c.orange)[電流])
  content((6.72, -0.05), anchor: "west", lab(size: 8.5pt, fill: c.orange)[同じ電流])
})

// 図2.2：半径 2.0 cm のソレノイドの中の磁場が、1 s に 0.40 T の割合で大きくなるときの誘導電場。
// 左：軸の向きから見た図（矢印の長さは大きさに比例。磁場は紙面の裏から表で、増えているので電場は時計回り）
// 右：軸からの距離 r（cm）と、電場の大きさ（mV/m）。中では 2.0 r、外では 8.0/r
#let E22(r) = if r <= 2 { 2.0 * r } else { 8.0 / r }
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.4   // 1 cm を 0.4 cm で描く
  circle((0, 0), radius: 2 * s, fill: c.green.lighten(85%), stroke: (paint: c.orange, thickness: 1.6pt))
  for p in ((0, 0), (0.52, 0.2), (-0.52, -0.2), (0.12, 0.55), (-0.12, -0.55)) { odot(p, r: 0.075) }
  for r in (1.0, 2.0, 3.3, 5.0) {
    let len = E22(r) * 0.24        // 弧の長さ（cm）が大きさに比例
    let dth = len / (r * s) * 1rad
    let sts = if r < 2 { (90deg, 270deg) } else if r < 3 { (90deg, 210deg, 330deg) } else if r < 4 { (30deg, 150deg, 270deg) } else { (90deg, 162deg, 234deg, 306deg, 18deg) }
    for t in sts {
      arc((0, 0), start: t + dth / 2, stop: t - dth / 2, radius: r * s, anchor: "origin", stroke: (paint: c.blue, thickness: 1.2pt), mark: (end: "stealth", fill: c.blue, scale: 0.5))
    }
  }
  content((-1.32, -0.62), anchor: "east", lab(size: 8pt, fill: c.orange)[巻き線])
  line((-1.28, -0.6), (-0.76, -0.27), stroke: (paint: c.orange, thickness: 0.5pt))
  content((-0.75, 1.75), anchor: "south-east", lab(size: 8pt, fill: c.blue)[誘導電場])
  group({
    translate((3.75, -1.55))
    let sx = 0.54
    let sy = 0.68
    rect((0, 0), (2 * sx, 4.45 * sy), fill: c.green.lighten(85%), stroke: none)
    xy-axes(x1: 10.3, y1: 4.5, sx: sx, sy: sy, xt: (1, 2, 5, 10), yt: (1, 2, 3, 4), xl: [軸からの距離（cm）], yl: [電場の大きさ（mV/m）])
    fplot(E22, 0, 2, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.4pt))
    fplot(E22, 2, 10.3, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.4pt))
    for r in (1, 2, 5, 10) { circle((r * sx, E22(r) * sy), radius: 0.06, fill: c.blue, stroke: none) }
    content((1 * sx, 4.6 * sy), anchor: "north", lab(size: 8pt, fill: c.green)[中])
    content((6.0 * sx, 2.35 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[外では反比例])
  })
})

// 図2.3：ソレノイドを囲む輪と、囲まない輪。囲めば、形や大きさによらず 0.50 mV、囲まなければ 0
#let fig23 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sol(o) = {
    circle(o, radius: 0.55, fill: c.green.lighten(80%), stroke: (paint: c.orange, thickness: 1.6pt))
    for (x, y) in ((0, 0), (0.28, 0.14), (-0.28, -0.14), (-0.12, 0.3), (0.12, -0.3)) { odot((o.at(0) + x, o.at(1) + y), r: 0.07) }
  }
  let ringst = (paint: c.ink, thickness: 1.8pt)
  let cap(x, a, b) = {
    content((x, -1.55), anchor: "north", lab(size: 8.5pt)[#a])
    content((x, -1.97), anchor: "north", text(size: 9.5pt, weight: "bold", b))
  }
  // 丸い輪
  sol((0, 0))
  circle((0, 0), radius: 1.3, stroke: ringst)
  for t in (45deg, 135deg, 225deg, 315deg) {
    arc((0, 0), start: t + 9deg, stop: t - 9deg, radius: 1.12, anchor: "origin", stroke: (paint: c.blue, thickness: 1.2pt), mark: (end: "stealth", fill: c.blue, scale: 0.5))
  }
  cap(0, [丸い輪], [0.50 mV])
  // いびつな輪
  let ox = 4.4
  sol((ox - 0.35, -0.1))
  let g(t) = {
    let r = 1.35 + 0.22 * calc.cos(2 * t) + 0.16 * calc.sin(3 * t)
    (ox + r * calc.cos(t), 0.92 * r * calc.sin(t))
  }
  line(..range(73).map(i => g(2 * calc.pi * i / 72)), close: true, stroke: ringst)
  cap(ox, [いびつな輪], [0.50 mV])
  // 囲まない輪
  let oy = 8.4
  sol((oy, 0))
  circle((oy + 1.55, 0), radius: 0.85, stroke: ringst)
  cap(oy + 0.75, [囲まない輪], [0])
})

// ── 第3章 ─────────────────────────────────────────────
// 図3.1：4つの場合。電流の向き（上から見て）と、磁石が受ける力
#let fig31 = cetz.canvas(length: 1cm, {
  magring(0, down: "N", cur: 1, vm: -1, fm: 1, cap: [N 極を近づける], sub: [押し返す])
  magring(3.55, down: "N", cur: -1, vm: 1, fm: -1, cap: [N 極を遠ざける], sub: [引きとめる], vlab: false)
  magring(7.1, down: "S", cur: -1, vm: -1, fm: 1, cap: [S 極を近づける], sub: [押し返す], vlab: false)
  magring(10.65, down: "S", cur: 1, vm: 1, fm: -1, cap: [S 極を遠ざける], sub: [引きとめる], vlab: false)
})

// 図3.2：手を放した棒（質量 0.020 kg、はじめ 3.0 m/s、時間の目安 1.2 s）。左：速さ。右：運動エネルギーと出た熱（合計 0.090 J）
#let V32(t) = 3.0 * calc.exp(-t / 1.2)
#let K32(t) = 0.5 * 0.020 * V32(t) * V32(t)
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.0, 0.74)
  xy-axes(x1: 4.6, y1: 3.1, sx: sx, sy: sy, xt: (1, 2, 3, 4), yt: (1, 2, 3), xl: [$t$（s）], yl: [棒の速さ（m/s）])
  line((0, 3 * sy), (1.2 * sx, 0), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"))
  line((1.2 * sx, 0), (1.2 * sx, V32(1.2) * sy), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  fplot(V32, 0, 4.6, sx: sx, sy: sy, stroke: (paint: c.red, thickness: 1.4pt))
  circle((1.2 * sx, V32(1.2) * sy), radius: 0.07, fill: c.red, stroke: none)
  content((1.2 * sx + 0.12, V32(1.2) * sy + 0.08), anchor: "south-west", lab(size: 8pt, fill: c.red)[1.2 s 後に 1.1 m/s（37%）])
  // 右：帯グラフ
  group({
    translate((8.1, 0))
    let H = 2.2   // 0.090 J の高さ
    let w = 0.62
    for (k, t, name) in ((0, 0.0, [0]), (1, 0.6, [0.6]), (2, 1.2, [1.2]), (3, 2.4, [2.4])) {
      let x = 0.35 + k * 1.05
      let hk = K32(t) / 0.090 * H
      rect((x, hk), (x + w, H), fill: c.sub.lighten(65%), stroke: (paint: c.sub, thickness: 0.8pt))
      if hk > 0.01 { rect((x, 0), (x + w, hk), fill: c.red.lighten(55%), stroke: (paint: c.red, thickness: 0.8pt)) }
      content((x + w / 2, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[#name])
    }
    line((0, 0), (4.6, 0), stroke: (paint: c.sub, thickness: 0.6pt))
    content((4.66, -0.0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$（s）])
    content((0.1, H + 0.12), anchor: "south-west", lab(size: 8pt)[合計はいつも 0.090 J])
    content((4.25, H * 0.62), anchor: "west", lab(size: 8pt, fill: c.sub)[出た熱])
    content((0.25, H / 2), anchor: "east", lab(size: 8pt, fill: c.red, w: 1.6cm, al: right)[運動\ エネルギー])
  })
})

// 図3.3：厚い板の大きな渦と、10枚に分けた板の細い渦。磁場は紙面の裏から表で、増えている（渦は時計回り）
#let fig33 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let hh = 1.12
  let eddy(x0, w, loops, th) = {
    for (u, v) in loops {
      let (l, r) = (x0 + w / 2 - u, x0 + w / 2 + u)
      line((l, -v), (l, v), (r, v), (r, -v), close: true, stroke: (paint: c.orange, thickness: th))
    }
  }
  // 厚い板
  let W = 2.6
  rect((0, -hh), (W, hh), fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.8pt))
  eddy(0, W, ((1.05, 0.94), (0.65, 0.66), (0.28, 0.36)), 1.5pt)
  for u in (1.05, 0.65) {
    arr((W / 2 - u, -0.18), (W / 2 - u, 0.2), color: c.orange, w: 1.5pt, s: 0.55)
    arr((W / 2 + u, 0.18), (W / 2 + u, -0.2), color: c.orange, w: 1.5pt, s: 0.55)
  }
  for y in (-0.85, 0, 0.85) { odot((-0.35, y), r: 0.09); odot((W + 0.35, y), r: 0.09) }
  content((W / 2, -hh - 0.15), anchor: "north", lab(size: 8.5pt)[厚い板1枚（左右の幅が厚さ）])
  content((W / 2, hh + 0.12), anchor: "south", lab(size: 8pt, fill: c.orange)[大きな渦])
  // 薄い板10枚
  let ox = 5.6
  let w = 0.26
  let g = 0.1
  for k in range(10) {
    let x = ox + k * (w + g)
    rect((x, -hh), (x + w, hh), fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.8pt))
    eddy(x, w, ((0.065, 1.0),), 0.6pt)
  }
  let tot = 10 * w + 9 * g
  for y in (-0.85, 0, 0.85) { odot((ox - 0.35, y), r: 0.09); odot((ox + tot + 0.35, y), r: 0.09) }
  content((ox + tot / 2, -hh - 0.15), anchor: "north", lab(size: 8.5pt)[薄い板10枚（あいだは電気を通さない膜）])
  content((ox + tot / 2, hh + 0.12), anchor: "south", lab(size: 8pt, fill: c.orange)[細くて弱い渦])
  content((ox + tot + 0.55, 0.85), anchor: "west", lab(size: 8pt, fill: c.green)[磁場])
})

// ── 第4章 ─────────────────────────────────────────────
// 図4.1：1巻きの回路を正面から見る。×は紙面の奥を向く磁場。
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for (x, on) in ((0, true), (6, false)) {
    content((x, 1.53), lab(if on [電池をつないだとき] else [電池を外して少し後]))
    let a = x - 2.08
    let b = x + 2.08
    let stroke-wire = 1pt + c.ink
    line((a, 0.11), (a, 1), (b, 1), stroke: stroke-wire)
    resistor((b, 1), (b, -1), len: 0.83, w: 1pt)
    line((b, -1), (a, -1), (a, -0.11), stroke: stroke-wire)
    if on {
      line((a - 0.35, 0.11), (a + 0.35, 0.11), stroke: stroke-wire)
      line((a - 0.19, -0.11), (a + 0.19, -0.11), stroke: 2pt + c.ink)
      content((a - 0.32, 0.37), lab[$+$])
      content((a - 0.32, -0.37), lab[$-$])
    } else {
      line((a, 0.12), (a, -0.12), stroke: stroke-wire)
      arr((a + 0.38, -0.5), (a + 0.38, 0.48), color: c.blue, w: 1.3pt)
    }
    let w = if on { 1.65 } else { 0.55 }
    arr((x - w / 2, 1), (x + w / 2, 1), color: c.orange, w: 1.35pt)
    arr((x + w / 2, -1), (x - w / 2, -1), color: c.orange, w: 1.35pt)
    for i in range(-1, 2) {
      for j in (if on { (-1, 0, 1) } else { (0,) }) {
        let u = x + 0.77 * i
        let v = 0.48 * j
        for sign in (-1, 1) {
          line((u - 0.09, v - sign * 0.09), (u + 0.09, v + sign * 0.09), stroke: 0.9pt + c.green)
        }
      }
    }
    content((x, -1.47), lab(fill: if on { c.orange } else { c.blue }, if on [電流は一定] else [誘導起電力は電流と同じ向き]))
  }
})

// 図4.2：10 V の電池、5.0 Ω、0.50 H。上：回路。下：電流（最後の値 2.0 A、時定数 0.10 s）
#let I41a(t) = 2.0 * (1 - calc.exp(-t / 0.10))
#let I41b(t) = 2.0 * calc.exp(-t / 0.10)
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (w0, h0) = (3.0, 1.45)
  // 左の回路
  let left = 0.6
  group({
    translate((left, 3.3))
    battery((0, 0), (0, h0), h: 0.6)
    content((-0.4, h0 / 2), anchor: "east", lab(size: 8pt)[10 V])
    resistor((0, h0), (w0, h0), len: 0.8, amp: 0.12)
    content((w0 / 2, h0 + 0.18), anchor: "south", lab(size: 8pt)[$5.0 thin Omega$])
    inductor((w0, h0), (w0, 0), len: 0.95, n: 4)
    content((w0 + 0.28, h0 / 2), anchor: "west", lab(size: 8pt)[0.50 H])
    wire((w0, 0), (0, 0))
    arr((1.85, -0.18), (1.15, -0.18), color: c.orange, w: 1.1pt, s: 0.5)
    content((1.5, 0.1), anchor: "south", lab(size: 8pt, fill: c.orange)[電流])
    content((w0 / 2, h0 + 0.68), anchor: "south", text(size: 8.5pt, weight: "bold")[電池につなぐ])
  })
  let ox = 7.4
  group({
    translate((ox + left, 3.3))
    wire((0, 0), (0, h0))
    resistor((0, h0), (w0, h0), len: 0.8, amp: 0.12)
    content((w0 / 2, h0 + 0.18), anchor: "south", lab(size: 8pt)[$5.0 thin Omega$])
    inductor((w0, h0), (w0, 0), len: 0.95, n: 4)
    content((w0 + 0.28, h0 / 2), anchor: "west", lab(size: 8pt)[0.50 H])
    wire((w0, 0), (0, 0))
    arr((1.85, -0.18), (1.15, -0.18), color: c.orange, w: 1.1pt, s: 0.5)
    content((1.5, 0.1), anchor: "south", lab(size: 8pt, fill: c.orange)[電流])
    content((w0 / 2, h0 + 0.68), anchor: "south", text(size: 8.5pt, weight: "bold")[電池を外し、抵抗だけで閉じる])
  })
  let (sx, sy) = (9.0, 0.95)
  for (o, f, y1, name, anc, dy) in ((0, I41a, 1.264, [1.3 A（63%）], "north-west", -0.06), (ox, I41b, 0.736, [0.74 A（37%）], "south-west", 0.06)) {
    group({
      translate((o, 0))
      xy-axes(x1: 0.45, y1: 2.15, sx: sx, sy: sy, xt: (0.1, 0.2, 0.3, 0.4), yt: (1, 2), xl: [$t$（s）], yl: [$I$（A）])
      line((0, 2 * sy), (0.45 * sx, 2 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
      if o == 0 { line((0, 0), (0.1 * sx, 2 * sy), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed")) } else { line((0, 2 * sy), (0.1 * sx, 0), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed")) }
      line((0.1 * sx, 0), (0.1 * sx, y1 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
      fplot(f, 0, 0.45, sx: sx, sy: sy, stroke: (paint: c.orange, thickness: 1.4pt))
      circle((0.1 * sx, y1 * sy), radius: 0.07, fill: c.orange, stroke: none)
      content((0.1 * sx + 0.1, y1 * sy + dy), anchor: anc, lab(size: 8pt, fill: c.orange)[#name])
    })
  }
})

// 図4.3：同軸ケーブルの断面。電流は2つの管だけを流れ、磁場とそのエネルギー（緑の濃さ。1/s² に比例）はあいだの空間にある
#let fig43 = cetz.canvas(length: 1.25cm, {
  import cetz.draw: *
  let (ra, rb) = (0.34, 1.35)
  let nring = 24
  for k in range(nring) {
    let r1 = rb - (rb - ra) * k / nring
    let sm = (r1 + rb - (rb - ra) * (k + 1) / nring) / 2
    let dens = calc.pow(ra / sm, 2)
    circle((0, 0), radius: r1, fill: c.green.lighten(100% - 75% * dens), stroke: none)
  }
  circle((0, 0), radius: ra, fill: white, stroke: (paint: c.orange, thickness: 1.8pt))
  circle((0, 0), radius: rb, stroke: (paint: c.orange, thickness: 1.8pt))
  for (ang, r) in ((70deg, 0.62), (190deg, 0.62), (310deg, 0.62), (30deg, 1.02), (150deg, 1.02), (270deg, 1.02)) {
    arc((0, 0), start: ang, stop: ang + 28deg, radius: r, anchor: "origin", stroke: (paint: c.green.darken(20%), thickness: 1pt), mark: (end: "stealth", fill: c.green.darken(20%), scale: 0.5))
  }
  for ang in (0deg, 90deg, 180deg, 270deg) { odot((ra * calc.cos(ang), ra * calc.sin(ang)), r: 0.075, col: c.orange) }
  for ang in range(8).map(i => i * 45deg + 22.5deg) { otimes((rb * calc.cos(ang), rb * calc.sin(ang)), r: 0.075, col: c.orange) }
  line((0.32, 0.12), (2.0, 0.95), stroke: (paint: c.orange, thickness: 0.5pt))
  content((2.05, 0.95), anchor: "west", lab(size: 8pt, fill: c.orange)[内の管：電流は手前へ])
  line((1.33, 0.2), (2.0, 0.35), stroke: (paint: c.orange, thickness: 0.5pt))
  content((2.05, 0.35), anchor: "west", lab(size: 8pt, fill: c.orange)[外の管：電流は奥へ])
  line((0.75, -0.35), (2.0, -0.45), stroke: (paint: c.green, thickness: 0.5pt))
  content((2.05, -0.45), anchor: "west", lab(size: 8pt, fill: c.green)[あいだの空間：磁場と、そのエネルギー])
})

// ── 第5章 ─────────────────────────────────────────────
// 図5.1：4分の1周期ごとの、回路とばね。q は上の極板の電荷（位置 x に対応）、I は上の極板へ流れこむ電流（速度に対応）
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (w0, h0) = (1.75, 1.5)
  let step = 3.55
  let names = ([① はじめ], [② 4分の1周期], [③ 2分の1周期], [④ 4分の3周期])
  for k in range(4) {
    let ox = k * step
    content((ox + w0 / 2, h0 + 0.62), anchor: "south", text(size: 8.5pt, weight: "bold", names.at(k)))
    // 回路
    capacitor((ox, 0), (ox, h0), gap: 0.36, h: 0.72)
    wire((ox, h0), (ox + w0, h0))
    inductor((ox + w0, h0), (ox + w0, 0), len: 0.9, n: 4)
    wire((ox + w0, 0), (ox, 0))
    if calc.even(k) {
      let s = if k == 0 { 1 } else { -1 }
      for xx in (-0.2, 0, 0.2) { arr((ox + xx, h0 / 2 + 0.16 * s), (ox + xx, h0 / 2 - 0.16 * s), color: c.blue, w: 1pt, s: 0.4) }
      let (t, b) = if k == 0 { ($+$, $-$) } else { ($-$, $+$) }
      content((ox + 0.44, h0 / 2 + 0.3), lab(size: 9pt)[#t])
      content((ox + 0.44, h0 / 2 - 0.3), lab(size: 9pt)[#b])
    } else {
      // ②では上の極板から出て時計回り、④では反時計回り
      let s = if k == 1 { 1 } else { -1 }
      arr((ox + w0 / 2 - 0.35 * s, h0 + 0.18), (ox + w0 / 2 + 0.35 * s, h0 + 0.18), color: c.orange, w: 1.3pt, s: 0.55)
      arr((ox + w0 / 2 + 0.35 * s, -0.18), (ox + w0 / 2 - 0.35 * s, -0.18), color: c.orange, w: 1.3pt, s: 0.55)
      arr((ox + w0 + 0.38, h0 / 2 + 0.45 * s), (ox + w0 + 0.38, h0 / 2 - 0.45 * s), color: c.green, w: 1.6pt, s: 0.6)
    }
    // ばね（壁は左。つり合いの位置は点線）
    let y = -1.35
    let xw = ox - 0.45
    let xe = ox + 0.95
    let X = if k == 0 { 0.55 } else if k == 2 { -0.55 } else { 0 }
    line((xw, y - 0.3), (xw, y + 0.3), stroke: (paint: c.ink, thickness: 1.4pt))
    line((xe, y - 0.42), (xe, y + 0.42), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
    let xm = xe + X
    let L = xm - 0.2 - xw
    let pts = ((xw, y),)
    for j in range(8) { pts.push((xw + L * (0.12 + 0.76 * (j + 0.5) / 8), y + (if calc.even(j) { 0.11 } else { -0.11 }))) }
    pts.push((xm - 0.2, y))
    line(..pts, stroke: (paint: c.ink, thickness: 0.8pt))
    rect((xm - 0.2, y - 0.2), (xm + 0.2, y + 0.2), fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.9pt))
    if k == 1 { arr((xm - 0.25, y + 0.38), (xm - 0.95, y + 0.38), color: c.red, w: 1.3pt, s: 0.55) }
    if k == 3 { arr((xm + 0.25, y + 0.38), (xm + 0.95, y + 0.38), color: c.red, w: 1.3pt, s: 0.55) }
    let cap = if calc.even(k) { [電場に全部] } else { [磁場に全部] }
    content((ox + w0 / 2, -1.95), anchor: "north", lab(size: 8.5pt, fill: if calc.even(k) { c.blue } else { c.green })[#cap])
  }
})

// 図5.2：0.10 H と 10 μF（ω₀ = 1000 rad/s）、はじめ 10 V（0.50 mJ）。
// 左：抵抗なし、1周期（6.3 ms）。右：抵抗 10 Ω、30 ms。青が電場、緑が磁場のエネルギー、灰色が出た熱。
#let UE52(t) = 0.5 * calc.pow(calc.cos(1.0 * t), 2)       // t は ms、値は mJ
#let g52 = 0.1                                             // γ = R/L = 100 /s（1/ms で 0.1）
#let w52 = calc.sqrt(1 - g52 * g52 / 4)
#let UE52b(t) = 0.5 * calc.exp(-g52 * t) * calc.pow(calc.cos(w52 * t) + g52 / (2 * w52) * calc.sin(w52 * t), 2)
#let UB52b(t) = 0.5 * calc.exp(-g52 * t) * calc.pow(calc.sin(w52 * t) / w52, 2)
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sy = 4.6
  let area(lo, hi, t1, sx, n, fc, sc) = {
    let up = range(n + 1).map(i => { let t = t1 * i / n; (t * sx, hi(t) * sy) })
    let dn = range(n + 1).map(i => { let t = t1 * (n - i) / n; (t * sx, lo(t) * sy) })
    line(..up, ..dn, close: true, fill: fc, stroke: (paint: sc, thickness: 0.6pt))
  }
  let zero(t) = 0
  let full(t) = 0.5
  // 左
  let (sx, T) = (0.72, 2 * calc.pi)
  area(UE52, full, T, sx, 90, c.green.lighten(65%), c.green)
  area(zero, UE52, T, sx, 90, c.blue.lighten(65%), c.blue)
  xy-axes(x1: 6.4, y1: 0.55, sx: sx, sy: sy, xt: (2, 4, 6), yt: (), xl: [$t$（ms）], yl: [エネルギー（mJ）])
  line((-0.06, 0.5 * sy), (0.06, 0.5 * sy), stroke: (paint: c.sub, thickness: 0.5pt))
  content((-0.12, 0.5 * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$0.5$])
  content((calc.pi / 2 * sx, 0.3 * sy), lab(size: 8.5pt, fill: c.green)[磁場])
  content((calc.pi * 1.5 * sx, 0.3 * sy), lab(size: 8.5pt, fill: c.green)[磁場])
  content((calc.pi * sx, 0.17 * sy), lab(size: 8.5pt, fill: c.blue)[電場])
  content((3.2 * sx, -0.62), anchor: "north", lab(size: 8.5pt)[抵抗なし：合計は変わらない])
  // 右
  group({
    translate((7.0, 0))
    let sx = 0.175
    let tot(t) = UE52b(t) + UB52b(t)
    rect((0, 0), (30 * sx, 0.5 * sy), fill: c.sub.lighten(75%), stroke: none)
    area(UE52b, tot, 30, sx, 360, c.green.lighten(65%), c.green)
    area(zero, UE52b, 30, sx, 360, c.blue.lighten(65%), c.blue)
    xy-axes(x1: 30, y1: 0.55, sx: sx, sy: sy, xt: (10, 20, 30), yt: (), xl: [$t$（ms）], yl: [エネルギー（mJ）])
    line((-0.06, 0.5 * sy), (0.06, 0.5 * sy), stroke: (paint: c.sub, thickness: 0.5pt))
    content((-0.12, 0.5 * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$0.5$])
    content((19 * sx, 0.33 * sy), lab(size: 8.5pt, fill: c.sub)[抵抗で出た熱])
    content((15 * sx, -0.62), anchor: "north", lab(size: 8.5pt)[$10 thin Omega$ の抵抗あり：熱に変わっていく])
  })
})

// 図5.3：左：交流の電源につないだ回路。右：電源がする仕事率の平均（それぞれ、共鳴のときの値を1とする）。
// 1/(1 + Q²(ω/ω₀ − ω₀/ω)²)、ω₀ = 1000 rad/s。Q = 10（実線）と Q = 3（破線）
#let P53(w, Q) = 1 / (1 + Q * Q * calc.pow(w / 1000 - 1000 / w, 2))
#let fig53 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (w0, h0) = (2.3, 1.5)
  group({
    translate((0, 0.55))
    acsource((0, 0), (0, h0), r: 0.27)
    content((-0.36, h0 / 2), anchor: "east", lab(size: 8pt)[交流])
    resistor((0, h0), (w0, h0), len: 0.8, amp: 0.12)
    content((w0 / 2, h0 + 0.18), anchor: "south", lab(size: 8pt)[$R$])
    inductor((w0, h0), (w0, 0), len: 0.95, n: 4)
    content((w0 + 0.28, h0 / 2), anchor: "west", lab(size: 8pt)[$L$])
    capacitor((w0, 0), (0, 0), gap: 0.18, h: 0.55)
    content((w0 / 2, -0.36), anchor: "north", lab(size: 8pt)[$C$])
  })
  group({
    translate((4.9, 0))
    let sx = 0.0062
    let sy = 2.3
    let X(w) = (w - 400) * sx
    let st = (paint: c.sub, thickness: 0.5pt)
    line((-0.15, 0), (X(1650), 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((0, -0.15), (0, 1.15 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((X(1000), -0.5), anchor: "north", lab(size: 8pt, fill: c.sub)[電源の角振動数 $omega$（rad/s）])
    content((0, 1.15 * sy + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[仕事率の平均])
    for w in (500, 1000, 1500) {
      line((X(w), -0.06), (X(w), 0.06), stroke: st)
      content((X(w), -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$#w$])
    }
    for (y, n) in ((0.5, [$0.5$]), (1, [$1$])) {
      line((-0.06, y * sy), (0.06, y * sy), stroke: st)
      content((-0.12, y * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[#n])
    }
    curve(w => (X(w), P53(w, 3) * sy), 420, 1600, n: 160, stroke: (paint: c.sub, thickness: 1.2pt, dash: "dashed"))
    curve(w => (X(w), P53(w, 10) * sy), 420, 1600, n: 300, stroke: (paint: c.orange, thickness: 1.5pt))
    let half(Q, s) = 1000 * (s / (2 * Q) + calc.sqrt(1 / (4 * Q * Q) + 1))
    line((X(half(10, -1)), 0.5 * sy), (X(half(10, 1)), 0.5 * sy), stroke: (paint: c.orange, thickness: 0.8pt), mark: (start: "stealth", end: "stealth", fill: c.orange, scale: 0.35))
    content((X(1080), 0.93 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$Q = 10$（幅 100 rad/s）])
    content((X(1225), 0.5 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[$Q = 3$（幅約330 rad/s）])
  })
})
