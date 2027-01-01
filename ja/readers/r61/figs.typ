// 読み物 第61巻の図（CeTZ）
// 曲線は式から描く（振り子とファン・デル・ポール振動子は、ここで RK4 で解く）。式と、図に書いた数は checks/check_r61.py で確かめる。
// 色の意味（章をまたいで変えない）：
//   青＝状態の動き（軌道・列）と、安定な落ち着き先　赤＝不安定なものと、行き先の境目　緑＝リミットサイクル
//   橙＝はじめをわずかにずらした動きと、カオスの軌道　紫＝計算して出した量（ふえる速さ・収支・ずれの大きさ・間隔）
// 画像：bif.png は本編 図5.3 と同じもの。stdmap_05.png・stdmap_2.png は本編 図8.2 の画像を、p = 0 がまん中に来るように上下に半分ずらしたもの。
//       lorenz.json は本編 図7.1(a) の軌道。

#import "@preview/cetz:0.5.3"
#import "/template/common/physics.typ": c
#import "/template/common/figs.typ": arr, curve, lab, xy-axes, fplot

#let thin = (paint: c.sub, thickness: 0.5pt)
#let mk(col, s: 0.5) = (end: "stealth", fill: col, scale: s)
#let dot-open(p, r: 0.08) = cetz.draw.circle(p, radius: r, fill: white, stroke: (paint: c.red, thickness: 1.1pt))
#let dot-fill(p, r: 0.08, col: c.blue) = cetz.draw.circle(p, radius: r, fill: col, stroke: none)

// ẋ = f(x)（2次元）を RK4 で解く。返すのは点の並び
#let rk4(f, s0, dt, n) = {
  let out = (s0,)
  let (x, y) = s0
  for i in range(n) {
    let (a1, b1) = f(x, y)
    let (a2, b2) = f(x + dt / 2 * a1, y + dt / 2 * b1)
    let (a3, b3) = f(x + dt / 2 * a2, y + dt / 2 * b2)
    let (a4, b4) = f(x + dt * a3, y + dt * b3)
    x = x + dt / 6 * (a1 + 2 * a2 + 2 * a3 + a4)
    y = y + dt / 6 * (b1 + 2 * b2 + 2 * b3 + b4)
    out.push((x, y))
  }
  out
}

// 折れ線の i 番目の点に、進む向きの矢印を置く
#let arrow-at(pts, i, col, s: 0.5, rev: false) = {
  let (p, q) = (pts.at(i), pts.at(i + 1))
  if rev { (p, q) = (q, p) }
  let (dx, dy) = (q.at(0) - p.at(0), q.at(1) - p.at(1))
  let n = calc.sqrt(dx * dx + dy * dy)
  cetz.draw.line((p.at(0) - dx / n * 0.12, p.at(1) - dy / n * 0.12), (p.at(0) + dx / n * 0.12, p.at(1) + dy / n * 0.12), stroke: (paint: col, thickness: 0.9pt), mark: mk(col, s: s))
}

// ── 見取り図（はじめに 図0.1、おわりに 図0.2）─────────────────
#let map-draw(route: false) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.8pt)
  let m = mk(c.sub)
  let box-at(p, w, h, col, fc, body) = {
    rect((p.at(0) - w, p.at(1) - h), (p.at(0) + w, p.at(1) + h), radius: 0.12, fill: fc, stroke: (paint: col, thickness: 1pt))
    content(p, align(center, par(leading: 0.5em, text(size: 9pt, weight: "bold", fill: col, body))))
  }
  let (x1, x2, x3) = (1.2, 6.05, 11.6)
  let y4 = -2.15
  let y5 = -3.85
  if route {
    let rt = (paint: c.purple.transparentize(50%), thickness: 5pt, cap: "round", join: "round")
    line((x1 + 1.35, 0), (x2 - 1.5, 0), stroke: rt)
    line((x2 + 1.5, 0), (x3 - 1.45, 0), stroke: rt)
    line((x3, -0.75), (x3, y4 + 0.45), stroke: rt)
    line((x3 - 0.6, y4 - 0.45), (8.4, y5 + 0.42), stroke: rt)
    line((x3 + 0.3, y4 - 0.45), (x3 + 0.6, y5 + 0.42), stroke: rt)
    bezier((x2 + 0.7, 0.95), (x2 - 0.7, 0.95), (x2 + 1.0, 1.9), (x2 - 1.0, 1.9), stroke: rt)
  }
  box-at((x1, 0), 1.35, 0.6, c.ink, white, [状態の地図と\ 矢印])
  // 行き先（2つの部屋）
  rect((x2 - 1.5, -0.95), (x2 + 1.5, 0.95), radius: 0.12, fill: white, stroke: (paint: c.ink, thickness: 1pt))
  line((x2 - 1.5, 0), (x2 + 1.5, 0), stroke: (paint: c.line, thickness: 0.7pt))
  content((x2, 0.48), text(size: 9pt, weight: "bold", fill: c.blue)[止まる点])
  content((x2, -0.48), align(center, par(leading: 0.45em, text(size: 9pt, weight: "bold", fill: c.green)[回り続ける輪])))
  box-at((x3, 0), 1.45, 0.75, c.ink, white, [くり返しの規則\ 2倍、4倍、…])
  box-at((x3, y4), 1.1, 0.45, c.orange, c.orange-l, [カオス])
  box-at((7.3, y5), 1.75, 0.42, c.orange, c.orange-l, [細かい層の集まり])
  box-at((12.2, y5), 1.45, 0.42, c.orange, c.orange-l, [島と海])
  // 矢印
  line((x1 + 1.42, 0), (x2 - 1.58, 0), stroke: st, mark: m)
  content(((x1 + x2) / 2 - 0.08, 0.12), anchor: "south", lab(size: 8.5pt)[矢印をたどる])
  line((x2 + 1.58, 0), (x3 - 1.53, 0), stroke: st, mark: m)
  content(((x2 + x3) / 2 + 0.02, 0.12), anchor: "south", lab(size: 8.5pt)[コマ送りにする])
  line((x3, -0.82), (x3, y4 + 0.53), stroke: st, mark: m)
  content((x3 - 0.2, (y4 - 0.35) / 2), anchor: "east", lab(size: 8.5pt)[わずかな違いが育つ])
  line((x3 - 0.6, y4 - 0.52), (8.35, y5 + 0.5), stroke: st, mark: m)
  content((9.2, -2.8), anchor: "east", lab(size: 8.5pt)[縮む世界])
  line((x3 + 0.3, y4 - 0.52), (x3 + 0.6, y5 + 0.5), stroke: st, mark: m)
  content((x3 + 0.62, -2.9), anchor: "west", lab(size: 8.5pt)[縮まない世界])
  // 分岐（行き先から自分にもどる矢印）
  bezier((x2 + 0.7, 1.03), (x2 - 0.7, 1.03), (x2 + 1.0, 1.95), (x2 - 1.0, 1.95), stroke: st, mark: m)
  content((x2, 1.82), anchor: "south", lab(size: 8.5pt)[条件を少し変える（分岐）])
  // 平面の流れだけでは届かない
  let (ax, ay, bx, by) = (x1 + 0.4, -0.72, x3 - 1.2, y4 + 0.05)
  line((ax, ay), (bx, by), stroke: (paint: c.red, thickness: 0.9pt, dash: "dashed"), mark: mk(c.red))
  let (mx, my) = (ax + 0.4 * (bx - ax), ay + 0.4 * (by - ay))
  for s in (1, -1) { line((mx - 0.16, my - s * 0.16), (mx + 0.16, my + s * 0.16), stroke: (paint: c.red, thickness: 1.6pt)) }
  content((mx - 0.75, my - 0.42), anchor: "north", lab(size: 8.5pt, fill: c.red)[平面の流れだけでは届かない])
  if route {
    let tag(p, n) = {
      circle(p, radius: 0.2, fill: c.purple, stroke: none)
      content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
    }
    tag((x1 - 1.05, 0.9), 1)
    tag((x2 - 1.5, -0.95), 2)
    tag((x2 - 1.35, 1.5), 3)
    tag((x3 - 1.35, 1.02), 4)
    tag((x3 + 0.45, -1.22), 5)
    tag((10.2, -3.18), 6)
  }
})
#let figmap = map-draw(route: false)
#let figmap2 = map-draw(route: true)

// ── 第1章 ─────────────────────────────────────────────
// 図1.1：魚の数 x（匹）のふえる速さ 0.5 x (1 − x/1000)（匹/年）と、数直線の上の矢印（長さは速さに比例）
#let G11(x) = 0.5 * x * (1 - x / 1000)
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.0082
  let sy = 0.0115
  let yb = -2.85
  line((-0.3, 0), (1330 * sx, 0), stroke: thin, mark: mk(c.sub, s: 0.4))
  line((0, -165 * sy), (0, 165 * sy), stroke: thin, mark: mk(c.sub, s: 0.4))
  content((0, 165 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[ふえる速さ（匹/年）])
  content((1330 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[魚の数])
  for v in (-100, 100) {
    line((-0.06, v * sy), (0.06, v * sy), stroke: thin)
    content((-0.12, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#v$])
  }
  fplot(G11, 0, 1250, sx: sx, sy: sy, stroke: (paint: c.purple, thickness: 1.3pt))
  for (x, t, an, dy) in ((100, [$45$], "south-east", 0.06), (500, [$125$], "south", 0.12), (900, [$45$], "south-west", 0.06), (1200, [$-120$], "north-east", -0.05)) {
    line((x * sx, G11(x) * sy), (x * sx, yb), stroke: (paint: c.line, thickness: 0.6pt, dash: "dashed"))
    circle((x * sx, G11(x) * sy), radius: 0.07, fill: c.purple, stroke: none)
    content((x * sx + (if an == "south-east" or an == "north-east" { -0.08 } else if an == "south-west" { 0.08 } else { 0 }), G11(x) * sy + dy), anchor: an, lab(size: 8pt, fill: c.purple, t))
  }
  // 数直線
  line((-0.3, yb), (1330 * sx, yb), stroke: (paint: c.sub, thickness: 0.8pt))
  for x in (100, 500, 900, 1200) {
    line((x * sx, yb), (x * sx + G11(x) * 0.0085, yb), stroke: (paint: c.blue, thickness: 2pt), mark: mk(c.blue, s: 0.6))
    line((x * sx, yb - 0.07), (x * sx, yb + 0.07), stroke: thin)
    content((x * sx, yb - 0.16), anchor: "north", lab(size: 8pt, fill: c.sub)[$#x$])
  }
  dot-open((0, yb), r: 0.1)
  dot-fill((1000 * sx, yb), r: 0.1)
  content((0, yb - 0.16), anchor: "north", lab(size: 8pt, fill: c.red)[$0$])
  content((1000 * sx, yb - 0.16), anchor: "north", lab(size: 8pt, fill: c.blue)[$1000$])
  content((0, yb + 0.18), anchor: "south-east", lab(size: 8pt, fill: c.red)[離れる])
  content((1000 * sx, yb + 0.2), anchor: "south", lab(size: 8pt, fill: c.blue)[集まる])
})

// 図1.2：摩擦のある振り子 θ' = ω、ω' = −sin θ − 0.3ω（時間の単位は √(ℓ/g)）。
// 灰の小さな矢印は、その点から動く向き（長さはそろえた）。赤は鞍点 (±π, 0) に入る軌道（時間を逆に進めて求める）。
// 青と橙は、真下（θ = 0）から 8.2 m/s と 8.3 m/s ではじいた軌道（長さ 1 m なので ω = v/√(9.8 × 1)）。
#let BF = 0.3
#let pend(x, y) = (y, -calc.sin(x) - BF * y)
#let pend-rev(x, y) = (-y, calc.sin(x) + BF * y)
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.12
  let sy = 0.7
  let pi = calc.pi
  let (x0, x1, y0, y1) = (-1.3 * pi, 2.45 * pi, -3.1, 3.3)
  let P(p) = (p.at(0) * sx, p.at(1) * sy)
  let inside(p) = p.at(0) >= x0 and p.at(0) <= x1 and p.at(1) >= y0 and p.at(1) <= y1
  let draw-orbit(pts, st) = {
    let cur = ()
    for p in pts {
      if inside(p) { cur.push(P(p)) } else {
        if cur.len() > 1 { line(..cur, stroke: st) }
        cur = ()
      }
    }
    if cur.len() > 1 { line(..cur, stroke: st) }
  }
  rect((x0 * sx, y0 * sy), (x1 * sx, y1 * sy), stroke: (paint: c.sub, thickness: 0.4pt))
  // 矢印の地図
  for i in range(21) {
    for j in range(8) {
      let x = x0 + (x1 - x0) * (i + 0.5) / 21
      let y = y0 + (y1 - y0) * (j + 0.5) / 8
      let (u, v) = pend(x, y)
      let (u, v) = (u * sx, v * sy)
      let n = calc.sqrt(u * u + v * v)
      let q = P((x, y))
      line((q.at(0) - u / n * 0.13, q.at(1) - v / n * 0.13), (q.at(0) + u / n * 0.13, q.at(1) + v / n * 0.13), stroke: (paint: rgb("#a3abb8"), thickness: 0.6pt), mark: (end: "stealth", fill: rgb("#a3abb8"), scale: 0.32))
    }
  }
  line((x0 * sx, 0), (x1 * sx, 0), stroke: thin)
  content((x1 * sx + 0.08, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[角 $theta$])
  content((x0 * sx, y1 * sy + 0.08), anchor: "south-west", lab(size: 8pt, fill: c.sub)[角の変わる速さ $omega$])
  for (k, t) in ((-1, [真上]), (0, [真下]), (1, [真上]), (2, [1回転した真下])) {
    line((k * pi * sx, y0 * sy), (k * pi * sx, y0 * sy + 0.08), stroke: thin)
    content((k * pi * sx, y0 * sy - 0.1), anchor: "north", lab(size: 8pt, fill: if calc.rem(calc.abs(k), 2) == 1 { c.red } else { c.blue }, t))
  }
  // 鞍点に入る軌道
  let ls = (-BF - calc.sqrt(BF * BF + 4)) / 2
  for xs in (-pi, pi) {
    for sg in (1, -1) {
      let pts = rk4(pend-rev, (xs + sg * 0.002, sg * 0.002 * ls), 0.04, 260)
      draw-orbit(pts, (paint: c.red, thickness: 1.2pt))
      let k = range(0, 170).filter(i => inside(pts.at(i))).last()
      arrow-at(pts.map(P), int(k * 0.86), c.red, rev: true)
    }
  }
  // はじいた2つの振り子
  let rt = calc.sqrt(9.8)
  let a = rk4(pend, (0, 8.2 / rt), 0.05, 560)
  let b = rk4(pend, (0, 8.3 / rt), 0.05, 560)
  draw-orbit(a, (paint: c.blue, thickness: 1.1pt))
  draw-orbit(b, (paint: c.orange, thickness: 1.1pt))
  arrow-at(a.map(P), 110, c.blue)
  arrow-at(b.map(P), 108, c.orange)
  for k in (0, 2) { dot-fill((k * pi * sx, 0), r: 0.09) }
  for k in (-1, 1) { dot-open((k * pi * sx, 0), r: 0.09) }
  circle((0, 8.25 / rt * sy), radius: 0.07, fill: c.ink, stroke: none)
  content((0.1, 8.25 / rt * sy + 0.06), anchor: "south-west", lab(size: 8pt)[ここから始める])
  content((0.15 * pi * sx, -1.55 * sy), anchor: "north", box(fill: white, inset: 1.5pt, lab(size: 8pt, fill: c.blue)[8.2 m/s]))
  content((1.5 * pi * sx, 2.0 * sy), anchor: "south", box(fill: white, inset: 1.5pt, lab(size: 8pt, fill: c.orange)[8.3 m/s]))
})

// 図1.3：固定点のそばの4つの型（式は本編 図2.2と同じ）
#let fig13 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.2
  let gap = 3.35
  let ar(ox, p, d, col) = {
    let n = calc.sqrt(d.at(0) * d.at(0) + d.at(1) * d.at(1))
    let u = (d.at(0) / n * 0.11, d.at(1) / n * 0.11)
    let q = (ox + p.at(0) * s, p.at(1) * s)
    line((q.at(0) - u.at(0), q.at(1) - u.at(1)), (q.at(0) + u.at(0), q.at(1) + u.at(1)), stroke: (paint: col, thickness: 0.8pt), mark: mk(col, s: 0.45))
  }
  let frame(ox, title, ex) = {
    rect((ox - s, -s), (ox + s, s), stroke: (paint: c.sub, thickness: 0.4pt))
    content((ox, s + 0.1), anchor: "south", text(size: 9pt, weight: "bold", title))
    content((ox, -s - 0.12), anchor: "north", lab(size: 8pt, fill: c.sub, ex))
  }
  let pl(ox, pts, st) = line(..pts.map(p => (ox + p.at(0) * s, p.at(1) * s)), stroke: st)
  let tb = (paint: c.blue, thickness: 0.8pt)
  // 鞍点 ẋ = x、ẏ = −y
  let ox = 0
  frame(ox, [鞍点], [近づいて、離れる])
  for cc in (0.12, 0.45) {
    for (a, b) in ((1, 1), (1, -1), (-1, 1), (-1, -1)) {
      pl(ox, range(0, 31).map(j => { let u = cc * calc.pow(1 / cc, j / 30); (a * u, b * cc / u) }), tb)
      let u = calc.sqrt(cc)
      ar(ox, (a * u, b * cc / u), (a * u, -b * cc / u), c.blue)
    }
  }
  line((ox - s, 0), (ox + s, 0), stroke: tb)
  line((ox, -s), (ox, s), stroke: (paint: c.red, thickness: 1.2pt))
  for sg in (1, -1) {
    ar(ox, (sg * 0.7, 0), (sg, 0), c.blue)
    ar(ox, (0, sg * 0.7), (0, -sg), c.red)
  }
  dot-open((ox, 0))
  // 結節点 ẋ = −x、ẏ = −2y
  let ox = gap
  frame(ox, [結節点], [回らずに近づく])
  for k in (0.6, 2.4) {
    for kg in (k, -k) {
      let xm = calc.min(1, calc.sqrt(1 / k))
      for sg in (1, -1) {
        pl(ox, range(0, 31).map(j => { let x = sg * xm * j / 30; (x, kg * x * x) }), tb)
        let x = sg * xm * 0.66
        ar(ox, (x, kg * x * x), (-x, -2 * kg * x * x), c.blue)
      }
    }
  }
  line((ox - s, 0), (ox + s, 0), stroke: tb)
  line((ox, -s), (ox, s), stroke: tb)
  for sg in (1, -1) {
    ar(ox, (sg * 0.78, 0), (-sg, 0), c.blue)
    ar(ox, (0, sg * 0.78), (0, -sg), c.blue)
  }
  dot-fill((ox, 0))
  // 渦状点 ẋ = −0.2x − y、ẏ = x − 0.2y
  let ox = 2 * gap
  frame(ox, [渦状点], [回りながら近づく])
  for th0 in (0, calc.pi) {
    pl(ox, range(0, 241).map(j => { let t = j / 240 * 15; let r = 0.95 * calc.exp(-0.2 * t); (r * calc.cos(t + th0), r * calc.sin(t + th0)) }), tb)
    for t in (0.9, 4.0) {
      let r = 0.95 * calc.exp(-0.2 * t)
      let (x, y) = (r * calc.cos(t + th0), r * calc.sin(t + th0))
      ar(ox, (x, y), (-0.2 * x - y, x - 0.2 * y), c.blue)
    }
  }
  dot-fill((ox, 0))
  // 渦心点 ẋ = y、ẏ = −2x
  let ox = 3 * gap
  frame(ox, [渦心点], [まわりを回り続ける])
  for a in (0.22, 0.44, 0.66) {
    pl(ox, range(0, 61).map(j => { let p = 2 * calc.pi * j / 60; (a * calc.cos(p), calc.sqrt(2) * a * calc.sin(p)) }), tb)
    let (x, y) = (a * calc.cos(0.6), calc.sqrt(2) * a * calc.sin(0.6))
    ar(ox, (x, y), (y, -2 * x), c.blue)
  }
  dot-fill((ox, 0), r: 0.06)
})

// ── 第2章 ─────────────────────────────────────────────
// 図2.1：左は摩擦のない小さな揺れ（単振動 ẍ + x = 0 の円）。右はファン・デル・ポール振動子（μ = 0.3）。
// 内側 (0.5, 0)、外側 (3.5, 0) から始めた軌道と、十分たったあとの1周（リミットサイクル）。
#let VMU = 0.3
#let vdp(x, y) = (y, VMU * (1 - x * x) * y - x)
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.5
  let ax(ox, t) = {
    line((ox - 3.9 * s, 0), (ox + 4.0 * s, 0), stroke: thin, mark: mk(c.sub, s: 0.4))
    line((ox, -3.7 * s), (ox, 3.8 * s), stroke: thin, mark: mk(c.sub, s: 0.4))
    content((ox + 4.0 * s + 0.05, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[振れ])
    content((ox, 3.8 * s + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[速度])
    content((ox, -3.7 * s - 0.15), anchor: "north", lab(size: 8.5pt, t))
  }
  ax(0, [摩擦のない振り子])
  for r in (0.7, 1.4, 2.1, 2.8, 3.4) {
    circle((0, 0), radius: r * s, stroke: (paint: c.blue, thickness: 0.8pt))
    let p = 0.8
    arrow-at(((r * s * calc.cos(p), r * s * calc.sin(p)), (r * s * calc.cos(p - 0.05), r * s * calc.sin(p - 0.05))), 0, c.blue, s: 0.45)
  }
  let ox = 6.6
  ax(ox, [時計や心臓の仲間])
  let Q(p) = (ox + p.at(0) * s, p.at(1) * s)
  let a = rk4(vdp, (0.5, 0), 0.05, 420)
  let b = rk4(vdp, (3.5, 0), 0.05, 300)
  let l = rk4(vdp, (2.0009, 0), 0.05, 127)
  line(..a.map(Q), stroke: (paint: c.blue, thickness: 0.8pt))
  line(..b.map(Q), stroke: (paint: c.blue, thickness: 0.8pt))
  line(..l.map(Q), stroke: (paint: c.green, thickness: 2pt))
  arrow-at(a.map(Q), 40, c.blue, s: 0.45)
  arrow-at(a.map(Q), 160, c.blue, s: 0.45)
  arrow-at(b.map(Q), 20, c.blue, s: 0.45)
  arrow-at(l.map(Q), 112, c.green, s: 0.55)
  dot-open((ox, 0), r: 0.07)
  dot-fill(Q((0.5, 0)), r: 0.055)
  dot-fill(Q((3.5, 0)), r: 0.055)
})

// 図2.2：1周でもらう分 A²/2 と失う分 A⁴/8。A = 2 でつり合う
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.9
  let sy = 0.62
  let g(a) = a * a / 2
  let l(a) = a * a * a * a / 8
  // もうけ・損の部分をうすくぬる
  line(..range(0, 41).map(i => { let a = 2 * i / 40; (a * sx, g(a) * sy) }), ..range(0, 41).map(i => { let a = 2 - 2 * i / 40; (a * sx, l(a) * sy) }), close: true, fill: c.blue-l, stroke: none)
  line(..range(0, 21).map(i => { let a = 2 + 0.62 * i / 20; (a * sx, l(a) * sy) }), ..range(0, 21).map(i => { let a = 2.62 - 0.62 * i / 20; (a * sx, g(a) * sy) }), close: true, fill: c.red-l, stroke: none)
  xy-axes(x1: 2.75, y1: 5.6, sx: sx, sy: sy, xt: (1,), yt: (2, 4), xl: [振れの大きさ $A$], yl: [1周でもらう分・失う分])
  fplot(g, 0, 2.62, sx: sx, sy: sy, stroke: (paint: c.purple, thickness: 1.4pt))
  fplot(l, 0, 2.62, sx: sx, sy: sy, stroke: (paint: c.purple, thickness: 1.4pt, dash: "dashed"))
  content((2.62 * sx + 0.1, g(2.62) * sy), anchor: "west", lab(size: 8.5pt, fill: c.purple)[もらう分 $A^2 \/ 2$])
  content((2.62 * sx + 0.1, l(2.62) * sy), anchor: "west", lab(size: 8.5pt, fill: c.purple)[失う分 $A^4 \/ 8$])
  content((1.32 * sx, 1.5 * sy), anchor: "south-east", lab(size: 8.5pt, fill: c.blue)[もうけ])
  content((2.45 * sx, 3.72 * sy), lab(size: 8.5pt, fill: c.red)[損])
  line((2 * sx, 2 * sy), (2 * sx, 0), stroke: (paint: c.line, thickness: 0.7pt, dash: "dashed"))
  dot-fill((2 * sx, 2 * sy), r: 0.09, col: c.green)
  line((0.3 * sx, 0), (0.75 * sx, 0), stroke: (paint: c.blue, thickness: 2pt), mark: mk(c.blue, s: 0.6))
  line((1.25 * sx, 0), (1.8 * sx, 0), stroke: (paint: c.blue, thickness: 2pt), mark: mk(c.blue, s: 0.6))
  line((2.65 * sx, 0), (2.2 * sx, 0), stroke: (paint: c.blue, thickness: 2pt), mark: mk(c.blue, s: 0.6))
  dot-open((0, 0), r: 0.09)
  dot-fill((2 * sx, 0), r: 0.1, col: c.green)
  content((2 * sx, -0.16), anchor: "north", lab(size: 8.5pt, fill: c.green)[$2$])
})

// ── 第3章 ─────────────────────────────────────────────
// 定規の小さな絵。b はまん中のずれ（cm）、h は高さ
#let ruler-icon(p, b, h: 1.0, col: c.blue) = {
  import cetz.draw: *
  let (x, y) = p
  let hh = h / 2
  line(..range(0, 21).map(i => { let u = -1 + 2 * i / 20; (x + b * calc.cos(u * calc.pi / 2), y + u * hh) }), stroke: (paint: col, thickness: 2.4pt, cap: "round"))
  line((x, y + hh + 0.34), (x, y + hh + 0.06), stroke: (paint: c.ink, thickness: 0.9pt), mark: mk(c.ink, s: 0.45))
  line((x, y - hh - 0.34), (x, y - hh - 0.06), stroke: (paint: c.ink, thickness: 0.9pt), mark: mk(c.ink, s: 0.45))
}
// 図3.1：ẋ = μx − x³ の分岐図（x* = 0、±√μ）
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 21.0
  let sy = 3.4
  line((-0.17 * sx, 0), (0.325 * sx, 0), stroke: thin, mark: mk(c.sub, s: 0.4))
  line((0, -0.6 * sy), (0, 0.62 * sy), stroke: thin, mark: mk(c.sub, s: 0.4))
  content((0.325 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$mu$（こえた分）])
  content((0, 0.62 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[曲がり $x$（上が右）])
  line((-0.16 * sx, 0), (0, 0), stroke: (paint: c.blue, thickness: 1.8pt))
  line((0, 0), (0.3 * sx, 0), stroke: (paint: c.red, thickness: 1.4pt, dash: "dashed"))
  for sg in (1, -1) {
    line(..range(0, 41).map(i => { let x = 0.5477 * i / 40; (x * x * sx, sg * x * sy) }), stroke: (paint: c.blue, thickness: 1.8pt))
  }
  for (m, x, t, dx, an) in ((0.01, 0.1, [$0.1$], -0.12, "south-east"), (0.04, 0.2, [$0.2$], -0.05, "south-east"), (0.25, 0.5, [$0.5$], -0.05, "south-east")) {
    dot-fill((m * sx, x * sy), r: 0.075)
    if m > 0.01 { line((m * sx, x * sy), (m * sx, 0), stroke: (paint: c.line, thickness: 0.6pt, dash: "dashed")) }
    content((m * sx + dx, x * sy + 0.05), anchor: an, lab(size: 8pt, fill: c.blue, t))
  }
  for (m, t) in ((0.04, [$0.04$]), (0.25, [$0.25$])) {
    line((m * sx, -0.06), (m * sx, 0.06), stroke: thin)
    content((m * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  ruler-icon((-0.105 * sx, 1.05), 0)
  ruler-icon((0.345 * sx, 1.55), 0.24)
  ruler-icon((0.36 * sx, -1.55), -0.24)
  content((-0.105 * sx, -0.14), anchor: "north", lab(size: 8.5pt, fill: c.blue)[まっすぐで落ち着く])
  content((0.145 * sx, -0.14), anchor: "north", lab(size: 8.5pt, fill: c.red)[まっすぐは不安定])
})

// 図3.3：Ȧ = μA + A³ − A⁵ の分岐図。外の枝 A² = (1 + √(1 + 4μ))/2（安定）、内の枝 A² = (1 − √(1 + 4μ))/2（不安定）
#let fig33 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 12.5
  let sy = 2.7
  line((-0.44 * sx, 0), (0.36 * sx, 0), stroke: thin, mark: mk(c.sub, s: 0.4))
  line((0, -0.1), (0, 1.32 * sy), stroke: thin, mark: mk(c.sub, s: 0.4))
  content((0.36 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$mu$])
  content((0, 1.32 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[振れの大きさ $A$])
  line((-0.42 * sx, 0), (0, 0), stroke: (paint: c.blue, thickness: 1.8pt))
  line((0, 0), (0.32 * sx, 0), stroke: (paint: c.red, thickness: 1.4pt, dash: "dashed"))
  let rc = 1 / calc.sqrt(2)
  let m(r) = r * r * r * r - r * r
  let rmax = 1.115
  line(..range(0, 41).map(j => { let r = rc + (rmax - rc) * j / 40; (m(r) * sx, r * sy) }), stroke: (paint: c.green, thickness: 2pt))
  line(..range(0, 41).map(j => { let r = rc * j / 40; (m(r) * sx, r * sy) }), stroke: (paint: c.red, thickness: 1.4pt, dash: "dashed"))
  line((-0.25 * sx, -0.06), (-0.25 * sx, 0.06), stroke: thin)
  content((-0.25 * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$-1 \/ 4$])
  content((0, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$0$])
  let so = (paint: c.ink, thickness: 1.2pt)
  line((0.022 * sx, 0.1), (0.022 * sx, 0.96 * sy), stroke: so, mark: mk(c.ink, s: 0.55))
  content((0.022 * sx + 0.1, 0.5 * sy), anchor: "west", lab(size: 8.5pt)[上げるときは、0 でとぶ])
  line((-0.268 * sx, rc * sy), (-0.268 * sx, 0.1), stroke: so, mark: mk(c.ink, s: 0.55))
  content((-0.268 * sx - 0.1, 0.42 * sy), anchor: "east", align(right, par(leading: 0.45em, lab(size: 8.5pt)[下げるときは、\ $-1 \/ 4$ まで残る])))
  content((0.17 * sx, 1.13 * sy), anchor: "south-east", lab(size: 8.5pt, fill: c.green)[大きな揺れ])
  content((-0.42 * sx, 0.12), anchor: "south-west", lab(size: 8.5pt, fill: c.blue)[止まる])
})

// ── 第4章 ─────────────────────────────────────────────
// 図4.1：ポアンカレ断面（模式図。本編 図5.1と同じ軌道）
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let orb(t) = {
    let k = t / (2 * calc.pi)
    let tc = calc.pi - t
    (3.9 + 0.3 * k + (2.3 - 0.35 * k) * calc.cos(tc), 0.8 - 0.15 * k + 1.5 * calc.sin(tc))
  }
  let so = (paint: c.blue, thickness: 1pt)
  let (t0, t1, n) = (-0.9, 4 * calc.pi + 1.7, 420)
  line(..range(0, n + 1).map(j => orb(t0 + (t1 - t0) * j / n)), stroke: so)
  line((0, 0), (4.6, 0), (5.6, 1.6), (1.0, 1.6), close: true, fill: c.gray-l.transparentize(12%), stroke: (paint: c.sub, thickness: 0.7pt))
  content((4.5, 0.14), anchor: "south-east", lab(size: 8.5pt, fill: c.sub)[決めた面])
  for k in range(3) { line(..range(0, 31).map(j => orb(2 * calc.pi * k + 0.7 * j / 30)), stroke: so) }
  for t in (1.5, 1.5 + 2 * calc.pi, 1.5 + 4 * calc.pi) { arrow-at((orb(t), orb(t + 0.02)), 0, c.blue) }
  for k in range(3) {
    let p = orb(2 * calc.pi * k)
    circle(p, radius: 0.08, fill: c.ink, stroke: none)
    content((p.at(0) - 0.1, p.at(1) - 0.06), anchor: "north-east", lab(size: 8.5pt)[#(k + 1)])
  }
  // 右：点だけを残したもの
  let ox = 8.2
  arr((6.9, 0.8), (7.7, 0.8), color: c.sub)
  line((ox, 0), (ox + 4.6, 0), (ox + 5.6, 1.6), (ox + 1.0, 1.6), close: true, fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.7pt))
  for k in range(3) {
    let p = orb(2 * calc.pi * k)
    circle((ox + p.at(0), p.at(1)), radius: 0.08, fill: c.ink, stroke: none)
    content((ox + p.at(0) - 0.1, p.at(1) - 0.06), anchor: "north-east", lab(size: 8.5pt)[#(k + 1)])
  }
  content((ox + 2.8, 1.75), anchor: "south", lab(size: 8.5pt)[コマ送りの点])
})

// ロジスティック写像の列
#let lseq(r, x0, n) = {
  let out = (x0,)
  let x = x0
  for i in range(n) {
    x = r * x * (1 - x)
    out.push(x)
  }
  out
}
// 図4.2：r = 2.5、3.2、3.5 の x_n（x₀ = 0.2、24 年まで）
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let tx = 0.4
  let h = 1.1
  let gap = 1.42
  for (i, (r, name)) in ((2.5, [1つの値に落ち着く]), (3.2, [2つの値の往復]), (3.5, [4つの値のくり返し])).enumerate() {
    let oy = -i * gap
    line((0, oy), (24.8 * tx, oy), stroke: thin)
    line((0, oy), (0, oy + h), stroke: thin)
    for (v, t) in ((0, [$0$]), (1, [$1$])) {
      line((0, oy + v * h), (0.06, oy + v * h), stroke: thin)
      content((-0.08, oy + v * h), anchor: "east", lab(size: 8pt, fill: c.sub, t))
    }
    let s = lseq(r, 0.2, 24)
    line(..s.enumerate().map(((k, v)) => (k * tx, oy + v * h)), stroke: (paint: c.blue, thickness: 0.8pt))
    for (k, v) in s.enumerate() { dot-fill((k * tx, oy + v * h), r: 0.055) }
    content((25.2 * tx, oy + 0.72 * h), anchor: "west", text(size: 9pt, weight: "bold", $r = #r$))
    content((25.2 * tx, oy + 0.3 * h), anchor: "west", lab(size: 8.5pt, name))
  }
  let yb = -2 * gap
  for k in (0, 4, 8, 12, 16, 20, 24) {
    line((k * tx, yb), (k * tx, yb - 0.06), stroke: thin)
    content((k * tx, yb - 0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  content((24.8 * tx + 0.25, yb - 0.12), anchor: "north-west", lab(size: 8pt, fill: c.sub)[年 $n$])
})

// 図4.3：ロジスティック写像の分岐図（bif.png：2.8 ≤ r ≤ 4）と、分岐点の間隔の帯
#let RB = (3.0, 3.449490, 3.544090, 3.564407)
#let fig43 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let W = 12.2
  let H = 4.2
  let rx(r) = (r - 2.8) / 1.2 * W
  content((0, 0), anchor: "south-west", image("bif.png", width: W * 1cm, height: H * 1cm, fit: "stretch"))
  rect((0, 0), (W, H), stroke: (paint: c.sub, thickness: 0.4pt))
  for (r, t) in ((3.0, [$3$]), (3.2, [$3.2$]), (3.4, [$3.4$]), (3.6, [$3.6$]), (3.8, [$3.8$]), (4.0, [$4$])) {
    line((rx(r), 0), (rx(r), 0.1), stroke: thin)
    content((rx(r), -0.08), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  for (v, t) in ((0, [$0$]), (0.5, [$0.5$]), (1, [$1$])) {
    line((0, v * H), (0.1, v * H), stroke: thin)
    content((-0.08, v * H), anchor: "east", lab(size: 8pt, fill: c.sub, t))
  }
  content((W + 0.3, -0.08), anchor: "north-west", lab(size: 8pt, fill: c.sub)[$r$])
  content((-0.5, 0.75 * H), anchor: "east", lab(size: 8pt, fill: c.sub)[$x_n$])
  // 間隔の帯（図の上）
  let yb = H + 0.12
  for (i, col) in ((0, c.purple), (1, c.purple.lighten(35%)), (2, c.purple)) {
    rect((rx(RB.at(i)), yb), (rx(RB.at(i + 1)), yb + 0.24), fill: col, stroke: none)
  }
  for r in RB.slice(0, 4) { line((rx(r), 0), (rx(r), yb), stroke: (paint: c.purple, thickness: 0.6pt, dash: "dotted")) }
  content(((rx(3.0) + rx(3.449490)) / 2, yb + 0.3), anchor: "south", lab(size: 8.5pt, fill: c.purple)[間隔 $0.449$])
  content(((rx(3.449490) + rx(3.544090)) / 2 - 0.08, yb + 0.3), anchor: "south", lab(size: 8.5pt, fill: c.purple)[$0.095$])
  content((rx(3.564407) + 0.1, yb + 0.3), anchor: "south-west", lab(size: 8.5pt, fill: c.purple)[$0.020$])
  content((rx(3.0) - 0.08, 0.3), anchor: "south-east", lab(size: 8.5pt, fill: c.blue)[1つ])
  content((rx(3.22), 0.3), anchor: "south", lab(size: 8.5pt, fill: c.blue)[2つ])
  content((rx(3.497), 0.3), anchor: "south", lab(size: 8.5pt, fill: c.blue)[4つ])
})

// ── 第5章 ─────────────────────────────────────────────
// 図5.1：r = 4、x₀ = 0.300（青）と 0.301（橙）。右は差の大きさ（縦は1目もり10倍）と、1回に2倍の線（灰）
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let n = 15
  let tx = 0.42
  let h = 2.7
  let a = lseq(4, 0.3, n)
  let b = lseq(4, 0.301, n)
  // 左
  rect((0, 0), (n * tx, h), stroke: (paint: c.sub, thickness: 0.4pt))
  line(..a.enumerate().map(((i, v)) => (i * tx, v * h)), stroke: (paint: c.blue, thickness: 1pt))
  line(..b.enumerate().map(((i, v)) => (i * tx, v * h)), stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
  for (i, v) in a.enumerate() { dot-fill((i * tx, v * h), r: 0.05) }
  for (i, v) in b.enumerate() { dot-fill((i * tx, v * h), r: 0.045, col: c.orange) }
  for k in (0, 5, 10, 15) { content((k * tx, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$]) }
  for (v, t) in ((0, [$0$]), (1, [$1$])) { content((-0.08, v * h), anchor: "east", lab(size: 8pt, fill: c.sub, t)) }
  content((n * tx / 2, -0.45), anchor: "north", lab(size: 8pt, fill: c.sub)[回数 $n$])
  content((0, h + 0.1), anchor: "south-west", lab(size: 8.5pt)[#text(fill: c.blue)[0.300 から（実線）]　#text(fill: c.orange)[0.301 から（破線）]])
  // 右
  let ox = 8.0
  let w = 5.3
  let (l0, l1) = (-3.3, 0.3)
  let yy(v) = (v - l0) / (l1 - l0) * h
  let tx2 = w / n
  rect((ox, 0), (ox + w, h), stroke: (paint: c.sub, thickness: 0.4pt))
  for (v, t) in ((-3, [$0.001$]), (-2, [$0.01$]), (-1, [$0.1$]), (0, [$1$])) {
    line((ox, yy(v)), (ox + w, yy(v)), stroke: (paint: c.line, thickness: 0.4pt))
    content((ox - 0.08, yy(v)), anchor: "east", lab(size: 8pt, fill: c.sub, t))
  }
  let l2 = calc.log(2, base: 10)
  line((ox, yy(-3)), (ox + 3 / l2 * tx2, yy(0)), stroke: (paint: c.sub, thickness: 1pt, dash: "dashed"))
  let d = a.zip(b).map(((u, v)) => calc.log(calc.abs(u - v), base: 10))
  line(..d.enumerate().map(((i, v)) => (ox + i * tx2, yy(v))), stroke: (paint: c.purple, thickness: 1pt))
  for (i, v) in d.enumerate() { dot-fill((ox + i * tx2, yy(v)), r: 0.055, col: c.purple) }
  for k in (0, 5, 10, 15) { content((ox + k * tx2, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$]) }
  content((ox + w / 2, -0.45), anchor: "north", lab(size: 8pt, fill: c.sub)[回数 $n$])
  content((ox, h + 0.1), anchor: "south-west", lab(size: 8.5pt, fill: c.purple)[2つの値の差])
  content((ox + 6.0 * tx2, yy(-0.95)), anchor: "south-east", lab(size: 8pt, fill: c.sub)[1回に2倍])
})

// ── 第6章 ─────────────────────────────────────────────
// 図6.1 左：帯を長さ2倍・厚さ 1/3 にのばして、まん中で折って重ねる操作を3回。
// 層は高さ 0〜1 の中の (まん中, 厚さ)、つなぎ目は (下の高さ, 上の高さ, 厚さ)。
#let fold-state(k) = {
  let layers = ((0.5, 1.0),)
  let (rc, lc) = ((), ())
  for i in range(k) {
    let nr = layers.map(l => (l.at(0) / 3, 1 - l.at(0) / 3, l.at(1) / 3))
    let nl = lc.map(q => (q.at(0) / 3, q.at(1) / 3, q.at(2) / 3)) + rc.map(q => (1 - q.at(1) / 3, 1 - q.at(0) / 3, q.at(2) / 3))
    layers = layers.map(l => (l.at(0) / 3, l.at(1) / 3)) + layers.map(l => (1 - l.at(0) / 3, l.at(1) / 3))
    rc = nr
    lc = nl
  }
  (layers, rc, lc)
}
// 近くの2点の動き：横は x < 1/2 なら 2x、x > 1/2 なら 2 − 2x。縦は y/3 か 1 − y/3
#let fold-pt(p) = { let (x, y) = p; if x < 0.5 { (2 * x, y / 3) } else { (2 - 2 * x, 1 - y / 3) } }
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (w, h) = (2.0, 1.25)
  let col = c.blue.lighten(45%)
  let pa = (0.30, 0.5)
  let pb = (0.36, 0.5)
  let pos = ((0, 2.35), (4.25, 2.35), (0, 0), (4.25, 0))
  for k in range(4) {
    let (ox, oy) = pos.at(k)
    let (layers, rc, lc) = fold-state(k)
    for (y, t) in layers { rect((ox - 0.01, oy + (y - t / 2) * h), (ox + w + 0.01, oy + (y + t / 2) * h), fill: col, stroke: none) }
    for (sgn, list) in ((1, rc), (-1, lc)) {
      let xe = if sgn > 0 { ox + w } else { ox }
      for (y1, y2, t) in list {
        let (cy, r) = ((y1 + y2) / 2, (y2 - y1) / 2)
        line(..range(0, 25).map(j => { let a = -calc.pi / 2 + calc.pi * j / 24; (xe + sgn * r * h * calc.cos(a), oy + (cy + r * calc.sin(a)) * h) }), stroke: (paint: col, thickness: t * h * 1cm))
      }
    }
    dot-fill((ox + pa.at(0) * w, oy + pa.at(1) * h), r: 0.055, col: c.ink)
    dot-fill((ox + pb.at(0) * w, oy + pb.at(1) * h), r: 0.055, col: c.orange)
    content((ox + w / 2, oy - 0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[#(if k == 0 [はじめ] else [#k 回目：#calc.pow(2, k) 枚])])
    pa = fold-pt(pa)
    pb = fold-pt(pb)
  }
  let am = (paint: c.sub, thickness: 0.9pt)
  line((2.35, 2.95), (3.95, 2.95), stroke: am, mark: mk(c.sub))
  content((3.12, 3.05), anchor: "south", lab(size: 8pt, fill: c.sub)[のばして折る])
  line((4.2, 1.95), (2.95, 1.42), stroke: am, mark: mk(c.sub))
  line((2.85, 0.62), (3.75, 0.62), stroke: am, mark: mk(c.sub))
  // 右：ローレンツの式の軌道
  let lz = json("lorenz.json")
  let ox = 11.2
  let (sx, sz) = (0.125, 0.082)
  rect((ox - 20 * sx, -0.2), (ox + 20 * sx, 50 * sz - 0.2), stroke: (paint: c.sub, thickness: 0.4pt))
  line(..lz.xz.map(p => (ox + p.at(0) * sx, p.at(1) * sz - 0.2)), stroke: (paint: c.orange, thickness: 0.35pt))
  content((ox, -0.32), anchor: "north", lab(size: 8pt, fill: c.sub)[ローレンツの式の、カオスの軌道])
})

// 図6.2：3分の1のコピーで数える。線 3つ、正方形 9つ、カントール集合 2つ
#let cantor(k) = {
  let segs = ((0.0, 1.0),)
  for i in range(k) {
    segs = segs.map(((a, b)) => { let d = (b - a) / 3; ((a, a + d), (b - d, b)) }).flatten().chunks(2)
  }
  segs
}
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let W = 3.3
  let gap = 4.6
  let yt = 2.35
  let cols = (c.blue, c.blue.lighten(45%))
  let head(ox, t, f) = {
    content((ox + W / 2, 2.85), anchor: "south", text(size: 9pt, weight: "bold", t))
    content((ox + W / 2, -0.32), anchor: "north", lab(size: 9pt, f))
  }
  // 線
  head(0, [線分], [コピー3つ：$3^1 = 3$])
  rect((0, yt - 0.07), (W, yt + 0.07), fill: c.blue, stroke: none)
  for i in range(3) { rect((i * W / 3, 0.55), ((i + 1) * W / 3, 0.69), fill: cols.at(calc.rem(i, 2)), stroke: none) }
  // 正方形
  let ox = gap
  head(ox, [正方形], [コピー9つ：$3^2 = 9$])
  let b = 1.0
  rect((ox + W / 2 - b / 2, 1.75), (ox + W / 2 + b / 2, 1.75 + b), fill: c.blue, stroke: none)
  let b2 = 1.5
  for i in range(3) { for j in range(3) {
    rect((ox + W / 2 - b2 / 2 + i * b2 / 3, -0.1 + j * b2 / 3), (ox + W / 2 - b2 / 2 + (i + 1) * b2 / 3, -0.1 + (j + 1) * b2 / 3), fill: cols.at(calc.rem(i + j, 2)), stroke: none)
  } }
  // カントール集合
  let ox = 2 * gap
  head(ox, [カントール集合], [コピー2つ：$3^0.63 approx 2$])
  for k in range(5) {
    for (a, b) in cantor(k) { rect((ox + a * W, yt + 0.32 - k * 0.27), (ox + b * W, yt + 0.44 - k * 0.27), fill: c.blue.lighten(60% - k * 15%), stroke: none) }
  }
  for (a, b) in cantor(5) { rect((ox + a * W, 0.5), (ox + b * W, 0.74), fill: cols.at(0), stroke: none) }
  for (a, t) in ((0, [1つ目]), (2 / 3, [2つ目])) {
    line((ox + a * W, 0.36), (ox + a * W, 0.28), (ox + (a + 1 / 3) * W, 0.28), (ox + (a + 1 / 3) * W, 0.36), stroke: thin)
    content((ox + (a + 1 / 6) * W, 0.22), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
})

// 図6.3：標準写像の地図。横は角、縦は勢い p（−π〜π）。K = 0.5 と K = 2
#let fig63 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 4.5
  let gap = 6.3
  for (i, (name, t)) in (("05", [弱いけり（$K = 0.5$）]), ("2", [強いけり（$K = 2$）])).enumerate() {
    let ox = i * gap
    content((ox, 0), anchor: "south-west", image("stdmap_" + name + ".png", width: s * 1cm, height: s * 1cm))
    rect((ox, 0), (ox + s, s), stroke: (paint: c.sub, thickness: 0.4pt))
    content((ox + s / 2, s + 0.1), anchor: "south", text(size: 9pt, weight: "bold", t))
    for (v, l) in ((0, [$0 degree$]), (0.5, [$180 degree$]), (1, [$360 degree$])) {
      content((ox + v * s, -0.08), anchor: "north", lab(size: 8pt, fill: c.sub, l))
    }
    content((ox + 0.75 * s, -0.08), anchor: "north", lab(size: 8pt, fill: c.sub)[棒の角])
  }
  let tagbox(p, t, col) = content(p, box(fill: white, inset: 2pt, radius: 1.5pt, lab(size: 8.5pt, fill: col, t)))
  tagbox((0.5 * s, 0.5 * s), [島], c.blue)
  tagbox((0.5 * s, 0.885 * s), [1周する輪], c.blue)
  tagbox((gap + 0.5 * s, 0.5 * s), [島], c.blue)
  tagbox((gap + 0.17 * s, 0.68 * s), [海], c.orange)
  content((-0.1, s), anchor: "north-east", lab(size: 8pt, fill: c.sub)[勢い])
  content((-0.1, s / 2), anchor: "east", lab(size: 8pt, fill: c.sub)[$0$])
})

// 図3.2　振幅の方程式を極座標で描く。角速度を1とした無次元の相平面。
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for (ox, rate, title) in ((0, -0.16, [分岐の前]), (6.6, 0.16, [分岐の後])) {
    for (a, b) in (((-1.69, 0), (1.69, 0)), ((0, -1.6), (0, 1.6))) {
      line((ox + a.first(), a.last()), (ox + b.first(), b.last()), stroke: 0.55pt + c.line)
    }
    let trace(r, stop, col) = {
      let xy(t) = {
        let a = 2.6 / calc.sqrt(1 / rate + (1 / (r * r) - 1 / rate) * calc.exp(-2 * rate * t))
        (ox + a * calc.cos(t), a * calc.sin(t))
      }
      curve(xy, 0, stop, n: 140, stroke: 0.86pt + col)
      let t = if r < 0.1 { 7.7 } else { 2.1 }
      arr(xy(t), xy(t + 0.32), color: col, s: 0.43)
    }
    if rate > 0 {
      circle((ox, 0), radius: 2.6 * calc.sqrt(rate), stroke: 1.55pt + c.green)
      trace(0.08, 17, c.red)
      trace(0.64, 4.1, c.sub)
      circle((ox, 0), radius: 0.083, stroke: 1.1pt + c.red, fill: white)
    } else {
      trace(0.64, 11.6, c.sub)
      circle((ox, 0), radius: 0.084, stroke: none, fill: c.blue)
    }
    content((ox, 1.94), lab()[#title　$mu = #rate$])
    content((ox + 1.83, 0.48), anchor: "west", lab(fill: if rate > 0 { c.red } else { c.blue }, if rate > 0 [不安定点] else [安定点]))
    content((ox + 1.83, -0.38), anchor: "west", lab(fill: if rate > 0 { c.green } else { c.sub }, if rate > 0 [輪に近づく] else [点に近づく]))
  }
})
// 図5.2　初期差は図5.1の1000分の1で0.000001。縦は常用対数、破線は毎回2倍の目安。
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = lseq(4, 0.3, 30)
  let b = lseq(4, 0.300001, 30)
  let x(n) = 0.35 * n
  let y(d) = (calc.log(d, base: 10) + 6) * 0.42
  rect((x(19), -0.12), (x(30), 2.62), fill: c.purple-l, stroke: none)
  for p in (-6, -4, -2, 0) {
    let h = 0.42 * (p + 6)
    line((0, h), (x(30), h), stroke: 0.5pt + c.line)
    content((-0.16, h), anchor: "east", lab(fill: c.purple)[$10^(#p)$])
  }
  line((0, 0), (x(calc.log(1e6, base: 2)), y(1)), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  let pts = a.enumerate().map(((i, v)) => (x(i), y(calc.abs(v - b.at(i)))))
  line(..pts, stroke: 1.05pt + c.purple)
  for p in pts { dot-fill(p, col: c.purple, r: 0.049) }
  dot-fill(pts.first(), col: c.ink, r: 0.083)
  for i in (0, 5, 10, 15, 19, 25, 30) { content((x(i), -0.39), lab(size: 8pt)[#i]) }
  content((x(30) + 0.43, -0.39), anchor: "west", lab(size: 8pt)[回数])
  content((1.96, 2.95), lab(fill: c.purple)[差が小さい間])
  content((x(24.5), 2.95), lab(fill: c.purple)[頭打ちになった後])
})
