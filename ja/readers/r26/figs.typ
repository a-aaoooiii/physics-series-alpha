// 読み物第26巻の図（CeTZ）
// 曲線も色も、すべて式から描く（図5.1 の等ポテンシャル線だけは、本編第9節の図と同じ点の列の上半分を写し、下半分は裏返して描く）。
// 式と、図に書いた数は checks/check_r26.py で確かめる。
// 色の意味（章をまたいで変えない）：赤＝高い温度・正の値、青＝低い温度・負の値と、縁の条件、橙＝初めの条件。
// 部品は、粗い順に紫（1番目）・緑（2番目に粗いもの）・灰（その次）。足した結果は、値と同じ赤。
// くり返し使う数：鉄の棒 30 cm（D = 2.0e-5 m²/s、τ1 = 456 s）、縁や棒の値は 100（℃ か V）、球の半径 10 cm、輪の半径 10 cm。
// 章のファイルからは、使う図の名前だけを import する（companion.typ の部品を上書きしないように）。

#import "@preview/cetz:0.5.3"
#import "/template/common/physics.typ": c, ee
#import "/template/common/figs.typ": arr, curve, lab, xy-axes, fplot

#let bl(body, col, bg: white, size: 8pt) = box(fill: bg, inset: 1.2pt, lab(size: size, fill: col, body))
// 部品の色（粗い順）
#let pc = (c.purple, c.green, c.sub)

// ── 値を色にする ────────────────────────────────────
// v は −1〜1。正は白から赤へ、負は白から青へ。steps 段に区切ると、段の境目が等温線になる
#let hot = (190, 52, 52)
#let cold = (36, 98, 172)
#let v-rgb(v, steps: none) = {
  let w = calc.min(1.0, calc.abs(v))
  if steps != none { w = calc.min(1.0, (calc.floor(w * steps - 1e-9) + 0.5) / steps) }
  let t = if v >= 0 { hot } else { cold }
  t.map(k => int(calc.round(255 + (k - 255) * w * 0.92)))
}
#let v-col(v) = { let k = v-rgb(v); rgb(k.at(0), k.at(1), k.at(2)) }
// 画素の並び（行は上から）を、文字のない色の絵にする
#let field(rows, nx, ny, w, h) = image(bytes(rows), format: (encoding: "rgb8", width: nx, height: ny), width: w, height: h, scaling: "smooth")
// 1周・1本の色の目盛り（gradient の stops）
#let stops(f, n: 48) = range(n + 1).map(i => (v-col(f(i / n)), i / n * 100%))

// ── 見取り図（はじめに図0.1、おわりに図0.2）─────────────────
// 左：問題（方程式と条件）→ まん中：境界の形ごとの部品 → 右：足し算の答え
#let map-draw(route: false) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let node(p, w, hh, body, col, fc) = {
    rect((p.at(0) - w, p.at(1) - hh), (p.at(0) + w, p.at(1) + hh), radius: 0.12, fill: fc, stroke: (paint: col, thickness: 1pt))
    content(p, box(align(center, { set par(leading: 0.42em, spacing: 0.42em, first-line-indent: 0em); body })))
  }
  let ttl(t, col) = text(size: 9.5pt, weight: "bold", fill: col, t)
  let sml(t) = text(size: 8pt, fill: c.sub, t)
  let L = (0, 0)
  let R = (10.9, 0)
  let mx = 5.5
  let mw = 2.05
  let ys = (1.89, 0.63, -0.63, -1.89)
  let st = (paint: c.sub, thickness: 0.8pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  let lx = 1.25   // 左の箱の半分の幅
  let rx = 1.05   // 右の箱の半分の幅
  if route {
    let rt = (paint: c.purple.transparentize(45%), thickness: 5pt, cap: "round")
    for y in ys {
      line((L.at(0) + lx, y * 0.16), (mx - mw, y), stroke: rt)
      line((mx + mw, y), (R.at(0) - rx, y * 0.16), stroke: rt)
    }
    line((R.at(0), -0.62), (R.at(0), -1.47), stroke: rt)
  }
  node(L, lx, 0.62, [#ttl([方程式と条件], c.ink)\ #sml[初めの値、縁の値]], c.ink, c.gray-l)
  node((mx, ys.at(0)), mw, 0.45, [#ttl([棒], c.red)\ #sml[$sin$ の形が、時間で縮む]], c.red, c.red-l)
  node((mx, ys.at(1)), mw, 0.45, [#ttl([長方形], c.blue)\ #sml[$sin$ の形が、奥へ弱まる]], c.blue, c.blue-l)
  node((mx, ys.at(2)), mw, 0.45, [#ttl([円], c.blue)\ #sml[$r^m cos m phi$]], c.blue, c.blue-l)
  node((mx, ys.at(3)), mw, 0.45, [#ttl([球], c.blue)\ #sml[$r^l P_l$ と $P_l \/ r^(l + 1)$]], c.blue, c.blue-l)
  node(R, rx, 0.62, [#ttl([中のようす], c.purple)\ #sml[部品の足し算]], c.purple, c.purple-l)
  node((R.at(0), -1.89), rx, 0.42, ttl([遠くの電場], c.purple), c.purple, c.purple-l)
  for y in ys {
    line((L.at(0) + lx + 0.06, y * 0.16), (mx - mw - 0.08, y), stroke: st, mark: mk)
    line((mx + mw + 0.06, y), (R.at(0) - rx - 0.08, y * 0.16), stroke: st, mark: mk)
  }
  line((R.at(0), -0.68), (R.at(0), -1.41), stroke: st, mark: mk)
  content((2.75, 2.0), anchor: "east", lab(size: 8.5pt)[形に合う部品に分ける])
  content((8.2, 2.0), anchor: "west", lab(size: 8.5pt)[割合を決めて足す])
  content((R.at(0) + 0.1, -1.04), anchor: "west", lab(size: 8.5pt)[離れる])
  if route {
    let tag(p, n) = {
      circle(p, radius: 0.2, fill: c.purple, stroke: none)
      content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
    }
    tag((-1.25, 0.62), 1)
    tag((mx - mw, ys.at(0) + 0.45), 2)
    tag((mx - mw, ys.at(1) + 0.45), 3)
    tag((mx - mw, ys.at(2) + 0.45), 3)
    tag((mx - mw, ys.at(3) + 0.45), 4)
    tag((R.at(0) - rx, -1.47), 5)
  }
})
#let figmap = map-draw(route: false)
#let figmap2 = map-draw(route: true)

// ── 第1章 ─────────────────────────────────────────────
// 図1.2：同じ sin x の山（高さ1、v = D = 1）を3つの式に入れる。高さは cos t／e^{−t}／e^{−y} と e^{y}
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let H = 1.15
  let panel(ox, x1, xl, name, fs, y0) = group({
    translate((ox, 0))
    let sx = 2.9 / x1
    let st = (paint: c.sub, thickness: 0.5pt)
    line((-0.1, 0), (3.2, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((0, y0 * H - 0.12), (0, 1.75 * H), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((3.26, 0), anchor: "west", lab(size: 8pt, fill: c.sub, xl))
    content((0, 1.79 * H), anchor: "south", lab(size: 8pt, fill: c.sub)[高さ])
    line((-0.06, H), (0.06, H), stroke: st)
    content((-0.12, H), anchor: "east", lab(size: 8pt, fill: c.sub)[$1$])
    for (f, t1, d) in fs {
      fplot(f, 0, t1, sx: sx, sy: H, n: 80, stroke: (paint: c.purple, thickness: 1.3pt, dash: d))
    }
    circle((0, H), radius: 0.06, fill: c.purple, stroke: none)
    content((1.45, -1.22 * H), anchor: "north", lab(size: 8.5pt, name))
  })
  panel(0, 7.5, [$t$], [波：ゆれる], ((t => calc.cos(t), 7.3, "solid"),), -1.05)
  panel(4.5, 4, [$t$], [温度：縮む], ((t => calc.exp(-t), 3.9, "solid"),), -0.1)
  panel(9.0, 2, [$y$], [ポテンシャル：弱まるか、強まる], ((t => calc.exp(-t), 1.95, "solid"), (t => calc.exp(t), 0.5, "dashed")), -0.1)
  content((4.5 + 1.45, 0.62 * H), anchor: "west", lab(size: 8pt, fill: c.purple)[$ee^(-t)$])
  content((1.05, 0.8 * H), anchor: "west", lab(size: 8pt, fill: c.purple)[$cos t$])
  content((9.0 + 1.35, 0.55 * H), anchor: "west", lab(size: 8pt, fill: c.purple)[$ee^(-y)$])
  content((9.0 + 0.8, 1.45 * H), anchor: "west", lab(size: 8pt, fill: c.purple)[$ee^y$])
})

// 図1.3：点Pの値を決める条件（本編第1節の図と同じ形）。橙＝初めの条件、青＝縁の条件、うすい橙＝影響が届く範囲
#let fig13panel(kind) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let W = 2.5
  let H = 1.95
  let st = (paint: c.sub, thickness: 0.5pt)
  let P = (1.25, 0.95)
  if kind == "wave" {
    line((P.at(0) - P.at(1), 0), P, (P.at(0) + P.at(1), 0), close: true, fill: c.orange.lighten(78%), stroke: none)
  } else if kind == "heat" {
    rect((0, 0), (W, P.at(1)), fill: c.orange.lighten(78%), stroke: none)
  } else {
    rect((0, 0), (W, H), fill: c.orange.lighten(78%), stroke: none)
  }
  line((-0.15, 0), (W + 0.4, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.15), (0, H + 0.45), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((W + 0.45, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, H + 0.5), anchor: "south", lab(size: 8pt, fill: c.sub, if kind == "lap" [$y$] else [$t$]))
  let tb = (paint: c.blue, thickness: 2pt)
  if kind == "lap" {
    rect((0, 0), (W, H), stroke: tb)
    content((W / 2, -0.12), anchor: "north", lab(size: 8pt, fill: c.blue)[縁の全体])
  } else {
    line((0, 0), (0, H), stroke: tb)
    line((W, 0), (W, H), stroke: tb)
    line((0, 0), (W, 0), stroke: (paint: c.orange, thickness: 2.4pt))
    content((W / 2, -0.12), anchor: "north", lab(size: 8pt, fill: c.orange, if kind == "wave" [初めの形と速度] else [初めの温度だけ]))
  }
  if kind == "wave" {
    let ds = (paint: c.ink, thickness: 0.6pt, dash: "dashed")
    line(P, (P.at(0) - P.at(1), 0), stroke: ds)
    line(P, (P.at(0) + P.at(1), 0), stroke: ds)
  }
  circle(P, radius: 0.06, fill: c.red, stroke: none)
  content((P.at(0), P.at(1) + 0.1), anchor: "south", lab(size: 8pt, fill: c.red)[P])
})
#let fig13 = grid(columns: (1fr, 1fr, 1fr), column-gutter: 4pt, row-gutter: 5pt, align: center,
  fig13panel("wave"), fig13panel("heat"), fig13panel("lap"),
  lab(size: 8.5pt)[波], lab(size: 8.5pt)[温度], lab(size: 8.5pt)[ポテンシャル],
)

// 図1.4：左端を断熱、右端を氷水につけた、初め一様に 100 ℃ の棒。s = Dt/(4L²/π²) を目盛りにした級数
#let u13(x, s) = {
  let tot = 0.0
  for j in range(30) {
    let n = 2 * j + 1
    tot += calc.pow(-1, j) / n * calc.cos(n * calc.pi * x / 2) * calc.exp(-n * n * s)
  }
  400 / calc.pi * tot
}
#let fig14 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 6.4
  let sy = 0.022
  let st = (paint: c.sub, thickness: 0.5pt)
  // 断熱材と氷水
  rect((-0.42, 0), (0, 2.45), fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.6pt))
  for i in range(7) { line((-0.42, 0.35 * i), (0, 0.35 * i + 0.35), stroke: (paint: c.sub, thickness: 0.5pt)) }
  rect((sx, 0), (sx + 0.42, 2.45), fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.6pt))
  content((-0.55, 1.22), anchor: "east", lab(size: 8.5pt, fill: c.blue)[断熱材\ 傾きが 0])
  content((sx + 0.55, 1.22), anchor: "west", lab(size: 8.5pt, fill: c.blue)[氷水\ 値が 0 ℃])
  line((0, 0), (sx, 0), stroke: st)
  line((0, 100 * sy), (sx, 100 * sy), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dotted"))
  content((sx * 0.8, 100 * sy + 0.08), anchor: "south", lab(size: 8pt, fill: c.sub)[初め 100 ℃])
  for (s, d) in ((0.05, "solid"), (0.25, "dashed"), (0.8, "dash-dotted")) {
    fplot(x => u13(x, s), 0, 1, sx: sx, sy: sy, n: 70, stroke: (paint: c.red, thickness: 1.2pt, dash: d))
    let v = u13(0, s) * sy
    line((0, v), (0.75, v), stroke: (paint: c.blue, thickness: 2pt))
  }
  circle((sx, 0), radius: 0.09, fill: c.blue, stroke: none)
  content((sx / 2, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[棒の中の位置])
})

// ── 第2章 ─────────────────────────────────────────────
// 両端 0 ℃、初め一様に 100 ℃ の棒。xi = x/L、s = t/τ1
#let u2(xi, s) = {
  let tot = 0.0
  for j in range(60) {
    let n = 2 * j + 1
    let w = n * n * s
    if w < 40 { tot += calc.sin(n * calc.pi * xi) / n * calc.exp(-w) }
  }
  400 / calc.pi * tot
}
// 図2.1：3つの部品（n = 1, 3, 5。高さ 127、42、25 ℃）と、全部の部品の和。左は初め、右は 46 s 後（s = 0.1）
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 4.4
  let sy = 0.0155
  let panel(ox, s, name, labs) = group({
    translate((ox, 0))
    let st = (paint: c.sub, thickness: 0.5pt)
    line((0, 0), (sx + 0.3, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((0, -52 * sy), (0, 145 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((0, 145 * sy + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[温度（℃）])
    content((sx + 0.34, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
    line((-0.06, 100 * sy), (0.06, 100 * sy), stroke: st)
    content((-0.12, 100 * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$100$])
    for (i, n) in (1, 3, 5).enumerate() {
      let A = 400 / calc.pi / n * calc.exp(-n * n * s)
      fplot(x => A * calc.sin(n * calc.pi * x), 0, 1, sx: sx, sy: sy, n: 90, stroke: (paint: pc.at(i), thickness: 1.1pt, dash: ("solid", "dashed", "dash-dotted").at(i)))
    }
    if s == 0 {
      line((0, 0), (0, 100 * sy), (sx, 100 * sy), (sx, 0), stroke: (paint: c.red, thickness: 1.6pt))
    } else {
      fplot(x => u2(x, s), 0, 1, sx: sx, sy: sy, n: 90, stroke: (paint: c.red, thickness: 1.6pt))
    }
    for (p, t, col) in labs { content(p, bl(t, col)) }
    content((sx / 2, -80 * sy), anchor: "north", lab(size: 8.5pt, name))
  })
  panel(0, 0, [初め], (
    ((sx * 0.5, 127.3 * sy + 0.16), [1番目：127], c.purple), ((sx * 0.5, -42.4 * sy - 0.2), [3番目：42], c.green)))
  content((sx + 0.12, 25.5 * sy + 0.05), anchor: "west", lab(size: 8pt, fill: c.sub)[5番目：25])
  panel(6.5, 0.1, [46 秒後], (
    ((sx * 0.5, 115.2 * sy + 0.18), [115], c.purple), ((sx * 0.5, -17.3 * sy - 0.22), [17], c.green)))
  content((6.5 + sx + 0.12, 0.32), anchor: "west", lab(size: 8pt, fill: c.sub)[2])
})

// 図2.2：同じ棒の温度。14 秒・46 秒・2 分 17 秒・7 分 36 秒（s = 0.03、0.1、0.3、1）
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 8.0
  let sy = 0.026
  xy-axes(x1: 1, y1: 104, sx: sx, sy: sy, xt: (), yt: (50, 100), xl: [$x$], yl: [温度（℃）])
  for (k, v) in ((0, 0), (0.5, 15), (1, 30)) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: (paint: c.sub, thickness: 0.5pt))
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[#v cm])
  }
  line((0, 0), (0, 100 * sy), (sx, 100 * sy), (sx, 0), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dotted"))
  for (s, d) in ((0.03, "solid"), (0.1, "dashed"), (0.3, "dash-dotted"), (1, "solid")) {
    fplot(x => u2(x, s), 0, 1, sx: sx, sy: sy, n: 100, stroke: (paint: c.red, thickness: if s == 1 { 1.8pt } else { 1.1pt }, dash: d))
  }
  for (x, s, t) in ((0.055, 0.03, [14 秒]), (0.855, 0.1, [46 秒]), (0.25, 0.3, [2 分 17 秒]), (0.5, 1, [7 分 36 秒])) {
    content((x * sx, u2(x, s) * sy), bl(t, c.red))
  }
  content((0.78 * sx, 100 * sy + 0.08), anchor: "south", lab(size: 8pt, fill: c.sub)[初め])
})

// 図2.3：鉄の棒の1点に置いた熱（熱核）。2.5 s、10 s、40 s で、幅 √(2Dt) は 1、2、4 cm
#let gau(x, w) = calc.exp(-x * x / (2 * w * w)) / (w * calc.sqrt(2 * calc.pi))
#let fig23 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.52
  let sy = 6.2
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-10 * sx, 0), (10 * sx + 0.3, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((10 * sx + 0.36, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[位置（cm）])
  for k in (-8, -4, 0, 4, 8) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  for (w, d) in ((1, "solid"), (2, "dashed"), (4, "dash-dotted")) {
    fplot(x => gau(x, w), -10, 10, sx: sx, sy: sy, n: 140, stroke: (paint: c.red, thickness: 1.2pt, dash: d))
    // 幅
    let y = gau(w, w) * sy
    line((0, y), (w * sx, y), stroke: (paint: c.ink, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  }
  content((1.25 * sx, gau(1, 1) * sy + 0.1), anchor: "west", lab(size: 8pt)[2.5 秒：幅 1 cm])
  content((2.35 * sx, gau(2, 2) * sy + 0.12), anchor: "west", lab(size: 8pt)[10 秒：幅 2 cm])
  content((5.6 * sx, gau(4, 4) * sy + 0.12), anchor: "west", lab(size: 8pt)[40 秒：幅 4 cm])
})

// ── 第3章 ─────────────────────────────────────────────
// 図3.1：幅 a の細長い板。上の縁の値が sin(nπx/a)、奥へ e^{−nπd/a}。値を10段の色にする
#let strip-img(n, nx: 120, ny: 144, depth: 1.2, w: 3.0cm, h: 3.6cm) = {
  let sn = range(nx).map(i => calc.sin(n * calc.pi * (i + 0.5) / nx))
  let ex = range(ny).map(j => calc.exp(-n * calc.pi * depth * (j + 0.5) / ny))
  field(range(ny).map(j => sn.map(s => v-rgb(s * ex.at(j), steps: 10)).flatten()).flatten(), nx, ny, w, h)
}
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let W = 3.0
  let H = 3.6
  for (ox, n, name, v) in ((0, 1, [山1つの縁], [$0.043$ 倍]), (6.6, 3, [山と谷が3つの縁], [$0.00008$ 倍])) {
    content((ox + W / 2, H / 2), strip-img(n))
    line((ox, 0), (ox, H), stroke: (paint: c.blue, thickness: 1.6pt))
    line((ox + W, 0), (ox + W, H), stroke: (paint: c.blue, thickness: 1.6pt))
    // 縁の値のグラフ
    line((ox, H + 0.45), (ox + W, H + 0.45), stroke: (paint: c.line, thickness: 0.6pt))
    curve(t => (ox + W * t, H + 0.45 + 0.34 * calc.sin(n * calc.pi * t)), 0, 1, n: 80, stroke: (paint: c.red, thickness: 1.2pt))
    content((ox + W / 2, H + 0.88), anchor: "south", lab(size: 8.5pt, name))
    // 幅と同じだけ奥
    line((ox, H - W), (ox + W + 0.15, H - W), stroke: (paint: c.ink, thickness: 0.7pt, dash: "dashed"))
    content((ox + W + 0.22, H - W), anchor: "west", lab(size: 8pt, v))
  }
  line((-0.35, H), (-0.35, H - W), stroke: (paint: c.ink, thickness: 0.7pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.4))
  content((-0.48, H - W / 2), anchor: "east", lab(size: 8pt)[幅と\ 同じ\ だけ奥])
})

// 図3.2：上の縁だけ 100 の正方形を 90° ずつ回した4枚と、その和
// 細長い板の閉じた形 S(x, d) = (2/π)arctan(sin πx / sinh πd) を、下の縁が0になるように折り返して足す
#let sq-rows(nx) = {
  let sn = range(nx).map(i => calc.sin(calc.pi * (i + 0.5) / nx))
  let out = ()
  for j in range(nx) {
    let d = (j + 0.5) / nx
    let sh = (d, 2 - d, 2 + d, 4 - d).map(q => calc.sinh(calc.pi * q))
    for s in sn {
      let u = 2 / calc.pi * (calc.atan(s / sh.at(0)) - calc.atan(s / sh.at(1)) + calc.atan(s / sh.at(2)) - calc.atan(s / sh.at(3))) / 1rad
      out += v-rgb(u, steps: 10)
    }
  }
  out
}
#let sq-img = field(sq-rows(110), 110, 110, 1.9cm, 1.9cm)
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let S = 1.9
  let gap = 0.42
  let sides(ox, k) = {
    let P = ((ox, S), (ox + S, S), (ox + S, 0), (ox, 0))
    for i in range(4) {
      let on = k == none or i == k
      line(P.at(i), P.at(calc.rem(i + 1, 4)), stroke: (paint: if on { c.red } else { c.blue }, thickness: 1.8pt, cap: "round"))
    }
  }
  for k in range(4) {
    let ox = k * (S + gap)
    content((ox + S / 2, S / 2), std.rotate(90deg * k, sq-img))
    sides(ox, k)
    content((ox + S / 2, S / 2), bl([$25$], c.ink, bg: white.transparentize(25%), size: 8.5pt))
    if k < 3 { content((ox + S + gap / 2, S / 2), lab(size: 10pt)[$+$]) }
  }
  let ox = 4 * (S + gap) + 0.12
  content((ox - (gap + 0.12) / 2, S / 2), lab(size: 10pt)[$=$])
  rect((ox, 0), (ox + S, S), fill: v-col(0.95), stroke: none)
  sides(ox, none)
  content((ox + S / 2, S / 2), bl([$100$], c.ink, bg: white.transparentize(25%), size: 8.5pt))
})

// 図3.3：縁の4分の1（上の 45°〜135°）だけ 100 ℃ の円い板。中の値は、熱い縁を見込む角 θ から (θ − 45°)/180°
#let disk-img(nx: 150, w: 3.8cm) = {
  let A = (calc.cos(45deg), calc.sin(45deg))
  let B = (-A.at(0), A.at(1))
  let out = ()
  for j in range(nx) {
    let y = 1 - 2 * (j + 0.5) / nx
    for i in range(nx) {
      let x = -1 + 2 * (i + 0.5) / nx
      if x * x + y * y > 1 { out += (255, 255, 255) } else {
        let q = calc.atan2(B.at(0) - x, B.at(1) - y) - calc.atan2(A.at(0) - x, A.at(1) - y)
        let q = calc.rem(q / 1deg + 720, 360)
        out += v-rgb(calc.max(0, (q - 45) / 180), steps: 10)
      }
    }
  }
  field(out, nx, nx, w, w)
}
#let fig33 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.9
  content((0, 0), disk-img())
  circle((0, 0), radius: R, stroke: (paint: white, thickness: 2pt))
  arc((0, 0), start: 135deg, stop: 405deg, radius: R, anchor: "origin", stroke: (paint: c.blue, thickness: 2.4pt))
  arc((0, 0), start: 45deg, stop: 135deg, radius: R, anchor: "origin", stroke: (paint: c.red, thickness: 2.4pt))
  circle((0, 0), radius: 0.05, fill: c.ink, stroke: none)
  content((0.1, -0.02), anchor: "north-west", bl([$25$ ℃], c.ink, bg: white.transparentize(20%), size: 8.5pt))
  content((0, R + 0.1), anchor: "south", lab(size: 8.5pt, fill: c.red)[縁の4分の1が 100 ℃])
  content((R + 0.15, -0.9), anchor: "west", lab(size: 8.5pt, fill: c.blue)[残りの縁は 0 ℃])
})

// ── 第4章 ─────────────────────────────────────────────
#let Pl(l, x) = if l == 0 { 1.0 } else if l == 1 { x } else if l == 2 { (3 * x * x - 1) / 2 } else if l == 3 { (5 * x * x * x - 3 * x) / 2 } else { (35 * calc.pow(x, 4) - 30 * x * x + 3) / 8 }
// 図4.1：形ごとの部品。棒 sin(nπx/L)、円 cos(m·角)（上から測る）、球 P_l(cosθ)（真横から見ると、色は高さだけで決まる）
#let fig41 = {
  let bar(n) = rect(width: 2.7cm, height: 0.42cm, stroke: 0.7pt + c.sub, fill: gradient.linear(..stops(t => calc.sin(n * calc.pi * t))))
  let ring(m) = box(width: 1.9cm, height: 1.9cm, {
    place(circle(radius: 0.95cm, stroke: 0.7pt + c.sub, fill: gradient.conic(..stops(t => calc.cos(m * 2 * calc.pi * t), n: 72), angle: 90deg)))
    place(dx: 0.27cm, dy: 0.27cm, circle(radius: 0.68cm, stroke: 0.7pt + c.sub, fill: white))
  })
  let ball(l) = circle(radius: 0.95cm, stroke: 0.7pt + c.sub, fill: gradient.linear(..stops(t => Pl(l, 1 - 2 * t)), angle: 90deg))
  let hd(a, b) = align(left, { lab(size: 8.5pt, al: left, strong(a)); linebreak(); lab(size: 8pt, fill: c.sub, b) })
  set par(first-line-indent: 0em, leading: 0.5em)
  grid(columns: (3.3cm, 2.9cm, 2.9cm, 2.9cm), row-gutter: 9pt, align: center + horizon,
    [], lab(size: 8.5pt)[1番目], lab(size: 8.5pt)[2番目], lab(size: 8.5pt)[3番目],
    hd([棒], [端から端へ $sin (n pi x \/ L)$]), bar(1), bar(2), bar(3),
    hd([円], [縁にそって1周 $cos m phi$]), ring(1), ring(2), ring(3),
    hd([球], [北極から南極へ $P_l (cos theta)$]), ball(1), ball(2), ball(3),
  )
}

// 図4.2：北極（x = 1）へ近づくときの級数。l = 2 は 1 − 3x² で終わる。l = 1.5 は終わらず、項を足すほど x = 1 で下がり続ける
#let ser(l, x, kmax) = {
  let lam = l * (l + 1)
  let (a, p, tot, k) = (1.0, 1.0, 1.0, 0)
  while k < kmax {
    a = a * (k * (k + 1) - lam) / ((k + 1) * (k + 2))
    p = p * x * x
    tot += a * p
    k += 2
  }
  tot
}
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 4.2
  let sy = 0.68
  let panel(ox, name) = {
    line((ox, 0), (ox + sx + 0.35, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((ox, -3.3 * sy), (ox, 1.5 * sy), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((ox + sx + 0.41, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
    line((ox + sx, -3.3 * sy), (ox + sx, 1.2 * sy), stroke: (paint: c.blue, thickness: 0.8pt, dash: "dotted"))
    content((ox + sx, 1.25 * sy), anchor: "south", lab(size: 8pt, fill: c.blue)[北極 $x = 1$])
    content((ox - 0.1, 1 * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$1$])
    content((ox + sx / 2, -3.5 * sy), anchor: "north", lab(size: 8.5pt, name))
  }
  panel(0, [$l = 2$：3つ目の項から先は 0])
  fplot(x => 1 - 3 * x * x, 0, 1, sx: sx, sy: sy, n: 60, stroke: (paint: c.purple, thickness: 1.5pt))
  circle((sx, -2 * sy), radius: 0.07, fill: c.purple, stroke: none)
  content((0.55 * sx, -1.15 * sy), anchor: "east", lab(size: 8.5pt, fill: c.purple)[$1 - 3 x^2$])
  let ox = 6.3
  panel(ox, [$l = 1.5$：どこまでも終わらない])
  group({
    translate((ox, 0))
    for (km, d, th) in ((2, "dotted", 1.2pt), (20, "dashed", 1.1pt), (400, "solid", 1.5pt)) {
      curve(t => { let x = 1 - calc.pow(1 - t, 3); (x * sx, ser(1.5, x, km) * sy) }, 0, 1, n: 70, stroke: (paint: c.green, thickness: th, dash: d))
    }
  })
  content((ox + sx + 0.12, ser(1.5, 1.0, 2) * sy), anchor: "west", lab(size: 8pt, fill: c.green)[$x^2$ まで])
  content((ox + sx + 0.12, ser(1.5, 1.0, 20) * sy), anchor: "west", lab(size: 8pt, fill: c.green)[$x^20$ まで])
  content((ox + sx + 0.12, ser(1.5, 1.0, 400) * sy), anchor: "west", lab(size: 8pt, fill: c.green)[$x^400$ まで])
})

// 図4.4：中心から 1 のところの点電荷を、中心から 2 離れた3つの向きから見る。電荷までの距離は 1、√5、3
#let fig44 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.85
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, -2.45 * s), (0, 2.75 * s), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.12, 2.75 * s), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$ 軸])
  circle((0, 0), radius: 2 * s, stroke: (paint: c.line, thickness: 0.9pt, dash: "dashed"))
  let q = (0, 1 * s)
  line(q, (2 * s, 0), stroke: (paint: c.ink, thickness: 0.8pt))
  line((0.0, 1 * s), (0, 2 * s), stroke: (paint: c.ink, thickness: 1.4pt))
  circle((0, 0), radius: 0.05, fill: c.ink, stroke: none)
  content((-0.1, 0), anchor: "east", lab(size: 8pt)[中心])
  circle(q, radius: 0.1, fill: c.red, stroke: none)
  content((-0.16, 1 * s), anchor: "east", lab(size: 8pt, fill: c.red)[電荷])
  for p in ((0, 2 * s), (2 * s, 0), (0, -2 * s)) { circle(p, radius: 0.07, fill: c.blue, stroke: none) }
  content((2.75, 2 * s), anchor: "west", lab(size: 8.5pt)[北：距離 $1$　$1 = 1/2 + 1/4 + 1/8 + dots$])
  line((0.12, 2 * s), (2.65, 2 * s), stroke: (paint: c.line, thickness: 0.6pt))
  content((2.75, 0), anchor: "west", lab(size: 8.5pt)[赤道：距離 $sqrt(5)$　$1 \/ sqrt(5) = 1/2 - 1/16 + 3/256 - dots$])
  line((2 * s + 0.12, 0), (2.65, 0), stroke: (paint: c.line, thickness: 0.6pt))
  content((2.75, -2 * s), anchor: "west", lab(size: 8.5pt)[南：距離 $3$　$1 \/ 3 = 1/2 - 1/4 + 1/8 - dots$])
  line((0.12, -2 * s), (2.65, -2 * s), stroke: (paint: c.line, thickness: 0.6pt))
})

// ── 第5章 ─────────────────────────────────────────────
// 図5.1 の等ポテンシャル線（本編第9節の図の点の列のうち、φ/V0 = 0.25、0.5、0.75 の分。球の半径を1とする。負の線は上下に裏返す）
#let c51 = (
  (0.25, ((-0.666, 2.200), (-0.701, 2.185), (-0.742, 2.166), (-0.784, 2.146), (-0.812, 2.131), (-0.853, 2.109), (-0.885, 2.090), (-0.921, 2.068), (-0.951, 2.049), (-0.990, 2.022), (-1.018, 2.002), (-1.047, 1.980), (-1.081, 1.953), (-1.114, 1.925), (-1.141, 1.901), (-1.169, 1.875), (-1.196, 1.849), (-1.224, 1.821), (-1.251, 1.791), (-1.278, 1.760), (-1.301, 1.733), (-1.323, 1.705), (-1.348, 1.673), (-1.373, 1.636), (-1.392, 1.609), (-1.416, 1.570), (-1.434, 1.540), (-1.457, 1.499), (-1.471, 1.471), (-1.491, 1.430), (-1.509, 1.389), (-1.526, 1.348), (-1.540, 1.309), (-1.554, 1.267), (-1.566, 1.224), (-1.577, 1.183), (-1.586, 1.141), (-1.595, 1.087), (-1.601, 1.045), (-1.606, 0.990), (-1.608, 0.935), (-1.608, 0.880), (-1.605, 0.825), (-1.599, 0.770), (-1.592, 0.729), (-1.581, 0.674), (-1.571, 0.633), (-1.559, 0.591), (-1.544, 0.550), (-1.528, 0.509), (-1.513, 0.475), (-1.495, 0.440), (-1.472, 0.399), (-1.455, 0.371), (-1.430, 0.334), (-1.407, 0.303), (-1.385, 0.275), (-1.360, 0.248), (-1.334, 0.219), (-1.306, 0.193), (-1.275, 0.165), (-1.241, 0.138), (-1.210, 0.115), (-1.183, 0.096), (-1.141, 0.070), (-1.114, 0.054), (-1.073, 0.033), (-1.031, 0.014), (-0.990, 0.007), (-0.949, 0.020), (-0.907, 0.035), (-0.866, 0.049), (-0.825, 0.061), (-0.784, 0.073), (-0.742, 0.083), (-0.689, 0.096), (-0.646, 0.106), (-0.605, 0.114), (-0.551, 0.124), (-0.509, 0.131), (-0.463, 0.138), (-0.412, 0.144), (-0.357, 0.151), (-0.316, 0.155), (-0.261, 0.159), (-0.206, 0.163), (-0.165, 0.165), (-0.110, 0.168), (-0.055, 0.169), (0.000, 0.169), (0.055, 0.169), (0.110, 0.168), (0.165, 0.165), (0.206, 0.163), (0.261, 0.159), (0.316, 0.155), (0.358, 0.151), (0.413, 0.144), (0.463, 0.138), (0.509, 0.131), (0.551, 0.124), (0.605, 0.114), (0.646, 0.106), (0.689, 0.096), (0.743, 0.083), (0.784, 0.073), (0.825, 0.061), (0.866, 0.049), (0.908, 0.035), (0.949, 0.020), (0.990, 0.007), (1.031, 0.014), (1.073, 0.033), (1.114, 0.054), (1.141, 0.070), (1.183, 0.096), (1.210, 0.115), (1.241, 0.138), (1.275, 0.165), (1.306, 0.193), (1.334, 0.219), (1.360, 0.248), (1.385, 0.275), (1.407, 0.303), (1.430, 0.334), (1.455, 0.371), (1.472, 0.399), (1.495, 0.440), (1.513, 0.475), (1.528, 0.509), (1.544, 0.550), (1.559, 0.591), (1.571, 0.633), (1.581, 0.674), (1.592, 0.729), (1.599, 0.770), (1.605, 0.825), (1.608, 0.880), (1.608, 0.935), (1.606, 0.990), (1.601, 1.045), (1.595, 1.087), (1.586, 1.141), (1.577, 1.183), (1.566, 1.224), (1.554, 1.267), (1.540, 1.309), (1.526, 1.348), (1.509, 1.389), (1.491, 1.430), (1.471, 1.471), (1.457, 1.499), (1.434, 1.540), (1.416, 1.570), (1.392, 1.609), (1.373, 1.636), (1.348, 1.673), (1.323, 1.705), (1.301, 1.733), (1.278, 1.760), (1.251, 1.791), (1.224, 1.821), (1.196, 1.849), (1.169, 1.875), (1.141, 1.901), (1.114, 1.925), (1.081, 1.953), (1.047, 1.980), (1.018, 2.002), (0.990, 2.022), (0.951, 2.049), (0.921, 2.068), (0.885, 2.090), (0.853, 2.109), (0.812, 2.131), (0.784, 2.146), (0.743, 2.166), (0.701, 2.185), (0.666, 2.200),)),
  (0.5, ((-1.004, 0.012), (-0.971, 0.028), (-0.939, 0.055), (-0.907, 0.081), (-0.880, 0.101), (-0.846, 0.124), (-0.811, 0.146), (-0.779, 0.165), (-0.742, 0.185), (-0.701, 0.206), (-0.670, 0.220), (-0.633, 0.236), (-0.591, 0.253), (-0.550, 0.268), (-0.509, 0.281), (-0.468, 0.294), (-0.426, 0.305), (-0.378, 0.316), (-0.330, 0.326), (-0.289, 0.334), (-0.234, 0.342), (-0.192, 0.347), (-0.137, 0.352), (-0.083, 0.356), (-0.027, 0.357), (0.014, 0.358), (0.055, 0.357), (0.110, 0.354), (0.165, 0.350), (0.220, 0.344), (0.261, 0.338), (0.310, 0.330), (0.358, 0.321), (0.399, 0.312), (0.440, 0.301), (0.484, 0.289), (0.528, 0.275), (0.568, 0.261), (0.605, 0.247), (0.646, 0.231), (0.688, 0.212), (0.728, 0.193), (0.756, 0.178), (0.798, 0.154), (0.825, 0.138), (0.866, 0.110), (0.894, 0.091), (0.922, 0.069), (0.955, 0.041), (0.990, 0.015), (1.018, 0.021), (1.045, 0.049), (1.071, 0.083), (1.090, 0.110), (1.114, 0.148), (1.130, 0.179), (1.149, 0.220), (1.165, 0.261), (1.178, 0.303), (1.189, 0.344), (1.197, 0.385), (1.204, 0.440), (1.207, 0.495), (1.206, 0.550), (1.201, 0.605), (1.196, 0.646), (1.185, 0.701), (1.175, 0.743), (1.162, 0.784), (1.148, 0.825), (1.131, 0.866), (1.114, 0.904), (1.098, 0.935), (1.076, 0.976), (1.059, 1.005), (1.032, 1.045), (1.013, 1.073), (0.990, 1.102), (0.963, 1.136), (0.935, 1.167), (0.908, 1.196), (0.880, 1.223), (0.853, 1.249), (0.825, 1.272), (0.798, 1.295), (0.765, 1.320), (0.729, 1.345), (0.701, 1.364), (0.661, 1.389), (0.633, 1.405), (0.591, 1.427), (0.557, 1.444), (0.522, 1.459), (0.481, 1.476), (0.440, 1.492), (0.399, 1.506), (0.358, 1.518), (0.316, 1.529), (0.269, 1.540), (0.220, 1.549), (0.179, 1.555), (0.124, 1.562), (0.069, 1.566), (0.017, 1.568), (-0.017, 1.568), (-0.069, 1.566), (-0.124, 1.562), (-0.179, 1.555), (-0.220, 1.549), (-0.269, 1.540), (-0.316, 1.529), (-0.357, 1.518), (-0.399, 1.506), (-0.440, 1.492), (-0.481, 1.476), (-0.522, 1.459), (-0.557, 1.444), (-0.591, 1.427), (-0.633, 1.405), (-0.661, 1.389), (-0.701, 1.364), (-0.729, 1.345), (-0.765, 1.320), (-0.797, 1.295), (-0.825, 1.272), (-0.853, 1.249), (-0.880, 1.223), (-0.907, 1.196), (-0.935, 1.167), (-0.962, 1.136), (-0.990, 1.102), (-1.013, 1.073), (-1.032, 1.045), (-1.059, 1.005), (-1.076, 0.976), (-1.098, 0.935), (-1.114, 0.904), (-1.131, 0.866), (-1.148, 0.825), (-1.162, 0.784), (-1.175, 0.743), (-1.185, 0.701), (-1.196, 0.646), (-1.201, 0.605), (-1.206, 0.550), (-1.207, 0.495), (-1.204, 0.440), (-1.197, 0.385), (-1.189, 0.344), (-1.178, 0.303), (-1.165, 0.261), (-1.149, 0.220), (-1.130, 0.179), (-1.114, 0.148), (-1.090, 0.110), (-1.071, 0.083), (-1.045, 0.049), (-1.018, 0.021), (-1.004, 0.012),)),
  (0.75, ((-1.004, 0.020), (-0.976, 0.050), (-0.960, 0.083), (-0.935, 0.124), (-0.917, 0.151), (-0.894, 0.183), (-0.866, 0.217), (-0.840, 0.248), (-0.813, 0.275), (-0.785, 0.303), (-0.756, 0.328), (-0.729, 0.351), (-0.701, 0.372), (-0.664, 0.399), (-0.633, 0.419), (-0.598, 0.440), (-0.564, 0.459), (-0.522, 0.480), (-0.490, 0.495), (-0.454, 0.511), (-0.412, 0.526), (-0.371, 0.540), (-0.330, 0.553), (-0.287, 0.564), (-0.234, 0.575), (-0.192, 0.583), (-0.137, 0.590), (-0.096, 0.594), (-0.041, 0.597), (0.014, 0.598), (0.069, 0.596), (0.124, 0.591), (0.165, 0.587), (0.220, 0.578), (0.261, 0.570), (0.303, 0.560), (0.344, 0.549), (0.385, 0.536), (0.426, 0.521), (0.468, 0.505), (0.509, 0.487), (0.548, 0.468), (0.578, 0.452), (0.619, 0.428), (0.646, 0.411), (0.684, 0.385), (0.715, 0.362), (0.743, 0.340), (0.770, 0.316), (0.799, 0.289), (0.827, 0.261), (0.853, 0.233), (0.880, 0.201), (0.907, 0.165), (0.926, 0.138), (0.949, 0.102), (0.968, 0.069), (0.987, 0.028), (1.018, 0.041), (1.027, 0.083), (1.039, 0.124), (1.046, 0.165), (1.052, 0.220), (1.053, 0.275), (1.051, 0.330), (1.045, 0.383), (1.038, 0.426), (1.028, 0.468), (1.016, 0.509), (1.003, 0.550), (0.986, 0.591), (0.968, 0.633), (0.949, 0.670), (0.931, 0.701), (0.908, 0.739), (0.886, 0.770), (0.866, 0.798), (0.839, 0.832), (0.811, 0.863), (0.784, 0.893), (0.756, 0.920), (0.729, 0.945), (0.701, 0.968), (0.673, 0.990), (0.636, 1.018), (0.605, 1.038), (0.572, 1.059), (0.536, 1.079), (0.497, 1.100), (0.468, 1.114), (0.426, 1.132), (0.385, 1.148), (0.344, 1.162), (0.303, 1.175), (0.261, 1.185), (0.210, 1.196), (0.165, 1.204), (0.116, 1.210), (0.069, 1.214), (0.014, 1.216), (-0.041, 1.215), (-0.096, 1.212), (-0.137, 1.208), (-0.192, 1.199), (-0.234, 1.191), (-0.275, 1.182), (-0.322, 1.169), (-0.365, 1.155), (-0.403, 1.141), (-0.440, 1.126), (-0.481, 1.108), (-0.522, 1.087), (-0.550, 1.072), (-0.591, 1.047), (-0.619, 1.029), (-0.655, 1.004), (-0.688, 0.979), (-0.715, 0.957), (-0.742, 0.932), (-0.770, 0.906), (-0.798, 0.878), (-0.825, 0.848), (-0.853, 0.815), (-0.876, 0.784), (-0.896, 0.756), (-0.921, 0.717), (-0.939, 0.688), (-0.961, 0.646), (-0.976, 0.614), (-0.992, 0.578), (-1.007, 0.536), (-1.021, 0.495), (-1.031, 0.454), (-1.043, 0.399), (-1.048, 0.358), (-1.053, 0.303), (-1.053, 0.248), (-1.049, 0.193), (-1.043, 0.151), (-1.032, 0.096), (-1.022, 0.055), (-1.004, 0.020),)),
)
#let fig51 = cetz.canvas(length: 1.1cm, {
  import cetz.draw: *
  let W = 2.2
  rect((-W, -W), (W, W), fill: c.gray-l, stroke: (paint: c.line, thickness: 0.5pt))
  for (lev, pts) in c51 {
    line(..pts, stroke: (paint: c.red, thickness: 0.8pt))
    line(..pts.map(p => (p.at(0), -p.at(1))), stroke: (paint: c.blue, thickness: 0.8pt, dash: "dashed"))
  }
  for (a, b) in ((-W, -1.03), (-0.97, 0.97), (1.03, W)) { line((a, 0), (b, 0), stroke: (paint: c.ink, thickness: 0.7pt)) }
  arc((0, 0), start: 3deg, stop: 177deg, radius: 1, anchor: "origin", stroke: (paint: c.red, thickness: 2.2pt))
  arc((0, 0), start: 183deg, stop: 357deg, radius: 1, anchor: "origin", stroke: (paint: c.blue, thickness: 2.2pt))
  for (v, z) in ((75, 1.216), (50, 1.568)) {
    content((0, z), bl([$#v$], c.red, bg: c.gray-l))
    content((0, -z), bl([$-#v$], c.blue, bg: c.gray-l))
  }
  for (v, z, x) in ((50, 0.352, -0.25), (25, 0.166, 0.25)) { content((x, z), bl([$#v$], c.red, bg: c.gray-l)) }
  content((1.6, 0.04), anchor: "south", lab(size: 8pt)[$0$])
  content((W + 0.12, 1.2), anchor: "west", lab(size: 8.5pt, fill: c.red)[上半分の面は $+100$~V])
  content((W + 0.12, -1.2), anchor: "west", lab(size: 8.5pt, fill: c.blue)[下半分の面は $-100$~V])
  content((-W - 0.12, 0.0), anchor: "east", lab(size: 8.5pt)[球の中：\ ほぼ水平])
  content((-W - 0.12, 1.65), anchor: "east", lab(size: 8.5pt)[球の外：\ 双極子の形])
})

// 図5.2：半径 10 cm の輪に 1 nC。左：軸の上の点と、真横の点（どちらも中心から 20 cm）。右：20 cm の円の上のポテンシャル
#let ring-phi(th) = {
  let n = 72
  let tot = 0.0
  for i in range(n) {
    tot += 1 / calc.sqrt(0.04 + 0.01 - 2 * 0.2 * 0.1 * calc.sin(th) * calc.cos(2 * calc.pi * i / n))
  }
  9 * tot / n
}
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.05
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, -0.5), (0, 2.6 * s), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.1, 2.6 * s), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$ 軸])
  circle((0, 0), radius: (1 * s, 0.32 * s), stroke: (paint: c.red, thickness: 2pt))
  for x in (-1, 1) { line((x * s, 0), (0, 2 * s), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed")) }
  circle((0, 2 * s), radius: 0.08, fill: c.blue, stroke: none)
  content((0.14, 2 * s), anchor: "west", lab(size: 8.5pt, fill: c.blue)[40.2 V])
  circle((2 * s, 0), radius: 0.08, fill: c.blue, stroke: none)
  content((2 * s, -0.14), anchor: "north", lab(size: 8.5pt, fill: c.blue)[48.3 V])
  arc((0, 0), start: 0deg, stop: 90deg, radius: 2 * s, anchor: "origin", stroke: (paint: c.line, thickness: 0.8pt, dash: "dotted"))
  content((-0.8 * s, -0.48), anchor: "north", lab(size: 8pt, fill: c.red)[輪に 1 nC])
  group({
    translate((5.0, 0))
    let sx = 4.6 / 90
    let sy = 0.24
    let Y(v) = (v - 39) * sy
    line((0, 0), (90 * sx + 0.35, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((0, 0), (0, 2.75), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((0, 2.8), anchor: "south", lab(size: 8pt, fill: c.sub)[ポテンシャル（V）])
    for (d, t) in ((0, [軸の上]), (45, [$45 degree$]), (90, [真横])) {
      line((d * sx, -0.06), (d * sx, 0.06), stroke: st)
      content((d * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, t))
    }
    for v in (40, 45) {
      line((-0.06, Y(v)), (0.06, Y(v)), stroke: st)
      content((-0.12, Y(v)), anchor: "east", lab(size: 8pt, fill: c.sub)[$#v$])
    }
    line((0, Y(45)), (90 * sx, Y(45)), stroke: (paint: c.purple, thickness: 1.1pt, dash: "dotted"))
    curve(d => (d * sx, Y(45 - 5.625 * Pl(2, calc.cos(d * 1deg)))), 0, 90, n: 60, stroke: (paint: c.green, thickness: 1.1pt, dash: "dashed"))
    curve(d => (d * sx, Y(ring-phi(d * 1deg))), 0, 90, n: 45, stroke: (paint: c.red, thickness: 1.5pt))
    content((90 * sx + 0.1, Y(45)), anchor: "west", lab(size: 8pt, fill: c.purple)[1項目だけ])
    content((90 * sx + 0.1, Y(47.6)), anchor: "west", lab(size: 8pt, fill: c.green)[2項目まで])
    content((90 * sx + 0.1, Y(49.2)), anchor: "west", lab(size: 8pt, fill: c.red)[全部])
  })
})

// 図1.1　長さと時間を規格化し、初速0、波速1、熱拡散率1/4。
#let fig-pulse = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let g(x) = calc.exp(-x * x)
  for j in range(3) {
    let t = j * 1.5
    let x0 = j * 4.12
    content((x0, 2.91), lab(([初め], [一定時間後], [さらに同じ時間後]).at(j)))
    for (y, name, wave) in ((1.48, [弦], true), (0, [温度], false)) {
      if j == 0 { content((x0 - 2.1, y + 0.45), anchor: "east", lab(name)) }
      line((x0 - 1.93, y), (x0 + 1.93, y), stroke: c.line + 0.55pt)
      let p(x, v) = (x0 + 0.37 * x, y + 1.06 * v)
      let u(x) = if wave { (g(x - t) + g(x + t)) / 2 } else { g(x / calc.sqrt(1 + t)) / calc.sqrt(1 + t) }
      curve(x => p(x, g(x)), -5, 5, stroke: (paint: c.orange, thickness: 1pt, dash: "dashed"))
      if j > 0 {
        curve(x => p(x, u(x)), -5, 5, stroke: c.red + 1.25pt)
        if wave {
          for d in (-1, 1) { arr((x0 + d * 0.45, y + 0.87), (x0 + d * 1.45, y + 0.87), color: c.sub) }
        }
      }
    }
  }
})

// 図4.3　P₁とP₃に射影して得た係数を曲線と棒の両方に使う。
#let fig-mix = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 3 / 5
  let b = 2 / 5
  let p(x) = (5 * x * x * x - 3 * x) / 2
  line((-3.1, 0), (3.1, 0), stroke: c.sub + 0.55pt)
  line((0, -1.35), (0, 1.35), stroke: c.sub + 0.55pt)
  for (fn, col, ds) in ((x => a * x, c.purple, "dashed"), (x => b * p(x), c.green, "dotted"), (x => x * x * x, c.red, "solid")) {
    curve(x => (2.8 * x, 1.26 * fn(x)), -1, 1, stroke: (paint: col, thickness: 1.35pt, dash: ds))
  }
  content((-3.08, 0.22), lab([$-1$]))
  content((3.05, -0.23), lab([$1$]))
  content((-1.94, 1), lab([元の形 $x^3$], fill: c.red))
  for (y, txt, val, col, num) in ((0.56, [1次], a, c.purple, [3/5]), (-0.54, [3次], b, c.green, [2/5])) {
    content((4.48, y), anchor: "east", lab(txt, fill: col))
    rect((4.75, y - 0.18), (4.75 + 5 * val, y + 0.18), fill: col, stroke: none)
    content((5 + 5 * val, y), anchor: "west", lab(num, fill: col))
  }
})
