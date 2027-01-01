// 読み物 第53巻の図（CeTZ）
// 曲線はすべて式から描く。式と、図に書いた数は checks/check_r53.py で確かめる。
// 色の意味は本編 第53巻と同じで、章をまたいで変えない：
//   青＝電子（電子の入った席、下の帯、n 側）。橙＝正孔（空いた席）、上の帯、p 側。緑＝運び手を押す力の向き。
//   赤＝エネルギーの隔たり（すき間、段差）と、たまった電荷のつくる電場。灰＝比べる相手。

#import "@preview/cetz:0.5.3"
#import "/template/common/physics.typ": c, ee
#import "/template/common/figs.typ": arr, curve, lab, xy-axes, fplot

#let edot(p, r: 0.08) = cetz.draw.circle(p, radius: r, fill: c.blue, stroke: none)
#let hdot(p, r: 0.085) = cetz.draw.circle(p, radius: r, fill: white, stroke: 1pt + c.orange)
#let dash(col, w: 0.6pt, d: "dashed") = (paint: col, thickness: w, dash: d)
#let ax = (paint: c.sub, thickness: 0.6pt)
#let hd = (end: "stealth", fill: c.sub, scale: 0.45)
// 両端に短い横線のついた縦の印（すき間や段差の幅）
#let vmark(x, y0, y1, col: c.red, w: 0.8pt) = {
  import cetz.draw: *
  line((x, y0), (x, y1), stroke: w + col)
  line((x - 0.07, y0), (x + 0.07, y0), stroke: w + col)
  line((x - 0.07, y1), (x + 0.07, y1), stroke: w + col)
}

// ── 見取り図（はじめに 図0.1、おわりに 図0.2）─────────────────
// route: true のとき、この巻でたどった道を、章の番号つきの太い線で重ねる
#let map-draw(route: false) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let node(p, w, body, col, fc, h: 0.46) = {
    rect((p.at(0) - w, p.at(1) - h), (p.at(0) + w, p.at(1) + h), radius: 0.12, fill: fc, stroke: (paint: col, thickness: 1pt))
    content(p, box(width: 2cm * w, align(center, par(leading: 0.45em, justify: false, first-line-indent: 0em, text(size: 9pt, weight: "bold", fill: col, body)))))
  }
  let st = (paint: c.sub, thickness: 0.8pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  let A = (1.45, 0)
  let B = (6.6, 0)
  let (xr, wr) = (12.55, 1.6)
  let (M, I, S) = ((xr, 1.06), (xr, 0), (xr, -1.06))
  let C = (6.6, -1.8)
  let D = (xr, -3.05)
  let E = (6.6, -2.84)
  let F = (6.6, -3.85)
  if route {
    let rt = (paint: c.purple.transparentize(45%), thickness: 5pt, cap: "round")
    line((2.95, 0.2), (5.3, 0.2), stroke: rt)
    line((2.95, -0.2), (5.3, -0.2), stroke: rt)
    line((7.9, 0), (xr - wr - 0.05, 0), stroke: rt)
    line((6.6, -0.5), (6.6, -1.3), stroke: rt)
    line((8.2, -1.7), (xr - wr - 0.05, -1.25), stroke: rt)
    line((xr, -1.56), (xr, -2.55), stroke: rt)
    line((xr - wr - 0.05, -2.95), (8.2, -2.84), stroke: rt)
    line((xr - wr - 0.05, -3.2), (8.2, -3.8), stroke: rt)
  }
  node(A, 1.45, [並んだ原子と、\ 電子の波], c.blue, c.blue-l)
  node((1.45, -1.45), 1.45, [並びが乱れると、\ 散る], c.sub, c.gray-l)
  line((1.45, -0.5), (1.45, -0.95), stroke: st, mark: mk)
  node(B, 1.25, [帯と、すき間], c.purple, c.purple-l)
  node(M, wr, [金属\ #text(size: 8.5pt, weight: "regular")[席がとちゅうまで]], c.blue, c.blue-l)
  node(I, wr, [絶縁体\ #text(size: 8.5pt, weight: "regular")[満席、すき間が大]], c.red, c.red-l)
  node(S, wr, [半導体\ #text(size: 8.5pt, weight: "regular")[満席、すき間が小]], c.orange, c.orange-l)
  node(C, 1.55, [傾きが速度、\ 空席は正孔], c.purple, c.purple-l)
  node(D, wr, [n 型と p 型], c.orange, c.orange-l)
  node(E, 1.55, [一方通行の\ つなぎ目], c.green, c.green-l)
  node(F, 1.55, [運び手の\ 符号と数], c.green, c.green-l)
  // 箱1 → 箱2（2つの道）
  line((2.97, 0.2), (5.28, 0.2), stroke: st, mark: mk)
  line((2.97, -0.2), (5.28, -0.2), stroke: st, mark: mk)
  content((4.12, 0.32), anchor: "south", lab(size: 8.5pt, w: 2.4cm)[波長が合う波は、\ 跳ね返る])
  content((4.12, -0.32), anchor: "north", lab(size: 8.5pt, w: 2.4cm)[原子の準位が、\ 広がる])
  // 帯 → 3つの部屋
  for (p, y) in ((M, 0.2), (I, 0), (S, -0.2)) {
    line((7.9, y), (xr - wr - 0.05, p.at(1) + (if p.at(1) < 0 { 0.1 } else { 0 })), stroke: st, mark: mk)
  }
  content((9.0, 0.92), anchor: "south", lab(size: 8.5pt)[電子を詰める])
  // 帯の中の動き
  line((6.6, -0.5), (6.6, -1.3), stroke: st, mark: mk)
  content((if route { 6.3 } else { 6.45 }, -0.9), anchor: "east", lab(size: 8.5pt)[電場で押す])
  line((8.2, -1.7), (xr - wr - 0.05, -1.25), stroke: st, mark: mk)
  // 混ぜもの、つなぎ目、磁場
  line((xr, -1.56), (xr, -2.55), stroke: st, mark: mk)
  content((xr - (if route { 0.3 } else { 0.2 }), -2.05), anchor: "east", lab(size: 8.5pt, w: 2.6cm, al: right)[混ぜもので、\ 数を決める])
  line((xr - wr - 0.05, -2.95), (8.2, -2.84), stroke: st, mark: mk)
  line((xr - wr - 0.05, -3.2), (8.2, -3.8), stroke: st, mark: mk)
  content((9.4, if route { -2.73 } else { -2.8 }), anchor: "south", lab(size: 8.5pt)[つなぐ])
  content((10.0, if route { -3.74 } else { -3.66 }), anchor: "north", lab(size: 8.5pt)[磁場をかける])
  if route {
    let tag(p, n) = {
      circle(p, radius: 0.2, fill: c.purple, stroke: none)
      content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
    }
    tag((0.0, 0.46), 1)
    tag((4.12, 0), 2)
    tag((9.3, 0), 3)
    tag((6.6, -0.9), 4)
    tag((xr, -2.05), 5)
    tag((8.75, -3.25), 6)
  }
})
#let figmap = map-draw(route: false)
#let figmap2 = map-draw(route: true)

// ── 第1章 ─────────────────────────────────────────────
// 図1.1：速度の空間の電子（点）。左は電場なしで、中心は0。右は電場をかけたとき。全体が左へずれる（ずれは大きく描いた）
#let pts11 = {
  let ps = ((0, 0),)
  for (r, n, o) in ((0.42, 6, 0), (0.8, 12, 15), (1.17, 18, 0)) {
    for k in range(n) { ps.push((r * calc.cos(360deg * k / n + o * 1deg), r * calc.sin(360deg * k / n + o * 1deg))) }
  }
  ps
}
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.35
  let d = 0.32
  let axes(o) = {
    line((o - 1.95, 0), (o + 1.95, 0), stroke: ax, mark: hd)
    line((o, -1.65), (o, 1.75), stroke: ax)
    content((o + 1.98, 0), anchor: "west", lab(size: 8pt, fill: c.sub, w: 1.1cm, al: left)[右向き\ の速度])
  }
  axes(0)
  circle((0, 0), radius: R, stroke: dash(c.sub, w: 0.9pt))
  for p in pts11 { edot(p, r: 0.05) }
  content((0, -1.85), anchor: "north", lab(size: 8.5pt)[電場なし：左右の合計は 0])
  let o = 6.9
  axes(o)
  circle((o, 0), radius: R, stroke: dash(c.sub, w: 0.9pt))
  circle((o - d, 0), radius: R, stroke: 1.1pt + c.blue, fill: c.blue.transparentize(90%))
  for p in pts11 { edot((o - d + p.at(0), p.at(1)), r: 0.05) }
  arr((o + 0.75, 1.75), (o - 0.75, 1.75), color: c.green, w: 1.3pt)
  content((o + 0.85, 1.75), anchor: "west", lab(size: 8.5pt, fill: c.green)[電場が電子を押す向き])
  content((o, -1.85), anchor: "north", lab(size: 8.5pt)[電場あり：全体が、わずかに左へずれる])
  // 2つの速さ
  line((o - d, 0), (o - d + R * calc.cos(215deg), R * calc.sin(215deg)), stroke: 0.9pt + c.ink)
  line((o - d + R * calc.cos(215deg), R * calc.sin(215deg)), (o - 1.95, -1.05), stroke: 0.5pt + c.ink)
  content((o - 1.97, -1.05), anchor: "east", lab(size: 8.5pt, w: 1.9cm, al: right)[半径は\ 1600 km/s])
  line((o - d, 0), (o, 0), stroke: 2.4pt + c.red)
  line((o - d / 2, 0.03), (o - 1.75, 1.05), stroke: 0.5pt + c.red)
  content((o - 1.77, 1.1), anchor: "east", lab(size: 8.5pt, fill: c.red, w: 1.9cm, al: right)[ずれは\ 0.07 mm/s])
})

// 図1.2：左：同じ間隔の原子から出た小さな波が、進む向きにそろう。右：1つだけずれた原子からの波は、そろわずに横へ散る
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let lam = 0.38
  let gy = 0.52
  let gx = 0.62
  let panel(x0, broken) = {
    let ys = range(6).map(i => (i - 2.5) * gy)
    // 入ってくる波
    for k in range(5) {
      let x = x0 - 0.42 - k * lam
      line((x, -1.62), (x, 1.62), stroke: 1pt + c.blue)
    }
    // 出ていく波（最後の列の原子から半径 λ、2λ、3λ の円と、それに接する線）
    let xl = x0 + 2 * gx
    for (i, y) in ys.enumerate() {
      if not (broken and i == 3) {
        for m in (1, 2, 3) {
          arc((xl, y - m * lam), start: -90deg, stop: 90deg, radius: m * lam, stroke: (paint: c.blue.lighten(55%), thickness: 0.45pt))
        }
      }
    }
    for m in range(1, 7) {
      line((xl + m * lam, -1.62), (xl + m * lam, 1.62), stroke: 1pt + c.blue)
    }
    // 原子
    for j in range(3) {
      for (i, y) in ys.enumerate() {
        if not (broken and i == 3 and j == 2) {
          circle((x0 + j * gx, y), radius: 0.085, fill: c.ink, stroke: none)
        }
      }
    }
    if broken {
      let p = (xl + 0.2, ys.at(3) + 0.17)
      circle((xl, ys.at(3)), radius: 0.085, fill: white, stroke: dash(c.sub, w: 0.6pt, d: "densely-dotted"))
      for m in (1, 2, 3) {
        circle(p, radius: m * lam, stroke: (paint: c.ink, thickness: 0.9pt, dash: "dashed"))
      }
      circle(p, radius: 0.1, fill: c.ink, stroke: 1.2pt + white)
      for t in (68deg, 118deg, -62deg, -122deg) {
        arr((p.at(0) + 1.2 * calc.cos(t), p.at(1) + 1.2 * calc.sin(t)), (p.at(0) + 1.95 * calc.cos(t), p.at(1) + 1.95 * calc.sin(t)), color: c.ink, w: 1.1pt)
      }
    }
    arr((x0 - 2.0, 1.95), (x0 - 1.0, 1.95), color: c.blue, w: 1.2pt)
    content((x0 - 0.9, 1.95), anchor: "west", lab(size: 8.5pt, fill: c.blue)[電子の波])
  }
  panel(0, false)
  panel(7.5, true)
  content((0.9, -2.55), anchor: "north", lab(size: 8.5pt)[並びが規則正しい：そろって進む])
  content((8.4, -2.55), anchor: "north", lab(size: 8.5pt)[1つずれている：その分だけ、横へ散る])
})

// ── 第2章 ─────────────────────────────────────────────

// 図2.1：同じ格子上の2つの定在波の振幅と、弱い周期ポテンシャルによる帯の分裂。
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 1.54
  for i in range(5) {
    line((i * a, -0.85), (i * a, 0.85), stroke: 0.6pt + c.line)
  }
  line((-0.5, 0), (4 * a + 0.5, 0), stroke: 0.5pt + c.sub)
  curve(t => (a * t, 0.72 * calc.cos(180deg * t)), -0.3, 4.3, n: 160, stroke: 1.38pt + c.blue)
  curve(t => (a * t, 0.72 * calc.sin(180deg * t)), -0.3, 4.3, n: 160, stroke: (paint: c.orange, thickness: 1.37pt, dash: "dashed"))
  for i in range(5) {
    circle((i * a, 0), radius: 0.075, fill: c.ink, stroke: none)
    circle((i * a, 0.72 * calc.cos(180deg * i)), radius: 0.06, fill: c.blue, stroke: none)
  }
  content((2 * a, 1.22), lab()[定在波の振幅])
  content((2 * a, -1.2), lab(fill: c.sub)[黒い点は原子])
  for (s, col, fc, t) in ((1, c.orange, c.orange-l, [原子の位置で0]), (-1, c.blue, c.blue-l, [原子の位置で腹])) {
    rect((8.05, 0.54 * s), (11.77, 1.25 * s), fill: fc, stroke: 0.85pt + col)
    content((9.91, 0.895 * s), lab(fill: col, t))
  }
  line((8.05, -0.54), (8.05, 0.54), stroke: 1.55pt + c.red)
  content((9.91, 0), lab(fill: c.red)[帯のすき間])
})

// 図2.2：半波長が原子の間隔と同じ、2つの止まった波の濃さ。青 cos²(πx/a)（原子の上）、橙 sin²(πx/a)（あいだ）。
// 右はエネルギー：自由なら 4.2 eV（a = 0.30 nm）、U = 0.5 eV で 3.7 と 4.7 eV
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 1.75
  let W = 3 * a
  let row(y, f, col, name) = {
    let pts = range(121).map(i => { let t = 3 * i / 120; (t * a, y + 0.85 * f(t)) })
    line((0, y), ..pts, (W, y), close: true, fill: col.transparentize(80%), stroke: none)
    line(..pts, stroke: 1.3pt + col)
    line((0, y), (W, y), stroke: 0.5pt + c.sub)
    for i in range(4) { circle((i * a, y), radius: 0.1, fill: c.ink, stroke: none) }
    content((W + 0.2, y + 0.42), anchor: "west", lab(size: 8.5pt, fill: col, w: 2.0cm, al: left, name))
  }
  row(1.75, t => calc.pow(calc.sin(calc.pi * t), 2), c.orange, [山が、原子\ のあいだ])
  row(0, t => calc.pow(calc.cos(calc.pi * t), 2), c.blue, [山が、\ 原子の上])
  line((a, -0.32), (2 * a, -0.32), stroke: 0.6pt + c.ink, mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.4))
  content((1.5 * a, -0.4), anchor: "north", lab(size: 8.5pt)[原子の間隔 0.30 nm ＝ 半波長])
  // エネルギー
  let X = 8.6
  let Y = e => 0.45 + (e - 3.682) * 1.65
  line((X, -0.2), (X, 2.75), stroke: ax, mark: hd)
  content((X, 2.8), anchor: "south", lab(size: 8pt, fill: c.sub)[エネルギー])
  line((X, Y(4.182)), (X + 2.0, Y(4.182)), stroke: dash(c.sub, w: 0.9pt))
  content((X + 2.1, Y(4.182)), anchor: "west", lab(size: 8.5pt, fill: c.sub)[4.2 eV（引力がないとき）])
  line((X, Y(4.682)), (X + 2.0, Y(4.682)), stroke: 1.8pt + c.orange)
  content((X + 2.1, Y(4.682)), anchor: "west", lab(size: 8.5pt, fill: c.orange)[4.7 eV])
  line((X, Y(3.682)), (X + 2.0, Y(3.682)), stroke: 1.8pt + c.blue)
  content((X + 2.1, Y(3.682)), anchor: "west", lab(size: 8.5pt, fill: c.blue)[3.7 eV])
  vmark(X + 0.55, Y(3.682) + 0.05, Y(4.682) - 0.05)
  content((X + 0.68, Y(4.45)), anchor: "west", lab(size: 8.5pt, fill: c.red)[1.0 eV])
})

// 図2.3：波数とエネルギー。t = k/(π/a)、E/E1 = 1 + (1 − |t|)² ∓ √(u² + 4(1 − |t|)²)（|t| < 1 は −、> 1 は ＋）、u = U/E1 = 0.5/4.18
#let E22(t) = {
  let q = calc.abs(t)
  let r = calc.sqrt(calc.pow(0.5 / 4.182, 2) + 4 * calc.pow(1 - q, 2))
  4.182 * (1 + calc.pow(1 - q, 2) + (if q <= 1 { -r } else { r }))
}
#let fig23 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.5
  let sy = 0.32
  let tm = 1.62
  rect((-tm * sx - 0.35, 3.682 * sy), (tm * sx + 0.35, 4.682 * sy), fill: c.red-l, stroke: none)
  line((-tm * sx - 0.35, 0), (tm * sx + 0.5, 0), stroke: ax, mark: hd)
  content((tm * sx + 0.56, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[波数 $k$])
  line((0, -0.1), (0, 11.6 * sy), stroke: ax, mark: hd)
  content((0, 11.6 * sy + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[エネルギー（eV）])
  for x in (-1, 1) { line((x * sx, 0), (x * sx, 9.2 * sy), stroke: dash(c.sub, w: 0.5pt, d: "dotted")) }
  fplot(t => 4.182 * t * t, -tm, tm, sx: sx, sy: sy, n: 120, stroke: dash(c.sub, w: 0.8pt))
  fplot(E22, -1, 1, sx: sx, sy: sy, n: 160, stroke: 1.5pt + c.blue)
  let up = t => if t > 1 { E22(t) } else { 4.682 }
  fplot(up, 1, tm, sx: sx, sy: sy, n: 80, stroke: 1.5pt + c.orange)
  fplot(t => up(-t), -tm, -1, sx: sx, sy: sy, n: 80, stroke: 1.5pt + c.orange)
  for (x, s) in ((-1, [$-pi \/ a$]), (1, [$pi \/ a$])) {
    line((x * sx, -0.06), (x * sx, 0.06), stroke: ax)
    content((x * sx, -0.13), anchor: "north", lab(size: 8.5pt, fill: c.sub, s))
  }
  content((0.12, 4.182 * sy), anchor: "west", lab(size: 8.5pt, fill: c.red)[とれない範囲])
  content((tm * sx + 0.42, 4.682 * sy), anchor: "south-west", lab(size: 8.5pt, fill: c.orange)[4.7])
  content((tm * sx + 0.42, 3.682 * sy), anchor: "north-west", lab(size: 8.5pt, fill: c.blue)[3.7])
  content((1.18 * sx, 9.9 * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[自由な電子（破線）])
  line((1.2 * sx, 9.9 * sy), (1.53 * sx, 4.182 * 1.53 * 1.53 * sy + 0.02), stroke: 0.4pt + c.sub)
})

// 図2.4：左：となりへ移る強さ t でつながった原子の数と準位（単位 t）。2つは ±1、輪は −2cos(2πj/N)。
// 右：間隔を狭くすると2つの帯が重なる模式図（本編 図4.2 と同じ式：幅は 12 t(d)、t1 = 0.05e^{−(d−1)/0.25}、t2 = 0.07e^{−(d−1)/0.30}）
#let fig24 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.62
  let y0 = 1.5
  let w = 0.95
  let gap = 1.4
  let lev = (x, v, n) => {
    let ww = (w - 0.1 * (n - 1)) / n
    for i in range(n) {
      let xx = x - w / 2 + i * (ww + 0.1)
      line((xx, y0 + v * s), (xx + ww, y0 + v * s), stroke: 1.6pt + c.blue)
    }
  }
  line((-0.95, y0 - 2.4 * s), (-0.95, y0 + 2.75 * s), stroke: ax, mark: hd)
  content((-1.3, y0 + 2.8 * s), anchor: "south-west", lab(size: 8pt, fill: c.sub)[エネルギー])
  for (v, t) in ((-2, [$-2 t$]), (0, [$0$]), (2, [$+2 t$])) {
    line((-1.0, y0 + v * s), (-0.9, y0 + v * s), stroke: ax)
    content((-1.05, y0 + v * s), anchor: "east", lab(size: 8pt, fill: c.sub, t))
  }
  line((-0.6, y0 + 2 * s), (4 * gap + 0.6, y0 + 2 * s), stroke: dash(c.line, w: 0.6pt))
  line((-0.6, y0 - 2 * s), (4 * gap + 0.6, y0 - 2 * s), stroke: dash(c.line, w: 0.6pt))
  lev(0, 0, 1)
  lev(gap, -1, 1); lev(gap, 1, 1)
  lev(2 * gap, -2, 1); lev(2 * gap, 0, 2); lev(2 * gap, 2, 1)
  let q = calc.sqrt(2)
  lev(3 * gap, -2, 1); lev(3 * gap, -q, 2); lev(3 * gap, 0, 2); lev(3 * gap, q, 2); lev(3 * gap, 2, 1)
  rect((4 * gap - w / 2, y0 - 2 * s), (4 * gap + w / 2, y0 + 2 * s), fill: c.blue.lighten(55%), stroke: 1pt + c.blue)
  for (i, t) in ([1つ], [2つ], [4つの輪], [8つの輪], [たくさん]).enumerate() {
    content((i * gap, y0 - 2 * s - 0.2), anchor: "north", lab(size: 8.5pt, t))
  }
  content((4 * gap, y0), lab(size: 9pt, fill: c.blue)[帯])
  // 右
  let xo = 7.75
  let sx = 2.85
  let sy = 0.8
  let yb = 0.15
  let base = 2.05
  let t1 = d => 0.05 * calc.exp(-(d - 1) / 0.25)
  let t2 = d => 0.07 * calc.exp(-(d - 1) / 0.30)
  let X = d => xo + (d - 0.8) * sx
  line((xo, yb), (X(2.2) + 0.15, yb), stroke: ax, mark: hd)
  line((xo, yb), (xo, 3.3), stroke: ax, mark: hd)
  content((xo + 2.0, yb - 0.1), anchor: "north", lab(size: 8.5pt)[原子の間隔（右ほど広い）])
  let ds = range(0, 141).map(i => 0.8 + i * 0.01)
  for (eps, tt, col) in ((-1.0, t1, c.blue), (0.0, t2, c.orange)) {
    let up = ds.map(d => (X(d), base + (eps + 6 * tt(d)) * sy))
    let lo = ds.map(d => (X(d), base + (eps - 6 * tt(d)) * sy))
    line(..(up + lo.rev()), close: true, fill: col.lighten(40%).transparentize(55%), stroke: none)
    line(..up, stroke: 0.8pt + col)
    line(..lo, stroke: 0.8pt + col)
  }
  line((X(1.0), base - 0.70 * sy), (X(1.0), base - 0.42 * sy), stroke: 1.4pt + c.red)
  line((X(1.0) + 0.03, base - 0.56 * sy), (X(1.28), base - 0.48 * sy), stroke: 0.5pt + c.red)
  content((X(1.3), base - 0.48 * sy), anchor: "west", lab(size: 8.5pt, fill: c.red)[すき間])
  content((X(2.2) + 0.1, base), anchor: "west", lab(size: 8pt, fill: c.orange, w: 0.9cm, al: left)[上の\ 準位])
  content((X(2.2) + 0.1, base - sy), anchor: "west", lab(size: 8pt, fill: c.blue, w: 0.9cm, al: left)[下の\ 準位])
})

// ── 第3章 ─────────────────────────────────────────────
// 図3.1：帯の埋まり方（本編 図5.1 と同じ形と色）。高さは模式的
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let w = 1.9
  let band(x, a, b, fill-to: none) = {
    rect((x, a), (x + w, b), stroke: none, fill: white)
    if fill-to != none { rect((x, a), (x + w, fill-to), stroke: none, fill: c.blue.lighten(50%)) }
    rect((x, a), (x + w, b), stroke: 0.8pt + c.ink)
  }
  line((-0.75, -0.1), (-0.75, 3.6), stroke: ax, mark: hd)
  content((-0.75, 3.65), anchor: "south", lab(size: 8pt, fill: c.sub)[エネルギー])
  // 金属
  band(0, 0, 1.6, fill-to: 0.8)
  band(0, 2.25, 3.3)
  content((w / 2, 0.4), lab(size: 8.5pt)[電子])
  content((w / 2, 1.2), lab(size: 8.5pt)[空席])
  content((w / 2, 2.78), lab(size: 8.5pt)[空席])
  content((w / 2, -0.2), anchor: "north", lab(size: 9pt)[*金属*（銅）])
  // 絶縁体
  let x2 = 4.7
  band(x2, 0, 0.9, fill-to: 0.9)
  band(x2, 2.6, 3.4)
  content((x2 + w / 2, 0.45), lab(size: 8.5pt)[満席])
  content((x2 + w / 2, 3.0), lab(size: 8.5pt)[空席])
  vmark(x2 + w / 2, 0.9, 2.6)
  content((x2 + w / 2 + 0.15, 1.75), anchor: "west", lab(size: 8.5pt, fill: c.red)[5.5 eV])
  content((x2 + w / 2, -0.2), anchor: "north", lab(size: 9pt)[*絶縁体*（ダイヤモンド）])
  // 半導体
  let x3 = 9.6
  band(x3, 0, 1.4, fill-to: 1.4)
  band(x3, 1.9, 3.1)
  for p in ((0.35, 2.05), (1.0, 2.1), (1.55, 2.04)) { edot((x3 + p.at(0), p.at(1)), r: 0.065) }
  for p in ((0.35, 1.26), (1.0, 1.28), (1.55, 1.24)) { hdot((x3 + p.at(0), p.at(1)), r: 0.07) }
  content((x3 + w / 2, 0.6), lab(size: 8.5pt)[ほぼ満席])
  content((x3 + w / 2, 2.6), lab(size: 8.5pt)[ほぼ空席])
  vmark(x3 + w + 0.2, 1.4, 1.9)
  content((x3 + w + 0.35, 1.65), anchor: "west", lab(size: 8.5pt, fill: c.red)[1.12 eV])
  content((x3 + w / 2, -0.2), anchor: "north", lab(size: 9pt)[*半導体*（ケイ素）])
})

// 8つの席の円卓。席 k は ka = 45°×k。席の位置を (sin ka, −cos ka) に置くので、左右の位置が速さ、上下がエネルギー（−2t cos ka）になる
#let table8(o, occ, R: 0.92, empty: c.sub, sum: none) = {
  import cetz.draw: *
  circle(o, radius: R - 0.27, fill: c.gray-l, stroke: 0.5pt + c.line)
  for k in range(8) {
    let v = calc.sin(45deg * k)
    let p = (o.at(0) + R * v, o.at(1) - R * calc.cos(45deg * k))
    if k in occ {
      circle(p, radius: 0.14, fill: c.blue, stroke: none)
      if calc.abs(v) > 0.01 {
        let g = if v > 0 { 1 } else { -1 }
        arr((p.at(0) + g * 0.17, p.at(1)), (p.at(0) + g * (0.17 + 0.42 * calc.abs(v)), p.at(1)), color: c.blue, w: 1.1pt, s: 0.4)
      }
    } else {
      circle(p, radius: 0.14, fill: white, stroke: 1pt + empty)
    }
  }
  if sum != none { content((o.at(0), o.at(1) - R - 0.36), anchor: "north", lab(size: 8.5pt, sum)) }
}
// 図3.2：左の組は満席（1つずつずれても、同じ）。右の組は5人（ずれると、右へ片寄る。合計は 1 + 1/√2 = 1.71）
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let all = range(8)
  let step(x) = arr((x - 0.24, 0), (x + 0.24, 0), color: c.sub, w: 1.4pt, s: 0.5)
  let xs = (0, 3.8, 7.75, 11.55)
  table8((xs.at(0), 0), all, sum: [合計 $0$])
  step(1.9)
  table8((xs.at(1), 0), all, sum: [合計 $0$])
  table8((xs.at(2), 0), (6, 7, 0, 1, 2), sum: [合計 $0$])
  step(9.65)
  table8((xs.at(3), 0), (7, 0, 1, 2, 3), sum: [合計 $+1.71$（右向き）])
  content((1.9, 1.35), anchor: "south", lab(size: 9pt)[*満席*：全員が1つずれても、同じ])
  content((9.65, 1.35), anchor: "south", lab(size: 9pt)[*5人*：1つずれると、右へ片寄る])
  line((5.78, -1.7), (5.78, 1.7), stroke: 0.5pt + c.line)
})

// 図3.3：正方形に並んだ結晶（本編 図5.2 の値、単位は E1）。向きA（X）：1本目 −0.04〜0.775、2本目 1.175〜。向きB（M）：1本目 〜1.590、2本目 1.990〜。
// 電子2つのとき ε_F = 1.27。どちらの向きにもすき間があるのに、合わせるとつながる
#let fig33 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sy = 1.3
  let top = 2.45
  let ef = 1.27
  let w = 2.0
  let Y = v => (v + 0.04) * sy
  line((-0.7, -0.1), (-0.7, Y(top) + 0.25), stroke: ax, mark: hd)
  content((-0.7, Y(top) + 0.3), anchor: "south", lab(size: 8pt, fill: c.sub)[エネルギー])
  let part(x, a, b, col) = {
    rect((x, Y(a)), (x + w, Y(b)), fill: white, stroke: none)
    if a < ef { rect((x, Y(a)), (x + w, Y(calc.min(b, ef))), fill: c.blue.lighten(50%), stroke: none) }
    line((x, Y(b)), (x, Y(a)), (x + w, Y(a)), (x + w, Y(b)), stroke: 1pt + col)
    if b < top { line((x, Y(b)), (x + w, Y(b)), stroke: 1pt + col) }
  }
  part(0, -0.04, 0.775, c.ink)
  part(0, 1.175, top, c.ink)
  part(3.6, -0.04, 1.590, c.ink)
  part(3.6, 1.990, top, c.ink)
  content((1.0, Y(0.975)), lab(size: 8.5pt, fill: c.red)[すき間])
  content((4.6, Y(1.79)), lab(size: 8.5pt, fill: c.red)[すき間])
  content((1.0, Y(0.35)), lab(size: 8.5pt)[下の帯：満席])
  content((4.6, Y(0.5)), lab(size: 8.5pt)[下の帯])
  content((4.6, Y(1.43)), lab(size: 8.5pt)[空席])
  content((1.0, Y(1.9)), lab(size: 8.5pt)[上の帯])
  content((4.6, Y(2.23)), lab(size: 8.5pt)[上の帯])
  // 合わせる
  let x = 8.2
  rect((x, Y(-0.04)), (x + w, Y(ef)), fill: c.blue.lighten(50%), stroke: none)
  line((x, Y(top)), (x, Y(-0.04)), (x + w, Y(-0.04)), (x + w, Y(top)), stroke: 1pt + c.ink)
  content((x + w / 2, Y(0.55)), lab(size: 8.5pt)[電子])
  content((x + w / 2, Y(1.85)), lab(size: 8.5pt)[空席])
  arr((6.35, Y(1.1)), (7.45, Y(1.1)), color: c.sub, w: 1.4pt)
  line((-0.35, Y(ef)), (x + w + 0.35, Y(ef)), stroke: dash(c.blue, w: 1pt))
  content((x + w + 0.42, Y(ef)), anchor: "west", lab(size: 8.5pt, fill: c.blue, w: 1.9cm, al: left)[ここまで\ 電子が詰まる])
  content((1.0, -0.2), anchor: "north", lab(size: 8.5pt)[ある向き])
  content((4.6, -0.2), anchor: "north", lab(size: 8.5pt)[別の向き])
  content((x + w / 2, -0.2), anchor: "north", lab(size: 8.5pt)[全部の向きを合わせる])
})

// ── 第4章 ─────────────────────────────────────────────
// 図4.1：(a) 帯 −cos(πt)（上）と、その傾き sin(πt)（下）。t = ka/π。底で接する放物線 −1 + (πt)²/2。
// (b) 位置と時間：散乱なし (1 − cos 2πτ)/2。散乱ありは 0.125 周期ごとに底へもどるので、(1 − cos(2π·0.125))/2 = 0.146 ずつ進む（散乱の間隔は大きく描いた）
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.05
  let (yE, yv) = (2.65, 0.0)
  let (hE, hv) = (0.85, 0.65)
  let x0 = -1.2 * sx
  line((x0, yE - 1.25 * hE), (x0, yE + 1.3 * hE), stroke: ax, mark: hd)
  content((x0 - 0.3, yE + 1.3 * hE + 0.05), anchor: "south-west", lab(size: 8pt, fill: c.sub)[エネルギー])
  line((x0, yv - 1.2 * hv), (x0, yv + 1.35 * hv), stroke: ax, mark: hd)
  content((x0 - 0.3, yv + 1.35 * hv + 0.03), anchor: "south-west", lab(size: 8pt, fill: c.sub)[速度])
  line((x0, yv), (1.15 * sx, yv), stroke: ax, mark: hd)
  content((1.15 * sx + 0.05, yv), anchor: "west", lab(size: 8pt, fill: c.sub)[波数])
  for t in (-1, 1) { line((t * sx, yv - 1.15 * hv), (t * sx, yE + 1.1 * hE), stroke: dash(c.sub, w: 0.5pt, d: "dotted")) }
  curve(t => (t * sx, yE + hE * (-1 + calc.pow(calc.pi * t, 2) / 2)), -0.56, 0.56, n: 60, stroke: dash(c.sub, w: 1pt))
  curve(t => (t * sx, yE - hE * calc.cos(calc.pi * t)), -1, 1, n: 120, stroke: 1.4pt + c.blue)
  curve(t => (t * sx, yv + hv * calc.sin(calc.pi * t)), -1, 1, n: 120, stroke: 1.4pt + c.blue)
  // 同じ力で波数が増える。水平な接線の両側で傾きの変化を比べる。
  for (t, s) in ((0, 1), (1, -1)) {
    let x = t * sx
    let y = yE - s * hE
    line((x - 0.71, y), (x + 0.71, y), stroke: 1.15pt + c.ink)
    curve(u => (x + sx * u, y + s * hE * calc.pow(calc.pi * u, 2) / 2), -0.29, 0.29, stroke: 1.65pt + c.orange)
  }
  for (x, y, s, t) in ((4.73, 3.88, 1, [① 底　速度は増加]), (8.55, 3.88, -1, [③ 頂上　速度は減少])) {
    curve(u => (x + u, y + s * (1.7 * u * u - 0.16)), -0.42, 0.42, stroke: 1.25pt + c.orange)
    content((x + 0.55, y), anchor: "west", lab(t))
  }
  let num(p, n) = {
    circle(p, radius: 0.17, fill: c.blue, stroke: 1pt + white)
    content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
  }
  for (t, n) in ((0, 1), (0.5, 2), (1, 3), (-0.5, 4)) {
    line((t * sx, yE - hE * calc.cos(calc.pi * t)), (t * sx, yv + hv * calc.sin(calc.pi * t)), stroke: dash(c.line, w: 0.5pt))
    num((t * sx, yE - hE * calc.cos(calc.pi * t)), n)
    num((t * sx, yv + hv * calc.sin(calc.pi * t)), n)
  }
  arr((-0.75, yE - 1.42 * hE), (0.75, yE - 1.42 * hE), color: c.green, w: 1.3pt)
  content((0.85, yE - 1.42 * hE), anchor: "west", lab(size: 8.5pt, fill: c.green)[力])
  for (t, s) in ((-1, [$-pi \/ a$]), (1, [$pi \/ a$])) {
    content((t * sx, yv - 1.2 * hv), anchor: "north", lab(size: 8.5pt, fill: c.sub, s))
  }
  content((0, yv - 1.95 * hv), anchor: "north", lab(size: 8.5pt)[(a)　坂の傾きが、速度])
  // (b)
  let xo = 4.9
  let tx = 2.85
  let hx = 1.1
  let y0 = -0.35
  line((xo, y0), (xo + 2.12 * tx, y0), stroke: ax, mark: hd)
  content((xo + 2.12 * tx + 0.05, y0), anchor: "west", lab(size: 8pt, fill: c.sub)[時間])
  line((xo, y0), (xo, y0 + 3.25), stroke: ax, mark: hd)
  content((xo, y0 + 3.3), anchor: "south", lab(size: 8pt, fill: c.sub)[位置])
  curve(t => (xo + t * tx, y0 + hx * (1 - calc.cos(2 * calc.pi * t)) / 2), 0, 2, n: 160, stroke: 1.4pt + c.blue)
  let st = 0.125
  let rise = (1 - calc.cos(2 * calc.pi * st)) / 2
  let pts = ()
  for k in range(16) {
    for i in range(7) {
      let u = i / 6 * st
      pts.push((xo + (k * st + u) * tx, y0 + hx * (k * rise + (1 - calc.cos(2 * calc.pi * u)) / 2)))
    }
  }
  line(..pts, stroke: 1.2pt + c.ink)
  content((xo + 0.85 * tx, y0 + 2.1), anchor: "east", lab(size: 8.5pt, w: 2.4cm, al: right)[ときどき\ 散乱される])
  content((xo + 1.5 * tx, y0 + 0.3), anchor: "south", lab(size: 8.5pt, fill: c.blue)[散乱なし])
  content((xo + 1.05 * tx, yv - 1.95 * hv), anchor: "north", lab(size: 8.5pt)[(b)　行ったり来たりか、一方へか])
})

// 図4.2：空席が1つの円卓。席 135° が空くと、残り7人の合計は −0.71。1つずれると空席は 180°（速さ 0）で、合計 0。右はどちらも、同じ電流を運ぶ正の粒
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let plus(p, v) = {
    circle(p, radius: 0.24, fill: c.orange-l, stroke: 1.2pt + c.orange)
    content(p, text(size: 10pt, weight: "bold", fill: c.orange)[$+$])
    if v > 0 { arr((p.at(0) + 0.27, p.at(1)), (p.at(0) + 0.27 + 0.5 * v * 1.4, p.at(1)), color: c.orange, w: 1.4pt, s: 0.5) }
  }
  let occ(k0) = range(8).filter(k => k != k0)
  let block(x, k0, s1, s2, v) = {
    table8((x, 0), occ(k0), empty: c.orange, sum: s1)
    content((x + 1.95, 0), text(size: 13pt)[$=$])
    plus((x + 2.7, 0), v)
    content((x + 2.85, -0.36), anchor: "north", lab(size: 8.5pt, fill: c.orange, s2))
    arr((x - 0.45, 1.5), (x + 0.45, 1.5), color: c.green, w: 1.3pt)
    content((x + 0.53, 1.5), anchor: "west", lab(size: 8.5pt, fill: c.green)[力])
    arr((x + 3.15, 1.5), (x + 2.25, 1.5), color: c.green, w: 1.3pt)
    content((x + 3.23, 1.5), anchor: "west", lab(size: 8.5pt, fill: c.green)[力])
  }
  block(0, 3, [7人の合計 $-0.71$], [速度 $+0.71$], 0.7071)
  arr((4.6, 0), (5.35, 0), color: c.sub, w: 1.4pt, s: 0.55)
  content((4.97, 0.12), anchor: "south", lab(size: 8.5pt, fill: c.sub, w: 1.4cm)[1つ\ ずれる])
  block(7.45, 4, [7人の合計 $0$], [速度 $0$], 0)
})

// ── 第5章 ─────────────────────────────────────────────
// 図5.1：ケイ素の中のリン1つと、余った電子の雲（半径 2.4 nm = 原子の間隔 0.24 nm の10倍）。雲の濃さは e^{−2r/a*}。
// 右の点は、同じ縮尺の水素原子（半径 0.053 nm）
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let g = 0.17
  let R = 10 * g
  let n = 12
  for k in range(24, 0, step: -1) {
    let r = k / 24 * 1.25 * R
    circle((0, 0), radius: r, fill: c.blue.transparentize(95.5%), stroke: none)
  }
  for i in range(-n, n + 1) {
    for j in range(-n, n + 1) {
      if i != 0 or j != 0 { circle((i * g, j * g), radius: 0.028, fill: c.sub.lighten(25%), stroke: none) }
    }
  }
  circle((0, 0), radius: R, stroke: dash(c.blue, w: 1pt))
  circle((0, 0), radius: 0.15, fill: c.orange, stroke: 0.8pt + white)
  content((0, 0), text(size: 8pt, weight: "bold", fill: white)[$+$])
  line((0.12, 0.1), (2.55, 1.35), stroke: 0.5pt + c.orange)
  content((2.6, 1.35), anchor: "west", lab(size: 8.5pt, fill: c.orange)[リンのイオン（正）])
  line((R * calc.cos(-15deg), R * calc.sin(-15deg)), (2.55, 0.35), stroke: 0.5pt + c.blue)
  content((2.6, 0.35), anchor: "west", lab(size: 8.5pt, fill: c.blue)[余った電子の雲の大きさ（半径 2.4 nm）])
  line((11 * g, -7 * g), (2.55, -0.65), stroke: 0.5pt + c.sub)
  content((2.6, -0.65), anchor: "west", lab(size: 8.5pt, fill: c.sub)[ケイ素の原子（間隔 0.24 nm）])
  circle((2.85, -1.6), radius: 0.053 / 0.24 * g, fill: c.blue, stroke: none)
  content((3.1, -1.6), anchor: "west", lab(size: 8.5pt)[水素原子（同じ縮尺）])
})

// 図5.2：電子と正孔の数（1 m³ あたり、10倍ごとの目盛り）。n_i = 9e15、混ぜもの 1e22、少ないほう n_i²/1e22 = 8.1e9
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let u = 0.66
  let X = v => (v - 9) * u
  let li = 15.954
  let (hi, lo) = (22.0, 9.908)
  let ys = (2.6, 1.45, 0.3)
  line((X(9) - 0.3, -0.45), (X(23) + 0.2, -0.45), stroke: ax, mark: hd)
  for v in (10, 13, 16, 19, 22) {
    line((X(v), -0.51), (X(v), -0.39), stroke: ax)
    content((X(v), -0.6), anchor: "north", lab(size: 8pt, fill: c.sub)[$10^#v$])
  }
  content((X(23) + 0.25, -0.45), anchor: "west", lab(size: 8pt, fill: c.sub, w: 1.7cm, al: left)[1 m³ あたり\ の数])
  line((X(li), -0.45), (X(li), 3.05), stroke: dash(c.sub, w: 0.7pt))
  for (y, t) in ((ys.at(0), [混ぜものなし]), (ys.at(1), [リンを混ぜる]), (ys.at(2), [ホウ素を混ぜる])) {
    content((X(9) - 0.5, y), anchor: "east", lab(size: 9pt, t))
  }
  edot((X(li), ys.at(0) + 0.14), r: 0.11)
  hdot((X(li), ys.at(0) - 0.14), r: 0.105)
  content((X(li) + 0.25, ys.at(0) + 0.16), anchor: "west", lab(size: 8.5pt, fill: c.blue)[電子])
  content((X(li) + 0.25, ys.at(0) - 0.16), anchor: "west", lab(size: 8.5pt, fill: c.orange)[正孔（同じ数）])
  for (y, right, left, cr, cl, tr, tl) in (
    (ys.at(1), edot, hdot, c.blue, c.orange, [電子], [正孔]),
    (ys.at(2), hdot, edot, c.orange, c.blue, [正孔], [電子]),
  ) {
    arr((X(li), y), (X(hi) - 0.16, y), color: cr, w: 1.2pt)
    arr((X(li), y), (X(lo) + 0.16, y), color: cl, w: 1.2pt)
    right((X(hi), y), r: 0.11)
    left((X(lo), y), r: 0.11)
    content((X(hi) + 0.2, y), anchor: "west", lab(size: 8.5pt, fill: cr, tr))
    content((X(lo), y + 0.16), anchor: "south", lab(size: 8.5pt, fill: cl, tl))
    content(((X(li) + X(hi)) / 2, y + 0.1), anchor: "south", lab(size: 8.5pt, fill: cr)[約100万倍])
    content(((X(li) + X(lo)) / 2 + 0.25, y + 0.1), anchor: "south", lab(size: 8.5pt, fill: cl)[約100万分の1])
  }
})

// ── 第6章 ─────────────────────────────────────────────
// 段差の形（本編 図9.2 と同じ、放物線をつないだ形）。x < −w で 1、x > w で 0
#let stepf(x, w) = 1 - (if x < -w { 0 } else if x < 0 { 0.5 * calc.pow((x + w) / w, 2) } else if x < w { 1 - 0.5 * calc.pow((w - x) / w, 2) } else { 1 })
// 図6.1：つなぐ前、つないだ直後、つり合い。下は電子から見たエネルギーの段差（eV_bi = 0.72 eV）
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (w, h) = (1.85, 1.3)
  let ion(p, s, col) = {
    circle(p, radius: 0.13, fill: white, stroke: 0.6pt + col)
    content(p, text(size: 8pt, fill: col, s))
  }
  let ixs = (0.27, 0.84, 1.41)
  let iys = (0.28, 0.98)
  let side(x, y, kind, clear: 0) = {
    // kind "p"：負のイオンと正孔。"n"：正のイオンと電子。clear：つなぎ目側の何列ぶん、運び手が消えたか
    let col = if kind == "p" { c.orange } else { c.blue }
    rect((x, y), (x + w, y + h), fill: if kind == "p" { c.orange-l } else { c.blue-l }, stroke: 0.7pt + c.ink)
    for i in range(3) {
      let xi = if kind == "p" { x + w - ixs.at(i) } else { x + ixs.at(i) }
      for yy in iys {
        ion((xi, y + yy), if kind == "p" [$-$] else [$+$], c.ink)
        if i >= clear {
          let q = (xi + 0.29 * (if kind == "p" { -1 } else { 1 }), y + 0.63 + (yy - 0.63) * 0.35)
          if kind == "p" { hdot(q, r: 0.075) } else { edot(q, r: 0.075) }
        }
      }
    }
  }
  let y1 = 3.3
  // つなぐ前
  side(0, y1, "p")
  side(w + 0.35, y1, "n")
  content((w / 2, y1 + h + 0.08), anchor: "south", lab(size: 8.5pt, fill: c.orange)[p 型])
  content((w * 1.5 + 0.35, y1 + h + 0.08), anchor: "south", lab(size: 8.5pt, fill: c.blue)[n 型])
  content((w + 0.17, y1 - 0.12), anchor: "north", lab(size: 8.5pt)[① つなぐ前])
  // 直後
  let x2 = 5.1
  side(x2, y1, "p")
  side(x2 + w, y1, "n")
  arr((x2 + w + 0.75, y1 + h + 0.22), (x2 + w - 0.75, y1 + h + 0.22), color: c.blue, w: 1.3pt)
  content((x2 + w + 0.82, y1 + h + 0.22), anchor: "west", lab(size: 8.5pt, fill: c.blue)[電子])
  arr((x2 + w - 0.75, y1 + h + 0.52), (x2 + w + 0.75, y1 + h + 0.52), color: c.orange, w: 1.3pt)
  content((x2 + w - 0.82, y1 + h + 0.52), anchor: "east", lab(size: 8.5pt, fill: c.orange)[正孔])
  content((x2 + w, y1 - 0.12), anchor: "north", lab(size: 8.5pt)[② 相手の側へ広がる])
  // つり合い
  let x3 = 10.0
  side(x3, y1, "p", clear: 1)
  side(x3 + w, y1, "n", clear: 1)
  line((x3 + w - 0.56, y1), (x3 + w - 0.56, y1 + h), stroke: dash(c.ink, w: 0.8pt))
  line((x3 + w + 0.56, y1), (x3 + w + 0.56, y1 + h), stroke: dash(c.ink, w: 0.8pt))
  arr((x3 + w + 0.56, y1 + h + 0.22), (x3 + w - 0.56, y1 + h + 0.22), color: c.red, w: 1.5pt)
  content((x3 + w, y1 + h + 0.32), anchor: "south", lab(size: 8.5pt, fill: c.red)[電場])
  content((x3 + w, y1 - 0.12), anchor: "north", lab(size: 8.5pt)[③ つり合い（破線の中が空乏層）])
  // 段差
  let xc = 7.1
  let ww = 0.95
  let H = 1.15
  let yb = 0.55
  let E = x => yb + H * stepf(x, ww)
  rect((xc - 4.0, yb - 0.35), (xc - ww, yb + H + 0.75), fill: c.orange-l, stroke: none)
  rect((xc + ww, yb - 0.35), (xc + 4.0, yb + H + 0.75), fill: c.blue-l, stroke: none)
  curve(t => (xc + t, E(t)), -4.0, 4.0, n: 120, stroke: 1.4pt + c.ink)
  content((xc - 3.9, yb + H + 0.45), anchor: "west", lab(size: 8.5pt, fill: c.orange)[p 側])
  content((xc + 3.9, yb + H + 0.45), anchor: "east", lab(size: 8.5pt, fill: c.blue)[n 側])
  for p in ((1.3, 0.13), (1.7, 0.27), (2.1, 0.12), (2.5, 0.25), (2.9, 0.13), (3.3, 0.28), (3.7, 0.14), (1.9, 0.45), (2.8, 0.44)) {
    edot((xc + p.at(0), yb + p.at(1)), r: 0.07)
  }
  edot((xc - 2.6, yb + H + 0.13), r: 0.07)
  line((xc - ww - 1.15, yb), (xc + 0.3, yb), stroke: dash(c.sub, w: 0.5pt, d: "dotted"))
  vmark(xc - ww - 0.55, yb, yb + H)
  content((xc - ww - 0.7, yb + H / 2), anchor: "east", lab(size: 8.5pt, fill: c.red)[$e V_"bi" =$ 0.72 eV])
  // 越える・落ちる
  arr((xc + 1.1, yb + 0.75), (xc - 1.0, yb + H + 0.42), color: c.blue, w: 1.2pt)
  content((xc + 0.35, yb + H + 0.2), anchor: "south-west", lab(size: 8.5pt, fill: c.blue)[越える])
  arr((xc - 0.72, yb + H - 0.32), (xc + 0.62, yb + 0.33), color: c.blue, w: 1.2pt)
  content((xc - 0.35, yb + 0.42), anchor: "north-east", lab(size: 8.5pt, fill: c.blue)[落ちる])
  line((xc - 4.4, yb - 0.35), (xc - 4.4, yb + H + 0.75), stroke: ax, mark: hd)
  content((xc - 4.5, yb + 0.9), anchor: "east", lab(size: 8.5pt, fill: c.sub, w: 2.2cm, al: right)[電子の\ エネルギー])
})

// 図6.2：ケイ素のダイオード（1 mm²、I_s = 1.2e-13 A、k_BT/e = 0.0259 V、本編 図9.3 と同じ）の電流（mA）と電圧。
// 左右の小さな絵は、逆向き（段差が高い）と順向き（段差が低い）
#let I62(v) = 1.2e-13 * (calc.exp(v / 0.0259) - 1) * 1000
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 5.0
  let sy = 0.135
  line((-0.34 * sx, 0), (0.77 * sx, 0), stroke: ax, mark: hd)
  line((0, -0.2), (0, 21.5 * sy), stroke: ax, mark: hd)
  content((0.77 * sx + 0.05, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[電圧（V）])
  content((0, 21.5 * sy + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[電流（mA）])
  for v in (-0.2, 0.2, 0.4, 0.6) {
    line((v * sx, -0.05), (v * sx, 0.05), stroke: ax)
    content((v * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$#v$])
  }
  for i in (10, 20) {
    line((-0.05, i * sy), (0.05, i * sy), stroke: ax)
    content((-0.1, i * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[#i])
  }
  let vt = 0.0259 * calc.ln(20.5 / 1.2e-10 + 1)
  curve(v => (v * sx, I62(v) * sy), -0.32, vt, n: 240, stroke: 1.6pt + c.blue)
  // 段差の絵
  let pict(xc, y0, H, up, name) = {
    let w = 0.45
    rect((xc - 1.55, y0 - 0.25), (xc - w, y0 + 2.0), fill: c.orange-l, stroke: none)
    rect((xc + w, y0 - 0.25), (xc + 1.55, y0 + 2.0), fill: c.blue-l, stroke: none)
    curve(t => (xc + t, y0 + H * stepf(t, w)), -1.55, 1.55, n: 80, stroke: 1.2pt + c.ink)
    for p in ((0.6, 0.12), (0.85, 0.25), (1.1, 0.11), (1.35, 0.24)) { edot((xc + p.at(0), y0 + p.at(1)), r: 0.06) }
    edot((xc - 1.2, y0 + H + 0.12), r: 0.06)
    arr((xc - 0.42, y0 + H - 0.22), (xc + 0.28, y0 + 0.25), color: c.blue, w: 0.8pt, s: 0.4)
    if up { arr((xc + 0.62, y0 + 0.5), (xc - 0.6, y0 + H + 0.42), color: c.blue, w: 3pt, s: 0.75) }
    content((xc, y0 - 0.35), anchor: "north", lab(size: 8.5pt, name))
  }
  pict(-4.1, 0.75, 1.55, false, [逆向き：越えられない])
  pict(7.0, 0.75, 0.65, true, [順向き：越える数が急増])
  content((-0.18 * sx, 0.1), anchor: "south", lab(size: 8.5pt)[ほぼ 0])
})

// 図6.3：ホール効果を上から見た図（磁場は手前向き、電流は右向き。本編 図10.1 と同じ向きと色）
#let fig63 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let panel(x0, holes, title) = {
    let w = 4.4
    let hh = 1.9
    rect((x0, 0), (x0 + w, hh), stroke: 0.8pt + c.ink, fill: c.gray-l)
    arr((x0 + 0.5, hh + 0.3), (x0 + 2.0, hh + 0.3), color: c.ink, w: 1.1pt, s: 0.5)
    content((x0 + 2.1, hh + 0.3), anchor: "west", lab(size: 8.5pt)[電流])
    let col = if holes { c.orange } else { c.blue }
    for (x, y) in (if holes { ((0.6, 1.2), (1.9, 1.28), (3.3, 1.17)) } else { ((1.0, 1.2), (2.4, 1.28), (3.8, 1.17)) }) {
      let p = (x0 + x, y)
      let g = if holes { 1 } else { -1 }
      if holes { hdot(p, r: 0.11) } else { edot(p, r: 0.11) }
      arr((p.at(0) + g * 0.15, y), (p.at(0) + g * 0.68, y), color: col, w: 1pt, s: 0.42)
      arr((p.at(0), y - 0.15), (p.at(0), y - 0.68), color: c.green, w: 1.2pt, s: 0.45)
    }
    let (bot, top) = if holes { ($+$, $-$) } else { ($-$, $+$) }
    for k in range(8) {
      content((x0 + 0.3 + 0.543 * k, 0.17), text(size: 9pt, weight: "bold", bot))
      content((x0 + 0.3 + 0.543 * k, hh - 0.17), text(size: 9pt, weight: "bold", top))
    }
    let (ya, yb) = if holes { (0.35, 1.55) } else { (1.55, 0.35) }
    arr((x0 + w + 0.3, ya), (x0 + w + 0.3, yb), color: c.red, w: 1.4pt, s: 0.5)
    content((x0 + w + 0.4, 0.95), anchor: "west", lab(size: 8.5pt, fill: c.red, w: 0.9cm, al: left)[横の\ 電場])
    content((x0 + w / 2, -0.2), anchor: "north", lab(size: 8.5pt, title))
  }
  circle((-0.75, 1.3), radius: 0.17, stroke: 0.8pt + c.ink)
  circle((-0.75, 1.3), radius: 0.045, fill: c.ink, stroke: none)
  content((-0.75, 1.02), anchor: "north", lab(size: 8.5pt, w: 1.2cm)[磁場は\ 手前向き])
  panel(0, false, [電子が運ぶとき])
  panel(6.9, true, [正孔が運ぶとき])
  content((2.5, 0.8), anchor: "west", lab(size: 8.5pt, fill: c.green)[磁場の力])
  content((8.9, 0.8), anchor: "west", lab(size: 8.5pt, fill: c.green)[磁場の力])
})
