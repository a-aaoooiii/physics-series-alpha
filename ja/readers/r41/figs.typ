// 読み物 第41巻の図（CeTZ）
// 曲線はすべて式から描く。式と、図に書いた数は checks/check_r41.py で確かめる。
// 色の意味（章をまたいで変えない）：
//   青＝名札（l と m、または n）の決まった状態（雲・波・準位）　橙＝それを組み合わせた状態と、注目する向き
//   赤＝操作と移り変わり（回す・登る・光を出す）　緑＝坂（ポテンシャルエネルギー）　灰＝比べるための線と、許されない波
// 章のファイルからは、使う図の名前だけを import する（companion.typ の部品を上書きしないように）。

#import "@preview/cetz:0.5.3"
#import "/template/common/physics.typ": c
#import "/template/common/figs.typ": arr, curve, lab, xy-axes, fplot

// ── 見取り図（はじめに 図0.1、おわりに 図0.2）─────────────────
// route: true のとき、この巻でたどった道を、章の番号つきの太い線で重ねる
#let map-draw(route: false) = cetz.canvas(length: 0.965cm, {
  import cetz.draw: *
  let hh = 0.52
  let (y0, y1, y2, y3) = (0, -1.75, -3.75, -5.35)
  let st = (paint: c.sub, thickness: 0.8pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  let dst = (paint: c.sub, thickness: 0.8pt, dash: "dashed")
  let node(p, w, t1, t2, col, fc, h: hh) = {
    rect((p.at(0) - w, p.at(1) - h), (p.at(0) + w, p.at(1) + h), radius: 0.12, fill: fc, stroke: (paint: col, thickness: 1pt))
    if t2 == none {
      content(p, text(size: 9.5pt, weight: "bold", fill: col, t1))
    } else {
      content((p.at(0), p.at(1) + 0.2), text(size: 9.5pt, weight: "bold", fill: col, t1))
      content((p.at(0), p.at(1) - 0.24), lab(size: 8pt)[#t2])
    }
  }
  // 道（太い線）は、箱と矢印の下に敷く
  if route {
    let rt = (paint: c.purple.transparentize(55%), thickness: 5pt, cap: "round")
    line((2.0, y0 - 0.42), (2.0, y1 + hh), stroke: rt)
    line((3.75, y1), (5.65, y1), stroke: rt)
    line((8.75, y1), (10.55, y1), stroke: rt)
    line((11.3, y1 - hh), (5.7, y2 + hh), stroke: rt)
    line((12.0, y1 - hh), (9.3, y2 + hh), stroke: rt)
    line((2.0, y1 - hh), (2.0, y2 + hh), stroke: rt)
    line((11.9, y2), (10.4, y2), stroke: rt)
    line((13.1, y2 - hh), (13.1, y3 + 0.42), stroke: rt)
    line((2.95, y2 - hh), (2.95, y3 + 0.42), stroke: rt)
    line((0.1, y0), (-0.25, y0), (-0.25, y3), (0.3, y3), stroke: rt)
  }
  // 矢印
  line((2.0, y0 - 0.42), (2.0, y1 + hh + 0.06), stroke: st, mark: mk)
  content((2.15, (y0 - 0.42 + y1 + hh) / 2), anchor: "west", lab(size: 8pt)[保存する量になる])
  line((3.75, y1), (5.59, y1), stroke: st, mark: mk)
  content((4.68, y1 + 0.12), anchor: "south", lab(size: 8pt)[1周して戻る])
  line((8.75, y1), (10.49, y1), stroke: st, mark: mk)
  content((9.62, y1 + 0.12), anchor: "south", lab(size: 8pt)[残りは距離])
  line((11.3, y1 - hh), (5.7, y2 + hh + 0.05), stroke: st, mark: mk)
  content((7.6, -2.55), anchor: "east", lab(size: 8pt)[原子核の引力])
  line((12.0, y1 - hh), (9.3, y2 + hh + 0.05), stroke: st, mark: mk)
  content((11.1, -2.78), anchor: "west", lab(size: 8pt)[ばねの力])
  line((2.0, y1 - hh), (2.0, y2 + hh + 0.06), stroke: st, mark: mk)
  content((2.15, (y1 + y2) / 2), anchor: "west", lab(size: 8pt)[磁場をかける])
  line((11.9, y2), (10.46, y2), stroke: st, mark: mk)
  content((11.17, y2 + 0.1), anchor: "south", lab(size: 8pt)[向きごと])
  content((11.17, y2 - 0.12), anchor: "north", lab(size: 8pt)[に分ける])
  line((13.1, y2 - hh), (13.1, y3 + 0.48), stroke: st, mark: mk)
  content((13.0, (y2 + y3) / 2 - 0.07), anchor: "east", lab(size: 8pt)[入れかえても同じ])
  line((2.95, y2 - hh), (2.95, y3 + 0.48), stroke: st, mark: mk)
  content((3.05, (y2 + y3) / 2 - 0.07), anchor: "west", lab(size: 8pt)[中心の違い])
  line((0.1, y0), (-0.25, y0), (-0.25, y3), (0.24, y3), stroke: st, mark: mk)
  content((-0.12, (y2 + y3) / 2 - 0.07), anchor: "west", lab(size: 8pt)[$2 l + 1$ 個が同じ高さ])
  for x in (4.9, 9.4) {
    line((x, y2 - hh), (x, y3 + 0.48), stroke: dst, mark: mk)
  }
  content((7.15, (y2 + y3) / 2 - 0.05), lab(size: 8pt)[回すだけでは説明できない分も])
  // 箱
  node((2.0, y0), 1.9, [回しても変わらない力], none, c.red, c.red-l, h: 0.42)
  content((4.1, y0), anchor: "west", lab(size: 8pt, fill: c.sub)[中心からの距離だけで決まる力])
  node((2.0, y1), 1.75, [角運動量], [2つの名札 $l$ と $m$], c.blue, c.blue-l)
  node((7.2, y1), 1.55, [角度の形], [s・p・d], c.blue, c.blue-l)
  node((12.1, y1), 1.55, [距離だけの坂], [回る分が加わる], c.green, c.green-l)
  node((2.0, y2), 1.75, [磁場の中], [$(n + 1 \/ 2) ℏ omega_upright(c)$], c.purple, c.purple-l)
  node((5.6, y2), 1.35, [水素原子], [$-13.6 "eV" \/ n^2$], c.purple, c.purple-l)
  node((8.9, y2), 1.5, [3方向のばね], [$(N + 3 \/ 2) ℏ omega$], c.purple, c.purple-l)
  node((13.1, y2), 1.2, [箱], [$n_x^2 + n_y^2 + n_z^2$], c.purple, c.purple-l)
  rect((0.3, y3 - 0.42), (14.3, y3 + 0.42), radius: 0.12, fill: c.purple, stroke: none)
  content((7.3, y3), text(size: 9.5pt, weight: "bold", fill: white)[縮退：別々の状態が、同じエネルギーに重なる])
  // 章の番号
  if route {
    let tag(p, n) = {
      circle(p, radius: 0.2, fill: c.purple, stroke: white + 0.8pt)
      content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
    }
    tag((14.3, y2 + hh), 1)
    tag((3.75, y1 + hh), 2)
    tag((8.75, y1 + hh), 3)
    tag((6.95, y2 + hh), 4)
    tag((10.4, y2 + hh), 5)
    tag((3.75, y2 + hh), 5)
    tag((3.9, y0 + 0.42), 6)
  }
})
#let figmap = map-draw(route: false)
#let figmap2 = map-draw(route: true)

// ── 第1章 ─────────────────────────────────────────────
// 図1.2：1辺 1 nm の立方体の箱と、上の向き（z）にだけ 1.1 倍長い箱の、電子の準位（eV）。ε = 0.376 eV
// 立方体：3ε（1つ）、6ε（3つ）、9ε（3つ）。長い箱：n_x² + n_y² + n_z²/1.21 で 2.826、5.306、5.826（2つ）、8.306（2つ）、8.826
#let eps11 = 0.376
#let box3(o, w, h) = {
  // 斜めから見た直方体（幅と奥行き w、高さ h）
  import cetz.draw: *
  let (ox, oy) = o
  let (dx, dy) = (0.38 * w, 0.26 * w)
  let st = (paint: c.ink, thickness: 0.7pt)
  line((ox, oy), (ox + w, oy), (ox + w, oy + h), (ox, oy + h), close: true, stroke: st, fill: c.gray-l)
  line((ox, oy + h), (ox + dx, oy + h + dy), (ox + w + dx, oy + h + dy), (ox + w, oy + h), close: true, stroke: st, fill: white)
  line((ox + w, oy), (ox + w + dx, oy + dy), (ox + w + dx, oy + h + dy), (ox + w, oy + h), close: true, stroke: st, fill: c.line.lighten(40%))
}
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sy = 1.45
  let seg = 0.4
  let gap = 0.12
  let (cxl, cxr) = (4.3, 8.3)
  let left = ((3, 1, [$(1, 1, 1)$　$1.13$~eV]), (6, 3, [$(2, 1, 1)$ の仲間　$2.26$~eV]), (9, 3, [$(2, 2, 1)$ の仲間　$3.38$~eV]))
  let right = (
    (2 + 1 / 1.21, 1, [$1.06$~eV　$(1, 1, 1)$]),
    (2 + 4 / 1.21, 1, [$2.00$~eV　$(1, 1, 2)$]),
    (5 + 1 / 1.21, 2, [$2.19$~eV　$(2, 1, 1)$、$(1, 2, 1)$]),
    (5 + 4 / 1.21, 2, [$3.12$~eV　$(2, 1, 2)$、$(1, 2, 2)$]),
    (8 + 1 / 1.21, 1, [$3.32$~eV　$(2, 2, 1)$]),
  )
  let y(e) = e * eps11 * sy - 1.0
  let bars(cx, e, k) = {
    let w = k * seg + (k - 1) * gap
    for i in range(k) {
      let x0 = cx - w / 2 + i * (seg + gap)
      line((x0, y(e)), (x0 + seg, y(e)), stroke: 1.8pt + c.blue)
    }
  }
  for (el, er) in ((3, 2 + 1 / 1.21), (6, 2 + 4 / 1.21), (6, 5 + 1 / 1.21), (9, 5 + 4 / 1.21), (9, 8 + 1 / 1.21)) {
    line((cxl + 0.82, y(el)), (cxr - 0.62, y(er)), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  }
  for (e, k, t) in left { bars(cxl, e, k); content((cxl - 0.9, y(e)), anchor: "east", lab(size: 8pt)[#t]) }
  for (e, k, t) in right { bars(cxr, e, k); content((cxr + 0.65, y(e)), anchor: "west", lab(size: 8pt)[#t]) }
  box3((cxl - 0.5, 4.35), 0.72, 0.72)
  box3((cxr - 0.5, 4.35), 0.72, 0.98)
  content((cxl - 0.7, 4.7), anchor: "east", lab(size: 8.5pt)[サイコロの形の箱])
  content((cxr + 0.75, 4.7), anchor: "west", lab(size: 8.5pt)[上の向きにだけ10%のばした箱])
})

// 図1.3：(a) n_z = 1 の層の格子点（n_x² + n_y² + 1 ≤ 60 の点を塗る）。点1つに、1辺1の正方形（立方体の切り口）を割り当てる。
// 円の半径は √59 ≈ 7.68。(b) エネルギーが E 以下の状態の数（階段）と、球の 1/8 の体積 (π/6)(E/ε)^{3/2}（破線）。E = 60ε で 178 と 243
#let fig13 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.44
  let emax = 60
  for i in range(1, 9) {
    for j in range(1, 9) {
      let inside = i * i + j * j + 1 <= emax
      if inside {
        rect(((i - 0.5) * s, (j - 0.5) * s), ((i + 0.5) * s, (j + 0.5) * s), fill: c.blue-l, stroke: (paint: c.blue.lighten(55%), thickness: 0.4pt))
      }
      circle((i * s, j * s), radius: 0.05, fill: if inside { c.blue } else { c.line }, stroke: none)
    }
  }
  let R = calc.sqrt(59)
  curve(t => (R * s * calc.cos(t), R * s * calc.sin(t)), 0, calc.pi / 2, n: 60, stroke: (paint: c.ink, thickness: 0.9pt, dash: "dashed"))
  let ax = (paint: c.sub, thickness: 0.5pt)
  line((0, 0), (8.9 * s, 0), stroke: ax, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 8.9 * s), stroke: ax, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((9.0 * s, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$n_x$])
  content((0, 9.0 * s), anchor: "south", lab(size: 8pt, fill: c.sub)[$n_y$])
  for k in (1, 4, 7) {
    content((k * s, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
    content((-0.1, k * s), anchor: "east", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  content((4.4 * s, -0.75), lab(size: 8.5pt)[(a) $n_z = 1$ の層の点])
  // (b)
  group({
    translate((7.0, 0))
    let sx = 0.095
    let sy = 0.0145
    line((0, 0), (emax * sx + 0.35, 0), stroke: ax, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((0, 0), (0, 250 * sy + 0.3), stroke: ax, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((emax * sx + 0.4, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$E \/ epsilon$])
    content((0, 250 * sy + 0.35), anchor: "south", lab(size: 8pt, fill: c.sub)[$E$ 以下の状態の数])
    for t in (20, 40, 60) {
      line((t * sx, 0), (t * sx, -0.06), stroke: ax)
      content((t * sx, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[$#t$])
    }
    for t in (100, 200) {
      line((0, t * sy), (-0.06, t * sy), stroke: ax)
      content((-0.1, t * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#t$])
    }
    let vals = ()
    for nx in range(1, 8) { for ny in range(1, 8) { for nz in range(1, 8) {
      let q = nx * nx + ny * ny + nz * nz
      if q <= emax { vals.push(q) }
    } } }
    let pts = ((0, 0),)
    for (k, q) in vals.sorted().enumerate() {
      pts.push((q * sx, k * sy))
      pts.push((q * sx, (k + 1) * sy))
    }
    pts.push((emax * sx, vals.len() * sy))
    line(..pts, stroke: 1.2pt + c.blue)
    fplot(x => calc.pi / 6 * calc.pow(x, 1.5), 0, emax, sx: sx, sy: sy, n: 100, stroke: (paint: c.ink, thickness: 0.9pt, dash: "dashed"))
    content((44 * sx, 185 * sy), anchor: "east", lab(size: 8pt)[球の8分の1の体積])
    content((42 * sx, 70 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[数えた数])
    content((30 * sx, -0.75), lab(size: 8.5pt)[(b) 数と体積をくらべる])
  })
})

// ── 第2章 ─────────────────────────────────────────────
// 図2.1：本を、2つの順番で 90° ずつ回す。表紙に立てた鉛筆（橙の矢印）は、はじめ z の向き。
// 上の段は x 軸、y 軸の順で −y の向き、下の段は y 軸、x 軸の順で x の向き。x は手前（左下）、y は右、z は上（右手系）
#let rot(ax, v) = {
  // 軸 ax のまわりに 90°（軸の先から見て反時計回り）
  let (x, y, z) = v
  if ax == "x" { (x, -z, y) } else if ax == "y" { (z, y, -x) } else { (-y, x, z) }
}
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let ex = (-0.42, -0.36)
  let ey = (0.62, 0)
  let ez = (0, 0.62)
  let pr(o, v) = (o.at(0) + v.at(0) * ex.at(0) + v.at(1) * ey.at(0) + v.at(2) * ez.at(0), o.at(1) + v.at(0) * ex.at(1) + v.at(1) * ey.at(1) + v.at(2) * ez.at(1))
  let vw = (1, 0.42 / 0.62, 0.36 / 0.62)   // 見ている向き
  let dot3(a, b) = a.at(0) * b.at(0) + a.at(1) * b.at(1) + a.at(2) * b.at(2)
  let (ha, hb, hc) = (0.62, 0.85, 0.16)    // 本の半分の大きさ（x、y、z の向き）
  let faces = (
    ((0, 0, 1), ((ha, hb, hc), (-ha, hb, hc), (-ha, -hb, hc), (ha, -hb, hc)), c.blue.lighten(55%)),   // 表紙
    ((0, 0, -1), ((ha, hb, -hc), (-ha, hb, -hc), (-ha, -hb, -hc), (ha, -hb, -hc)), c.blue-l),        // 裏表紙
    ((1, 0, 0), ((ha, hb, hc), (ha, -hb, hc), (ha, -hb, -hc), (ha, hb, -hc)), white),
    ((-1, 0, 0), ((-ha, hb, hc), (-ha, -hb, hc), (-ha, -hb, -hc), (-ha, hb, -hc)), white),
    ((0, 1, 0), ((ha, hb, hc), (-ha, hb, hc), (-ha, hb, -hc), (ha, hb, -hc)), white),
    ((0, -1, 0), ((ha, -hb, hc), (-ha, -hb, hc), (-ha, -hb, -hc), (ha, -hb, -hc)), c.blue),         // 背表紙
  )
  let book(o, ops) = {
    let ap(v) = { let w = v; for a in ops { w = rot(a, w) }; w }
    for (e, t) in (((1, 0, 0), [$x$]), ((0, 1, 0), [$y$]), ((0, 0, 1), [$z$])) {
      line(o, pr(o, e.map(q => q * 1.75)), stroke: 0.5pt + c.sub)
      content(pr(o, e.map(q => q * 2.0)), lab(size: 8pt, fill: c.sub)[#t])
    }
    let nrm = ap((0, 0, 1))
    let pencil() = arr(pr(o, nrm.map(q => q * hc)), pr(o, nrm.map(q => q * 1.55)), color: c.orange, w: 2pt, s: 0.7)
    let front = dot3(nrm, vw) > 0
    if not front { pencil() }
    for (n, vs, fc) in faces {
      if dot3(ap(n), vw) > 1e-6 {
        line(..vs.map(v => pr(o, ap(v))), close: true, fill: fc, stroke: (paint: c.ink, thickness: 0.6pt))
      }
    }
    if front { pencil() }
  }
  let xs = (1.2, 5.9, 10.6)
  for (yy, seq) in ((3.1, ("x", "y")), (0.0, ("y", "x"))) {
    for i in range(3) { book((xs.at(i), yy), seq.slice(0, i)) }
    for i in range(2) {
      let (x1, x2) = (xs.at(i) + 1.6, xs.at(i + 1) - 1.55)
      line((x1, yy + 0.75), (x2, yy + 0.75), stroke: 1pt + c.red, mark: (end: "stealth", fill: c.red, scale: 0.5))
      content(((x1 + x2) / 2, yy + 0.85), anchor: "south", lab(size: 8pt, fill: c.red)[#seq.at(i) 軸で 90°])
    }
  }
})

// 図2.2：l = 2 のはしご。どの段でも、大きさの2乗は 6（ħ² を単位）で同じ。z の分 m² と、残り（x と y の分）6 − m² に分かれる
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sy = 0.78
  let u = 0.62
  let bx = 5.6
  for (i, m) in (-2, -1, 0, 1, 2).enumerate() {
    let y = m * sy
    line((0, y), (1.9, y), stroke: 1.8pt + c.blue)
    content((-0.12, y), anchor: "east", lab(size: 8.5pt)[$m = #m$])
    if m < 2 {
      line((2.25, y + 0.1), (2.25, y + sy - 0.1), stroke: 1pt + c.red, mark: (end: "stealth", fill: c.red, scale: 0.5))
    }
    let z2 = m * m
    if z2 > 0 {
      rect((bx, y - 0.17), (bx + z2 * u, y + 0.17), fill: c.orange-l, stroke: 0.7pt + c.orange)
      content((bx + z2 * u / 2, y), lab(size: 8pt, fill: c.orange)[$#z2$])
    }
    rect((bx + z2 * u, y - 0.17), (bx + 6 * u, y + 0.17), fill: c.gray-l, stroke: 0.7pt + c.sub)
    content((bx + (z2 + 6) * u / 2, y), lab(size: 8pt, fill: c.sub)[$#(6 - z2)$])
  }
  content((2.45, 0.5 * sy), anchor: "west", lab(size: 8pt, fill: c.red)[$hat(L)_+$ で1段登る])
  // m = 3 はない
  let y = 3 * sy
  line((0, y), (1.9, y), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  content((-0.12, y), anchor: "east", lab(size: 8.5pt, fill: c.sub)[$m = 3$])
  rect((bx, y - 0.22), (bx + 9 * u, y + 0.22), fill: none, stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  content((bx + 3 * u, y), lab(size: 8pt, fill: c.sub)[$z$ の分だけで $9$])
  content((bx + 9 * u + 0.12, y), anchor: "west", lab(size: 8pt, fill: c.sub)[はみ出す])
  line((bx + 6 * u, -2.35 * sy), (bx + 6 * u, 3.4 * sy), stroke: (paint: c.ink, thickness: 0.8pt, dash: "dotted"))
  content((bx + 6 * u + 0.12, -2 * sy), anchor: "west", lab(size: 8pt)[大きさの2乗 $6$])
  content((bx + 6 * u + 0.12, 2 * sy), anchor: "west", lab(size: 8pt)[橙：$z$ の分 $m^2$])
  content((bx + 6 * u + 0.12, 1.38 * sy), anchor: "west", lab(size: 8pt)[灰：$x$ と $y$ の分])
})

// 図2.3：l = 2 の矢印。長さ √6 ≈ 2.45 の矢印の z 成分が 2、1、0、−1、−2。先は、z 軸のまわりの半径 √(6 − m²) の輪で表す
#let fig23 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.72
  let k = 0.2   // 輪を斜めから見たときのつぶれ
  line((0, -2.7 * s), (0, 3.0 * s), stroke: 0.6pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.5))
  content((0, 3.05 * s), anchor: "south", lab(size: 8.5pt)[$z$])
  for m in (-2, -1, 0, 1, 2) {
    let r = calc.sqrt(6 - m * m)
    let col = if m == 2 { c.blue } else { c.blue.lighten(35%) }
    circle((0, m * s), radius: (r * s, r * s * k), stroke: (paint: c.line.darken(12%), thickness: 0.8pt))
    line((0, 0), (r * s, m * s), stroke: (paint: col, thickness: if m == 2 { 1.6pt } else { 1.1pt }), mark: (end: "stealth", fill: col, scale: 0.5))
    line((-2.75 * s, m * s), (-2.6 * s, m * s), stroke: 0.6pt + c.sub)
    content((-2.85 * s, m * s), anchor: "east", lab(size: 8pt)[#if m == 0 [$0$] else if m == 1 [$ℏ$] else if m == -1 [$-ℏ$] else [$#m ℏ$]])
  }
  content((-2.75 * s, 2.85 * s), anchor: "east", lab(size: 8pt, fill: c.sub)[$z$ 成分])
  content((2.65 * s, 0), anchor: "west", lab(size: 8pt, fill: c.blue)[どの矢印も長さは $sqrt(6) ℏ approx 2.45 ℏ$])
  content((1.62 * s, 2.25 * s), anchor: "west", lab(size: 8pt, fill: c.blue)[いちばん立てても、軸から $35 degree$ 傾く])
  content((1.62 * s, -2.3 * s), anchor: "west", lab(size: 8pt, fill: c.sub)[輪：$x$ 成分と $y$ 成分に、決まった値がない])
})

// ── 第3章 ─────────────────────────────────────────────
// 図3.1：輪の上の波。e^{imφ} の実部 cos mφ を、輪からの高さで描く。m = 1、2 はつながり、m = 1/2 は1周で符号が逆になる
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (R, k, A) = (1.55, 0.36, 0.5)
  // 出発点（φ = 0）は右の端に置く
  let base(cx, p) = (cx + R * calc.cos(p), R * k * calc.sin(p))
  let tip(cx, m, p) = { let b = base(cx, p); (b.at(0), b.at(1) + A * calc.cos(m * p)) }
  for (cx, m, t, ok) in ((0, 1, [(a) $m = 1$], true), (4.7, 2, [(b) $m = 2$], true), (9.4, 0.5, [(c) $m = 1 \/ 2$], false)) {
    let col = if ok { c.blue } else { c.sub }
    for i in range(48) {
      let p = 2 * calc.pi * i / 48
      line(base(cx, p), tip(cx, m, p), stroke: (paint: if ok { c.blue.lighten(60%) } else { c.line }, thickness: 0.5pt))
    }
    circle((cx, 0), radius: (R, R * k), stroke: 0.7pt + c.sub)
    curve(p => tip(cx, m, p), 0, 2 * calc.pi, n: 140, stroke: (paint: col, thickness: 1.4pt, dash: if ok { none } else { "dashed" }))
    circle(tip(cx, m, 0), radius: 0.07, fill: col, stroke: none)
    if not ok {
      circle(tip(cx, m, 2 * calc.pi), radius: 0.07, fill: white, stroke: 1pt + c.sub)
      line((cx + R, A - 0.1), (cx + R, -A + 0.1), stroke: 1pt + c.ink, mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.4))
    }
    content((cx, -1.25), anchor: "north", lab(size: 8.5pt)[#t：#if ok [つながる] else [つながらない]])
  }
})

// 図3.2：雲の形の表。|Y_lm|² の θ による変化を、z 軸を含む面で描く（原点からの距離が割合。図ごとに最大をそろえた）
// (0,0)：1、(1,0)：cos²θ、(1,±1)：sin²θ、(2,0)：(3cos²θ − 1)²/4、(2,±1)：4sin²θcos²θ、(2,±2)：sin⁴θ
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let rr = 0.88
  let panels = (
    (0, t => 1.0, [$m = 0$]),
    (2.55, t => calc.pow(calc.cos(t), 2), [$m = 0$]),
    (4.75, t => calc.pow(calc.sin(t), 2), [$m = plus.minus 1$]),
    (7.35, t => calc.pow(3 * calc.pow(calc.cos(t), 2) - 1, 2) / 4, [$m = 0$]),
    (9.5, t => 4 * calc.pow(calc.sin(t) * calc.cos(t), 2), [$m = plus.minus 1$]),
    (11.75, t => calc.pow(calc.sin(t), 4), [$m = plus.minus 2$]),
  )
  for (cx, f, t) in panels {
    line((cx, -1.0), (cx, 1.05), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
    curve(th => (cx + rr * f(th) * calc.sin(th), rr * f(th) * calc.cos(th)), 0, 2 * calc.pi, n: 180, close: true, fill: c.blue-l, stroke: 1pt + c.blue)
    content((cx, -1.08), anchor: "north", lab(size: 8pt)[#t])
  }
  content((0.08, 1.0), anchor: "south-west", lab(size: 8pt, fill: c.sub)[$z$])
  for (x0, x1, t) in ((-0.9, 0.9, [s（$l = 0$）]), (1.65, 5.65, [p（$l = 1$）]), (6.45, 12.65, [d（$l = 2$）])) {
    line((x0, 1.55), (x1, 1.55), stroke: 0.8pt + c.blue)
    content(((x0 + x1) / 2, 1.62), anchor: "south", lab(size: 9pt, fill: c.blue)[#t])
  }
})

// 図3.3：真上から見た l = 1 の雲（赤道の面、θ = 90°）。m = ±1 は φ によらない輪。2つを同じだけ重ねると cos²φ（p_x）と sin²φ（p_y）
#let fig33 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let rr = 0.85
  let cross(cx, xl: none, yl: none) = {
    line((cx - 1.05, 0), (cx + 1.1, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
    line((cx, -1.05), (cx, 1.1), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
    if xl != none { content((cx + 1.13, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$]) }
    if yl != none { content((cx, 1.12), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$]) }
  }
  for (cx, s, t) in ((0, 1, [$m = 1$]), (3.1, -1, [$m = -1$])) {
    cross(cx, xl: true, yl: true)
    circle((cx, 0), radius: rr, fill: c.blue-l, stroke: 1pt + c.blue)
    let (a0, a1) = if s > 0 { (25deg, 80deg) } else { (80deg, 25deg) }
    arc((cx + 0.55 * calc.cos(a0), 0.55 * calc.sin(a0)), start: a0, stop: a1, radius: 0.55, stroke: 1pt + c.blue, mark: (end: "stealth", fill: c.blue, scale: 0.45))
    content((cx, -1.15), anchor: "north", lab(size: 8.5pt, fill: c.blue)[#t])
  }
  content((1.62, -0.42), text(size: 13pt)[$+$])
  line((4.75, -0.3), (6.15, -0.3), stroke: 1pt + c.ink, mark: (end: "stealth", fill: c.ink, scale: 0.55))
  content((5.42, -0.18), anchor: "south", lab(size: 8pt)[同じだけ\ 重ねる])
  for (cx, f, t) in ((7.6, p => calc.pow(calc.cos(p), 2), [$p_x$]), (10.7, p => calc.pow(calc.sin(p), 2), [$p_y$])) {
    cross(cx, xl: true, yl: true)
    curve(p => (cx + rr * f(p) * calc.cos(p), rr * f(p) * calc.sin(p)), 0, 2 * calc.pi, n: 160, close: true, fill: c.orange-l, stroke: 1pt + c.orange)
    content((cx, -1.15), anchor: "north", lab(size: 8.5pt, fill: c.orange)[#t])
  }
})

// 図3.4：距離の坂。引力 V = −2/ρ に、回っている分 l(l+1)/ρ² を足したもの（目安の大きさで割った量）。谷底は ρ = l(l+1)、深さ 1/(l(l+1))
#let Veff(l, r) = -2 / r + l * (l + 1) / (r * r)
#let fig34 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.62
  let sy = 2.1
  let xm = 13.5
  let ax = (paint: c.sub, thickness: 0.5pt)
  line((0, 0), (xm * sx + 0.35, 0), stroke: ax, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.1 * sy), (0, 0.72 * sy), stroke: ax, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((xm * sx + 0.4, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[中心からの距離])
  content((0, 0.74 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[エネルギー])
  fplot(r => Veff(0, r), 1.85, xm, sx: sx, sy: sy, n: 120, stroke: (paint: c.green, thickness: 1.1pt, dash: "dashed"))
  fplot(r => Veff(1, r), 0.8, xm, sx: sx, sy: sy, n: 180, stroke: 1.1pt + c.green)
  fplot(r => Veff(2, r), 1.94, xm, sx: sx, sy: sy, n: 180, stroke: 2pt + c.green)
  for (l, r) in ((1, 2), (2, 6)) {
    circle((r * sx, Veff(l, r) * sy), radius: 0.075, fill: c.green, stroke: white + 0.5pt)
  }
  content((2.75 * sx, -0.9 * sy), anchor: "west", lab(size: 8.5pt, fill: c.green)[$l = 0$（引力の坂だけ）])
  content((1.62 * sx, -0.56 * sy), anchor: "north", lab(size: 8.5pt, fill: c.green)[$l = 1$])
  content((2.5 * sx, 0.42 * sy), anchor: "west", lab(size: 8.5pt, fill: c.green)[$l = 2$（回っている分がいちばん大きい）])
  content((6 * sx, 0.07), anchor: "south", lab(size: 8pt)[谷底（$l = 2$）])
})

// ── 第4章 ─────────────────────────────────────────────
// 図4.1：l = 0 の波 u(ρ)（ρ = r/a₀）。エネルギー −κ² × 13.6 eV で、κ = 1（−13.6 eV）だけが遠くで0に収まる。κ = 0.95（−12.3 eV）、1.05（−15.0 eV）
#let useries(kap, rho) = {
  let cc = 1.0
  let tot = 0.0
  let pw = 1.0
  for k in range(110) {
    tot += cc * pw
    pw = pw * rho
    cc = cc * 2 * (kap * (k + 1) - 1) / ((k + 1) * (k + 2))
  }
  rho * calc.exp(-kap * rho) * tot
}
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.95
  let sy = 2.4
  let ax = (paint: c.sub, thickness: 0.5pt)
  line((0, 0), (9.0 * sx + 0.35, 0), stroke: ax, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.6 * sy), (0, 0.66 * sy), stroke: ax, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((9.0 * sx + 0.4, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[中心からの距離])
  content((0, 0.68 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[波 $u$])
  for (kap, stl) in ((0.95, (paint: c.sub, thickness: 1.1pt, dash: "dashed")), (1.05, (paint: c.sub, thickness: 1.1pt, dash: "dashed")), (1.0, (paint: c.blue, thickness: 1.8pt))) {
    let pts = ()
    for i in range(181) {
      let rho = i * 0.05
      let v = useries(kap, rho)
      if calc.abs(v) > 0.58 { break }
      pts.push((rho * sx, v * sy))
    }
    line(..pts, stroke: stl)
  }
  content((5.9 * sx, 0.05 * sy), anchor: "south-west", lab(size: 8.5pt, fill: c.blue)[$-13.6$~eV：0に収まる])
  content((5.3 * sx, 0.5 * sy), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$-15.0$~eV：上へはずれる])
  content((5.75 * sx, -0.48 * sy), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$-12.3$~eV：下へはずれる])
})

// 図4.2：水素の準位（−13.6 eV/n²）と、光を出す移り変わり。同じ高さの短い線の数が状態の数 n² = 1、4、9、16。
// 下の帯：n = 3、4、5、6 から n = 2 へ移る光の線（656、486、434、410 nm）を、波長の順に並べたもの
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sy = 0.28
  let E(n) = -13.6 / (n * n)
  let x0 = 3.2
  let seg = 0.2
  let gap = 0.07
  let ggap = 0.3
  line((2.9, 0), (13.6, 0), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  content((2.6, 0.06), anchor: "south-east", lab(size: 8pt, fill: c.sub)[$0$（電子が離れる）])
  for n in range(1, 5) {
    let x = x0
    for l in range(n) {
      for i in range(2 * l + 1) {
        line((x, E(n) * sy), (x + seg, E(n) * sy), stroke: 1.6pt + c.blue)
        x += seg + gap
      }
      x += ggap
    }
  }
  let yl = (none, E(1) * sy, E(2) * sy, E(3) * sy - 0.1, E(4) * sy + 0.02)
  content((2.8, yl.at(1)), anchor: "east", lab(size: 8pt)[$n = 1$　$-13.6$~eV])
  content((2.8, yl.at(2)), anchor: "east", lab(size: 8pt)[$n = 2$　$-3.40$~eV])
  content((2.8, yl.at(3)), anchor: "east", lab(size: 8pt)[$n = 3$　$-1.51$~eV])
  content((8.5, E(4) * sy - 0.02), anchor: "west", lab(size: 8pt)[$n = 4$])
  // 光を出す移り変わり
  let ast(col) = (paint: col, thickness: 1.2pt)
  for (x, nu, nl, t) in ((10.0, 3, 2, [656 nm\ 赤]), (11.3, 4, 2, [486 nm\ 青緑]), (12.8, 2, 1, [122 nm\ 紫外線])) {
    line((x, E(nu) * sy), (x, E(nl) * sy), stroke: ast(c.red), mark: (end: "stealth", fill: c.red, scale: 0.5))
    line((x - 0.35, E(nu) * sy), (x + 0.35, E(nu) * sy), stroke: 1.6pt + c.blue)
    line((x - 0.35, E(nl) * sy), (x + 0.35, E(nl) * sy), stroke: 1.6pt + c.blue)
    if nl == 2 { content((x, E(2) * sy - 0.12), anchor: "north", lab(size: 8pt, fill: c.red)[#t]) } else { content((x - 0.12, (E(1) + E(2)) / 2 * sy), anchor: "east", lab(size: 8pt, fill: c.red)[#t]) }
  }
  for (l, x) in ((0, x0 + 0.1), (1, x0 + 0.27 + ggap + 0.37), (2, x0 + 0.27 + 0.81 + 2 * ggap + 0.64), (3, x0 + 0.27 + 0.81 + 1.35 + 3 * ggap + 0.91)) {
    content((x, 0.12), anchor: "south", lab(size: 8pt, fill: c.sub)[$l = #l$])
  }
  content((6.2, E(2) * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$1 + 3 = 4$ 個])
  content((6.2, E(1) * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[1個])
  // スペクトルの帯（400〜700 nm を 9.6 cm に）
  let by = -5.0
  let w(nm) = 3.2 + (nm - 400) * 0.032
  rect((3.2, by), (12.8, by + 0.6), fill: rgb("#14171f"), stroke: none)
  for (nm, col) in ((656, rgb("#ff5a4d")), (486, rgb("#4fd6e0")), (434, rgb("#8f7bff")), (410, rgb("#a66bff"))) {
    line((w(nm), by), (w(nm), by + 0.6), stroke: 2pt + col)
    content((w(nm), by - 0.08), anchor: if nm == 410 { "north" } else { "north" }, lab(size: 8pt)[#nm])
  }
  content((3.0, by + 0.3), anchor: "east", lab(size: 8pt)[プリズムで分けた光])
  content((12.95, by + 0.3), anchor: "west", lab(size: 8pt)[nm])
})

// 図4.3：1s の2つの見方。左：中心を通る面の上の濃さ |ψ|² ∝ e^{−2r/a₀} を、点の数で描いたもの（決まった手順の擬似乱数）。
// 右：球の殻ごとに足した P(r) = 4ρ²e^{−2ρ}（a₀ を単位）。山は ρ = 1、平均は 1.5、ρ < 1 に 32%
#let P1s(p) = 4 * p * p * calc.exp(-2 * p)
#let fig43 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sc = 0.56
  let half = 3.2
  let s = 12345
  for i in range(9000) {
    s = calc.rem(s * 48271, 2147483647)
    let x = (s / 2147483647 * 2 - 1) * half
    s = calc.rem(s * 48271, 2147483647)
    let z = (s / 2147483647 * 2 - 1) * half
    s = calc.rem(s * 48271, 2147483647)
    let u = s / 2147483647
    if u < calc.exp(-2 * calc.sqrt(x * x + z * z)) { circle((x * sc, z * sc), radius: 0.02, fill: c.blue, stroke: none) }
  }
  circle((0, 0), radius: sc, stroke: (paint: c.ink, thickness: 0.7pt, dash: "dashed"))
  line((sc * calc.cos(35deg), sc * calc.sin(35deg)), (1.3, 1.15), stroke: 0.5pt + c.ink)
  content((1.35, 1.2), anchor: "south-west", lab(size: 8pt)[距離 $a_0$ の球])
  content((0, -2.1), anchor: "north", lab(size: 8.5pt)[(a) 1点ごとの濃さ：中心が最大])
  group({
    translate((4.9, -1.55))
    let sx = 1.3
    let sy = 4.9
    let ax = (paint: c.sub, thickness: 0.5pt)
    let pts = range(41).map(i => { let p = i / 40; (p * sx, P1s(p) * sy) })
    line((0, 0), ..pts, (sx, 0), close: true, fill: c.blue-l, stroke: none)
    line((0, 0), (5.0 * sx + 0.3, 0), stroke: ax, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((0, 0), (0, 0.62 * sy + 0.2), stroke: ax, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((5.0 * sx + 0.35, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$r$])
    content((0, 0.62 * sy + 0.25), anchor: "south", lab(size: 8pt, fill: c.sub)[$P(r)$])
    fplot(P1s, 0, 5, sx: sx, sy: sy, n: 140, stroke: 1.5pt + c.blue)
    line((sx, 0), (sx, P1s(1) * sy), stroke: (paint: c.ink, thickness: 0.7pt, dash: "dashed"))
    for (k, t) in ((1, [$a_0$]), (2, [$2 a_0$]), (3, [$3 a_0$]), (4, [$4 a_0$])) {
      line((k * sx, 0), (k * sx, -0.06), stroke: ax)
      content((k * sx, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[#t])
    }
    content((0.7 * sx, 0.14 * sy), lab(size: 8pt, fill: c.blue)[32%])
    line((1.5 * sx, 0), (1.5 * sx, 0.12 * sy), stroke: 0.8pt + c.ink)
    content((1.5 * sx + 0.08, 0.1 * sy), anchor: "west", lab(size: 8pt)[平均 $1.5 a_0$])
    content((2.5 * sx, -0.55), anchor: "north", lab(size: 8.5pt)[(b) 球の殻ごとに足したもの：$a_0$ が最大])
  })
})

// ── 第5章 ─────────────────────────────────────────────
// 図5.1：3方向のばね、N = 2（エネルギー (7/2)ħω）の6個の状態の、2通りの分け方
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (w, h, g) = (1.42, 0.62, 0.18)
  let card(i, y, t, col, fc) = {
    let x = 4.0 + i * (w + g)
    rect((x, y), (x + w, y + h), radius: 0.08, fill: fc, stroke: 0.9pt + col)
    content((x + w / 2, y + h / 2), lab(size: 8.5pt)[#t])
  }
  for (i, t) in ([$(2, 0, 0)$], [$(0, 2, 0)$], [$(0, 0, 2)$], [$(1, 1, 0)$], [$(1, 0, 1)$], [$(0, 1, 1)$]).enumerate() { card(i, 1.3, t, c.orange, c.orange-l) }
  for (i, t) in ([$m = 0$], [$m = 2$], [$m = 1$], [$m = 0$], [$m = -1$], [$m = -2$]).enumerate() { card(i, 0, t, c.blue, c.blue-l) }
  content((3.8, 1.3 + h / 2), anchor: "east", lab(size: 8.5pt, fill: c.orange)[向きごとに分ける\ $(n_x, n_y, n_z)$])
  content((3.8, h / 2), anchor: "east", lab(size: 8.5pt, fill: c.blue)[回り方と距離に分ける\ $l$ と $m$])
  line((4.0, -0.18), (4.0 + w, -0.18), stroke: 0.8pt + c.blue)
  content((4.0 + w / 2, -0.26), anchor: "north", lab(size: 8pt, fill: c.blue)[$l = 0$：1個])
  line((4.0 + w + g, -0.18), (4.0 + 6 * w + 5 * g, -0.18), stroke: 0.8pt + c.blue)
  content((4.0 + w + g + (5 * w + 4 * g) / 2, -0.26), anchor: "north", lab(size: 8pt, fill: c.blue)[$l = 2$：5個])
  content((4.0 + (6 * w + 5 * g) / 2, 2.04), anchor: "south", lab(size: 8.5pt)[どちらも $N = 2$ の6個で、エネルギーは $(7 \/ 2) ℏ omega$])
})

// 図5.2：磁場に垂直な面の中の状態。磁場がないときは、エネルギーにそって均等に並ぶ（幅 ħω_c に8本ずつ描いた）。
// 磁場をかけると、幅 ħω_c の中の8本が、まん中の高さ (n + 1/2)ħω_c に集まる
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let u = 0.9
  let k = 8
  let ax = (paint: c.sub, thickness: 0.5pt)
  line((0, 0), (0, 3 * u + 0.45), stroke: ax, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 3 * u + 0.5), anchor: "south", lab(size: 8pt, fill: c.sub)[エネルギー])
  for (v, t) in ((0, [$0$]), (1, [$ℏ omega_upright(c)$]), (2, [$2 ℏ omega_upright(c)$]), (3, [$3 ℏ omega_upright(c)$])) {
    line((-0.06, v * u), (0.06, v * u), stroke: ax)
    content((-0.14, v * u), anchor: "east", lab(size: 8pt, fill: c.sub)[#t])
  }
  for n in range(3) {
    let ym = (n + 0.5) * u
    line((3.3, n * u + 0.03), (7.2, ym), (3.3, (n + 1) * u - 0.03), close: true, fill: c.gray-l, stroke: none)
    for i in range(k) {
      let y = (n + (i + 0.5) / k) * u
      line((0.5, y), (3.2, y), stroke: 0.7pt + c.sub)
    }
    line((7.3, ym), (10.0, ym), stroke: 2.6pt + c.blue)
    content((10.15, ym), anchor: "west", lab(size: 8.5pt, fill: c.blue)[#if n == 0 [$n = 0$：$(1 \/ 2) ℏ omega_upright(c)$] else if n == 1 [$n = 1$：$(3 \/ 2) ℏ omega_upright(c)$] else [$n = 2$：$(5 \/ 2) ℏ omega_upright(c)$]])
  }
  content((1.85, 3 * u + 0.18), anchor: "south", lab(size: 8.5pt)[磁場なし])
  content((8.65, 3 * u + 0.18), anchor: "south", lab(size: 8.5pt, fill: c.blue)[磁場あり])
  content((5.0, 1.5 * u), lab(size: 8pt)[集まる])
})

// ── 第6章 ─────────────────────────────────────────────
// 図6.2：p_z の8の字（灰色の破線）を、y 軸（紙面の奥を向く）のまわりに 60° 回した状態（橙）。|ψ|² ∝ cos²(t − 60°)（t は z 軸から x の向きへ）。
// 右：回した状態で L_z を測ったときの確率 m = 0：1/4、m = ±1：3/8 ずつ
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.5
  let bt = calc.pi / 3
  line((-1.8, 0), (1.95, 0), stroke: 0.6pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.45))
  line((0, -1.75), (0, 1.95), stroke: 0.6pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.45))
  content((2.0, 0), anchor: "west", lab(size: 8.5pt)[$x$])
  content((0, 2.0), anchor: "south", lab(size: 8.5pt)[$z$])
  curve(t => (s * calc.pow(calc.cos(t - bt), 2) * calc.sin(t), s * calc.pow(calc.cos(t - bt), 2) * calc.cos(t)), 0, 2 * calc.pi, n: 160, close: true, stroke: 1.2pt + c.orange, fill: c.orange-l)
  curve(t => (s * calc.pow(calc.cos(t), 2) * calc.sin(t), s * calc.pow(calc.cos(t), 2) * calc.cos(t)), 0, 2 * calc.pi, n: 160, stroke: (paint: c.sub, thickness: 0.9pt, dash: "dashed"))
  arc((0, 1.72), start: 90deg, stop: 30deg, radius: 1.72, stroke: 1pt + c.red, mark: (end: "stealth", fill: c.red, scale: 0.5))
  content((1.9 * calc.cos(58deg), 1.9 * calc.sin(58deg)), anchor: "south-west", lab(size: 8.5pt, fill: c.red)[$60 degree$ 回す])
  content((-0.45, 1.35), anchor: "east", lab(size: 8.5pt, fill: c.sub)[はじめ（$p_z$）])
  content((0.62, -0.3), anchor: "north-west", lab(size: 8.5pt, fill: c.orange)[回したあと])
  group({
    translate((7.6, -1.3))
    let sy = 5.0
    let ax = (paint: c.sub, thickness: 0.5pt)
    line((-0.6, 0), (4.2, 0), stroke: ax)
    for (i, v, t, name) in ((0, 3 / 8, [$3 \/ 8$], [$-ℏ$]), (1, 1 / 4, [$1 \/ 4$], [$0$]), (2, 3 / 8, [$3 \/ 8$], [$ℏ$])) {
      let x = i * 1.4 + 0.4
      rect((x - 0.4, 0), (x + 0.4, v * sy), fill: c.blue-l, stroke: 1pt + c.blue)
      content((x, v * sy + 0.08), anchor: "south", lab(size: 9pt, fill: c.blue)[#t])
      content((x, -0.12), anchor: "north", lab(size: 8.5pt)[#name])
    }
    content((1.8, -0.55), anchor: "north", lab(size: 8.5pt)[$L_z$ を測って出る値と、その確率])
  })
})

// 図1.1　立方体の3辺に沿う定在波と、各方向のエネルギーの和
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for (o, n) in ((0, 1), (4.35, 2)) {
    let pt(x, y, z) = (o + 2 * x + 0.96 * y, 2 * z + 0.8 * y)
    for i in (0, 1) {
      for j in (0, 1) {
        line(pt(0, i, j), pt(1, i, j), stroke: 0.55pt + c.line)
        line(pt(i, 0, j), pt(i, 1, j), stroke: 0.55pt + c.line)
        line(pt(i, j, 0), pt(i, j, 1), stroke: 0.55pt + c.line)
      }
    }
    let w(t, k) = 0.125 * calc.sin(k * calc.pi * t)
    curve(t => pt(t, 0, w(t, n)), 0, 1, stroke: 1.3pt + c.blue)
    curve(t => pt(1, t, w(t, 1)), 0, 1, stroke: 1.3pt + c.blue)
    curve(t => pt(w(t, 1), 0, t), 0, 1, stroke: 1.3pt + c.blue)
    content((o - 0.2, 1), lab[$z$])
    content((o + 1, -0.43), lab[$x$])
    content((o + 2.94, 0.32), lab[$y$])
    content((o + 1.45, 3.17), lab(fill: c.blue)[$(#n, 1, 1)$])
    let h = 0.44 * (n * n + 2)
    line((8.55, h), (11.96, h), stroke: 1.15pt + c.blue)
    content((10.25, h + 0.31), lab(if n == 1 { [$3 epsilon$　1.13 eV] } else { [$6 epsilon$　2.26 eV] }))
    content((10.25, h - 0.32), lab(if n == 1 { [$(1,1,1)$] } else { [$(2,1,1)$] }))
  }
  arr((8.25, 0), (8.25, 3.25), color: c.sub, w: 0.6pt)
  content((10.25, 0.12), lab[エネルギー])
})

// 図6.1　角度に依存する確率密度は回転角を引いた角の余弦の2乗に比例する。
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for (x, a, caption) in ((0, 0deg, [回転前　$p_x$]), (7.75, 90deg, [回転後　$p_y$])) {
    for d in (0deg, 180deg) {
      curve(t => {
        let r = 1.17 * calc.pow(calc.cos(t), 2)
        (x + r * calc.cos(a + d + t), r * calc.sin(a + d + t))
      }, -90deg, 90deg, fill: if d == 0deg { c.orange } else { c.orange-l }, stroke: 0.9pt + c.orange)
    }
    arr((x - 1.45, 0), (x + 1.55, 0), color: c.sub, w: 0.5pt, s: 0.38)
    arr((x, -1.35), (x, 1.43), color: c.sub, w: 0.5pt, s: 0.38)
    content((x + 1.76, 0), lab[$x$])
    content((x + 0.2, 1.38), lab[$y$])
    content((x, -1.65), lab[#caption])
  }
  let turn(t) = (3.31 + 1.2 * calc.cos(t), -0.63 + 1.2 * calc.sin(t))
  curve(turn, 0deg, 90deg, stroke: 1.6pt + c.red, mark: (end: "stealth", fill: c.red, scale: 0.65))
  content((3.44, -0.27), lab(fill: c.red)[90°])
  content((3.9, 1.1), lab[手前を向く $z$ 軸のまわり])
})
