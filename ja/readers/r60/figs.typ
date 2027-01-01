// 読み物 第60巻の図（CeTZ）
// 曲線はすべて式から描く。式と、図に書いた数は checks/check_r60.py で確かめる。
// 色の意味は章をまたいで変えない：電子＝青、イオン・ガス＝赤、電場と電波＝橙、磁場と磁力線＝緑。
// 力・パルスのかたまりなど、ほかのものは紫か黒（本編 第60巻の第5節では磁力線を青・灰で描くが、読み物では緑のままにする）。
// 章のファイルからは、使う図の名前だけを import する（companion.typ の部品を上書きしないように）。

#import "@preview/cetz:0.5.3"
#import "/template/common/physics.typ": c
#import "/template/common/figs.typ": arr, curve, lab, xy-axes, fplot

// ── 見取り図（はじめに 図0.1、おわりに 図0.2）─────────────────
// route: true のとき、この巻でたどった道を、章の番号つきの太い線で重ねる
#let map-draw(route: false) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let hh = if route { 0.34 } else { 0.42 }
  let node(p, w, body, col, fc) = {
    rect((p.at(0) - w, p.at(1) - hh), (p.at(0) + w, p.at(1) + hh), radius: 0.12, fill: fc, stroke: (paint: col, thickness: 1pt))
    content(p, text(size: 9pt, weight: "bold", fill: col, body))
  }
  let st = (paint: c.sub, thickness: 0.8pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  // 列の位置：左の箱、まん中の5つ（半分の幅 wm）、右の4つ（半分の幅 wr）
  let (xl, xm, xr) = (0, 4.85, 11.35)
  let (wm, wr) = (1.75, 1.75)
  // 行の高さ：長さ、時間、粒子、流体、分布
  let (y1, y2, y3, y4, y5) = if route { (3.0, 1.8, 0.6, -0.6, -1.8) } else { (3.7, 2.35, 0.75, -0.75, -2.25) }
  let yl = 0.6
  if route {
    let rt = (paint: c.purple.transparentize(45%), thickness: 5pt, cap: "round")
    line((xl + 0.85, 1.6), (xm - wm, y1), stroke: rt)
    line((xl + 0.85, 1.1), (xm - wm, y2), stroke: rt)
    line((xm + wm, y2), (xr - wr, y2), stroke: rt)
    line((xm + wm, y3), (xr - wr, y3), stroke: rt)
    line((xm + wm, y4), (xr - wr, y4), stroke: rt)
    line((xm + wm, y5), (xr - wr, y5), stroke: rt)
    line((xm, y5 + hh), (xm, y4 - hh), stroke: rt)
  }
  // 左の箱
  rect((xl - 0.8, y5 - hh), (xl + 0.8, y1 + hh), radius: 0.12, fill: c.gray-l, stroke: (paint: c.ink, thickness: 1pt))
  content((xl, 0.72), text(size: 9pt, weight: "bold", fill: c.ink, align(center)[電子と\ イオンに\ 分かれた\ 気体]))
  // まん中の5つ
  node((xm, y1), wm, [長さの目盛り $lambda_upright(D)$], c.blue, c.blue-l)
  node((xm, y2), wm, [時間の目盛り $omega_upright(p)$], c.blue, c.blue-l)
  node((xm, y3), wm, [1つの粒子で見る], c.red, c.red-l)
  node((xm, y4), wm, [1つの流体で見る], c.red, c.red-l)
  node((xm, y5), wm, [速さの分布で見る], c.red, c.red-l)
  // 右の4つ
  node((xr, y2), wr, [電波を通す・はね返す], c.purple, c.purple-l)
  node((xr, y3), wr, [磁場でつかまえる], c.purple, c.purple-l)
  node((xr, y4), wr, [磁力線を伝わる波], c.purple, c.purple-l)
  node((xr, y5), wr, [衝突なしで弱まる波], c.purple, c.purple-l)
  // 左から
  line((xl + 0.85, 1.6), (xm - wm - 0.05, y1 - 0.02), stroke: st, mark: mk)
  line((xl + 0.85, 1.1), (xm - wm - 0.05, y2 - 0.02), stroke: st, mark: mk)
  for y in (y3, y4, y5) { line((xl + 0.85, y), (xm - wm - 0.05, y), stroke: st, mark: mk) }
  content((1.84, y1 - 0.22), anchor: "south", lab(size: 8.5pt)[電子が集まる])
  content(if route { (1.55, y2 - 0.63) } else { (2.2, y2 - 0.65) }, anchor: "north-west", lab(size: 8.5pt)[もどされる])
  content((1.95, y4 + 0.1), anchor: "south", lab(size: 8.5pt)[3つの])
  content((1.95, y4 - 0.1), anchor: "north", lab(size: 8.5pt)[見方])
  // 2つの目盛りのあいだ
  line((xm, y1 - hh - 0.03), (xm, y2 + hh + 0.03), stroke: st, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.5))
  content((xm + 0.18, (y1 + y2) / 2), anchor: "west", lab(size: 8.5pt)[かけると、電子の熱の速さ])
  // 見方どうし
  line((xm, y3 - hh), (xm, y4 + hh + 0.03), stroke: st, mark: mk)
  content((xm + 0.18, (y3 + y4) / 2), anchor: "west", lab(size: 8.5pt)[場所ごとに平均する])
  line((xm, y5 + hh), (xm, y4 - hh - 0.03), stroke: st, mark: mk)
  content((xm + 0.18, (y4 + y5) / 2), anchor: "west", lab(size: 8.5pt)[速度で平均する])
  // 右へ
  let right(y, body) = {
    line((xm + wm, y), (xr - wr - 0.05, y), stroke: st, mark: mk)
    content(((xm + wm + xr - wr) / 2, y + 0.1), anchor: "south", lab(size: 8.5pt, body))
  }
  right(y2, [電子が追いつくか])
  right(y3, [回って引き返す])
  right(y4, [はりつく磁力線])
  right(y5, [波と同じ速さの電子])
  if route {
    let tag(p, n) = {
      circle(p, radius: 0.2, fill: c.purple, stroke: none)
      content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
    }
    tag((2.35, y2 + 0.02), 1)
    tag((8.1, y2 - 0.3), 2)
    tag((8.1, y3 - 0.3), 3)
    tag((8.1, y4 - 0.3), 4)
    tag((xm - 0.35, (y4 + y5) / 2), 5)
    tag((8.1, y5 - 0.3), 6)
  }
})
#let figmap = map-draw(route: false)
#let figmap2 = map-draw(route: true)

// ── 第1章 ─────────────────────────────────────────────
// 決まった並びの「でたらめな」数（0〜1）。毎回同じ図になるように、自分で作る
#let rnd(k) = { let s = calc.sin(k * 12.9898 + 4.137) * 43758.5453; s - calc.floor(s) }

// 図1.1：正の玉と、まわりに集まった電子。点の密度は 1 + A e^(−x)/x（x = r/λ_D、A = 3。見えるように濃くした）に比例。
// 候補の点を平面にむらなく並べ（黄金比の仲間の数の、くり返しの足し算）、密度に比例した確率で残す
#let F11(x) = 1 + 3 * calc.exp(-x) / x
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let lam = 1.15
  let (W, H) = (4.4, 1.95)
  rect((-W, -H), (W, H), fill: c.red-l, stroke: (paint: c.line, thickness: 0.6pt))
  let top = F11(0.34 / lam)
  for k in range(1, 2600) {
    let (u, v) = (k * 0.7548776662, k * 0.5698402910)
    let x = -W + 0.07 + (2 * W - 0.14) * (u - calc.floor(u)) + 0.22 * (rnd(k + 5000) - 0.5)
    let y = -H + 0.07 + (2 * H - 0.14) * (v - calc.floor(v)) + 0.22 * (rnd(k + 9000) - 0.5)
    let r = calc.sqrt(x * x + y * y)
    if r > 0.34 and calc.abs(x) < W - 0.06 and calc.abs(y) < H - 0.06 and rnd(k) < F11(r / lam) / top {
      circle((x, y), radius: 0.035, fill: c.blue, stroke: none)
    }
  }
  circle((0, 0), radius: lam, fill: none, stroke: (paint: c.ink, thickness: 1pt, dash: "dashed"))
  circle((0, 0), radius: 0.24, fill: c.red, stroke: none)
  content((0, 0), text(size: 9pt, weight: "bold", fill: white)[$+$])
  line((lam * 0.7071, lam * 0.7071), (4.75, 1.45), stroke: (paint: c.ink, thickness: 0.6pt))
  content((4.8, 1.45), anchor: "west", lab[半径 $lambda_upright(D)$ の円])
  content((4.8, 0.3), anchor: "west", lab(fill: c.blue)[青：電子])
  content((4.8, -0.7), anchor: "west", lab(fill: c.red, w: 2.4cm, al: left)[うすい赤：\ 動かないイオン])
})

// 図1.2：静電ポテンシャル。真空 1/x（灰の破線）と、雲のあるとき e^(−x)/x（青）。x = r/λ_D、λ_D = 2.2 mm
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (2.0, 0.8)
  xy-axes(x1: 4.0, y1: 3.4, sx: sx, sy: sy, xt: (), yt: (), xl: [玉からの距離 $r$], yl: [静電ポテンシャル])
  fplot(x => 1 / x, 0.294, 4.0, sx: sx, sy: sy, n: 160, stroke: (paint: c.sub, thickness: 1.1pt, dash: "dashed"))
  fplot(x => calc.exp(-x) / x, 0.2425, 4.0, sx: sx, sy: sy, n: 160, stroke: (paint: c.blue, thickness: 1.4pt))
  for (x, body, pct) in ((1, [2.2 mm（$lambda_upright(D)$）], [真空の37%]), (3, [6.6 mm（$3 lambda_upright(D)$）], [真空の5%])) {
    line((x * sx, 0), (x * sx, sy / x), stroke: (paint: c.ink, thickness: 0.6pt, dash: "dotted"))
    circle((x * sx, sy / x), radius: 0.055, fill: c.sub, stroke: none)
    circle((x * sx, calc.exp(-x) / x * sy), radius: 0.055, fill: c.blue, stroke: none)
    content((x * sx, -0.14), anchor: "north", lab(size: 8.5pt, body))
    content((x * sx, -0.54), anchor: "north", lab(size: 8.5pt, fill: c.blue, pct))
  }
  line((4.2, 2.75), (5.0, 2.75), stroke: (paint: c.sub, thickness: 1.1pt, dash: "dashed"))
  content((5.1, 2.75), anchor: "west", lab(fill: c.sub)[真空のとき])
  line((4.2, 2.2), (5.0, 2.2), stroke: (paint: c.blue, thickness: 1.4pt))
  content((5.1, 2.2), anchor: "west", lab(fill: c.blue)[電子の雲があるとき])
})

// 図1.3：電子だけを右へ ξ ずらした板（本編 図2.1 と同じ形）
#let fig13 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let H = 2.0
  let L = 5.2
  let dd = 0.55
  rect((0, 0), (dd, H), fill: c.red-l, stroke: none)
  rect((L, 0), (L + dd, H), fill: c.blue-l, stroke: none)
  rect((0, 0), (L, H), stroke: (paint: c.red, thickness: 0.9pt), fill: none)
  rect((dd, 0.06), (L + dd, H - 0.06), stroke: (paint: c.blue, thickness: 0.9pt, dash: "dashed"), fill: none)
  for j in range(5) {
    let y = 0.25 + 0.375 * j
    content((dd / 2, y), text(size: 10pt, fill: c.red)[$+$])
    content((L + dd / 2, y), text(size: 10pt, fill: c.blue)[$-$])
  }
  line((1.5, 1.3), (4.4, 1.3), stroke: (paint: c.orange, thickness: 1.4pt), mark: (end: "stealth", fill: c.orange, scale: 0.55))
  content((2.95, 1.45), anchor: "south", lab(fill: c.orange)[電場])
  line((3.9, 0.9), (2.2, 0.9), stroke: (paint: c.blue, thickness: 1.4pt), mark: (end: "stealth", fill: c.blue, scale: 0.55))
  content((3.05, 0.72), anchor: "north", lab(fill: c.blue)[電子が受ける力])
  for x in (0, L) {
    line((x, -0.25), (x + dd, -0.25), stroke: (paint: c.ink, thickness: 0.7pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.3))
    content((x + dd / 2, -0.33), anchor: "north", lab[$xi$])
  }
  content((-0.15, H / 2), anchor: "east", lab(fill: c.red)[イオンだけの層])
  content((L + dd + 0.15, H / 2), anchor: "west", lab(fill: c.blue)[電子のあまった層])
})

// ── 第2章 ─────────────────────────────────────────────
// 図2.1：磁場をつくるはたらき。変わる電場の分を 1 とすると、電子の電流の分は逆向きに (f_p/f)²、差し引きは 1 − (f_p/f)²
// f = 18、9、4.5 MHz（f_p = 9 MHz）で、1/4・1・4、差し引き 3/4・0・−3。
#let R21(f) = calc.pow(9 / f, 2)
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let u = 0.62  // はたらき 1 を 0.62 cm で描く
  let cw = 4.3
  line((-1.6, 0), (2 * cw + 1.6, 0), stroke: (paint: c.sub, thickness: 0.6pt))
  for (i, f, head, r, net, res) in ((0, 18, [18 MHz], [$1 \/ 4$], [$3 \/ 4$], [進める]), (1, 9, [9 MHz], [1], [0], [分かれ目]), (2, 4.5, [4.5 MHz], [4], [3], [進めない])) {
    let x = i * cw
    content((x, 1.25), anchor: "south", text(size: 9.5pt, weight: "bold")[#head])
    let R = R21(f)
    line((x - 0.8, 0), (x - 0.8, u), stroke: (paint: c.orange, thickness: 3pt), mark: (end: "stealth", fill: c.orange, scale: 0.5))
    content((x - 1.02, u / 2), anchor: "east", lab(fill: c.orange)[1])
    line((x, 0), (x, -R * u), stroke: (paint: c.blue, thickness: 3pt), mark: if R > 0.6 { (end: "stealth", fill: c.blue, scale: 0.5) } else { none })
    content((x + 0.24, -calc.max(R * u / 2, 0.24)), anchor: "west", lab(fill: c.blue, r))
    let s = 1 - R
    if calc.abs(s) > 0.01 {
      line((x + 0.8, 0), (x + 0.8, s * u), stroke: (paint: c.ink, thickness: 3pt), mark: (end: "stealth", fill: c.ink, scale: 0.5))
    } else {
      circle((x + 0.8, 0), radius: 0.08, fill: c.ink, stroke: none)
    }
    content((x + 1.04, if s < -0.01 { s * u / 2 } else { 0.24 }), anchor: "west", lab(net))
    content((x, -2.75), anchor: "north", text(size: 9pt, weight: "bold", fill: c.ink)[#res])
  }
  // 凡例
  for (x, col, body) in ((-1.4, c.orange, [変わる電場の分]), (2.5, c.blue, [電子の電流の分]), (6.4, c.ink, [差し引き])) {
    line((x, 2.15), (x + 0.45, 2.15), stroke: (paint: col, thickness: 3pt))
    content((x + 0.58, 2.15), anchor: "west", lab(fill: col, body))
  }
})

// 図2.2：電離層と電波（本編 図3.2 をもとに、短波＝橙の実線、人工衛星の電波＝紫の破線）
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  rect((0, 2.1), (11.0, 3.0), fill: c.blue-l, stroke: none)
  content((0.2, 2.72), anchor: "west", lab(fill: c.blue)[電離層（いちばん濃いところで $f_upright(p)$ は約 9 MHz）])
  line((0, 0), (11.0, 0), stroke: (paint: c.ink, thickness: 1.2pt))
  content((0.2, -0.12), anchor: "north-west", lab[地面])
  line((0.7, 0), (2.5, 2.3), (4.3, 0), stroke: (paint: c.orange, thickness: 1.4pt))
  line((4.3, 0), (6.1, 2.3), (7.9, 0), stroke: (paint: c.orange, thickness: 1.4pt), mark: (end: "stealth", fill: c.orange, scale: 0.55))
  content((2.5, 0.95), lab(fill: c.orange)[短波])
  line((9.7, 3.75), (8.9, 0.05), stroke: (paint: c.purple, thickness: 1.4pt, dash: "dashed"), mark: (end: "stealth", fill: c.purple, scale: 0.55))
  rect((9.55, 3.75), (9.95, 4.0), fill: c.purple, stroke: none)
  line((9.2, 3.875), (10.3, 3.875), stroke: (paint: c.purple, thickness: 2pt))
  content((10.45, 3.85), anchor: "west", lab(fill: c.purple)[人工衛星])
  content((9.5, 1.3), anchor: "west", lab(fill: c.purple)[ずっと高い\ 振動数])
})

// 図2.3：18 MHz（ω = 2ω_p）のパルス。長さは c/ω_p、時間は 1/ω_p を単位にする。k = √3、山の速さ 2/√3、かたまりの速さ √3/2
#let fig23 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.4
  let k = calc.sqrt(3)
  let vp = 2 / k
  let vg = k / 2
  let x0 = 5.0
  let T = 7.0
  let dy = 1.55
  let amp = 0.55
  let P(t, x) = calc.exp(-calc.pow((x - x0 - vg * t) / 3.4, 2)) * calc.cos(k * (x - x0) - 2 * t)
  for (i, name) in ((0, [はじめ]), (1, [少しあと]), (2, [もっとあと])) {
    let t = i * T
    let y = -i * dy
    line((0, y), (28 * sx, y), stroke: (paint: c.line, thickness: 0.5pt))
    curve(x => (x * sx, y + amp * P(t, x)), 0, 28, n: 420, stroke: (paint: c.orange, thickness: 1.1pt))
    content((-0.15, y), anchor: "east", lab(name))
    let xc = x0 + vp * t
    circle((xc * sx, y + amp * P(t, xc)), radius: 0.075, fill: c.ink, stroke: none)
  }
  let yb = -2 * dy - 0.75
  let yt = 0.85
  // 3本の線（時刻が下へ進む）：かたまりのまん中、光、山
  let ln(v, col, d, w) = {
    let g(y) = (x0 + v * T * (-y / dy)) * sx
    line((g(0.75), 0.75), (g(yb), yb), stroke: (paint: col, thickness: w, dash: d))
    g(yb)
  }
  line(((x0 - vg * T * 0.0) * sx, 0), ((x0 + vg * T * (-yb / dy)) * sx, yb), stroke: (paint: c.purple, thickness: 1.2pt))
  line((x0 * sx, 0), ((x0 + T * (-yb / dy)) * sx, yb), stroke: (paint: c.sub, thickness: 1.0pt, dash: "dashed"))
  line((x0 * sx, 0), ((x0 + vp * T * (-yb / dy)) * sx, yb), stroke: (paint: c.ink, thickness: 0.9pt, dash: "dotted"))
  let xe(v) = (x0 + v * T * (-yb / dy)) * sx
  content((xe(vg) - 0.05, yb - 0.08), anchor: "north-east", lab(fill: c.purple)[かたまり 0.87倍])
  content((xe(1), yb - 0.08), anchor: "north", lab(fill: c.sub)[光])
  content((xe(vp) + 0.05, yb - 0.08), anchor: "north-west", lab[山 1.15倍])
})

// ── 第3章 ─────────────────────────────────────────────
// 図3.2：E（上向き）と B（手前向き）の中で、静止から動き出すイオン（赤）と電子（青）。本編 図4.1 と同じ式
// イオン x = v(t − sin t)、y = v(1 − cos t)。電子は角振動数を 4 倍にして描いた（本当は約1800倍）
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.42
  let tm = 3 * 2 * calc.pi
  line((-0.4, 0), (tm * s + 0.5, 0), stroke: (paint: c.line, thickness: 0.6pt))
  curve(t => ((t - calc.sin(t)) * s, (1 - calc.cos(t)) * s), 0, tm, n: 260, stroke: (paint: c.red, thickness: 1.4pt))
  curve(t => ((t - calc.sin(4 * t) / 4) * s, -(1 - calc.cos(4 * t)) / 4 * s), 0, tm, n: 480, stroke: (paint: c.blue, thickness: 1.2pt))
  circle((0, 0), radius: 0.07, fill: c.ink, stroke: none)
  // 場
  arr((-1.3, 0.2), (-1.3, 1.2), color: c.orange, w: 1.4pt)
  content((-1.45, 0.75), anchor: "east", lab(fill: c.orange)[電場])
  circle((-1.3, -0.35), radius: 0.15, stroke: (paint: c.green, thickness: 1pt))
  circle((-1.3, -0.35), radius: 0.04, fill: c.green, stroke: none)
  content((-1.55, -0.35), anchor: "east", lab(fill: c.green)[磁場（手前向き）])
  content((1.5 * 2 * calc.pi * s, 1.1), anchor: "south", lab(fill: c.red)[イオン])
  content((1.5 * 2 * calc.pi * s, -0.33), anchor: "north", lab(fill: c.blue)[電子])
  arr((tm * s + 0.75, 0.3), (tm * s + 2.0, 0.3), color: c.ink, w: 1.6pt)
  content((tm * s + 1.4, 0.42), anchor: "south", lab[流れる向き])
})

// 図3.3：磁気ミラー。B(x) = B0 (1 + 3 (x/L)²)。両端 x = ±L で 4 倍。45° の粒子は B = 2 B0（x = L/√3）で引き返す。
// 磁力線 y = k/√(B/B0)。下はエネルギーの分け前：B = 1、1.5、2 倍で、回る分 4・6・8 keV、前へ進む分 4・2・0 keV
#let B32(u) = 1 + 3 * u * u
#let fig33 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let L = 5.0
  for k in (0.42, 0.84, 1.26) {
    for sg in (1, -1) {
      curve(x => (x, sg * k / calc.sqrt(B32(x / L))), -L, L, n: 80, stroke: (paint: c.green, thickness: 0.9pt))
    }
  }
  line((-L, 0), (L, 0), stroke: (paint: c.green, thickness: 0.9pt))
  for xc in (-L, L) {
    for sg in (1, -1) { rect((xc - 0.17, sg * 0.95), (xc + 0.17, sg * 1.3), fill: c.sub, stroke: none) }
  }
  content((L + 0.3, 1.12), anchor: "west", lab(fill: c.sub)[コイル])
  // 粒子の道すじ（模式。円の半径は 1/√B に比例。引き返す点 ±L/√3 のあいだ）。前へ進む速さの割合 √(1 − B/2B0) に応じて、端ほど巻きがつまる
  let xt = L / calc.sqrt(3)
  curve(s => { let x = xt * calc.sin(s); (x, 0.26 / calc.sqrt(B32(x / L)) * calc.sin(22 * s)) }, -calc.pi / 2, calc.pi / 2, n: 700, stroke: (paint: c.red, thickness: 1pt))
  // 3つの場所
  let ys = -2.0
  for (b, wp, wl) in ((1, 4, 4), (1.5, 6, 2), (2, 8, 0)) {
    let x = L * calc.sqrt((b - 1) / 3)
    line((x, -0.1), (x, -1.35), stroke: (paint: c.ink, thickness: 0.6pt, dash: "dotted"))
  }
  let hs = 0.2   // 1 keV を 0.2 cm
  let y0 = -3.65
  for (b, px, wp, wl, name) in ((1, 0, 4, 4, [中央（1倍）]), (1.5, L * calc.sqrt(0.5 / 3), 6, 2, [1.5倍]), (2, xt, 8, 0, [2倍])) {
    // 棒は、磁力線の図の点線の下に置く。1.5倍と2倍は近いので、少し右へずらして線でつなぐ
    let bx = if b == 1 { -0.6 } else if b == 1.5 { 2.2 } else { 5.0 }
    line((px, -1.35), (bx, y0 + 8 * hs + 0.12), stroke: (paint: c.ink, thickness: 0.6pt, dash: "dotted"))
    rect((bx - 0.38, y0), (bx + 0.38, y0 + wp * hs), fill: c.red.lighten(35%), stroke: (paint: c.red, thickness: 0.8pt))
    content((bx, y0 + wp * hs / 2), text(size: 9pt, fill: white, weight: "bold")[#wp])
    if wl > 0 {
      rect((bx - 0.38, y0 + wp * hs), (bx + 0.38, y0 + 8 * hs), fill: white, stroke: (paint: c.red, thickness: 0.8pt))
      content((bx, y0 + (wp + wl / 2) * hs), text(size: 9pt, fill: c.red, weight: "bold")[#wl])
    }
    content((bx, y0 - 0.1), anchor: "north", lab(name))
  }
  content((-0.6 - 0.55, y0 + 2 * hs), anchor: "east", lab(fill: c.red)[回る分（keV）])
  content((-0.6 - 0.55, y0 + 6 * hs), anchor: "east", lab(fill: c.red)[前へ進む分（keV）])
  content((5.0 + 0.5, y0 + 4 * hs), anchor: "west", lab[ここで\ 引き返す])
})

// 図3.4：逃げる向き（ロスコーン）。両端の磁場が4倍なら、sin θ < 1/2、θ < 30°
#let fig34 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.75
  let a = 30deg
  line((-3.0, 0), (3.0, 0), stroke: (paint: c.green, thickness: 1.4pt), mark: (end: "stealth", fill: c.green, scale: 0.6))
  content((3.1, 0), anchor: "west", lab(fill: c.green)[磁力線の向き])
  circle((0, 0), radius: R, stroke: (paint: c.line, thickness: 0.8pt))
  for d in (0deg, 180deg) {
    let pts = range(25).map(i => { let t = d - a + 2 * a * i / 24; (R * calc.cos(t), R * calc.sin(t)) })
    line((0, 0), ..pts, close: true, fill: c.red.transparentize(80%), stroke: (paint: c.red, thickness: 0.9pt))
  }
  arc((1.05, 0), start: 0deg, stop: 30deg, radius: 1.05, stroke: (paint: c.ink, thickness: 0.7pt))
  content((1.38 * calc.cos(14deg), 1.38 * calc.sin(14deg)), lab(size: 8pt)[30°])
  // 45° の粒子（引き返す）と 15° の粒子（逃げる）
  arr((0, 0), (R * calc.cos(45deg) * 1.18, R * calc.sin(45deg) * 1.18), color: c.red, w: 1.5pt)
  content((R * calc.cos(45deg) * 1.18 + 0.1, R * calc.sin(45deg) * 1.18 + 0.05), anchor: "west", lab[45° の粒子：引き返す])
  arr((0, 0), (R * calc.cos(-15deg) * 1.18, R * calc.sin(-15deg) * 1.18), color: c.red, w: 1.5pt)
  content((R * calc.cos(-15deg) * 1.18 + 0.12, R * calc.sin(-15deg) * 1.18 - 0.08), anchor: "west", lab[15° の粒子：逃げる])
  circle((0, 0), radius: 0.09, fill: c.red, stroke: none)
  content((-1.05, 0.22), lab(fill: c.red)[逃げる])
  content((0, 1.2), anchor: "center", lab[引き返す])
  content((0, -1.2), anchor: "center", lab[引き返す])
})

// ── 第4章 ─────────────────────────────────────────────
// 図4.1：はりついた磁力線。流れ v(y) = sin(πy/H)（まん中ほど速い）で、縦の磁力線が x = x0 + v(y) t と曲がる。3つの時刻
#let V41(y, H) = calc.sin(calc.pi * y / H)
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let H = 2.2
  for (i, t, name) in ((0, 0, [はじめ]), (1, 0.45, [少しあと]), (2, 0.9, [もっとあと])) {
    let ox = i * 4.3
    rect((ox, 0), (ox + 3.6, H), fill: c.red-l, stroke: (paint: c.line, thickness: 0.6pt))
    for x0 in (0.45, 1.15, 1.85, 2.55) {
      curve(y => (ox + x0 + V41(y, H) * t, y), 0, H, n: 50, stroke: (paint: c.green, thickness: 1.3pt))
      if x0 == 1.15 {
        for y in (0.35, 0.72, 1.1, 1.48, 1.85) { circle((ox + x0 + V41(y, H) * t, y), radius: 0.075, fill: c.ink, stroke: none) }
      }
    }
    content((ox + 1.8, -0.12), anchor: "north", lab(name))
  }
  // 流れの速さ（左に）
  for y in (0.35, 0.72, 1.1, 1.48, 1.85) {
    arr((-1.45, y), (-1.45 + 0.95 * V41(y, H), y), color: c.red, w: 1.2pt, s: 0.45)
  }
  content((-0.95, -0.12), anchor: "north", lab(fill: c.red)[流れの速さ])
})

// 図4.2：磁気圧と張力（本編 図5.1 をもとに。磁力線＝緑、力＝紫）
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let mk = (end: "stealth", fill: c.green, scale: 0.4)
  for x in (0, 0.25, 0.53, 0.88, 1.35, 1.95, 2.7) {
    line((x, 0), (x, 1.9), stroke: (paint: c.green, thickness: 1.1pt), mark: mk)
  }
  arr((0.62, 0.95), (2.35, 0.95), color: c.purple, w: 2pt, s: 0.7)
  content((1.35, -0.12), anchor: "north", lab[磁気圧：混んだほうから押す])
  let x0 = 5.6
  for dy in (0, 0.4, 0.8) {
    curve(x => (x0 + x, 0.15 + dy + 0.7 * calc.sin(calc.pi * x / 3.4)), 0, 3.4, n: 50, stroke: (paint: c.green, thickness: 1.1pt), mark: mk)
  }
  arr((x0 + 1.7, 1.95), (x0 + 1.7, 0.98), color: c.purple, w: 2pt, s: 0.7)
  content((x0 + 1.7, -0.12), anchor: "north", lab[張力：まっすぐにもどそうと引く])
})

// 図4.3：アルヴェン波。ずれ ξ = A sin kz、速度 v = −Aω cos kz（右へ進む波の、ある時刻）。本編 図5.2 と同じ式
#let fig43 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let A = 0.32
  let k = 2 * calc.pi / 4.4
  for y0 in (0.0, 0.95, 1.9) {
    curve(z => (z, y0 + A * calc.sin(k * z)), 0, 8.8, n: 130, stroke: (paint: c.green, thickness: 1.3pt))
  }
  for j in range(9) {
    let z = 1.1 * j
    let v = -0.55 * calc.cos(k * z)
    let y = 0.95 + A * calc.sin(k * z)
    if calc.abs(v) > 0.05 { arr((z, y), (z, y + v), color: c.red, w: 1.3pt, s: 0.5) }
    circle((z, y), radius: 0.07, fill: c.red, stroke: none)
  }
  arr((3.2, -0.75), (5.4, -0.75), color: c.ink, w: 1.6pt)
  content((5.5, -0.75), anchor: "west", lab[波の伝わる向き（磁力線にそって）])
  content((8.95, 1.9), anchor: "west", lab(fill: c.green)[磁力線])
  content((8.95, 0.95), anchor: "west", lab(fill: c.red)[ガスの速度])
})

// ── 第5章 ─────────────────────────────────────────────
// 図5.2：走者の集まり。はじめ x ∈ [−5, 5] m、v ∈ [1, 3] m/s。10 s 後は x → x + 10 v。面積は 10 × 2 = 20 のまま
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.235, 0.85)
  let st = (paint: c.sub, thickness: 0.6pt)
  line((-7 * sx, 0), (38.5 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((38.5 * sx + 0.08, 0), anchor: "west", lab(size: 8.5pt, fill: c.sub)[位置（m）])
  line((-7 * sx, 0), (-7 * sx, 3.7 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((-7 * sx, 3.7 * sy + 0.06), anchor: "south", lab(size: 8.5pt, fill: c.sub)[速さ（m/s）])
  for x in (0, 10, 20, 30) {
    line((x * sx, -0.06), (x * sx, 0.06), stroke: st)
    content((x * sx, -0.14), anchor: "north", lab(size: 8.5pt, fill: c.sub)[#x])
  }
  for v in (1, 2, 3) {
    line((-7 * sx - 0.06, v * sy), (-7 * sx + 0.06, v * sy), stroke: st)
    content((-7 * sx - 0.12, v * sy), anchor: "east", lab(size: 8.5pt, fill: c.sub)[#v])
  }
  rect((-5 * sx, 1 * sy), (5 * sx, 3 * sy), fill: c.blue-l, stroke: (paint: c.blue, thickness: 1.1pt))
  line((5 * sx, 1 * sy), (15 * sx, 1 * sy), (35 * sx, 3 * sy), (25 * sx, 3 * sy), close: true, fill: c.purple-l, stroke: (paint: c.purple, thickness: 1.1pt))
  for v in (1, 2, 3) {
    line((0, v * sy), (10 * v * sx, v * sy), stroke: (paint: c.ink, thickness: 0.7pt, dash: "dotted"))
    circle((0, v * sy), radius: 0.075, fill: c.ink, stroke: none)
    circle((10 * v * sx, v * sy), radius: 0.075, fill: c.ink, stroke: none)
  }
  content((0, 3 * sy + 0.12), anchor: "south", lab(fill: c.blue)[はじめ（面積 20）])
  content((30 * sx, 3 * sy + 0.12), anchor: "south", lab(fill: c.purple)[10秒後（面積 20）])
})

// ── 第6章 ─────────────────────────────────────────────
// 図6.1：波と並んで走りながら見た電子。坂は U = −cos(2πx/λ)（電子のポテンシャルエネルギー）。谷に2つの電子
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let lam = 5.6
  let U(x) = -0.75 * calc.cos(2 * calc.pi * x / lam)
  curve(x => (x, U(x)), -lam * 0.62, lam * 1.62, n: 200, stroke: (paint: c.orange, thickness: 1.5pt))
  // 電子の行き帰り。dir = −1：後ろ（左）へ動いて坂を上り、もどってくる
  let up(xc, dir) = {
    let xe = xc + dir * lam * 0.33
    let g(x) = (x, U(x) + 0.24)
    let path(a, b, dy) = range(31).map(i => { let x = a + (b - a) * i / 30; (x, U(x) + dy) })
    line(..path(xc + dir * 0.25, xe, 0.2), stroke: (paint: c.blue, thickness: 1.2pt, dash: "dashed"))
    let q = path(xc + dir * 0.25, xe, 0.62)
    arc(q.last(), start: if dir < 0 { 90deg } else { 90deg }, stop: if dir < 0 { 270deg } else { -90deg }, radius: 0.21, stroke: (paint: c.blue, thickness: 1.2pt))
    line(..q.rev(), stroke: (paint: c.blue, thickness: 1.6pt), mark: (end: "stealth", fill: c.blue, scale: 0.6))
    circle((xc, U(xc) + 0.16), radius: 0.13, fill: c.blue, stroke: none)
  }
  up(0, -1)
  up(lam, 1)
  content((0.25, 0.42), anchor: "south", box(fill: white, inset: 1pt, lab(size: 9pt)[はじめ 9]))
  content((0.25, 0.0), anchor: "south", box(fill: white, inset: 1pt, lab(size: 9pt)[のち 11]))
  content((lam - 0.25, 0.42), anchor: "south", box(fill: white, inset: 1pt, lab(size: 9pt)[はじめ 11]))
  content((lam - 0.25, 0.0), anchor: "south", box(fill: white, inset: 1pt, lab(size: 9pt)[のち 9]))
  content((0, -1.0), anchor: "north", lab(fill: c.blue)[波（速さ 10）より遅い電子])
  content((lam, -1.0), anchor: "north", lab(fill: c.blue)[波より速い電子])
  arr((lam / 2 - 0.6, 1.2), (lam / 2 + 0.6, 1.2), color: c.ink, w: 1.4pt)
  content((lam / 2, 1.4), anchor: "south", lab[波と私たちが進む向き])
})

// 図6.2：マクスウェル分布 F0(v) = e^(−v²/2)/√(2π)（v は熱の速さの目安 v_t が単位）と、2つの波の速さ
// 波長が雲の厚さの 31 倍（kλ_D = 0.2）で 5.29、21 倍（kλ_D = 0.3）で 3.76。右は v = 3.4〜5.7 を縦に 300 倍
#let F62(v) = calc.exp(-v * v / 2) / calc.sqrt(2 * calc.pi)
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.62
  let sy = 5.4
  let (ua, ub) = (calc.sqrt(1.27) / 0.3, calc.sqrt(1.12) / 0.2)
  let st = (paint: c.sub, thickness: 0.6pt)
  line((-3.4 * sx, 0), (6.4 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((6.4 * sx - 0.05, -0.42), anchor: "north-east", lab(size: 8.5pt, fill: c.sub)[電子の速度])
  for v in (-2, 0, 2, 4, 6) {
    line((v * sx, -0.05), (v * sx, 0.05), stroke: st)
    content((v * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$#v$])
  }
  fplot(F62, -3.4, 6.1, sx: sx, sy: sy, n: 140, stroke: (paint: c.blue, thickness: 1.5pt))
  content((-0.75, 2.05), anchor: "east", lab(fill: c.blue)[電子の数])
  for u in (ua, ub) { line((u * sx, 0), (u * sx, 1.0), stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed")) }
  content(((ua + ub) / 2 * sx, 1.06), anchor: "south", lab(fill: c.orange)[2つの波の速さ])
  // 拡大する範囲
  rect((3.4 * sx, -0.03), (5.7 * sx, 0.12), stroke: (paint: c.ink, thickness: 0.6pt), fill: none)
  arr((4.35, 0.45), (5.25, 0.45), color: c.sub, w: 0.9pt)
  // 右：拡大図
  group({
    translate((5.9, 0))
    let tx = 2.1
    let X(v) = (v - 3.4) * tx
    let my = sy * 300
    line((0, 0), (X(5.75) + 0.15, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    let pts = range(101).map(i => { let v = 3.4 + 2.3 * i / 100; (X(v), F62(v) * my) })
    line((0, 0), ..pts, close: false, stroke: none)
    line(..pts, stroke: (paint: c.blue, thickness: 1.5pt))
    for v in (4, 5) {
      line((X(v), -0.05), (X(v), 0.05), stroke: st)
      content((X(v), -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$#v$])
    }
    line((X(ua), 0), (X(ua), 1.75), stroke: (paint: c.orange, thickness: 1.3pt, dash: "dashed"))
    line((X(ub), 0), (X(ub), 0.45), stroke: (paint: c.orange, thickness: 1.3pt, dash: "dashed"))
    content((X(ua) + 0.14, 1.78), anchor: "north-west", lab(fill: c.orange, w: 2.3cm, al: left)[短い波（21倍）\ すぐ弱まる])
    content((X(ub), 0.52), anchor: "south", lab(fill: c.orange, w: 2.3cm)[長い波（31倍）\ 長く残る])
    content((X(4.0) + 1.5, 2.3), anchor: "south", lab(size: 8.5pt, fill: c.sub)[すそを縦に300倍])
  })
})

// 図3.1　左は斜めから見たらせん。右は磁力線を正面から見た断面。
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  arr((-0.45, 0), (6.96, 0), color: c.green)
  let helix(t) = (0.24 * t + 0.47 * calc.cos(t), 0.72 * calc.sin(t))
  curve(helix, 0, 8 * calc.pi, n: 220, stroke: 1pt + c.red)
  circle(helix(6.5 * calc.pi), radius: 0.11, fill: c.red, stroke: none)
  content((3.06, 1.17), lab(fill: c.green)[磁力線に沿って進む陽子])
  for (x, r, col, name, size) in ((8.24, 0.92, c.red, [陽子], [4.6 mm]), (11.45, 0.92 * 0.11 / 4.6 * 20, c.blue, [電子], [0.11 mm])) {
    circle((x, 0), radius: r, stroke: 0.95pt + col)
    circle((x, 0), radius: 0.052, fill: c.green, stroke: none)
    line((x, 0), (x + r, 0), stroke: 0.8pt + col)
    circle((x + r, 0), radius: 0.082, fill: col, stroke: none)
    content((x, 1.29), lab(fill: col, name))
    content((x, -1.23), lab(fill: col, size))
  }
  content((11.45, 0.83), lab(size: 8pt)[20倍に拡大])
  content((3.06, -1.2), lab(fill: c.sub)[斜めから見た軌道（模式図）])
})
// 図5.1　全員が同じ位置から出る。各列の点1個が走者1人。
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for (ox, speeds, title, col) in ((0, (2, 2, 2), [全員が 2 m/s], c.blue), (6.92, (1, 2, 3), [1、2、3 m/s が同数], c.red)) {
    content((ox + 2.65, 1.46), lab(fill: col, title))
    arr((ox - 0.1, 0), (ox + 5.72, 0), color: c.sub, s: 0.4)
    for d in (0, 10, 20, 30) {
      let x = ox + 0.17 * d
      line((x, -0.06), (x, 0.06), stroke: 0.6pt + c.sub)
      content((x, -0.32), lab(size: 8pt)[#d])
    }
    for (j, v) in speeds.enumerate() {
      circle((ox + 0.17 * v * 10, 0.27 + if v == 2 and speeds.first() == 2 { 0.34 * j } else { 0 }), radius: 0.115, fill: col, stroke: none)
    }
    content((ox + 5.9, -0.32), lab(size: 8pt)[m])
  }
})
