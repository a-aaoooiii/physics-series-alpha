// 第17巻の図で使う、点電荷の電場の流線（電気力線）と等ポテンシャル線をたどる部品。
// 電荷は (x, y, q) の並び。どれも図の平面の上にあり、電場は3次元の逆2乗の場（の平面の中の成分）として計算する。
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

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

// 点 p0 から、電場の向き（sgn: -1 なら逆向き、perp: true なら電場と直交する向き）に、長さ h ずつ進む（4次のルンゲ-クッタ）。
// 図の枠 |x| <= bx、|y| <= by を出るか、電荷から stop 以内に近づくか、閉じた線が出発点に戻ったら止める。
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

// 正の電荷 (cx, cy) のまわりの、半径 r0 の円の上に、角度 a0 から等しい間隔で m 本の線の出発点を並べる。
#let starts(cx, cy, m, r0: 0.08, a0: 0deg) = range(m).map(k => {
  let a = a0 + 360deg * k / m
  (cx + r0 * calc.cos(a), cy + r0 * calc.sin(a))
})

// 流線を1本描き、途中（全体の割合 at の点）に向きの矢じりを1つつける。
#let fline(pts, color: c.orange, w: 0.7pt, at: 0.45) = {
  import cetz.draw: *
  line(..pts, stroke: (paint: color, thickness: w))
  let k = int(calc.max(1, calc.min(pts.len() - 2, calc.floor(pts.len() * at))))
  if pts.len() > 4 {
    line(pts.at(k - 1), pts.at(k + 1), stroke: (paint: color, thickness: w), mark: (end: "stealth", fill: color, scale: 0.45))
  }
}

// 点電荷の印（正は赤の地に +、負は青の地に −）。
#let charge(p, q, r: 0.11) = {
  import cetz.draw: *
  let col = if q > 0 { c.red } else { c.blue }
  circle(p, radius: r, fill: white, stroke: (paint: col, thickness: 0.8pt))
  let s = r * 0.55
  line((p.at(0) - s, p.at(1)), (p.at(0) + s, p.at(1)), stroke: (paint: col, thickness: 0.8pt))
  if q > 0 { line((p.at(0), p.at(1) - s), (p.at(0), p.at(1) + s), stroke: (paint: col, thickness: 0.8pt)) }
}

// 枠の外に出て終わった線か
#let leaves(pts, bx, by) = calc.abs(pts.last().at(0)) > bx or calc.abs(pts.last().at(1)) > by

// 一般の場 field: (x, y) => (ex, ey) の流線をたどる。stopf(p) が true になったら止める（導体の中に入った、など）。
#let trace-f(field, p0, h: 0.02, n: 600, bx: 2.0, by: 2.0, stopf: p => false, sgn: 1) = {
  let dir(p) = {
    let (ex, ey) = field(p.at(0), p.at(1))
    let m = calc.sqrt(ex * ex + ey * ey)
    (ex / m * sgn, ey / m * sgn)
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
    if stopf(p) { break }
  }
  pts
}

// 一様な電場 (E0, 0) の中の、半径 R の導体球（中心は原点）のまわりの電場（球の中心を通り電場を含む平面の成分）。E0 = 1。
#let sphere-field(R) = (x, y) => {
  let r2 = x * x + y * y
  let r = calc.sqrt(r2)
  let r3 = r2 * r
  let k = R * R * R / r3
  (1 + k * (3 * x * x / r2 - 1), k * 3 * x * y / r2)
}
