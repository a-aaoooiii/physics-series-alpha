// 読み物第14巻の図（CeTZ）
// 曲線はすべて式から描く。式と、図に書いた数は checks/check_r14.py で確かめる。
// 色の意味は本編第14巻と同じ：座標の側と変換前の曲線＝青、接線・比べる相手・状態の点＝橙、3つめの量＝緑、
// 境目（セパラトリクス）と運動量・向きの矢印＝赤、等高線と補助＝灰。
// 台車：質量 2 kg、ばね定数 8 N/m。H = p²/4 + 4q²、角振動数 2 rad/s、1 m 引いて放すと E = 4 J。
// 振り子：長さ 1 m、g = 9.8 m/s²。図では mℓ² = 1、g/ℓ = 1 の単位（真下での速さ v は p = v/√9.8）。
// 章のファイルからは、使う図の名前だけを import する（companion.typ の部品を上書きしないように）。

#import "@preview/cetz:0.5.3"
#import "/template/common/physics.typ": c
#import "/template/common/figs.typ": arr, curve, lab, xy-axes, fplot

#let axst = (paint: c.sub, thickness: 0.5pt)
#let axmk = (end: "stealth", fill: c.sub, scale: 0.4)
#let gray-st = (paint: c.sub.lighten(45%), thickness: 0.7pt)

// ── 見取り図（はじめに図0.1、おわりに図0.2）─────────────────
// route: true のとき、この巻でたどった道を、章の番号つきの太い線で重ねる
#let map-draw(route: false) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let node(p, w, h, t1, t2, col, fc, sz: 9.5pt) = {
    rect((p.at(0) - w, p.at(1) - h), (p.at(0) + w, p.at(1) + h), radius: 0.12, fill: fc, stroke: (paint: col, thickness: 1pt))
    content((p.at(0), p.at(1) + if t2 == none { 0 } else { 0.17 }), text(size: sz, weight: "bold", fill: col, t1))
    if t2 != none { content((p.at(0), p.at(1) - 0.21), lab(size: 8pt, fill: c.sub, t2)) }
  }
  let A = (1.35, 0)
  let B = (6.4, 0)
  let C = (6.4, -1.65)
  let D = (1.85, -3.5)
  let E = (6.4, -3.5)
  let F = (10.95, -3.5)
  let I = (1.85, -5.2)
  let G = (6.4, -5.2)
  let J = (10.95, -5.2)
  let h = 0.44
  let w = 1.6
  let st = (paint: c.sub, thickness: 0.8pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  let edges = (
    ((A.at(0) + w, 0), (B.at(0) - w, 0)),
    ((B.at(0), -h), (C.at(0), C.at(1) + 0.5)),
    ((C.at(0) - 2.4, C.at(1) - 0.3), (D.at(0) + 0.5, D.at(1) + h)),
    ((C.at(0), C.at(1) - 0.5), (E.at(0), E.at(1) + h)),
    ((C.at(0) + 2.4, C.at(1) - 0.3), (F.at(0) - 0.5, F.at(1) + h)),
    ((D.at(0), D.at(1) - h), (I.at(0), I.at(1) + h)),
    ((E.at(0), E.at(1) - h), (G.at(0), G.at(1) + h)),
    ((G.at(0) + w, G.at(1)), (J.at(0) - w, J.at(1))),
  )
  if route {
    let rt = (paint: c.purple.transparentize(45%), thickness: 5pt, cap: "round")
    for (p, q) in edges { line(p, q, stroke: rt) }
  }
  for (p, q) in edges {
    let (dx, dy) = (q.at(0) - p.at(0), q.at(1) - p.at(1))
    let l = calc.sqrt(dx * dx + dy * dy)
    let (ux, uy) = (dx / l * 0.07, dy / l * 0.07)
    line((p.at(0) + ux, p.at(1) + uy), (q.at(0) - ux, q.at(1) - uy), stroke: st, mark: mk)
  }
  node(A, w, h, [ラグランジアン $L$], [座標と速度], c.sub, c.gray-l)
  node(B, w, h, [ハミルトニアン $H$], [座標と運動量], c.blue, c.blue-l)
  node(C, 2.5, 0.5, [相空間の流れ], [運動を、地図の上で見る], c.blue, c.blue-l, sz: 11pt)
  node(D, w, h, [ポアソン括弧], [量の変わる速さ], c.orange, c.orange-l)
  node(E, w, h, [正準変換], [地図の描きかえ], c.green, c.green-l)
  node(F, w, h, [リウヴィルの定理], [広さは変わらない], c.red, c.red-l)
  node(I, w, h, [生成子], [保存量と対称性], c.orange, c.orange-l)
  node(G, w, h, [作用 $S$], [運動を導く関数], c.green, c.green-l)
  node(J, w, h, [作用変数 $J$], [軌道が囲む面積], c.green, c.green-l)
  let el(p, a, b) = content(p, anchor: a, lab(size: 8pt, b))
  content((3.875, 0.1), anchor: "south", lab(size: 8pt, w: 2.0cm)[ルジャンドル\ 変換])
  el((6.52, -0.79), "west", [正準方程式])
  el((2.95, -2.42), "east", [量の等高線を\ 横切る速さ])
  el((6.52, -2.6), "west", [見やすい変数に])
  el((9.95, -2.42), "west", [点のかたまりを流す])
  el((1.97, -4.35), "west", [$H$ 以外の量でも流す])
  el((6.52, -4.35), "west", [すべてを止める])
  el((8.675, -5.1), "south", [1周分])
  if route {
    let tag(p, n) = {
      circle(p, radius: 0.2, fill: c.purple, stroke: none)
      content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
    }
    tag((3.875, -0.3), 1)
    tag((6.1, -0.79), 2)
    tag((3.55, -2.78), 3)
    tag((6.1, -2.6), 3)
    tag((9.25, -2.78), 4)
    tag((6.1, -4.35), 5)
    tag((8.675, -5.5), 5)
    tag((1.55, -4.35), 6)
  }
})
#let figmap = map-draw(route: false)
#let figmap2 = map-draw(route: true)

// ── 第1章 ─────────────────────────────────────────────
// 図1.1：x² の接線 y = 2a x − a²（a = −1.5, −1, …, 1.5）。傾き 2 の接線（a = 1）は縦軸と −1 で交わる
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.6, 0.7)
  let (yl, yh) = (-2.5, 3.1)
  for a in (-1.5, -1, -0.5, 0, 0.5, 1, 1.5) {
    let m = 2 * a
    let (x0, x1) = (-1.95, 1.95)
    if m != 0 {
      let xs = ((yl + a * a) / m, (yh + a * a) / m)
      x0 = calc.max(x0, calc.min(..xs))
      x1 = calc.min(x1, calc.max(..xs))
    }
    let sel = a == 1
    line((x0 * sx, (m * x0 - a * a) * sy), (x1 * sx, (m * x1 - a * a) * sy), stroke: if sel { (paint: c.orange, thickness: 1.5pt) } else { gray-st })
  }
  line((-2.1 * sx, 0), (2.15 * sx, 0), stroke: axst, mark: axmk)
  line((0, yl * sy - 0.1), (0, yh * sy + 0.35), stroke: axst, mark: axmk)
  content((2.15 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  fplot(x => x * x, -1.72, 1.72, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.4pt))
  content((-1.75 * sx, 3.1 * sy), anchor: "south", lab(fill: c.blue)[$x^2$])
  circle((sx, sy), radius: 0.07, fill: c.blue, stroke: none)
  content((2.0 * sx, sy), anchor: "west", lab(size: 8pt)[接点（高さ 1）])
  line((sx + 0.12, sy), (1.97 * sx, sy), stroke: (paint: c.ink, thickness: 0.5pt))
  circle((0, -sy), radius: 0.07, fill: c.orange, stroke: none)
  content((2.0 * sx, -sy), anchor: "west", lab(size: 8pt, fill: c.orange)[傾き 2 の接線の切片 $-1$])
  line((0.1, -sy), (1.97 * sx, -sy), stroke: (paint: c.orange, thickness: 0.5pt))
})

// 図1.2：x² と (x − 3)² に、傾き 2 の接線 y = 2x − 1、y = 2x − 7
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.35, 0.31)
  line((-0.7 * sx, 0), (5.6 * sx, 0), stroke: axst, mark: axmk)
  line((0, -7.7 * sy), (0, 5.2 * sy), stroke: axst, mark: axmk)
  content((5.6 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  line((0, sy), (4 * sx, sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  fplot(x => x * x, -0.6, 2.1, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.3pt))
  fplot(x => (x - 3) * (x - 3), 0.95, 5.1, sx: sx, sy: sy, stroke: (paint: c.green, thickness: 1.3pt))
  // 同じ傾きのまま縦軸を越えて延ばす。切片の差は横のずれの2倍。
  for (a, end, col) in ((1, 2.7, c.blue), (4, 5.5, c.green)) {
    let y(x) = 1 + 2 * (x - a)
    line((-0.28 * sx, y(-0.28) * sy), (end * sx, y(end) * sy), stroke: (paint: col, thickness: 1pt, dash: "dashed"))
    line((a * sx, 0), (a * sx, sy), stroke: axst)
    content((a * sx, -0.18), anchor: "north", lab(fill: col)[#a])
  }
  for (x, y, col) in ((1, 1, c.blue), (4, 1, c.green), (0, -1, c.blue), (0, -7, c.green)) {
    circle((x * sx, y * sy), radius: 0.065, fill: col, stroke: none)
  }
  content((-0.12, sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$1$])
  content((-0.56, -sy), anchor: "east", lab(size: 8.5pt, fill: c.blue)[$-1$])
  content((-0.56, -7 * sy), anchor: "east", lab(size: 8.5pt, fill: c.green)[$-7$])
  content((2.0 * sx - 0.12, 4.4 * sy), anchor: "south-east", lab(fill: c.blue)[$x^2$])
  content((5.1 * sx + 0.05, 4.6 * sy), anchor: "west", lab(fill: c.green)[$(x - 3)^2$])
  content((2.35 * sx, -5.2 * sy), anchor: "west", lab[切片の差は $2 times 3 = 6$])
})

// ── 第2章 ─────────────────────────────────────────────
// 図2.1：台車 q = cos 2t、p = −4 sin 2t（周期 π s）。左は q-t、右は相空間。灰色は 0.5 m、1.5 m 引いたとき（E = 1、9）
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let num(p, n) = {
    circle(p, radius: 0.17, fill: white, stroke: (paint: c.orange, thickness: 0.9pt))
    content(p, text(size: 8pt, weight: "bold", fill: c.orange, str(n)))
  }
  // 左
  let (sx, sy) = (1.45, 1.15)
  line((-0.15, 0), (3.75 * sx, 0), stroke: axst, mark: axmk)
  line((0, -1.45 * sy), (0, 1.55 * sy), stroke: axst, mark: axmk)
  content((3.75 * sx + 0.05, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$（s）])
  content((0, 1.57 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[位置 $q$（m）])
  fplot(t => calc.cos(2 * t), 0, 3.5, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.3pt))
  for (k, dx, dy) in ((0, 0.3, 0.14), (1, 0.3, 0.2), (2, 0, -0.32), (3, -0.3, 0.2)) {
    let t = k * calc.pi / 4
    circle((t * sx, calc.cos(2 * t) * sy), radius: 0.065, fill: c.orange, stroke: none)
    num((t * sx + dx, calc.cos(2 * t) * sy + dy), k + 1)
  }
  line((calc.pi * sx, -0.06), (calc.pi * sx, 0.06), stroke: axst)
  content((calc.pi * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$3.14$])
  for y in (-1, 1) {
    line((-0.06, y * sy), (0.06, y * sy), stroke: axst)
    content((-0.12, y * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#y$])
  }
  // 右
  let ox = 9.35
  let (qx, py) = (1.35, 0.29)
  line((ox - 1.75 * qx, 0), (ox + 1.8 * qx, 0), stroke: axst, mark: axmk)
  line((ox, -6.5 * py), (ox, 7.0 * py), stroke: axst, mark: axmk)
  content((ox + 1.8 * qx + 0.05, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$q$（m）])
  content((ox, 7.05 * py), anchor: "south", lab(size: 8pt, fill: c.sub)[運動量 $p$（kg·m/s）])
  for r in (0.5, 1.5) {
    curve(u => (ox + r * calc.sin(u) * qx, 4 * r * calc.cos(u) * py), 0, 2 * calc.pi, n: 120, stroke: gray-st)
    arr((ox - 0.1, 4 * r * py), (ox + 0.12, 4 * r * py), color: c.sub.lighten(45%), w: 0.7pt, s: 0.4)
  }
  curve(u => (ox + calc.sin(u) * qx, 4 * calc.cos(u) * py), 0, 2 * calc.pi, n: 120, stroke: (paint: c.blue, thickness: 1.3pt))
  // 外側の等高線に接する速度を、図の縮尺に合わせる。
  let r = 1.5
  let p(t) = (ox + r * qx * (1 + t) / calc.sqrt(2), 4 * r * py * (1 - t) / calc.sqrt(2))
  line(p(-0.38), p(0.38), stroke: c.orange + 1.3pt)
  arr(p(0), p(0.31), color: c.red, w: 1.65pt, s: 0.56)
  circle(p(0), radius: 0.065, fill: c.red, stroke: none)
  for (k, dx, dy) in ((0, 0.28, 0.26), (1, 0.27, -0.26), (2, -0.28, 0.26), (3, -0.27, 0.26)) {
    let u = calc.pi / 2 + k * calc.pi / 2
    let P = (ox + calc.sin(u) * qx, 4 * calc.cos(u) * py)
    circle(P, radius: 0.065, fill: c.orange, stroke: none)
    num((P.at(0) + dx, P.at(1) + dy), k + 1)
  }
})

// 図2.2：振り子の相空間。H = p²/2 − cos θ。真下での速さ 3、5、√39.2、7、8 m/s（p = v/√9.8）
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.98, 0.8)
  let th1 = 1.25 * calc.pi
  let E22(v) = v * v / 19.6 - 1
  let pt(E, u) = calc.sqrt(calc.max(0, 2 * (E + calc.cos(u))))
  let yb = -2.95 * sy
  for k in (-2, -1, 0, 1, 2) {
    line((k * calc.pi / 2 * sx, 2.75 * sy), (k * calc.pi / 2 * sx, yb - 0.05), stroke: (paint: c.line, thickness: 0.5pt, dash: "dotted"))
  }
  line((-th1 * sx - 0.15, 0), (th1 * sx + 0.2, 0), stroke: axst, mark: axmk)
  line((0, -2.7 * sy), (0, 3.05 * sy), stroke: axst, mark: axmk)
  content((th1 * sx + 0.25, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$theta$])
  content((0, 3.08 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[$p$])
  for v in (3, 5) {
    let E = E22(v)
    let tm = calc.acos(-E) / 1rad
    for s in (1, -1) {
      curve(u => (tm * calc.sin(u) * sx, s * pt(E, tm * calc.sin(u)) * sy), -calc.pi / 2, calc.pi / 2, n: 80, stroke: (paint: c.blue, thickness: 1.2pt))
      arr((-s * 0.55 * sx, s * pt(E, 0.55) * sy), (-s * 0.35 * sx, s * pt(E, 0.35) * sy), color: c.blue, w: 1.1pt, s: 0.5)
    }
    content((0.07, pt(E, 0) * sy - 0.05), anchor: "north-west", lab(size: 8.5pt, fill: c.blue)[#v])
  }
  for s in (1, -1) {
    curve(u => (u * sx, s * 2 * calc.abs(calc.cos(u / 2)) * sy), -th1, th1, n: 160, stroke: (paint: c.red, thickness: 1.8pt))
    for v in (7, 8) {
      curve(u => (u * sx, s * pt(E22(v), u) * sy), -th1, th1, n: 120, stroke: (paint: c.green, thickness: 1.2pt, dash: "dashed"))
      arr((s * 1.9 * sx, s * pt(E22(v), 1.9) * sy), (s * 2.12 * sx, s * pt(E22(v), 2.12) * sy), color: c.green, w: 1.1pt, s: 0.5)
    }
  }
  content((th1 * sx + 0.1, pt(E22(8), th1) * sy + 0.06), anchor: "west", lab(size: 8pt, fill: c.green)[8（回転）])
  content((th1 * sx + 0.1, pt(E22(7), th1) * sy), anchor: "west", lab(size: 8pt, fill: c.green)[7（回転）])
  content((th1 * sx + 0.1, 2 * calc.abs(calc.cos(th1 / 2)) * sy - 0.04), anchor: "west", lab(size: 8pt, fill: c.red)[約 6.3（境目）])
  circle((0, 0), radius: 0.08, fill: c.ink, stroke: none)
  for k in (-1, 1) {
    circle((k * calc.pi * sx, 0), radius: 0.09, fill: white, stroke: (paint: c.ink, thickness: 0.9pt))
  }
  // 角ごとの振り子の向き
  let L = 0.48
  for (k, nm) in ((-2, [$-180 degree$]), (-1, [$-90 degree$]), (0, [$0 degree$]), (1, [$90 degree$]), (2, [$180 degree$])) {
    let a = k * calc.pi / 2
    let O = (a * sx, yb - 0.5)
    let B = (O.at(0) + L * calc.sin(a), O.at(1) - L * calc.cos(a))
    line(O, B, stroke: (paint: c.ink, thickness: 1pt))
    circle(O, radius: 0.04, fill: c.ink, stroke: none)
    circle(B, radius: 0.1, fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.9pt))
    content((a * sx, yb - 1.12), anchor: "north", lab(size: 8pt, fill: c.sub, nm))
  }
  content((-th1 * sx - 0.1, yb - 0.5), anchor: "east", lab(size: 8pt, fill: c.sub)[振り子の\ 向き])
})

// 図2.3：谷 U = q²/2 と、山 U = −q²/2（m = 1 の単位）。下は相空間：円（楕円）と、双曲線 p² − q² = 一定。赤は境目 p = ±q
#let fig23 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.88
  let R = 1.5
  for (ox, sg, nm, col) in ((0, 1, [谷の底（安定）], c.blue), (6.2, -1, [山の頂上（不安定）], c.red)) {
    // 上：U
    let oy = 2.6
    line((ox - R * s - 0.1, oy), (ox + R * s + 0.25, oy), stroke: axst, mark: axmk)
    content((ox + R * s + 0.3, oy), anchor: "west", lab(size: 8pt, fill: c.sub)[$q$])
    curve(q => (ox + q * s, oy + sg * q * q / 2 * 0.8), -1.35, 1.35, n: 60, stroke: (paint: c.blue, thickness: 1.3pt))
    content((ox + 1.35 * s + 0.08, oy + sg * 0.72), anchor: "west", lab(fill: c.blue)[$U$])
    circle((ox, oy + 0.11), radius: 0.11, fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.9pt))
    content((ox, oy + 0.85), anchor: "south", text(size: 8.5pt, weight: "bold", nm))
    // 下：相空間
    line((ox - R * s - 0.1, 0), (ox + R * s + 0.25, 0), stroke: axst, mark: axmk)
    line((ox, -R * s - 0.05), (ox, R * s + 0.25), stroke: axst, mark: axmk)
    content((ox + R * s + 0.3, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$q$])
    content((ox, R * s + 0.27), anchor: "south", lab(size: 8pt, fill: c.sub)[$p$])
    if sg == 1 {
      for r in (0.4, 0.8, 1.2) {
        curve(u => (ox + r * calc.sin(u) * s, r * calc.cos(u) * s), 0, 2 * calc.pi, n: 90, stroke: (paint: c.blue, thickness: 1.2pt))
        for u in (0.7, 0.7 + calc.pi) {
          arr((ox + r * calc.sin(u) * s, r * calc.cos(u) * s), (ox + r * calc.sin(u + 0.12 / r) * s, r * calc.cos(u + 0.12 / r) * s), color: c.blue, w: 1.1pt, s: 0.5)
        }
      }
      circle((ox, 0), radius: 0.07, fill: c.ink, stroke: none)
    } else {
      for a in (0.45, 0.85) {
        let um = calc.ln(R / a + calc.sqrt(R * R / (a * a) - 1))
        for t in (1, -1) {
          // p² − q² = a²（上・下）と q² − p² = a²（左・右）。流れは q̇ = p、ṗ = q
          let g(u) = (ox + a * calc.sinh(u) * s, t * a * calc.cosh(u) * s)
          curve(g, -um, um, n: 60, stroke: (paint: c.blue, thickness: 1.2pt))
          arr(g(t * 0.62), g(t * 0.8), color: c.blue, w: 1.1pt, s: 0.5)
          let h(u) = (ox + t * a * calc.cosh(u) * s, a * calc.sinh(u) * s)
          curve(h, -um, um, n: 60, stroke: (paint: c.blue, thickness: 1.2pt))
          arr(h(t * 0.62), h(t * 0.8), color: c.blue, w: 1.1pt, s: 0.5)
        }
      }
      line((ox - R * s, -R * s), (ox + R * s, R * s), stroke: (paint: c.red, thickness: 1.2pt))
      line((ox - R * s, R * s), (ox + R * s, -R * s), stroke: (paint: c.red, thickness: 1.2pt))
      circle((ox, 0), radius: 0.08, fill: white, stroke: (paint: c.ink, thickness: 0.9pt))
    }
  }
})

// ── 第3章 ─────────────────────────────────────────────
// 図3.1：台車の軌道 p²/4 + 4q² = 4 と、量 qp = ±1、±2、±3 の等高線。±2 の線には (±1/√2, ±2√2) でふれる
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (2.6, 0.43)
  let (qm, pm) = (1.45, 5.0)
  line((-qm * sx - 0.15, 0), (qm * sx + 0.65, 0), stroke: axst, mark: axmk)
  line((0, -pm * sy - 0.1), (0, pm * sy + 0.35), stroke: axst, mark: axmk)
  content((qm * sx + 0.7, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$q$])
  content((0, pm * sy + 0.38), anchor: "south", lab(size: 8pt, fill: c.sub)[$p$])
  for k in (1, 2, 3) {
    for (a, b) in ((1, 1), (1, -1), (-1, 1), (-1, -1)) {
      let (l0, l1) = (calc.ln(k / pm), calc.ln(qm))
      curve(l => (a * calc.exp(l) * sx, b * k / calc.exp(l) * sy), l0, l1, n: 60, stroke: (paint: c.orange, thickness: 0.9pt, dash: "dashed"))
    }
    let yy = k / qm * sy
    content((qm * sx + 0.08, yy), anchor: "west", lab(size: 8pt, fill: c.orange)[$#k$])
    content((qm * sx + 0.08, -yy), anchor: "west", lab(size: 8pt, fill: c.orange)[$-#k$])
  }
  let g(u) = (calc.sin(u) * sx, 4 * calc.cos(u) * sy)
  curve(g, 0, 2 * calc.pi, n: 120, stroke: (paint: c.blue, thickness: 1.5pt))
  for u in (0.42, 1.18, 0.42 + calc.pi, 1.18 + calc.pi) { arr(g(u), g(u + 0.1), color: c.blue, w: 1.3pt) }
  for k in (0, 1, 2, 3) {
    circle(g(calc.pi / 4 + k * calc.pi / 2), radius: 0.075, fill: c.ink, stroke: none)
  }
  circle((sx, 0), radius: 0.08, fill: c.orange, stroke: (paint: white, thickness: 0.5pt))
  content((0.12, 2.9 * sy), anchor: "north-west", lab(size: 8pt, fill: c.blue)[軌道])
})

// 図3.2：台車の軌道（E = 4）を、Q（上から時計回りの角）と P = H/2 で描き直す。橙は 1/12 周期ごと
// 縮尺は、面積 1 J·s がどちらの図でも 0.56 cm² になるように選ぶ（1.4 × 0.4 = 0.7 × 0.8）
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.4, 0.4)
  let g(u) = (calc.sin(u) * sx, 4 * calc.cos(u) * sy)
  line(..range(120).map(i => g(i * calc.pi / 60)), close: true, fill: c.blue-l, stroke: (paint: c.blue, thickness: 1.3pt))
  line((-1.35 * sx, 0), (1.5 * sx, 0), stroke: axst, mark: axmk)
  line((0, -4.8 * sy), (0, 5.4 * sy), stroke: axst, mark: axmk)
  content((1.5 * sx + 0.05, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$q$])
  content((0, 5.45 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[$p$])
  for k in range(12) { circle(g(k * calc.pi / 6), radius: 0.065, fill: c.orange, stroke: none) }
  arr((0.3, 4 * sy + 0.2), (0.85, 4 * sy + 0.02), color: c.blue, w: 1pt)
  // 描きかえの矢印
  arr((2.6, 0.2), (3.9, 0.2), color: c.sub, w: 1.2pt)
  content((3.25, 0.32), anchor: "south", lab(size: 8pt, fill: c.sub)[描きかえ])
  // 右
  let ox = 4.95
  let oy = -0.8
  let (qx, py) = (0.7, 0.8)
  let W = 2 * calc.pi * qx
  rect((ox, oy), (ox + W, oy + 2 * py), fill: c.blue-l, stroke: none)
  line((ox - 0.15, oy), (ox + W + 0.5, oy), stroke: axst, mark: axmk)
  line((ox, oy - 0.15), (ox, oy + 2 * py + 0.9), stroke: axst, mark: axmk)
  content((ox + W + 0.55, oy), anchor: "west", lab(size: 8pt, fill: c.sub)[$Q$])
  content((ox, oy + 2 * py + 0.94), anchor: "south", lab(size: 8pt, fill: c.sub)[$P$])
  line((ox, oy + 2 * py), (ox + W, oy + 2 * py), stroke: (paint: c.blue, thickness: 1.3pt))
  for k in range(13) { circle((ox + k * calc.pi / 6 * qx, oy + 2 * py), radius: 0.065, fill: c.orange, stroke: none) }
  arr((ox + 1.6, oy + 2 * py + 0.28), (ox + 2.5, oy + 2 * py + 0.28), color: c.blue, w: 1pt)
  line((ox + W, oy - 0.06), (ox + W, oy + 0.06), stroke: axst)
  content((ox + W, oy - 0.13), anchor: "north", lab(size: 8pt, fill: c.sub)[$2 pi$])
  content((ox - 0.12, oy + 2 * py), anchor: "east", lab(size: 8pt, fill: c.sub)[$2$])
  content((ox + W / 2, oy + py), lab(size: 8.5pt, fill: c.blue)[面積 $4 pi approx 12.6$~J·s])
})

// ── 第4章 ─────────────────────────────────────────────
// 図4.1：振り子（長さ 1 m）で、中心 (1.0, 0)、半径 0.4 の円の中の点を、3 s、8 s 後まで運んだ形（scipy で解いた境界の120点。検算で面積を確かめる）
#let bl3 = ((-0.562, -1.163), (-0.534, -1.175), (-0.507, -1.185), (-0.481, -1.194), (-0.456, -1.200), (-0.433, -1.205), (-0.413, -1.207), (-0.397, -1.208), (-0.384, -1.207), (-0.374, -1.205), (-0.367, -1.203), (-0.362, -1.200), (-0.358, -1.197), (-0.354, -1.194), (-0.352, -1.191), (-0.350, -1.188), (-0.348, -1.184), (-0.347, -1.179), (-0.346, -1.174), (-0.346, -1.167), (-0.347, -1.157), (-0.351, -1.145), (-0.357, -1.127), (-0.368, -1.103), (-0.383, -1.073), (-0.402, -1.038), (-0.419, -1.004), (-0.435, -0.972), (-0.450, -0.941), (-0.464, -0.909), (-0.477, -0.878), (-0.489, -0.847), (-0.499, -0.815), (-0.509, -0.783), (-0.518, -0.751), (-0.526, -0.719), (-0.533, -0.686), (-0.539, -0.652), (-0.544, -0.619), (-0.548, -0.584), (-0.552, -0.549), (-0.555, -0.513), (-0.557, -0.477), (-0.558, -0.439), (-0.560, -0.400), (-0.561, -0.359), (-0.562, -0.320), (-0.564, -0.283), (-0.566, -0.248), (-0.569, -0.216), (-0.573, -0.186), (-0.578, -0.158), (-0.584, -0.133), (-0.591, -0.111), (-0.599, -0.091), (-0.608, -0.073), (-0.617, -0.057), (-0.627, -0.043), (-0.637, -0.031), (-0.649, -0.021), (-0.660, -0.012), (-0.673, -0.005), (-0.685, 0.001), (-0.699, 0.006), (-0.713, 0.009), (-0.728, 0.011), (-0.744, 0.012), (-0.761, 0.010), (-0.779, 0.007), (-0.797, 0.003), (-0.815, -0.004), (-0.834, -0.012), (-0.853, -0.023), (-0.872, -0.035), (-0.891, -0.049), (-0.910, -0.065), (-0.928, -0.082), (-0.945, -0.101), (-0.961, -0.121), (-0.977, -0.143), (-0.991, -0.165), (-1.004, -0.189), (-1.016, -0.214), (-1.027, -0.239), (-1.036, -0.265), (-1.045, -0.292), (-1.051, -0.319), (-1.057, -0.347), (-1.061, -0.375), (-1.064, -0.403), (-1.065, -0.432), (-1.065, -0.460), (-1.064, -0.489), (-1.061, -0.518), (-1.057, -0.548), (-1.051, -0.577), (-1.044, -0.606), (-1.036, -0.635), (-1.026, -0.663), (-1.016, -0.692), (-1.004, -0.720), (-0.990, -0.748), (-0.976, -0.776), (-0.960, -0.803), (-0.944, -0.830), (-0.926, -0.856), (-0.907, -0.882), (-0.887, -0.907), (-0.867, -0.932), (-0.845, -0.956), (-0.822, -0.979), (-0.799, -1.002), (-0.775, -1.024), (-0.750, -1.044), (-0.725, -1.065), (-0.699, -1.084), (-0.672, -1.102), (-0.645, -1.119), (-0.617, -1.135), (-0.590, -1.150))
#let bl8 = ((-1.400, 0.011), (-1.398, -0.025), (-1.395, -0.044), (-1.392, -0.051), (-1.390, -0.054), (-1.388, -0.055), (-1.387, -0.056), (-1.386, -0.056), (-1.385, -0.056), (-1.384, -0.056), (-1.382, -0.055), (-1.379, -0.053), (-1.374, -0.047), (-1.362, -0.025), (-1.338, 0.033), (-1.312, 0.094), (-1.286, 0.151), (-1.257, 0.206), (-1.227, 0.259), (-1.194, 0.310), (-1.158, 0.360), (-1.121, 0.408), (-1.081, 0.455), (-1.039, 0.499), (-0.995, 0.542), (-0.949, 0.582), (-0.902, 0.620), (-0.853, 0.656), (-0.803, 0.689), (-0.751, 0.719), (-0.698, 0.746), (-0.645, 0.771), (-0.590, 0.792), (-0.535, 0.810), (-0.480, 0.825), (-0.424, 0.836), (-0.369, 0.844), (-0.314, 0.849), (-0.258, 0.849), (-0.204, 0.847), (-0.150, 0.840), (-0.097, 0.830), (-0.045, 0.817), (0.005, 0.800), (0.054, 0.779), (0.101, 0.755), (0.147, 0.728), (0.191, 0.697), (0.233, 0.664), (0.272, 0.627), (0.310, 0.587), (0.347, 0.543), (0.382, 0.495), (0.419, 0.441), (0.457, 0.383), (0.485, 0.344), (0.507, 0.321), (0.523, 0.308), (0.536, 0.301), (0.547, 0.298), (0.557, 0.297), (0.566, 0.298), (0.575, 0.301), (0.584, 0.307), (0.594, 0.316), (0.604, 0.330), (0.614, 0.349), (0.622, 0.375), (0.628, 0.407), (0.629, 0.444), (0.626, 0.484), (0.618, 0.526), (0.605, 0.570), (0.588, 0.615), (0.566, 0.659), (0.540, 0.702), (0.511, 0.744), (0.477, 0.784), (0.440, 0.823), (0.400, 0.859), (0.358, 0.893), (0.312, 0.925), (0.265, 0.953), (0.216, 0.979), (0.165, 1.001), (0.112, 1.020), (0.058, 1.037), (0.003, 1.049), (-0.053, 1.059), (-0.110, 1.065), (-0.167, 1.068), (-0.225, 1.068), (-0.282, 1.064), (-0.340, 1.058), (-0.398, 1.048), (-0.456, 1.034), (-0.513, 1.018), (-0.570, 0.999), (-0.626, 0.977), (-0.682, 0.952), (-0.736, 0.924), (-0.789, 0.894), (-0.842, 0.861), (-0.893, 0.826), (-0.942, 0.789), (-0.990, 0.749), (-1.036, 0.707), (-1.080, 0.664), (-1.122, 0.619), (-1.162, 0.572), (-1.199, 0.524), (-1.234, 0.474), (-1.266, 0.423), (-1.295, 0.371), (-1.321, 0.319), (-1.344, 0.266), (-1.363, 0.213), (-1.378, 0.160), (-1.390, 0.107), (-1.397, 0.057))
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.5
  for E in (-0.8, -0.5, -0.17) {
    let tm = calc.acos(-E) / 1rad
    for t in (1, -1) {
      curve(u => (tm * calc.sin(u) * s, t * calc.sqrt(calc.max(0, 2 * (E + calc.cos(tm * calc.sin(u))))) * s), -calc.pi / 2, calc.pi / 2, n: 80, stroke: gray-st)
    }
    let P0 = calc.sqrt(2 * (E + 1)) * s
    arr((0.05, -P0), (-0.12, -P0), color: c.sub.lighten(45%), w: 0.7pt, s: 0.4)
  }
  line((-1.65 * s, 0), (1.7 * s, 0), stroke: axst, mark: axmk)
  line((0, -1.45 * s), (0, 1.5 * s), stroke: axst, mark: axmk)
  content((1.73 * s, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$theta$])
  content((0, 1.52 * s), anchor: "south", lab(size: 8pt, fill: c.sub)[$p$])
  let circ = range(90).map(i => (1.0 + 0.4 * calc.cos(i * calc.pi / 45), 0.4 * calc.sin(i * calc.pi / 45)))
  for (pts, col) in ((circ, c.blue), (bl3, c.orange), (bl8, c.green)) {
    line(..pts.map(((a, b)) => (a * s, b * s)), close: true, fill: col.transparentize(55%), stroke: (paint: col, thickness: 1pt))
  }
  content((1.42 * s, 0.3 * s), anchor: "south-west", lab(size: 8.5pt, fill: c.blue)[はじめ])
  content((-1.12 * s, -0.75 * s), anchor: "north-east", lab(size: 8.5pt, fill: c.orange)[3 秒後])
  content((-1.25 * s, 0.95 * s), anchor: "south-east", lab(size: 8.5pt, fill: c.green)[8 秒後])
})

// 図4.2 左：小さな四角が横 1.1 倍、縦 0.9 倍（図では見やすいように 1.3 倍と 1/1.3 倍）。
// 右：抵抗のある台車 q̇ = p/2、ṗ = −8q − 0.5p。1辺 0.5 m × 2 kg·m/s の四角を、0、1、2、3 s まで運ぶ（面積は e^(−0.5t) 倍）
#let flow42(t, q, p) = {
  let O = calc.sqrt(4 - 1 / 16)
  let e = calc.exp(-t / 4)
  let (cc, ss) = (calc.cos(O * t), calc.sin(O * t) / O)
  (e * (cc * q + ss * (q / 4 + p / 2)), e * (cc * p + ss * (-8 * q - p / 4)))
}
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 0.8
  let f = 1.3
  let (cx, cy) = (1.5, 0)
  rect((cx - a * f, cy - a / f), (cx + a * f, cy + a / f), fill: c.blue-l, stroke: (paint: c.blue, thickness: 1.2pt))
  rect((cx - a, cy - a), (cx + a, cy + a), stroke: (paint: c.sub, thickness: 0.9pt, dash: "dashed"))
  arr((cx + a + 0.03, cy), (cx + a * f + 0.3, cy), color: c.orange, w: 1.2pt)
  arr((cx - a - 0.03, cy), (cx - a * f - 0.3, cy), color: c.orange, w: 1.2pt)
  arr((cx, cy + a + 0.28), (cx, cy + a / f + 0.03), color: c.orange, w: 1.2pt)
  arr((cx, cy - a - 0.28), (cx, cy - a / f - 0.03), color: c.orange, w: 1.2pt)
  content((cx, cy), lab(size: 8.5pt, fill: c.blue)[面積は\ 同じ])
  content((cx, -1.85), anchor: "north", lab(size: 8.5pt)[正準方程式に従う流れ])
  let ox = 7.6
  let (sx, sy) = (1.75, 0.31)
  line((ox - 1.35 * sx, 0), (ox + 1.65 * sx, 0), stroke: axst, mark: axmk)
  line((ox, -5.2 * sy), (ox, 4.4 * sy), stroke: axst, mark: axmk)
  content((ox + 1.65 * sx + 0.05, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$q$])
  content((ox, 4.45 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[$p$])
  curve(t => { let (q, p) = flow42(t, 1, 0); (ox + q * sx, p * sy) }, 0, 3.0, n: 160, stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  for t in (0, 1, 2, 3) {
    let cs = ((0.75, -1), (1.25, -1), (1.25, 1), (0.75, 1)).map(((q, p)) => { let (u, v) = flow42(t, q, p); (ox + u * sx, v * sy) })
    line(..cs, close: true, fill: c.blue.transparentize(65%), stroke: (paint: c.blue, thickness: 1pt))
    if t <= 1 {
      for dq in (-0.16, 0, 0.16) {
        for dp in (-0.52, 0.52) {
          let (u, v) = flow42(t, 1 + dq, dp)
          circle((ox + u * sx, v * sy), radius: 0.047, fill: c.ink, stroke: none)
        }
      }
    }
  }
  for (t, dx, dy, an) in ((0, 0.5, 0.3, "south-west"), (1, -0.5, -0.38, "north-east"), (2, -0.42, 0.36, "south-east"), (3, 0.05, 0.36, "south")) {
    let (q, p) = flow42(t, 1, 0)
    content((ox + q * sx + dx, p * sy + dy), anchor: an, lab(size: 8pt, fill: c.blue)[#t s])
  }
  content((ox + 0.15 * sx, -1.85), anchor: "north", lab(size: 8.5pt)[抵抗のある台車])
})

// ── 第5章 ─────────────────────────────────────────────
// 図5.1：一様な重力（m = 1、g = 1 の単位、E = 2、p_x = 1）での軌道 x = x0 + √3 − √(3 − 2z) と、
// W = x + (1/3)(3^(3/2) − (3 − 2z)^(3/2)) が一定の線。傾き dx/dz の積は −1
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.75
  line((-0.15, 0), (4.95 * s, 0), stroke: axst, mark: axmk)
  line((0, -0.15), (0, 1.75 * s), stroke: axst, mark: axmk)
  content((4.98 * s, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$（横）])
  content((0, 1.77 * s), anchor: "south", lab(size: 8pt, fill: c.sub)[$z$（高さ）])
  let r3 = calc.sqrt(3)
  let zt = 1.45
  let tr(x0) = z => ((x0 + r3 - calc.sqrt(3 - 2 * z)) * s, z * s)
  for x0 in (0.2, 0.8, 1.4, 2.0, 2.6) {
    curve(tr(x0), 0, zt, n: 60, stroke: (paint: c.blue, thickness: 1.2pt))
  }
  for cc in (1.9, 2.6, 3.3, 4.0, 4.7) {
    let zlo = 0
    curve(z => ((cc + calc.pow(3 - 2 * z, 1.5) / 3 - r3) * s, z * s), 0, zt, n: 60, stroke: (paint: c.orange, thickness: 1pt, dash: "dashed"))
  }
  for (x0, z0) in ((0.8, 0.45), (1.4, 0.75), (2.0, 0.3)) {
    let P = tr(x0)(z0)
    let pz = calc.sqrt(3 - 2 * z0)
    let n = calc.sqrt(1 + pz * pz)
    circle(P, radius: 0.055, fill: c.red, stroke: none)
    arr(P, (P.at(0) + 0.8 / n, P.at(1) + 0.8 * pz / n), color: c.red, w: 1.3pt)
  }
  content((4.72 * s, 0.32 * s), anchor: "west", lab(size: 8pt, fill: c.orange)[$W$ が一定])
  content((4.35 * s, zt * s), anchor: "west", lab(size: 8pt, fill: c.blue)[軌道])
})

// 図5.2：台車の軌道 E = 4 と E = 5。あいだの輪の面積は 5π − 4π = π。1切れ（q = 0.4〜0.5 m の上側）を濃くぬる
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (2.0, 0.42)
  let g(E) = u => (calc.sqrt(E) / 2 * calc.sin(u) * sx, 2 * calc.sqrt(E) * calc.cos(u) * sy)
  let P(E, q) = 2 * calc.sqrt(E - 4 * q * q)
  line(..range(120).map(i => (g(5))(i * calc.pi / 60)), close: true, fill: c.orange-l, stroke: (paint: c.orange, thickness: 1.3pt))
  line(..range(120).map(i => (g(4))(i * calc.pi / 60)), close: true, fill: white, stroke: (paint: c.blue, thickness: 1.3pt))
  line((-1.35 * sx, 0), (1.45 * sx, 0), stroke: axst, mark: axmk)
  line((0, -5.0 * sy), (0, 5.4 * sy), stroke: axst, mark: axmk)
  content((1.45 * sx + 0.05, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$q$])
  content((0, 5.45 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[$p$])
  let (q0, q1) = (0.4, 0.5)
  line((q0 * sx, P(4, q0) * sy), (q0 * sx, P(5, q0) * sy), (q1 * sx, P(5, q1) * sy), (q1 * sx, P(4, q1) * sy), close: true, fill: c.orange, stroke: (paint: c.orange, thickness: 0.6pt))
  content((-0.55 * sx, -0.9 * sy), anchor: "north", lab(size: 8.5pt, fill: c.blue)[$E = 4$~J])
  content((-1.1 * sx, -3.3 * sy), anchor: "north-east", lab(size: 8.5pt, fill: c.orange)[$E = 5$~J])
  line((0.5 * sx, 3.95 * sy), (1.3 * sx, 3.95 * sy), stroke: (paint: c.orange, thickness: 0.6pt))
  content((1.32 * sx, 3.95 * sy), anchor: "west", lab(size: 8.5pt, w: 4.6cm, al: left)[1切れの面積は\ $Delta E times$ そこを通りすぎる時間])
  content((1.32 * sx, -3.3 * sy), anchor: "west", lab(size: 8.5pt, w: 4.6cm, al: left)[輪の全体は $Delta E times$ 周期])
  line((0.92 * sx, -2.85 * sy), (1.3 * sx, -3.3 * sy), stroke: (paint: c.orange, thickness: 0.6pt))
})

// 図5.3：糸をゆっくり引き上げる振り子（長さ 1 m → 0.25 m）。相空間の楕円は横 2√2 倍、縦 1/(2√2) 倍
#let fig53 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let k = 2 * calc.sqrt(2)
  // 左：振り子の絵
  let pend(ox, L, a, col, nm) = {
    line((ox - 0.75, 0), (ox - 0.07, 0), stroke: (paint: c.sub, thickness: 2pt))
    line((ox + 0.07, 0), (ox + 0.75, 0), stroke: (paint: c.sub, thickness: 2pt))
    line((ox, 0.55), (ox, 0), stroke: (paint: c.ink, thickness: 0.8pt))
    line((ox, 0), (ox, -L - 0.1), stroke: (paint: c.line, thickness: 0.6pt, dash: "dashed"))
    for sg in (-1, 1) {
      let B = (ox + sg * L * calc.sin(a), -L * calc.cos(a))
      line((ox, 0), B, stroke: (paint: if sg == 1 { c.ink } else { c.sub.lighten(45%) }, thickness: 0.9pt))
      circle(B, radius: 0.13, fill: if sg == 1 { col.lighten(70%) } else { white }, stroke: (paint: if sg == 1 { col } else { c.sub.lighten(45%) }, thickness: 1pt))
    }
    content((ox, -3.15), anchor: "north", lab(size: 8.5pt, fill: col, nm))
  }
  pend(0.6, 2.7, 0.17, c.blue, [前（1 m）])
  pend(3.0, 2.7 / 4, 0.17 * k, c.orange, [後（0.25 m）])
  arr((3.32, 0.25), (3.32, 0.95), color: c.red, w: 1.2pt)
  content((3.42, 0.6), anchor: "west", lab(size: 8pt, fill: c.red)[ゆっくり引く])
  // 右：相空間
  let (ox, oy) = (8.6, -1.15)
  let (a, b) = (0.8, 1.9)
  let el(r1, r2) = range(120).map(i => (ox + r1 * calc.sin(i * calc.pi / 60), oy + r2 * calc.cos(i * calc.pi / 60)))
  line(..el(a, b), close: true, fill: c.blue.transparentize(80%), stroke: (paint: c.blue, thickness: 1.3pt))
  line(..el(a * k, b / k), close: true, fill: c.orange.transparentize(80%), stroke: (paint: c.orange, thickness: 1.3pt))
  line((ox - 2.55, oy), (ox + 2.65, oy), stroke: axst, mark: axmk)
  line((ox, oy - 2.1), (ox, oy + 2.3), stroke: axst, mark: axmk)
  content((ox + 2.7, oy), anchor: "west", lab(size: 8pt, fill: c.sub)[$theta$])
  content((ox, oy + 2.33), anchor: "south", lab(size: 8pt, fill: c.sub)[$p$])
  content((ox + 0.62, oy + 1.5), anchor: "west", lab(size: 8.5pt, fill: c.blue)[前])
  content((ox + 1.75, oy + 0.55), anchor: "south-west", lab(size: 8.5pt, fill: c.orange)[後])
})

// ── 第6章 ─────────────────────────────────────────────
// 図6.1：L_z を使って流す（ε を見やすく 0.6 rad にした）。r = (2, 1)·0.9、p = (0.5, 0.75) が、どちらも同じ角だけ回る
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.2
  let a = 0.6
  let rot(v) = (v.at(0) * calc.cos(a) - v.at(1) * calc.sin(a), v.at(0) * calc.sin(a) + v.at(1) * calc.cos(a))
  let r = (1.8, 0.9)
  let pv = (0.55, 0.6)
  let (r2, p2) = (rot(r), rot(pv))
  let rr = calc.sqrt(r.at(0) * r.at(0) + r.at(1) * r.at(1))
  let a0 = calc.atan2(r.at(0), r.at(1)) / 1rad
  line((-0.3, 0), (2.75 * s, 0), stroke: axst, mark: axmk)
  line((0, -0.3), (0, 2.55 * s), stroke: axst, mark: axmk)
  content((2.78 * s, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 2.58 * s), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  curve(u => (rr * calc.cos(u) * s, rr * calc.sin(u) * s), 0.05, calc.pi / 2 - 0.05, n: 40, stroke: (paint: c.line, thickness: 0.8pt, dash: "dashed"))
  curve(u => (0.6 * calc.cos(u) * s, 0.6 * calc.sin(u) * s), a0, a0 + a, n: 20, stroke: (paint: c.sub, thickness: 0.7pt))
  content((0.78 * calc.cos(a0 + a / 2) * s, 0.78 * calc.sin(a0 + a / 2) * s), lab(size: 8.5pt)[$epsilon$])
  for (v, q, col, n1, n2, da, dp) in ((r, pv, c.blue, [$bold(r)$], [$bold(p)$], "north-west", "west"), (r2, p2, c.orange, [$bold(r)'$], [$bold(p)'$], "south-east", "south-west")) {
    arr((0, 0), (v.at(0) * s, v.at(1) * s), color: col, w: 1.2pt)
    arr((v.at(0) * s, v.at(1) * s), ((v.at(0) + q.at(0)) * s, (v.at(1) + q.at(1)) * s), color: c.red, w: 1.4pt)
    content((0.66 * v.at(0) * s, 0.66 * v.at(1) * s), anchor: da, pad(3pt, lab(fill: col, n1)))
    content(((v.at(0) + q.at(0)) * s + 0.06, (v.at(1) + q.at(1)) * s), anchor: dp, lab(fill: c.red, n2))
  }
  circle((0, 0), radius: 0.05, fill: c.ink, stroke: none)
})

// 図6.2：真上を指す矢印を、x 軸 → y 軸（上の段：−y へ）と、y 軸 → x 軸（下の段：+x へ）の順に 90° ずつ回す
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let pr(v) = (-0.5 * v.at(0) + 0.92 * v.at(1), -0.42 * v.at(0) + 0.92 * v.at(2))
  let frame(ox, oy, v, nm, an) = {
    for (e, n, a) in (((1, 0, 0), [$x$], "north-east"), ((0, 1, 0), [$y$], "west"), ((0, 0, 1), [$z$], "south")) {
      let q = pr(e)
      line((ox, oy), (ox + 1.12 * q.at(0), oy + 1.12 * q.at(1)), stroke: axst, mark: axmk)
      content((ox + 1.18 * q.at(0), oy + 1.18 * q.at(1)), anchor: a, lab(size: 8pt, fill: c.sub, n))
    }
    let q = pr(v)
    arr((ox, oy), (ox + 0.98 * q.at(0), oy + 0.98 * q.at(1)), color: c.red, w: 2.2pt, s: 0.8)
    if nm != none { content((ox + 0.2, oy - 0.68), anchor: "north", lab(size: 8.5pt, fill: c.red, nm)) }
  }
  let rows = (
    (0, [$x$ 軸のまわり], [$y$ 軸のまわり], ((0, 0, 1), (0, -1, 0), (0, -1, 0)), [$-y$ の向き]),
    (-2.75, [$y$ 軸のまわり], [$x$ 軸のまわり], ((0, 0, 1), (1, 0, 0), (1, 0, 0)), [$+x$ の向き]),
  )
  for (oy, n1, n2, vs, last) in rows {
    for (k, v) in vs.enumerate() {
      let ox = k * 4.5
      frame(ox, oy, v, if k == 2 { last } else if k == 0 { [はじめ] } else { none }, "north")
      if k < 2 {
        arr((ox + 1.55, oy + 0.3), (ox + 3.0, oy + 0.3), color: c.ink, w: 1pt)
        content((ox + 2.275, oy + 0.4), anchor: "south", lab(size: 8pt, if k == 0 { n1 } else { n2 }))
        content((ox + 2.275, oy + 0.2), anchor: "north", lab(size: 8pt)[$90 degree$])
      }
    }
  }
})
