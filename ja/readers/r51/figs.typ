// 読み物 第51巻の図（CeTZ）
// 曲線はすべて式から描く。式と、図に書いた数は checks/check_r51.py で確かめる。
// 色の意味は本編 第51巻と同じ：粒子・段＝青、上げる（作る）矢印＝橙、下げる（消す）矢印＝緑、真空と、起こらないこと＝赤。
// 比べる相手や、軸・ばね・動く向きの矢印＝灰。

#import "@preview/cetz:0.5.3"
#import "/template/common/physics.typ": c, ee, ii
#import "/template/common/figs.typ": arr, curve, lab, xy-axes, fplot

// ── 見取り図（はじめに 図0.1、おわりに 図0.2）─────────────────
// route: true のとき、この巻でたどった道を、章の番号つきの太い線で重ねる（下の道だけ色を変える）
#let map-draw(route: false) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.8pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  let node(p, w, title, sub, col, fc, h: 0.52) = {
    rect((p.at(0) - w, p.at(1) - h), (p.at(0) + w, p.at(1) + h), radius: 0.12, fill: fc, stroke: (paint: col, thickness: 1pt))
    if sub == none {
      content(p, text(size: 9.5pt, weight: "bold", fill: col, title))
    } else {
      content((p.at(0), p.at(1) + 0.2), text(size: 9.5pt, weight: "bold", fill: col, title))
      content((p.at(0), p.at(1) - 0.22), text(size: 8pt, fill: c.ink, sub))
    }
  }
  let (x1, x2, x3, x4) = (1.15, 4.95, 8.75, 12.35)
  let (w1, w2, w3, w4) = (1.15, 1.15, 1.2, 1.35)
  let (b1, b2, b3) = (5.3, 8.85, 12.35)
  let (y0, y1, y2) = if route { (0, -2.5, -4.38) } else { (0, -2.55, -4.6) }
  let ybus = -1.08
  let (s1, s2, s3) = (1.15, 6.3, 11.95)
  if route {
    let rt = (paint: c.purple.transparentize(45%), thickness: 5pt, cap: "round")
    let rb = (paint: c.purple.transparentize(55%), thickness: 3pt, cap: "round")
    let rs = (paint: c.orange.transparentize(45%), thickness: 4pt, cap: "round")
    line((x1 + w1, y0), (x2 - w2, y0), stroke: rt)
    line((x2 + w2, y0), (x3 - w3, y0), stroke: rt)
    line((x3 + w3, y0), (x4 - w4, y0), stroke: rt)
    line((x4, y0 - 0.52), (x4, ybus), stroke: rb)
    line((b1, ybus), (b3, ybus), stroke: rb)
    for b in (b1, b2, b3) { line((b, ybus), (b, y1 + 0.52), stroke: rb) }
    line((s1 + 1.15, y2), (s2 - 1.15, y2), stroke: rs)
    line((s2 + 1.15, y2), (s3 - 1.75, y2), stroke: rs)
  }
  node((x1, y0), w1, [場 $phi$], [どこにでも値], c.sub, c.gray-l)
  node((x2, y0), w2, [振動子], [無数にある], c.blue, c.blue-l)
  node((x3, y0), w3, [段], [$n = 0, 1, 2, dots$], c.blue, c.blue-l)
  node((x4, y0), w4, [粒子], [$sqrt(k^2 + m^2)$、$bold(k)$], c.blue, c.blue-l)
  for (a, b, t) in ((x1 + w1, x2 - w2, [波の形に\ 分ける]), (x2 + w2, x3 - w3, [作る・\ 消す]), (x3 + w3, x4 - w4, [1段が\ 1つ])) {
    line((a + 0.08, y0), (b - 0.08, y0), stroke: st, mark: mk)
    content(((a + b) / 2, y0 + 0.14), anchor: "south", lab(size: 8.5pt, w: 1.4cm)[#t])
  }
  content((x3, y0 - 0.64), anchor: "north", lab(size: 8.5pt, fill: c.red)[いちばん下が真空])
  // 3つの枝
  line((x4, y0 - 0.52), (x4, ybus), stroke: st)
  line((b1, ybus), (b3, ybus), stroke: st)
  for (b, t) in ((b1, [値を複素数に]), (b2, [電磁場なら]), (b3, [作る順に\ マイナス])) {
    line((b, ybus), (b, y1 + 0.58), stroke: st, mark: mk)
    content((b - 0.18, (ybus + y1 + 0.5) / 2), anchor: "east", lab(size: 8.5pt, al: right, w: 2.1cm)[#t])
  }
  node((b1, y1), 1.5, [粒子と反粒子], [電荷が逆], c.blue, c.blue-l)
  node((b2, y1), 1.5, [光子], [質量0、向き2つ], c.blue, c.blue-l)
  node((b3, y1), 1.5, [電子と陽電子], [段は2つだけ], c.blue, c.blue-l)
  // 下の道（作用）
  line((x1, y0 - 0.58), (x1, y2 + 0.46), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dotted"), mark: mk)
  content((x1 + 0.15, -2.55), anchor: "west", lab(size: 8.5pt, al: left, w: 2.1cm)[場の動きも、\ 作用で決まる])
  node((s1, y2), 1.15, [作用 $S$], none, c.sub, c.gray-l, h: 0.4)
  node((s2, y2), 1.15, [移る振幅], none, c.sub, c.gray-l, h: 0.4)
  node((s3, y2), 1.75, [作用が停留する道], none, c.sub, c.gray-l, h: 0.4)
  line((s1 + 1.23, y2), (s2 - 1.23, y2), stroke: st, mark: mk)
  content(((s1 + s2) / 2, y2 + 0.12), anchor: "south", lab(size: 8.5pt, w: 2.4cm)[すべての道の\ 矢印を足す])
  line((s2 + 1.23, y2), (s3 - 1.83, y2), stroke: st, mark: mk)
  content(((s2 + s3 - 0.6) / 2, y2 + 0.12), anchor: "south", lab(size: 8.5pt, w: 2.6cm)[作用が $ℏ$ より\ ずっと大きい])
  if route {
    let tag(p, n, col: c.purple) = {
      circle(p, radius: 0.2, fill: col, stroke: none)
      content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
    }
    tag(((x1 + w1 + x2 - w2) / 2, y0 - 0.34), 1)
    tag(((x2 + w2 + x3 - w3) / 2, y0 - 0.34), 2)
    tag((b1 + 0.38, y1 + 0.93), 3)
    tag((b2 + 0.38, y1 + 0.93), 4)
    tag((b3 + 0.38, y1 + 0.93), 5)
    tag(((s1 + s2) / 2, y2 - 0.34), 6, col: c.orange)
  }
})
#let figmap = map-draw(route: false)
#let figmap2 = map-draw(route: true)

// ばね（灰のジグザグ）。a から b へ
#let zig(a, b, n: 5, amp: 0.06, col: c.sub) = {
  let dx = b.at(0) - a.at(0)
  let dy = b.at(1) - a.at(1)
  let len = calc.sqrt(dx * dx + dy * dy)
  let (ux, uy) = (dx / len, dy / len)
  let pts = (a,)
  for i in range(1, 2 * n) {
    let t = len * i / (2 * n)
    let s = if calc.rem(i, 2) == 1 { amp } else { -amp }
    pts.push((a.at(0) + ux * t - uy * s, a.at(1) + uy * t + ux * s))
  }
  pts.push(b)
  cetz.draw.line(..pts, stroke: 0.6pt + col)
}
// 床（線と、斜めの短い線）
#let floor-line(x0, x1, y) = {
  import cetz.draw: *
  line((x0, y), (x1, y), stroke: 1pt + c.sub)
  let n = int((x1 - x0) / 0.22)
  for k in range(n) {
    let x = x0 + 0.16 + k * 0.22
    line((x, y), (x - 0.09, y - 0.12), stroke: 0.4pt + c.sub)
  }
}

// ── 第1章 ─────────────────────────────────────────────
// 図1.1：上は、となりどうしと床にばねでつないだおもりの列。下は、間隔を細かくした極限の場 φ(x)。
// どちらも高さは 0.5 sin(2πx/8)
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let H(x) = 0.5 * calc.sin(2 * calc.pi * x / 8)
  let yf = -1.35
  floor-line(-0.4, 8.4, yf)
  line((-0.4, 0), (8.4, 0), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  for j in range(9) {
    zig((j, yf), (j, H(j) - 0.12))
    if j < 8 { zig((j + 0.12, H(j)), (j + 0.88, H(j + 1)), n: 4) }
  }
  for j in range(9) { circle((j, H(j)), radius: 0.13, fill: c.blue, stroke: none) }
  content((6, 0.06), anchor: "south", lab(size: 8.5pt, fill: c.blue)[おもり])
  content((8.55, -0.02), anchor: "west", lab(size: 8.5pt, fill: c.sub)[高さ0])
  content((8.55, -0.75), anchor: "west", lab(size: 8.5pt, fill: c.sub)[床へのばね])
  content((3.0, 0.72), anchor: "south", lab(size: 8.5pt, fill: c.sub)[となりとのばね])
  // 下：場
  let yb = -2.75
  line((-0.4, yb), (8.4, yb), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((8.5, yb), anchor: "west", lab(size: 8.5pt, fill: c.sub)[場所 $x$])
  curve(x => (x, yb + H(x)), 0, 8, n: 120, stroke: 1.6pt + c.blue)
  arr((2, yb), (2, yb + H(2) - 0.03), color: c.sub, w: 0.7pt, s: 0.4)
  content((2, yb - 0.12), anchor: "north", lab(size: 8.5pt)[場の値 $phi$])
  content((5.2, yb + 0.42), anchor: "west", lab(size: 8.5pt, fill: c.blue)[間隔をうんと細かくすると])
})

// 図1.2：おもり2つ。A だけ1（左）＝ そろう形の半分（中）＋ 逆の形の半分（右）
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sy = 0.9
  let yf = -1.35
  let panel(ox, a, b, la, lb, title, om) = {
    floor-line(ox - 0.35, ox + 1.75, yf)
    line((ox - 0.35, 0), (ox + 1.75, 0), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
    zig((ox, yf), (ox, a * sy - 0.13))
    zig((ox + 1.4, yf), (ox + 1.4, b * sy - 0.13))
    zig((ox + 0.13, a * sy), (ox + 1.27, b * sy), n: 5)
    circle((ox, a * sy), radius: 0.14, fill: c.blue, stroke: none)
    circle((ox + 1.4, b * sy), radius: 0.14, fill: c.blue, stroke: none)
    content((ox - 0.22, a * sy + 0.08), anchor: "east", lab(size: 9pt)[#la])
    content((ox + 1.62, b * sy + 0.08), anchor: "west", lab(size: 9pt)[#lb])
    content((ox, yf - 0.2), anchor: "north", lab(size: 8.5pt, fill: c.sub)[A])
    content((ox + 1.4, yf - 0.2), anchor: "north", lab(size: 8.5pt, fill: c.sub)[B])
    content((ox + 0.7, 1.3), anchor: "south", text(size: 9pt, weight: "bold", title))
    content((ox + 0.7, yf - 0.65), anchor: "north", lab(size: 8.5pt)[#om])
  }
  panel(0, 1, 0, [$1$], [$0$], [A だけ上げる], [形が定まらない])
  content((3.05, -0.1), text(size: 14pt)[$=$])
  panel(4.7, 0.5, 0.5, [$1 / 2$], [$1 / 2$], [そろう形], [角振動数 $1$])
  content((7.8, -0.1), text(size: 14pt)[$+$])
  panel(9.4, 0.5, -0.5, [$1 / 2$], [$-1 / 2$], [逆の形], [角振動数 $1.73$])
})

// 図1.3：輪（長さ 2π）を切り開いて描いた波の形 k = 0, 1, 2（m = 1）と、同じ時間に針が回る角 60°・85°・134°
#let om(k) = calc.sqrt(k * k + 1)
#let fig13 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.0
  let A = 0.42
  for (r, k) in (0, 1, 2).enumerate() {
    let y = -r * 1.3
    content((-0.35, y), anchor: "east", lab(size: 9.5pt)[$k = #k$])
    line((0, y), (2 * calc.pi * sx, y), stroke: 0.5pt + c.sub)
    for q in (0, 1) { line((q * 2 * calc.pi * sx, y - 0.5), (q * 2 * calc.pi * sx, y + 0.5), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted")) }
    for f in (0.5, -0.5, -1.0) {
      curve(x => (x * sx, y + A * f * calc.cos(k * x)), 0, 2 * calc.pi, n: 100, stroke: 0.7pt + c.blue.lighten(55%))
    }
    curve(x => (x * sx, y + A * calc.cos(k * x)), 0, 2 * calc.pi, n: 100, stroke: 1.6pt + c.blue)
    // 時計：真上から、時計回りに ω × 60°
    let cx = 7.7
    let R = 0.46
    let th = om(k) * 60deg
    let n = 24
    line((cx, y), ..range(n + 1).map(i => (cx + R * calc.sin(th * i / n), y + R * calc.cos(th * i / n))), close: true, fill: c.blue-l, stroke: none)
    circle((cx, y), radius: R, stroke: 0.7pt + c.sub)
    line((cx, y), (cx, y + R), stroke: 0.5pt + c.sub)
    arr((cx, y), (cx + R * calc.sin(th), y + R * calc.cos(th)), color: c.blue, w: 1.3pt, s: 0.45)
    content((8.45, y), anchor: "west", lab(size: 9pt)[#(([$omega = 1$], [$omega = sqrt(2) = 1.41$], [$omega = sqrt(5) = 2.24$]).at(r))])
  }
  content((calc.pi, -3.3), anchor: "north", lab(size: 8.5pt, fill: c.sub)[輪をひと回り（長さ $2 pi$）])
  content((7.7, -3.3), anchor: "north", lab(size: 8.5pt, fill: c.sub)[揺れの速さ])
})

// ── 第2章 ─────────────────────────────────────────────
// 図2.1：3つの波の形の段（m = 1、k = 0, 1, 2）。いちばん下は ω/2（赤の破線）、間隔は ω
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sy = 0.72
  let top = 5.8
  line((0, 0), (0, top * sy + 0.25), stroke: 0.6pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, top * sy + 0.32), anchor: "south", lab(size: 8.5pt, fill: c.sub)[エネルギー])
  for v in (0, 1, 2, 3, 4, 5) {
    line((-0.06, v * sy), (0.06, v * sy), stroke: 0.5pt + c.sub)
    content((-0.14, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#v$])
  }
  line((0, 0), (10.6, 0), stroke: 0.5pt + c.sub)
  for (i, k) in (0, 1, 2).enumerate() {
    let x0 = 0.8 + i * 3.35
    let w = om(k)
    let n = 0
    while (n + 0.5) * w <= top {
      let y = (n + 0.5) * w * sy
      line((x0, y), (x0 + 1.7, y), stroke: if n == 0 { (paint: c.red, thickness: 1.4pt, dash: "dashed") } else { 1.4pt + c.blue })
      content((x0 + 1.8, y), anchor: "west", lab(size: 8pt, fill: c.sub)[#n 段目])
      n += 1
    }
    content((x0 + 0.85, -0.12), anchor: "north", lab(size: 9pt)[$k = #k$])
    content((x0 + 0.85, -0.55), anchor: "north", lab(size: 8.5pt, fill: c.blue)[1段の高さ #(([$1$], [$1.41$], [$2.24$]).at(i))])
  }
  // k = 1 の1段目と2段目のあいだで、上げる・下げる
  let x0 = 0.8 + 3.35
  let (ya, yb) = (1.5 * om(1) * sy, 2.5 * om(1) * sy)
  arr((x0 + 0.5, ya + 0.05), (x0 + 0.5, yb - 0.05), color: c.orange, w: 1.3pt, s: 0.5)
  content((x0 + 0.4, (ya + yb) / 2), anchor: "east", lab(size: 8.5pt, fill: c.orange)[$hat(a)^dagger$])
  arr((x0 + 1.2, yb - 0.05), (x0 + 1.2, ya + 0.05), color: c.green, w: 1.3pt, s: 0.5)
  content((x0 + 1.3, (ya + yb) / 2), anchor: "west", lab(size: 8.5pt, fill: c.green)[$hat(a)$])
})

// 図2.2：波の形を箱、粒子を玉で描く。k = 1 に2つ、k = −2 に1つ
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let bw = 1.35
  let bh = 0.85
  let gap = 1.65
  let occ = (1, 0, 0, 2, 0)
  let es = ([$2.24$], [$1.41$], [$1$], [$1.41$], [$2.24$])
  for (j, k) in (-2, -1, 0, 1, 2).enumerate() {
    let x = j * gap
    rect((x, 0), (x + bw, bh), radius: 0.08, stroke: 0.8pt + c.sub, fill: c.blue-l)
    let nb = occ.at(j)
    for b in range(nb) {
      circle((x + bw / 2 + (b - (nb - 1) / 2) * 0.42, bh / 2), radius: 0.16, fill: c.blue, stroke: none)
    }
    content((x + bw / 2, bh + 0.12), anchor: "south", lab(size: 9pt)[$k = #k$])
    content((x + bw / 2, -0.12), anchor: "north", lab(size: 8.5pt, fill: c.sub)[#es.at(j)])
  }
  content((-0.15, -0.1), anchor: "north-east", lab(size: 8.5pt, fill: c.sub, al: right, w: 1.7cm)[1つ分の\ エネルギー])
  let xr = 5 * gap + 0.05
  content((xr, bh / 2 + 0.02), anchor: "west", lab(size: 9pt, al: left, w: 3.6cm)[粒子 3つ\ エネルギー $5.06$\ 運動量 $1 + 1 - 2 = 0$])
})

// ── 第3章 ─────────────────────────────────────────────
// 図3.1：複素数の値の平面で、値の点の動き。時計回り・反時計回り・往復
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let panel(ox, kind, title, note) = {
    line((ox - 1.3, 0), (ox + 1.3, 0), stroke: 0.5pt + c.sub)
    line((ox, -1.3), (ox, 1.3), stroke: 0.5pt + c.sub)
    if kind < 2 {
      circle((ox, 0), radius: 0.9, stroke: 1pt + c.blue)
      let s = if kind == 0 { 1 } else { -1 }
      circle((ox + 0.9 * calc.cos(40deg), 0.9 * calc.sin(40deg)), radius: 0.1, fill: c.blue, stroke: none)
      let (a1, a2) = if kind == 0 { (30deg, -40deg) } else { (50deg, 120deg) }
      let n = 24
      let rr = 1.12
      let pts = range(n + 1).map(i => (ox + rr * calc.cos(a1 + (a2 - a1) * i / n), rr * calc.sin(a1 + (a2 - a1) * i / n)))
      line(..pts.slice(0, n - 1), stroke: 1.2pt + c.sub)
      arr(pts.at(n - 2), pts.at(n), color: c.sub, w: 1.2pt, s: 0.55)
    } else {
      line((ox - 0.9, 0), (ox + 0.9, 0), stroke: 2.4pt + c.blue.lighten(45%))
      circle((ox + 0.7, 0), radius: 0.1, fill: c.blue, stroke: none)
      arr((ox - 0.45, 0.24), (ox + 0.5, 0.24), color: c.sub, w: 1.1pt, s: 0.5)
      arr((ox + 0.45, -0.24), (ox - 0.5, -0.24), color: c.sub, w: 1.1pt, s: 0.5)
    }
    content((ox, 1.42), anchor: "south", text(size: 9pt, weight: "bold", title))
    content((ox, -1.45), anchor: "north", lab(size: 8.5pt, w: 3cm)[#note])
  }
  panel(0, 0, [時計回り], [電荷は正\ エネルギーは正])
  panel(4.2, 1, [反時計回り], [電荷は負\ エネルギーは正])
  panel(8.4, 2, [往復（実数の場）], [電荷は0\ エネルギーは正])
})


// 図3.2：同じ波数での粒子と反粒子。段の高さは同じで、電荷は逆。
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for (x, title) in ((0, [粒子　電荷 ＋1]), (6.2, [反粒子　電荷 −1])) {
    content((x, 2.32), lab(fill: c.blue, title))
    for n in range(3) {
      let y = n * 0.86
      line((x - 1.04, y), (x + 1.04, y), stroke: 1.25pt + c.blue)
      content((x - 1.24, y), anchor: "east", lab(fill: c.sub)[#n 個])
    }
    arr((x - 0.58, 0.09), (x - 0.58, 0.78), color: c.orange, w: 1.55pt)
    content((x - 0.38, 0.43), anchor: "west", lab(fill: c.orange)[生成])
    arr((x + 0.58, 1.63), (x + 0.58, 0.94), color: c.green, w: 1.55pt)
    content((x + 0.38, 1.29), anchor: "east", lab(fill: c.green)[消滅])
  }
  line((2.38, 0), (2.68, 0), (2.68, 0.86), (2.38, 0.86), stroke: 0.8pt + c.sub)
  content((2.2, 0.43), anchor: "east", lab()[$omega_bold(k)$])
})

// 図3.3：エネルギーと運動量（m = 1）。下の枝の点から、原点をはさんで反対の、上の枝の点へ
#let fig33 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.62
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-3.3 * s, 0), (3.5 * s, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -3.6 * s), (0, 3.8 * s), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.6 * s, 0), anchor: "west", lab(size: 8.5pt, fill: c.sub)[運動量])
  content((0, 3.9 * s), anchor: "south", lab(size: 8.5pt, fill: c.sub)[エネルギー])
  curve(k => (k * s, calc.sqrt(k * k + 1) * s), -3.1, 3.1, stroke: 1.4pt + c.blue)
  curve(k => (k * s, -calc.sqrt(k * k + 1) * s), -3.1, 3.1, stroke: (paint: c.sub, thickness: 1pt, dash: "dashed"))
  line((-0.06, s), (0.06, s), stroke: st)
  content((-0.12, s - 0.2), anchor: "east", lab(size: 8.5pt, fill: c.sub)[$m$])
  let k0 = 1.6
  let w0 = calc.sqrt(k0 * k0 + 1)
  line((-k0 * s * 0.92, -w0 * s * 0.92), (k0 * s * 0.92, w0 * s * 0.92), stroke: (paint: c.orange, thickness: 1.1pt, dash: "dotted"), mark: (end: "stealth", fill: c.orange, scale: 0.5))
  circle((k0 * s, w0 * s), radius: 0.09, fill: c.blue, stroke: none)
  circle((-k0 * s, -w0 * s), radius: 0.09, fill: white, stroke: 1pt + c.sub)
  content((k0 * s + 0.22, w0 * s - 0.08), anchor: "north-west", lab(size: 8.5pt, fill: c.blue, al: left, w: 3.2cm)[この波が作る反粒子\ $(bold(k), +omega)$])
  content((-k0 * s - 0.22, -w0 * s + 0.1), anchor: "south-east", lab(size: 8.5pt, fill: c.sub, al: right, w: 3.6cm)[マイナスの振動数の波\ $(-bold(k), -omega)$ に見える])
  content((-3.1 * s - 0.1, 3.1 * s), anchor: "east", lab(size: 8.5pt, fill: c.blue, al: right, w: 2.8cm)[粒子も反粒子も、\ 上の線に乗る])
})

// ── 第4章 ─────────────────────────────────────────────
// 図4.1：進む向き k と、横の2つの揺れる向き。前後（進む向き）には揺れない
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  line((-0.4, 0), (7.0, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  curve(t => (t, 0.85 * calc.sin(t * 2.0)), 0, 6.28, n: 140, stroke: 1pt + c.blue.lighten(35%))
  for i in range(1, 13) {
    let t = i * 0.5
    let y = 0.85 * calc.sin(t * 2.0)
    if calc.abs(y) > 0.2 { arr((t, 0), (t, y), color: c.blue.lighten(35%), w: 0.7pt, s: 0.32) }
  }
  arr((0, 0), (0, 1.45), color: c.blue, w: 1.5pt, s: 0.6)
  content((-0.12, 1.4), anchor: "east", lab(size: 9pt, fill: c.blue)[横の向き1])
  arr((0, 0), (-0.95, -0.8), color: c.blue, w: 1.5pt, s: 0.6)
  content((-1.05, -0.85), anchor: "north-east", lab(size: 9pt, fill: c.blue)[横の向き2])
  arr((7.0, 0), (8.2, 0), color: c.sub, w: 1.5pt, s: 0.6)
  content((8.3, 0), anchor: "west", lab(size: 9pt)[進む向き $bold(k)$])
  // 前後には揺れない
  let yb = -1.45
  line((3.1, yb), (4.7, yb), stroke: 1.2pt + c.red, mark: (start: "stealth", end: "stealth", fill: c.red, scale: 0.5))
  line((3.72, yb - 0.2), (4.08, yb + 0.2), stroke: 1.4pt + c.red)
  line((3.72, yb + 0.2), (4.08, yb - 0.2), stroke: 1.4pt + c.red)
  content((4.85, yb), anchor: "west", lab(size: 9pt, fill: c.red)[前後には揺れない])
})

// 図4.2：光を出す速さ。光子が n 個ある波の形へ、n + 1 に比例（1 が自然放出、n が誘導放出）
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sy = 0.52
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, 0), (6.6, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 4.5 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((-0.4, 4.7 * sy), anchor: "south-west", lab(size: 8.5pt, fill: c.sub)[光を出す速さ（光子0個のときを1とする）])
  content((6.7, 0), anchor: "west", lab(size: 8.5pt, fill: c.sub)[すでにある光子の数 $n$])
  for v in (1, 2, 3, 4) {
    line((-0.06, v * sy), (0.06, v * sy), stroke: st)
    content((-0.14, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#v$])
  }
  for n in range(4) {
    let x = 0.7 + n * 1.45
    rect((x, 0), (x + 0.8, sy), fill: c.orange, stroke: none)
    if n > 0 { rect((x, sy), (x + 0.8, (n + 1) * sy), fill: c.blue, stroke: none) }
    content((x + 0.4, -0.12), anchor: "north", lab(size: 8.5pt)[$#n$])
  }
  line((6.05, 0.5 * sy), (6.75, 0.95 * sy), stroke: 0.6pt + c.orange)
  content((6.85, 1.0 * sy), anchor: "west", lab(size: 8.5pt, fill: c.orange)[いつもある $1$（自然放出）])
  line((6.05, 2.7 * sy), (6.75, 2.7 * sy), stroke: 0.6pt + c.blue)
  content((6.85, 2.7 * sy), anchor: "west", lab(size: 8.5pt, fill: c.blue)[$n$ の分（誘導放出）])
})

// 図4.3：真空で、1つの波の形の電場を何度も測ったときの、値の出やすさ（つりがね形 e^{−x²}。広がりは 1/√2）
#let fig43 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.35
  let sy = 2.1
  let st = (paint: c.sub, thickness: 0.5pt)
  let g(x) = calc.exp(-x * x)
  let n = 100
  line((-2.6 * sx, 0), ..range(n + 1).map(i => { let x = -2.6 + 5.2 * i / n; (x * sx, g(x) * sy) }), (2.6 * sx, 0), close: true, fill: c.red-l, stroke: none)
  curve(x => (x * sx, g(x) * sy), -2.6, 2.6, n: 140, stroke: 1.5pt + c.red)
  line((-2.9 * sx, 0), (3.0 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.05 * sx, 0), anchor: "west", lab(size: 8.5pt, fill: c.sub)[電場の値])
  line((0, 0), (0, sy + 0.35), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  content((0, -0.12), anchor: "north", lab(size: 8.5pt)[平均は $0$])
  content((0, sy + 0.42), anchor: "south", lab(size: 8.5pt, fill: c.sub)[もし「いつも $0$」なら、この線だけになる])
  let sg = 1 / calc.sqrt(2)
  line((-sg * sx, g(sg) * sy), (sg * sx, g(sg) * sy), stroke: 1pt + c.red, mark: (start: "stealth", end: "stealth", fill: c.red, scale: 0.45))
  content((sg * sx + 0.25, g(sg) * sy + 0.12), anchor: "west", lab(size: 8.5pt, fill: c.red)[広がりは $0$ でない])
})

// ── 第5章 ─────────────────────────────────────────────
// 図5.1：陽電子の1つの状態の段。左：第2章の決まりのまま（底がない）。右：入れかえるとマイナス（0 と +E だけ）
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sy = 0.54
  let st = (paint: c.sub, thickness: 0.5pt)
  let axis(ox) = {
    line((ox, -3.9 * sy), (ox, 1.75 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((ox, 1.85 * sy), anchor: "south", lab(size: 8.5pt, fill: c.sub)[エネルギー])
  }
  axis(0)
  for n in range(4) {
    let y = -n * sy
    line((0.4, y), (2.3, y), stroke: 1.5pt + c.red)
    content((-0.14, y), anchor: "east", lab(size: 8.5pt, fill: c.sub)[#(([$0$], [$-E_p$], [$-2 E_p$], [$-3 E_p$]).at(n))])
    content((2.42, y), anchor: "west", lab(size: 8.5pt)[$#n$ 個])
  }
  for n in range(3) { arr((1.35, -n * sy - 0.05), (1.35, -(n + 1) * sy + 0.05), color: c.orange, w: 1.2pt, s: 0.48) }
  content((1.2, -0.5 * sy), anchor: "east", lab(size: 8.5pt, fill: c.orange)[作る])
  content((1.35, -3.25 * sy), anchor: "north", lab(size: 9pt, fill: c.red)[$dots.v$])
  content((1.75, -3.45 * sy), anchor: "north-west", lab(size: 8.5pt, fill: c.red)[底がない])
  content((1.35, -4.4 * sy), anchor: "north", text(size: 9pt, weight: "bold")[第2章の決まりのまま])
  let ox = 6.4
  axis(ox)
  line((ox + 0.4, 0), (ox + 2.3, 0), stroke: 1.5pt + c.blue)
  line((ox + 0.4, sy), (ox + 2.3, sy), stroke: 1.5pt + c.blue)
  content((ox - 0.14, 0), anchor: "east", lab(size: 8.5pt, fill: c.sub)[$0$])
  content((ox - 0.14, sy), anchor: "east", lab(size: 8.5pt, fill: c.sub)[$+E_p$])
  content((ox + 2.42, 0), anchor: "west", lab(size: 8.5pt)[$0$ 個])
  content((ox + 2.42, sy), anchor: "west", lab(size: 8.5pt)[$1$ 個])
  arr((ox + 1.35, 0.05), (ox + 1.35, sy - 0.05), color: c.orange, w: 1.2pt, s: 0.48)
  content((ox + 1.2, 0.5 * sy), anchor: "east", lab(size: 8.5pt, fill: c.orange)[作る])
  content((ox + 1.45, -0.35 * sy), anchor: "north", lab(size: 8.5pt, fill: c.blue, w: 3cm)[底があり、\ 2個めの段はない])
  content((ox + 1.35, -4.4 * sy), anchor: "north", text(size: 9pt, weight: "bold")[入れかえるとマイナス])
})

// 図5.2：左：電子で埋まった海と穴（第50巻）。右：真空の上の電子と陽電子（この章）
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, -1.8), (0, 1.75), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 1.82), anchor: "south", lab(size: 8.5pt, fill: c.sub)[エネルギー])
  rect((0.3, 0.4), (3.1, 1.55), fill: c.gray-l, stroke: none)
  rect((0.3, -1.65), (3.1, -0.4), fill: c.blue-l, stroke: none)
  line((0.3, 0.4), (3.1, 0.4), stroke: 0.7pt + c.sub)
  line((0.3, -0.4), (3.1, -0.4), stroke: 0.7pt + c.sub)
  content((-0.14, 0.4), anchor: "east", lab(size: 8.5pt, fill: c.sub)[$m$])
  content((-0.14, -0.4), anchor: "east", lab(size: 8.5pt, fill: c.sub)[$-m$])
  for i in range(6) {
    for j in range(3) {
      let p = (0.53 + i * 0.47, -0.64 - j * 0.38)
      if i == 5 and j == 1 {
        circle(p, radius: 0.11, fill: white, stroke: 1pt + c.red)
      } else {
        circle(p, radius: 0.11, fill: c.blue, stroke: none)
      }
    }
  }
  circle((1.5, 0.95), radius: 0.11, fill: c.blue, stroke: none)
  content((1.72, 0.95), anchor: "west", lab(size: 8.5pt, fill: c.blue)[電子])
  line((3.0, -1.02), (3.25, -1.02), stroke: 0.6pt + c.red)
  content((3.3, -1.02), anchor: "west", lab(size: 8.5pt, fill: c.red, al: left, w: 1.3cm)[穴が\ 陽電子])
  content((1.7, -2.0), anchor: "north", text(size: 9pt, weight: "bold")[埋まった海（第50巻）])
  let ox = 7.0
  line((ox, -1.8), (ox, 1.75), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((ox, 1.82), anchor: "south", lab(size: 8.5pt, fill: c.sub)[エネルギー])
  line((ox + 0.3, -1.0), (ox + 3.5, -1.0), stroke: (paint: c.red, thickness: 1.5pt, dash: "dashed"))
  content((ox + 1.9, -1.12), anchor: "north", lab(size: 8.5pt, fill: c.red)[真空（どちらも0個）])
  content((ox - 0.14, -1.0), anchor: "east", lab(size: 8.5pt, fill: c.sub)[$0$])
  content((ox - 0.14, 0.45), anchor: "east", lab(size: 8.5pt, fill: c.sub)[$+E_p$])
  for (x, t) in ((0.3, [電子 $1$ 個]), (2.1, [陽電子 $1$ 個])) {
    line((ox + x, 0.45), (ox + x + 1.4, 0.45), stroke: 1.5pt + c.blue)
    arr((ox + x + 0.7, -0.94), (ox + x + 0.7, 0.39), color: c.orange, w: 1.2pt, s: 0.5)
    content((ox + x + 0.7, 0.58), anchor: "south", lab(size: 8.5pt, fill: c.blue)[#t])
  }
  content((ox + 1.9, -2.0), anchor: "north", text(size: 9pt, weight: "bold")[海のない真空（この章）])
})

// ── 第6章 ─────────────────────────────────────────────
// 図6.1：A から B への折れ線の道（灰）と、まっすぐな道（青）。横が時刻、縦が位置
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let sx = 1.15
  let sy = 0.82
  let N = 6
  line((-0.3, 0), (N * sx + 0.7, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((-0.3, 0), (-0.3, 3.3 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((N * sx + 0.78, 0), anchor: "west", lab(size: 8.5pt, fill: c.sub)[時刻])
  content((-0.3, 3.38 * sy), anchor: "south", lab(size: 8.5pt, fill: c.sub)[位置])
  for j in range(N + 1) { line((j * sx, 0), (j * sx, 3.2 * sy), stroke: (paint: c.sub.lighten(45%), thickness: 0.4pt, dash: "dotted")) }
  let paths = (
    (0.8, 1.9, 1.3, 2.6, 2.1, 3.0, 2.5),
    (0.8, 0.4, 1.5, 0.8, 2.3, 1.7, 2.5),
    (0.8, 1.5, 2.7, 2.0, 1.1, 1.9, 2.5),
  )
  for pth in paths {
    line(..range(N + 1).map(j => (j * sx, pth.at(j) * sy)), stroke: 0.9pt + c.sub)
    for j in range(1, N) { circle((j * sx, pth.at(j) * sy), radius: 0.05, fill: c.sub, stroke: none) }
  }
  line((0, 0.8 * sy), (N * sx, 2.5 * sy), stroke: 1.8pt + c.blue)
  circle((0, 0.8 * sy), radius: 0.09, fill: c.ink, stroke: none)
  circle((N * sx, 2.5 * sy), radius: 0.09, fill: c.ink, stroke: none)
  content((-0.42, 0.8 * sy), anchor: "east", lab(size: 10pt)[A])
  content((N * sx + 0.18, 2.5 * sy), anchor: "west", lab(size: 10pt)[B])
  content((N * sx + 0.7, 1.4), anchor: "west", lab(size: 8.5pt, fill: c.blue, al: left)[青：作用が停留する道])
  content((N * sx + 0.7, 0.92), anchor: "west", lab(size: 8.5pt, fill: c.sub, al: left)[灰：ほかの道の例])
})

// 図6.2：上：ずれ h = 0, ½, 1, 3/2, 2 の矢印（角は 180° × h²）。下：h = −2.2〜2.2 を 0.1 ごとに、頭としっぽでつないだもの
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let hs = (0, 0.5, 1, 1.5, 2)
  let names = ([$0$], [$1 / 2$], [$1$], [$3 / 2$], [$2$])
  let degs = ([$0 degree$], [$45 degree$], [$180 degree$], [$405 degree$], [$720 degree$])
  let difs = ([$+45 degree$], [$+135 degree$], [$+225 degree$], [$+315 degree$])
  let gap = 2.35
  let R = 0.45
  content((-1.05, 0), anchor: "east", lab(size: 8.5pt)[矢印の向き])
  content((-1.05, 0.85), anchor: "east", lab(size: 8.5pt)[ふくらみ $h$])
  for (i, h) in hs.enumerate() {
    let x = i * gap
    let th = 180deg * h * h
    let col = if h <= 1 { c.blue } else { c.sub }
    circle((x, 0), radius: R, stroke: 0.6pt + c.sub.lighten(30%))
    line((x, 0), (x + R, 0), stroke: (paint: c.sub.lighten(30%), thickness: 0.5pt, dash: "dotted"))
    arr((x, 0), (x + R * calc.cos(th), R * calc.sin(th)), color: col, w: 1.6pt, s: 0.55)
    content((x, 0.85), lab(size: 9pt)[#names.at(i)])
    content((x, -R - 0.1), anchor: "north", lab(size: 8.5pt)[#degs.at(i)])
    if i < 4 { content((x + gap / 2, 0.1), anchor: "south", lab(size: 8.5pt, fill: c.red)[#difs.at(i)]) }
  }
  // つないだ矢印。全体を 45° 戻して、横に伸びるように置く
  let sc = 5.0
  let dh = 0.1
  let nmax = 22
  let step(h) = {
    let th = 180deg * h * h - 45deg
    (sc * dh * calc.cos(th), sc * dh * calc.sin(th))
  }
  let pts = ((0, 0),)
  for i in range(-nmax, nmax + 1) {
    let (dx, dy) = step(i * dh)
    let p = pts.last()
    pts.push((p.at(0) + dx, p.at(1) + dy))
  }
  let mid = pts.at(nmax)
  let (mx, my) = ((pts.first().at(0) + pts.last().at(0)) / 2, (pts.first().at(1) + pts.last().at(1)) / 2)
  let (ox, oy) = (3.6 - mx, -2.35 - my)
  let P(p) = (p.at(0) + ox, p.at(1) + oy)
  for i in range(2 * nmax + 1) {
    let h = calc.abs((i - nmax) * dh)
    let inner = h <= 1.0001
    arr(P(pts.at(i)), P(pts.at(i + 1)), color: if inner { c.blue } else { c.sub.lighten(15%) }, w: if inner { 1.5pt } else { 0.8pt }, s: if inner { 0.42 } else { 0.28 })
  }
  content((3.2, -1.35), anchor: "west", lab(size: 8.5pt, fill: c.blue)[まっすぐに近い道：そろって、伸びる])
  content((7.15, -2.5), anchor: "west", lab(size: 8.5pt, fill: c.sub, al: left, w: 3.4cm)[ふくらみの大きい道：\ 巻くだけで、進まない])
})

// 図6.3：残る道の幅（青）と、くらべる相手の大きさ（灰）。横軸は長さ（10倍ごと。10^-16 m 〜 10^-1 m）
#let fig63 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.6
  let X(l) = (l + 16) * sx
  let st = (paint: c.sub, thickness: 0.5pt)
  let yb = -3.0
  line((X(-16.3), yb), (X(-0.9), yb), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  for l in (-15, -12, -9, -6, -3) {
    line((X(l), yb - 0.06), (X(l), 0.5), stroke: (paint: c.sub.lighten(45%), thickness: 0.4pt, dash: "dotted"))
    content((X(l), yb - 0.14), anchor: "north", lab(size: 8.5pt, fill: c.sub)[#(if l == -15 [$10^(-15)$~m] else if l == -12 [$10^(-12)$~m] else if l == -9 [1 nm] else if l == -6 [1 μm] else [1 mm])])
  }
  let rows = (
    ([電子\ （1 ns）], calc.log(3.8e-7), [幅 0.38 μm], -10, [原子の大きさ]),
    ([ちり\ （1 s）], calc.log(3.7e-10), [幅 0.37 nm], -6, [ちりの大きさ]),
    ([1 g の玉\ （1 s）], calc.log(3.7e-16), [幅 $3.7 times 10^(-16)$~m], -2, [玉の大きさ]),
  )
  for (r, (name, w, wt, s, t)) in rows.enumerate() {
    let y = -r * 1.1 - 0.15
    content((X(-16.6), y), anchor: "east", lab(size: 8.5pt, al: right, w: 1.7cm)[#name])
    line((X(w), y), (X(s), y), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"))
    circle((X(w), y), radius: 0.12, fill: c.blue, stroke: none)
    rect((X(s) - 0.1, y - 0.1), (X(s) + 0.1, y + 0.1), fill: c.sub, stroke: none)
    let anc = if r == 2 { "south-west" } else { "south" }
    content((X(w) - (if r == 2 { 0.1 } else { 0 }), y + 0.16), anchor: anc, box(fill: white, inset: 1pt, lab(size: 8.5pt, fill: c.blue)[#wt]))
    content((X(s), y + 0.16), anchor: "south", box(fill: white, inset: 1pt, lab(size: 8.5pt, fill: c.sub)[#t]))
  }
})
