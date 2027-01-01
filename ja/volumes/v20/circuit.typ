// 第20巻の回路の図で使う部品。どれも、点 p から点 q までの線分の上に描く（p、q は (x, y)）。
// 部品は線分の真ん中に置き、両側は導線でつなぐ。
#import "/template/physics.typ": c
#import "@preview/cetz:0.5.3"

#let _uv(p, q) = {
  let (x0, y0) = p
  let (x1, y1) = q
  let len = calc.sqrt((x1 - x0) * (x1 - x0) + (y1 - y0) * (y1 - y0))
  ((x1 - x0) / len, (y1 - y0) / len, len)
}
#let _at(p, ux, uy, t, nx: 0, ny: 0, h: 0) = (p.at(0) + ux * t + nx * h, p.at(1) + uy * t + ny * h)

// 導線
#let wire(p, q, col: c.ink, w: 0.7pt) = cetz.draw.line(p, q, stroke: (paint: col, thickness: w))

// 抵抗：真ん中の長さ len をぎざぎざにする
#let resistor(p, q, len: 0.6, amp: 0.1, n: 6, col: c.ink, w: 0.7pt) = {
  import cetz.draw: *
  let (ux, uy, total) = _uv(p, q)
  let (nx, ny) = (-uy, ux)
  let a = (total - len) / 2
  let pts = (p, _at(p, ux, uy, a))
  for k in range(n) {
    let sgn = if calc.even(k) { 1 } else { -1 }
    pts.push(_at(p, ux, uy, a + len * (k + 0.5) / n, nx: nx, ny: ny, h: amp * sgn))
  }
  pts.push(_at(p, ux, uy, a + len))
  pts.push(q)
  line(..pts, stroke: (paint: col, thickness: w))
}

// コイル：真ん中の長さ len に、n 個の半円の山を、法線の側（進む向きの左）にふくらませて描く
#let inductor(p, q, len: 0.7, n: 4, col: c.ink, w: 0.7pt) = {
  import cetz.draw: *
  let (ux, uy, total) = _uv(p, q)
  let (nx, ny) = (-uy, ux)
  let a = (total - len) / 2
  let d = len / n
  let pts = (p, _at(p, ux, uy, a))
  for k in range(n) {
    let cen = a + d * (k + 0.5)
    for j in range(13) {
      let th = calc.pi * j / 12
      pts.push(_at(p, ux, uy, cen - calc.cos(th) * d / 2, nx: nx, ny: ny, h: calc.sin(th) * d / 2 * 1.3))
    }
  }
  pts.push(_at(p, ux, uy, a + len))
  pts.push(q)
  line(..pts, stroke: (paint: col, thickness: w))
}

// コンデンサー：すきま gap、極板の長さ h
#let capacitor(p, q, gap: 0.14, h: 0.42, col: c.ink, w: 0.7pt) = {
  import cetz.draw: *
  let (ux, uy, total) = _uv(p, q)
  let (nx, ny) = (-uy, ux)
  let m1 = total / 2 - gap / 2
  let m2 = total / 2 + gap / 2
  line(p, _at(p, ux, uy, m1), stroke: (paint: col, thickness: w))
  line(_at(p, ux, uy, m2), q, stroke: (paint: col, thickness: w))
  for m in (m1, m2) {
    line(_at(p, ux, uy, m, nx: nx, ny: ny, h: h / 2), _at(p, ux, uy, m, nx: nx, ny: ny, h: -h / 2), stroke: (paint: col, thickness: 1.2pt))
  }
}

// 電池：q の側の長い線が正の極、p の側の短い線が負の極
#let battery(p, q, gap: 0.12, h: 0.46, col: c.ink, w: 0.7pt) = {
  import cetz.draw: *
  let (ux, uy, total) = _uv(p, q)
  let (nx, ny) = (-uy, ux)
  let m1 = total / 2 - gap / 2
  let m2 = total / 2 + gap / 2
  line(p, _at(p, ux, uy, m1), stroke: (paint: col, thickness: w))
  line(_at(p, ux, uy, m2), q, stroke: (paint: col, thickness: w))
  line(_at(p, ux, uy, m1, nx: nx, ny: ny, h: h / 4), _at(p, ux, uy, m1, nx: nx, ny: ny, h: -h / 4), stroke: (paint: col, thickness: 1.6pt))
  line(_at(p, ux, uy, m2, nx: nx, ny: ny, h: h / 2), _at(p, ux, uy, m2, nx: nx, ny: ny, h: -h / 2), stroke: (paint: col, thickness: 0.9pt))
}

// 交流の電源：円の中に正弦の形
#let acsource(p, q, r: 0.22, col: c.ink, w: 0.7pt) = {
  import cetz.draw: *
  let (ux, uy, total) = _uv(p, q)
  let (nx, ny) = (-uy, ux)
  let mid = _at(p, ux, uy, total / 2)
  line(p, _at(p, ux, uy, total / 2 - r), stroke: (paint: col, thickness: w))
  line(_at(p, ux, uy, total / 2 + r), q, stroke: (paint: col, thickness: w))
  circle(mid, radius: r, stroke: (paint: col, thickness: w), fill: white)
  let pts = range(25).map(j => {
    let t = -0.65 * r + 1.3 * r * j / 24
    let hh = 0.38 * r * calc.sin(2 * calc.pi * j / 24)
    (mid.at(0) + nx * t + ux * hh, mid.at(1) + ny * t + uy * hh)
  })
  line(..pts, stroke: (paint: col, thickness: w))
}

// スイッチ（開いた形）：p の側の点を支点に、q の側へ少し持ち上げた線
#let switch(p, q, len: 0.5, col: c.ink, w: 0.7pt) = {
  import cetz.draw: *
  let (ux, uy, total) = _uv(p, q)
  let (nx, ny) = (-uy, ux)
  let a = (total - len) / 2
  let s0 = _at(p, ux, uy, a)
  let s1 = _at(p, ux, uy, a + len)
  line(p, s0, stroke: (paint: col, thickness: w))
  line(s1, q, stroke: (paint: col, thickness: w))
  circle(s0, radius: 0.035, fill: col, stroke: none)
  circle(s1, radius: 0.035, fill: white, stroke: (paint: col, thickness: w))
  line(s0, _at(p, ux, uy, a + len * 0.95, nx: nx, ny: ny, h: len * 0.4), stroke: (paint: col, thickness: w))
}

// 磁場の向きの印（⊙：紙面の裏から表、⊗：表から裏）
#let odot(p, r: 0.08, col: c.green) = {
  import cetz.draw: *
  circle(p, radius: r, fill: white, stroke: (paint: col, thickness: 0.8pt))
  circle(p, radius: r * 0.28, fill: col, stroke: none)
}
#let otimes(p, r: 0.08, col: c.green) = {
  import cetz.draw: *
  let (x, y) = p
  let e = r * 0.68
  circle(p, radius: r, fill: white, stroke: (paint: col, thickness: 0.8pt))
  line((x - e, y - e), (x + e, y + e), stroke: (paint: col, thickness: 0.8pt))
  line((x - e, y + e), (x + e, y - e), stroke: (paint: col, thickness: 0.8pt))
}
