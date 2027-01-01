// 読み物第30巻の図（CeTZ）
// 曲線はすべて式から描く。式と、図に書いた数は checks/check_r30.py で確かめる。
// 色の意味は本編第30巻と同じ：矢印（4元ベクトル）＝橙の実線、走る人（動く慣性系）の軸や時計＝緑、不変な双曲線＝紫の破線、
// 相対論の曲線と、物体・電子＝青、ニュートン力学＝橙の破線、光＝紫（波線・実線・点線）、力＝赤。
// 橙の実線（矢印）と橙の破線（ニュートン力学）は、同じ図に入れない。
// 章のファイルからは、使う図の名前だけを import する（companion.typ の部品を上書きしないように）。

#import "@preview/cetz:0.5.3"
#import "/template/common/physics.typ": c
#import "/template/common/figs.typ": arr, curve, lab, xy-axes, fplot

#let ax = (paint: c.sub, thickness: 0.5pt)
#let axm = (end: "stealth", fill: c.sub, scale: 0.4)
#let gam(u) = 1 / calc.sqrt(1 - u * u)

// 波線（本編図6.2 と同じ形。波長 wl の波を a から b へ）
#let wavy(a, b, amp: 0.09, wl: 0.3, color: c.purple, head: true, w: 1.0pt) = {
  import cetz.draw: *
  let (x0, y0) = a
  let (x1, y1) = b
  let (dx, dy) = (x1 - x0, y1 - y0)
  let len = calc.sqrt(dx * dx + dy * dy)
  let (ux, uy) = (dx / len, dy / len)
  let (nx, ny) = (-uy, ux)
  let full = if head { len - 0.24 } else { len }
  let n = calc.max(1, calc.floor(full / wl + 0.001))
  let l = n * wl
  let pts = range(0, 24 * n + 1).map(i => {
    let s = l * i / (24 * n)
    let q = amp * calc.sin(2 * calc.pi * s / wl)
    (x0 + ux * s + nx * q, y0 + uy * s + ny * q)
  })
  line(..pts, stroke: (paint: color, thickness: w))
  if head {
    line((x0 + ux * l, y0 + uy * l), (x1, y1), stroke: (paint: color, thickness: w), mark: (end: "stealth", fill: color, scale: 0.5))
  }
}

// ── 見取り図（はじめに図0.1、おわりに図0.2）─────────────────
// route: true のとき、各章の関係を、章の番号つきの太い線で重ねる
#let map-draw(route: false) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let hh = 0.44
  let node(p, w, body, col, fc, h: hh) = {
    rect((p.at(0) - w, p.at(1) - h), (p.at(0) + w, p.at(1) + h), radius: 0.12, fill: fc, stroke: (paint: col, thickness: 1pt))
    content(p, text(size: 9.5pt, weight: "bold", fill: col, body))
  }
  let D = (0, 0)
  let U = (3.75, 0)
  let P = (7.7, 0)
  let hp = 0.72
  let br = ((12.15, 1.4), (12.15, 0), (12.15, -1.4))
  let bw = 1.3
  let by = -2.75
  let st = (paint: c.sub, thickness: 0.8pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  let (dw, uw, pw) = (0.95, 1.05, 1.5)
  if route {
    let rt = (paint: c.purple.transparentize(45%), thickness: 5pt, cap: "round")
    line((-dw, by + hh), (12.15 + bw, by + hh), stroke: rt)
    line((dw, 0), (U.at(0) - uw, 0), stroke: rt)
    line((U.at(0) + uw, 0), (P.at(0) - pw, 0), stroke: rt)
    for q in br {
      line((P.at(0) + pw, q.at(1) * 0.22), (q.at(0) - bw, q.at(1)), stroke: rt)
    }
  }
  // 下の箱から、上の箱への細い線（長さは変わらない）
  for (x, y) in ((D.at(0), -hh), (U.at(0), -hh), (P.at(0), -hp), (12.15, -1.4 - hh)) {
    line((x, by + hh + 0.04), (x, y - 0.04), stroke: (paint: c.purple, thickness: 0.7pt, dash: "dashed"))
  }
  node(D, dw, [変位 $Delta x^mu$], c.orange, c.orange-l)
  node(U, uw, [4元速度 $U^mu$], c.orange, c.orange-l)
  rect((P.at(0) - pw, -hp), (P.at(0) + pw, hp), radius: 0.12, fill: c.orange-l, stroke: (paint: c.orange, thickness: 1pt))
  content((P.at(0), 0.26), text(size: 9.5pt, weight: "bold", fill: c.orange)[4元運動量 $p^mu$])
  content((P.at(0), -0.3), lab(size: 8.5pt)[止まっていても $m c^2$])
  node(br.at(0), bw, [衝突と崩壊], c.blue, c.blue-l)
  node(br.at(1), bw, [力を受ける運動], c.blue, c.blue-l)
  node(br.at(2), bw, [光子], c.purple, c.purple-l)
  rect((-dw, by - hh), (12.15 + bw, by + hh), radius: 0.12, fill: c.purple-l, stroke: (paint: c.purple, thickness: 1pt))
  content(((12.15 + bw - dw) / 2, by), text(size: 9.5pt, weight: "bold", fill: c.purple)[どの矢印でも、だれが測っても同じ数 $A_mu B^mu$（矢印の長さ）])
  // 矢印
  line((dw + 0.06, 0), (U.at(0) - uw - 0.08, 0), stroke: st, mark: mk)
  content(((dw + U.at(0) - uw) / 2, 0.14), anchor: "south", lab(size: 8.5pt, w: 1.7cm)[物体の時計\ で割る])
  line((U.at(0) + uw + 0.06, 0), (P.at(0) - pw - 0.08, 0), stroke: st, mark: mk)
  content(((U.at(0) + uw + P.at(0) - pw) / 2, 0.14), anchor: "south", lab(size: 8.5pt, w: 1.5cm)[質量を\ かける])
  for q in br {
    line((P.at(0) + pw + 0.06, q.at(1) * 0.22), (q.at(0) - bw - 0.08, q.at(1)), stroke: st, mark: mk)
  }
  content((10.0, 0.98), anchor: "south-east", lab(size: 8.5pt)[足す])
  content((9.95, 0.1), anchor: "south", lab(size: 8.5pt)[押す])
  content((9.95, -0.92), anchor: "north-east", lab(size: 8.5pt, w: 1.45cm, al: right)[質量を\ 0にする])
  if route {
    let tag(p, n) = {
      circle(p, radius: 0.2, fill: c.purple, stroke: none)
      content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
    }
    tag((-0.55, by + hh), 1)
    tag((1.85, -0.32), 2)
    tag((P.at(0) + pw - 0.1, hp), 3)
    tag((10.85, 1.6), 4)
    tag((10.85, 0.32), 5)
    tag((10.85, -1.6), 6)
  }
})
#let figmap = map-draw(route: false)
#let figmap2 = map-draw(route: true)

// ── 第1章 ─────────────────────────────────────────────
// 図1.1：同じ棒（橙）を、2通りの向きの方眼で測る。左は (3, 4)、右は (5, 0)（方眼を 53.13° 回したもの）
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.52
  let panel(ox, e1, e2, us, vs, note) = {
    let at(u, v) = (ox + s * (u * e1.at(0) + v * e2.at(0)), s * (u * e1.at(1) + v * e2.at(1)))
    let gst = (paint: c.line, thickness: 0.5pt)
    for u in range(us.at(0), us.at(1) + 1) { line(at(u, vs.at(0)), at(u, vs.at(1)), stroke: gst) }
    for v in range(vs.at(0), vs.at(1) + 1) { line(at(us.at(0), v), at(us.at(1), v), stroke: gst) }
    line(at(us.at(0), 0), at(us.at(1) + 0.4, 0), stroke: (paint: c.sub, thickness: 0.8pt), mark: axm)
    line(at(0, vs.at(0)), at(0, vs.at(1) + 0.4), stroke: (paint: c.sub, thickness: 0.8pt), mark: axm)
    note(at)
    line((ox, 0), (ox + 3 * s, 4 * s), stroke: (paint: c.orange, thickness: 3pt, cap: "round"))
  }
  panel(0, (1, 0), (0, 1), (0, 5), (0, 5), at => {
    line(at(3, 4), at(3, 0), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dotted"))
    line(at(3, 4), at(0, 4), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dotted"))
    content(at(3, -0.25), anchor: "north", lab[横 3])
    content(at(-0.25, 4), anchor: "east", lab[縦 4])
    content(at(2.5, -1.5), anchor: "north", lab(size: 9pt)[$3^2 + 4^2 = 25$])
  })
  let (e1, e2) = ((0.6, 0.8), (-0.8, 0.6))
  panel(8.0, e1, e2, (0, 6), (-2, 2), at => {
    content(at(5, -0.35), anchor: "north-west", lab[横 5、縦 0])
    content((8.0 + 2.5 * s, -1.5 * s), anchor: "north", lab(size: 9pt)[$5^2 + 0^2 = 25$])
  })
})

// 図1.2：ランプをつけてから消すまでの、時空の矢印（本編図1.1 と同じ配置）。地面の人には (5, 3)、β = 0.6 で走る人には (4, 0)。
// 双曲線 (ct)² − x² = 16
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.74
  let st = (paint: c.sub, thickness: 0.6pt)
  line((-0.3, 0), (6.3 * s, 0), stroke: st, mark: axm)
  line((0, -0.3), (0, 6.3 * s), stroke: st, mark: axm)
  content((6.35 * s, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[場所 $x$（m）])
  content((0, 6.35 * s), anchor: "south", lab(size: 8pt, fill: c.sub)[時間 $c t$（m）])
  for k in (1, 2, 3, 4, 5) {
    line((k * s, -0.06), (k * s, 0.06), stroke: st)
    content((k * s, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[#k])
    line((-0.06, k * s), (0.06, k * s), stroke: st)
    content((-0.12, k * s), anchor: "east", lab(size: 8pt, fill: c.sub)[#k])
  }
  line((0, 0), (3.6 * s, 6.0 * s), stroke: (paint: c.green, thickness: 0.9pt))
  content((3.6 * s + 0.3, 6.0 * s + 0.08), anchor: "south", lab(size: 8pt, fill: c.green)[走る人の時間 $c t'$])
  line((0, 0), (5.0 * s, 3.0 * s), stroke: (paint: c.green, thickness: 0.9pt))
  content((5.0 * s + 0.08, 3.0 * s), anchor: "west", lab(size: 8pt, fill: c.green)[走る人の場所 $x'$])
  curve(q => (q * s, calc.sqrt(16 + q * q) * s), 0, 4.3, stroke: (paint: c.purple, thickness: 1pt, dash: "dashed"))
  content((4.3 * s + 0.1, calc.sqrt(16 + 4.3 * 4.3) * s - 0.1), anchor: "west", lab(size: 8pt, fill: c.purple)[$(c t)^2 - x^2 = 16$])
  line((3 * s, 5 * s), (0, 5 * s), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  line((3 * s, 5 * s), (3 * s, 0), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  arr((0, 0), (3 * s, 5 * s), color: c.orange, w: 1.8pt, s: 0.65)
  content((-0.12, -0.14), anchor: "north-east", lab(size: 8pt)[つけた])
  content((3 * s + 0.16, 5 * s - 0.08), anchor: "west", lab(size: 8pt)[消した])
  content((3.4 * s, 4.3 * s), anchor: "west", lab(size: 8.5pt)[地面の人には $(5, 3)$])
  content((3.4 * s, 3.65 * s), anchor: "west", lab(size: 8.5pt, fill: c.green)[走る人には $(4, 0)$])
})

// ── 第2章 ─────────────────────────────────────────────
// 図2.1：粘土の球の衝突を、2人が測る。右の棒は、質量 × 速度の和（mc を単位）
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let ball(x, y, col, fc, body, r: 0.24) = {
    circle((x, y), radius: r, fill: fc, stroke: (paint: col, thickness: 0.9pt))
    content((x, y), lab(size: 8.5pt, fill: col, body))
  }
  let clump(x, y) = {
    circle((x - 0.13, y), radius: 0.27, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.9pt))
    circle((x + 0.13, y), radius: 0.27, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.9pt))
    circle((x, y), radius: 0.22, fill: c.gray-l, stroke: none)
  }
  content((3.1, 1.25), anchor: "south", lab(size: 8.5pt, fill: c.sub)[ぶつかる前])
  content((7.35, 1.25), anchor: "south", lab(size: 8.5pt, fill: c.sub)[くっついた後])
  content((11.3, 1.25), anchor: "south", lab(size: 8.5pt, fill: c.orange)[質量 $times$ 速度の和])
  let bx = 10.2
  let bs = 2.1
  let bar(y, val, name) = {
    content((bx - 0.1, y), anchor: "east", lab(size: 8pt, fill: c.sub, name))
    line((bx, y - 0.17), (bx, y + 0.17), stroke: (paint: c.sub, thickness: 0.8pt))
    if val > 0 {
      rect((bx, y - 0.15), (bx + val * bs, y + 0.15), fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.9pt, dash: "densely-dashed"))
    }
    content((bx + val * bs + 0.1, y), anchor: "west", lab(size: 8pt)[#(if val == 0 { [0] } else if val < 1 { [$0.88 m c$] } else { [$1.2 m c$] })])
  }
  // 上：地面の人
  content((-0.1, 0.5), anchor: "west", lab(size: 8.5pt, w: 1.3cm, al: left)[地面の人])
  ball(2.0, 0.5, c.blue, c.blue-l, [A])
  arr((2.3, 0.5), (2.95, 0.5), color: c.ink, w: 1pt)
  content((2.35, 0.13), anchor: "north", lab(size: 8pt)[$0.6 c$])
  ball(4.4, 0.5, c.green, c.green-l, [B])
  arr((4.1, 0.5), (3.45, 0.5), color: c.ink, w: 1pt)
  content((4.05, 0.13), anchor: "north", lab(size: 8pt)[$0.6 c$])
  clump(7.35, 0.5)
  content((7.35, 0.13), anchor: "north", lab(size: 8pt)[止まる])
  bar(0.72, 0, [前])
  bar(0.28, 0, [後])
  line((-0.1, -0.45), (13.4, -0.45), stroke: (paint: c.line, thickness: 0.6pt))
  // 下：B と一緒に走る人
  content((-0.1, -1.1), anchor: "west", lab(size: 8.5pt, fill: c.green, w: 1.35cm, al: left)[B と一緒\ に走る人])
  ball(2.0, -1.1, c.blue, c.blue-l, [A])
  arr((2.3, -1.1), (3.25, -1.1), color: c.ink, w: 1pt)
  content((2.5, -1.47), anchor: "north", lab(size: 8pt)[$0.88 c$])
  ball(4.4, -1.1, c.green, c.green-l, [B])
  content((4.4, -1.47), anchor: "north", lab(size: 8pt)[止まっている])
  clump(7.05, -1.1)
  arr((7.5, -1.1), (8.15, -1.1), color: c.ink, w: 1pt)
  content((7.45, -1.47), anchor: "north", lab(size: 8pt)[$0.6 c$])
  bar(-0.88, 1.2 / 1.36, [前])
  bar(-1.32, 1.2, [後])
})

// 図2.2：どの時計で割るか。ランプの矢印 (5, 3) の上に、ランプと一緒に動く時計の目盛り（1 m 分ごと）
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.78
  let st = (paint: c.sub, thickness: 0.6pt)
  line((-0.3, 0), (4.0 * s, 0), stroke: st, mark: axm)
  line((0, -0.3), (0, 5.7 * s), stroke: st, mark: axm)
  content((4.05 * s, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$（m）])
  content((0, 5.75 * s), anchor: "south", lab(size: 8pt, fill: c.sub)[$c t$（m）])
  for k in (1, 2, 3) {
    line((k * s, -0.06), (k * s, 0.06), stroke: st)
    content((k * s, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[#k])
  }
  for k in (1, 2, 3, 4, 5) {
    line((-0.06, k * s), (0.06, k * s), stroke: (paint: c.ink, thickness: 1pt))
    content((-0.12, k * s), anchor: "east", lab(size: 8pt)[#k])
  }
  content((-0.55, 2.5 * s), anchor: "east", lab(size: 8.5pt, w: 1.6cm)[地面の\ 時計])
  line((0, 0), (3 * s, 5 * s), stroke: (paint: c.orange.lighten(35%), thickness: 1.2pt))
  for k in (1, 2, 3, 4) {
    let (px, py) = (0.75 * k * s, 1.25 * k * s)
    circle((px, py), radius: 0.075, fill: c.green, stroke: none)
    content((px + 0.16, py - 0.06), anchor: "west", lab(size: 8pt, fill: c.green)[#k])
  }
  arr((0, 0), (0.75 * s, 1.25 * s), color: c.orange, w: 2pt, s: 0.6)
  content((3 * s + 0.75, 4.75 * s), anchor: "west", lab(size: 8.5pt, fill: c.green)[ランプと一緒に動く時計])
  line((3 * s + 0.7, 4.75 * s), (3 * s + 0.4, 4.92 * s), stroke: (paint: c.green, thickness: 0.6pt))
  content((2.3 * s + 0.75, 1.25 * s), anchor: "west", lab(size: 8.5pt, fill: c.orange)[1目盛り分の矢印 $(1.25, 0.75)$])
  line((2.3 * s + 0.7, 1.25 * s), (0.62 * s + 0.12, 0.85 * s), stroke: (paint: c.orange, thickness: 0.6pt))
})

// 図2.3：粘土の衝突を、4元運動量の矢印の足し算で見る（mc を単位）。左は地面の人、右は B と一緒に走る人。
// 双曲線 (p⁰)² − (p¹)² = 2.5²
#let fig23 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.08
  let panel(ox, x0, x1, body, title) = {
    group({
      translate((ox, 0))
      line((x0 * s, 0), (x1 * s, 0), stroke: ax, mark: axm)
      line((0, -0.2), (0, 3.65 * s), stroke: ax, mark: axm)
      content((x1 * s + 0.05, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[空間成分])
      content((0, 3.68 * s), anchor: "south", lab(size: 8pt, fill: c.sub)[時間成分])
      body
      content(((x0 + x1) / 2 * s, -0.45), anchor: "north", title)
    })
  }
  let hyp(a, b) = curve(q => (q * s, calc.sqrt(6.25 + q * q) * s), a, b, stroke: (paint: c.purple, thickness: 1pt, dash: "dashed"))
  let sum(q) = line((0, 0), (q.at(0) * s, q.at(1) * s), stroke: (paint: c.orange, thickness: 2.4pt), mark: (end: "stealth", fill: c.orange, scale: 0.7))
  panel(0, -1.5, 1.7, {
    hyp(-1.35, 1.35)
    arr((0, 0), (0.75 * s, 1.25 * s), color: c.orange, w: 1pt)
    arr((0.75 * s, 1.25 * s), (0, 2.5 * s), color: c.orange, w: 1pt)
    sum((0, 2.5))
    content((0.5 * s + 0.08, 0.68 * s), anchor: "west", lab(size: 8.5pt, fill: c.blue)[A])
    content((0.5 * s + 0.05, 1.9 * s), anchor: "west", lab(size: 8.5pt, fill: c.green)[B])
    content((-0.14, 1.55 * s), anchor: "east", lab(size: 8.5pt)[$(2.5, 0)$])
  }, lab(size: 8.5pt)[地面の人])
  panel(6.3, -0.4, 2.7, {
    hyp(0, 2.35)
    arr((0, 0), (0, 1 * s), color: c.orange, w: 1pt)
    arr((0, 1 * s), (1.875 * s, 3.125 * s), color: c.orange, w: 1pt)
    sum((1.875, 3.125))
    content((-0.1, 0.55 * s), anchor: "east", lab(size: 8.5pt, fill: c.green)[B])
    content((0.62 * s, 1.95 * s), anchor: "south-east", lab(size: 8.5pt, fill: c.blue)[A])
    content((1.35 * s + 0.1, 1.9 * s), anchor: "west", lab(size: 8.5pt)[$(3.125, 1.875)$])
    content((2.35 * s + 0.08, calc.sqrt(6.25 + 2.35 * 2.35) * s), anchor: "west", lab(size: 8pt, fill: c.purple, w: 2cm, al: left)[質量が $2.5 m$ の\ 矢印の先])
  }, lab(size: 8.5pt, fill: c.green)[B と一緒に走る人])
})

// ── 第3章 ─────────────────────────────────────────────
// 図3.1：時間の成分（× c）の中身。速さ 0、0.3c、0.6c、0.8c の γ_u mc²。下は mc²、上は運動エネルギー。
// 橙の破線は、ニュートン力学の (1/2)mu² をのせた高さ
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sy = 1.9
  let w = 0.62
  line((-0.3, 0), (8.6, 0), stroke: ax)
  line((-0.3, 0), (-0.3, 1.85 * sy), stroke: ax, mark: axm)
  content((-0.3, 1.88 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[エネルギー])
  line((-0.3, sy), (8.15, sy), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  content((-0.4, sy), anchor: "east", lab(size: 8.5pt)[$m c^2$])
  for (k, u, name) in ((0, 0, [止まっている]), (1, 0.3, [$0.3 c$]), (2, 0.6, [$0.6 c$]), (3, 0.8, [$0.8 c$])) {
    let x = 0.95 + 2.15 * k
    rect((x - w, 0), (x + w, sy), fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.8pt))
    if u > 0 {
      rect((x - w, sy), (x + w, gam(u) * sy), fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.9pt))
      line((x - w - 0.14, (1 + u * u / 2) * sy), (x + w + 0.14, (1 + u * u / 2) * sy), stroke: (paint: c.orange, thickness: 1.3pt, dash: "densely-dashed"))
    }
    content((x, -0.12), anchor: "north", lab(size: 8.5pt, name))
    content((x, 0.5 * sy), lab(size: 8.5pt, fill: c.sub)[$m c^2$])
    if u > 0.5 { content((x, gam(u) * sy + 0.08), anchor: "south", lab(size: 8.5pt, fill: c.blue)[#(if u == 0.6 { [$1.25 m c^2$] } else { [$1.67 m c^2$] })]) }
  }
  content((8.3, 1.52 * sy), anchor: "west", lab(size: 8.5pt, fill: c.blue)[動いた分])
  content((8.3, 1.2 * sy), anchor: "west", lab(size: 8.5pt, fill: c.orange, w: 2.9cm, al: left)[ニュートン力学の\ $(1 \/ 2) m u^2$ の高さ])
})

// 図3.2・図6.1　縦の辺を固定し、斜辺と重なる場合は同じ位置に破線を重ねる。
#let mass-steps(x0, gap, s) = {
  import cetz.draw: *
  let pc = 8
  for (j, m) in (4, 2, 0).enumerate() {
    let x = x0 + gap * j
    let y = pc * s
    let w = m * s
    let energy = calc.sqrt(pc * pc + m * m)
    if m > 0 {
      line((x - w / 2, 0), (x + w / 2, 0), (x + w / 2, y), fill: c.gray-l, close: true, stroke: none)
      line((x - w / 2, 0), (x + w / 2, 0), stroke: c.ink + 1.8pt)
    }
    line((x + w / 2, 0), (x + w / 2, y), stroke: c.purple + 2pt)
    line((x - w / 2, 0), (x + w / 2, y), stroke: (paint: c.blue, thickness: 1.8pt, dash: if m == 0 { "dashed" } else { "solid" }))
    content((x, y + 0.34), lab([$E$　#calc.round(energy, digits: 1)], fill: c.blue))
    content((x + w / 2 + 0.17, y / 2), anchor: "west", lab([8], fill: c.purple))
    content((x, -0.33), lab([$m c^2 = #m$]))
    content((x, -0.92), lab(([$0.89 c$], [$0.97 c$], [光速 $c$]).at(j), fill: c.sub))
  }
}
#let fig61 = cetz.canvas(length: 1cm, { mass-steps(0, 4, 0.29) })

// 図3.2：mc²（横）、pc（縦）、E（斜辺）の直角三角形。mc² = 4 に対して pc = 0、3、8。右の3例では pc = 8 で質量だけを変える。
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.32
  let cb = (paint: c.ink, thickness: 1.8pt)
  let cp = (paint: c.purple, thickness: 1.8pt)
  let ce = (paint: c.blue, thickness: 1.8pt)
  let tri(ox, m, p, title, sub) = {
    if m > 0 and p > 0 {
      line((ox, 0), (ox + m * s, 0), (ox + m * s, p * s), close: true, fill: c.gray-l, stroke: none)
      rect((ox + m * s - 0.16, 0), (ox + m * s, 0.16), stroke: (paint: c.sub, thickness: 0.5pt))
    }
    if m > 0 { line((ox, 0), (ox + m * s, 0), stroke: cb) }
    if p > 0 { line((ox + m * s, 0), (ox + m * s, p * s), stroke: cp) }
    if m > 0 and p > 0 { line((ox, 0), (ox + m * s, p * s), stroke: ce) }
    content((ox + m * s / 2, -0.62), anchor: "north", lab(size: 8.5pt, title))
    content((ox + m * s / 2, -1.02), anchor: "north", lab(size: 8.5pt, fill: c.sub, sub))
  }
  tri(0, 4, 0, [止まっている], [速さ 0])
  line((0, 0.09), (4 * s, 0.09), stroke: ce)
  content((2 * s, 0.2), anchor: "south", lab(size: 8.5pt, fill: c.blue)[$E = m c^2$])
  tri(3.3, 4, 3, [動いている], [$0.6 c$])
  content((3.3 + 2 * s, -0.1), anchor: "north", lab(size: 8.5pt)[$m c^2 = 4$])
  content((3.3 + 4 * s + 0.1, 1.5 * s), anchor: "west", lab(size: 8.5pt, fill: c.purple)[$p c = 3$])
  content((3.3 + 2 * s - 0.12, 1.5 * s + 0.1), anchor: "south-east", lab(size: 8.5pt, fill: c.blue)[$E = 5$])
  mass-steps(7.05, 2.65, s)
})

// ── 第4章 ─────────────────────────────────────────────
// 図4.1：π の崩壊を、4元運動量の矢印の足し算で見る（c をかけて MeV の単位）。
// π (139.6, 0) = μ (109.8, 29.8) ＋ ν (29.8, −29.8)
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.0245
  let (E, p) = (109.8, 29.8)
  let panel(ox, title, body) = group({
    translate((ox, 0))
    line((-1.7, 0), (1.9, 0), stroke: ax, mark: axm)
    line((0, -0.2), (0, 3.95), stroke: ax, mark: axm)
    content((1.95, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[運動量])
    content((0, 4.0), anchor: "south", lab(size: 8pt, fill: c.sub)[エネルギー])
    body
    content((0.1, -0.4), anchor: "north", lab(size: 8.5pt, title))
  })
  panel(0, [前：$pi$ 中間子が1個], {
    line((0, 0), (0, 139.6 * s), stroke: (paint: c.orange, thickness: 2.4pt), mark: (end: "stealth", fill: c.orange, scale: 0.7))
    content((0.18, 70 * s), anchor: "west", lab(size: 8.5pt)[$(139.6, 0)$])
  })
  panel(6.6, [後：ミュー粒子とニュートリノ], {
    line((0, 0), (0, 139.6 * s), stroke: (paint: c.orange.lighten(35%), thickness: 1.2pt, dash: "dotted"))
    line((0, 0), (-1.55, 1.55), stroke: (paint: c.purple, thickness: 0.7pt, dash: "dotted"))
    arr((0, 0), (-p * s, p * s), color: c.orange, w: 1.6pt)
    arr((-p * s, p * s), (0, 139.6 * s), color: c.orange, w: 1.6pt)
    content((-1.0, 0.62), anchor: "east", lab(size: 8.5pt)[ニュートリノ $(29.8, -29.8)$])
    content((-0.62, 85 * s), anchor: "east", lab(size: 8.5pt)[ミュー粒子 $(109.8, 29.8)$])
    content((0.18, 70 * s), anchor: "west", lab(size: 8.5pt)[足すと $(139.6, 0)$])
  })
})

// 図4.2：反陽子を作る。左は止まった的に当てる、右は正面からぶつける。下の棒は、必要な運動エネルギー（mc² を単位に 6 と 2）
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let pr(x, y) = circle((x, y), radius: 0.17, fill: c.blue-l, stroke: 0.9pt + c.blue)
  let nw(x, y) = circle((x, y), radius: 0.17, fill: c.blue, stroke: 0.9pt + c.blue)
  let ox2 = 7.3
  content((2.7, 1.75), anchor: "south", lab(size: 8.5pt)[止まった的に当てる])
  content((ox2 + 2.7, 1.75), anchor: "south", lab(size: 8.5pt)[正面からぶつける])
  for (y, name) in ((1.2, [前]), (0.3, [後])) { content((0.35, y), anchor: "east", lab(size: 8.5pt, fill: c.sub, name)) }
  // 左
  pr(1.1, 1.2)
  arr((1.35, 1.2), (3.1, 1.2), color: c.ink, w: 1.1pt)
  pr(3.9, 1.2)
  pr(1.5, 0.3)
  pr(1.95, 0.3)
  nw(2.4, 0.3)
  nw(2.85, 0.3)
  arr((3.15, 0.3), (4.4, 0.3), color: c.ink, w: 1.1pt)
  content((4.5, 0.3), anchor: "west", lab(size: 8pt, fill: c.sub)[走る])
  // 右
  pr(ox2 + 1.3, 1.2)
  arr((ox2 + 1.55, 1.2), (ox2 + 2.35, 1.2), color: c.ink, w: 1.1pt)
  pr(ox2 + 4.1, 1.2)
  arr((ox2 + 3.85, 1.2), (ox2 + 3.05, 1.2), color: c.ink, w: 1.1pt)
  pr(ox2 + 2.02, 0.3)
  pr(ox2 + 2.47, 0.3)
  nw(ox2 + 2.92, 0.3)
  nw(ox2 + 3.37, 0.3)
  content((ox2 + 4.0, 0.3), anchor: "west", lab(size: 8pt, fill: c.sub)[止まる])
  // 運動エネルギーの棒（1 mc² を 0.8 cm）
  let u = 0.8
  let y = -1.0
  let bar(x0, a, b) = {
    rect((x0, y - 0.18), (x0 + a * u, y + 0.18), fill: c.blue, stroke: 0.9pt + c.blue)
    if b > 0 { rect((x0 + a * u, y - 0.18), (x0 + (a + b) * u, y + 0.18), fill: c.gray-l, stroke: 0.9pt + c.sub) }
  }
  content((0.5, y + 0.26), anchor: "south-west", lab(size: 8.5pt)[使う運動エネルギー $6 m c^2$])
  bar(0.5, 2, 4)
  content((0.5 + u, y - 0.26), anchor: "north", lab(size: 8pt, fill: c.blue)[新しい2個の分])
  content((0.5 + 4 * u, y - 0.26), anchor: "north", lab(size: 8pt, fill: c.sub)[4個を走らせる分])
  content((ox2 + 0.9, y + 0.26), anchor: "south-west", lab(size: 8.5pt)[使う運動エネルギー $2 m c^2$])
  bar(ox2 + 0.9, 2, 0)
  content((ox2 + 0.9 + u, y - 0.26), anchor: "north", lab(size: 8pt, fill: c.blue)[新しい2個の分])
})

// ── 第5章 ─────────────────────────────────────────────
// 図5.1：一定の力で押したときの、運動量（左）と速さ（右）。横軸は、押した時間 gt/c。点は 1、2、5
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.88
  group({
    let sy = 0.45
    xy-axes(x1: 5.3, y1: 5.3, sx: sx, sy: sy, xt: (1, 2, 3, 4, 5), yt: (1, 2, 3, 4, 5), xl: [], yl: [運動量 $p \/ (m c)$])
    fplot(q => q, 0, 5.3, sx: sx, sy: sy, stroke: 1.6pt + c.blue)
    for q in (1, 2, 5) { circle((q * sx, q * sy), radius: 0.075, fill: c.blue, stroke: none) }
    content((2.65 * sx, -0.6), anchor: "north", lab(size: 8pt, fill: c.sub)[押した時間 $g t \/ c$])
  })
  group({
    translate((7.6, 0))
    let sy = 2.15
    let v(q) = q / calc.sqrt(1 + q * q)
    xy-axes(x1: 5.3, y1: 1.1, sx: sx, sy: sy, xt: (1, 2, 3, 4, 5), yt: (0.5, 1), xl: [], yl: [速さ $u \/ c$])
    line((0, sy), (5.4 * sx, sy), stroke: (paint: c.sub, thickness: 0.9pt, dash: "dashed"))
    fplot(q => q, 0, 1.09, sx: sx, sy: sy, stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
    fplot(v, 0, 5.3, sx: sx, sy: sy, stroke: 1.6pt + c.blue)
    for (q, body) in ((1, [0.71]), (2, [0.89]), (5, [0.98])) {
      circle((q * sx, v(q) * sy), radius: 0.075, fill: c.blue, stroke: none)
      content((q * sx + 0.05, v(q) * sy - 0.12), anchor: "north-west", lab(size: 8pt, fill: c.blue, body))
    }
    content((5.4 * sx + 0.05, sy), anchor: "west", lab(size: 8pt, fill: c.sub)[光])
    content((1.15 * sx + 0.05, 1.1 * sy + 0.1), anchor: "south-west", lab(size: 8pt, fill: c.orange)[ニュートン力学 $u = g t$])
    content((2.65 * sx, -0.6), anchor: "north", lab(size: 8pt, fill: c.sub)[押した時間 $g t \/ c$])
  })
})

// 図5.2：加速し続ける船（青、双曲線 x = √(1 + (ct)²) − 1）と、地球からあとに出た2本の光（紫の点線）。単位は c²/g
// 0.5 で出た光は (0.25, 0.75) で追いつき、1.5 で出た光は追いつけない。灰色の破線は x = ct − 1
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.32
  let st = (paint: c.sub, thickness: 0.6pt)
  line((-0.3, 0), (2.9 * s, 0), stroke: st, mark: axm)
  line((0, -0.3), (0, 3.45 * s), stroke: st, mark: axm)
  content((2.95 * s, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[地球からの距離 $x$])
  content((0, 3.5 * s), anchor: "south", lab(size: 8pt, fill: c.sub)[地球の時計 $c t$])
  for k in (1, 2, 3) {
    if k < 3 {
      line((k * s, -0.06), (k * s, 0.06), stroke: st)
      content((k * s, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[#k])
    }
    line((-0.06, k * s), (0.06, k * s), stroke: st)
    content((-0.12, k * s), anchor: "east", lab(size: 8pt, fill: c.sub)[#k])
  }
  let ps = (paint: c.purple, thickness: 1.3pt, dash: "dotted")
  line((0, s), (2.3 * s, 3.3 * s), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  line((0, 0.5 * s), (0.25 * s, 0.75 * s), stroke: ps)
  line((0, 1.5 * s), (1.75 * s, 3.25 * s), stroke: ps, mark: (end: "stealth", fill: c.purple, scale: 0.4))
  curve(q => ((calc.sqrt(1 + q * q) - 1) * s, q * s), 0, 3.3, stroke: 1.6pt + c.blue)
  circle((0.25 * s, 0.75 * s), radius: 0.08, fill: c.purple, stroke: none)
  content((0.25 * s + 0.16, 0.72 * s), anchor: "west", lab(size: 8.5pt, fill: c.purple)[ここで光が追いつく])
  content((1.2 * s + 0.12, 1.92 * s), anchor: "west", lab(size: 8.5pt, fill: c.blue)[船])
  content((2.3 * s + 0.45, 3.3 * s + 0.08), anchor: "south", lab(size: 8.5pt, fill: c.sub)[船が近づいていく線])
  content((0.12, 2.72 * s), anchor: "west", lab(size: 8.5pt, fill: c.purple, w: 1.5cm, al: left)[追いつけ\ ない光])
})

// 図5.3：横から押す磁場の力（磁場は紙面から手前向き。電荷は正）。運動量の矢印（橙）は、向きだけが変わる。
// 半径は運動量に比例（左 p = 1、右 p = 2）
#let fig53 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let orbit(cx, cy, r, L, angs) = {
    circle((cx, cy), radius: r, stroke: (paint: c.blue, thickness: 1pt))
    for a in angs {
      let (px, py) = (cx + r * calc.cos(a), cy + r * calc.sin(a))
      // 磁場が手前向きで電荷が正なら、時計回りに回る：進む向きは (sin a, −cos a)
      arr((px, py), (px + L * calc.sin(a), py - L * calc.cos(a)), color: c.orange, w: 1.6pt, s: 0.6)
      arr((px, py), (px - 0.55 * calc.cos(a), py - 0.55 * calc.sin(a)), color: c.red, w: 1.1pt, s: 0.5)
      circle((px, py), radius: 0.09, fill: c.blue, stroke: none)
    }
  }
  // 磁場（手前向きの印）
  for x in (-1.9, -0.6, 0.7, 2.0, 3.3, 4.6, 5.9, 7.2, 8.5) {
    for y in (-1.95, -0.65, 0.65, 1.95) {
      circle((x, y), radius: 0.09, stroke: (paint: c.sub.lighten(45%), thickness: 0.5pt))
      circle((x, y), radius: 0.025, fill: c.sub.lighten(45%), stroke: none)
    }
  }
  orbit(0, 0, 0.92, 0.75, (90deg, 210deg, 330deg))
  orbit(5.2, 0, 1.84, 1.5, (90deg, 210deg, 330deg))
  content((0, -2.4), anchor: "north", lab(size: 8.5pt)[運動量 $p$])
  content((5.2, -2.4), anchor: "north", lab(size: 8.5pt)[運動量 $2 p$：半径も2倍])
  content((8.95, 1.95), anchor: "west", lab(size: 8.5pt, fill: c.orange)[運動量])
  content((8.95, 1.45), anchor: "west", lab(size: 8.5pt, fill: c.red)[力])
  content((8.95, 0.65), anchor: "west", lab(size: 8.5pt, fill: c.sub, w: 2.2cm, al: left)[丸の印は、手前を向いた磁場])
})

// ── 第6章 ─────────────────────────────────────────────
// 図6.2：光の矢印（紫）は、だれが測っても傾き1の線の上。地面の人が (1, 1) の光を、光と同じ向きに 0.6c で走る人は (0.5, 0.5)、
// 光に向かって 0.6c で走る人は (2, 2) と測る。下の波は、波長の比 2 : 1 : 0.5
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.02
  for (k, L, title, col) in ((0, 0.5, [光と同じ向きに\ $0.6 c$ で走る人], c.green), (1, 1, [地面の人], c.ink), (2, 2, [光に向かって\ $0.6 c$ で走る人], c.green)) {
    group({
      translate((k * 4.55, 0))
      line((-0.15, 0), (2.45 * s, 0), stroke: ax, mark: axm)
      line((0, -0.15), (0, 2.4 * s), stroke: ax, mark: axm)
      if k == 0 {
        content((2.45 * s, -0.08), anchor: "north-east", lab(size: 8pt, fill: c.sub)[運動量])
        content((0, 2.42 * s), anchor: "south", lab(size: 8pt, fill: c.sub)[エネルギー])
      }
      line((0, 0), (2.3 * s, 2.3 * s), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dotted"))
      arr((0, 0), (L * s, L * s), color: c.purple, w: 2pt, s: 0.65)
      content((L * s + 0.12, L * s - 0.1), anchor: "north-west", lab(size: 8.5pt, fill: c.purple)[#(if L == 0.5 { [$(0.5, 0.5)$] } else if L == 1 { [$(1, 1)$] } else { [$(2, 2)$] })])
      wavy((0, -0.8), (2.4, -0.8), wl: 0.4 / L, amp: 0.12, head: false)
      content((1.15 * s, -1.12), anchor: "north", lab(size: 8.5pt, fill: col, w: 3.6cm, title))
    })
  }
})

// 図6.3：コンプトン散乱。左：真横（90°）に曲がる場面（のびは大げさ）。電子は (17.44, −16.86) の向き（−44.0°）へはじかれる。
// 右：のび λ′ − λ = 2.43 (1 − cos θ) pm
#let fig63 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  line((-2.9, 0), (1.9, 0), stroke: (paint: c.line, thickness: 0.5pt, dash: "dashed"))
  wavy((-2.9, 0), (-0.22, 0), wl: 0.3)
  content((-1.6, 0.22), anchor: "south", lab(size: 8.5pt, fill: c.purple)[X線 $lambda$])
  wavy((0, 0.22), (0, 2.35), wl: 0.47)
  content((0.2, 1.7), anchor: "west", lab(size: 8.5pt, fill: c.purple)[長くなった $lambda'$])
  arc((0.55, 0), start: 0deg, stop: 90deg, radius: 0.55, stroke: (paint: c.sub, thickness: 0.6pt))
  content((0.5, 0.5), anchor: "south-west", lab(size: 8.5pt, fill: c.sub)[$theta$])
  let ph = -44deg
  arr((0.15 * calc.cos(ph), 0.15 * calc.sin(ph)), (1.75 * calc.cos(ph), 1.75 * calc.sin(ph)), color: c.blue, w: 1.6pt)
  circle((0, 0), radius: 0.14, fill: c.blue-l, stroke: 0.9pt + c.blue)
  content((-0.12, -0.22), anchor: "north-east", lab(size: 8.5pt, fill: c.blue)[止まっていた電子])
  content((1.32, -1.15), anchor: "west", lab(size: 8.5pt, fill: c.blue)[はじかれる])
  group({
    translate((6.3, -1.1))
    let sx = 0.021
    let sy = 0.56
    xy-axes(x1: 190, y1: 5.3, sx: sx, sy: sy, xt: (90, 180), yt: (1, 2, 3, 4, 5), xl: [], yl: [波長ののび（pm）])
    fplot(q => 2.43 * (1 - calc.cos(q * 1deg)), 0, 180, sx: sx, sy: sy, stroke: 1.6pt + c.purple)
    for (q, v, body, an, d) in ((90, 2.43, [真横で 2.43], "west", 0.15), (180, 4.86, [真後ろで 4.9], "south", 0)) {
      circle((q * sx, v * sy), radius: 0.075, fill: c.purple, stroke: none)
      content((q * sx + d, v * sy + (if d > 0 { -0.05 } else { 0.12 })), anchor: an, lab(size: 8.5pt, fill: c.purple, body))
    }
    content((95 * sx, -0.55), anchor: "north", lab(size: 8pt, fill: c.sub)[曲がる角 $theta$（度）])
  })
})
