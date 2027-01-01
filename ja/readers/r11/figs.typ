// 読み物第11巻の図（CeTZ）
// 曲線はすべて式から描く。式と、図に書いた数は checks/check_r11.py で確かめる。
// 色の意味（この巻の中で変えない）：弦の形・ずれ＝青、少しあとの形・点の速度・エネルギー・強弱の模様＝橙、力・節・強め合う線＝赤、加速度＝緑。
// 同じ弦（張力 90 N、線密度 1.0 g/m、速さ 300 m/s）と、同じ山（高さ 1 cm、斜面の横幅 0.5 m）を、第2〜4章で使う。
// 章のファイルからは、使う図の名前だけを import する（companion.typ の部品を上書きしないように）。

#import "@preview/cetz:0.5.3"
#import "/template/common/physics.typ": c
#import "/template/common/figs.typ": arr, curve, lab, xy-axes, fplot

#let ax = (paint: c.sub, thickness: 0.5pt)
#let axmk = (end: "stealth", fill: c.sub, scale: 0.4)

// ── 見取り図（はじめに図0.1、おわりに図0.2）─────────────────
// route: true のとき、この巻でたどった道を、章の番号つきの太い線で重ねる
#let map-draw(route: false) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.8pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  let node(p, w, h, body, col, fc) = {
    rect((p.at(0) - w, p.at(1) - h), (p.at(0) + w, p.at(1) + h), radius: 0.12, fill: fc, stroke: (paint: col, thickness: 1pt))
    content(p, { set par(leading: 0.5em); align(center, text(size: 9pt, weight: "bold", fill: col, body)) })
  }
  let B = (0, 0.95)      // おもりの列
  let G = (0, -0.95)     // 張られた弦
  let W = (3.75, 0)      // 波動方程式
  let R = (7.15, 0)      // 走る波
  let N = (11.75, 1.5)  // 走らない波
  let E = (11.75, 0)     // エネルギー
  let P = (11.75, -1.5) // かたまり
  let H = (3.75, -2.3)  // 広がる波
  let I = (7.15, -2.3)  // 干渉
  let ways = (
    ((1.0, 0.95), (2.62, 0.26)),
    ((1.0, -0.95), (2.62, -0.26)),
    ((4.88, 0), (6.03, 0)),
    ((8.27, 0.32), (10.5, 1.5)),
    ((8.27, 0), (10.5, 0)),
    ((8.27, -0.32), (10.5, -1.5)),
    ((3.75, -0.36), (3.75, -1.78)),
    ((4.93, -2.3), (6.2, -2.3)),
  )
  if route {
    for w in ways { line(..w, stroke: (paint: c.purple.transparentize(45%), thickness: 5pt, cap: "round")) }
  }
  node(B, 1.0, 0.36, [おもりの列], c.ink, c.gray-l)
  node(G, 1.0, 0.36, [張られた弦], c.ink, c.gray-l)
  node(W, 1.12, 0.36, [波動方程式], c.purple, c.purple-l)
  node(R, 1.1, 0.52, [走る波\ （形のまま）], c.blue, c.blue-l)
  node(N, 1.24, 0.52, [走らない波\ （弦の音）], c.blue, c.blue-l)
  node(E, 1.24, 0.52, [エネルギー\ 反射と透過], c.orange, c.orange-l)
  node(P, 1.24, 0.52, [波のかたまり\ （群速度）], c.orange, c.orange-l)
  node(H, 1.16, 0.52, [広がる波\ （平面と球）], c.blue, c.blue-l)
  node(I, 0.93, 0.52, [重なる波\ （干渉）], c.red, c.red-l)
  for w in ways { line(..w, stroke: st, mark: mk) }
  let t(p, anchor, body) = content(p, anchor: anchor, lab(size: 8pt, body))
  t((1.75, 0.82), "south-west", [間隔を0へ])
  t((1.72, -0.8), "north-west", [小さく切る])
  t((5.45, 0.14), "south", [解く])
  t((9.0, 1.0), "south-east", [逆向きを重ねる])
  t((9.38, 0.14), "south", [斜面が運ぶ])
  t((9.0, -0.92), "north-east", [波長で速さが違う])
  t((3.9, -1.2), "west", [3つの向きへ])
  t((5.55, -2.18), "south", [2つを])
  t((5.55, -2.42), "north", [重ねる])
  if route {
    let tag(p, n) = {
      circle(p, radius: 0.2, fill: c.purple, stroke: none)
      content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
    }
    tag((2.05, 0), 1)
    tag((5.45, -0.32), 2)
    tag((9.95, 0.82), 3)
    tag((9.1, -0.3), 4)
    tag((9.95, -0.82), 5)
    tag((3.38, -1.2), 6)
  }
})
#let figmap = map-draw(route: false)
#let figmap2 = map-draw(route: true)

// ── 第1章 ─────────────────────────────────────────────
// 図1.2：同じ形 u = x²（x は cm、u は μm）のおもりの列を、間隔 1、0.5、0.25 cm で。
// 場所 2 cm のおもりと、両隣の平均との差は 1、0.25、0.0625 μm（間隔を半分にするたびに4分の1）
#let U11(x) = x * x
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.45, 0.4)
  for (i, a, name, gap) in ((0, 1, [間隔 1 cm], [差 1]), (1, 0.5, [間隔 0.5 cm], [差 0.25]), (2, 0.25, [間隔 0.25 cm], [差 0.0625])) {
    let ox = i * 4.75
    let X(x) = ox + (x - 0.7) * sx
    line((X(0.75), 0), (X(3.25), 0), stroke: ax)
    for k in (1, 2, 3) {
      line((X(k), -0.05), (X(k), 0.05), stroke: ax)
      content((X(k), -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
    }
    // 両隣を結ぶ線と、平均
    line((X(2 - a), U11(2 - a) * sy), (X(2 + a), U11(2 + a) * sy), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
    let n = int(calc.round(2 / a))
    for j in range(n + 1) {
      let x = 1 + j * a
      let me = calc.abs(x - 2) < 1e-6
      let nb = calc.abs(calc.abs(x - 2) - a) < 1e-6
      circle((X(x), U11(x) * sy), radius: if me { 0.08 } else { 0.075 }, fill: if me or nb { c.blue } else { c.blue.lighten(60%) }, stroke: none)
    }
    line((X(2), 4 * sy), (X(2), (4 + a * a) * sy), stroke: (paint: c.red, thickness: 2.2pt))
    content((X(2) + 0.28, 4 * sy - 0.3), anchor: "west", lab(size: 8.5pt, fill: c.red)[平均との#gap])
    content((X(0.8), 3.6), anchor: "west", lab(size: 8.5pt)[#name])
  }
  content((2 * 4.75 + 2.55 * sx + 0.12, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$（cm）])
})

// 図1.3：波打った弦の上の点の加速度（緑）。向きと大きさは、その場所の曲がり方（2階微分）に比例する
#let U12(x) = 0.75 * calc.sin(0.95 * x) + 0.18 * calc.sin(1.9 * x + 0.6)
#let U12dd(x) = -0.75 * 0.95 * 0.95 * calc.sin(0.95 * x) - 0.18 * 1.9 * 1.9 * calc.sin(1.9 * x + 0.6)
#let fig13 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  line((-0.1, 0), (11.3, 0), stroke: ax, mark: axmk)
  content((11.4, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  curve(x => (x, U12(x)), 0, 10.9, n: 220, stroke: (paint: c.blue, thickness: 1.3pt))
  for x in (0.55, 1.15, 1.75, 3.1, 4.1, 5.0, 5.9, 7.2, 7.8, 8.4, 9.8, 10.6) {
    let d = 0.95 * U12dd(x)
    if calc.abs(d) > 0.12 { arr((x, U12(x)), (x, U12(x) + d), color: c.green, w: 1.1pt, s: 0.5) }
    circle((x, U12(x)), radius: 0.055, fill: c.blue, stroke: none)
  }
  content((1.45, 1.05), anchor: "south", lab(size: 8.5pt)[山は下へ])
  content((5.0, -1.12), anchor: "north", lab(size: 8.5pt)[谷は上へ])
})

// 図1.4：弦の小さな部分を両端から引く張力（赤、同じ大きさ）。まっすぐなら打ち消し合い、曲がっていれば縦の力が残る
#let fig14 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let T = 1.75
  let pull(p, m, s) = {
    // 傾き m の接線の向きに、s = 1 なら右へ、−1 なら左へ、長さ T で引く
    let l = calc.sqrt(1 + m * m)
    arr(p, (p.at(0) + s * T / l, p.at(1) + s * T * m / l), color: c.red, w: 1.3pt)
  }
  // 左：まっすぐに傾いた部分
  let m0 = 0.32
  line((-0.75, 0.6 - 0.75 * m0), (3.15, 0.6 + 3.15 * m0), stroke: (paint: c.blue.lighten(55%), thickness: 0.9pt))
  pull((0.75, 0.6 + 0.75 * m0), m0, -1)
  pull((1.65, 0.6 + 1.65 * m0), m0, 1)
  line((0.75, 0.6 + 0.75 * m0), (1.65, 0.6 + 1.65 * m0), stroke: (paint: c.blue, thickness: 3pt))
  content((1.2, -0.45), anchor: "north", lab(size: 8.5pt)[まっすぐ：打ち消し合う])
  // 右：谷の形に曲がった部分。u = 0.75 + 0.2 X²（X = −0.9 と 0.9 の傾きは −0.36 と 0.36）
  let ox = 8.1
  let U(X) = 0.62 + 0.2 * X * X
  curve(X => (ox + X, U(X)), -2.3, 2.3, n: 80, stroke: (paint: c.blue.lighten(55%), thickness: 0.9pt))
  pull((ox - 0.9, U(-0.9)), -0.36, -1)
  pull((ox + 0.9, U(0.9)), 0.36, 1)
  curve(X => (ox + X, U(X)), -0.9, 0.9, n: 40, stroke: (paint: c.blue, thickness: 3pt))
  arr((ox, U(0) + 0.12), (ox, U(0) + 0.12 + 2 * T * 0.36 / calc.sqrt(1 + 0.36 * 0.36)), color: c.red, w: 2pt)
  content((ox, U(0) + 1.42), anchor: "south", lab(size: 8.5pt, fill: c.red)[残る力])
  content((ox, -0.45), anchor: "north", lab(size: 8.5pt)[曲がっている：縦の力が残る])
  content((ox + 2.72, U(0.9) + 0.42), anchor: "west", lab(size: 8.5pt, fill: c.red)[張力 $S$])
})

// ── 第2章 ─────────────────────────────────────────────
// 三角の山：高さ1（1 cm）、斜面の横幅 b = 0.5 m
#let tri(x) = calc.max(0, 1 - calc.abs(x) / 0.5)

// 図2.1：右へ走る三角の山（時刻0は頂上が 1 m、1/300 s 後は 2 m）。斜面の点の速度は、前の斜面で上へ、後ろの斜面で下へ 6 m/s
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (3.9, 1.35)
  line((0.15 * sx, 0), (3.05 * sx, 0), stroke: ax, mark: axmk)
  content((3.05 * sx + 0.1, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$（m）])
  for k in (0.5, 1, 1.5, 2, 2.5) {
    line((k * sx, -0.05), (k * sx, 0.05), stroke: ax)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  line((1.5 * sx, 0), (2 * sx, sy), (2.5 * sx, 0), stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
  line((0.2 * sx, 0), (0.5 * sx, 0), (1 * sx, sy), (1.5 * sx, 0), (2.95 * sx, 0), stroke: (paint: c.blue, thickness: 1.4pt))
  for x in (0.62, 0.75, 0.88) {
    arr((x * sx, tri(x - 1) * sy), (x * sx, tri(x - 1) * sy - 0.62), color: c.orange, w: 1.1pt, s: 0.5)
    circle((x * sx, tri(x - 1) * sy), radius: 0.06, fill: c.blue, stroke: none)
  }
  for x in (1.12, 1.25, 1.38) {
    arr((x * sx, tri(x - 1) * sy), (x * sx, tri(x - 1) * sy + 0.62), color: c.orange, w: 1.1pt, s: 0.5)
    circle((x * sx, tri(x - 1) * sy), radius: 0.06, fill: c.blue, stroke: none)
  }
  arr((1.62 * sx, sy + 0.42), (2.0 * sx, sy + 0.42), color: c.sub, w: 0.9pt)
  content((1.81 * sx, sy + 0.5), anchor: "south", lab(size: 8.5pt)[形は 300 m/s で右へ])
  content((0.6 * sx, 0.72 * sy), anchor: "east", lab(size: 8.5pt, fill: c.blue)[時刻 0])
  content((2.32 * sx, 0.55 * sy), anchor: "west", lab(size: 8.5pt, fill: c.orange)[$1 \/ 300$~s 後])
})

// 図2.2：静かにはなした三角の山。u = (tri(x − vt) + tri(x + vt))/2。vt = 0、0.25、0.5、1.0 m（t = 0、0.83、1.7、3.3 ms）
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (2.9, 1.0)
  for (i, vt, name) in ((0, 0, [0]), (1, 0.25, [0.83 ms]), (2, 0.5, [1.7 ms]), (3, 1.0, [3.3 ms])) {
    let y0 = -1.24 * i
    line((-1.65 * sx, y0), (1.65 * sx, y0), stroke: ax)
    if vt > 0 and vt < 0.5 {
      for s in (-1, 1) {
        line(((s * vt - 0.5) * sx, y0), (s * vt * sx, y0 + 0.5 * sy), ((s * vt + 0.5) * sx, y0), stroke: (paint: c.orange, thickness: 0.8pt, dash: "dashed"))
      }
    }
    curve(x => (x * sx, y0 + sy * 0.5 * (tri(x - vt) + tri(x + vt))), -1.6, 1.6, n: 640, stroke: (paint: c.blue, thickness: 1.3pt))
    content((-1.72 * sx, y0 + 0.2), anchor: "east", lab(size: 8.5pt, fill: c.sub)[#name])
  }
  content((0.12, sy + 0.02), anchor: "south-west", lab(size: 8.5pt)[1 cm])
  let y3 = -1.24 * 3
  content((sx, y3 + 0.5 * sy + 0.06), anchor: "south", lab(size: 8.5pt)[0.5 cm])
  content((-sx, y3 + 0.5 * sy + 0.06), anchor: "south", lab(size: 8.5pt)[0.5 cm])
  arr((1.3 * sx, y3 + 0.28), (1.58 * sx, y3 + 0.28), color: c.sub, w: 0.9pt)
  arr((-1.3 * sx, y3 + 0.28), (-1.58 * sx, y3 + 0.28), color: c.sub, w: 0.9pt)
})

// ── 第3章 ─────────────────────────────────────────────
// 図3.1：右へ走る波 a cos(kx − ωt)（青）と、左へ走る波の上下を逆にした −a cos(kx + ωt)（橙）と、その和 2a sin kx sin ωt（黒）。
// ωt = π/6、π/2、7π/6（1周期の 1/12、1/4、7/12）
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let lam = 5.0
  let A = 0.33
  let k = 2 * calc.pi / lam
  let xe = 2 * lam
  for (i, w, name) in ((0, calc.pi / 6, [$1 \/ 12$ 周期]), (1, calc.pi / 2, [$1 \/ 4$ 周期]), (2, 7 * calc.pi / 6, [$7 \/ 12$ 周期])) {
    let y0 = -1.62 * i
    line((0, y0), (xe, y0), stroke: ax)
    curve(x => (x, y0 + A * calc.cos(k * x - w)), 0, xe, n: 200, stroke: (paint: c.blue, thickness: 0.8pt))
    curve(x => (x, y0 - A * calc.cos(k * x + w)), 0, xe, n: 200, stroke: (paint: c.orange, thickness: 0.8pt, dash: "dashed"))
    curve(x => (x, y0 + 2 * A * calc.sin(k * x) * calc.sin(w)), 0, xe, n: 200, stroke: (paint: c.ink, thickness: 1.7pt))
    for m in range(5) { circle((m * lam / 2, y0), radius: 0.085, fill: c.red, stroke: none) }
    content((-0.3, y0), anchor: "east", lab(size: 8.5pt, fill: c.sub)[#name])
  }
  for m in range(5) {
    line((m * lam / 2, 0.72), (m * lam / 2, -1.62 * 2 - 0.72), stroke: (paint: c.red, thickness: 0.5pt, dash: "dotted"))
    content((m * lam / 2, 0.75), anchor: "south", lab(size: 8.5pt, fill: c.red)[節])
  }
  for m in range(4) { content(((m + 0.5) * lam / 2, 0.75), anchor: "south", lab(size: 8.5pt)[腹]) }
})

// 図3.2：両端を留めた長さ 0.65 m の弦。半波長が 1、2、3 個おさまる形（青）と、端が節にならない波長 1.0 m（灰）
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let Lx = 6.6
  let A = 0.42
  let rows = (
    (0.65 / 0.65, [波長 1.3 m], [231 Hz], c.blue),
    (2.0, [波長 0.65 m], [462 Hz], c.blue),
    (3.0, [波長 0.43 m], [692 Hz], c.blue),
    (0.65 * 2 / 1.0, [波長 1.0 m], [右端が節にならない], c.sub),
  )
  for (i, r) in rows.enumerate() {
    let (n, wl, f, col) = r
    let y0 = -1.08 * i - if i == 3 { 0.2 } else { 0 }
    line((0, y0), (Lx, y0), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
    rect((-0.16, y0 - 0.38), (0, y0 + 0.38), fill: c.sub.lighten(60%), stroke: none)
    rect((Lx, y0 - 0.38), (Lx + 0.16, y0 + 0.38), fill: c.sub.lighten(60%), stroke: none)
    curve(x => (x, y0 + A * calc.sin(n * calc.pi * x / Lx)), 0, Lx, n: 160, stroke: (paint: col, thickness: 1.3pt, dash: if i == 3 { "dashed" } else { none }))
    curve(x => (x, y0 - A * calc.sin(n * calc.pi * x / Lx)), 0, Lx, n: 160, stroke: (paint: col.lighten(45%), thickness: 0.7pt, dash: if i == 3 { "dashed" } else { none }))
    if i < 3 {
      for m in range(i + 2) { circle((m * Lx / (i + 1), y0), radius: 0.08, fill: c.red, stroke: none) }
    } else {
      circle((0, y0), radius: 0.08, fill: c.red, stroke: none)
    }
    content((-0.35, y0), anchor: "east", lab(size: 8.5pt)[#wl])
    content((Lx + 0.35, y0), anchor: "west", lab(size: 8.5pt, fill: col)[#f])
  }
})

// 図3.3：まん中をつまんだ三角の形（灰）と、基準振動を1つ、2つ、3つと足した和（青）。振幅は (8/π²)(1, −1/9, 1/25)
#let S33(x, n) = {
  let s = 0
  for (j, m) in (1, 3, 5).slice(0, n).enumerate() {
    s += calc.pow(-1, j) / (m * m) * calc.sin(m * calc.pi * x)
  }
  8 / (calc.pi * calc.pi) * s
}
#let fig33 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (w, h) = (3.7, 1.6)
  for (i, name) in ((0, [231 Hz だけ]), (1, [＋692 Hz]), (2, [＋1154 Hz])) {
    let ox = i * 4.8
    line((ox, 0), (ox + w, 0), stroke: ax)
    line((ox, 0), (ox + w / 2, h), (ox + w, 0), stroke: (paint: c.sub.lighten(25%), thickness: 1pt, dash: "dashed"))
    curve(x => (ox + x * w, S33(x, i + 1) * h), 0, 1, n: 160, stroke: (paint: c.blue, thickness: 1.4pt))
    for x in (0, 1) { circle((ox + x * w, 0), radius: 0.08, fill: c.red, stroke: none) }
    content((ox + w / 2, -0.15), anchor: "north", lab(size: 8.5pt)[#name])
  }
})

// ── 第4章 ─────────────────────────────────────────────
// 図4.1：頂上を平らにのばした山（斜面の横幅 0.5 m、高さ 1 cm、平らな頂上 1.0 m）と、エネルギー密度（斜面で 0.036 J/m、平らなところで 0）
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (3.6, 1.05)
  let y0 = 1.95
  let (a, b1, b2, d) = (0.5, 1.0, 2.0, 2.5)
  line((0.1 * sx, y0), (3.15 * sx, y0), stroke: ax)
  line((0.15 * sx, y0), (a * sx, y0), (b1 * sx, y0 + sy), (b2 * sx, y0 + sy), (d * sx, y0), (3.0 * sx, y0), stroke: (paint: c.blue, thickness: 1.4pt))
  arr((2.35 * sx, y0 + 0.85 * sy), (2.75 * sx, y0 + 0.85 * sy), color: c.sub, w: 0.9pt)
  content((2.78 * sx, y0 + 0.85 * sy), anchor: "west", lab(size: 8.5pt)[300 m/s])
  content((1.5 * sx, y0 + sy + 0.08), anchor: "south", lab(size: 8.5pt)[平らな頂上：速さ0、傾き0])
  content((0.62 * sx, y0 + 0.6 * sy), anchor: "east", lab(size: 8.5pt, fill: c.blue)[弦の形])
  // エネルギー密度
  let eh = 0.95
  rect((a * sx, 0), (b1 * sx, eh), fill: c.orange-l, stroke: (paint: c.orange, thickness: 1.2pt))
  rect((b2 * sx, 0), (d * sx, eh), fill: c.orange-l, stroke: (paint: c.orange, thickness: 1.2pt))
  line((0.1 * sx, 0), (3.15 * sx, 0), stroke: ax, mark: axmk)
  content((3.15 * sx + 0.1, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$（m）])
  for k in (0.5, 1, 1.5, 2, 2.5) {
    line((k * sx, -0.05), (k * sx, 0.05), stroke: ax)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
    if k != 1.5 { line((k * sx, eh), (k * sx, y0 - 0.05), stroke: (paint: c.line, thickness: 0.6pt, dash: "dotted")) }
  }
  for m in (0.75, 2.25) { content((m * sx, eh / 2), lab(size: 8.5pt, fill: c.orange)[0.036 J/m]) }
  content((1.5 * sx, eh / 2), lab(size: 8.5pt, fill: c.orange)[0])
  content((0.44 * sx, eh / 2), anchor: "east", { set par(leading: 0.4em); align(right, lab(size: 8.5pt, fill: c.orange)[エネルギー\ 密度]) })
})

// 図4.2：つなぎ目（x = 0）の前（青）と後（橙）。左の弦は線密度 1.0 g/m。
// 上：右が4倍（反射 −1/3、透過 2/3、速さ 1/2 なので幅も位置も 1/2）。下：右が 1/4（反射 +1/3、透過 4/3、速さ2倍なので幅も位置も2倍）
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (2.0, 1.0)
  let peak(xc, hw, h, y0, st) = line(((xc - hw) * sx, y0), (xc * sx, y0 + h * sy), ((xc + hw) * sx, y0), stroke: st)
  let bl = (paint: c.blue, thickness: 1.1pt, dash: "dashed")
  let og = (paint: c.orange, thickness: 1.5pt)
  for (i, B, C, r, w2, name) in (
    (0, -1 / 3, 2 / 3, 0.5, 2.4pt, [重い弦（線密度4倍）]),
    (1, 1 / 3, 4 / 3, 2.0, 0.5pt, [軽い弦（線密度 $1 \/ 4$）]),
  ) {
    let y0 = -2.75 * i
    line((-2.3 * sx, y0), (0, y0), stroke: (paint: c.sub, thickness: 1pt))
    line((0, y0), (4.2 * sx, y0), stroke: (paint: c.sub, thickness: w2))
    line((0, y0 - 0.55), (0, y0 + 1.2), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
    peak(-1.5, 0.5, 1, y0, bl)
    peak(-1.5, 0.5, B, y0, og)
    peak(1.5 * r, 0.5 * r, C, y0, og)
    content((-1.5 * sx, y0 + 1.12), anchor: "south", lab(size: 8.5pt, fill: c.blue)[来る山 1])
    content((2.2 * sx, y0 - 0.12), anchor: "north", lab(size: 8.5pt)[#name])
  }
  content((-1.5 * sx, -0.42), anchor: "north", lab(size: 8.5pt, fill: c.orange)[反射 $-1 \/ 3$])
  content((0.75 * sx, 0.74), anchor: "south", lab(size: 8.5pt, fill: c.orange)[透過 $2 \/ 3$])
  content((-1.5 * sx, -2.75 - 0.12), anchor: "north", lab(size: 8.5pt, fill: c.orange)[反射 $+1 \/ 3$])
  content((3.0 * sx, -2.75 + 1.4), anchor: "south", lab(size: 8.5pt, fill: c.orange)[透過 $4 \/ 3$])
})

// ── 第5章 ─────────────────────────────────────────────
// 図5.2：深い水の波。波長 10 m と 11 m の2つの波の和を、3つの時刻で（t = 0、10.4、20.8 s）。
// ω = √(gk)。●は1つの山、▲は強弱の模様の頂上。x = 30 m でそろえて出発する
#let gg = 9.8
#let K1 = 2 * calc.pi / 10
#let K2 = 2 * calc.pi / 11
#let W1 = calc.sqrt(gg * K1)
#let W2 = calc.sqrt(gg * K2)
#let T51 = 1 / (W2 / K2 - W1 / K1)   // 長い波が 1 m 追いつく時間（約 5.2 s）
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.083
  let A = 0.34
  let x0 = 30
  let vg = (W1 - W2) / (K1 - K2)
  let vp = (W1 + W2) / (K1 + K2)
  for (i, t, name) in ((0, 0, [0 s]), (1, 2 * T51, [10 s 後]), (2, 4 * T51, [21 s 後])) {
    let y0 = -2.15 * i
    line((0, y0), (150 * sx, y0), stroke: ax)
    let env(x) = 2 * A * calc.abs(calc.cos((K1 - K2) / 2 * (x - x0) - (W1 - W2) / 2 * t))
    for s in (1, -1) {
      curve(x => (x * sx, y0 + s * env(x)), 0, 150, n: 300, stroke: (paint: c.orange, thickness: 0.8pt, dash: "dashed"))
    }
    curve(x => (x * sx, y0 + A * (calc.cos(K1 * (x - x0) - W1 * t) + calc.cos(K2 * (x - x0) - W2 * t))), 0, 150, n: 1000, stroke: (paint: c.blue, thickness: 0.9pt))
    let xe = (x0 + vg * t) * sx
    line((xe - 0.12, y0 + 2 * A + 0.32), (xe + 0.12, y0 + 2 * A + 0.32), (xe, y0 + 2 * A + 0.1), close: true, fill: c.orange, stroke: none)
    let xc = x0 + vp * t
    circle((xc * sx, y0 + env(xc)), radius: 0.095, fill: c.red, stroke: none)
    content((-0.2, y0), anchor: "east", lab(size: 8.5pt, fill: c.sub)[#name])
  }
  let y2 = -2.15 * 2
  line((0, y2 - 0.95), (150 * sx, y2 - 0.95), stroke: ax)
  for k in (0, 30, 60, 90, 120, 150) {
    line((k * sx, y2 - 1.0), (k * sx, y2 - 0.9), stroke: ax)
    content((k * sx, y2 - 1.08), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$#if k == 150 [~m]])
  }
})

// 図5.3：深い水の波の ω = √(gk)。点 P（波長 10 m）で、原点からの直線の傾きが山の速さ 3.95 m/s、接線の傾きが群れの速さ 2.0 m/s
#let fig53 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (5.0, 0.95)
  let f(k) = calc.sqrt(gg * k)
  line((-0.15, 0), (1.42 * sx, 0), stroke: ax, mark: axmk)
  line((0, -0.15), (0, 3.95 * sy), stroke: ax, mark: axmk)
  content((1.42 * sx + 0.08, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[波数 $k$（rad/m）])
  content((0, 3.95 * sy + 0.08), anchor: "south", lab(size: 8pt, fill: c.sub)[角振動数 $omega$（rad/s）])
  for k in (0.5, 1) {
    line((k * sx, -0.05), (k * sx, 0.05), stroke: ax)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  for w in (1, 2, 3) {
    line((-0.05, w * sy), (0.05, w * sy), stroke: ax)
    content((-0.12, w * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#w$])
  }
  let vp = W1 / K1
  let vg = vp / 2
  line((0, 0), (0.86 * sx, 0.86 * vp * sy), stroke: (paint: c.red, thickness: 1pt, dash: "dashed"))
  line((0.12 * sx, (W1 + vg * (0.12 - K1)) * sy), (1.18 * sx, (W1 + vg * (1.18 - K1)) * sy), stroke: (paint: c.orange, thickness: 1.2pt))
  // 原点の近くは傾きが大きいので、k = s² と置いて点を細かくとる
  curve(s => (s * s * sx, f(s * s) * sy), 0, calc.sqrt(1.32), n: 120, stroke: (paint: c.blue, thickness: 1.4pt))
  circle((K1 * sx, W1 * sy), radius: 0.09, fill: c.blue, stroke: none)
  content((K1 * sx + 0.12, W1 * sy - 0.12), anchor: "north-west", lab(size: 8.5pt, fill: c.blue)[波長 10 m])
  content((0.86 * sx - 0.15, 0.86 * vp * sy + 0.02), anchor: "east", lab(size: 8.5pt, fill: c.red)[傾き 3.95 m/s：山の速さ])
  content((1.18 * sx + 0.12, (W1 + vg * (1.18 - K1)) * sy + 0.12), anchor: "west", lab(size: 8.5pt, fill: c.orange)[傾き 2.0 m/s：かたまりの速さ])
})

// ── 第6章 ─────────────────────────────────────────────
// 図6.1：点から広がる波。距離 1 m で面積1の面を通ったエネルギーは、距離 2 m では面積4の面に広がる（面は見やすいように平らに描く）
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // 3次元の点 (距離 X、横 Y、縦 Z) を紙の上に写す（斜めに見た図）
  let pr(X, Y, Z) = (3.7 * X + 0.42 * Y * 1.45, 1.45 * Z + 0.30 * Y * 1.45)
  let q = 0.42
  let face(X, col, fc) = {
    let s = q * X
    line(pr(X, -s, -s), pr(X, s, -s), pr(X, s, s), pr(X, -s, s), close: true, fill: fc, stroke: (paint: col, thickness: 1.1pt))
  }
  for (a, b) in ((-1, -1), (1, -1), (1, 1), (-1, 1)) {
    line((0, 0), pr(2, 2 * q * a, 2 * q * b), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  }
  face(2, c.orange, c.orange-l.transparentize(20%))
  line(pr(2, 0, -2 * q), pr(2, 0, 2 * q), stroke: (paint: c.orange, thickness: 0.8pt))
  line(pr(2, -2 * q, 0), pr(2, 2 * q, 0), stroke: (paint: c.orange, thickness: 0.8pt))
  face(1, c.orange, c.orange-l.transparentize(10%))
  circle((0, 0), radius: 0.12, fill: c.ink, stroke: none)
  content((-0.2, 0), anchor: "east", lab(size: 8.5pt)[波源])
  let yb = -1.92
  content((3.7, yb), anchor: "north", lab(size: 8.5pt)[距離 1 m：面積 1])
  content((7.4, yb), anchor: "north", lab(size: 8.5pt)[距離 2 m：面積 4])
})

// 図6.2：同じ位相で鳴る2つのスピーカー（間隔 1.0 m、波長 0.50 m）。青の円弧は波の山、赤は強め合う線（道のりの差 0、±1 波長）
// P：3.0 m と 3.5 m（差は1波長）。Q：3.0 m と 3.25 m（差は半波長）
#let fig62 = cetz.canvas(length: 1.5cm, {
  import cetz.draw: *
  let lam = 0.5
  let h = 0.5
  let Y = 1.85
  let Xm = 3.45
  // 山の円弧（枠 |y| ≤ Y、0 ≤ x ≤ Xm の中だけ）
  for ys in (h, -h) {
    for n in range(1, 9) {
      let r = n * lam
      let pts = ()
      for j in range(181) {
        let th = -90deg + j * 1deg
        let p = (r * calc.cos(th), ys + r * calc.sin(th))
        if p.at(0) <= Xm and calc.abs(p.at(1)) <= Y { pts.push(p) } else {
          if pts.len() > 1 { line(..pts, stroke: (paint: c.blue.lighten(45%), thickness: 0.5pt)) }
          pts = ()
        }
      }
      if pts.len() > 1 { line(..pts, stroke: (paint: c.blue.lighten(45%), thickness: 0.5pt)) }
    }
  }
  // 強め合う線：y = ±0.25 √(1 + x²/0.1875)
  let aa = lam / 2
  let bb2 = h * h - aa * aa
  line((0, 0), (Xm, 0), stroke: (paint: c.red, thickness: 1.2pt))
  for s in (1, -1) {
    curve(x => (x, s * aa * calc.sqrt(1 + x * x / bb2)), 0, 3.3, n: 80, stroke: (paint: c.red, thickness: 1.2pt))
  }
  for (ys, name) in ((h, [A]), (-h, [B])) {
    circle((0, ys), radius: 0.06, fill: c.ink, stroke: none)
    content((-0.12, ys), anchor: "east", lab[#name])
  }
  line((-0.42, -h), (-0.42, h), stroke: ax, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((-0.48, 0), anchor: "east", lab(size: 8.5pt, fill: c.sub)[1.0 m])
  // P と Q
  let P = (calc.sqrt(9 - calc.pow(1.625 - h, 2)), 1.625)
  let Q = (calc.sqrt(9 - calc.pow(0.78125 - h, 2)), 0.78125)
  let thin = (paint: c.ink, thickness: 0.6pt, dash: "dashed")
  line((0, h), P, stroke: thin)
  line((0, -h), P, stroke: thin)
  circle(P, radius: 0.055, fill: c.ink, stroke: none)
  circle(Q, radius: 0.055, fill: c.ink, stroke: none)
  content((P.at(0) + 0.72, P.at(1) - 0.02), anchor: "west", lab(size: 8.5pt)[P：差は1波長（強め合う）])
  content((P.at(0) + 0.72, Q.at(1)), anchor: "west", lab(size: 8.5pt)[Q：差は半波長（弱め合う）])
  line((P.at(0) + 0.68, P.at(1) - 0.02), (P.at(0) + 0.08, P.at(1)), stroke: (paint: c.sub, thickness: 0.5pt))
  line((P.at(0) + 0.68, Q.at(1)), (Q.at(0) + 0.08, Q.at(1)), stroke: (paint: c.sub, thickness: 0.5pt))
  content((P.at(0) + 0.72, 0), anchor: "west", lab(size: 8.5pt)[差0（強め合う）])
})

// 図6.3：重なった波の強さ（1つだけのときを1とする）4 cos²(π·差/0.50 m)。平均は2（橙の破線）
#let I63(d) = 4 * calc.pow(calc.cos(calc.pi * d / 0.5), 2)
#let fig63 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (8.4, 0.62)
  // 平均より上の山と、下の谷に色をつける
  let N = 25
  for j in range(5) {
    // I = 2 となるのは、差が 0.125、0.375、0.625、0.875 m
    let a = calc.max(0, -0.125 + 0.25 * j)
    let b = calc.min(1, 0.125 + 0.25 * j)
    let pts = range(N + 1).map(i => { let d = a + (b - a) * i / N; (d * sx, I63(d) * sy) })
    line((a * sx, 2 * sy), ..pts, (b * sx, 2 * sy), close: true, fill: if calc.rem(j, 2) == 0 { c.orange-l } else { c.gray-l }, stroke: none)
  }
  line((-0.15, 0), (1 * sx + 0.45, 0), stroke: ax, mark: axmk)
  line((0, -0.15), (0, 4.6 * sy), stroke: ax, mark: axmk)
  content((1 * sx + 0.53, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[道のりの差（m）])
  content((0, 4.6 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[強さ])
  for (d, l) in ((0.25, [$0.25$]), (0.5, [$0.50$]), (0.75, [$0.75$]), (1, [$1.0$])) {
    line((d * sx, -0.05), (d * sx, 0.05), stroke: ax)
    content((d * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, l))
  }
  for k in (2, 4) {
    line((-0.05, k * sy), (0.05, k * sy), stroke: ax)
    content((-0.12, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  line((0, 2 * sy), (1 * sx, 2 * sy), stroke: (paint: c.orange, thickness: 1pt, dash: "dashed"))
  content((1 * sx + 0.12, 2 * sy), anchor: "west", lab(size: 8.5pt, fill: c.orange)[平均 2])
  curve(d => (d * sx, I63(d) * sy), 0, 1, n: 240, stroke: (paint: c.blue, thickness: 1.4pt))
  circle((0.5 * sx, 4 * sy), radius: 0.08, fill: c.ink, stroke: none)
  content((0.5 * sx, 4 * sy + 0.1), anchor: "south", lab(size: 8.5pt)[P])
  circle((0.25 * sx, 0), radius: 0.08, fill: c.ink, stroke: none)
  content((0.25 * sx, 0.14), anchor: "south", lab(size: 8.5pt)[Q])
})

// 図1.1　自然長の等しいばね。ずれの1単位を0.12 cmで描く。
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let spring(a, b) = {
    line((a, 0), ..range(17).map(i => (a + (b - a) * (i + 1) / 18, if calc.even(i) { 0.12 } else { -0.12 })), (b, 0), stroke: c.sub + 0.85pt)
  }
  let xs = (0, 4.36, 8.96)
  spring(xs.first(), xs.at(1))
  spring(xs.at(1), xs.last())
  for (i, u) in (1, 4, 9).enumerate() {
    let x = xs.at(i)
    circle((x, 0), radius: 0.21, fill: c.blue, stroke: none)
    content((x, -0.55), lab(fill: c.blue)[ずれ#u])
  }
  for (dx, number) in ((-1.8, 3), (3, 5)) {
    arr((4.36, 0.52), (4.36 + dx, 0.52), color: c.red, w: 1.4pt)
    content((4.36 + dx / 2, 0.8), lab(fill: c.red)[#number])
  }
  arr((4.36, 1.25), (5.56, 1.25), color: c.green, w: 1.5pt)
  content((5.78, 1.25), anchor: "west", lab(fill: c.green)[合計2])
})

// 図4.3　入射波と反射波を違う時刻に描き、端からの距離をずらす。
#let fig43 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for (x, sign, name) in ((0, -1, [固定端]), (7, 1, [自由端])) {
    line((x, 0), (x + 5.6, 0), stroke: ax)
    line((x + 5.6, -0.8), (x + 5.6, 0.83), stroke: c.ink + 1.4pt)
    if sign == 1 { circle((x + 5.6, 0), radius: 0.11, fill: white, stroke: c.ink + 0.8pt) }
    else { circle((x + 5.6, 0), radius: 0.09, fill: c.ink, stroke: none) }
    content((x + 5.6, 1.15), lab(name))
    for (a, h, col, d) in ((1.35, sign, c.orange, -1), (3.88, 1, c.blue, 1)) {
      line((x + a - 1, 0), (x + a - 0.5, 0.64 * h), (x + a + 0.5, 0.64 * h), (x + a + 1, 0),
        stroke: if d == 1 { (paint: col, dash: "dashed", thickness: 1.3pt) } else { col + 1.3pt })
      arr((x + a - d * 0.49, h), (x + a + d * 0.49, h), color: col)
    }
  }
})

// 図5.1　図5.2と同じ2波を群速度で動く船から観測する。
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let vg = (W1 - W2) / (K1 - K2)
  let vp = (W1 + W2) / (K1 + K2)
  let env(x) = 0.42 * calc.cos((K1 - K2) * x / 2)
  line((0, -2.92), (0, 0.66), stroke: ax)
  content((0, 0.87), lab()[船の位置])
  for (i, t) in ((0, -10), (1, 0), (2, 10)) {
    let y = -1.24 * i
    content((-5.7, y), anchor: "east", lab()[$#t$ s])
    for sign in (-1, 1) {
      curve(x => (0.1 * x, y + sign * env(x)), -55, 55, n: 100, stroke: (paint: c.orange, thickness: 0.85pt, dash: "dashed"))
    }
    let crest = (vp - vg) * t
    curve(x => (0.1 * x, y + env(x) * calc.cos((K1 + K2) * (x - crest) / 2)), -55, 55, n: 500, stroke: c.blue + 0.95pt)
    circle((0.1 * crest, y + env(crest)), radius: 0.09, fill: c.blue, stroke: none)
  }
})
