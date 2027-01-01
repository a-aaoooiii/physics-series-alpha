// 読み物 第2巻の図（CeTZ）
// 曲線はすべて式から描く。式と、図に書いた数は checks/check_r02.py で確かめる。
// 色の意味（章をまたいで変えない）：もとの関数・縦の位置（sin）＝青、横の位置・影（cos）＝橙、
// 近似した式（接線・多項式・θ）＝赤、近似のずれ＝紫、点や複素数の矢印＝墨、直角に回した矢印（速度、i をかけたもの）＝緑。
// 章のファイルからは、使う図の名前だけを import する（companion.typ の部品を上書きしないように）。

#import "@preview/cetz:0.5.3"
#import "/template/common/physics.typ": c, ii, ee
#import "/template/common/figs.typ": arr, curve, lab, xy-axes, fplot

// ── 見取り図（はじめに 図0.1、おわりに 図0.2）─────────────────
// route: true のとき、この巻でたどった道を、章の番号つきの太い線で重ねる
#let map-draw(route: false) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let hh = 0.58
  let node(p, w, title, sub, col, fc) = {
    rect((p.at(0) - w, p.at(1) - hh), (p.at(0) + w, p.at(1) + hh), radius: 0.12, fill: fc, stroke: (paint: col, thickness: 1pt))
    content((p.at(0), p.at(1) + 0.2), text(size: 9.5pt, weight: "bold", fill: col, title))
    content((p.at(0), p.at(1) - 0.24), text(size: 8pt, fill: c.ink, sub))
  }
  let A = (0, 0)
  let D = (5.5, 0)
  let F = (11.0, 0)
  let B = (1.3, -2.9)
  let E = (5.5, -2.9)
  let C = (9.7, -2.9)
  let (wa, wd, wf, wb, we, wc) = (1.4, 1.45, 1.5, 1.25, 1.4, 1.25)
  let st = (paint: c.sub, thickness: 0.8pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  let ln = (
    ((A.at(0) + wa, 0), (D.at(0) - wd, 0)),
    ((D.at(0) + wd, 0), (F.at(0) - wf, 0)),
    ((B.at(0) + 0.5, B.at(1) + hh), (D.at(0) - 1.0, -hh)),
    ((C.at(0) - 0.5, C.at(1) + hh), (D.at(0) + 1.0, -hh)),
    ((D.at(0), -hh), (E.at(0), E.at(1) + hh)),
    ((B.at(0) + wb, B.at(1)), (E.at(0) - we, E.at(1))),
    ((E.at(0) + we, E.at(1)), (C.at(0) - wc, C.at(1))),
  )
  if route {
    let rt = (paint: c.purple.transparentize(45%), thickness: 5pt, cap: "round")
    for (p, q) in ln { line(p, q, stroke: rt) }
  }
  node(A, wa, [1次の近似], [接線で置きかえる], c.red, c.red-l)
  node(D, wd, [テイラー展開], [限りなく足せば級数], c.red, c.red-l)
  node(F, wf, [答えの見当], [捨てる・単位・桁], c.sub, c.gray-l)
  node(B, wb, [指数関数], [増える・減る], c.blue, c.blue-l)
  node(E, we, [オイラーの公式], [回る], c.green, c.green-l)
  node(C, wc, [三角関数], [くり返す], c.orange, c.orange-l)
  let short(p, q, k) = (p.at(0) + (q.at(0) - p.at(0)) * k, p.at(1) + (q.at(1) - p.at(1)) * k)
  for (i, (p, q)) in ln.enumerate() {
    line(short(p, q, 0.03), short(p, q, 0.97), stroke: st, mark: if i < 5 { mk } else { none })
  }
  content((2.73, 0.12), anchor: "south", lab(size: 8.5pt)[次数を上げる])
  content((8.23, 0.12), anchor: "south", lab(size: 8pt)[小さい項を捨てる])
  content((2.7, -1.5), anchor: "south-east", lab(size: 8.5pt)[展開する])
  content((8.3, -1.5), anchor: "south-west", lab(size: 8.5pt)[展開する])
  content((5.62, -1.45), anchor: "west", lab(size: 8.5pt)[$ii theta$ を入れる])
  content((3.33, -3.12), anchor: "north", lab(size: 8pt)[同じ仲間])
  content((7.68, -3.12), anchor: "north", lab(size: 8pt)[同じ仲間])
  // 章の番号
  if route {
    let tag(p, n) = {
      circle(p, radius: 0.2, fill: c.purple, stroke: none)
      content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
    }
    tag((-1.4, 0.58), 1)
    tag((0.05, -2.32), 2)
    tag((10.95, -2.32), 3)
    tag((4.05, 0.58), 4)
    tag((6.9, -2.32), 5)
    tag((12.5, 0.58), 6)
  }
})
#let figmap = map-draw(route: false)
#let figmap2 = map-draw(route: true)

// ── 第1章 ─────────────────────────────────────────────
// 図1.1：1辺 2 m の正方形の1辺を h だけのばす（h は見やすく、2 m の 0.17 倍ほどに広げて描く）
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let S = 2.9
  let h = 0.5
  rect((0, 0), (S, S), fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.9pt))
  rect((S, 0), (S + h, S), fill: c.red-l, stroke: (paint: c.red, thickness: 0.8pt))
  rect((0, S), (S, S + h), fill: c.red-l, stroke: (paint: c.red, thickness: 0.8pt))
  rect((S, S), (S + h, S + h), fill: c.purple-l, stroke: (paint: c.purple, thickness: 0.8pt))
  content((S / 2, S / 2), lab(fill: c.blue)[もとのシート 4 m²])
  content((S / 2, S + h / 2), lab(size: 8pt, fill: c.red)[帯 $2 times h$])
  content((S + h + 0.15, S / 2), anchor: "west", lab(size: 8pt, fill: c.red)[帯 $2 times h$])
  content((S + h + 0.15, S + h / 2), anchor: "west", lab(size: 8pt, fill: c.purple)[角 $h times h$（とても小さい）])
  content((S / 2, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[2 m])
  content((S + h / 2, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$h$])
  content((-0.12, S / 2), anchor: "east", lab(size: 8pt, fill: c.sub)[2 m])
  content((-0.12, S + h / 2), anchor: "east", lab(size: 8pt, fill: c.sub)[$h$])
})

// 図1.2：左は y = √x と (4, 2) での接線。右は、接線の値と本当の値の差（幅 2、1、0.5）
#let dev12(h) = 2 + h / 4 - calc.sqrt(4 + h)
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.62, 1.05)
  xy-axes(x1: 9.2, y1: 3.3, sx: sx, sy: sy, xt: (2, 4, 6, 8), yt: (1, 2, 3), xl: [$x$], yl: [$y$])
  curve(y => (y * y * sx, y * sy), 0, calc.sqrt(9.2), n: 120, stroke: (paint: c.blue, thickness: 1.3pt))
  line((0.3 * sx, (2 + (0.3 - 4) / 4) * sy), (9.2 * sx, (2 + (9.2 - 4) / 4) * sy), stroke: (paint: c.red, thickness: 1.0pt))
  circle((4 * sx, 2 * sy), radius: 0.07, fill: c.ink, stroke: none)
  content((4 * sx + 0.08, 2 * sy - 0.12), anchor: "north-west", lab(size: 8pt)[$(4, 2)$])
  content((5.6 * sx, 2.62 * sy), anchor: "south-east", lab(size: 8pt, fill: c.red)[接線（傾き $1 \/ 4$）])
  content((8.7 * sx, 2.72 * sy), anchor: "north", lab(size: 8pt, fill: c.blue)[$y = sqrt(x)$])
  // 右：ずれの棒（縦は 1 を 48 cm で描く）
  let ox = 8.4
  let k = 48
  line((ox - 0.2, 0), (ox + 4.4, 0), stroke: (paint: c.sub, thickness: 0.6pt))
  for (i, h, v) in ((0, 2, [0.051]), (1, 1, [0.014]), (2, 0.5, [0.0037])) {
    let x0 = ox + 0.2 + i * 1.45
    rect((x0, 0), (x0 + 0.75, dev12(h) * k), fill: c.purple-l, stroke: (paint: c.purple, thickness: 0.9pt))
    content((x0 + 0.375, dev12(h) * k + 0.08), anchor: "south", lab(size: 8pt, fill: c.purple)[#v])
    content((x0 + 0.375, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[幅 $#h$])
  }
  content((ox + 2.1, 3.3), anchor: "south", lab(size: 8.5pt, fill: c.purple)[ずれ（接線の値 $-$ 本当の値）])
})

// ── 第2章 ─────────────────────────────────────────────
// 図2.1：16 g から始まり、8日ごとに半分になる量 y = 16·(1/2)^(t/8)。棒は 8日ごと、赤はその時刻の減る勢い（接線）
#let lam21 = calc.ln(2) / 8
#let Y21(t) = 16 * calc.exp(-lam21 * t)
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.28, 0.185)
  for t in (0, 8, 16, 24, 32) {
    line((t * sx, 0), (t * sx, Y21(t) * sy), stroke: (paint: c.blue.lighten(55%), thickness: 5pt))
  }
  xy-axes(x1: 36, y1: 17, sx: sx, sy: sy, xt: (0, 8, 16, 24, 32), yt: (2, 4, 8, 16), xl: [日], yl: [残っている量（g）])
  fplot(Y21, 0, 35, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.3pt))
  for (t, v) in ((0, [1.39]), (8, [0.69]), (16, [0.35])) {
    let w = 6.5
    let y = Y21(t)
    line((t * sx, y * sy), ((t + w) * sx, (y - lam21 * y * w) * sy), stroke: (paint: c.red, thickness: 1.1pt))
    circle((t * sx, y * sy), radius: 0.06, fill: c.red, stroke: none)
    content((t * sx + 0.18, y * sy + 0.08), anchor: "south-west", lab(size: 8pt, fill: c.red)[1日あたり #v g ずつ減る勢い])
  }
})

// 図2.2：1/t のグラフの下の面積。左：1〜2 と 2〜4 は同じ。右：面積が1になる場所が e
#let area22(a, b, sx, sy, fc) = {
  let pts = range(41).map(i => { let t = a + (b - a) * i / 40; (t * sx, sy / t) })
  cetz.draw.line((a * sx, 0), ..pts, (b * sx, 0), close: true, fill: fc, stroke: none)
}
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.25, 1.95)
  area22(1, 2, sx, sy, c.blue.lighten(70%))
  area22(2, 4, sx, sy, c.blue-l)
  xy-axes(x1: 4.4, y1: 1.35, sx: sx, sy: sy, xt: (1, 2, 4), yt: (1,), xl: [$t$], yl: [$1 \/ t$])
  fplot(t => 1 / t, 0.72, 4.5, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.3pt))
  for t in (1, 2, 4) { line((t * sx, 0), (t * sx, sy / t), stroke: (paint: c.blue, thickness: 0.6pt)) }
  content((1.46 * sx, 0.3 * sy), lab(size: 8pt)[0.693])
  content((2.85 * sx, 0.16 * sy), lab(size: 8pt)[0.693])
  content((2.55 * sx, 0.72 * sy), anchor: "west", lab(size: 8pt)[横は2倍、縦は半分])
  line((2.5 * sx, 0.7 * sy), (2.15 * sx, 0.3 * sy), stroke: (paint: c.ink, thickness: 0.5pt), mark: (end: "stealth", fill: c.ink, scale: 0.35))
  group({
    translate((7.6, 0))
    let E = calc.exp(1)
    area22(1, E, sx, sy, c.blue.lighten(82%))
    xy-axes(x1: 3.6, y1: 1.35, sx: sx, sy: sy, xt: (1, 2, 3), yt: (1,), xl: [$t$], yl: [$1 \/ t$])
    fplot(t => 1 / t, 0.72, 3.7, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.3pt))
    for t in (1, E) { line((t * sx, 0), (t * sx, sy / t), stroke: (paint: c.blue, thickness: 0.6pt)) }
    content((1.75 * sx, 0.26 * sy), lab(size: 8pt)[面積 1])
    line((E * sx, 0), (E * sx, -0.45), stroke: (paint: c.red, thickness: 0.6pt))
    content((E * sx, -0.48), anchor: "north", lab(size: 8pt, fill: c.red)[$ee = 2.718 dots$])
  })
})

// ── 第3章 ─────────────────────────────────────────────
// 図3.1：円の上を等しい時間ごとに進む12の点と、床の影
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.75
  let fy0 = -2.75
  for k in range(4) {
    let x = -1.35 + 0.9 * k
    line((x, R + 0.95), (x, R + 0.4), stroke: (paint: c.sub, thickness: 0.6pt), mark: (end: "stealth", fill: c.sub, scale: 0.35))
  }
  content((R + 0.1, R + 0.68), anchor: "west", lab(size: 8pt, fill: c.sub)[真上からの光])
  circle((0, 0), radius: R, stroke: (paint: c.sub, thickness: 0.6pt))
  for k in range(7) {
    let a = k * 30deg
    line((R * calc.cos(a), -R * calc.sin(a)), (R * calc.cos(a), fy0), stroke: (paint: c.orange, thickness: 0.4pt, dash: "dotted"))
  }
  for k in range(12) {
    let a = k * 30deg
    circle((R * calc.cos(a), R * calc.sin(a)), radius: 0.07, fill: c.ink, stroke: none)
  }
  arc((0, 0), start: 8deg, stop: 52deg, radius: R + 0.28, anchor: "origin", stroke: (paint: c.ink, thickness: 0.8pt), mark: (end: "stealth", fill: c.ink, scale: 0.4))
  // 床と影
  line((-R - 0.6, fy0), (R + 0.6, fy0), stroke: (paint: c.sub, thickness: 0.8pt))
  for k in range(7) { circle((R * calc.cos(k * 30deg), fy0), radius: 0.08, fill: c.orange, stroke: none) }
  content((R + 0.7, fy0), anchor: "west", lab(size: 8pt, fill: c.orange)[床の影])
  let seg(a, b, body) = {
    line((a * R, fy0 - 0.32), (b * R, fy0 - 0.32), stroke: (paint: c.ink, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
    content(((a + b) / 2 * R + (a - 0.25) * 0.5, fy0 - 0.45), anchor: "north", lab(size: 8pt, body))
  }
  seg(0, 0.5, [1つ分])
  seg(0.5, 1, [2つ分])
  // 右：横の位置と高さのグラフ（12の点）
  let ox = 3.9
  let (sx, sy) = (0.98, 1.3)
  group({
    translate((ox, -0.4))
    let P2 = 2 * calc.pi
    xy-axes(x1: P2, y0: -1.1, y1: 1.15, sx: sx, sy: sy, xt: (), yt: (-1, 1), xl: [回った角], yl: [位置])
    fplot(x => calc.cos(x * 1rad), 0, P2, sx: sx, sy: sy, stroke: (paint: c.orange, thickness: 1.3pt))
    fplot(x => calc.sin(x * 1rad), 0, P2, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.2pt, dash: "dashed"))
    for k in range(13) {
      let a = k * calc.pi / 6
      circle((a * sx, calc.cos(a * 1rad) * sy), radius: 0.055, fill: c.orange, stroke: none)
    }
    for (v, t) in ((calc.pi / 2, [$pi \/ 2$]), (calc.pi, [$pi$]), (1.5 * calc.pi, [$3 pi \/ 2$]), (P2, [$2 pi$])) {
      line((v * sx, -0.06), (v * sx, 0.06), stroke: (paint: c.sub, thickness: 0.5pt))
    }
    content((calc.pi / 2 * sx - 0.05, -0.12), anchor: "north-east", lab(size: 8pt, fill: c.sub)[$pi \/ 2$])
    content((calc.pi * sx - 0.05, -0.12), anchor: "north-east", lab(size: 8pt, fill: c.sub)[$pi$])
    content((P2 * sx + 0.05, -0.12), anchor: "north-west", lab(size: 8pt, fill: c.sub)[$2 pi$])
    content((5.35 * sx, 1.05 * sy), anchor: "south", lab(size: 8pt, fill: c.orange)[横の位置 $cos x$])
    content((2.15 * sx, 1.05 * sy), anchor: "south", lab(size: 8pt, fill: c.blue)[高さ $sin x$])
  })
})

// 図3.2：半径1の円。位置の矢印（横 cos x、縦 sin x）を直角に回すと、速度の矢印（横 −sin x、縦 cos x）
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 2.35
  let th = 38
  let (cs, sn) = (calc.cos(th * 1deg), calc.sin(th * 1deg))
  let P = (R * cs, R * sn)
  let Q = (P.at(0) - R * sn, P.at(1) + R * cs)
  line((-0.5, 0), (R + 0.8, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.4), (0, R + 0.7), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  arc((0, 0), start: -8deg, stop: 98deg, radius: R, anchor: "origin", stroke: (paint: c.sub, thickness: 0.7pt))
  // 位置の三角形
  line((0, 0), (P.at(0), 0), stroke: (paint: c.orange, thickness: 1.8pt))
  line((P.at(0), 0), P, stroke: (paint: c.blue, thickness: 1.8pt))
  line((0, 0), P, stroke: (paint: c.ink, thickness: 1.3pt), mark: (end: "stealth", fill: c.ink, scale: 0.5))
  content((P.at(0) / 2, -0.12), anchor: "north", lab(size: 8.5pt, fill: c.orange)[横 $cos x$])
  content((R + 0.12, P.at(1) / 2 - 0.25), anchor: "west", lab(size: 8.5pt, fill: c.blue)[縦 $sin x$])
  line((R + 0.1, P.at(1) / 2 - 0.25), (P.at(0) + 0.06, P.at(1) / 2 - 0.25), stroke: (paint: c.blue, thickness: 0.4pt))
  arc((0, 0), start: 0deg, stop: th * 1deg, radius: 0.6, anchor: "origin", stroke: (paint: c.ink, thickness: 0.7pt))
  content((0.68, 0.24), anchor: "west", lab(size: 8pt)[$x$])
  // 速度の三角形
  line(P, (P.at(0), Q.at(1)), stroke: (paint: c.orange, thickness: 1.8pt))
  line((P.at(0), Q.at(1)), Q, stroke: (paint: c.blue, thickness: 1.8pt))
  line(P, Q, stroke: (paint: c.green, thickness: 1.5pt), mark: (end: "stealth", fill: c.green, scale: 0.55))
  content((P.at(0) + 0.1, P.at(1) + R * cs / 2), anchor: "west", lab(size: 8.5pt, fill: c.orange)[縦 $cos x$])
  content(((P.at(0) + Q.at(0)) / 2, Q.at(1) + 0.1), anchor: "south", lab(size: 8.5pt, fill: c.blue)[横 $-sin x$])
  // 直角の印
  let q = 0.2
  line((P.at(0) - q * cs, P.at(1) - q * sn), (P.at(0) - q * cs - q * sn, P.at(1) - q * sn + q * cs), (P.at(0) - q * sn, P.at(1) + q * cs), stroke: (paint: c.ink, thickness: 0.6pt))
  content((P.at(0) + 2.3, 0.75), anchor: "west", lab(size: 8.5pt)[黒い矢印：点の位置])
  content((P.at(0) + 2.3, 0.3), anchor: "west", lab(size: 8.5pt, fill: c.green)[緑の矢印：点の速度])
})

// ── 第4章 ─────────────────────────────────────────────
// 図4.1：sin x と、1次・3次・5次の式
#let P41(n, x) = {
  let s = x
  if n >= 3 { s = s - calc.pow(x, 3) / 6 }
  if n >= 5 { s = s + calc.pow(x, 5) / 120 }
  s
}
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.35, 1.05)
  xy-axes(x0: 0, x1: 4.3, y0: -1.0, y1: 1.45, sx: sx, sy: sy, xt: (1, 2, 3, 4), yt: (-1, 1), xl: [$x$], yl: [$y$])
  fplot(x => P41(1, x), 0, 1.5, sx: sx, sy: sy, stroke: (paint: c.red, thickness: 1.2pt, dash: "dotted"))
  fplot(x => P41(3, x), 0, 2.85, sx: sx, sy: sy, stroke: (paint: c.red, thickness: 1.0pt, dash: "dashed"))
  fplot(x => P41(5, x), 0, 3.88, sx: sx, sy: sy, stroke: (paint: c.red, thickness: 1.0pt))
  fplot(x => calc.sin(x * 1rad), 0, 4.25, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.7pt))
  content((1.5 * sx + 0.08, 1.5 * sy), anchor: "west", lab(size: 8pt, fill: c.red)[1次：$x$])
  content((2.85 * sx - 0.25, P41(3, 2.85) * sy + 0.1), anchor: "east", lab(size: 8pt, fill: c.red)[3次：$x - x^3 \/ 6$])
  content((3.88 * sx + 0.08, P41(5, 3.88) * sy), anchor: "west", lab(size: 8pt, fill: c.red)[5次：$x - x^3 \/ 6 + x^5 \/ 120$])
  content((4.25 * sx + 0.08, calc.sin(4.25 * 1rad) * sy), anchor: "west", lab(fill: c.blue)[$sin x$])
})

// 図4.2：U = x⁴ − 2x² の谷の底 x = 1 と、放物線 −1 + 4(x − 1)²
#let U42(x) = calc.pow(x, 4) - 2 * x * x
#let Q42(x) = -1 + 4 * (x - 1) * (x - 1)
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (3.6, 1.2)
  line((-0.15 * sx, 0), (1.75 * sx, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.75 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$（m）])
  line((0, -1.25 * sy), (0, 0.85 * sy), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 0.85 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$U$（J）])
  line((-0.06, -1 * sy), (0.06, -1 * sy), stroke: (paint: c.sub, thickness: 0.5pt))
  content((-0.12, -1 * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$-1$])
  line((1 * sx, -0.06), (1 * sx, 0.06), stroke: (paint: c.sub, thickness: 0.5pt))
  content((1 * sx, 0.14), anchor: "south", lab(size: 8pt, fill: c.sub)[1])
  fplot(U42, -0.1, 1.53, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.5pt))
  fplot(Q42, 0.37, 1.63, sx: sx, sy: sy, stroke: (paint: c.red, thickness: 1.1pt, dash: "dashed"))
  circle((1 * sx, -1 * sy), radius: 0.07, fill: c.ink, stroke: none)
  content((1 * sx, -1 * sy - 0.14), anchor: "north", lab(size: 8pt)[谷の底])
  content((1.53 * sx + 0.35, U42(1.53) * sy + 0.1), anchor: "west", lab(fill: c.blue)[$U = x^4 - 2 x^2$])
  content((0.42 * sx, 0.62 * sy), anchor: "west", lab(fill: c.red)[放物線 $-1 + 4 (x - 1)^2$])
})

// 図4.3：左は、半分、また半分と塗る正方形。右は、高さ 1, 1/2, 1/3, … の棒と、その下に収まる 1/x の面積
#let fig43 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let S = 2.7
  let (x, y, w, h) = (0, 0, S, S)
  let cols = (c.blue.lighten(60%), c.blue.lighten(72%), c.blue.lighten(82%), c.blue-l)
  for k in range(8) {
    let st = (paint: c.blue, thickness: 0.6pt)
    let nm = ([$1 \/ 2$], [$1 \/ 4$], [$1 \/ 8$], [$1 \/ 16$]).at(k, default: none)
    let fc = cols.at(calc.min(k, 3))
    if calc.even(k) {
      rect((x, y), (x + w / 2, y + h), fill: fc, stroke: st)
      if nm != none { content((x + w / 4, y + h / 2), lab(size: 8pt, nm)) }
      x = x + w / 2
      w = w / 2
    } else {
      rect((x, y), (x + w, y + h / 2), fill: fc, stroke: st)
      if nm != none { content((x + w / 2, y + h / 4), lab(size: 8pt, nm)) }
      y = y + h / 2
      h = h / 2
    }
  }
  rect((0, 0), (S, S), stroke: (paint: c.ink, thickness: 0.9pt))
  content((S / 2, -0.12), anchor: "north", lab(size: 8pt)[合計は1をこえない])
  // 右
  group({
    translate((5.0, 0))
    let (sx, sy) = (0.82, 2.3)
    for k in range(1, 9) {
      rect((k * sx, 0), ((k + 1) * sx, sy / k), fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.7pt))
    }
    area22(1, 2, sx, sy, c.blue.lighten(65%))
    area22(2, 4, sx, sy, c.blue.lighten(82%))
    area22(4, 8, sx, sy, c.blue.lighten(65%))
    fplot(t => 1 / t, 1, 9.3, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.3pt))
    line((0.6 * sx, 0), (9.8 * sx, 0), stroke: (paint: c.sub, thickness: 0.6pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
    for k in (1, 2, 4, 8) { content((k * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$]) }
    for (k, nm) in ((1, $1$), (2, $1 \/ 2$), (3, $1 \/ 3$), (4, $1 \/ 4$)) {
      content(((k + 0.5) * sx, sy / k + 0.07), anchor: "south", lab(size: 8pt, fill: c.sub)[#nm])
    }
    content((5.6 * sx, 0.72 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[曲線 $1 \/ x$])
    content((5.6 * sx, 0.55 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[色の部分は、どれも 0.693])
  })
})

// 図4.4：ln(1 + x) と、1次・2次・5次の式
#let P44(n, x) = {
  let s = 0
  for k in range(1, n + 1) { s = s + calc.pow(-1, k + 1) * calc.pow(x, k) / k }
  s
}
#let fig44 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (2.6, 0.92)
  rect((-1 * sx, -1.35 * sy), (1 * sx, 2.35 * sy), fill: c.gray-l, stroke: none)
  xy-axes(x0: -1, x1: 2.1, y0: -1.3, y1: 2.35, sx: sx, sy: sy, xt: (2,), yt: (-1, 1, 2), xl: [$x$], yl: [$y$])
  content((1 * sx - 0.08, -0.14), anchor: "north-east", lab(size: 8pt, fill: c.sub)[$1$])
  fplot(x => P44(1, x), -0.8, 2.1, sx: sx, sy: sy, stroke: (paint: c.red, thickness: 1.2pt, dash: "dotted"))
  fplot(x => P44(2, x), -0.8, 1.95, sx: sx, sy: sy, stroke: (paint: c.red, thickness: 1.0pt, dash: "dashed"))
  fplot(x => P44(5, x), -0.8, 1.57, sx: sx, sy: sy, stroke: (paint: c.red, thickness: 1.0pt))
  fplot(x => calc.ln(1 + x), -0.72, 2.1, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.7pt))
  content((2.1 * sx + 0.08, 2.1 * sy), anchor: "west", lab(size: 8pt, fill: c.red)[1次])
  content((1.62 * sx, P44(2, 1.62) * sy + 0.02), anchor: "south-west", lab(size: 8pt, fill: c.red)[2次])
  content((1.5 * sx - 0.12, 2.2 * sy), anchor: "east", lab(size: 8pt, fill: c.red)[5次])
  content((2.1 * sx + 0.08, calc.ln(3.1) * sy), anchor: "west", lab(fill: c.blue)[$ln (1 + x)$])
  content((-0.55 * sx, 2.3 * sy), anchor: "north", lab(size: 8pt, fill: c.sub)[使える範囲])
  line((1 * sx, -1.35 * sy), (1 * sx, 2.35 * sy), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  content((1 * sx + 0.1, -0.95 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[ここから右では、足しても落ち着かない])
})

// ── 第5章 ─────────────────────────────────────────────
// 方眼つきの複素平面
#let plane5(x0, x1, y0, y1, u) = {
  import cetz.draw: *
  for k in range(x0, x1 + 1) { line((k * u, y0 * u), (k * u, y1 * u), stroke: (paint: c.line, thickness: 0.4pt)) }
  for k in range(y0, y1 + 1) { line((x0 * u, k * u), (x1 * u, k * u), stroke: (paint: c.line, thickness: 0.4pt)) }
  let st = (paint: c.sub, thickness: 0.6pt)
  line((x0 * u - 0.1, 0), (x1 * u + 0.35, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, y0 * u - 0.1), (0, y1 * u + 0.35), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((x1 * u + 0.4, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[横])
  content((0, y1 * u + 0.4), anchor: "south", lab(size: 8pt, fill: c.sub)[縦（$ii$ の向き）])
}
#let sq5(p, a, q) = {
  // 点 p で、向き a（度）の矢印と、それを直角に回した矢印のあいだの直角の印
  let (cs, sn) = (calc.cos(a * 1deg), calc.sin(a * 1deg))
  cetz.draw.line((p.at(0) + q * cs, p.at(1) + q * sn), (p.at(0) + q * cs - q * sn, p.at(1) + q * sn + q * cs), (p.at(0) - q * sn, p.at(1) + q * cs), stroke: (paint: c.ink, thickness: 0.6pt))
}
// 図5.1：左 (2 + i)·i = −1 + 2i。右 (2 + i)(1 + i) = (2 + i) + (−1 + 2i) = 1 + 3i
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let u = 0.87
  let a0 = calc.atan(0.5).deg()
  let ar(p, q, col, w, d: none) = line(p, q, stroke: if d == none { (paint: col, thickness: w) } else { (paint: col, thickness: w, dash: d) }, mark: (end: "stealth", fill: col, scale: 0.5))
  plane5(-1, 2, 0, 3, u)
  sq5((0, 0), a0, 0.24)
  ar((0, 0), (2 * u, 1 * u), c.ink, 1.4pt)
  ar((0, 0), (-1 * u, 2 * u), c.green, 1.4pt)
  content((2 * u + 0.14, 1 * u + 0.08), anchor: "south-west", lab(size: 8.5pt)[$2 + ii$])
  content((-1 * u - 0.1, 2 * u + 0.05), anchor: "south-east", lab(size: 8.5pt, fill: c.green)[$-1 + 2 ii$])
  content((0.5 * u, -0.25), anchor: "north", lab(size: 8.5pt)[$ii$ をかける：直角に回る])
  group({
    translate((7.2, 0))
    plane5(-1, 2, 0, 3, u)
    ar((0, 0), (2 * u, 1 * u), c.ink, 1.4pt)
    ar((2 * u, 1 * u), (1 * u, 3 * u), c.green, 1.4pt)
    ar((0, 0), (1 * u, 3 * u), c.ink, 2.2pt)
    sq5((2 * u, 1 * u), a0 + 90, 0.24)
    content((2 * u + 0.05, 1 * u - 0.05), anchor: "north-west", lab(size: 8.5pt)[$2 + ii$])
    content((1 * u + 0.12, 3 * u + 0.12), anchor: "south-west", lab(size: 8.5pt)[$1 + 3 ii$])
    content((2 * u + 0.14, 2 * u), anchor: "west", lab(size: 8.5pt, fill: c.green)[$ii$ をかけた矢印])
    content((0.5 * u, -0.25), anchor: "north", lab(size: 8.5pt)[$1 + ii$ をかける：回ってのびる])
  })
})

// 図5.2：1, 1, 1/2, 1/6, 1/24, … の矢印を、まっすぐつなぐ（上）、1本ごとに直角に折ってつなぐ（下）
#let fact5(n) = range(1, n + 1).fold(1, (a, b) => a * b)
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let u = 3.4
  // 上：まっすぐ
  let yy = 1.35 * u
  let x = 0
  line((0, yy - 0.28), (2.95 * u, yy - 0.28), stroke: (paint: c.sub, thickness: 0.6pt))
  for k in (0, 1, 2) {
    line((k * u, yy - 0.34), (k * u, yy - 0.22), stroke: (paint: c.sub, thickness: 0.6pt))
    content((k * u, yy - 0.42), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  for k in range(6) {
    let d = 1 / fact5(k)
    let col = if calc.even(k) { c.ink } else { c.sub }
    line((x * u, yy), ((x + d) * u, yy), stroke: (paint: col, thickness: 1.8pt), mark: if k < 4 { (end: "stealth", fill: col, scale: 0.45) } else { none })
    let nm = ([$1$], [$1$], [$1 \/ 2$], [$1 \/ 6$]).at(k, default: none)
    if nm != none { content(((x + d / 2) * u, yy + 0.12), anchor: "south", lab(size: 8pt, fill: col, nm)) }
    x = x + d
  }
  line((x * u, yy - 0.34), (x * u, yy + 0.25), stroke: (paint: c.red, thickness: 0.7pt))
  content((x * u, yy - 0.42), anchor: "north", lab(size: 8pt, fill: c.red)[$ee = 2.718 dots$])
  // 下：直角に折る
  let ar(p, q, col) = line((p.at(0) * u, p.at(1) * u), (q.at(0) * u, q.at(1) * u), stroke: (paint: col, thickness: 1.8pt), mark: (end: "stealth", fill: col, scale: 0.45))
  arc((0, 0), start: 0deg, stop: 90deg, radius: u, anchor: "origin", stroke: (paint: c.sub, thickness: 0.7pt))
  line((-0.15, 0), (1.18 * u, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.15), (0, 1.08 * u), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  let p = (0, 0)
  let dirs = ((1, 0), (0, 1), (-1, 0), (0, -1))
  for k in range(5) {
    let d = 1 / fact5(k)
    let v = dirs.at(calc.rem(k, 4))
    let q = (p.at(0) + v.at(0) * d, p.at(1) + v.at(1) * d)
    let col = if calc.even(k) { c.orange } else { c.blue }
    if k < 4 { ar(p, q, col) } else { line((p.at(0) * u, p.at(1) * u), (q.at(0) * u, q.at(1) * u), stroke: (paint: col, thickness: 1.8pt)) }
    p = q
  }
  content((0.5 * u, 0.1), anchor: "south", lab(size: 8.5pt, fill: c.orange)[$1$])
  content((1 * u + 0.12, 0.42 * u), anchor: "west", lab(size: 8.5pt, fill: c.blue)[$ii$])
  content((0.8 * u, 1 * u + 0.1), anchor: "south", lab(size: 8.5pt, fill: c.orange)[$-1 \/ 2$])
  content((0.5 * u - 0.22, 0.83 * u), anchor: "east", lab(size: 8.5pt, fill: c.blue)[$-ii \/ 6$])
  let P = (calc.cos(1rad) * u, calc.sin(1rad) * u)
  line((0, 0), P, stroke: (paint: c.ink, thickness: 0.9pt, dash: "dashed"))
  arc((0, 0), start: 0deg, stop: 1rad, radius: 0.75, anchor: "origin", stroke: (paint: c.ink, thickness: 0.7pt))
  content((0.72, 0.42), anchor: "west", lab(size: 8pt)[角 1])
  circle(P, radius: 0.08, fill: c.ink, stroke: none)
  line((P.at(0) + 0.1, P.at(1) - 0.05), (1.3 * u, 0.72 * u), stroke: (paint: c.ink, thickness: 0.5pt))
  content((1.31 * u, 0.72 * u), anchor: "west", lab(size: 8.5pt)[行き先：横 0.540、縦 0.841])
  content((1.31 * u, 0.72 * u - 0.5), anchor: "west", lab(size: 8.5pt)[半径1の円で角が1ラジアンの点])
})

// 図5.3：いまの量（墨）と、その変わる勢い（緑）。k > 0 はのびる、k < 0 は縮む、i は回る
#let fig53 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let L = 1.5
  let ar(p, q, col, w) = line(p, q, stroke: (paint: col, thickness: w), mark: (end: "stealth", fill: col, scale: 0.5))
  let cap(x, t1, t2) = {
    content((x, -0.8), anchor: "north", lab(size: 8.5pt)[#t1])
    content((x, -1.2), anchor: "north", text(size: 9pt, weight: "bold", t2))
  }
  // 増える
  ar((0, 0), (L, 0), c.ink, 1.5pt)
  ar((L, 0), (L + 0.95, 0), c.green, 1.5pt)
  cap(1.2, [勢いが、同じ向き], [のびる])
  // 減る
  let o2 = 4.6
  ar((o2, 0), (o2 + 2.1, 0), c.ink, 1.5pt)
  ar((o2 + 2.1, 0.22), (o2 + 1.15, 0.22), c.green, 1.5pt)
  cap(o2 + 1.05, [勢いが、逆向き], [縮む])
  // 回る
  let o3 = 10.6
  let th = 35
  let (cs, sn) = (calc.cos(th * 1deg), calc.sin(th * 1deg))
  let oy = 0.32
  circle((o3, oy), radius: L * 0.65, stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  let P = (o3 + L * 0.65 * cs, oy + L * 0.65 * sn)
  ar((o3, oy), P, c.ink, 1.5pt)
  ar(P, (P.at(0) - 0.8 * sn, P.at(1) + 0.8 * cs), c.green, 1.5pt)
  cap(o3, [勢いが、いつも直角], [回る])
})

// ── 第6章 ─────────────────────────────────────────────
// 図6.1：左は振り子、右は sin θ（青）と θ（赤の破線）、ずれ（紫）
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let L = 3.1
  let th = 30
  let (sn, cs) = (calc.sin(th * 1deg), calc.cos(th * 1deg))
  let top = 3.75
  let P = (L * sn, top - L * cs)
  line((-0.8, top), (0.8, top), stroke: (paint: c.sub, thickness: 1.2pt))
  line((0, top), (0, top - L - 0.1), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line((0, top), P, stroke: (paint: c.ink, thickness: 0.9pt))
  content((P.at(0) / 2 + 0.12, (top + P.at(1)) / 2 + 0.05), anchor: "west", lab[$ell$])
  arc((0, top), start: -90deg, stop: (-90 + th) * 1deg, radius: 0.9, anchor: "origin", stroke: (paint: c.ink, thickness: 0.7pt))
  content((0.25, top - 1.0), anchor: "north", lab(size: 8pt)[$theta$])
  arc((0, top), start: -90deg, stop: (-90 + th) * 1deg, radius: L, anchor: "origin", stroke: (paint: c.sub, thickness: 0.8pt))
  content((0.42, top - L + 0.12), anchor: "south", lab(size: 8pt, fill: c.sub)[$ell theta$])
  // 重力と、円に沿った向きの分
  let G = 1.45
  let Gt = (P.at(0) - G * sn * cs, P.at(1) - G * sn * sn)
  let Gg = (P.at(0), P.at(1) - G)
  line(Gt, Gg, stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  line(P, Gg, stroke: (paint: c.ink, thickness: 1.1pt), mark: (end: "stealth", fill: c.ink, scale: 0.45))
  line(P, Gt, stroke: (paint: c.blue, thickness: 1.5pt), mark: (end: "stealth", fill: c.blue, scale: 0.45))
  circle(P, radius: 0.15, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.9pt))
  content((Gg.at(0) + 0.1, Gg.at(1) + 0.15), anchor: "west", lab(size: 8pt)[重力 $m g$])
  content((0.48, Gt.at(1) - 0.21), anchor: "north", lab(size: 8pt, fill: c.blue)[$m g sin theta$])
  // 右のグラフ
  group({
    translate((5.8, 0.15))
    let s = 2.75
    xy-axes(x1: 1.25, y1: 1.2, sx: s, sy: s, xt: (0.5, 1), yt: (0.5, 1), xl: [$theta$], yl: [])
    fplot(t => t, 0, 1.2, sx: s, sy: s, stroke: (paint: c.red, thickness: 1.1pt, dash: "dashed"))
    fplot(t => calc.sin(t * 1rad), 0, 1.2, sx: s, sy: s, stroke: (paint: c.blue, thickness: 1.4pt))
    line((1 * s, calc.sin(1rad) * s), (1 * s, 1 * s), stroke: (paint: c.purple, thickness: 2pt))
    content((1.2 * s + 0.08, 1.2 * s), anchor: "west", lab(fill: c.red)[$theta$])
    content((1.2 * s + 0.08, calc.sin(1.2rad) * s), anchor: "west", lab(fill: c.blue)[$sin theta$])
    line((1 * s + 0.06, 0.9 * s), (1.32 * s, 0.62 * s), stroke: (paint: c.purple, thickness: 0.5pt))
    content((1.33 * s, 0.6 * s), anchor: "west", lab(size: 8pt, fill: c.purple)[ずれ 19%])
    circle((0.1 * s, 0.1 * s), radius: 0.055, fill: c.ink, stroke: none)
    line((0.1 * s + 0.06, 0.1 * s + 0.04), (0.36 * s, 0.19 * s), stroke: (paint: c.ink, thickness: 0.4pt))
    content((0.37 * s, 0.2 * s), anchor: "west", lab(size: 8pt)[$theta = 0.1$：ずれ 0.17%])
  })
})

// 図6.2：長さが4倍ちがう2つの振り子。短いほう（0.25 m）は、長いほう（1 m）が1往復するあいだに2往復
#let T62(l) = 2 * calc.pi * calc.sqrt(l / 9.8)
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let top = 2.9
  line((-0.5, top), (2.6, top), stroke: (paint: c.sub, thickness: 1.2pt))
  for (x, l, nm, d) in ((0.2, 0.25, [0.25 m], "dashed"), (1.6, 1, [1 m], none)) {
    let s = 2.6 * l
    let a = 14deg
    line((x, top), (x + s * calc.sin(a), top - s * calc.cos(a)), stroke: (paint: c.ink, thickness: 0.9pt))
    circle((x + s * calc.sin(a), top - s * calc.cos(a)), radius: 0.14, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.9pt))
    content((x + s * calc.sin(a) + 0.05, top - s * calc.cos(a) - 0.2), anchor: "north", lab(size: 8pt)[#nm])
  }
  group({
    translate((4.4, 1.55))
    let (sx, sy) = (3.3, 1.0)
    xy-axes(x1: 2.25, y0: -1.05, y1: 1.05, sx: sx, sy: sy, xt: (), yt: (), xl: [時刻（s）], yl: [振れ角])
    fplot(t => calc.cos(2 * calc.pi * t / T62(1) * 1rad), 0, 2.2, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.4pt))
    fplot(t => calc.cos(2 * calc.pi * t / T62(0.25) * 1rad), 0, 2.2, sx: sx, sy: sy, n: 140, stroke: (paint: c.blue, thickness: 1.1pt, dash: "dashed"))
    for k in (1, 2) {
      line((k * sx, -0.06), (k * sx, 0.06), stroke: (paint: c.sub, thickness: 0.6pt))
      content((k * sx + 0.06, -0.1), anchor: "north-west", lab(size: 8pt, fill: c.sub)[$#k$])
    }
    content((1.0 * sx + 0.05, 1.05 * sy), anchor: "south", lab(size: 8pt, fill: c.blue)[0.25 m（破線）])
    content((2.0 * sx + 0.05, 1.05 * sy), anchor: "south", lab(size: 8pt, fill: c.blue)[1 m（実線）])
  })
})

// 図6.3：10倍ごとに目盛った力のものさし
#let fig63 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let u = 3.6
  let X(f) = (calc.log(f, base: 10) + 2) * u
  line((X(0.0085), 0), (X(13), 0), stroke: (paint: c.sub, thickness: 0.9pt), mark: (end: "stealth", fill: c.sub, scale: 0.5))
  for (f, nm) in ((0.01, [0.01 N]), (0.1, [0.1 N]), (1, [1 N]), (10, [10 N])) {
    line((X(f), -0.12), (X(f), 0.12), stroke: (paint: c.sub, thickness: 0.8pt))
    content((X(f), -0.2), anchor: "north", lab(size: 8pt, fill: c.sub)[#nm])
  }
  let mark-at(f, col, t1, t2) = {
    circle((X(f), 0), radius: 0.1, fill: col, stroke: none)
    line((X(f), 0.1), (X(f), 0.45), stroke: (paint: col, thickness: 0.7pt))
    content((X(f), 0.92), anchor: "south", lab(size: 8.5pt, fill: col)[#t1])
    content((X(f), 0.5), anchor: "south", lab(size: 8.5pt, fill: col)[#t2])
  }
  mark-at(0.015, c.blue, [1 m/s の抵抗], [0.015 N])
  mark-at(1.5, c.blue, [10 m/s の抵抗], [1.5 N])
  mark-at(4.2, c.ink, [重力], [4.2 N])
})

// 幅・奥行き・高さの順に倍率をかける。数は m³。
#let fig13 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for (j, name) in ([もとの箱], [幅をのばす], [奥行きも], [高さも]).enumerate() {
    let x = 3.6 * j
    content((x, 0.6), lab(name))
    content((x, 0), lab(size: 10pt, fill: c.blue, str(calc.round(calc.pow(1.01, j), digits: 6))))
    if j < 3 {
      arr((x + 0.96, 0), (x + 2.64, 0), color: c.sub)
      content((x + 1.8, 0.31), lab[$times 1.01$])
    }
  }
})

// 同じ区間を、距離と所要時間の目盛りで比べる。
#let fig33 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for (y, mid, name, labels) in (
    (1.35, 4.5, [位置（cm）], ([$0$], [$5$], [$10$])),
    (0, 3, [時刻（s）], ([$0$], [$pi \/ 12$], [$pi \/ 4$])),
  ) {
    content((-0.65, y), anchor: "east", lab(name))
    line((0, y), (mid, y), stroke: 2pt + c.orange)
    line((mid, y), (9, y), stroke: 2pt + c.blue)
    for (x, txt) in ((0, labels.first()), (mid, labels.at(1)), (9, labels.last())) {
      circle((x, y), radius: 0.073, stroke: none, fill: c.ink)
      content((x, y + 0.36), lab(txt))
    }
  }
  line((4.5, 1.22), (3.42, 0.55), stroke: (paint: c.sub, dash: "dashed", thickness: 0.6pt))
})
