// 読み物 第55巻の図（CeTZ）
// 曲線はすべて式から描く。式と、図に書いた数は checks/check_r55.py で確かめる。
// 色の意味（章をまたいで変えない）：準位と、原子・分子のもつもの＝青。光と、光に誘われる移り方＝橙。
//   反結合性の軌道・ずれた色の光＝橙（本編 図4.1・4.2・6.2 と同じ）。くみ上げ＝紫。比べる相手（もとの高さ、水素、点線の目安）＝灰。
//   図6.3 だけは本編 図11.2 と同じ（熱の光＝橙、レーザー＝青、1つの原子＝緑）。
// 章のファイルからは、使う図の名前だけを import する（companion.typ の部品を上書きしないように）。

#import "@preview/cetz:0.5.3"
#import "/template/common/physics.typ": c
#import "/template/common/figs.typ": arr, curve, lab, xy-axes, fplot

// 波の形をした矢印（光）。a から b へ、横向きだけ
#let wave(a, b, amp: 0.1, len: 0.32, color: c.orange, w: 0.9pt) = {
  import cetz.draw: *
  let (x0, y0) = a
  let (x1, y1) = b
  let s = if x1 > x0 { 1 } else { -1 }
  let L = calc.abs(x1 - x0) - 0.16
  let n = 60
  line(..range(n + 1).map(i => { let t = L * i / n; (x0 + s * t, y0 + amp * calc.sin(2 * calc.pi * t / len)) }), stroke: (paint: color, thickness: w))
  line((x1 - s * 0.17, y1), (x1, y1), stroke: (paint: color, thickness: w), mark: (end: "stealth", fill: color, scale: 0.5))
}

// ── 見取り図（はじめに 図0.1、おわりに 図0.2）─────────────────
// route: true のとき、この巻でたどった道を、章の番号つきの太い線で重ねる
#let map-draw(route: false) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.8pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  let mk2 = (start: "stealth", end: "stealth", fill: c.sub, scale: 0.5)
  let small(b, col) = text(size: 8pt, fill: col, b)
  // 左の箱の右端 Bx、光の箱の左右 Lx・Rx、右の箱の左端 Qx、右の3つの箱の高さ Y
  let Bx = 3.2
  let Lx = 5.9
  let Rx = 7.8
  let Qx = 10.0
  let Y = (4.2, 2.55, 0.9)
  // 道（太い線）は矢印の下に敷く
  if route {
    let rt = (paint: c.purple.transparentize(45%), thickness: 5pt, cap: "round")
    line((Bx + 0.1, 4.4), (Lx - 0.1, 4.4), stroke: rt)
    line((Bx + 0.1, 3.4), (Lx - 0.1, 3.4), stroke: rt)
    line((Bx + 0.1, 0.9), (Lx - 0.1, 0.9), stroke: rt)
    for y in Y { line((Rx + 0.1, y), (Qx - 0.1, y), stroke: rt) }
  }
  // 左：中のしくみ
  rect((0, 2.9), (Bx, 5.05), radius: 0.12, fill: c.blue-l, stroke: (paint: c.blue, thickness: 1pt))
  content((Bx / 2, 4.7), text(size: 9.5pt, weight: "bold", fill: c.blue)[原子の準位])
  content((Bx / 2, 4.22), small([電子の速さとスピン], c.ink))
  content((Bx / 2, 3.77), small([原子核の弱い磁石], c.ink))
  content((Bx / 2, 3.32), small([ならした電子の雲], c.ink))
  rect((0, 0.05), (Bx, 1.75), radius: 0.12, fill: c.blue-l, stroke: (paint: c.blue, thickness: 1pt))
  content((Bx / 2, 1.38), text(size: 9.5pt, weight: "bold", fill: c.blue)[分子の準位])
  content((Bx / 2, 0.9), small([電子の組がつなぐ], c.ink))
  content((Bx / 2, 0.45), small([揺れる・回る], c.ink))
  // まん中：光
  rect((Lx, 0.05), (Rx, 5.05), radius: 0.12, fill: c.orange-l, stroke: (paint: c.orange, thickness: 1pt))
  content(((Lx + Rx) / 2, 4.7), text(size: 9.5pt, weight: "bold", fill: c.orange)[光])
  for (y, t) in ((3.85, [エネルギー]), (2.85, [そろい方]), (1.85, [運動量]), (0.85, [粒])) {
    rect((Lx + 0.12, y - 0.27), (Rx - 0.12, y + 0.27), radius: 0.08, fill: if route { c.orange } else { white }, stroke: (paint: c.orange, thickness: 0.6pt))
    content(((Lx + Rx) / 2, y), text(size: 8pt, weight: if route { "bold" } else { "regular" }, fill: if route { white } else { c.ink }, t))
  }
  // 矢印
  line((Bx + 0.06, 4.4), (Lx - 0.06, 4.4), stroke: st, mark: mk)
  content(((Bx + Lx) / 2, 4.54), anchor: "south", lab(size: 8pt)[間隔が、色になる])
  line((Bx + 0.06, 3.4), (Lx - 0.06, 3.4), stroke: st, mark: mk2)
  content(((Bx + Lx) / 2, 3.26), anchor: "north", lab(size: 8pt)[上がる・下りる])
  line((Bx + 0.06, 0.9), (Lx - 0.06, 0.9), stroke: st, mark: mk)
  content(((Bx + Lx) / 2, 1.04), anchor: "south", lab(size: 8pt)[間隔が、色になる])
  // 右：できること
  for (y, t1, t2, l) in (
    (Y.at(0), [育てる], [レーザー], [写しが増える]),
    (Y.at(1), [冷やす], [室温の100万分の1], [蹴られる]),
    (Y.at(2), [数える], [粒の来かた], [1粒ずつ届く]),
  ) {
    line((Rx + 0.06, y), (Qx - 0.06, y), stroke: st, mark: mk)
    content(((Rx + Qx) / 2, y + 0.14), anchor: "south", lab(size: 8pt, l))
    rect((Qx, y - 0.6), (13.0, y + 0.6), radius: 0.12, fill: c.purple-l, stroke: (paint: c.purple, thickness: 1pt))
    content(((Qx + 13.0) / 2, y + 0.22), text(size: 9.5pt, weight: "bold", fill: c.purple, t1))
    content(((Qx + 13.0) / 2, y - 0.25), small(t2, c.ink))
  }
  // 章の番号
  if route {
    let tag(p, n) = {
      circle(p, radius: 0.2, fill: c.purple, stroke: none)
      content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
    }
    tag((0.0, 5.05), 1)
    tag((3.2, 5.05), 2)
    tag((0.0, 1.75), 3)
    tag((4.55, 3.72), 4)
    tag((10.0, 4.8), 5)
    tag((10.0, 3.15), 6)
    tag((10.0, 1.5), 6)
  }
})
#let figmap = map-draw(route: false)
#let figmap2 = map-draw(route: true)

// ── 第1章 ─────────────────────────────────────────────
// 図1.1：水素の準位と、2か所の拡大。左の縮尺は 0.25 cm/eV（−13.6、−3.4、−1.51 eV）。
// 右上：n = 2 の微細構造（破線がもとの高さ。単位 1.13e-5 eV で −1 と −5）。右下：1s の超微細構造（+1/4 と −3/4）
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.25
  let ref = (paint: c.sub, thickness: 0.7pt, dash: "dashed")
  for (n, e) in ((1, -13.6), (2, -3.4), (3, -1.511)) {
    line((0.9, e * s), (3.0, e * s), stroke: 1.3pt + c.blue)
    content((0.8, e * s), anchor: "east", lab(size: 8pt, fill: c.blue)[$n = #n$])
  }
  arr((1.6, -1.511 * s - 0.03), (1.6, -3.4 * s + 0.03), color: c.orange, w: 1.2pt, s: 0.45)
  content((1.75, -2.47 * s), anchor: "west", lab(size: 8pt, fill: c.orange)[赤い光])
  content((1.95, -0.2), anchor: "south", lab(size: 8pt, fill: c.sub)[数 eV の目盛りで見る])
  // 拡大の印
  let zoom(y, ya, yb) = {
    line((3.05, y), (4.8, ya), stroke: (paint: c.line, thickness: 0.6pt))
    line((3.05, y), (4.8, yb), stroke: (paint: c.line, thickness: 0.6pt))
    rect((4.8, yb), (11.4, ya), radius: 0.1, fill: c.gray-l, stroke: (paint: c.line, thickness: 0.6pt))
  }
  // 右上：微細構造（1 単位 = 0.26 cm）
  zoom(-3.4 * s, 0.35, -1.5)
  let y0 = 0.05
  line((5.1, y0), (8.2, y0), stroke: ref)
  content((8.3, y0 + 0.04), anchor: "west", lab(size: 8pt, fill: c.sub)[もとの高さ])
  line((5.1, y0 - 0.26), (8.2, y0 - 0.26), stroke: 1.3pt + c.blue)
  line((5.1, y0 - 1.3), (8.2, y0 - 1.3), stroke: 1.3pt + c.blue)
  content((8.3, y0 - 0.32), anchor: "west", lab(size: 8pt, fill: c.blue)[$j = 3 \/ 2$])
  content((8.3, y0 - 1.3), anchor: "west", lab(size: 8pt, fill: c.blue)[$j = 1 \/ 2$])
  line((5.6, y0 - 0.3), (5.6, y0 - 1.26), stroke: 0.7pt + c.ink, mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((5.75, y0 - 0.78), anchor: "west", lab(size: 8pt)[$4.5 times 10^(-5)$~eV])
  content((11.3, -0.62), anchor: "east", lab(size: 8pt, fill: c.sub)[微細構造])
  // 右下：超微細構造（1 単位 = 0.95 cm）
  zoom(-13.6 * s, -1.85, -3.6)
  let y1 = -2.47
  line((5.1, y1), (8.2, y1), stroke: ref)
  line((5.1, y1 + 0.2375), (8.2, y1 + 0.2375), stroke: 1.3pt + c.blue)
  line((5.1, y1 - 0.7125), (8.2, y1 - 0.7125), stroke: 1.3pt + c.blue)
  content((8.3, y1 + 0.2375), anchor: "west", lab(size: 8pt, fill: c.blue)[3重項])
  content((8.3, y1 - 0.7125), anchor: "west", lab(size: 8pt, fill: c.blue)[1重項])
  line((5.6, y1 + 0.2), (5.6, y1 - 0.675), stroke: 0.7pt + c.ink, mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((5.75, y1 - 0.34), anchor: "west", lab(size: 8pt)[$5.9 times 10^(-6)$~eV])
  content((11.3, y1 - 0.25), anchor: "east", lab(size: 8pt, fill: c.sub)[超微細構造])
})

// 図1.2：1s の4つの状態。3つが 1/4 ずつ上がり、1つが 3/4 下がる（1 = 1.7 cm）
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.7
  line((-0.4, 0), (7.4, 0), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"))
  content((-0.5, 0), anchor: "east", lab(size: 8pt, fill: c.sub)[もとの高さ])
  for (i, h) in ((0, 0.25), (1, 0.25), (2, 0.25), (3, -0.75)) {
    let x = 0.4 + i * 1.5 + if i == 3 { 0.7 } else { 0 }
    line((x - 0.42, h * s), (x + 0.42, h * s), stroke: 1.4pt + c.blue)
    line((x, 0), (x, h * s - if h > 0 { 0.03 } else { -0.03 }), stroke: 0.8pt + c.ink, mark: (end: "stealth", fill: c.ink, scale: 0.4))
  }
  content((1.9, 0.62), anchor: "south", lab(size: 8.5pt, fill: c.blue)[3つの状態が、$1 \/ 4$ ずつ上がる])
  content((5.05, -0.55 * s), anchor: "east", lab(size: 8.5pt, fill: c.blue)[1つの状態が、$3 \/ 4$ 下がる])
  // 光
  line((6.75, 0.25 * s), (7.9, 0.25 * s), stroke: (paint: c.line, thickness: 0.6pt))
  line((6.1, -0.75 * s), (7.9, -0.75 * s), stroke: (paint: c.line, thickness: 0.6pt))
  arr((7.7, 0.25 * s - 0.03), (7.7, -0.75 * s + 0.03), color: c.orange, w: 1.2pt, s: 0.5)
  content((7.85, -0.25 * s), anchor: "west", lab(size: 8.5pt, fill: c.orange)[波長 21 cm\ の電波])
})

// ── 第2章 ─────────────────────────────────────────────
// 図2.1：(左) ならした雲と、外側の電子に見える電荷。(右) ナトリウムの準位と、水素の n = 3 の準位（0.6 cm/eV）
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // 左：丸い雲
  let O = (1.9, -1.5)
  for i in range(14) {
    let r = 1.1 * (14 - i) / 14
    circle(O, radius: r, fill: c.blue.transparentize(94%), stroke: none)
  }
  circle(O, radius: 0.13, fill: c.red, stroke: none)
  content((O.at(0), O.at(1) - 0.2), anchor: "north", lab(size: 8pt, fill: c.red)[$+11$])
  content((O.at(0), O.at(1) + 1.18), anchor: "south", lab(size: 8pt, fill: c.blue)[10個の電子の雲（$-10$）])
  circle((3.75, -1.5), radius: 0.09, fill: c.blue, stroke: none)
  content((3.9, -1.67), anchor: "north", lab(size: 8pt)[外の電子には\ $+1$ に見える])
  circle((O.at(0) - 0.5, O.at(1) + 0.32), radius: 0.09, fill: c.blue, stroke: none)
  line((O.at(0) - 0.55, O.at(1) + 0.24), (0.6, -2.72), stroke: (paint: c.sub, thickness: 0.5pt))
  content((1.3, -2.75), anchor: "north", lab(size: 8pt)[しみこむと、もっと大きく見える])
  // 右：準位
  let s = 0.6
  let X = 6.6
  line((X, 0.1), (X, -5.5 * s), stroke: (paint: c.sub, thickness: 0.5pt))
  for y in (0, -1, -2, -3, -4, -5) {
    line((X - 0.05, y * s), (X + 0.05, y * s), stroke: (paint: c.sub, thickness: 0.5pt))
    content((X - 0.1, y * s), anchor: "east", lab(size: 8pt, fill: c.sub)[#if y == 0 [0] else [$#y$]])
  }
  content((X, 0.18), anchor: "south", lab(size: 8pt, fill: c.sub)[eV])
  line((X + 0.3, -1.51 * s), (X + 5.9, -1.51 * s), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  content((X + 5.9, -1.51 * s + 0.08), anchor: "south-east", lab(size: 8pt, fill: c.sub)[水素の $n = 3$])
  for (x, e, l) in ((0.5, -5.14, [3s]), (2.3, -3.04, [3p]), (4.1, -1.52, [3d])) {
    line((X + x, e * s), (X + x + 1.1, e * s), stroke: 1.4pt + c.blue)
    content((X + x + 0.55, e * s - 0.08), anchor: "north", lab(size: 8.5pt, fill: c.blue, l))
  }
  arr((X + 2.35, -3.04 * s - 0.04), (X + 1.45, -5.14 * s + 0.06), color: c.orange, w: 1.1pt, s: 0.45)
  content((X + 2.1, -4.3 * s), anchor: "west", lab(size: 8pt, fill: c.orange)[黄色い光 2.1 eV])
  content((X + 0.2, -0.55 * s), anchor: "west", lab(size: 8pt)[しみこむほど、低い])
})

// ── 第3章 ─────────────────────────────────────────────
// 図3.1：2つの原子の上の波を、足した形と引いた形（原子核を結ぶ軸の上。間隔 2.5 a0、φ = e^(−|x|)）。下の帯は濃さ（2乗）
#let R31 = 2.5
#let S31 = calc.exp(-R31) * (1 + R31 + R31 * R31 / 3)
#let pa31(x) = calc.exp(-calc.abs(x + R31 / 2))
#let pb31(x) = calc.exp(-calc.abs(x - R31 / 2))
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.62
  let sy = 1.15
  let n = 160
  for (ox, sg, col, name) in ((0, 1, c.blue, [足した波]), (6.7, -1, c.orange, [引いた波])) {
    let N = 1 / calc.sqrt(2 * (1 + sg * S31))
    let f(x) = N * (pa31(x) + sg * pb31(x))
    group({
      translate((ox, 0))
      line((-4.4 * sx, 0), (4.4 * sx, 0), stroke: (paint: c.sub, thickness: 0.5pt))
      line(..range(n + 1).map(i => { let x = -4.3 + 8.6 * i / n; (x * sx, N * pa31(x) * sy) }), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
      line(..range(n + 1).map(i => { let x = -4.3 + 8.6 * i / n; (x * sx, sg * N * pb31(x) * sy) }), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
      line(..range(n + 1).map(i => { let x = -4.3 + 8.6 * i / n; (x * sx, f(x) * sy) }), stroke: 1.4pt + col)
      content((0, 1.12), anchor: "south", text(size: 9pt, weight: "bold", fill: col, name))
      // 濃さの帯
      let yb = -1.6
      let m = 86
      for i in range(m) {
        let x = -4.3 + 8.6 * (i + 0.5) / m
        let d = calc.pow(calc.min(1, f(x) * f(x) / 0.78), 0.7)  // 見やすいように、うすいところを少し濃くする（順番は変わらない）
        rect((( -4.3 + 8.6 * i / m) * sx, yb), ((-4.3 + 8.6 * (i + 1) / m) * sx + 0.004, yb + 0.42), fill: color.mix((col, d * 100%), (white, (1 - d) * 100%), space: rgb), stroke: none)
      }
      rect((-4.3 * sx, yb), (4.3 * sx, yb + 0.42), stroke: (paint: c.line, thickness: 0.6pt))
      for x in (-R31 / 2, R31 / 2) {
        circle((x * sx, 0), radius: 0.075, fill: c.red, stroke: none)
        circle((x * sx, yb + 0.21), radius: 0.075, fill: c.red, stroke: 0.4pt + white)
      }
      content((0, yb - 0.1), anchor: "north", lab(size: 8pt, fill: c.ink)[#if sg > 0 [あいだも濃い] else [まん中で0]])
    })
  }
  content((-2.8, -1.39), anchor: "east", lab(size: 8pt, fill: c.sub)[濃さ])
})

// 図3.2：原子核の間隔と、エネルギー（水素分子イオン。1s の組み合わせで計算した曲線。1 a0 = 0.0529 nm、27.21 eV が単位）
// 谷の中の線は、谷の底を放物線とみたときの振動の段（−1.76 + 0.224(v + 1/2) eV、v = 0〜3）
#let Sf32(R) = calc.exp(-R) * (1 + R + R * R / 3)
#let Jf32(R) = -(1 / R) * (1 - (1 + R) * calc.exp(-2 * R))
#let Kf32(R) = -(1 + R) * calc.exp(-R)
#let Up32(R) = (1 / R + (Jf32(R) + Kf32(R)) / (1 + Sf32(R))) * 27.2114
#let Um32(R) = (1 / R + (Jf32(R) - Kf32(R)) / (1 - Sf32(R))) * 27.2114
// 結合性の曲線が高さ E になるところ（a と b のあいだで二分法）
#let root32(E, a, b) = {
  let (lo, hi) = (a, b)
  let fl = Up32(lo) - E
  for _ in range(40) {
    let m = (lo + hi) / 2
    if (Up32(m) - E) * fl > 0 { lo = m } else { hi = m }
  }
  (lo + hi) / 2
}
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a0 = 0.0529
  let sx = 21.0   // 1 nm = 21 cm
  let sy = 0.78   // 1 eV
  let st = (paint: c.sub, thickness: 0.5pt)
  let yb = -2.35 * sy   // 目盛りの文字が曲線と重ならないように、横軸は下に置く
  line((0, yb), (0.40 * sx, yb), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0.385 * sx, 0), stroke: (paint: c.line, thickness: 0.6pt, dash: "dashed"))
  line((0, yb), (0, 3.5 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.40 * sx + 0.06, yb), anchor: "west", lab(size: 8pt, fill: c.sub)[原子核の間隔（nm）])
  content((-0.1, 3.5 * sy + 0.06), anchor: "south-west", lab(size: 8pt, fill: c.sub)[エネルギー（eV）])
  content((-0.1, 0), anchor: "east", lab(size: 8pt, fill: c.sub)[0])
  for x in (0.1, 0.2, 0.3) {
    line((x * sx, yb - 0.05), (x * sx, yb + 0.05), stroke: st)
    content((x * sx, yb - 0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[#x])
  }
  for y in (-2, -1, 1, 2, 3) {
    line((-0.05, y * sy), (0.05, y * sy), stroke: st)
    content((-0.1, y * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#y$])
  }
  // 振動の段
  for v in range(4) {
    let E = -1.764 + 0.2245 * (v + 0.5)
    let r1 = root32(E, 1.3, 2.49)
    let r2 = root32(E, 2.49, 6.0)
    line((r1 * a0 * sx, E * sy), (r2 * a0 * sx, E * sy), stroke: 0.8pt + c.blue.lighten(35%))
  }
  let pts(f, a, b) = range(0, 121).map(i => { let R = a + (b - a) * i / 120; (R * a0 * sx, f(R) * sy) })
  line(..pts(Up32, 1.385, 7.2), stroke: 1.3pt + c.blue)
  line(..pts(Um32, 3.1, 7.2), stroke: 1.3pt + c.orange)
  content((0.215 * sx, 1.75 * sy), anchor: "west", lab(size: 8.5pt, fill: c.orange)[引いた波（どこでも反発）])
  content((0.225 * sx, -1.3 * sy), anchor: "west", lab(size: 8.5pt, fill: c.blue)[足した波（谷ができる）])
  // 結合の長さ
  line((2.49 * a0 * sx, -1.764 * sy - 0.06), (2.49 * a0 * sx, yb - 0.42), stroke: (paint: c.ink, thickness: 0.6pt, dash: "dotted"))
  content((2.49 * a0 * sx, yb - 0.45), anchor: "north", lab(size: 8pt)[谷の底が、結合の長さ])
  // 振動の基底準位を拡大。回転の段差は 2B、4B、6B。
  let base = (-1.764 + 0.2245 / 2) * sy
  let tip = root32(-1.764 + 0.2245 / 2, 2.49, 6.0) * a0 * sx
  circle((tip, base), radius: 0.06, fill: c.blue, stroke: none)
  line((tip, base), (4.4, -1.61), (9.2, -1.61), (9.2, -0.32), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  content((10.88, 2.62), lab(fill: c.blue)[振動の最低段を拡大])
  for j in range(4) {
    let y = -0.32 + 0.19 * j * (j + 1)
    line((9.2, y), (11.28, y), stroke: 1.05pt + c.blue)
    content((11.46, y), anchor: "west", lab(size: 8pt)[$J = #j$])
  }
  content((10.88, -0.91), lab(size: 8pt)[回転の段差は $2 B, 4 B, 6 B$])
})

// 図3.3：(左) 回転の段 J(J+1) と、となりへの段差。(右) 線の並び：回転だけなら 2、4、6、8。揺れながら回るなら、まん中の色の両側に
#let fig33 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sy = 0.17
  for J in range(5) {
    let E = J * (J + 1)
    line((0.5, E * sy), (2.9, E * sy), stroke: 1.3pt + c.blue)
    content((0.4, E * sy), anchor: "east", lab(size: 8pt, fill: c.blue)[#E])
    if J < 4 {
      let x = 0.8 + 0.6 * J
      arr((x, E * sy), (x, (J + 1) * (J + 2) * sy), color: c.orange, w: 1pt, s: 0.42)
      if J > 0 { content((x + 0.08, (E + J + 1) * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[#(2 * (J + 1))]) } else { content((x - 0.07, 1.0 * sy), anchor: "east", lab(size: 8pt, fill: c.orange)[2]) }
    }
  }
  content((1.7, -0.25), anchor: "north", lab(size: 8pt)[回転の段（$B$ を単位に）])
  // 右上：回るだけ
  let X = 4.7
  let u = 0.42  // 線の図での 1（B）
  let st = (paint: c.sub, thickness: 0.6pt)
  let yt = 2.05
  line((X, yt), (X + 7.6, yt), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((X + 0.1, yt - 0.06), (X + 0.1, yt + 0.06), stroke: st)
  content((X + 0.1, yt - 0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[0])
  for k in (2, 4, 6, 8) {
    line((X + 0.1 + k * u, yt), (X + 0.1 + k * u, yt + 0.75), stroke: 1.8pt + c.orange)
    content((X + 0.1 + k * u, yt - 0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[#k])
  }
  content((X + 0.1 + 8.6 * u, yt + 0.45), anchor: "west", lab(size: 8pt)[回るだけの光：\ 同じ間隔（2ずつ）])
  // 右下：揺れながら回る
  let yb = 0.25
  let Xc = X + 0.1 + 8 * u
  line((X, yb), (X + 7.6, yb), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  for k in (-6, -4, -2, 2, 4, 6) {
    line((Xc + k * u, yb), (Xc + k * u, yb + 0.75), stroke: 1.8pt + c.orange)
  }
  line((Xc, yb), (Xc, yb + 0.95), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  content((Xc, yb - 0.1), anchor: "north", lab(size: 8pt)[揺れの色（まん中には線がない）])
  content((Xc + 6 * u + 0.2, yb + 0.45), anchor: "west", lab(size: 8pt)[揺れながら回る光])
})

// 図3.4：同じ原子3つの正三角形の分子の、伸び縮み（青）と、ゆがむ揺れ（橙）。矢印は原子の動き
#let fig34 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 0.85
  let k0 = 1.3
  let pos = ((0, R), (-R * 0.866, -R * 0.5), (R * 0.866, -R * 0.5))
  let mol(cx, cy, arrows, col) = {
    line(..pos.map(((a, b)) => (cx + a, cy + b)), close: true, stroke: 0.6pt + c.sub)
    // 動いたあとの形
    line(..range(3).map(k => (cx + pos.at(k).at(0) + k0 * arrows.at(k).at(0), cy + pos.at(k).at(1) + k0 * arrows.at(k).at(1))), close: true, stroke: (paint: col, thickness: 0.7pt, dash: "dashed"))
    for k in range(3) {
      let (a, b) = pos.at(k)
      circle((cx + a, cy + b), radius: 0.11, fill: c.red-l, stroke: 0.8pt + c.red)
      let (p, q) = arrows.at(k)
      line((cx + a, cy + b), (cx + a + k0 * p, cy + b + k0 * q), stroke: 1.2pt + col, mark: (end: "stealth", fill: col, scale: 0.45))
    }
  }
  mol(0, 0, ((0, 0.4), (-0.346, -0.2), (0.346, -0.2)), c.blue)
  content((0, -1.2), anchor: "north", align(center, lab(size: 8.5pt, fill: c.blue)[伸び縮みでは、正三角形のまま。\ 偏りようがない]))
  mol(5.6, 0, ((0, -0.4), (-0.346, 0.2), (0.346, 0.2)), c.orange)
  line((7.35, -0.75), (7.35, 0.95), stroke: (paint: c.orange, thickness: 1.2pt, dash: "densely-dotted"), mark: (start: "stealth", end: "stealth", fill: c.orange, scale: 0.5))
  content((7.5, 0.1), anchor: "west", lab(size: 8pt, fill: c.orange)[電気の偏りが、\ この向きに振れる])
  content((5.6, -1.2), anchor: "north", align(center, lab(size: 8.5pt, fill: c.orange)[ゆがむと、上下の区別ができる。\ 赤外線を吸える]))
})

// ── 第4章 ─────────────────────────────────────────────
// 図4.1：ラビ振動。横は、ぴったりの色で1往復する時間を1とした時間。青：δ = 0、橙：δ = Ω
#let P41(t, d) = 1 / (1 + d * d) * calc.pow(calc.sin(calc.sqrt(1 + d * d) * calc.pi * t), 2)
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 4.0
  let sy = 1.9
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, 0), (2.15 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 1.17 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.15 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[時間])
  content((-0.3, 1.17 * sy + 0.06), anchor: "south-west", lab(size: 8pt, fill: c.sub)[上に見つかる確率])
  for x in (0.5, 1, 1.5, 2) {
    line((x * sx, -0.05), (x * sx, 0.05), stroke: st)
    content((x * sx, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[#x])
  }
  for y in (0.5, 1) {
    line((0, y * sy), (2.1 * sx, y * sy), stroke: (paint: c.line, thickness: 0.5pt, dash: "dotted"))
    content((-0.1, y * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[#y])
  }
  content((-0.1, 0), anchor: "east", lab(size: 8pt, fill: c.sub)[0])
  fplot(t => P41(t, 0), 0, 2.05, sx: sx, sy: sy, n: 160, stroke: 1.3pt + c.blue)
  fplot(t => P41(t, 1), 0, 2.05, sx: sx, sy: sy, n: 160, stroke: 1.3pt + c.orange)
  circle((0.5 * sx, sy), radius: 0.07, fill: c.blue, stroke: none)
  content((0.5 * sx + 0.12, sy + 0.08), anchor: "south-west", lab(size: 8pt, fill: c.blue)[ここで光を切れば、確実に上])
  content((2.12 * sx, 0.8 * sy), anchor: "west", lab(size: 8.5pt, fill: c.blue)[ぴったりの色])
  content((2.12 * sx, 0.42 * sy), anchor: "west", lab(size: 8.5pt, fill: c.orange)[ずれた色\ （$delta = Omega$）])
})

// 図4.2：100個の原子。1回ごとに、どちらからも 10%（棒）か 30%（丸）が移る。N → N + p(100 − N) − pN
#let pop42(p, n) = { let N = 0.0; let out = (N,); for _ in range(n) { N = N + p * (100 - N) - p * N; out.push(N) }; out }
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.72
  let sy = 0.038
  let st = (paint: c.sub, thickness: 0.5pt)
  let A = pop42(0.1, 12)
  let B = pop42(0.3, 12)
  line((-0.5, 0), (13.0 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((-0.5, 0), (-0.5, 62 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((13.0 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[回数])
  content((-0.8, 62 * sy + 0.06), anchor: "south-west", lab(size: 8pt, fill: c.sub)[上の準位の原子の数（全部で100個）])
  for y in (0, 25, 50) { content((-0.6, y * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[#y]) }
  for (k, v) in A.enumerate() {
    rect((k * sx - 0.22, 0), (k * sx + 0.22, v * sy), fill: c.blue-l, stroke: 0.7pt + c.blue)
    content((k * sx, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[#k])
  }
  line((-0.5, 50 * sy), (12.8 * sx, 50 * sy), stroke: (paint: c.ink, thickness: 0.8pt, dash: "dashed"))
  content((12.8 * sx + 0.06, 50 * sy), anchor: "west", lab(size: 8.5pt)[半分])
  line(..B.enumerate().map(((k, v)) => (k * sx, v * sy)), stroke: (paint: c.orange, thickness: 0.9pt))
  for (k, v) in B.enumerate() { circle((k * sx, v * sy), radius: 0.06, fill: c.orange, stroke: none) }
  content((13.2 * sx, 34 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[丸：1回に30%])
  content((13.2 * sx, 18 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[棒：1回に10%])
})

// 図4.3：吸収・誘導放出・自然放出。準位は青、光と、光に誘われる移り方は橙、ひとりでに下りる移り方は青
#let fig43 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let H = 1.6
  for (i, name, sub) in ((0, [吸収], [光が1つ減る]), (1, [誘導放出], [同じ光が2つになる]), (2, [自然放出], [光がなくても起きる])) {
    let x = i * 4.4
    line((x + 1.0, 0), (x + 2.6, 0), stroke: 1.4pt + c.blue)
    line((x + 1.0, H), (x + 2.6, H), stroke: 1.4pt + c.blue)
    let m = x + 1.8
    if i == 0 {
      arr((m, 0.1), (m, H - 0.06), color: c.orange, w: 1.3pt, s: 0.5)
      circle((m, 0), radius: 0.1, fill: c.blue, stroke: none)
      wave((x, 0.8), (x + 1.55, 0.8))
    } else {
      let col = if i == 1 { c.orange } else { c.blue }
      arr((m, H - 0.1), (m, 0.06), color: col, w: 1.3pt, s: 0.5)
      circle((m, H), radius: 0.1, fill: c.blue, stroke: none)
      if i == 1 {
        wave((x, 0.8), (x + 1.55, 0.8))
        wave((x + 2.05, 1.0), (x + 3.6, 1.0))
        wave((x + 2.05, 0.6), (x + 3.6, 0.6))
      } else {
        wave((x + 2.05, 0.8), (x + 3.6, 0.8))
      }
    }
    content((m, -0.22), anchor: "north", text(size: 9pt, weight: "bold", name))
    content((m, -0.62), anchor: "north", lab(size: 8pt, fill: c.sub, sub))
  }
  content((0.85, H), anchor: "east", lab(size: 8pt, fill: c.blue)[上の準位])
  content((0.85, 0), anchor: "east", lab(size: 8pt, fill: c.blue)[下の準位])
})

// ── 第5章 ─────────────────────────────────────────────
// 図5.1：3準位と4準位。紫＝くみ上げ、灰の破線＝光を出さずに速く落ちる、橙＝レーザーの光を出す移り方。点は原子の数の目安
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let lev(x0, y, name) = {
    line((x0, y), (x0 + 2.6, y), stroke: 1.4pt + c.blue)
    if name != none { content((x0 + 2.7, y), anchor: "west", lab(size: 8pt, fill: c.blue, name)) }
  }
  let atoms(x0, y, n) = for i in range(n) { circle((x0 + 1.2 + i * 0.2, y + 0.12), radius: 0.07, fill: c.blue, stroke: none) }
  let fast(x, ya, yb) = line((x, ya - 0.05), (x, yb + 0.05), stroke: (paint: c.sub, thickness: 0.9pt, dash: "dashed"), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  // 3準位：10個のうち6個を上へ
  lev(0, 0, [下（いちばん低い）])
  lev(0, 1.9, [上])
  lev(0, 2.75, none)
  atoms(0, 0, 4)
  atoms(0, 1.9, 6)
  arr((0.3, 0.06), (0.3, 2.68), color: c.purple, w: 1.2pt, s: 0.5)
  fast(0.8, 2.75, 1.9)
  arr((1.75, 1.83), (1.75, 0.27), color: c.orange, w: 1.6pt, s: 0.55)
  content((1.85, 1.05), anchor: "west", lab(size: 8pt, fill: c.orange)[レーザー])
  content((0.2, 1.05), anchor: "east", lab(size: 8pt, fill: c.purple)[くみ\ 上げ])
  content((1.3, -0.25), anchor: "north", align(center, lab(size: 8.5pt)[3準位では、半分より多く\ 持ち上げる]))
  // 4準位：10個のうち1個で足りる
  let X = 7.2
  lev(X, 0, [いちばん低い])
  lev(X, 0.65, [下（すぐ空になる）])
  lev(X, 1.9, [上])
  lev(X, 2.75, none)
  for i in range(8) { circle((X + 0.95 + i * 0.2, 0.12), radius: 0.07, fill: c.blue, stroke: none) }
  atoms(X + 0.3, 1.9, 2)
  arr((X + 0.3, 0.06), (X + 0.3, 2.68), color: c.purple, w: 1.2pt, s: 0.5)
  fast(X + 0.8, 2.75, 1.9)
  arr((X + 1.75, 1.83), (X + 1.75, 0.71), color: c.orange, w: 1.6pt, s: 0.55)
  fast(X + 0.65, 0.65, 0)
  content((X + 1.85, 1.3), anchor: "west", lab(size: 8pt, fill: c.orange)[レーザー])
  content((X + 0.2, 1.3), anchor: "east", lab(size: 8pt, fill: c.purple)[くみ\ 上げ])
  content((X + 1.3, -0.25), anchor: "north", align(center, lab(size: 8.5pt)[4準位では、少し持ち上げる\ だけで足りる]))
})

// 図5.2：(左) 鏡のあいだの往復。(右) 往復の回数と光の強さ（縦は1目盛りで100倍）。
// 1往復で I → 0.98·I·(1 + 0.05/(1 + I/I_s))、はじめは I = I_s/10^6。点線は、原子が減らないときの 1.029^n
#let grow52(n) = { let I = 1e-6; let out = (I,); for _ in range(n) { I = 0.98 * I * (1 + 0.05 / (1 + I)); out.push(I) }; out }
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // 左：鏡
  rect((0, 0.35), (0.16, 2.05), fill: c.sub, stroke: none)
  rect((3.3, 0.35), (3.4, 2.05), fill: c.sub.lighten(45%), stroke: none)
  rect((0.75, 0.75), (2.75, 1.65), radius: 0.08, fill: c.blue-l, stroke: 0.8pt + c.blue)
  content((1.75, 1.75), anchor: "south", lab(size: 8pt, fill: c.blue)[上の原子が多い物質])
  for (y, d) in ((1.45, 1), (1.2, -1), (0.95, 1)) {
    let (a, b) = if d > 0 { (0.22, 3.24) } else { (3.24, 0.22) }
    arr((a, y), (b, y), color: c.orange, w: 1pt, s: 0.45)
  }
  arr((3.46, 1.2), (4.25, 1.2), color: c.orange, w: 1.8pt, s: 0.6)
  content((0.08, 0.27), anchor: "north", lab(size: 8pt)[鏡])
  content((3.35, 0.27), anchor: "north", align(center, lab(size: 8pt)[少しだけ\ 通す鏡]))
  // 右：増え方
  let X = 6.2
  let sx = 0.0062
  let sy = 0.44  // 10倍ごと
  let st = (paint: c.sub, thickness: 0.5pt)
  line((X, 0), (X + 860 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((X, 0), (X, 7.1 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((X - 0.4, 7.1 * sy + 0.06), anchor: "south-west", lab(size: 8pt, fill: c.sub)[光の強さ（はじめの何倍か）])
  content((X + 860 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[往復])
  for n in (100, 300, 500, 700) {
    line((X + n * sx, -0.05), (X + n * sx, 0.05), stroke: st)
    content((X + n * sx, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[#n])
  }
  for (k, l) in ((0, [1]), (2, [100]), (4, [1万]), (6, [100万])) {
    line((X - 0.05, k * sy), (X + 0.05, k * sy), stroke: st)
    content((X - 0.1, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub, l))
  }
  let G = grow52(800)
  line(..range(0, 161).map(i => (X + 5 * i * sx, (calc.log(G.at(5 * i)) + 6) * sy)), stroke: 1.4pt + c.orange)
  line((X + 400 * sx, 400 * calc.log(1.029) * sy), (X + 560 * sx, 560 * calc.log(1.029) * sy), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  circle((X + 100 * sx, 100 * calc.log(1.029) * sy), radius: 0.06, fill: c.orange, stroke: none)
  content((X + 100 * sx + 0.12, 100 * calc.log(1.029) * sy - 0.08), anchor: "west", lab(size: 8pt, fill: c.orange)[17倍])
  content((X + 660 * sx, 5.35 * sy), anchor: "north", align(center, lab(size: 8pt)[増える分と\ 失う分がつり合う]))
})

// 図5.3：動く原子ごとの細い線（橙）と、合わせた広い山（青）。幅の比は目盛りどおりではない（本編 図9.1 の形）
#let fig53 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.15
  let sy = 2.1
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-3.7 * sx, 0), (3.8 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.85 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[振動数])
  let G(x) = calc.exp(-x * x / 2)
  let w = 0.07
  for k in range(0, 11) {
    let x0 = -2.5 + 0.5 * k
    let h = G(x0) * 0.62
    line(..range(0, 61).map(i => { let x = x0 - 0.4 + 0.8 * i / 60; (x * sx, h / (1 + (x - x0) * (x - x0) / (w * w)) * sy) }), stroke: 0.8pt + c.orange)
  }
  line(..range(0, 141).map(i => { let x = -3.5 + 7.0 * i / 140; (x * sx, G(x) * sy) }), stroke: 1.3pt + c.blue)
  let hw = 1.1774
  line((-hw * sx, 0.5 * sy), (hw * sx, 0.5 * sy), stroke: 0.7pt + c.blue, mark: (start: "stealth", end: "stealth", fill: c.blue, scale: 0.35))
  content((hw * sx + 0.15, 0.55 * sy), anchor: "west", lab(size: 8.5pt, fill: c.blue)[ドップラー幅（約 1.7 GHz）])
  line((0.5 * sx + 0.1, 0.5 * sy - 0.32), (2.15 * sx, 0.86 * sy), stroke: (paint: c.orange, thickness: 0.5pt))
  content((2.2 * sx, 0.88 * sy), anchor: "west", lab(size: 8.5pt, fill: c.orange)[1本ずつの幅は、自然幅（約 10 MHz）])
  content((0, -0.12), anchor: "north", lab(size: 8pt)[止まっている原子])
  content((-2.6 * sx, -0.12), anchor: "north", lab(size: 8pt)[遠ざかる原子])
  content((2.6 * sx, -0.12), anchor: "north", lab(size: 8pt)[近づく原子])
})

// ── 第6章 ─────────────────────────────────────────────
// 図6.2：(左) 右へ動く原子と、両側からの光。(右) 吸う回数の山 1/(1 + 4x²)（x は自然幅を単位にした、ぴったりの色からのずれ）
// 止まっている原子には、どちらの光も x = −1/2（高さ 1/2）。秒速 3 m では、向かってくる光が 0（高さ 1）、追いかける光が −1（高さ 1/5）
#let L61(x) = 1 / (1 + 4 * x * x)
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // 左
  let y = 1.45
  wave((-0.1, y), (1.65, y), w: 0.8pt, len: 0.42, amp: 0.09)
  wave((5.1, y), (2.95, y), w: 1.6pt, len: 0.3, amp: 0.13)
  circle((2.3, y), radius: 0.24, fill: c.blue-l, stroke: 1.1pt + c.blue)
  arr((2.3, y + 0.42), (3.25, y + 0.42), color: c.blue, w: 1.2pt, s: 0.5)
  content((2.75, y + 0.5), anchor: "south", lab(size: 8pt, fill: c.blue)[右へ動く])
  arr((2.3, y - 0.48), (1.1, y - 0.48), color: c.red, w: 1.6pt, s: 0.6)
  content((1.7, y - 0.58), anchor: "north", lab(size: 8.5pt, fill: c.red)[差し引きの力])
  content((0.75, y + 0.2), anchor: "south", align(center, lab(size: 8pt, fill: c.orange)[追いかける光\ 低く見える]))
  content((4.6, y + 0.25), anchor: "south", align(center, lab(size: 8pt, fill: c.orange)[向かってくる光\ 高く見える]))
  // 右
  let X = 9.3
  let sx = 1.35
  let sy = 2.2
  let st = (paint: c.sub, thickness: 0.5pt)
  line((X - 1.9 * sx, 0), (X + 1.6 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((X + 1.6 * sx, -0.1), anchor: "north-east", lab(size: 8pt, fill: c.sub)[原子から見た色])
  line(..range(0, 101).map(i => { let x = -1.85 + 3.3 * i / 100; (X + x * sx, L61(x) * sy) }), stroke: 1.2pt + c.blue)
  line((X, 0), (X, 1.08 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  content((X, 1.1 * sy), anchor: "south", lab(size: 8pt, fill: c.blue)[ぴったりの色])
  circle((X - 0.5 * sx, 0.5 * sy), radius: 0.08, fill: white, stroke: 1pt + c.ink)
  circle((X, sy), radius: 0.09, fill: c.orange, stroke: none)
  circle((X - sx, 0.2 * sy), radius: 0.09, fill: c.orange, stroke: none)
  content((X - 0.5 * sx - 0.12, 0.5 * sy + 0.6), anchor: "east", align(right, lab(size: 8pt)[止まっていれば\ 両方とも5回]))
  content((X + 0.75, 0.88 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[向かってくる光\ 10回])
  line((X + 0.12, 0.98 * sy), (X + 0.7, 0.92 * sy), stroke: 0.5pt + c.orange)
  content((X - sx - 0.18, 0.2 * sy + 0.32), anchor: "east", align(right, lab(size: 8pt, fill: c.orange)[追いかける光\ 2回]))
})

// 図6.3：光の粒が検出器に届く時刻の例（本編 図11.2 と同じ乱数の例。平均の数はほぼ同じ）
#let ev62-th = (2.82, 2.85, 3.17, 4.3, 4.37, 4.5, 4.97, 7.08, 12.59, 15.9, 16.56, 17.3, 17.7, 18.04, 18.44, 18.47, 18.68, 19.0, 19.49, 22.8, 22.9, 23.04, 23.12, 23.15, 23.21, 23.96, 24.27, 24.3, 24.81, 25.48, 26.56)
#let ev62-coh = (0.92, 2.13, 2.86, 4.09, 6.61, 6.75, 9.03, 9.23, 10.36, 11.21, 11.35, 11.49, 13.72, 16.03, 17.09, 17.57, 18.7, 19.33, 19.53, 20.85, 21.88, 22.3, 22.66, 22.78, 22.86, 24.35, 26.65, 27.52, 27.67, 28.21, 29.16)
#let ev62-ab = (0.81, 2.42, 3.54, 4.17, 4.77, 5.69, 6.4, 6.95, 8.15, 8.92, 9.41, 9.95, 12.02, 12.51, 13.5, 14.35, 15.37, 16.59, 17.72, 18.44, 19.59, 20.81, 21.6, 22.36, 22.77, 23.97, 24.99, 26.15, 27.71, 28.14)
#let fig63 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.28
  let rows = (
    (ev62-th, c.orange, [熱い物体の光], [かたまる], [$g^((2)) = 2$]),
    (ev62-coh, c.blue, [レーザーの光], [でたらめ], [$g^((2)) = 1$]),
    (ev62-ab, c.green, [1つの原子の光], [間があく], [$g^((2)) approx 0$]),
  )
  for (k, (ev, col, name, how, g)) in rows.enumerate() {
    let y = -k * 0.85
    line((0, y), (30 * sx, y), stroke: (paint: c.sub, thickness: 0.5pt))
    for t in ev { line((t * sx, y), (t * sx, y + 0.45), stroke: 1.0pt + col) }
    content((-0.15, y + 0.2), anchor: "east", lab(size: 8.5pt, fill: col, name))
    content((30 * sx + 0.15, y + 0.2), anchor: "west", lab(size: 8.5pt, fill: col)[#how　#g])
  }
  line((0, -2.05), (30 * sx, -2.05), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((30 * sx + 0.15, -2.05), anchor: "west", lab(size: 8pt, fill: c.sub)[時刻])
})

// 図2.2　白抜きの丸は空席。遷移に関係する電子だけを示す。
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for (j, title) in ([内側に空席], [電子が移る], [光が出る]).enumerate() {
    let x = j * 4.15
    content((x, 1.6), lab()[#title])
    for (y, name) in ((0, [1s]), (1.08, [2p])) {
      line((x - 0.8, y), (x + 0.8, y), stroke: 0.8pt + c.blue)
      content((x - 0.96, y), anchor: "east", lab(fill: c.sub)[#name])
    }
    circle((x - 0.38, 0), radius: 0.115, stroke: none, fill: c.blue)
    for y in (0, 1.08) {
      let full = if y == 0 { j == 2 } else { j == 0 }
      circle((x + 0.26, y), radius: 0.115, stroke: 0.9pt + c.blue, fill: if full { c.blue } else { white })
    }
    if j == 1 { arr((x + 0.26, 0.89), (x + 0.26, 0.19), color: c.blue) }
    if j < 2 { arr((x + 1.2, 0.54), (x + 2.2, 0.54), color: c.sub) }
    if j == 2 { wave((x + 0.46, 0.26), (x + 2.0, 0.26)); content((x + 1.48, 0.72), lab(fill: c.orange)[X線]) }
  }
})

// 図6.1　放出の矢印は別々の試行。破線は光子の向きの別の例。
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for (x, label) in ((0, [吸収]), (6.6, [自然放出])) {
    content((x, 1.35), lab()[#label])
    circle((x, 0), radius: 0.24, fill: c.blue-l, stroke: 1pt + c.blue)
  }
  wave((-2.6, 0), (-0.32, 0))
  arr((0.3, 0), (2.2, 0), color: c.blue)
  content((-1.45, 0.48), lab(fill: c.orange)[入射光])
  content((1.32, 0.48), lab(fill: c.blue)[原子の反跳])
  wave((6.91, 0), (8.8, 0))
  arr((6.29, 0), (4.4, 0), color: c.blue)
  for t in (40deg, -40deg, 140deg, 220deg) {
    line((6.6 + 0.35 * calc.cos(t), 0.35 * calc.sin(t)), (6.6 + 1.47 * calc.cos(t), 1.47 * calc.sin(t)), stroke: (paint: c.orange, thickness: 0.85pt, dash: "dashed"), mark: (end: "stealth", fill: c.orange, scale: 0.4))
  }
  content((0, -0.78), lab(fill: c.sub)[毎回同じ向き])
})
