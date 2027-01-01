// 読み物第17巻の図（CeTZ）
// 曲線と流線はすべて式から描く。式と、図に書いた数は checks/check_r17.py で確かめる。
// 色の意味（章をまたいで変えない）：正の電荷＝赤、負の電荷＝青、電場の矢印・流線・グラフ＝橙、外の電荷の力線＝緑、
// 閉じた面と等ポテンシャル線＝青（破線）、ポテンシャルのグラフ＝青、双極子モーメント＝緑、力の矢印＝濃い灰色（太い線）。
// 流線の部品（efield・trace・starts・fline・charge・leaves）は、本編 volumes/v17/fieldlines.typ の写し。

#import "@preview/cetz:0.5.3"
#import "/template/common/physics.typ": c
#import "/template/common/figs.typ": arr, curve, lab, xy-axes, fplot

// ── 流線の部品（本編と同じ） ─────────────────────────────
#let efield(charges, x, y) = {
  let ex = 0.0
  let ey = 0.0
  for (cx, cy, q) in charges {
    let dx = x - cx
    let dy = y - cy
    let r3 = calc.pow(dx * dx + dy * dy, 1.5)
    ex += q * dx / r3
    ey += q * dy / r3
  }
  (ex, ey)
}
#let trace(charges, p0, h: 0.02, n: 600, bx: 2.0, by: 2.0, stop: 0.07, sgn: 1, perp: false) = {
  let dir(p) = {
    let (ex, ey) = efield(charges, p.at(0), p.at(1))
    let m = calc.sqrt(ex * ex + ey * ey)
    if perp { (-ey / m * sgn, ex / m * sgn) } else { (ex / m * sgn, ey / m * sgn) }
  }
  let add(p, k, s) = (p.at(0) + s * k.at(0), p.at(1) + s * k.at(1))
  let pts = (p0,)
  let p = p0
  for i in range(n) {
    let k1 = dir(p)
    let k2 = dir(add(p, k1, h / 2))
    let k3 = dir(add(p, k2, h / 2))
    let k4 = dir(add(p, k3, h))
    p = (
      p.at(0) + h / 6 * (k1.at(0) + 2 * k2.at(0) + 2 * k3.at(0) + k4.at(0)),
      p.at(1) + h / 6 * (k1.at(1) + 2 * k2.at(1) + 2 * k3.at(1) + k4.at(1)),
    )
    pts.push(p)
    if calc.abs(p.at(0)) > bx or calc.abs(p.at(1)) > by { break }
    let near = false
    for (cx, cy, _) in charges {
      if calc.sqrt(calc.pow(p.at(0) - cx, 2) + calc.pow(p.at(1) - cy, 2)) < stop { near = true }
    }
    if near and i > 3 { break }
    if perp and i > 20 and calc.sqrt(calc.pow(p.at(0) - p0.at(0), 2) + calc.pow(p.at(1) - p0.at(1), 2)) < 0.8 * h { break }
  }
  pts
}
#let starts(cx, cy, m, r0: 0.08, a0: 0deg) = range(m).map(k => {
  let a = a0 + 360deg * k / m
  (cx + r0 * calc.cos(a), cy + r0 * calc.sin(a))
})
#let fline(pts, color: c.orange, w: 0.7pt, at: 0.45) = {
  import cetz.draw: *
  line(..pts, stroke: (paint: color, thickness: w))
  let k = int(calc.max(1, calc.min(pts.len() - 2, calc.floor(pts.len() * at))))
  if pts.len() > 4 {
    line(pts.at(k - 1), pts.at(k + 1), stroke: (paint: color, thickness: w), mark: (end: "stealth", fill: color, scale: 0.45))
  }
}
#let charge(p, q, r: 0.11) = {
  import cetz.draw: *
  let col = if q > 0 { c.red } else { c.blue }
  circle(p, radius: r, fill: white, stroke: (paint: col, thickness: 0.8pt))
  let s = r * 0.55
  line((p.at(0) - s, p.at(1)), (p.at(0) + s, p.at(1)), stroke: (paint: col, thickness: 0.8pt))
  if q > 0 { line((p.at(0), p.at(1) - s), (p.at(0), p.at(1) + s), stroke: (paint: col, thickness: 0.8pt)) }
}
#let leaves(pts, bx, by) = calc.abs(pts.last().at(0)) > bx or calc.abs(pts.last().at(1)) > by

// 極座標の点（角は度の付いた値）
#let pol(r, a, o: (0, 0)) = (o.at(0) + r * calc.cos(a), o.at(1) + r * calc.sin(a))
// 力の矢印（濃い灰色の太い線）
#let force(a, b) = arr(a, b, color: c.ink, w: 1.6pt, s: 0.6)
// 絵を横に並べ、下に小見出しをつける
#let panels(gut: 10mm, al: center + bottom, ..xs) = {
  set text(size: 9pt)
  let ps = xs.pos()
  grid(columns: ps.len(), column-gutter: gut, row-gutter: 6pt, align: al, ..ps.map(p => p.at(0)), ..ps.map(p => p.at(1)))
}

// ── 見取り図（はじめに図0.1、おわりに図0.2）─────────────────
#let map-draw(route: false) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let hw = 1.2
  let hh = 0.42
  let node(p, w, body, col, fc) = {
    rect((p.at(0) - w, p.at(1) - hh), (p.at(0) + w, p.at(1) + hh), radius: 0.12, fill: fc, stroke: (paint: col, thickness: 1pt))
    content(p, text(size: 9.5pt, weight: "bold", fill: col, body))
  }
  let (Rx, Ex, Px) = (0, 5.3, 10.6)
  let (yt, yb) = (1.25, -1.25)
  let st = (paint: c.sub, thickness: 0.8pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  if route {
    let rt = (paint: c.purple.transparentize(45%), thickness: 5pt, cap: "round", join: "round")
    line((Rx + hw, 0.2), (Ex - hw, 0.2), stroke: rt)
    line((Ex - hw, -0.2), (Rx + hw, -0.2), stroke: rt)
    line((Ex + hw, 0.2), (Px - hw, 0.2), stroke: rt)
    line((Px - hw, -0.2), (Ex + hw, -0.2), stroke: rt)
    line((Px - 0.4, -hh), (Px - 0.4, yb), (Rx, yb), (Rx, -hh), stroke: rt)
    line((Px + 0.6, -1.63), (Px + 0.6, -hh), stroke: rt)
    line((Rx, hh), (Rx, yt), (Px, yt), (Px, hh), stroke: rt)
    line((Ex, 1.75), (Ex, yt), stroke: rt)
  }
  node((Rx, 0), hw, [電荷 $rho$], c.red, c.red-l)
  node((Ex, 0), hw, [電場 $bold(E)$], c.orange, c.orange-l)
  node((Px, 0), hw + 0.12, [ポテンシャル $phi$], c.blue, c.blue-l)
  let pair(a, b, up, dn, wb: 1.2) = {
    line((a + hw + 0.08, 0.2), (b - wb - 0.08, 0.2), stroke: st, mark: mk)
    content(((a + b) / 2, 0.32), anchor: "south", lab(size: 8.5pt)[#up])
    line((b - wb - 0.08, -0.2), (a + hw + 0.08, -0.2), stroke: st, mark: mk)
    content(((a + b) / 2, -0.32), anchor: "north", lab(size: 8.5pt)[#dn])
  }
  pair(Rx, Ex, [小さく切って、足す], [囲んで数える])
  pair(Ex, Px, [道にそって足す], [下り坂を読む], wb: 1.32)
  // 電荷 → ポテンシャル（上の長い矢印）
  line((Rx, hh + 0.05), (Rx, yt), (Px, yt), (Px, hh + 0.08), stroke: st, mark: mk)
  content((2.55, yt + 0.08), anchor: "south", lab(size: 8.5pt)[数として足す])
  // ポテンシャル → 電荷（下の長い矢印）
  line((Px - 0.4, -hh - 0.05), (Px - 0.4, yb), (Rx, yb), (Rx, -hh - 0.08), stroke: st, mark: mk)
  content((Ex, yb + 0.1), anchor: "south", lab(size: 8.5pt)[曲がりぐあいを見る（ポアソン方程式）])
  // 双極子
  node((Ex, 2.17), 1.75, [$+$ と $-$ の組（双極子）], c.green, c.green-l)
  line((Ex, 2.17 - hh - 0.05), (Ex, yt + 0.06), stroke: st, mark: mk)
  content((Ex + 0.14, 1.52), anchor: "west", lab(size: 8.5pt)[遠くから見る])
  // 境目の条件
  node((Px, -2.05), hw, [境目の条件], c.sub, c.gray-l)
  line((Px + 0.6, -2.05 + hh + 0.05), (Px + 0.6, -hh - 0.08), stroke: st, mark: mk)
  content((Px - hw - 0.15, -2.0), anchor: "east", lab(size: 8.5pt)[電荷と、境目の条件を決めれば、答えは1つ])
  if route {
    let tag(p, n) = {
      circle(p, radius: 0.2, fill: c.purple, stroke: none)
      content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
    }
    tag((2.4, 0.9), 1)
    tag((2.9, 0.9), 2)
    tag((1.5, -0.55), 3)
    tag((7.95, 0.9), 4)
    tag((1.35, yt + 0.27), 4)
    tag((6.78, -0.55), 4)
    tag((1.6, yb), 5)
    tag((Px + 0.6, -1.05), 5)
    tag((Ex - 0.35, 1.52), 6)
  }
})
#let figmap = map-draw(route: false)
#let figmap2 = map-draw(route: true)

// ── 第1章 ─────────────────────────────────────────────
// 図1.2：(a) 正の電荷 Q のまわりの電場。矢印の長さは距離の2乗に反比例（距離 0.8 で 0.72）。(b) 同じ距離の2点に +q と −q
#let L11(r) = 0.72 * 0.8 * 0.8 / (r * r)
#let fig12a = cetz.canvas(length: 1.05cm, {
  import cetz.draw: *
  for (r, a0) in ((0.8, 0deg), (1.25, 30deg), (1.75, 0deg)) {
    for k in range(6) {
      let a = a0 + 60deg * k
      circle(pol(r, a), radius: 0.032, fill: c.ink, stroke: none)
      arr(pol(r, a), pol(r + L11(r), a), color: c.orange, w: 0.9pt, s: if r > 1.5 { 0.26 } else if r > 1 { 0.36 } else { 0.5 })
    }
  }
  charge((0, 0), 1, r: 0.16)
  content((0.2, -0.2), anchor: "north-west", lab[$Q$])
})
#let fig12b = cetz.canvas(length: 1.05cm, {
  import cetz.draw: *
  let A = pol(1.9, 28deg)
  let B = pol(1.9, -28deg)
  for (P, a, q) in ((A, 28deg, 1), (B, -28deg, -1)) {
    let n = (-calc.sin(a), calc.cos(a))
    let off = if q > 0 { -0.2 } else { 0.2 }
    let S = (P.at(0) + off * n.at(0), P.at(1) + off * n.at(1))
    arr(S, pol(0.8, a, o: S), color: c.orange, w: 0.9pt)
    if q > 0 { force(pol(0.13, a, o: P), pol(1.1, a, o: P)) } else { force(pol(-0.13, a, o: P), pol(-1.1, a, o: P)) }
  }
  charge((0, 0), 1, r: 0.16)
  charge(A, 1)
  charge(B, -1)
  content((-0.2, -0.2), anchor: "north-east", lab[$Q$])
  content((A.at(0) - 0.05, A.at(1) + 0.17), anchor: "south-east", lab[$q$ を置く])
  content((B.at(0) + 0.0, B.at(1) - 0.2), anchor: "north", lab[$-q$ を置く])
  content(pol(1.18, 28deg, o: A), anchor: "west", lab[力])
  content((0.86, -0.72), anchor: "north-east", lab[力])
  content((A.at(0) + 0.92, A.at(1) + 0.12), anchor: "north-west", lab(fill: c.orange)[電場])
  content((B.at(0) + 0.92, B.at(1) - 0.12), anchor: "south-west", lab(fill: c.orange)[電場])
})
#let fig12 = panels(gut: 12mm, (fig12a, [(a) 各点に書きこまれた電場]), (fig12b, [(b) 電荷を置いたときの力]))

// 図1.3：2つの点電荷の電気力線（本編図2.1 と同じ描き方。電荷は (0, ±0.5)、30° おきに12本）
#let fl-panel(charges, bx: 1.45, by: 1.3) = cetz.canvas(length: 1.25cm, {
  import cetz.draw: *
  for (cx, cy, q) in charges {
    if q > 0 {
      for p0 in starts(cx, cy, 12, r0: 0.1, a0: 15deg) { fline(trace(charges, p0, bx: bx, by: by)) }
    } else {
      for p0 in starts(cx, cy, 12, r0: 0.1, a0: 15deg) {
        let pts = trace(charges, p0, bx: bx, by: by, sgn: -1)
        if leaves(pts, bx, by) { fline(pts.rev(), at: 0.55) }
      }
    }
  }
  for (cx, cy, q) in charges { charge((cx, cy), q) }
})
#let fig13 = panels(gut: 14mm,
  (fl-panel(((0, 0.5, 1), (0, -0.5, 1))), [(a) 同じ符号の電荷]),
  (fl-panel(((0, 0.5, 1), (0, -0.5, -1))), [(b) 違う符号の電荷]),
)

// ── 第2章 ─────────────────────────────────────────────
// 図2.1：帯電した輪と、軸の上の点 P（本編図3.1(b) と同じ配置）
#let unit(v) = { let m = calc.sqrt(v.at(0) * v.at(0) + v.at(1) * v.at(1)); (v.at(0) / m, v.at(1) / m) }
#let fig21 = cetz.canvas(length: 1.25cm, {
  import cetz.draw: *
  line((0, -0.4), (0, 2.45), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  circle((0, 0), radius: (1.0, 0.28), stroke: (paint: c.red, thickness: 1.6pt))
  let P = (0, 1.25)
  for xp in (1.0, -1.0) {
    line((xp, 0), P, stroke: (paint: c.sub, thickness: 0.4pt, dash: "dashed"))
    circle((xp, 0), radius: 0.07, fill: white, stroke: (paint: c.red, thickness: 0.9pt))
    let u = unit((-xp, 1.25))
    arr(P, (P.at(0) + 0.6 * u.at(0), P.at(1) + 0.6 * u.at(1)), color: c.orange, w: 0.8pt)
  }
  arr(P, (0, P.at(1) + 2 * 0.6 * unit((1.0, 1.25)).at(1)), color: c.orange, w: 1.5pt)
  circle(P, radius: 0.04, fill: c.ink, stroke: none)
  content((0.16, 1.2), anchor: "west", lab[P])
  content((1.15, 0), anchor: "west", lab(fill: c.red)[右端の部分])
  content((-1.15, 0), anchor: "east", lab(fill: c.red)[左端の部分])
  content((0.12, 2.2), anchor: "west", lab(fill: c.orange)[2つの和（軸の向き）])
  content((0.5, 1.68), anchor: "west", lab(size: 8pt, fill: c.orange)[左端の部分の電場])
  content((-0.5, 1.68), anchor: "east", lab(size: 8pt, fill: c.orange)[右端の部分の電場])
})

// 図2.2：広い板と、点 P からの細い円すい。距離が2倍になると、切り取る面積は4倍、電荷1つがつくる電場の強さは1/4倍
#let cone-panel(h, k, body) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  line((-2.1, -0.5), (1.5, -0.5), (2.1, 0.5), (-1.5, 0.5), close: true, fill: c.red-l, stroke: (paint: c.red, thickness: 0.8pt))
  let (rx, ry) = (0.32 * k, 0.11 * k)
  circle((0, 0), radius: (rx, ry), fill: c.red.transparentize(45%), stroke: (paint: c.red, thickness: 0.8pt))
  line((0, h), (-rx, 0), stroke: (paint: c.sub, thickness: 0.7pt))
  line((0, h), (rx, 0), stroke: (paint: c.sub, thickness: 0.7pt))
  arr((0, h), (0, h + 0.7), color: c.orange, w: 1.5pt)
  circle((0, h), radius: 0.05, fill: c.ink, stroke: none)
  content((0.12, h - 0.02), anchor: "west", lab[P])
  content((0.12, h + 0.5), anchor: "west", lab(fill: c.orange)[電場])
  line((-1.0, 0), (-1.0, h), stroke: (paint: c.sub, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.4))
  content((-1.08, h - 0.12), anchor: "east", lab(size: 8pt)[距離 #k])
  content((rx + 0.1, 0.08), anchor: "west", lab(size: 8pt, fill: c.red)[面積 #(k * k)])
})
#let fig22 = panels(gut: 14mm,
  (cone-panel(1.0, 1, []), [面積 $1 times$ 電荷1つの電場 $1 = 1$]),
  (cone-panel(2.0, 2, []), [面積 $4 times$ 電荷1つの電場 $1 \/ 4 = 1$]),
)

// 図2.3：円板の軸の上の電場（無限に広い板の値を1とする）。E = 1 − z/√(z² + 1)、点電荷の見方は 1/(2z²)
#let E23(t) = 1 - t / calc.sqrt(t * t + 1)
#let fig23 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.75, 2.5)
  xy-axes(x0: 0, x1: 4, y0: 0, y1: 1.1, sx: sx, sy: sy, xt: (1, 2, 3, 4), yt: (0.5, 1), xl: [板からの距離 $z \/ a$], yl: [電場の大きさ])
  line((0, sy), (4 * sx, sy), stroke: (paint: c.sub, thickness: 1pt, dash: "dotted"))
  fplot(t => 1 / (2 * t * t), 0.84, 4, sx: sx, sy: sy, stroke: (paint: c.sub, thickness: 0.9pt, dash: "dashed"))
  fplot(E23, 0, 4, sx: sx, sy: sy, stroke: (paint: c.orange, thickness: 1.4pt))
  for (z, name, an, dx, dy) in ((0.1, [$z = 0.1 a$：90%], "west", 0.14, 0.04), (1, [$z = a$：29%], "north-east", -0.02, -0.1)) {
    circle((z * sx, E23(z) * sy), radius: 0.06, fill: c.orange, stroke: none)
    content((z * sx + dx, E23(z) * sy + dy), anchor: an, lab(size: 8pt, fill: c.orange)[#name])
  }
  content((4 * sx, sy + 0.06), anchor: "south-east", lab(size: 8pt, fill: c.sub)[「無限に広い板」の値])
  content((1.32 * sx, 0.38 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[全部の電荷を中心に集めた「1つの点」の値])
  content((3.0 * sx, 0.1 * sy), anchor: "south", lab(size: 8pt, fill: c.orange)[円板])
})

// ── 第3章 ─────────────────────────────────────────────
// 図3.1：1.0 nC を囲む半径 1 m と 2 m の球面（1 m を 0.85 cm、9.0 N/C を 0.78 cm で描く）
#let fig31a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.85
  let e = 0.78 / 9.0
  for (r, E) in ((1, 9.0), (2, 2.25)) {
    circle((0, 0), radius: r * s, stroke: (paint: c.blue, thickness: 0.9pt, dash: "dashed"))
    for k in range(8) {
      let a = 45deg * k + 22.5deg
      arr(pol(r * s, a), pol(r * s + E * e, a), color: c.orange, w: 1pt, s: if r == 1 { 0.5 } else { 0.28 })
    }
  }
  line((0, 0), (0, -1 * s), stroke: (paint: c.sub, thickness: 0.5pt))
  content((0.06, -0.55 * s), anchor: "west", lab(size: 8pt)[1 m])
  line((0, 0), (-2 * s, 0), stroke: (paint: c.sub, thickness: 0.5pt))
  content((-1.45 * s, 0.05), anchor: "south", lab(size: 8pt)[2 m])
  charge((0, 0), 1, r: 0.13)
})
#let fig31 = {
  set text(size: 9pt)
  grid(columns: 2, column-gutter: 10mm, align: center + horizon,
    fig31a,
    table(columns: 4, inset: (x: 7pt, y: 5pt), align: center + horizon,
      stroke: (x, y) => (bottom: 0.5pt + c.line),
      [球面の半径], [電場], [面積], [かけ算],
      [1 m], [9.0 N/C], [12.6 m²], text(weight: "bold", fill: c.orange)[約113],
      [2 m], [2.25 N/C], [50.3 m²], text(weight: "bold", fill: c.orange)[約113],
    ),
  )
}

// 図3.2：でこぼこの袋。中の電荷の力線（橙）と、外の電荷の力線（緑。白い丸で入り、塗った丸で出る）
#let bagR(a) = 1.35 * (1 + 0.13 * calc.cos(3 * a + 40deg) + 0.07 * calc.sin(5 * a))
#let in-bag(p) = calc.sqrt(p.at(0) * p.at(0) + p.at(1) * p.at(1)) < bagR(calc.atan2(p.at(0), p.at(1)))
#let crossings(o, a, s0, s1, n: 400) = {
  let out = ()
  let prev = in-bag(pol(s0, a, o: o))
  for i in range(1, n + 1) {
    let s = s0 + (s1 - s0) * i / n
    let now = in-bag(pol(s, a, o: o))
    if now != prev { out.push((pol(s, a, o: o), now)) }
    prev = now
  }
  out
}
#let fig32 = cetz.canvas(length: 1.25cm, {
  import cetz.draw: *
  let pts = range(120).map(k => pol(bagR(3deg * k), 3deg * k))
  line(..pts, close: true, fill: c.blue-l, stroke: (paint: c.blue, thickness: 1.1pt, dash: "dashed"))
  let q1 = (-0.2, 0.05)
  let q2 = (3.0, 0.15)
  for (a, s1) in ((168deg, 5.0), (175deg, 5.0), (182deg, 5.0), (189deg, 5.0), (60deg, 0.6), (120deg, 0.6), (240deg, 0.6), (300deg, 0.6), (0deg, 0.6)) {
    line(pol(0.15, a, o: q2), pol(s1, a, o: q2), stroke: (paint: c.green, thickness: 0.8pt), mark: (end: "stealth", fill: c.green, scale: 0.4))
    for (p, enter) in crossings(q2, a, 0.15, s1) {
      circle(p, radius: 0.055, fill: if enter { white } else { c.green }, stroke: (paint: c.green, thickness: 0.9pt))
    }
  }
  for k in range(8) {
    let a = 22.5deg + 45deg * k
    line(pol(0.15, a, o: q1), pol(1.95, a, o: q1), stroke: (paint: c.orange, thickness: 0.9pt), mark: (end: "stealth", fill: c.orange, scale: 0.45))
    for (p, enter) in crossings(q1, a, 0.15, 1.95) {
      circle(p, radius: 0.055, fill: if enter { white } else { c.orange }, stroke: (paint: c.orange, thickness: 0.9pt))
    }
  }
  charge(q1, 1)
  charge(q2, 1)
  content((q1.at(0), q1.at(1) - 0.2), anchor: "north", box(fill: c.blue-l, inset: 1.5pt, lab(size: 8pt, fill: c.orange)[中の電荷]))
  content((q2.at(0), q2.at(1) - 0.6), anchor: "north", lab(fill: c.green)[外の電荷])
  content((0.75, -1.3), anchor: "north-west", lab(fill: c.blue)[袋（閉じた面）])
})

// 図3.3：3つの並びと、それぞれに合う面（本編図5.1 と同じ形）
#let fig33a = cetz.canvas(length: 1.15cm, {
  import cetz.draw: *
  circle((0, 0), radius: 0.55, fill: c.red.lighten(80%), stroke: (paint: c.red, thickness: 0.8pt))
  circle((0, 0), radius: 0.95, stroke: (paint: c.blue, thickness: 0.9pt, dash: "dashed"))
  for k in range(8) {
    let a = 45deg * k + 22.5deg
    arr(pol(0.95, a), pol(1.35, a), color: c.orange, w: 0.9pt)
  }
})
#let fig33b = cetz.canvas(length: 1.15cm, {
  import cetz.draw: *
  line((0, -1.3), (0, 1.3), stroke: (paint: c.red, thickness: 2.2pt))
  let st = (paint: c.blue, thickness: 0.9pt, dash: "dashed")
  line((-0.6, -0.75), (-0.6, 0.75), stroke: st)
  line((0.6, -0.75), (0.6, 0.75), stroke: st)
  circle((0, 0.75), radius: (0.6, 0.14), stroke: st)
  circle((0, -0.75), radius: (0.6, 0.14), stroke: st)
  for yy in (-0.42, 0, 0.42) {
    arr((0.6, yy), (1.05, yy), color: c.orange, w: 0.9pt)
    arr((-0.6, yy), (-1.05, yy), color: c.orange, w: 0.9pt)
  }
})
#let fig33c = cetz.canvas(length: 1.15cm, {
  import cetz.draw: *
  line((-1.45, -0.3), (1.05, -0.3), (1.45, 0.3), (-1.05, 0.3), close: true, fill: c.red-l, stroke: (paint: c.red, thickness: 0.9pt))
  let st = (paint: c.blue, thickness: 0.9pt, dash: "dashed")
  line((-0.42, -0.72), (-0.42, 0.72), stroke: st)
  line((0.42, -0.72), (0.42, 0.72), stroke: st)
  circle((0, 0.72), radius: (0.42, 0.12), stroke: st)
  circle((0, -0.72), radius: (0.42, 0.12), stroke: st)
  circle((0, 0), radius: (0.42, 0.12), fill: c.red.transparentize(55%), stroke: (paint: c.red, thickness: 0.6pt))
  for xx in (-0.2, 0.2) {
    arr((xx, 0.74), (xx, 1.25), color: c.orange, w: 0.9pt)
    arr((xx, -0.74), (xx, -1.25), color: c.orange, w: 0.9pt)
  }
})
#let fig33 = panels(gut: 11mm,
  (fig33a, [(a) 球（面積 $prop$ 距離の2乗）]), (fig33b, [(b) 直線（側面積 $prop$ 距離）]), (fig33c, [(c) 平面（ふたの面積は一定）]))

// ── 第4章 ─────────────────────────────────────────────
// 図4.1：(a) A（1 m）から B（2 m）への2つの道。(b) 1.0 nC の等ポテンシャル線（1.5 V ごと。9.0、7.5、6.0、4.5、3.0 V は 1、1.2、1.5、2、3 m）と、下り坂の矢印（長さは電場の大きさに比例）
#let fig41a = cetz.canvas(length: 1.35cm, {
  import cetz.draw: *
  let (a1, a2) = (15deg, 85deg)
  for r in (1, 2) {
    arc((0, 0), start: 0deg, stop: 110deg, radius: r, anchor: "origin", stroke: (paint: c.blue, thickness: 0.6pt, dash: "dashed"))
  }
  for a in (32deg, 50deg, 68deg) { arr(pol(1.25, a), pol(1.65, a), color: c.orange, w: 0.8pt, s: 0.45) }
  // 道1：外へ進んでから、円にそって回る（実線）
  line(pol(1, a1), pol(2, a1), stroke: (paint: c.ink, thickness: 1.5pt))
  arc((0, 0), start: a1, stop: a2, radius: 2, anchor: "origin", stroke: (paint: c.ink, thickness: 1.5pt))
  // 道2：円にそって回ってから、外へ進む（点線）
  arc((0, 0), start: a1, stop: a2, radius: 1, anchor: "origin", stroke: (paint: c.purple, thickness: 1.7pt, dash: "densely-dotted"))
  line(pol(1, a2), pol(2, a2), stroke: (paint: c.purple, thickness: 1.7pt, dash: "densely-dotted"))
  charge((0, 0), 1, r: 0.1)
  for (P, name, an, d) in ((pol(1, a1), [A], "north", (0, -0.1)), (pol(2, a2), [B], "south", (0, 0.1))) {
    circle(P, radius: 0.055, fill: c.ink, stroke: none)
    content((P.at(0) + d.at(0), P.at(1) + d.at(1)), anchor: an, lab[#name])
  }
  content(pol(2.08, 45deg), anchor: "south-west", lab[道1])
  content((0.08, 1.48), anchor: "east", lab(fill: c.purple)[道2])
  content((0.95, -0.05), anchor: "north", lab(size: 8pt, fill: c.blue)[])
  content((0.55, -0.02), anchor: "north", lab(size: 8pt, fill: c.blue)[1 m])
  content((2.0, -0.02), anchor: "north", lab(size: 8pt, fill: c.blue)[2 m])
})
#let fig41b = cetz.canvas(length: 0.72cm, {
  import cetz.draw: *
  for r in (1.2, 1.5) { circle((0, 0), radius: r, stroke: (paint: c.blue, thickness: 0.6pt, dash: "dashed")) }
  for (r, V) in ((1, [9.0 V]), (2, [4.5 V]), (3, [3.0 V])) {
    circle((0, 0), radius: r, stroke: (paint: c.blue, thickness: 0.9pt, dash: "dashed"))
    let at = pol(r, -52deg)
    circle(at, radius: 0.055, fill: c.blue, stroke: none)
    line(at, (3.22, at.at(1)), stroke: (paint: c.sub, thickness: 0.45pt))
    content((3.35, at.at(1)), anchor: "west", lab(fill: c.blue)[#r m　#V])
  }
  for a in (0deg, 45deg, 90deg, 135deg, 180deg) {
    for r in (1, 2, 3) {
      arr(pol(r,a), pol(r + 0.82/(r*r),a), color: c.orange, w: 1pt, s: if r == 1 { 0.5 } else if r == 2 { 0.32 } else { 0.16 })
    }
  }
  charge((0, 0), 1, r: 0.2)
})
#let fig41 = panels(gut: 16mm, (fig41a, [(a) A から B への2つの道]), (fig41b, [(b) 等ポテンシャル線と、下り坂の矢印]))

// 図4.2：(a) 帯電した球殻（半径1）を通る直線の上の φ と |E|。(b) +q（x = −1）と −q（x = 1）を通る直線の上の φ
#let P42a(x) = if calc.abs(x) <= 1 { 1 } else { 1 / calc.abs(x) }
#let P42b(x) = 1 / calc.abs(x + 1) - 1 / calc.abs(x - 1)
#let fig42a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.88, 1.7)
  let st = (paint: c.sub, thickness: 0.5pt)
  rect((-sx, 0), (sx, 1.42 * sy), fill: c.red-l, stroke: none)
  for x in (-1, 1) { line((x * sx, 0), (x * sx, 1.42 * sy), stroke: (paint: c.red, thickness: 1pt)) }
  line((-3.1 * sx, 0), (3.2 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  for (a, b) in ((-3, -1), (1, 3)) {
    fplot(t => 1 / (t * t), a, b, sx: sx, sy: sy, stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  }
  line((-sx, 0), (sx, 0), stroke: (paint: c.orange, thickness: 1.8pt, dash: "dashed"))
  fplot(P42a, -3, 3, sx: sx, sy: sy, n: 180, stroke: (paint: c.blue, thickness: 1.4pt))
  content((0, 1.06 * sy), anchor: "south", lab(size: 8pt, fill: c.blue)[$phi$ は一定])
  content((0, 0.08), anchor: "south", lab(size: 8pt, fill: c.orange)[電場は0])
  content((1.75 * sx, 0.68 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$phi$])
  content((1.08 * sx, 0.13 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[電場])
  content((0, -0.08), anchor: "north", lab(size: 8pt, fill: c.red)[殻の中])
})
#let fig42b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.05, 0.42)
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-2.7 * sx, 0), (2.8 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  let x1 = 1 - 0.29
  for (a, b) in ((-2.7, -1.33), (-0.715, 0.715), (1.33, 2.7)) {
    fplot(P42b, a, b, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.4pt))
  }
  charge((-1 * sx, 0), 1, r: 0.14)
  charge((1 * sx, 0), -1, r: 0.14)
  circle((0, 0), radius: 0.07, fill: c.ink, stroke: none)
  line((0.06, 0.07), (0.45, 0.55), stroke: (paint: c.ink, thickness: 0.5pt))
  content((0.42, 0.55), anchor: "south-west", lab(size: 8pt)[$phi = 0$ だが、坂がある])
  arr((-0.45, -0.62), (0.45, -0.62), color: c.orange, w: 1.2pt)
  content((-0.55, -0.62), anchor: "east", lab(size: 8pt, fill: c.orange)[電場])
  content((-1.75 * sx, 0.75), anchor: "south", lab(size: 8pt, fill: c.blue)[$phi$])
})
#let fig42 = panels(gut: 10mm, (fig42a, [(a) 帯電した球殻を通る直線の上]), (fig42b, [(b) $+q$ と $-q$ を結ぶ直線の上]))

// ── 第5章 ─────────────────────────────────────────────
// 図5.1：0 V と 100 V の面のあいだ（1.0 cm）。電荷なし 100x、正の電荷 100x + 100x(1−x)、負の電荷 100x − 100x(1−x)（x は cm）
#let P51(k) = x => 100 * x + k * 100 * x * (1 - x)
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (5.0, 0.028)
  xy-axes(x1: 1, y1: 100, sx: sx, sy: sy, xt: (0.5, 1), yt: (25, 50, 75, 100), xl: [$x$（cm）], yl: [$phi$（V）])
  line((sx, 0), (sx, 100 * sy + 0.2), stroke: (paint: c.sub, thickness: 0.6pt))
  line((0.5 * sx, 0), (0.5 * sx, 75 * sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  for (k, d) in ((0, none), (1, "dashed"), (-1, "dotted")) {
    let s = (paint: c.blue, thickness: 1.4pt)
    if d != none { s.insert("dash", d) }
    fplot(P51(k), 0, 1, sx: sx, sy: sy, stroke: s)
    circle((0.5 * sx, P51(k)(0.5) * sy), radius: 0.06, fill: c.blue, stroke: none)
  }
  content((sx + 0.15, 78 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[正の電荷（破線）：上にふくらみ、まん中は 75 V])
  content((sx + 0.15, 53 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[電荷なし（実線）：まっすぐで、まん中は 50 V])
  content((sx + 0.15, 28 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[負の電荷（点線）：下にたるみ、まん中は 25 V])
})

// 図5.2：答えが2つあったとしたら。φ₁・φ₂ の両端は同じ値、差 u は両端で0
#let Q1(x) = 0.35 + 0.5 * x + 1.3 * x * (1 - x)
#let Q2(x) = 0.35 + 0.5 * x - 0.9 * x * (1 - x)
#let pn52(body, w: 3.5, h: 1.9) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for x in (0, w) { line((x, 0), (x, h), stroke: (paint: c.sub, thickness: 1pt)) }
  line((0, 0), (w, 0), stroke: (paint: c.sub, thickness: 0.5pt))
  body(w, h)
})
#let ends(w, sy, a, b) = {
  import cetz.draw: *
  circle((0, a * sy), radius: 0.07, fill: c.blue, stroke: none)
  circle((w, b * sy), radius: 0.07, fill: c.blue, stroke: none)
}
#let fig52 = panels(gut: 9mm,
  (pn52((w, h) => { fplot(Q1, 0, 1, sx: w, sy: 1.85, stroke: (paint: c.blue, thickness: 1.4pt)); ends(w, 1.85, 0.35, 0.85) }), [答え1 $phi_1$]),
  (pn52((w, h) => { fplot(Q2, 0, 1, sx: w, sy: 1.85, stroke: (paint: c.blue, thickness: 1.4pt)); ends(w, 1.85, 0.35, 0.85) }), [答え2 $phi_2$（両端は同じ値）]),
  (pn52((w, h) => {
    fplot(x => Q1(x) - Q2(x), 0, 1, sx: w, sy: 1.85, stroke: (paint: c.sub, thickness: 1pt, dash: "dashed"))
    cetz.draw.line((0, 0), (w, 0), stroke: (paint: c.blue, thickness: 2pt))
    ends(w, 1.85, 0, 0)
    cetz.draw.content((w / 2, (Q1(0.5) - Q2(0.5)) * 1.85 + 0.12), anchor: "south", lab(size: 8pt)[頂上には正の電荷が要る])
    cetz.draw.content((w / 2, 0.12), anchor: "south", lab(size: 8pt, fill: c.blue)[残れるのは0だけ])
  }), [差 $u = phi_1 - phi_2$（中に電荷なし）]),
)

// ── 第6章 ─────────────────────────────────────────────
// 図6.1：電気双極子の流線（橙）と等ポテンシャル線（青の破線）（本編図10.2 と同じ式。電荷は (0, ±0.35)）
#let fig61 = cetz.canvas(length: 1.5cm, {
  import cetz.draw: *
  let ch = ((0, 0.35, 1), (0, -0.35, -1))
  let (bx, by) = (1.7, 1.4)
  for y0 in (0.46, 0.6, 0.82, 1.15) {
    for sgn in (1, -1) {
      let pts = trace(ch, (0, sgn * y0), h: 0.02, n: 1200, bx: bx, by: by, perp: true, stop: 0.03)
      line(..pts, stroke: (paint: c.blue, thickness: 0.6pt, dash: "dashed"))
    }
  }
  line((-bx, 0), (bx, 0), stroke: (paint: c.blue, thickness: 0.6pt, dash: "dashed"))
  for p0 in starts(0, 0.35, 12, r0: 0.08, a0: 15deg) { fline(trace(ch, p0, bx: bx, by: by, stop: 0.06), at: 0.35) }
  for p0 in starts(0, -0.35, 12, r0: 0.08, a0: 15deg) {
    let pts = trace(ch, p0, bx: bx, by: by, sgn: -1, stop: 0.06)
    if leaves(pts, bx, by) { fline(pts.rev(), at: 0.6) }
  }
  for (cx, cy, q) in ch { charge((cx, cy), q, r: 0.08) }
  arr((bx + 0.35, -0.35), (bx + 0.35, 0.35), color: c.green, w: 1.6pt)
  content((bx + 0.45, 0), anchor: "west", lab(fill: c.green)[双極子モーメント $bold(p)$])
})

// 図6.2：(a) 一様な電場の中の双極子。2つの力は同じ大きさで逆向き。(b) 正の粒のそば。近い側の力のほうが強い（1/1.7² と 1/2.7²）
#let fig62a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for y in (-1.2, -0.6, 0, 0.6, 1.2) {
    line((-2.3, y), (2.4, y), stroke: (paint: c.orange, thickness: 0.7pt), mark: (end: "stealth", fill: c.orange, scale: 0.45))
  }
  let a = 48deg
  let P = pol(0.85, a)
  let M = pol(-0.85, a)
  arr(pol(-0.7, a), pol(0.7, a), color: c.green, w: 1.8pt)
  force((P.at(0) + 0.14, P.at(1)), (P.at(0) + 1.15, P.at(1)))
  force((M.at(0) - 0.14, M.at(1)), (M.at(0) - 1.15, M.at(1)))
  charge(P, 1, r: 0.14)
  charge(M, -1, r: 0.14)
  arc((0, 0), start: 40deg, stop: 8deg, radius: 1.25, anchor: "origin", stroke: (paint: c.purple, thickness: 1.2pt), mark: (end: "stealth", fill: c.purple, scale: 0.55))
  content((1.32, 0.3), anchor: "west", box(fill: white, inset: 1.5pt, lab(size: 8pt, fill: c.purple)[回す向き]))
  content((P.at(0) + 0.85, P.at(1) + 0.1), anchor: "south", box(fill: white, inset: 1pt, lab(size: 8pt)[力]))
  content((M.at(0) - 0.65, M.at(1) - 0.1), anchor: "north", box(fill: white, inset: 1pt, lab(size: 8pt)[力]))
  content((-0.22, 0.3), anchor: "south-east", box(fill: white, inset: 1.5pt, lab(size: 8pt, fill: c.green)[$bold(p)$]))
  content((2.45, 1.2), anchor: "west", lab(size: 8pt, fill: c.orange)[$bold(E)$])
})
#let fig62b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for k in range(12) {
    let a = 15deg + 30deg * k
    arr(pol(0.32, a), pol(0.95, a), color: c.orange, w: 0.7pt, s: 0.4)
  }
  let (x1, x2) = (2.2, 3.35)
  arr((x1 + 0.17, 0), (x2 - 0.17, 0), color: c.green, w: 1.8pt)
  let f = 1.05 * x1 * x1
  force((x1 - 0.16, 0), (x1 - 0.16 - f / (x1 * x1), 0))
  force((x2 + 0.16, 0), (x2 + 0.16 + f / (x2 * x2), 0))
  charge((0, 0), 1, r: 0.24)
  charge((x1, 0), -1, r: 0.14)
  charge((x2, 0), 1, r: 0.14)
  content((0, -1.05), anchor: "north", lab(size: 8pt, fill: c.red)[プラスの粒])
  content((1.75, 0.42), anchor: "south", lab(size: 8pt)[引く力（強い）])
  content((x2 + 0.35, 0.18), anchor: "south", lab(size: 8pt)[押す力（弱い）])
  content(((x1 + x2) / 2, -0.24), anchor: "north", lab(size: 8pt, fill: c.green)[水の分子])
})
#let fig62 = panels(gut: 9mm, (fig62a, [(a) 一様な電場の中]), (fig62b, [(b) プラスの粒のそば]))

// 図1.1：力の大きさ1 Nを0.65 cmとする。
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (x, y) = (3 * 0.65, 4 * 0.65)
  line((x,0), (x,y), (0,y), stroke: (paint: c.sub, dash: "dashed", thickness: 0.65pt))
  arr((0,0), (x,0), color: c.sub, w: 1.25pt)
  arr((0,0), (0,y), color: c.sub, w: 1.25pt)
  arr((0,0), (x,y), color: c.ink, w: 2pt)
  content((x/2,-0.32), lab(fill: c.sub)[3 N])
  content((-0.25,y/2), anchor: "east", lab(fill: c.sub)[4 N])
  content((x+0.35, y), anchor: "west", lab[合力　5 N])
  content((x+0.35, y/2), anchor: "west", lab[$sqrt(3^2 + 4^2) = 5$])
})
