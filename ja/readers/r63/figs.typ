// 読み物 第63巻の図（CeTZ）
// 曲線と点の並びは、すべて式から描く（そろわない点の並びだけは数を書く）。式と、図に書いた数は checks/check_r63.py で確かめる。
// 色の意味（章をまたいで変えない）：測った値・選んだ点＝黒、答え・こわれない方法＝青、残るずれ・こわれる方法＝赤、参考の線・1回ごとのばらつき＝灰。
// 見取り図だけは、測る＝青、計算する＝橙、ずれの形＝紫、出口＝緑。
// 章のファイルからは、使う図の名前だけを import する（companion.typ の部品を上書きしないように）。

#import "@preview/cetz:0.5.3"
#import "/template/common/physics.typ": c
#import "/template/common/figs.typ": arr, curve, lab, xy-axes, fplot

#let g8(body, fill: c.sub) = lab(size: 8pt, fill: fill, body)

// ── 見取り図（はじめに 図0.1、おわりに 図0.2）─────────────────
// route: true のとき、この巻でたどった道を、章の番号つきの太い線で重ねる
#let map-draw(route: false) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let hh = 0.45
  let (x0, x1, x2, x3) = (0, 4.35, 8.55, 12.35)   // 列のまん中
  let (w0, w1, w3) = (0.85, 1.35, 0.95)            // 箱の半分の幅
  let (y6, y1, y5, y3) = (3.9, 2.5, 1.1, -0.3)     // 行のまん中
  let M = (x0, 3.2)
  let K = (x0, 0.4)
  let X = (x3, 1.1)
  let node(p, w, h, body, col, fc) = {
    rect((p.at(0) - w, p.at(1) - h), (p.at(0) + w, p.at(1) + h), radius: 0.12, fill: fc, stroke: (paint: col, thickness: 1pt))
    content(p, text(size: 8.5pt, weight: "bold", fill: col, align(center, par(leading: 0.45em, justify: false, first-line-indent: 0em, body))))
  }
  // 中央の枠
  rect((x1 - w1 - 0.3, y3 - 0.75), (x2 + w1 + 0.3, y6 + 0.65), radius: 0.2, fill: c.gray-l, stroke: (paint: c.line, thickness: 0.6pt))
  content((x2 + w1 + 0.1, y6 + 0.5), anchor: "north-east", lab(size: 9pt, fill: c.sub)[#strong[ずれの形を知る]])
  let st = (paint: c.sub, thickness: 0.8pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  // 矢印の両はし
  let paths = (
    ((x0 + w0, 3.45), (x1 - w1, y6)),       // 測る → 6
    ((x0 + w0, 2.95), (x1 - w1, y1)),       // 測る → 1
    ((x1 + w1, y1), (x2 - w1, y1)),         // 1 → 2
    ((x0 + w0, 0.65), (x1 - w1, y5)),       // 計算する → 5
    ((x0 + w0, 0.15), (x1 - w1, y3)),       // 計算する → 3
    ((x1 + w1, y3), (x2 - w1, y3)),         // 3 → 4
    ((x1 + w1, y6), (x3, y6), (x3, 1.1 + 0.62)),  // 6 → 出口
    ((x2 + w1, y1), (x3 - w3, 1.35)),       // 2 → 出口
    ((x1 + w1, y5), (x3 - w3, 1.1)),        // 5 → 出口
    ((x2 + w1, y3), (x3 - w3, 0.85)),       // 4 → 出口
  )
  if route {
    let rt = (paint: c.purple.transparentize(50%), thickness: 5pt, cap: "round", join: "round")
    for p in paths { line(..p, stroke: rt) }
  }
  for p in paths { line(..p, stroke: st, mark: mk) }
  // 点線：同じ仲間
  let dt = (paint: if route { c.red } else { c.sub }, thickness: if route { 1.4pt } else { 0.8pt }, dash: "dashed")
  line((x1, y6 - hh), (x1, y1 + hh), stroke: dt)
  line((x1, y1 - hh), (x1, y5 + hh), stroke: dt)
  content((x1 + 0.12, (y6 + y1) / 2), anchor: "west", g8[くり返しても残る])
  content((x1 + 0.12, (y1 + y5) / 2), anchor: "west", g8[同じ $1 \/ sqrt(N)$])
  node(M, w0, 0.62, [測る], c.blue, c.blue-l)
  node(K, w0, 0.62, [計算する], c.orange, c.orange-l)
  node((x1, y6), w1, hh, [間隔が粗いと\ 化けて見える], c.purple, c.purple-l)
  node((x1, y1), w1, hh, [平均で消えるか\ 残るか], c.purple, c.purple-l)
  node((x2, y1), w1, hh, [不確かさの重みで\ くらべる], c.purple, c.purple-l)
  node((x1, y5), w1, hh, [点の数の\ 平方根でへる], c.purple, c.purple-l)
  node((x1, y3), w1, hh, [細かくすると\ へるか、ふえるか], c.purple, c.purple-l)
  node((x2, y3), w1, hh, [1歩ごとに\ 何倍になるか], c.purple, c.purple-l)
  node(X, w3, 0.62, [答え\ ±不確かさ], c.green, c.green-l)
  // 矢印の名前
  content((1.8, 3.95), anchor: "south", g8[波に分ける])
  content((1.8, 2.42), anchor: "north", g8[くり返す])
  content(((x1 + x2) / 2, y1 + 0.1), anchor: "south", g8[まとめる])
  content((1.8, 1.18), anchor: "south", g8[でたらめに\ 選ぶ])
  content((1.8, -0.32), anchor: "north", g8[刻む])
  content(((x1 + x2) / 2, y3 + 0.1), anchor: "south", g8[くり返す])
  if route {
    let tag(p, n) = {
      circle(p, radius: 0.2, fill: c.purple, stroke: none)
      content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
    }
    tag((x1 - w1, y1 + hh), 1)
    tag((x2 - w1, y1 + hh), 2)
    tag((x1 - w1, y3 + hh), 3)
    tag((x2 - w1, y3 + hh), 4)
    tag((x1 - w1, y5 + hh), 5)
    tag((x1 - w1, y6 + hh), 6)
  }
})
#let figmap = map-draw(route: false)
#let figmap2 = map-draw(route: true)

// 図0.3：63巻の道のり。1つの点が1巻。最後の巻から、はじめの巻へ戻る
#let parts03 = ((7, [運動と変化], c.blue), (7, [振動から\ 場へ], c.green), (10, [電場と磁場], c.orange), (7, [放射と\ 相対論], c.red), (6, [熱と統計], c.purple), (8, [量子の世界], c.blue), (18, [発展編], c.sub))
#let fig03 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let d = 0.196
  let gap = 0.13
  let x = 0
  let xs = ()
  for (i, (n, name, col)) in parts03.enumerate() {
    let a = x
    for k in range(n) {
      circle((x, 0), radius: 0.075, fill: col, stroke: none)
      xs.push(x)
      x += d
    }
    let b = x - d
    line((a - 0.07, -0.2), (b + 0.07, -0.2), stroke: 0.8pt + col)
    content(((a + b) / 2, -0.32), anchor: "north", lab(size: 8pt, fill: col, w: 1.42cm)[#("第" + str(i + 1) + "部") \ #name])
    x += gap
  }
  let (p, q) = (xs.first(), xs.last())
  line((p, 0.48), (q - 0.5, 0.48), stroke: 0.9pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.5))
  content(((p + q) / 2, 0.48), box(fill: white, inset: 2.5pt, g8[言い当てる]))
  line((q, 0.2), (q, 0.85), (p, 0.85), (p, 0.2), stroke: 1.2pt + c.green, mark: (end: "stealth", fill: c.green, scale: 0.55))
  content(((p + q) / 2, 0.85), box(fill: white, inset: 2.5pt, g8(fill: c.green)[測って、計算して、確かめる]))
})

// ── 第1章 ─────────────────────────────────────────────
// 図1.1：10回の測定（本編 第63巻 図1.2と同じ値）。灰の帯は ±s、青の帯は ±u = ±s/√10
#let vals11 = (2.01, 1.98, 2.03, 2.00, 1.97, 2.02, 1.99, 2.04, 2.00, 1.96)
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 80.0
  let X(v) = (v - 1.94) * sx
  let s = 0.0258
  let u = 0.0082
  rect((X(2 - s), 0), (X(2 + s), 1.0), fill: c.line.transparentize(45%), stroke: none)
  rect((X(2 - u), 0), (X(2 + u), 1.0), fill: c.blue.transparentize(65%), stroke: none)
  line((X(1.94), 0), (X(2.06) + 0.2, 0), stroke: 0.6pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  for k in range(7) {
    let v = 1.94 + 0.02 * k
    line((X(v), 0), (X(v), -0.08), stroke: 0.5pt + c.sub)
    content((X(v), -0.13), anchor: "north", g8[#(("1.94", "1.96", "1.98", "2.00", "2.02", "2.04", "2.06").at(k))])
  }
  content((X(2.06) + 0.28, 0), anchor: "west", g8[周期（s）])
  let seen = (:)
  for v in vals11 {
    let n = seen.at(str(v), default: 0)
    seen.insert(str(v), n + 1)
    circle((X(v), 0.25 + 0.26 * n), radius: 0.08, fill: c.ink, stroke: none)
  }
  line((X(2), 0), (X(2), 1.12), stroke: 0.9pt + c.blue)
  content((X(2), 1.15), anchor: "south", g8(fill: c.blue)[平均 2.000 と、その不確かさ $plus.minus 0.008$])
  content((X(2 + s) + 0.12, 0.72), anchor: "west", g8[1回ごとの\ ばらつき $plus.minus 0.026$])
})

// 図1.2：的と矢。上の段は的が見えるとき、下の段は矢だけ（矢の集まりの中心を、枠のまん中に置きなおす）。点の並びは本編 第63巻 図1.1の (a)(b)(c)
#let arrows12 = (
  ((0.01, 0.19), (0.15, -0.03), (0.09, 0.06), (0.19, 0.25), (-0.04, 0.01), (-0.18, 0.12), (-0.05, -0.32), (0.01, -0.11), (-0.08, -0.13), (0.07, -0.02), (0.1, -0.09), (0.2, 0.0)),
  ((0.38, 0.31), (0.32, 0.11), (0.34, 0.24), (0.43, 0.1), (0.31, 0.32), (0.19, 0.37), (0.57, 0.16), (0.54, 0.27), (0.32, 0.32), (0.28, 0.47), (0.58, 0.24), (0.32, 0.17)),
  ((0.65, -0.12), (-0.05, -0.32), (0.36, -0.21), (-0.14, 0.26), (-0.49, 0.12), (-0.34, -0.22), (-0.51, -0.04), (0.21, -0.16), (0.45, 0.21), (0.26, -0.38), (0.06, -0.12), (-0.11, -0.15)),
)
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 0.84
  let dx = 3.6
  let dy = -1.68
  let names = ([(a) そろい、中心に合う], [(b) そろい、かたよる], [(c) 散らばり、中心に合う])
  for (i, pts) in arrows12.enumerate() {
    let ox = i * dx
    for r in (1.0, 0.66, 0.33) { circle((ox, 0), radius: r * R, stroke: 0.5pt + c.sub) }
    for (x, y) in pts { circle((ox + x * R, y * R), radius: 0.055, fill: c.ink, stroke: none) }
    line((ox - 0.12, 0), (ox + 0.12, 0), stroke: 0.9pt + c.red)
    line((ox, -0.12), (ox, 0.12), stroke: 0.9pt + c.red)
    content((ox, R + 0.12), anchor: "south", g8(fill: c.ink)[#names.at(i)])
    let mx = pts.map(p => p.at(0)).sum() / pts.len()
    let my = pts.map(p => p.at(1)).sum() / pts.len()
    rect((ox - 0.95, dy - 0.6), (ox + 0.95, dy + 0.6), stroke: 0.5pt + c.line)
    for (x, y) in pts { circle((ox + (x - mx) * R, dy + (y - my) * R), radius: 0.055, fill: c.ink, stroke: none) }
  }
  content((-1.35, 0), anchor: "east", g8[的が\ 見えるとき])
  content((-1.35, dy), anchor: "east", g8[矢だけを\ 見ると])
})

// 図1.3：回数 N と、平均が本当の値からどれくらいずれるか（ずれの2乗の平均の平方根。両対数）。s/√N（s = 0.026 s）、時計の遅れの分 0.002 s、2乗して足したもの
#let fig13 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.7
  let sy = 1.0
  let l10(v) = calc.log(v, base: 10)
  let X(ln) = ln * sx
  let Y(v) = (l10(v) + 4) * sy
  rect((0, 0), (X(5), Y(0.1)), stroke: 0.5pt + c.sub)
  for (k, s) in ([1], [10], [100], [1000], [1万], [10万]).enumerate() {
    line((X(k), 0), (X(k), -0.07), stroke: 0.5pt + c.sub)
    content((X(k), -0.12), anchor: "north", g8[#s])
  }
  for (v, s) in ((0.0001, [0.0001]), (0.001, [0.001]), (0.01, [0.01]), (0.1, [0.1])) {
    line((0, Y(v)), (-0.07, Y(v)), stroke: 0.5pt + c.sub)
    content((-0.12, Y(v)), anchor: "east", g8[#s])
  }
  let tot(ln) = calc.sqrt(0.026 * 0.026 / calc.pow(10, ln) + 0.002 * 0.002)
  line((X(0), Y(0.026)), (X(4.83), Y(0.0001)), stroke: (paint: c.blue, thickness: 1pt, dash: "dashed"))
  line((X(0), Y(0.002)), (X(5), Y(0.002)), stroke: (paint: c.red, thickness: 1pt, dash: "dotted"))
  line(..range(101).map(i => (X(i / 20), Y(tot(i / 20)))), stroke: 1.6pt + c.ink)
  for ln in (1, 3) { circle((X(ln), Y(tot(ln))), radius: 0.075, fill: c.ink, stroke: none) }
  content((X(2.55), Y(0.0062)), anchor: "west", g8(fill: c.ink)[合わせたずれ])
  content((X(3.3), Y(0.00031)), anchor: "east", g8(fill: c.blue)[ばらばらに出る分 $0.026 \/ sqrt(N)$])
  content((X(0.1), Y(0.0013)), anchor: "west", g8(fill: c.red)[時計の遅れの分 0.002])
  content((X(2.5), -0.55), anchor: "north", g8[測る回数 $N$])
  content((0.05, Y(0.1) + 0.08), anchor: "south-west", g8[平均のずれの目安（s）])
})

// ── 第2章 ─────────────────────────────────────────────
// 図2.1：10 ± 1 と 13 ± 2 と、カイ2乗 (10 − μ)² + ((13 − μ)/2)²。底は μ = 10.6 で 1.8
#let chi21(m) = calc.pow(10 - m, 2) + calc.pow((13 - m) / 2, 2)
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.12
  let sy = 0.27
  let X(m) = (m - 7.5) * sx
  line((X(7.5), 0), (X(15.6), 0), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((X(7.5), 0), (X(7.5), 9.6 * sy), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  for m in range(8, 16) {
    line((X(m), 0), (X(m), -0.07), stroke: 0.5pt + c.sub)
    content((X(m), -0.12), anchor: "north", g8[$#m$])
  }
  for k in (2, 4, 6, 8) {
    line((0, k * sy), (-0.07, k * sy), stroke: 0.5pt + c.sub)
    content((-0.12, k * sy), anchor: "east", g8[$#k$])
  }
  content((X(15.6) + 0.08, 0), anchor: "west", g8[深さ（m）])
  content((0, 9.6 * sy + 0.05), anchor: "south", g8[カイ2乗])
  line((X(10.6), 0), (X(10.6), 13.6 * sy), stroke: (paint: c.blue, thickness: 0.7pt, dash: "dashed"))
  curve(t => (X(t), chi21(t) * sy), 8.2, 13.0, stroke: 1.2pt + c.blue)
  for (m, s, an, off) in ((10, [2.25], "north-east", (-0.1, -0.02)), (11.5, [2.81], "north-west", (0.08, 0.02)), (13, [9], "west", (0.14, 0))) {
    circle((X(m), chi21(m) * sy), radius: 0.06, fill: white, stroke: 0.9pt + c.blue)
    content((X(m) + off.at(0), chi21(m) * sy + off.at(1)), anchor: an, g8(fill: c.blue)[#s])
  }
  circle((X(10.6), 1.8 * sy), radius: 0.08, fill: c.blue, stroke: none)
  content((X(10.6) + 0.12, 0.62 * sy), anchor: "west", g8(fill: c.blue)[底：10.6 で 1.8])
  // 誤差棒
  let bar(m, s, y, col, name) = {
    line((X(m - s), y), (X(m + s), y), stroke: 1.1pt + col)
    for e in (m - s, m + s) { line((X(e), y - 0.09), (X(e), y + 0.09), stroke: 1.1pt + col) }
    circle((X(m), y), radius: 0.075, fill: col, stroke: none)
    content((X(m + s) + 0.12, y), anchor: "west", g8(fill: col)[#name])
  }
  bar(10, 1, 12.9 * sy, c.ink, [ひも：$10 plus.minus 1$])
  bar(13, 2, 11.2 * sy, c.ink, [石：$13 plus.minus 2$])
})

// 図2.2：振り子の長さと周期（左）、周期の2乗（右）。値は本編 第63巻 第3節の例題と同じ。右の青は重みつきの直線 T² = 4.023ℓ + 0.003
#let pend22 = ((0.2, 0.898), (0.4, 1.271), (0.6, 1.553), (0.8, 1.797), (1.0, 2.005))
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let dot(x, y, e) = {
    if e > 0.03 {
      line((x, y - e), (x, y + e), stroke: 0.8pt + c.ink)
      for s in (-1, 1) { line((x - 0.06, y + s * e), (x + 0.06, y + s * e), stroke: 0.8pt + c.ink) }
    }
    circle((x, y), radius: 0.065, fill: c.ink, stroke: none)
  }
  let sx = 4.3
  let axes(ox, sy, yt, yl, xl) = {
    line((ox, 0), (ox + 1.1 * sx + 0.15, 0), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((ox, 0), (ox, 2.85), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    for v in (0.2, 0.4, 0.6, 0.8, 1.0) {
      line((ox + v * sx, 0), (ox + v * sx, -0.07), stroke: 0.5pt + c.sub)
      content((ox + v * sx, -0.12), anchor: "north", g8[#v])
    }
    for v in yt {
      line((ox, v * sy), (ox - 0.07, v * sy), stroke: 0.5pt + c.sub)
      content((ox - 0.12, v * sy), anchor: "east", g8[$#v$])
    }
    content((ox + 0.55 * sx, -0.5), anchor: "north", g8[#xl])
    content((ox, 2.88), anchor: "south", g8[#yl])
  }
  let s1 = 1.2
  axes(0, s1, (1, 2), [$T$ / s], [$ell$ / m])
  line((0, 0), (1.08 * sx, 2.005 * 1.08 * s1), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"))
  for (l, t) in pend22 { dot(l * sx, t * s1, 0.02 * s1) }
  content((0.12 * sx, 2.3), anchor: "west", g8[まっすぐではない])
  let ox = 7.4
  let s2 = 0.57
  axes(ox, s2, (1, 2, 3, 4), [$T^2$ / $"s"^2$], [$ell$ / m])
  line((ox, (0.0028 + 4.0229 * 0.05) * s2), (ox + 1.05 * sx, (0.0028 + 4.0229 * 1.1) * s2), stroke: (paint: c.red, thickness: 0.8pt, dash: "dashed"))
  line((ox, 0.0028 * s2), (ox + 1.08 * sx, (0.0028 + 4.0229 * 1.08) * s2), stroke: 1.1pt + c.blue)
  for (l, t) in pend22 { dot(ox + l * sx, t * t * s2, 2 * t * 0.02 * s2) }
  content((ox + 0.4 * sx, 2.3), anchor: "center", g8(fill: c.red)[長さをいつも 5 cm\ 短く測っていたら])
  content((ox + 0.72 * sx, 1.05), anchor: "west", g8(fill: c.blue)[原点を通る\ 直線])
})

// 図2.3：同じ数の点への当てはめ3枚。誤差棒はどれも ±0.25。点のまわりの直線は最小2乗法（重みはどれも同じ）
#let fits23 = (
  (name: [散らばりすぎ], chi: [25], y: (1.0, 2.65, 3.8, 4.55, 4.9, 4.9), a: 0.7714, b: 0.9333, col: c.red),
  (name: [ちょうどよい], chi: [4.0], y: (1.2, 1.55, 2.7, 2.85, 3.9, 4.15), a: 0.6271, b: 0.5300, col: c.blue),
  (name: [合いすぎ], chi: [0.02], y: (1.13, 1.75, 2.42, 3.0, 3.63, 4.27), a: 0.6263, b: 0.5080, col: c.red),
)
#let fig23 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.56
  let sy = 0.42
  let dx = 4.75
  for (i, d) in fits23.enumerate() {
    let ox = i * dx
    line((ox, 0), (ox + 6.7 * sx, 0), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((ox, 0), (ox, 6.0 * sy), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((ox + 0.5 * sx, (d.a * 0.5 + d.b) * sy), (ox + 6.4 * sx, (d.a * 6.4 + d.b) * sy), stroke: 1.1pt + c.blue)
    for (k, y) in d.y.enumerate() {
      let (px, py, e) = (ox + (k + 1) * sx, y * sy, 0.25 * sy)
      line((px, py - e), (px, py + e), stroke: 0.8pt + c.ink)
      for s in (-1, 1) { line((px - 0.06, py + s * e), (px + 0.06, py + s * e), stroke: 0.8pt + c.ink) }
      circle((px, py), radius: 0.055, fill: c.ink, stroke: none)
    }
    content((ox + 3.3 * sx, 6.15 * sy), anchor: "south", lab(size: 8.5pt, fill: d.col)[#strong(d.name)])
    content((ox + 3.3 * sx, -0.12), anchor: "north", g8(fill: c.ink)[カイ2乗 #d.chi（自由度 4）])
  }
})

// ── 第3章 ─────────────────────────────────────────────
// 図3.1：おもちゃの浮動小数点（本編 第63巻 図5.1と同じ）：m × 2^e、m = 1, 1.25, 1.5, 1.75、e = −1〜2
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.4
  line((0, 0), (8.5 * sx, 0), stroke: 0.6pt + c.ink, mark: (end: "stealth", fill: c.ink, scale: 0.4))
  let cols = (c.green, c.blue, c.orange, c.red)
  for (k, e) in (-1, 0, 1, 2).enumerate() {
    for m in (1.0, 1.25, 1.5, 1.75) {
      let v = m * calc.pow(2.0, e)
      line((v * sx, -0.16), (v * sx, 0.16), stroke: 1.2pt + cols.at(k))
    }
  }
  line((8 * sx, -0.16), (8 * sx, 0.16), stroke: 1.2pt + c.sub)
  for v in range(9) { content((v * sx, -0.24), anchor: "north", g8[#v]) }
  for (x, k, s) in ((0.72, 0, [間隔 1/8]), (1.5, 1, [1/4]), (3.0, 2, [間隔 1/2]), (6.0, 3, [間隔 1])) {
    content((x * sx, 0.24), anchor: "south", g8(fill: cols.at(k))[#s])
  }
})

// 図3.2：4けたの計算機で求めた、1/x の x = 3 での傾きのずれ（両対数）。目安の線は h/27（f''h/2）と 1.1×10⁻⁵/h
#let pts32 = ((0.1, 0.0041), (0.01, 0.0011), (0.001, 0.0111), (0.0001, 0.1111))
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let l10(v) = calc.log(v, base: 10)
  let sx = 2.0
  let sy = 1.0
  let X(h) = (l10(h) + 4.5) * sx
  let Y(e) = (l10(e) + 4) * sy
  let (hl, hr) = (calc.pow(10, -4.5), calc.pow(10, -0.5))
  rect((0, 0), (X(hr), Y(1)), stroke: 0.5pt + c.sub)
  for (h, s) in ((0.0001, [0.0001]), (0.001, [0.001]), (0.01, [0.01]), (0.1, [0.1])) {
    line((X(h), 0), (X(h), -0.07), stroke: 0.5pt + c.sub)
    content((X(h), -0.12), anchor: "north", g8[#s])
  }
  for (v, s) in ((0.0001, [0.0001]), (0.001, [0.001]), (0.01, [0.01]), (0.1, [0.1]), (1, [1])) {
    line((0, Y(v)), (-0.07, Y(v)), stroke: 0.5pt + c.sub)
    content((-0.12, Y(v)), anchor: "east", g8[#s])
  }
  line((X(0.0027), Y(0.0001)), (X(hr), Y(hr / 27)), stroke: (paint: c.blue, thickness: 1pt, dash: "dashed"))
  line((X(hl), Y(1.1e-5 / hl)), (X(0.11), Y(0.0001)), stroke: (paint: c.red, thickness: 1pt, dash: "dotted"))
  for (i, (h, e)) in pts32.enumerate() {
    circle((X(h), Y(e)), radius: 0.09, fill: c.ink, stroke: none)
    content((X(h) + (if i == 0 { -0.1 } else { 0.12 }), Y(e) + 0.14), anchor: if i == 0 { "south-east" } else { "south-west" }, g8(fill: c.ink)[#(([0.004], [0.001], [0.011], [0.111]).at(i))])
  }
  content((X(hr) + 0.1, Y(hr / 27)), anchor: "west", g8(fill: c.blue)[曲がりの分：\ 幅に比例])
  content((X(0.0005), Y(0.1)), anchor: "west", g8(fill: c.red)[丸めの分：幅に反比例])
  content((X(0.003), -0.55), anchor: "north", g8[幅 $h$])
  content((0.05, Y(1) + 0.08), anchor: "south-west", g8[傾きのずれ])
})

// 図3.3：1/x の下の面積（x = 1〜3）。左：3点を直線でつなぐ。右：3点を1つの放物線でつなぐ（q は (1, 1)、(2, 1/2)、(3, 1/3) を通る2次式）
#let f33(x) = 1 / x
#let q33(x) = (x - 2) * (x - 3) / 2 - (x - 1) * (x - 3) / 2 + (x - 1) * (x - 2) / 6
#let l33(x) = if x < 2 { 1.5 - x / 2 } else { 5 / 6 - x / 6 }
#let fig33 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.35
  let sy = 3.0
  for (i, g, name) in ((0, l33, [直線でつなぐ：1.167]), (1, q33, [放物線でつなぐ：1.111])) {
    let ox = i * 7.0
    let P(x, y) = (ox + (x - 0.75) * sx, y * sy)
    let n = 80
    let xs = range(n + 1).map(k => 1 + 2 * k / n)
    line(P(1, 0), ..xs.map(x => P(x, g(x))), P(3, 0), close: true, fill: c.gray-l, stroke: none)
    // すき間（つないだ線と、もとの曲線のあいだ）
    line(..xs.map(x => P(x, g(x))), ..xs.rev().map(x => P(x, f33(x))), close: true, fill: c.red.transparentize(55%), stroke: none)
    line(P(0.75, 0), P(3.35, 0), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    for x in (1, 2, 3) {
      line(P(x, 0), P(x, f33(x)), stroke: 0.5pt + c.sub)
      content(P(x, -0.04), anchor: "north", g8[$#x$])
    }
    line(..range(n + 1).map(k => 0.9 + 2.3 * k / n).map(x => P(x, f33(x))), stroke: 1.1pt + c.ink)
    line(..xs.map(x => P(x, g(x))), stroke: 1.1pt + c.blue)
    for x in (1, 2, 3) { circle(P(x, f33(x)), radius: 0.06, fill: c.ink, stroke: none) }
    content(P(2.05, 1.0), anchor: "center", g8(fill: c.blue)[#name])
    content(P(3.35, 0), anchor: "west", g8[$x$])
  }
})

// ── 第4章 ─────────────────────────────────────────────
// 図4.1：1.01、1.00、0.99 を1歩ごとにかけ続ける（縦は対数）
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 8.0
  let sy = 0.25
  let l10(v) = calc.log(v, base: 10)
  line((0, 0), (sx + 0.3, 0), stroke: (paint: c.line, thickness: 0.5pt))
  line((0, -5 * sy), (sx + 0.3, -5 * sy), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -5 * sy), (0, 5.2 * sy), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  for (e, s) in ((-4, [1万分の1]), (-2, [100分の1]), (0, [1]), (2, [100]), (4, [1万])) {
    line((0, e * sy), (-0.07, e * sy), stroke: 0.5pt + c.sub)
    content((-0.12, e * sy), anchor: "east", g8[#s])
  }
  for n in (0, 200, 400, 600, 800, 1000) {
    line((n / 1000 * sx, -5 * sy), (n / 1000 * sx, -5 * sy - 0.07), stroke: 0.5pt + c.sub)
    content((n / 1000 * sx, -5 * sy - 0.12), anchor: "north", g8[#n])
  }
  line((0, 0), (sx, 1000 * l10(1.01) * sy), stroke: 1.3pt + c.red)
  line((0, 0), (sx, 0), stroke: 1.1pt + c.sub)
  line((0, 0), (sx, 1000 * l10(0.99) * sy), stroke: 1.3pt + c.blue)
  content((sx + 0.12, 1000 * l10(1.01) * sy), anchor: "west", g8(fill: c.red)[1歩で 1.01 倍：約2万倍])
  content((sx + 0.38, 0), anchor: "west", g8[1.00 倍：そのまま])
  content((sx + 0.12, 1000 * l10(0.99) * sy), anchor: "west", g8(fill: c.blue)[0.99 倍：約2万分の1])
  content((sx / 2, -5 * sy - 0.5), anchor: "north", g8[歩数])
})

// 図4.2：小さく揺れる振り子（調和振動子、ω = 1）の相空間。
// 左：1歩（見やすいように h = 0.5）を接線にそって進むと円の外に出る。右：h = 0.1 で、同時に進める（赤、94歩）と、順番に進める（青、64歩）
#let orbit42(n, h, sym) = {
  let (q, p) = (1.0, 0.0)
  let out = ((q, p),)
  for _ in range(n) {
    if sym { p = p - h * q; q = q + h * p } else { (q, p) = (q + h * p, p - h * q) }
    out.push((q, p))
  }
  out
}
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // 左
  let R = 1.5
  let ax(ox, L) = {
    line((ox - L, 0), (ox + L, 0), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((ox, -L), (ox, L), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((ox + L, 0.02), anchor: "west", g8[$q$])
    content((ox, L), anchor: "south", g8[$p$])
  }
  ax(0, 2.05)
  circle((0, 0), radius: R, stroke: (paint: c.sub, thickness: 0.9pt))
  let a = 55deg
  let h = 0.5
  let P = (R * calc.cos(a), R * calc.sin(a))
  let Q = (P.at(0) + h * P.at(1), P.at(1) - h * P.at(0))
  line((0, 0), P, stroke: 0.7pt + c.sub)
  line((0, 0), Q, stroke: (paint: c.red, thickness: 0.7pt, dash: "dashed"))
  line(P, Q, stroke: 1.4pt + c.red, mark: (end: "stealth", fill: c.red, scale: 0.6))
  circle(P, radius: 0.075, fill: c.ink, stroke: none)
  content((P.at(0) - 0.05, P.at(1) + 0.1), anchor: "south-west", g8(fill: c.ink)[いま])
  content((Q.at(0) + 0.1, Q.at(1) + 0.05), anchor: "west", g8(fill: c.red)[1歩あと\ （円の外）])
  content((0, -2.2), anchor: "north", g8(fill: c.ink)[接線にそって1歩])
  // 右
  let ox = 7.3
  let s = 1.22
  ax(ox, 2.05)
  circle((ox, 0), radius: s, stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"))
  line(..orbit42(94, 0.1, false).map(((q, p)) => (ox + q * s, p * s)), stroke: (paint: c.red, thickness: 1.1pt))
  line(..orbit42(64, 0.1, true).map(((q, p)) => (ox + q * s, p * s)), stroke: 1.3pt + c.blue)
  circle((ox + s, 0), radius: 0.075, fill: c.ink, stroke: none)
  content((ox + 2.05, 1.62), anchor: "west", g8(fill: c.red)[同時に進める：\ ふくらんでいく])
  content((ox + 2.05, -1.1), anchor: "west", g8(fill: c.blue)[順番に進める：\ 閉じたまま])
  content((ox, -2.2), anchor: "north", g8(fill: c.ink)[歩幅 0.1 で、歩き続ける])
})

// 図4.3：熱の山を差分法で進める（本編 第63巻 図8.1と同じ計算：20区間、はじめは三角形、両はし0）
#let heat43(r, steps) = {
  let u = range(21).map(j => 1 - calc.abs(2 * j / 20 - 1))
  let out = (u,)
  for n in range(1, calc.max(..steps) + 1) {
    u = range(21).map(j => if j == 0 or j == 20 { 0.0 } else { u.at(j) + r * (u.at(j + 1) - 2 * u.at(j) + u.at(j - 1)) })
    if n in steps { out.push(u) }
  }
  out
}
#let fig43 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 4.7
  let sy = 1.25
  for (i, r, steps, col, name) in ((0, 0.4, (10, 40, 100), c.blue, [$r = 0.4$：なめらかに低くなる]), (1, 0.6, (8, 12, 16), c.red, [$r = 0.6$：ギザギザが育つ])) {
    let ox = i * 7.0
    let rows = heat43(r, steps)
    line((ox, 0), (ox + sx + 0.25, 0), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((ox, -0.55 * sy), (ox, 1.95 * sy), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((ox, 1 * sy), (ox - 0.07, 1 * sy), stroke: 0.5pt + c.sub)
    content((ox - 0.12, 1 * sy), anchor: "east", g8[1])
    content((ox - 0.12, 0), anchor: "east", g8[0])
    let sts = (
      (paint: c.sub, thickness: 0.9pt),
      (paint: col, thickness: 0.8pt, dash: "dotted"),
      (paint: col, thickness: 0.8pt, dash: "dashed"),
      (paint: col, thickness: 1.2pt),
    )
    for (k, row) in rows.enumerate() { line(..row.enumerate().map(((j, v)) => (ox + j / 20 * sx, v * sy)), stroke: sts.at(k)) }
    content((ox + sx / 2, 2.0 * sy), anchor: "south", lab(size: 8.5pt, fill: col)[#name])
    content((ox + sx + 0.3, 0), anchor: "west", g8[場所])
    content((ox + 0.08, 1.95 * sy), anchor: "north-west", g8[温度])
    content((ox + sx / 2, -0.62 * sy), anchor: "north", g8[#if i == 0 [点線・破線・実線：10・40・100歩後] else [点線・破線・実線：8・12・16歩後]])
  }
})

// ── 第5章 ─────────────────────────────────────────────
// 図5.1：決まった式（線形合同法 x → 48271 x mod (2³¹ − 1)、はじめの値 63）で作った、でたらめに見える数で点を打つ
#let rnd51(n) = {
  let m = 2147483647
  let s = 63
  for _ in range(20) { s = calc.rem(s * 48271, m) }
  let out = ()
  for _ in range(n) {
    s = calc.rem(s * 48271, m)
    let x = s / m
    s = calc.rem(s * 48271, m)
    out.push((x, s / m))
  }
  out
}
#let hits51(pts) = pts.filter(p => p.at(0) * p.at(0) + p.at(1) * p.at(1) < 1).len()
#let pts51 = rnd51(10000)
// 1万点は、420 × 420 の画像に、2 × 2 のます目で打つ
#let img51 = {
  let n = 420
  let rows = array.range(n * n * 3).map(_ => 255)
  for (x, y) in pts51 {
    let ins = x * x + y * y < 1
    let col = if ins { (31, 95, 168) } else { (150, 156, 166) }
    let i = calc.min(n - 2, int(x * n))
    let j = calc.min(n - 2, int((1 - y) * n))
    for a in (0, 1) { for b in (0, 1) { for k in (0, 1, 2) { rows.at(((j + a) * n + i + b) * 3 + k) = col.at(k) } } }
  }
  bytes(rows)
}
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let L = 4.1
  for (i, name) in ((0, [100点：中に75個]), (1, [1万点：中に7904個])) {
    let ox = i * 6.2
    if i == 1 { content((ox + L / 2, L / 2), image(img51, format: (encoding: "rgb8", width: 420, height: 420), width: L * 1cm)) } else {
      for (x, y) in pts51.slice(0, 100) {
        circle((ox + x * L, y * L), radius: 0.05, fill: if x * x + y * y < 1 { c.blue } else { c.sub.lighten(35%) }, stroke: none)
      }
    }
    rect((ox, 0), (ox + L, L), stroke: 0.6pt + c.sub)
    arc((ox + L, 0), start: 0deg, stop: 90deg, radius: L, stroke: 1.3pt + c.ink)
    content((ox + L / 2, -0.12), anchor: "north", g8(fill: c.ink)[#name])
  }
})

// 図5.3：2つの部屋。左は (960, 0)、右は (640, 320)。矢印の太さは、1歩で動く人数に比例（480 人で 10 pt）
#let fig53 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let w = 3.6
  for (i, lo, hi, name) in ((0, 960, 0, [はじめ：流れがつり合わない]), (1, 640, 320, [落ち着いたあと：流れが同じ])) {
    let ox = i * 6.9
    for (y, n, t) in ((2.15, hi, [上の部屋]), (0, lo, [下の部屋])) {
      rect((ox, y), (ox + w, y + 0.85), radius: 0.1, fill: c.gray-l, stroke: 0.8pt + c.sub)
      content((ox + 0.18, y + 0.425), anchor: "west", g8[#t])
      content((ox + w - 0.2, y + 0.425), anchor: "east", lab(size: 9.5pt)[#strong[#n 人]])
    }
    let up = lo / 2
    let dn = hi
    let th(n) = n / 480 * 10pt
    line((ox + 1.0, 0.9), (ox + 1.0, 1.82), stroke: th(up) + c.blue)
    let hw = 0.1 + up / 480 * 0.22
    line((ox + 1.0 - hw, 1.78), (ox + 1.0, 2.1), (ox + 1.0 + hw, 1.78), close: true, fill: c.blue, stroke: none)
    content((ox + 1.0 + hw + 0.08, 1.36), anchor: "west", g8(fill: c.blue)[#str(int(up)) 人])
    if dn > 0 {
      let hd = 0.1 + dn / 480 * 0.22
      line((ox + 2.6, 2.1), (ox + 2.6, 1.22), stroke: th(dn) + c.orange)
      line((ox + 2.6 - hd, 1.24), (ox + 2.6, 0.92), (ox + 2.6 + hd, 1.24), close: true, fill: c.orange, stroke: none)
      content((ox + 2.6 + hd + 0.08, 1.62), anchor: "west", g8(fill: c.orange)[#dn 人])
    } else {
      content((ox + 3.05, 1.62), g8(fill: c.orange)[戻り 0 人])
    }
    content((ox + w / 2, -0.15), anchor: "north", g8(fill: c.ink)[#name])
  }
})

// ── 第6章 ─────────────────────────────────────────────
// 図6.1：4つの値 (3, 1, 2, 0) を、偶数番目と奇数番目に分けて組み立てる
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let bx(p, body, col, fc, w: 0.42) = {
    rect((p.at(0) - w, p.at(1) - 0.27), (p.at(0) + w, p.at(1) + 0.27), radius: 0.07, fill: fc, stroke: 0.9pt + col)
    content(p, lab(size: 9pt, fill: col)[#body])
  }
  let ys = (2.7, 1.8, 0.9, 0.0)
  let (xa, xb, xc) = (0, 4.2, 9.0)
  let ln(a, b, col, da: none) = line(a, b, stroke: (paint: col, thickness: 0.9pt, dash: da), mark: (end: "stealth", fill: col, scale: 0.4))
  // 1段目：上の組（偶数番目）と下の組（奇数番目）
  for (a, b, col) in ((0, 1, c.blue), (2, 3, c.orange)) {
    ln((xa + 0.45, ys.at(a)), (xb - 0.72, ys.at(a)), col)
    ln((xa + 0.45, ys.at(b)), (xb - 0.72, ys.at(a) - 0.1), col)
    ln((xa + 0.45, ys.at(a)), (xb - 0.72, ys.at(b) + 0.1), col)
    ln((xa + 0.45, ys.at(b)), (xb - 0.72, ys.at(b)), col, da: "dashed")
  }
  // 2段目
  for (e, o) in ((0, 2), (1, 3)) {
    ln((xb + 0.72, ys.at(e)), (xc - 0.62, ys.at(e)), c.blue)
    ln((xb + 0.72, ys.at(o)), (xc - 0.62, ys.at(e) - 0.1), c.orange)
    ln((xb + 0.72, ys.at(e)), (xc - 0.62, ys.at(o) + 0.1), c.blue)
    ln((xb + 0.72, ys.at(o)), (xc - 0.62, ys.at(o)), c.orange, da: "dashed")
  }
  for (i, v, col, fc) in ((0, [$3$], c.blue, c.blue-l), (1, [$2$], c.blue, c.blue-l), (2, [$1$], c.orange, c.orange-l), (3, [$0$], c.orange, c.orange-l)) { bx((xa, ys.at(i)), v, col, fc) }
  for (i, v, col, fc) in ((0, [和 $5$], c.blue, c.blue-l), (1, [差 $1$], c.blue, c.blue-l), (2, [和 $1$], c.orange, c.orange-l), (3, [差 $1$], c.orange, c.orange-l)) { bx((xb, ys.at(i)), v, col, fc, w: 0.68) }
  for (i, v) in ([$5 + 1 = 6$], [$1 - upright(i)$], [$5 - 1 = 4$], [$1 + upright(i)$]).enumerate() { bx((xc + 0.25, ys.at(i)), v, c.green, c.green-l, w: 0.85) }
  content((xa - 0.6, (ys.at(0) + ys.at(1)) / 2), anchor: "east", g8(fill: c.blue)[偶数番目])
  content((xa - 0.6, (ys.at(2) + ys.at(3)) / 2), anchor: "east", g8(fill: c.orange)[奇数番目])
  content((xb + 0.76, ys.at(3) - 0.12), anchor: "north-west", g8(fill: c.orange)[$times (-upright(i))$ してから使う])
  for (i, v) in ([0番], [1番], [2番], [3番]).enumerate() { content((xc + 1.2, ys.at(i)), anchor: "west", g8[#v]) }
  content((xc + 0.25, 3.1), anchor: "south", g8[波ごとの量])
  content((xb, 3.1), anchor: "south", g8[半分の大きさの計算])
  content((xa, 3.1), anchor: "south", g8[4つの値])
})

// 図6.2：毎秒23回転の車輪を、毎秒24コマで撮る。印は、1コマごとに 23/24 回転（時計まわりに 345 度）進む＝逆に 15 度戻る
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 0.85
  let dx = 3.0
  for k in range(4) {
    let ox = k * dx
    circle((ox, 0), radius: R, stroke: 1pt + c.sub)
    circle((ox, 0), radius: 0.05, fill: c.sub, stroke: none)
    let a0 = 90deg - 0deg
    let ang(j) = 90deg + j * 15deg
    for j in range(k) { circle((ox + R * calc.cos(ang(j)), R * calc.sin(ang(j))), radius: 0.07, fill: c.line, stroke: none) }
    line((ox, 0), (ox + R * calc.cos(ang(k)), R * calc.sin(ang(k))), stroke: 0.8pt + c.sub)
    circle((ox + R * calc.cos(ang(k)), R * calc.sin(ang(k))), radius: 0.12, fill: c.ink, stroke: none)
    content((ox, -R - 0.12), anchor: "north", g8[#(str(k + 1) + "コマ目")])
  }
  // 本当の動き（時計まわりに 345 度）と、見える動き（逆に 15 度）
  let r1 = 0.52
  arc((r1 * calc.cos(80deg), r1 * calc.sin(80deg)), start: 80deg, stop: -240deg, radius: r1, stroke: 1pt + c.blue, mark: (end: "stealth", fill: c.blue, scale: 0.5))
  content((-R - 0.12, 0.05), anchor: "east", g8(fill: c.blue)[本当の\ 動き])
  let ox = 3 * dx
  let r2 = R + 0.24
  arc((ox + r2 * calc.cos(90deg), r2 * calc.sin(90deg)), start: 90deg, stop: 137deg, radius: r2, stroke: 1.1pt + c.red, mark: (end: "stealth", fill: c.red, scale: 0.5))
  content((ox + 0.1, r2 + 0.02), anchor: "south-west", g8(fill: c.red)[見える動き])
})

// 図4.4　左は反復の結果、右は各点を原点からの距離で割ったもの。
#let fig44 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let pts = ((1, 0),)
  for _ in range(4) {
    let (x, y) = pts.last()
    pts.push((2 * x + y, x + 2 * y))
  }
  for (ox, scale, title) in ((0, 0.069, [行列をかけた点]), (7.12, 2.94, [長さを1にそろえた点])) {
    content((ox + 1.85, 3.62), lab()[#title])
    for (dx, dy) in ((3.39, 0), (0, 3.34)) { arr((ox, 0), (ox + dx, dy), color: c.sub, s: 0.38) }
    content((ox - 0.17, 3.29), lab()[$y$])
    content((ox + 3.56, 0), lab()[$x$])
    line((ox, 0), (ox + 3.14, 3.14), stroke: (paint: c.blue, thickness: 0.9pt, dash: "dashed"))
    let path = pts.map(((x, y)) => {
      let k = if ox == 0 { scale } else { scale / calc.sqrt(x * x + y * y) }
      (ox + k * x, k * y)
    })
    line(..path, stroke: 0.85pt + c.orange)
    for (j, p) in path.enumerate().rev() {
      circle(p, radius: if j == 0 { 0.082 } else { 0.055 }, fill: if j == 0 { c.ink } else { c.orange }, stroke: none)
    }
  }
  content((2.98, 2.48), anchor: "west", lab()[$(41, 40)$])
  content((1.08, -0.38), lab()[$(1, 0)$])
  content((8.15, 2.42), lab(fill: c.blue)[$y = x$])
  content((10.48, 1.26), anchor: "west", lab(fill: c.orange)[1回後])
  content((10.06, -0.38), lab()[初め])
})
// 図5.2　各軸10点の格子。右は積分の次元に対する総点数。
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for (ox, title, col) in ((0, [格子の100点], c.blue), (3.44, [無作為な100点], c.orange)) {
    rect((ox, 0), (ox + 2.49, 2.49), stroke: 0.6pt + c.sub)
    content((ox + 1.245, 2.92), lab(fill: col, title))
    for (k, p) in pts51.slice(0, 100).enumerate() {
      let (x, y) = if ox == 0 { ((calc.rem(k, 10) + 0.5) / 10, (calc.floor(k / 10) + 0.5) / 10) } else { p }
      circle((ox + 2.49 * x, 2.49 * y), radius: 0.035, stroke: none, fill: col)
    }
  }
  let x(d) = 7.72 + 0.15 * d
  let y(p) = 0.083 * p
  content((10.05, 2.92), lab()[格子の総点数])
  for i in (0, 10, 20, 30) {
    line((x(0), y(i)), (x(30), y(i)), stroke: 0.55pt + c.line)
    content((x(0) - 0.13, y(i)), anchor: "east", lab(size: 8pt)[$10^(#i)$])
    if i > 0 { content((x(i), -0.29), lab(size: 8pt)[#i]) }
  }
  line((x(0), 0), (x(0), y(30)), stroke: 0.65pt + c.sub)
  line((x(1), y(1)), (x(30), y(30)), stroke: 1pt + c.blue)
  for i in (1, 2, 10, 20, 30) { circle((x(i), y(i)), radius: 0.06, fill: c.blue, stroke: none) }
  content((x(30) + 0.38, -0.29), anchor: "west", lab(size: 8pt)[次元])
})
