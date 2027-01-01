// 読み物 第54巻の図（CeTZ）
// 曲線はすべて式から描く。式と、図に書いた数は checks/check_r54.py で確かめる。
// 色の意味は本編 第54巻と同じ：磁場と、磁場の向きの磁石＝青、逆向きの磁石・電流・秩序変数＝橙、磁束＝緑。
// 図2.1・4.1・4.2・6.1 の灰＝比べる相手・まわりの物。紫はおわりにの「たどった道」だけに使う。

#import "@preview/cetz:0.5.3"
#import "/template/common/physics.typ": c, ee
#import "/template/common/figs.typ": arr, curve, lab, xy-axes, fplot

#let ax = (paint: c.sub, thickness: 0.5pt)
#let axm = (end: "stealth", fill: c.sub, scale: 0.4)

// ── 見取り図（はじめに 図0.1、おわりに 図0.2）─────────────────
// route: true のとき、この巻でたどった道を、章の番号つきの太い線で重ねる（左は上から下へ、右は下から上へ）
#let map-draw(route: false) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let node(p, w, body, col, fc, h: 0.4) = {
    rect((p.at(0) - w, p.at(1) - h), (p.at(0) + w, p.at(1) + h), radius: 0.12, fill: fc, stroke: (paint: col, thickness: 1pt))
    content(p, text(size: 9pt, weight: "bold", fill: col, align(center, par(leading: 0.45em, first-line-indent: 0em, body))))
  }
  let st = (paint: c.sub, thickness: 0.8pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  // おわりには1ページに収めるため、少し詰める
  let (y0, y1, y2) = if route { (0, -1.9, -3.7) } else { (0, -2.2, -4.4) }
  let (xc, xl, xr) = (6.9, 2.6, 11.0)
  let (xa, xb) = (9.0, 12.75)
  if route {
    let rt = (paint: c.purple.transparentize(45%), thickness: 5pt, cap: "round")
    line((xc - 1.2, y0 - 0.5), (xl + 0.3, y1 + 0.5), stroke: rt)
    line((xl, y1 - 0.5), (xl, y2 + 0.5), stroke: rt)
    line((xa, y2 + 0.5), (xr - 0.9, y1 - 0.5), stroke: rt)
    line((xr - 0.3, y1 + 0.5), (xc + 1.2, y0 - 0.5), stroke: rt)
    line((xr + 0.9, y1 - 0.5), (xb, y2 + 0.5), stroke: rt)
  }
  // ばらばらの電子（向きのまちまちな矢印をそえる）
  rect((xc - 2.0, y0 - 0.45), (xc + 2.0, y0 + 0.45), radius: 0.12, fill: c.gray-l, stroke: (paint: c.sub, thickness: 1pt))
  content((xc, y0), text(size: 9pt, weight: "bold", fill: c.sub)[ばらばらの電子])
  for (dx, a) in ((-1.72, 70deg), (-1.42, 200deg), (1.42, 320deg), (1.72, 120deg)) {
    let (u, v) = (0.17 * calc.cos(a), 0.17 * calc.sin(a))
    arr((xc + dx - u, y0 - v), (xc + dx + u, y0 + v), color: c.sub, w: 0.9pt, s: 0.4)
  }
  content((xc - 2.15, y0 + 0.12), anchor: "east", lab(size: 8.5pt, fill: c.sub, al: right, w: 4.4cm)[磁場への応え方は、わずか\ （寄るものと、逃げるもの）])
  node((xl, y1), 2.35, [スピンの向きがそろう\ （磁石）], c.blue, c.blue-l, h: 0.5)
  node((xl, y2), 2.35, [傾きの波（マグノン）：\ 波長が長いほど安い], c.blue, c.blue-l, h: 0.5)
  node((xr, y1), 2.9, [電子が対になり、対の波がそろう\ （超伝導）], c.orange, c.orange-l, h: 0.5)
  node((xa, y2), 1.75, [中の磁場は0\ 表面に薄い電流], c.blue, c.blue-l, h: 0.5)
  node((xb, y2), 1.6, [磁束が、1つ\ 2つと数えられる], c.green, c.green-l, h: 0.5)
  // 矢印
  line((xc - 1.2, y0 - 0.5), (xl + 0.3, y1 + 0.56), stroke: st, mark: mk)
  line((xc + 1.2, y0 - 0.5), (xr - 0.3, y1 + 0.56), stroke: st, mark: mk)
  line((xl, y1 - 0.5), (xl, y2 + 0.56), stroke: st, mark: mk)
  line((xr - 0.9, y1 - 0.5), (xa, y2 + 0.56), stroke: st, mark: mk)
  line((xr + 0.9, y1 - 0.5), (xb, y2 + 0.56), stroke: st, mark: mk)
  content((3.4, y1 / 2 + 0.25), anchor: "east", lab(size: 8.5pt, al: right, w: 3.6cm)[電気の反発と、同じ状態に\ 2つ入れない決まり])
  content((10.3, y1 / 2 + 0.12), anchor: "west", lab(size: 8.5pt, al: left, w: 3.8cm)[格子を通した弱い引力と、\ うまった低い席])
  content((xl - (if route { 0.4 } else { 0.15 }), (y1 + y2) / 2), anchor: "east", lab(size: 8.5pt)[少し温める])
  content(((xa + xr) / 2 - 0.75, (y1 + y2) / 2), anchor: "east", lab(size: 8.5pt)[磁場を追い出す])
  content(((xb + xr) / 2 + (if route { 0.8 } else { 0.7 }), (y1 + y2) / 2), anchor: "west", lab(size: 8.5pt)[輪を1周])
  // 左右の共通点
  line((xl + 2.4, y1), (xr - 2.95, y1), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dotted"))
  content(((xl + xr) / 2 - 0.28, y1 + 0.12), anchor: "south", lab(size: 8.5pt, fill: c.sub)[どちらも、谷の形で\ 見る（相転移）])
  if route {
    let tag(p, n) = {
      circle(p, radius: 0.2, fill: c.purple, stroke: none)
      content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
    }
    tag((xc + 2.0, y0 + 0.45), 1)
    tag((4.3, y1 / 2), 2)
    tag((xl, (y1 + y2) / 2), 3)
    tag((9.55, (y1 + y2) / 2), 4)
    tag((xr + 2.9, y1 + 0.5), 5)
    tag((9.4, y1 / 2), 6)
  }
})
#let figmap = map-draw(route: false)
#let figmap2 = map-draw(route: true)

// ── 第1章 ─────────────────────────────────────────────
// 図1.1：(a) 磁場なし、(b) 1 T・室温、(c) うまった殻の原子。(a)(b) は12個だけ描く（どちらも上向き6・下向き6）
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let spins(x0, ups) = {
    for k in range(12) {
      let x = x0 + 0.72 * calc.rem(k, 4)
      let y = 0.75 - 0.75 * calc.quo(k, 4)
      let up = ups.contains(k)
      circle((x, y), radius: 0.05, fill: c.sub, stroke: none)
      let s = if up { 1 } else { -1 }
      arr((x, y - 0.25 * s), (x, y + 0.25 * s), color: if up { c.blue } else { c.orange }, w: 1.2pt, s: 0.5)
    }
  }
  let bfield(x) = {
    arr((x, -1.0), (x, 1.0), color: c.blue, w: 1.6pt, s: 0.7)
    content((x, 1.05), anchor: "south", lab(size: 8.5pt, fill: c.blue)[$bold(B)$])
  }
  // (a)
  spins(0, (0, 3, 5, 6, 8, 11))
  content((1.08, 1.5), anchor: "south", text(size: 9pt, weight: "bold")[(a)　磁場なし])
  content((1.08, -1.2), anchor: "north", lab(size: 8.5pt)[1000個のうち\ 上向き 500、下向き 500])
  // (b)
  let xb = 5.2
  bfield(xb - 0.6)
  spins(xb, (1, 2, 4, 7, 8, 10))
  content((xb + 0.95, 1.5), anchor: "south", text(size: 9pt, weight: "bold")[(b)　1 T、室温])
  content((xb + 0.95, -1.2), anchor: "north", lab(size: 8.5pt)[1000個のうち\ 上向き 501、下向き 499])
  // (c)
  let xc = 10.9
  bfield(xc - 1.3)
  circle((xc, 0), radius: 0.85, fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  circle((xc, 0), radius: 0.07, fill: c.ink, stroke: none)
  // 軌道の動きがわずかに変わってできる、輪の電流（上から見て時計回り：手前は左向き。磁石は下向き）
  let pts = range(41).map(i => { let a = -20deg - 320deg * i / 40; (xc + 0.62 * calc.cos(a), 0.2 * calc.sin(a)) })
  line(..pts, stroke: (paint: c.orange, thickness: 1.1pt), mark: (end: "stealth", fill: c.orange, scale: 0.5))
  arr((xc, -0.28), (xc, -0.72), color: c.orange, w: 1.2pt, s: 0.5)
  content((xc + 0.95, 0.42), anchor: "west", lab(size: 8.5pt, fill: c.orange, al: left)[軌道の\ 動きの\ 変わった分])
  content((xc + 0.25, 1.5), anchor: "south", text(size: 9pt, weight: "bold")[(c)　殻がうまった原子])
  content((xc + 0.25, -1.2), anchor: "north", lab(size: 8.5pt)[磁場と逆向きの、\ ごく弱い磁石ができる])
})

// 図1.2：金属の電子の席。縦はエネルギー、横は席の多さ。右（青）は磁石が磁場の向きの電子、左（橙）は逆向きの電子。
// 磁場で右は μ_B B 下がり、左は同じだけ上がる。どちらも同じ高さ ε_F までうまる（本編 図1.2 と同じ式。d = 0.15 は大きく描いた）
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let d = 0.15
  let ef = 1.0
  let s = 1.9
  let sy = 2.5
  let rpts = range(0, 61).map(i => { let e = -d + (ef + d) * i / 60; (s * calc.sqrt(e + d), e * sy) })
  line((0, -d * sy), ..rpts, (0, ef * sy), close: true, fill: c.blue.lighten(75%), stroke: none)
  let rtop = range(0, 21).map(i => { let e = ef - d + d * i / 20; (s * calc.sqrt(e + d), e * sy) })
  line((0, (ef - d) * sy), ..rtop, (0, ef * sy), close: true, fill: c.blue.lighten(35%), stroke: none)
  let lpts = range(0, 61).map(i => { let e = d + (ef - d) * i / 60; (-s * calc.sqrt(e - d), e * sy) })
  line((0, d * sy), ..lpts, (0, ef * sy), close: true, fill: c.orange.lighten(75%), stroke: none)
  let lgap = range(0, 21).map(i => { let e = ef + d * i / 20; (-s * calc.sqrt(e - d), e * sy) })
  line((0, ef * sy), ..lgap, (0, (ef + d) * sy), close: true, fill: none, stroke: (paint: c.orange, thickness: 0.8pt, dash: "dotted"))
  curve(u => (s * u, (u * u - d) * sy), 0, calc.sqrt(1.3 + d), n: 80, stroke: 1.0pt + c.blue)
  curve(u => (-s * u, (u * u + d) * sy), 0, calc.sqrt(1.3 - d), n: 80, stroke: 1.0pt + c.orange)
  curve(u => (s * u, u * u * sy), 0, calc.sqrt(1.3), n: 60, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  curve(u => (-s * u, u * u * sy), 0, calc.sqrt(1.3), n: 60, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line((0, -0.55), (0, 1.4 * sy), stroke: ax, mark: axm)
  content((0, 1.4 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[エネルギー])
  line((-2.6, ef * sy), (2.6, ef * sy), stroke: (paint: c.red, thickness: 0.8pt, dash: "dashed"))
  content((2.68, ef * sy), anchor: "west", lab(size: 8.5pt, fill: c.red, al: left)[いちばん上の席の\ 高さ $epsilon_upright(F)$])
  line((-0.95, ef * sy + 0.32), (0.85, ef * sy - 0.1), stroke: (paint: c.ink, thickness: 1pt), mark: (end: "stealth", fill: c.ink, scale: 0.5))
  content((-2.68, ef * sy + 0.02), anchor: "east", lab(size: 8.5pt, al: right)[向きを変えて移れるのは、\ この近くの電子だけ])
  content((0.65, 0.95), lab(size: 8.5pt, fill: c.blue)[満席])
  content((-0.72, 1.5), lab(size: 8.5pt, fill: c.orange)[満席])
  content((2.68, 0.55), anchor: "west", lab(size: 8.5pt, fill: c.blue, al: left)[磁石が磁場の向き：\ 席が少し下がる])
  content((-2.68, 0.55), anchor: "east", lab(size: 8.5pt, fill: c.orange, al: right)[磁石が逆向き：\ 席が少し上がる])
})

// ── 第2章 ─────────────────────────────────────────────
// 図2.1：磁気の力 0.08 K と、鉄のキュリー温度 1043 K。横軸は10倍ごとの目盛り（0.01 K〜10000 K）
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.5
  let X(T) = (calc.log(T) + 2) * sx
  line((0, 0), (6.25 * sx, 0), stroke: ax, mark: axm)
  for (k, t) in ((0, [0.01]), (1, [0.1]), (2, [1]), (3, [10]), (4, [100]), (5, [1000]), (6, [10000])) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: ax)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  content((6.25 * sx + 0.08, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[温度（K）])
  rect((0, 0.75), (X(0.08), 1.1), fill: c.blue, stroke: none)
  content((X(0.08) + 0.12, 0.925), anchor: "west", lab(size: 8.5pt, fill: c.blue)[となりの磁石がつくる磁場でそろえる：0.08 K])
  rect((0, 0.22), (X(1043), 0.57), fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.7pt))
  content((X(1043) / 2, 0.395), lab(size: 8.5pt)[鉄は 1043 K まで、そろったまま])
})

// 図2.2：スピンの並び方。(a) となりと同じ向きが得（J > 0）、(b) となりと逆向きが得（J < 0）
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let block(x0, anti) = {
    for i in range(6) {
      for j in range(2) {
        let x = x0 + 0.72 * i
        let y = -0.78 * j
        let up = if anti { calc.rem(i + j, 2) == 0 } else { true }
        let s = if up { 1 } else { -1 }
        circle((x, y), radius: 0.055, fill: c.sub, stroke: none)
        arr((x, y - 0.27 * s), (x, y + 0.27 * s), color: if up { c.blue } else { c.orange }, w: 1.2pt, s: 0.5)
      }
    }
  }
  block(0, false)
  block(6.4, true)
  content((1.8, 0.5), anchor: "south", text(size: 9pt, weight: "bold")[(a)　強磁性（$J > 0$）])
  content((8.2, 0.5), anchor: "south", text(size: 9pt, weight: "bold")[(b)　反強磁性（$J < 0$）])
})

// 図2.3：左：m ← tanh(2m) を 0.10 からくり返す階段（T = T_C/2）。右：m = tanh(m T_C/T) の解 m(T)
#let fig23 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 2.9
  group({
    line((0, 0), (1.12 * s, 0), stroke: ax, mark: axm)
    line((0, 0), (0, 1.12 * s), stroke: ax, mark: axm)
    content((0.55 * s, -0.42), anchor: "north", lab(size: 8pt, fill: c.sub)[まわりのそろい具合])
    content((0, 1.12 * s + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[自分のそろい具合])
    line((0, 0), (1.05 * s, 1.05 * s), stroke: (paint: c.sub, thickness: 0.6pt))
    curve(m => (m * s, calc.tanh(2 * m) * s), 0, 1.05, stroke: 1.2pt + c.orange)
    let m = 0.10
    let pts = ((m * s, 0),)
    for k in range(6) {
      let y = calc.tanh(2 * m)
      pts.push((m * s, y * s))
      pts.push((y * s, y * s))
      m = y
    }
    line(..pts, stroke: 0.9pt + c.ink)
    circle((0.9575 * s, 0.9575 * s), radius: 0.07, fill: c.orange, stroke: none)
    content((0.9575 * s + 0.12, 0.9575 * s - 0.05), anchor: "north-west", lab(size: 8.5pt, fill: c.orange)[0.96])
    line((0.1 * s, -0.05), (0.1 * s, 0.05), stroke: ax)
    content((0.1 * s, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[0.10])
    line((s, -0.05), (s, 0.05), stroke: ax)
    content((s, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[1])
  })
  group({
    translate((6.4, 0))
    let sx = 4.2
    line((0, 0), (1.35 * sx, 0), stroke: ax, mark: axm)
    line((0, 0), (0, 1.12 * s), stroke: ax, mark: axm)
    content((1.35 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$T \/ T_upright(C)$])
    content((0, 1.12 * s + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[磁場なしのそろい具合 $m$])
    // m を先に決めて T/T_C = m / artanh(m) を求める（同じ曲線）
    let pts = range(1, 100).map(i => { let m = i / 100; (m / (0.5 * calc.ln((1 + m) / (1 - m))) * sx, m * s) })
    let end = range(3, 16).map(k => { let e = calc.pow(10, -k); ((1 - e) / (0.5 * calc.ln((2 - e) / e)) * sx, (1 - e) * s) })
    line((sx, 0), ..pts, ..end, (0, s), stroke: 1.2pt + c.orange)
    line((sx, 0.012), (1.3 * sx, 0.012), stroke: 1.8pt + c.orange)
    circle((0.5 * sx, 0.9575 * s), radius: 0.07, fill: c.orange, stroke: none)
    content((0.5 * sx, 0.9575 * s + 0.1), anchor: "south", lab(size: 8.5pt, fill: c.orange)[0.96])
    line((0.5 * sx, 0), (0.5 * sx, 0.9575 * s), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
    for (x, t) in ((0.5, [0.5]), (1, [1])) {
      line((x * sx, -0.05), (x * sx, 0.05), stroke: ax)
      content((x * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub, t))
    }
    line((-0.05, s), (0.05, s), stroke: ax)
    content((-0.1, s), anchor: "east", lab(size: 8pt, fill: c.sub)[1])
    content((0.36 * sx, 0.42 * s), lab(size: 8.5pt)[ひとりでに\ そろう])
    content((1.2 * sx, 0.3 * s), lab(size: 8.5pt)[ばらばら])
  })
})

// ── 第3章 ─────────────────────────────────────────────
// 図3.1：21個の矢印。(a) まん中の1つだけ裏返す（損 2 + 2 = 4）、(b) 10歩（18°ずつ）で裏返し、10歩で戻す（損 0.98）
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let dx = 0.55
  let L = 0.23
  for j in range(21) {
    let x = dx * j
    let a = if j == 10 { -90deg } else { 90deg }
    let col = if j == 10 { c.orange } else { c.blue }
    arr((x - L * calc.cos(a), 1.35 - L * calc.sin(a)), (x + L * calc.cos(a), 1.35 + L * calc.sin(a)), color: col, w: 1.2pt, s: 0.5)
    let n = if j <= 10 { j } else { 20 - j }
    let b = 90deg - 18deg * n
    // 戻るときも同じ側を通る
    arr((x - L * calc.cos(b), -L * calc.sin(b)), (x + L * calc.cos(b), L * calc.sin(b)), color: c.blue, w: 1.2pt, s: 0.5)
  }
  content((-0.4, 1.35), anchor: "east", lab(size: 9pt)[(a)])
  content((-0.4, 0), anchor: "east", lab(size: 9pt)[(b)])
  content((20 * dx + 0.35, 1.35), anchor: "west", lab(size: 9pt)[損 4])
  content((20 * dx + 0.35, 0), anchor: "west", lab(size: 9pt)[損 0.98])
  for x in (9.5, 10.5) {
    line((x * dx, 1.05), (x * dx, 0.85), stroke: (paint: c.red, thickness: 0.8pt))
  }
  content((10 * dx, 0.76), anchor: "north", lab(size: 8.5pt, fill: c.red)[この2か所で、となりと逆向き])
})

// 図3.2：スピン波（10個で1波長）。上：斜め横から。下：真上から。先端を結ぶ線（橙）が波になる（本編 図3.2 と同じ形）
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let dx = 0.92
  let nn = 10
  let rho = 0.3
  let f = 0.34
  let H = 1.15
  let Y = -0.8
  for j in range(nn + 1) {
    let x = dx * j
    let ph = 2 * calc.pi * j / nn
    circle((x, H), radius: (rho, f * rho), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
    line((x, 0), (x, H), stroke: (paint: c.line, thickness: 0.5pt))
    circle((x, 0), radius: 0.055, fill: c.sub, stroke: none)
    arr((x, 0), (x + rho * calc.cos(ph), H + f * rho * calc.sin(ph)), color: c.blue, w: 1.1pt, s: 0.5)
    circle((x, Y), radius: 0.055, fill: c.sub, stroke: none)
    arr((x, Y), (x + rho * calc.cos(ph), Y + rho * calc.sin(ph)), color: c.blue, w: 1.1pt, s: 0.5)
  }
  let tip(g) = range(0, 101).map(i => { let s = nn * i / 100; g(s, 2 * calc.pi * s / nn) })
  line(..tip((s, ph) => (dx * s + rho * calc.cos(ph), H + f * rho * calc.sin(ph))), stroke: (paint: c.orange, thickness: 0.8pt))
  line(..tip((s, ph) => (dx * s + rho * calc.cos(ph), Y + rho * calc.sin(ph))), stroke: (paint: c.orange, thickness: 0.8pt))
  content((-0.45, H / 2), anchor: "east", lab(size: 8.5pt, al: right)[斜め横から])
  content((-0.45, Y), anchor: "east", lab(size: 8.5pt, al: right)[真上から])
  let Yl = Y - 0.58
  line((0, Yl), (dx * nn, Yl), stroke: 0.6pt + c.sub, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.4))
  content((dx * nn / 2, Yl - 0.08), anchor: "north", lab(size: 8.5pt, fill: c.sub)[1波長])
})

// 図3.3：磁化の減り方 1 − M/M(0)。立方体に積んだ格子（スピン 1/2、平均場近似で k_B T_C = 3J）。横軸は T/T_C（T_C は平均場近似の値）。
// 青：スピン波 2ζ(3/2)(k_BT/(4πJ))^(3/2)、橙：1つずつ裏返す見方（平均場近似）1 − m、m = tanh(m T_C/T)
#let fig33 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 21.0
  let sy = 26.0
  line((0, 0), (0.335 * sx, 0), stroke: ax, mark: axm)
  line((0, 0), (0, 0.112 * sy), stroke: ax, mark: axm)
  content((0.335 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$T \/ T_upright(C)$])
  content((0, 0.112 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[磁化の減った割合])
  for (x, t) in ((0, [0]), (0.1, [0.1]), (0.2, [0.2]), (0.3, [0.3])) {
    line((x * sx, -0.05), (x * sx, 0.05), stroke: ax)
    content((x * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  for (y, t) in ((0.05, [5%]), (0.10, [10%])) {
    line((-0.05, y * sy), (0.05, y * sy), stroke: ax)
    content((-0.1, y * sy), anchor: "east", lab(size: 8pt, fill: c.sub, t))
  }
  line(..range(0, 101).map(i => { let x = 0.31 * i / 100; (x * sx, 2 * 2.612 * calc.pow(3 * x / (4 * calc.pi), 1.5) * sy) }), stroke: 1.2pt + c.blue)
  let mf = range(1, 101).map(i => {
    let x = 0.31 * i / 100
    let m = 1.0
    for k in range(60) { m = calc.tanh(m / x) }
    (x * sx, (1 - m) * sy)
  })
  line((0, 0), ..mf, stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  content((0.185 * sx, 0.068 * sy), anchor: "east", lab(size: 8.5pt, fill: c.blue)[スピン波])
  content((0.2 * sx, 0.006 * sy), anchor: "south", lab(size: 8.5pt, fill: c.orange)[1つずつ裏返す])
})

// ── 第4章 ─────────────────────────────────────────────
// 一様な磁場の中の球のまわりの磁力線：ϖ²(1 − R³/r³) が一定の線（本編 図4.2 と同じ式）
#let wsolve(cc, z) = {
  let lo = calc.sqrt(calc.max(1 - z * z, 0)) + 0.000001
  let hi = 6.0
  for it in range(40) {
    let mid = (lo + hi) / 2
    let f = mid * mid * (1 - 1 / calc.pow(mid * mid + z * z, 1.5)) - cc * cc
    if f > 0 { hi = mid } else { lo = mid }
  }
  (lo + hi) / 2
}
#let ball(X, Y, s, out: false, zmax: 1.7, fc: c.orange-l) = {
  import cetz.draw: *
  circle((X, Y), radius: s, fill: fc, stroke: 0.8pt + c.sub)
  for cc in (0.35, 0.75, 1.15, 1.55) {
    for sg in (-1, 1) {
      let pts = if out {
        range(0, 41).map(i => { let z = -zmax + 2 * zmax * i / 40; (X + sg * wsolve(cc, z) * s, Y + z * s) })
      } else {
        ((X + sg * cc * s, Y - zmax * s), (X + sg * cc * s, Y + zmax * s))
      }
      line(..pts, stroke: 0.7pt + c.blue, mark: (end: "stealth", fill: c.blue, scale: 0.35))
    }
  }
}
// 図4.1：2通りの順で冷やした、完全導体と超伝導体の球（終わりの姿）
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (x1, x2) = (6.0, 10.6)
  let (y1, y2) = (0, -2.75)
  let s = 0.68
  content((x1, 1.35), anchor: "south", text(size: 9pt, weight: "bold")[完全導体（想像上の金属）])
  content((x2, 1.35), anchor: "south", text(size: 9pt, weight: "bold", fill: c.orange)[超伝導体])
  ball(x1, y1, s, out: true, fc: c.gray-l)
  ball(x2, y1, s, out: true)
  ball(x1, y2, s, out: false, fc: c.gray-l)
  ball(x2, y2, s, out: true)
  content((0, y1), anchor: "west", lab(size: 8.5pt, al: left)[#text(weight: "bold")[1回目]\ 冷やす→磁場をかける])
  content((0, y2), anchor: "west", lab(size: 8.5pt, al: left)[#text(weight: "bold")[2回目]\ 磁場をかける→冷やす])
  line((0, -1.375), (12.2, -1.375), stroke: (paint: c.line, thickness: 0.6pt))
  content((x1, y2), box(fill: c.gray-l, inset: 1.5pt, lab(size: 8.5pt)[残る]))
  content((x2, y2), lab(size: 8.5pt, fill: c.orange)[追い出す])
})

// 図4.2：鉛の地図。境の線は 80.3 mT × [1 − (T/7.19 K)²]。同じ点 (4 K, 30 mT) へ行く2本の道
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.82
  let sy = 0.036
  let Hc(T) = 80.3 * (1 - calc.pow(T / 7.19, 2))
  line((0, 0), ..range(0, 61).map(i => { let T = 7.19 * i / 60; (T * sx, Hc(T) * sy) }), close: true, fill: c.orange-l, stroke: none)
  line((0, 0), (9.6 * sx, 0), stroke: ax, mark: axm)
  line((0, 0), (0, 95 * sy), stroke: ax, mark: axm)
  content((9.6 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[温度（K）])
  content((0, 95 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[外の磁場（mT）])
  for x in (0, 2, 4, 6, 8) {
    line((x * sx, -0.05), (x * sx, 0.05), stroke: ax)
    content((x * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[#x])
  }
  for y in (40, 80) {
    line((-0.05, y * sy), (0.05, y * sy), stroke: ax)
    content((-0.1, y * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[#y])
  }
  line(..range(0, 61).map(i => { let T = 7.19 * i / 60; (T * sx, Hc(T) * sy) }), stroke: 1.3pt + c.orange)
  // 道
  let p = (4 * sx, 30 * sy)
  let pst = (paint: c.ink, thickness: 1pt)
  let pm = (end: "stealth", fill: c.ink, scale: 0.5)
  line((8.7 * sx, 0.13), (4 * sx, 0.13), (p.at(0), p.at(1) - 0.1), stroke: pst, mark: pm)
  line((8.7 * sx, 0.3), (8.7 * sx, 30 * sy), (p.at(0) + 0.12, p.at(1)), stroke: (paint: c.ink, thickness: 1pt, dash: "dashed"), mark: pm)
  circle(p, radius: 0.08, fill: c.red, stroke: none)
  circle((8.7 * sx, 0.13), radius: 0.08, fill: white, stroke: 1pt + c.ink)
  content((8.7 * sx + 0.18, 0.36), anchor: "west", lab(size: 8.5pt)[出発])
  content((5.0 * sx, 0.18), anchor: "south", lab(size: 8.5pt)[1回目])
  content((7.9 * sx, 30 * sy + 0.06), anchor: "south", lab(size: 8.5pt)[2回目])
  content((1.9 * sx, 50 * sy), lab(size: 9pt, fill: c.orange)[超伝導（鉛）])
  content((6.6 * sx, 68 * sy), lab(size: 9pt, fill: c.sub)[常伝導])
})

// 図4.3：表面のまわりの磁場（青）と電流（橙の破線）。どちらも e^(−x/37 nm)（本編 図5.1 と同じ形。電流の縦の目盛りは別）
#let fig43 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.034
  let sy = 2.5
  let la = 37.0
  rect((0, 0), (215 * sx, 1.12 * sy), fill: c.orange-l, stroke: none)
  line((-85 * sx, 0), (228 * sx, 0), stroke: ax, mark: axm)
  line((0, 0), (0, 1.2 * sy), stroke: ax)
  content((228 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[深さ（nm）])
  line((-80 * sx, sy), (0, sy), stroke: 1.3pt + c.blue)
  line(..range(0, 81).map(i => { let x = 210 * i / 80; (x * sx, calc.exp(-x / la) * sy) }), stroke: 1.3pt + c.blue)
  line(..range(0, 81).map(i => { let x = 210 * i / 80; (x * sx, calc.exp(-x / la) * 0.8 * sy) }), stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  for (x, t, v) in ((37, [37], [37%]), (74, [74], [14%])) {
    line((x * sx, 0), (x * sx, calc.exp(-x / la) * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
    line((x * sx, -0.05), (x * sx, 0.05), stroke: ax)
    content((x * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub, t))
    circle((x * sx, calc.exp(-x / la) * sy), radius: 0.06, fill: c.blue, stroke: none)
    content((x * sx + 0.08, calc.exp(-x / la) * sy + 0.06), anchor: "south-west", lab(size: 8.5pt, fill: c.blue, v))
  }
  content((0, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[0])
  content((-42 * sx, sy + 0.08), anchor: "south", lab(size: 8.5pt, fill: c.blue)[外の磁場])
  content((-42 * sx, 0.4 * sy), lab(size: 8.5pt, fill: c.sub)[外])
  content((150 * sx, 0.8 * sy), lab(size: 9pt, fill: c.orange)[超伝導体])
  line((14 * sx, 0.18 * sy), (16 * sx, calc.exp(-16 / la) * 0.8 * sy - 0.03), stroke: (paint: c.orange, thickness: 0.5pt))
  content((3 * sx, 0.18 * sy), anchor: "north-west", lab(size: 8.5pt, fill: c.orange)[電流])
})

// ── 第5章 ─────────────────────────────────────────────
// 図5.1：左：f = α|ψ|² + (β/2)|ψ|⁴（β = 1）。青 α = 0.5（冷える前）、橙 α = −1（冷えたあと。谷は 1、深さ 0.5）
// 右：ψ の平面を真上から見たもの。谷の底は、半径1の輪
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.75
  let sy = 2.1
  let fa(x, al) = al * x * x + 0.5 * x * x * x * x
  line((-1.75 * sx, 0), (1.85 * sx, 0), stroke: ax, mark: axm)
  line((0, -0.62 * sy), (0, 0.95 * sy), stroke: ax, mark: axm)
  content((1.85 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[波の値])
  content((0.08, 0.95 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[自由エネルギー])
  line(..range(0, 81).map(i => { let x = -0.96 + 1.92 * i / 80; (x * sx, fa(x, 0.5) * sy) }), stroke: (paint: c.blue, thickness: 1.2pt, dash: "dashed"))
  line(..range(0, 81).map(i => { let x = -1.6 + 3.2 * i / 80; (x * sx, fa(x, -1.0) * sy) }), stroke: 1.3pt + c.orange)
  for sg in (-1, 1) {
    line((sg * sx, -0.5 * sy), (sg * sx, 0), stroke: (paint: c.orange, thickness: 0.5pt, dash: "dotted"))
    circle((sg * sx, -0.5 * sy), radius: 0.07, fill: c.orange, stroke: none)
  }
  content((sx, 0.08), anchor: "south", lab(size: 8pt, fill: c.orange)[1])
  content((-sx, 0.08), anchor: "south", lab(size: 8pt, fill: c.orange)[$-1$])
  content((sx, -0.5 * sy - 0.17), anchor: "north", lab(size: 8.5pt, fill: c.orange)[谷の深さ 0.5])
  content((0.06 * sx, 0.7 * sy), anchor: "west", lab(size: 8.5pt, fill: c.blue, al: left)[冷える前\ （$alpha > 0$）])
  content((1.64 * sx, 0.62 * sy), anchor: "west", lab(size: 8.5pt, fill: c.orange, al: left)[冷えたあと\ （$alpha < 0$）])
  // 右：真上から
  let X = 7.9
  let R = 0.95
  circle((X, 0.1), radius: 1.35 * R, fill: c.gray-l, stroke: none)
  circle((X, 0.1), radius: R, stroke: (paint: c.orange, thickness: 3.5pt))
  arr((X, 0.1), (X + R * calc.cos(50deg) * 0.95, 0.1 + R * calc.sin(50deg) * 0.95), color: c.ink, w: 1.1pt, s: 0.5)
  line((X, 0.1), (X + 0.6, 0.1), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line(..range(0, 21).map(i => { let a = 50deg * i / 20; (X + 0.36 * calc.cos(a), 0.1 + 0.36 * calc.sin(a)) }), stroke: (paint: c.ink, thickness: 0.6pt))
  circle((X, 0.1), radius: 0.06, fill: c.ink, stroke: none)
  line((X - 1.55, -1.15), (X - R * calc.cos(35deg), 0.1 - R * calc.sin(35deg)), stroke: (paint: c.orange, thickness: 0.5pt))
  content((X - 1.45, -1.2), anchor: "north", lab(size: 8.5pt, fill: c.orange)[谷の底は輪])
  content((X + 1.42, 0.75), anchor: "west", lab(size: 8.5pt, al: left)[矢印の長さ：\ 波の大きさ $abs(psi)$])
  content((X + 1.42, -0.4), anchor: "west", lab(size: 8.5pt, al: left)[矢印の角：\ 位相 $theta$])
  content((X, 1.5), anchor: "south", lab(size: 8.5pt, fill: c.sub)[真上から見た谷])
})

// 図5.2：上：境目での波（橙、tanh(x/(√2 ξ))）と磁場（青、e^(−x/λ)）。(a) ξ = 1、λ = 0.45（鉛の比）、(b) ξ = 0.3、λ = 1（模式図）
// 下：(a) 磁場は全部外、(b) 磁場は糸に分かれて通る（模式図）
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.15
  let sy = 1.35
  for (k, X0, xi, la, tl, sub) in (
    (0, 1.5, 1.0, 0.45, [(a)　波の戻る長さ $xi$ が長い], [境目は損：磁場は全部外]),
    (1, 8.7, 0.3, 1.0, [(b)　磁場の消える長さ $lambda$ が長い], [境目は得：磁場は糸に分かれて通る]),
  ) {
    rect((X0, 0), (X0 + 3.4 * sx, 1.1 * sy), fill: c.orange-l, stroke: none)
    line((X0 - 1.2 * sx, 0), (X0 + 3.6 * sx, 0), stroke: ax)
    line((X0, 0), (X0, 1.1 * sy), stroke: ax)
    line((X0 - 1.1 * sx, sy), (X0, sy), stroke: 1.2pt + c.blue)
    line(..range(0, 61).map(i => { let x = 3.4 * i / 60; (X0 + x * sx, calc.exp(-x / la) * sy) }), stroke: 1.2pt + c.blue)
    line(..range(0, 61).map(i => { let x = 3.4 * i / 60; (X0 + x * sx, calc.tanh(x / (calc.sqrt(2) * xi)) * sy) }), stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
    content((X0 + 1.1 * sx, 1.1 * sy + 0.42), anchor: "south", text(size: 9pt, weight: "bold", tl))
    content((X0 - 0.6 * sx, 1.1 * sy + 0.06), anchor: "south", lab(size: 8.5pt, fill: c.sub)[常伝導])
    content((X0 + 1.7 * sx, 1.1 * sy + 0.06), anchor: "south", lab(size: 8.5pt, fill: c.orange)[超伝導])
    content((X0 + 1.1 * sx, -3.5), anchor: "north", lab(size: 8.5pt, sub))
  }
  content((1.5 + 2.4 * sx, 0.8 * sy), anchor: "north", lab(size: 8.5pt, fill: c.orange)[対の波])
  content((1.5 - 0.6 * sx, 0.92 * sy), anchor: "north", lab(size: 8.5pt, fill: c.blue)[磁場])
  content((8.7 + 2.4 * sx, 0.93 * sy), anchor: "north", lab(size: 8.5pt, fill: c.orange)[対の波])
  content((8.7 - 0.6 * sx, 0.92 * sy), anchor: "north", lab(size: 8.5pt, fill: c.blue)[磁場])
  // 下：磁場の中に置いた板（横から見たところ）
  let (yt, yb) = (-1.15, -2.85)
  let (zt, zb) = (-0.6, -3.4)
  // (a) 全部外
  let xa = 1.5 + 1.1 * sx
  let w = 0.72
  rect((xa - w, yb), (xa + w, yt), fill: c.orange-l, stroke: 0.8pt + c.orange)
  for (i, x0) in (0.2, 0.55, 0.9, 1.25).enumerate() {
    let x1 = w + 0.13 + 0.19 * i
    for sg in (-1, 1) {
      let pts = range(0, 41).map(j => {
        let z = zb + (zt - zb) * j / 40
        let u = (z - (yt + yb) / 2) / 1.12
        let b = calc.exp(-calc.pow(u, 8))
        let q = if calc.abs(z - (yt + yb) / 2) < 0.88 { 1 } else { b / calc.exp(-calc.pow(0.88 / 1.12, 8)) }
        (xa + sg * (x0 + (x1 - x0) * calc.min(q, 1)), z)
      })
      line(..pts, stroke: 0.7pt + c.blue, mark: (end: "stealth", fill: c.blue, scale: 0.35))
    }
  }
  // (b) 1本の渦の断面を拡大。磁束が手前のとき電流は反時計回り。
  let xq = 7.34
  rect((xq - w, yb), (xq + w, yt), fill: c.orange-l, stroke: 0.8pt + c.orange)
  for i in range(-2, 3) {
    let x = xq + 0.3 * i
    line((x, zb + 0.24), (x, zt), stroke: 1pt + c.green, mark: (end: "stealth", fill: c.green, scale: 0.37))
  }
  let o = (9.68, -1.96)
  line((xq + 0.6, -1.77), (9.04, -1.11), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  line((xq + 0.6, -2.15), (9.04, -2.81), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  circle(o, radius: 1.04, fill: c.orange-l, stroke: 0.7pt + c.sub)
  circle(o, radius: 0.38, fill: white, stroke: 0.7pt + c.sub)
  circle(o, radius: 0.21, stroke: 1.05pt + c.green)
  circle(o, radius: 0.06, fill: c.green, stroke: none)
  for a in (10deg, 190deg) {
    arc(o, start: a, stop: a + 155deg, radius: 0.72, anchor: "origin", stroke: 1.25pt + c.orange, mark: (end: "stealth", fill: c.orange, scale: 0.46))
  }
  for (dy, t, col) in ((0.68, [電流], c.orange), (0, [手前向きの磁束], c.green), (-0.68, [中心で波は0], c.ink)) {
    content((10.96, o.at(1) + dy), anchor: "west", lab(fill: col, t))
  }
})

// ── 第6章 ─────────────────────────────────────────────
// 図6.1：格子を通した引力の3コマ（模式図。距離は実際とは違う）。灰の丸は正のイオン、青は電子1、橙は電子2
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let ion(x, y) = {
    circle((x, y), radius: 0.17, fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.8pt))
    content((x, y), text(size: 8pt, fill: c.sub)[+])
  }
  let el(x, y, col, n) = {
    circle((x, y), radius: 0.15, fill: col, stroke: none)
    content((x, y), text(size: 8pt, weight: "bold", fill: white, str(n)))
  }
  let W = 5.0
  for k in range(3) {
    let X = k * W
    // 寄りは、1コマ目では0、2・3コマ目では、左から2・3番めの4つが中心 (0.95, 0) へ寄る
    for i in range(6) {
      for sg in (-1, 1) {
        let (x, y) = (0.6 * i, 0.55 * sg)
        if k > 0 and (i == 1 or i == 2) {
          x = x + (0.9 - x) * 0.33
          y = y * 0.68
        }
        ion(X + x, y)
      }
    }
    content((X + 1.5, 1.0), anchor: "south", text(size: 9pt, weight: "bold")[#("(a)　電子が通る", "(b)　遅れて寄る", "(c)　別の電子が引かれる").at(k)])
  }
  // (a)
  line((-0.35, 0), (0.7, 0), stroke: (paint: c.blue, thickness: 0.8pt, dash: "dashed"))
  el(0.9, 0, c.blue, 1)
  arr((1.1, 0), (1.75, 0), color: c.blue, w: 1.1pt, s: 0.5)
  // (b)
  line((W - 0.35, 0), (W + 2.75, 0), stroke: (paint: c.blue, thickness: 0.8pt, dash: "dashed"))
  el(W + 2.95, 0, c.blue, 1)
  arr((W + 3.15, 0), (W + 3.7, 0), color: c.blue, w: 1.1pt, s: 0.5)
  content((W + 1.5, -0.95), anchor: "north", lab(size: 8.5pt)[正の電気の濃いところが残る])
  line((W + 0.9, -0.58), (W + 1.02, -0.84), stroke: (paint: c.sub, thickness: 0.5pt))
  // (c) 2つめは、1つめと逆向きに走ってくる（対の2つの電子は、運動量がたがいに逆向き）
  el(2 * W + 2.4, 0, c.orange, 2)
  arr((2 * W + 2.2, 0), (2 * W + 1.45, 0), color: c.orange, w: 1.1pt, s: 0.5)
  content((1.5, -0.95), anchor: "north", lab(size: 8.5pt)[イオンは、まだそのまま])
  content((2 * W + 1.5, -0.95), anchor: "north", lab(size: 8.5pt)[1つめの電子は、もう遠く])
})

// 図6.2：左：真上から見た輪。奥の道（破線）にそった位相を、矢印の向きで示す。1周で n 回転（n = 0、1、2）。
// 緑の点は、穴を通る磁束（点1つが Φ_0）。右：磁場の中で冷やしたあとに残る磁束（模式図）
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for n in range(3) {
    let X = 3.0 * n
    circle((X, 0), radius: 1.2, fill: c.orange-l, stroke: (paint: c.orange, thickness: 1.8pt))
    circle((X, 0), radius: 0.45, fill: white, stroke: (paint: c.orange, thickness: 1.8pt))
    circle((X, 0), radius: 0.83, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
    for j in range(12) {
      let p = 30deg * j
      let a = 90deg + n * p
      let (px, py) = (X + 0.83 * calc.cos(p), 0.83 * calc.sin(p))
      let (u, v) = (0.16 * calc.cos(a), 0.16 * calc.sin(a))
      arr((px - u, py - v), (px + u, py + v), color: c.ink, w: 1.0pt, s: 0.4)
    }
    let dots = ((), ((0, 0),), ((-0.17, 0), (0.17, 0))).at(n)
    for d in dots {
      circle((X + d.at(0), d.at(1)), radius: 0.12, stroke: (paint: c.green, thickness: 0.9pt), fill: white)
      circle((X + d.at(0), d.at(1)), radius: 0.04, fill: c.green, stroke: none)
    }
    content((X, -1.32), anchor: "north", lab(size: 8.5pt)[1周で #n 回転])
    content((X, -1.7), anchor: "north", lab(size: 8.5pt, fill: c.green)[#([磁束 $0$], [磁束 $Phi_0$], [磁束 $2 Phi_0$]).at(n)])
  }
  // 段
  group({
    translate((8.75, -1.2))
    let sx = 0.9
    let sy = 0.75
    line((0, 0), (3.6 * sx, 0), stroke: ax, mark: axm)
    line((0, 0), (0, 3.2 * sy), stroke: ax, mark: axm)
    line((0, 0), (3.3 * sx, 3.3 * sy * 0.88), stroke: none)
    line((0, 0), (3.0 * sx, 3.0 * sy), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
    for n in range(4) {
      let x0 = calc.max(0, n - 0.5)
      let x1 = calc.min(3.3, n + 0.5)
      line((x0 * sx, n * sy), (x1 * sx, n * sy), stroke: 1.8pt + c.green)
      if n < 3 { line((x1 * sx, n * sy), (x1 * sx, (n + 1) * sy), stroke: (paint: c.green, thickness: 0.6pt, dash: "dotted")) }
    }
    for (n, t) in ((1, [$Phi_0$]), (2, [$2 Phi_0$])) {
      line((-0.05, n * sy), (0.05, n * sy), stroke: ax)
      content((-0.1, n * sy), anchor: "east", lab(size: 8pt, fill: c.green, t))
    }
    content((1.75 * sx, -0.12), anchor: "north", lab(size: 8.5pt, fill: c.sub)[冷やしたときの外の磁場])
    content((0, 3.2 * sy + 0.06), anchor: "south", lab(size: 8.5pt, fill: c.sub)[残る磁束])
  })
})
