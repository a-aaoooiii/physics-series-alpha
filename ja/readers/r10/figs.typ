// 読み物第10巻の図（CeTZ）
// 曲線はすべて式から描く。式と、図に書いた数は checks/check_r10.py で確かめる。
// 色の意味（章をまたいで変えない）：
//   形の世界（x や t の関数）＝青、成分の世界（k や ω の関数）＝橙、力と強調＝赤。
//   1つの形を部品に分けて並べるときは、部品を橙（1つ目）・緑（2つ目）・紫（3つ目）で描く。
//   部品を足していく図（1.3・1.4・2.3）は、本編図1.3・図4.2 と同じく、目標の形＝灰の太線、足す部品を増やす順に橙 → 緑 → 青。
// 章のファイルからは、使う図の名前だけを import する（companion.typ の部品を上書きしないように）。

#import "@preview/cetz:0.5.3"
#import "/template/common/physics.typ": c, ii
#import "/template/common/figs.typ": arr, curve, lab, fplot

#let axst = (paint: c.sub, thickness: 0.5pt)
#let axmk = (end: "stealth", fill: c.sub, scale: 0.4)

// ── 見取り図（はじめに図0.1、おわりに図0.2）─────────────────
// route: true のとき、この巻でたどった道を、章の番号つきの太い線で重ねる
#let map-draw(route: false) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let hw = 2.05      // 箱の半分の幅
  let hh = 0.42      // 箱の半分の高さ
  let XL = 0
  let XR = 8.7
  let gap = 1.5      // 段のあいだ
  let ys = (0, -gap, -2 * gap, -3 * gap)
  let node(x, y, body, col, fc) = {
    rect((x - hw, y - hh), (x + hw, y + hh), radius: 0.12, fill: fc, stroke: (paint: col, thickness: 1pt))
    content((x, y), text(size: 9pt, weight: "bold", fill: col, body))
  }
  let st = (paint: c.sub, thickness: 0.8pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  // 列の見出し
  content((XL, 0.62), anchor: "south", text(size: 9pt, weight: "bold", fill: c.blue)[形の世界（$x$ や $t$）])
  content((XR, 0.62), anchor: "south", text(size: 9pt, weight: "bold", fill: c.orange)[成分の世界（$k$ や $omega$）])
  // 道（太い線）は矢印の下に敷く
  if route {
    let rt = (paint: c.purple.transparentize(45%), thickness: 5pt, cap: "round")
    for y in ys { line((XL + hw, y), (XR - hw, y), stroke: rt) }
    for i in range(3) { line((XL, ys.at(i) - hh), (XL, ys.at(i + 1) + hh), stroke: rt) }
  }
  let left = ([くり返す形], [1回きりの形], [点の像を重ねる], [瞬間の力への応答を重ねる])
  let right = ([とびとびの部品の量], [途切れない部品の分布], [部品ごとに倍率をかける], [成分ごとに倍率をかける])
  for i in range(4) {
    node(XL, ys.at(i), left.at(i), c.blue, c.blue-l)
    node(XR, ys.at(i), right.at(i), c.orange, c.orange-l)
  }
  // 左右を結ぶ矢印（行きは上、帰りは下）
  let up = ([かけて足す], [フーリエ変換], [畳み込み定理], [時間のフーリエ変換])
  let dn = ([部品を足す], [逆変換], none, none)
  for i in range(4) {
    let y = ys.at(i)
    let mid = (XL + XR) / 2
    if dn.at(i) != none {
      line((XL + hw + 0.08, y + 0.12), (XR - hw - 0.08, y + 0.12), stroke: st, mark: mk)
      line((XR - hw - 0.08, y - 0.12), (XL + hw + 0.08, y - 0.12), stroke: st, mark: mk)
      content((mid, y + 0.2), anchor: "south", lab(size: 8.5pt, up.at(i)))
      content((mid, y - 0.2), anchor: "north", lab(size: 8.5pt, dn.at(i)))
    } else {
      line((XL + hw + 0.08, y), (XR - hw - 0.08, y), stroke: st, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.5))
      content((mid, y + 0.1), anchor: "south", lab(size: 8.5pt, up.at(i)))
    }
  }
  // 段と段を結ぶ下向きの矢印
  let dw = ([くり返す間隔を遠ざける], [点に縮める（デルタ関数）], [場所を時刻に読みかえる])
  for i in range(3) {
    line((XL, ys.at(i) - hh - 0.06), (XL, ys.at(i + 1) + hh + 0.06), stroke: st, mark: mk)
    content((XL + 0.18, (ys.at(i) + ys.at(i + 1)) / 2), anchor: "west", lab(size: 8.5pt, dw.at(i)))
  }
  // 2段目の右：せまい形ほど広い分布
  content((XR, ys.at(1) - hh - 0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[せまい形ほど、広い分布])
  // 章の番号
  if route {
    let tag(p, n) = {
      circle(p, radius: 0.2, fill: c.purple, stroke: none)
      content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
    }
    tag((2.45, 0.4), 1)
    tag((6.2, -0.4), 2)
    tag((2.45, -1.1), 3)
    tag((2.45, -2.62), 4)
    tag((2.45, -4.12), 5)
  }
})
#let figmap = map-draw(route: false)
#let figmap2 = map-draw(route: true)

// ── 第1章 ─────────────────────────────────────────────
// この巻で使い回す波形 f(x) = 2 sin x + sin 2x（周期 2π）
#let F1(x) = 2 * calc.sin(x) + calc.sin(2 * x)
#let tau2 = 2 * calc.pi

// 図1.1：左：周期が同じ2つの波形（2周期分）。右：込み入ったほうを、2つの部品に分けたもの
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.4
  let sy = 0.34
  let wave(ox, oy, f, col, name, w: 1.2pt) = {
    line((ox - 0.15, oy), (ox + 4 * calc.pi * sx + 0.3, oy), stroke: axst, mark: axmk)
    curve(x => (ox + sx * x, oy + sy * f(x)), 0, 4 * calc.pi, n: 160, stroke: (paint: col, thickness: w))
    content((ox, oy + 1.02), anchor: "south-west", lab(size: 8.5pt, fill: col, name))
  }
  let y1 = 2.5
  // 周期の区切り（左）
  for k in (1, 2) {
    line((k * tau2 * sx, -1.0), (k * tau2 * sx, y1 + 0.95), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dashed"))
  }
  wave(0, y1, x => 2 * calc.sin(x), c.blue, [おんさ])
  wave(0, 0, F1, c.blue, [込み入った波形（バイオリンのような音）])
  line((0, -1.15), (tau2 * sx, -1.15), stroke: (paint: c.ink, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.4))
  content((tau2 * sx / 2, -1.22), anchor: "north", lab(size: 8pt)[1周期])
  // 右：部品
  let ox = 7.4
  wave(ox, y1, x => 2 * calc.sin(x), c.orange, [部品1：$2 sin x$（1周期に1回）])
  wave(ox, 0, x => calc.sin(2 * x), c.green, [部品2：$sin 2 x$（1周期に2回）])
  content((ox + tau2 * sx, y1 / 2 + 0.3), anchor: "center", lab(size: 11pt, fill: c.sub)[$+$])
  // 「分ける」の矢印
  arr((5.55, 0.62), (ox - 0.35, 0.62), color: c.sub, w: 0.8pt)
  content(((5.55 + ox - 0.35) / 2, 0.72), anchor: "south", lab(size: 8pt, fill: c.sub)[分ける])
})

// 図1.2：波形 f に、sin x、sin 2x、sin 3x をかけたもの（1周期）。黒い点は8等分した点での値
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.56
  let sy = 0.46
  let w = tau2 * sx
  let gap = 0.75
  for (j, m, tot, note) in ((0, 1, [足すと 8], [入っている]), (1, 2, [足すと 4], [入っている]), (2, 3, [足すと 0], [入っていない])) {
    let ox = j * (w + gap)
    let g = x => F1(x) * calc.sin(m * x)
    // 正の部分（橙）と負の部分（灰）
    let pos = range(121).map(i => { let x = tau2 * i / 120; (ox + x * sx, calc.max(g(x), 0) * sy) })
    let neg = range(121).map(i => { let x = tau2 * i / 120; (ox + x * sx, calc.min(g(x), 0) * sy) })
    line((ox, 0), ..pos, (ox + w, 0), close: true, fill: c.orange-l, stroke: none)
    line((ox, 0), ..neg, (ox + w, 0), close: true, fill: c.line, stroke: none)
    line((ox - 0.12, 0), (ox + w + 0.25, 0), stroke: axst, mark: axmk)
    curve(x => (ox + sx * x, sy * g(x)), 0, tau2, n: 140, stroke: (paint: c.ink, thickness: 0.9pt))
    for k in range(8) {
      let x = tau2 * k / 8
      circle((ox + sx * x, sy * g(x)), radius: 0.055, fill: c.ink, stroke: none)
    }
    let name = ([$sin x$ をかける], [$sin 2 x$ をかける], [$sin 3 x$ をかける]).at(j)
    content((ox + w / 2, 1.42), anchor: "south", lab(size: 8.5pt, name))
    content((ox + w / 2, -1.2), anchor: "north", text(size: 9pt, weight: "bold", fill: if m == 3 { c.sub } else { c.orange }, tot))
    content((ox + w / 2, -1.6), anchor: "north", lab(size: 8pt, fill: c.sub, note))
  }
})

// 図1.3：くり返す四角い波（灰）と、n = 1 まで（橙の破線）、n = 3 まで（緑）、n = 9 まで（青）の和
#let sqsum(x, nmax) = {
  let s = 0
  for n in range(1, nmax + 1, step: 2) { s += calc.sin(n * x) / n }
  4 / calc.pi * s
}
#let fig13 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.98
  let sy = 0.85
  let P(x, y) = (sx * x, sy * y)
  let x1 = 3 * calc.pi
  line(P(-0.25, 0), P(x1 + 0.45, 0), stroke: axst, mark: axmk)
  line(P(0, -1.4), P(0, 1.55), stroke: axst, mark: axmk)
  content(P(x1 + 0.5, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  for (k, t) in ((1, [$1$]), (-1, [$-1$])) { content(P(-0.1, k), anchor: "east", lab(size: 8pt, fill: c.sub, t)) }
  let gst = (paint: c.sub.lighten(35%), thickness: 2.2pt)
  for k in range(3) {
    let s = if calc.rem(k, 2) == 0 { 1 } else { -1 }
    line(P(k * calc.pi, s), P((k + 1) * calc.pi, s), stroke: gst)
  }
  for k in (1, 2) {
    line(P(k * calc.pi, -1), P(k * calc.pi, 1), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  }
  for (k, t) in ((1, [$pi$]), (2, [$2 pi$]), (3, [$3 pi$])) {
    line(P(k * calc.pi, -0.05), P(k * calc.pi, 0.05), stroke: axst)
    // 目盛りの文字は、曲線の通らない側（π と 3π は左下、2π は右下）に置く
    let left = calc.rem(k, 2) == 1
    content(P(k * calc.pi + (if left { -0.1 } else { 0.1 }), -0.07), anchor: if left { "north-east" } else { "north-west" }, lab(size: 8pt, fill: c.sub, t))
  }
  fplot(x => sqsum(x, 1), 0, x1, sx: sx, sy: sy, n: 160, stroke: (paint: c.orange, thickness: 0.9pt, dash: "dashed"))
  fplot(x => sqsum(x, 3), 0, x1, sx: sx, sy: sy, n: 220, stroke: (paint: c.green, thickness: 0.8pt))
  fplot(x => sqsum(x, 9), 0, x1, sx: sx, sy: sy, n: 420, stroke: (paint: c.blue, thickness: 1.0pt))
  let ly = -1.5
  for (i, it) in ((c.orange, "dashed", [部品1つ]), (c.green, none, [2つ]), (c.blue, none, [5つ])).enumerate() {
    let (col, d, t) = it
    let lx = (1.4, 4.1, 6.3).at(i)
    line((lx, ly), (lx + 0.6, ly), stroke: (paint: col, thickness: 1.1pt, dash: d))
    content((lx + 0.7, ly), anchor: "west", lab(size: 8.5pt, fill: col, t))
  }
})

// 図1.4：左：弦の形（青）を裏返してつなぎ（青の破線）、周期 2L でくり返す。右：三角の形（灰）と sin の和 n = 1 まで（橙）、n = 3 まで（青）
#let tri(x) = if x < 0.5 { 2 * x } else { 2 * (1 - x) }
#let pl(x, nmax) = {
  let s = 0
  for n in range(1, nmax + 1, step: 2) {
    s += 8 / (n * n * calc.pi * calc.pi) * calc.sin(n * calc.pi / 2) * calc.sin(n * calc.pi * x)
  }
  s
}
#let fig14 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.75
  let sy = 0.85
  let P(x, y) = (sx * x, sy * y)
  line(P(-1.12, 0), P(2.2, 0), stroke: axst, mark: axmk)
  line(P(0, -1.25), P(0, 1.35), stroke: axst, mark: axmk)
  content(P(2.24, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  fplot(x => -tri(-x), -1, 0, sx: sx, sy: sy, n: 20, stroke: (paint: c.blue, thickness: 1.0pt, dash: "dashed"))
  fplot(x => -tri(2 - x), 1, 2, sx: sx, sy: sy, n: 20, stroke: (paint: c.blue, thickness: 1.0pt, dash: "dashed"))
  fplot(tri, 0, 1, sx: sx, sy: sy, n: 20, stroke: (paint: c.blue, thickness: 1.6pt))
  for (k, t) in ((-1, [$-L$]), (1, [$L$]), (2, [$2 L$])) {
    circle(P(k, 0), radius: 0.045, fill: c.ink, stroke: none)
    content(P(k + 0.03, 0.1), anchor: if k == 1 { "south-west" } else { "south" }, lab(size: 8pt, fill: c.sub, t))
  }
  circle(P(0, 0), radius: 0.045, fill: c.ink, stroke: none)
  content(P(0.05, -0.08), anchor: "north-west", lab(size: 8pt, fill: c.sub)[$0$])
  content(P(0.52, 1.06), anchor: "south", lab(size: 8.5pt, fill: c.blue)[弦の形])
  content(P(-0.66, -1.06), anchor: "north", lab(size: 8pt, fill: c.blue)[裏返してつなぐ])
  // 右
  let ox = 5.7
  let tx = 5.4
  let ty = 1.9
  let y0 = -0.95
  let Q(x, y) = (ox + tx * x, y0 + ty * y)
  line(Q(-0.03, 0), Q(1.09, 0), stroke: axst, mark: axmk)
  line(Q(0, -0.06), Q(0, 1.2), stroke: axst, mark: axmk)
  content(Q(1.1, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content(Q(1, -0.06), anchor: "north", lab(size: 8pt, fill: c.sub)[$L$])
  content(Q(-0.02, 1), anchor: "east", lab(size: 8pt, fill: c.sub)[$h$])
  curve(x => Q(x, tri(x)), 0, 1, n: 40, stroke: (paint: c.sub.lighten(35%), thickness: 2.2pt))
  curve(x => Q(x, pl(x, 1)), 0, 1, n: 80, stroke: (paint: c.orange, thickness: 1.0pt, dash: "dashed"))
  curve(x => Q(x, pl(x, 3)), 0, 1, n: 120, stroke: (paint: c.blue, thickness: 1.0pt))
  content(Q(0.7, 0.98), anchor: "west", lab(size: 8.5pt, fill: c.orange)[1番目だけ])
  content(Q(0.7, 0.82), anchor: "west", lab(size: 8.5pt, fill: c.blue)[3番目まで])
})

// ── 第2章 ─────────────────────────────────────────────
// 図2.1：左：逆向きに回る2つの矢印（θ = 60°）と、その和。右：右へ 1/8 周期ずらすと、1番目の矢印は 45°、2番目の矢印は 90° 向きが変わる
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.45
  let th = 60deg
  let dg = calc.pi / 180
  line((-1.75, 0), (2.05, 0), stroke: axst, mark: axmk)
  line((0, -1.75), (0, 1.8), stroke: axst, mark: axmk)
  circle((0, 0), radius: R, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  let A = (R * calc.cos(th), R * calc.sin(th))
  let B = (R * calc.cos(th), -R * calc.sin(th))
  line(A, (R, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  line(B, (R, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  arr((0, 0), A, color: c.orange, w: 1.3pt)
  arr((0, 0), B, color: c.green, w: 1.3pt)
  arr((0, 0), (2 * R * calc.cos(th), 0), color: c.blue, w: 1.7pt)
  content((A.at(0) + 0.08, A.at(1) + 0.04), anchor: "south-west", lab(size: 8.5pt, fill: c.orange)[$upright(e)^(ii theta)$])
  content((B.at(0) + 0.08, B.at(1) - 0.04), anchor: "north-west", lab(size: 8.5pt, fill: c.green)[$upright(e)^(-ii theta)$])
  content((2.0, 0.14), anchor: "south-west", lab(size: 8.5pt, fill: c.blue)[和 $2 cos theta$])
  arc((0.5 * calc.cos(12deg), 0.5 * calc.sin(12deg)), start: 12deg, stop: 52deg, radius: 0.5, stroke: (paint: c.orange, thickness: 0.8pt), mark: (end: "stealth", fill: c.orange, scale: 0.35))
  arc((0.5 * calc.cos(-12deg), 0.5 * calc.sin(-12deg)), start: -12deg, stop: -52deg, radius: 0.5, stroke: (paint: c.green, thickness: 0.8pt), mark: (end: "stealth", fill: c.green, scale: 0.35))
  // 右：ずらしたときの c₁ と c₂
  for (ox, len, a1, col, name, turn) in (
    (5.8, 1.15, -135deg, c.orange, [1番目の矢印], [45°]),
    (9.7, 0.575, -180deg, c.green, [2番目の矢印], [90°]),
  ) {
    let r = 1.15
    line((ox - 1.4, 0), (ox + 1.4, 0), stroke: axst)
    line((ox, -1.4), (ox, 1.4), stroke: axst)
    circle((ox, 0), radius: r, stroke: (paint: c.sub, thickness: 0.4pt, dash: "dashed"))
    arr((ox, 0), (ox, -len), color: col.lighten(55%), w: 1.3pt)
    arr((ox, 0), (ox + len * calc.cos(a1), len * calc.sin(a1)), color: col, w: 1.5pt)
    let ra = len * 0.62 + 0.08
    arc((ox, -ra), start: -90deg, stop: a1 + 8deg, radius: ra, stroke: (paint: c.ink, thickness: 0.6pt), mark: (end: "stealth", fill: c.ink, scale: 0.35))
    content((ox, 1.5), anchor: "south", lab(size: 8.5pt, fill: col, name))
    content((ox, -1.5), anchor: "north", lab(size: 8pt)[#turn だけ向きが変わる])
  }
})

// 図2.2：8つの点の上では、1周期に1回の波（青）と9回の波（橙）は同じ値になる
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.25
  let sy = 0.95
  let P(x, y) = (sx * x, sy * y)
  line(P(-0.2, 0), P(8.35, 0), stroke: axst, mark: axmk)
  fplot(x => calc.sin(2 * calc.pi * 9 * x / 8), 0, 8, sx: sx, sy: sy, n: 560, stroke: (paint: c.orange, thickness: 0.6pt))
  fplot(x => calc.sin(2 * calc.pi * x / 8), 0, 8, sx: sx, sy: sy, n: 120, stroke: (paint: c.blue, thickness: 1.5pt))
  for k in range(0, 9) {
    circle(P(k, calc.sin(2 * calc.pi * k / 8)), radius: 0.09, fill: c.red, stroke: none)
    content(P(k, -1.12), anchor: "north", lab(size: 8pt, fill: c.sub, if k < 8 [$#k$] else [$0$]))
  }
  line((2.0, 1.32), (2.5, 1.32), stroke: (paint: c.blue, thickness: 1.5pt))
  content((2.6, 1.32), anchor: "west", lab(size: 8.5pt, fill: c.blue)[1周期に1回])
  line((5.6, 1.32), (6.1, 1.32), stroke: (paint: c.orange, thickness: 0.7pt))
  content((6.2, 1.32), anchor: "west", lab(size: 8.5pt, fill: c.orange)[1周期に9回])
})

// 図2.3：四角い波（灰）の値が飛ぶ点のすぐ右。n = 9（橙の破線）、29（緑）、89（青）まで
#let fig23 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 6.0
  let sy = 2.3
  let P(x, y) = (sx * x, sy * y)
  line(P(-0.05, 0), P(1.5, 0), stroke: axst, mark: axmk)
  line(P(0, -0.08), P(0, 1.42), stroke: axst, mark: axmk)
  content(P(1.52, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  for k in (0.5, 1.0) {
    line(P(k, -0.025), P(k, 0.025), stroke: axst)
    content(P(k, -0.04), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  content(P(-0.015, 1), anchor: "east", lab(size: 8pt, fill: c.sub)[$1$])
  content((0, -0.24), anchor: "north", lab(size: 8pt, fill: c.sub)[飛ぶ点])
  line(P(0, 1), P(1.45, 1), stroke: (paint: c.sub.lighten(35%), thickness: 2.2pt))
  let g = 1.179
  line(P(0, g), P(1.45, g), stroke: (paint: c.red, thickness: 0.6pt, dash: "dashed"))
  content(P(1.45, g + 0.02), anchor: "south-east", lab(size: 8.5pt, fill: c.red)[約 1.18])
  fplot(x => sqsum(x, 9), 0, 1.45, sx: sx, sy: sy, n: 160, stroke: (paint: c.orange, thickness: 1.0pt, dash: "dashed"))
  fplot(x => sqsum(x, 29), 0, 1.45, sx: sx, sy: sy, n: 320, stroke: (paint: c.green, thickness: 0.8pt))
  fplot(x => sqsum(x, 89), 0, 1.45, sx: sx, sy: sy, n: 800, stroke: (paint: c.blue, thickness: 0.8pt))
  for (i, it) in ((c.orange, "dashed", [部品5つ]), (c.green, none, [15個]), (c.blue, none, [45個])).enumerate() {
    let (col, d, t) = it
    let y = 0.62 - 0.16 * i
    line(P(0.95, y), P(1.05, y), stroke: (paint: col, thickness: 1.1pt, dash: d))
    content(P(1.07, y), anchor: "west", lab(size: 8.5pt, fill: col, t))
  }
})

// ── 第3章 ─────────────────────────────────────────────
// 四角い山（|x| < 1 で1）の変換 2 sin k / k
#let sinc2(k) = if calc.abs(k) < 1e-9 { 2 } else { 2 * calc.sin(k) / k }

// 図3.1：左：四角い山の写しを、間隔 4、8、16 で並べたもの。右：それぞれの c_n に周期をかけた値の棒
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.25
  let kx = 0.35
  let ky = 0.62
  let ox = 6.9
  let dy = 1.95
  let K = 2.25 * calc.pi
  for (row, P) in ((0, 4), (1, 8), (2, 16)) {
    let y0 = -dy * row
    // 左：形
    line((-9.2 * sx, y0), (9.6 * sx, y0), stroke: axst, mark: axmk)
    for j in range(-3, 4) {
      let x0 = P * j
      if calc.abs(x0) <= 8.1 {
        let st = if j == 0 { (paint: c.blue, thickness: 1.5pt) } else { (paint: c.blue, thickness: 0.9pt, dash: "dashed") }
        line((sx * (x0 - 1), y0), (sx * (x0 - 1), y0 + 0.65), (sx * (x0 + 1), y0 + 0.65), (sx * (x0 + 1), y0), stroke: st)
      }
    }
    content((-9.5 * sx, y0 + 0.33), anchor: "east", lab(size: 8.5pt)[周期 #P])
    // 右：棒
    line((ox - K * kx - 0.15, y0), (ox + K * kx + 0.3, y0), stroke: axst, mark: axmk)
    curve(k => (ox + kx * k, y0 + ky * sinc2(k)), -K, K, n: 160, stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
    let dk = tau2 / P
    let nm = calc.floor(K / dk + 1e-9)
    for n in range(-nm, nm + 1) {
      let k = n * dk
      line((ox + kx * k, y0), (ox + kx * k, y0 + ky * sinc2(k)), stroke: (paint: c.orange, thickness: 1.5pt))
      circle((ox + kx * k, y0 + ky * sinc2(k)), radius: 0.05, fill: c.orange, stroke: none)
    }
  }
  content((0, 1.5), anchor: "south", lab(size: 8.5pt, fill: c.blue)[形（写しを遠ざける）])
  content((ox, 1.5), anchor: "south", lab(size: 8.5pt, fill: c.orange)[部品の量に、周期をかけた値])
  content((9.7 * sx, -2 * dy), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((ox + K * kx + 0.36, -2 * dy), anchor: "west", lab(size: 8pt, fill: c.sub)[$k$])
  for (m, t) in ((1, [$pi$]), (-1, [$-pi$]), (2, [$2 pi$]), (-2, [$-2 pi$])) {
    line((ox + m * calc.pi * kx, -2 * dy - 0.05), (ox + m * calc.pi * kx, -2 * dy + 0.05), stroke: axst)
    content((ox + m * calc.pi * kx, -2 * dy - 0.42), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  for (x, t) in ((-1, [$-1$]), (1, [$1$])) {
    content((sx * x, -2 * dy - 0.08), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
})

// 図3.2：上：幅 2 と 1 の四角い山と、その変換。下：σ = 2 と 0.5 のガウス関数と、その変換。左が形（青）、右が分布（橙）
#let gau(x, s) = calc.exp(-x * x / (2 * s * s))
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.55
  let kx = 0.3
  let ox = 7.8
  let y1 = 3.0
  // 上の段
  line((-3.6 * sx, y1), (3.9 * sx, y1), stroke: axst, mark: axmk)
  let box1(a, st) = line((-3.5 * sx, y1), (-a * sx, y1), (-a * sx, y1 + 1.1), (a * sx, y1 + 1.1), (a * sx, y1), (3.5 * sx, y1), stroke: st)
  box1(1, (paint: c.blue, thickness: 1.4pt))
  let y1b = y1 + 0.02
  line((-0.5 * sx, y1b), (-0.5 * sx, y1b + 1.02), (0.5 * sx, y1b + 1.02), (0.5 * sx, y1b), stroke: (paint: c.blue, thickness: 1.1pt, dash: "dashed"))
  content((1.25 * sx, y1 + 0.85), anchor: "west", lab(size: 8pt, fill: c.blue)[幅 2（実線）])
  content((1.25 * sx, y1 + 0.5), anchor: "west", lab(size: 8pt, fill: c.blue)[幅 1（破線）])
  let K = 4.4 * calc.pi
  let hk = 0.6
  line((ox - K * kx * 0.72, y1), (ox + K * kx * 0.72 + 0.25, y1), stroke: axst, mark: axmk)
  let Kc = K * 0.72
  curve(k => (ox + kx * k, y1 + hk * sinc2(k)), -Kc, Kc, n: 220, stroke: (paint: c.orange, thickness: 1.4pt))
  curve(k => (ox + kx * k, y1 + hk * (if calc.abs(k) < 1e-9 { 1 } else { 2 * calc.sin(k / 2) / k })), -Kc, Kc, n: 160, stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
  for (m, t) in ((1, [$pi$]), (2, [$2 pi$]), (-1, [$-pi$]), (-2, [$-2 pi$])) {
    line((ox + m * calc.pi * kx, y1 - 0.05), (ox + m * calc.pi * kx, y1 + 0.05), stroke: axst)
    content((ox + m * calc.pi * kx, y1 - 0.32), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  // 下の段
  line((-4.3 * sx, 0), (4.5 * sx, 0), stroke: axst, mark: axmk)
  fplot(x => gau(x, 2), -4.2, 4.2, sx: sx, sy: 1.15, n: 120, stroke: (paint: c.blue, thickness: 1.4pt))
  fplot(x => gau(x, 0.5), -4.2, 4.2, sx: sx, sy: 1.15, n: 160, stroke: (paint: c.blue, thickness: 1.1pt, dash: "dashed"))
  content((1.75 * sx, 1.02), anchor: "west", lab(size: 8pt, fill: c.blue)[$sigma = 2$（実線）])
  content((1.75 * sx, 1.36), anchor: "west", lab(size: 8pt, fill: c.blue)[$sigma = 0.5$（破線）])
  let r2p = calc.sqrt(2 * calc.pi)
  let hg = 0.27
  let kg = 0.62
  line((ox - 4.3 * kg, 0), (ox + 4.5 * kg, 0), stroke: axst, mark: axmk)
  curve(k => (ox + kg * k, hg * 2 * r2p * gau(k, 0.5)), -4.2, 4.2, n: 180, stroke: (paint: c.orange, thickness: 1.4pt))
  curve(k => (ox + kg * k, hg * 0.5 * r2p * gau(k, 2)), -4.2, 4.2, n: 120, stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
  for k in (-4, -2, 2, 4) {
    line((k * sx, -0.05), (k * sx, 0.05), stroke: axst)
    content((k * sx, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
    line((ox + k * kg, -0.05), (ox + k * kg, 0.05), stroke: axst)
    content((ox + k * kg, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  for (x, t) in ((-1, [$-1$]), (1, [$1$])) { content((x * sx, y1 - 0.08), anchor: "north", lab(size: 8pt, fill: c.sub, t)) }
  content((4.0 * sx, y1), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((4.6 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((ox + Kc * kx + 0.32, y1), anchor: "west", lab(size: 8pt, fill: c.sub)[$k$])
  content((ox + 4.6 * kg, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$k$])
  // 下段は両図とも中心から正の側へ幅を測る。
  for (y, wide, narrow, dashed) in ((-0.81, 2, 0.5, false), (-1.41, 0.5, 2, true)) {
    for (x, unit, width, col) in ((0, sx, wide, c.blue), (ox, kg, narrow, c.orange)) {
      let end = x + width * unit
      let st = if dashed { (paint: col, dash: "dashed", thickness: 1.1pt) } else { col + 1.1pt }
      line((x, y), (end, y), stroke: st)
      for t in (x, end) { line((t, y - 0.11), (t, y + 0.11), stroke: col + 0.85pt) }
      content((x - 0.25, y), anchor: "east", lab(fill: col, if dashed [破線] else [実線]))
      content((end + 0.22, y), anchor: "west", lab(fill: col, if width == 2 [2] else [$1 \/ 2$]))
    }
  }
  content((0, y1 + 1.5), anchor: "south", lab(size: 8.5pt, fill: c.blue)[形])
  content((ox, y1 + 1.5), anchor: "south", lab(size: 8.5pt, fill: c.orange)[部品の分布])
})

// ── 第4章 ─────────────────────────────────────────────
// 図4.1：上：面積1の四角い山を、幅 1、0.5、0.2 と細くする。右端は行き先のデルタ関数。下：左から足していった面積（階段に近づく）
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.0
  let sy = 0.42
  let cw = 3.0
  let yb = -2.35
  let h2 = 0.95
  for (j, w) in ((0, 1), (1, 0.5), (2, 0.2), (3, 0)) {
    let ox = j * cw
    line((ox - 1.15, 0), (ox + 1.3, 0), stroke: axst, mark: axmk)
    line((ox - 1.15, yb), (ox + 1.3, yb), stroke: axst, mark: axmk)
    if w > 0 {
      rect((ox - w / 2 * sx, 0), (ox + w / 2 * sx, sy / w), fill: c.blue-l, stroke: (paint: c.blue, thickness: 1.2pt))
      content((ox, sy / w + 0.1), anchor: "south", lab(size: 8pt, fill: c.blue)[高さ #calc.round(1 / w, digits: 0)])
      content((ox, -0.1), anchor: "north", lab(size: 8.5pt)[幅 #w])
      line((ox - 1.1, yb), (ox - w / 2 * sx, yb), (ox + w / 2 * sx, yb + h2), (ox + 1.1, yb + h2), stroke: (paint: c.blue, thickness: 1.4pt))
    } else {
      arr((ox, 0), (ox, 2.1), color: c.blue, w: 1.6pt)
      content((ox + 0.1, 1.75), anchor: "west", lab(size: 8.5pt, fill: c.blue)[$delta(x)$])
      content((ox, -0.1), anchor: "north", lab(size: 8.5pt)[幅 0（行き先）])
      line((ox - 1.1, yb), (ox, yb), stroke: (paint: c.blue, thickness: 1.4pt))
      line((ox, yb), (ox, yb + h2), stroke: (paint: c.blue, thickness: 0.6pt, dash: "dotted"))
      line((ox, yb + h2), (ox + 1.1, yb + h2), stroke: (paint: c.blue, thickness: 1.4pt))
      content((ox + 0.55, yb + h2 + 0.06), anchor: "south", lab(size: 8.5pt, fill: c.blue)[$theta(x)$])
    }
    if j < 3 { content((ox + cw / 2 + 0.05, 1.05), anchor: "center", lab(size: 10pt, fill: c.sub)[→]) }
  }
  content((-1.3, 1.05), anchor: "east", lab(size: 8.5pt)[面積1の山])
  content((-1.3, yb + 0.5), anchor: "east", lab(size: 8.5pt)[左から\ 足した面積])
  content((-1.18, yb + h2), anchor: "east", lab(size: 8pt, fill: c.sub)[])
})

// 図4.2：左：2つの点（強さ 4 と 8）。右：それぞれの像（1, 2, 1 と 2, 4, 2）を重ねた像（1, 4, 5, 2）
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.95
  let sy = 0.3
  let bw = 0.3
  line((0.2, 0), (4 * sx + 0.75, 0), stroke: axst)
  for (k, v, col, fc) in ((2, 4, c.orange, c.orange-l), (3, 8, c.green, c.green-l)) {
    rect((k * sx - bw, 0), (k * sx + bw, v * sy), fill: fc, stroke: (paint: col, thickness: 1.1pt))
    content((k * sx, v * sy + 0.06), anchor: "south", lab(size: 9pt, fill: col)[#v])
  }
  let ox = 6.4
  line((ox + 0.2, 0), (ox + 4 * sx + 0.75, 0), stroke: axst)
  let a = (1, 2, 1, 0)
  let b = (0, 2, 4, 2)
  for k in range(4) {
    let X = ox + (k + 1) * sx
    let (p, q) = (a.at(k), b.at(k))
    if p > 0 {
      rect((X - bw, 0), (X + bw, p * sy), fill: c.orange-l, stroke: (paint: c.orange, thickness: 1.0pt))
      content((X, p * sy / 2), lab(size: 8pt, fill: c.orange)[#p])
    }
    if q > 0 {
      rect((X - bw, p * sy), (X + bw, (p + q) * sy), fill: c.green-l, stroke: (paint: c.green, thickness: 1.0pt))
      content((X, (p + q / 2) * sy), lab(size: 8pt, fill: c.green)[#q])
    }
    content((X, (p + q) * sy + 0.06), anchor: "south", text(size: 9pt, weight: "bold", fill: c.blue)[#(p + q)])
  }
  for k in range(1, 5) {
    for o in (0, ox) { content((o + k * sx, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[#k]) }
  }
  content((2.5 * sx, 2.95), anchor: "south", lab(size: 8.5pt)[本当の明るさ（2つの点）])
  content((ox + 2.5 * sx, 2.95), anchor: "south", lab(size: 8.5pt)[像（2つのぼやけの和）])
  arr((4 * sx + 1.1, 1.0), (ox - 0.15, 1.0), color: c.sub, w: 0.8pt)
  content(((4 * sx + 1.1 + ox - 0.15) / 2, 1.1), anchor: "south", lab(size: 8pt, fill: c.sub)[ぼかす])
})

// 図4.3：同じぼやけ（0.25, 0.5, 0.25）に、細かさの違う3つの波を通す。倍率は 0.85、0.5、0
#let fig43 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.43
  let sy = 0.72
  let gap = 0.85
  for (j, N, m, t) in ((0, 8, 0.8536, [0.85倍]), (1, 4, 0.5, [0.5倍]), (2, 2, 0, [0倍])) {
    let ox = j * (8 * sx + gap)
    line((ox - 0.15, 0), (ox + 8 * sx + 0.25, 0), stroke: axst, mark: axmk)
    curve(x => (ox + sx * x, sy * calc.cos(2 * calc.pi * x / N)), 0, 8, n: 120, stroke: (paint: c.sub.lighten(35%), thickness: 0.8pt))
    if m > 0 { curve(x => (ox + sx * x, sy * m * calc.cos(2 * calc.pi * x / N)), 0, 8, n: 120, stroke: (paint: c.blue, thickness: 1.3pt)) }
    else { line((ox, 0), (ox + 8 * sx, 0), stroke: (paint: c.blue, thickness: 1.3pt)) }
    for k in range(9) {
      let v = calc.cos(2 * calc.pi * k / N)
      circle((ox + sx * k, sy * v), radius: 0.055, fill: white, stroke: (paint: c.sub, thickness: 0.7pt))
      circle((ox + sx * k, sy * m * v), radius: 0.055, fill: c.blue, stroke: none)
    }
    content((ox + 4 * sx, 0.95), anchor: "south", lab(size: 8.5pt)[点 #N つで1回])
    content((ox + 4 * sx, -0.92), anchor: "north", text(size: 9.5pt, weight: "bold", fill: c.orange, t))
  }
})

// ── 第5章 ─────────────────────────────────────────────
// 図5.1：左：振れ幅が 1/e になるまで 2.0 s と 0.50 s の、小さくなっていく振動（振動の細かさは粗くして描いた）。
// 右：スペクトルの山（高さはそろえた）。幅は γ/2π = 0.16 Hz と 0.64 Hz
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.12
  let sy = 0.55
  let ox = 9.0
  let fx = 1.9   // 1 Hz を 1.9 cm
  for (row, ta, t) in ((0, 2.0, [そのまま]), (1, 0.5, [手をそえて])) {
    let y0 = -1.75 * row
    let g = 2 / ta
    line((-0.15, y0), (4 * sx + 0.35, y0), stroke: axst, mark: axmk)
    curve(s => (sx * s, y0 + sy * calc.exp(-s / ta) * calc.cos(2 * calc.pi * 6 * s)), 0, 4, n: 520, stroke: (paint: c.blue, thickness: 0.8pt))
    curve(s => (sx * s, y0 + sy * calc.exp(-s / ta)), 0, 4, n: 60, stroke: (paint: c.red, thickness: 0.6pt, dash: "dashed"))
    content((-0.3, y0), anchor: "east", lab(size: 8.5pt, t))
    let yy = y0 - 0.5
    line((ox - 1.15 * fx, yy), (ox + 1.15 * fx + 0.25, yy), stroke: axst, mark: axmk)
    let b = g / 2 / (2 * calc.pi)   // 半分の高さになるずれ（Hz）
    curve(f => (ox + fx * f, yy + 1.15 * b * b / (f * f + b * b)), -1.1, 1.1, n: 240, stroke: (paint: c.orange, thickness: 1.3pt))
    line((ox - fx * b, yy + 0.575), (ox + fx * b, yy + 0.575), stroke: (paint: c.red, thickness: 0.7pt), mark: (start: "stealth", end: "stealth", fill: c.red, scale: 0.3))
    content((ox + fx * b + 0.12, yy + 0.62), anchor: "west", lab(size: 8.5pt, fill: c.red, if row == 0 [幅 0.16 Hz] else [幅 0.64 Hz]))
    for (f, tt) in ((-1, [$-1$]), (0, [$0$]), (1, [$+1$])) {
      line((ox + fx * f, yy - 0.05), (ox + fx * f, yy + 0.05), stroke: axst)
      if row == 1 { content((ox + fx * f, yy - 0.1), anchor: "north", lab(size: 8pt, fill: c.sub, tt)) }
    }
  }
  for s in (1, 2, 3, 4) {
    line((sx * s, -1.8), (sx * s, -1.7), stroke: axst)
    content((sx * s, -2.35), anchor: "north", lab(size: 8pt, fill: c.sub)[$#s$])
  }
  content((2 * sx, -2.7), anchor: "north", lab(size: 8pt, fill: c.sub)[時刻 $t$（s）])
  content((ox, -2.65), anchor: "north", lab(size: 8pt, fill: c.sub)[振動数の、中心からのずれ（Hz）])
  content((2 * sx, 0.85), anchor: "south", lab(size: 8.5pt, fill: c.blue)[音（振動は粗くして描いた）])
  content((ox, 0.85), anchor: "south", lab(size: 8.5pt, fill: c.orange)[スペクトルの山])
})

// 図5.2：1秒ごとに速さが半分になる台車を、0 s、1 s、2 s に1回ずつ押す（1回で 4 m/s）。それぞれの応答（破線）と、その和（青）
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.85
  let sy = 0.37
  let g(t) = if t < 0 { 0 } else { 4 * calc.pow(2, -t) }
  line((-0.5, 0), (4.6 * sx, 0), stroke: axst, mark: axmk)
  line((0, -0.1), (0, 8.4 * sy), stroke: axst, mark: axmk)
  content((4.6 * sx + 0.08, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$（s）])
  content((0, 8.45 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[速さ（m/s）])
  for v in (4, 6, 7) {
    line((-0.06, v * sy), (0.06, v * sy), stroke: axst)
    content((-0.12, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#v$])
  }
  for (t0, col) in ((0, c.orange), (1, c.green), (2, c.purple)) {
    line((t0 * sx, 0), (t0 * sx, 4 * sy), stroke: (paint: col, thickness: 0.5pt, dash: "dotted"))
    curve(t => (sx * t, sy * g(t - t0)), t0, 4.4, n: 60, stroke: (paint: col, thickness: 1.1pt, dash: "dashed"))
    arr((t0 * sx, -0.75), (t0 * sx, -0.12), color: c.red, w: 1.5pt)
    content((t0 * sx, -0.8), anchor: "north", lab(size: 8pt)[#t0 s])
  }
  content((2.75 * sx, -0.45), anchor: "west", lab(size: 8.5pt, fill: c.red)[押した時刻])
  // 和
  let s(t) = g(t) + g(t - 1) + g(t - 2)
  line((-0.4, 0), (0, 0), (0, 4 * sy), stroke: (paint: c.blue, thickness: 1.6pt))
  curve(t => (sx * t, sy * g(t)), 0, 1, n: 30, stroke: (paint: c.blue, thickness: 1.6pt))
  line((sx, 2 * sy), (sx, 6 * sy), stroke: (paint: c.blue, thickness: 1.6pt))
  curve(t => (sx * t, sy * (g(t) + g(t - 1))), 1, 2, n: 30, stroke: (paint: c.blue, thickness: 1.6pt))
  line((2 * sx, 3 * sy), (2 * sx, 7 * sy), stroke: (paint: c.blue, thickness: 1.6pt))
  curve(t => (sx * t, sy * s(t)), 2, 4.4, n: 60, stroke: (paint: c.blue, thickness: 1.6pt))
  content((2.35 * sx, 6.1 * sy), anchor: "west", lab(size: 8.5pt, fill: c.blue)[3回分の応答の和])
  content((4.4 * sx + 0.08, sy * g(2.4) + 0.12), anchor: "west", lab(size: 8pt, fill: c.purple)[3回目の分])
})
