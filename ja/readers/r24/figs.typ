// 読み物第24巻の図（CeTZ）
// 曲線はすべて式から描く。式と、図に書いた数は checks/check_r24.py で確かめる。
// 色の意味は本編第24巻と同じ：進む向き＝赤、波の山・電場・明るさ＝青、磁場の強さ＝緑、
// p 偏光と減り方の包む線＝橙（s 偏光は青の実線、p 偏光は橙の破線）。境目は縦の線、法線は横（図1.1 と図2.3 だけは、水面なので横）。
// くり返し使う数：空気の中の波長 600 nm、水（屈折率 4/3）の中で 450 nm。空気から水へ sinθ1 = 0.8、sinθ2 = 0.6。
// 章のファイルからは、使う図の名前だけを import する（companion.typ の部品を上書きしないように）。

#import "@preview/cetz:0.5.3"
#import "/template/common/physics.typ": c
#import "/template/common/figs.typ": arr, curve, lab, xy-axes, fplot

#let nw = 4 / 3                       // 水の屈折率（この巻で使う値）
#let t53 = calc.asin(0.8)             // 53.13°
#let t37 = calc.asin(0.6)             // 36.87°
#let bl(body, col, bg: white, size: 8pt) = box(fill: bg, inset: 1.2pt, lab(size: size, fill: col, body))

// ── 見取り図（はじめに図0.1、おわりに図0.2）─────────────────
#let map-draw(route: false) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let hh = 0.42
  let node(p, w, body, col, fc) = {
    rect((p.at(0) - w, p.at(1) - hh), (p.at(0) + w, p.at(1) + hh), radius: 0.12, fill: fc, stroke: (paint: col, thickness: 1pt))
    content(p, text(size: 9.5pt, weight: "bold", fill: col, body))
  }
  let L = (0, 0)
  let D = (4.6, 1.95)
  let R = (10.7, 1.95)
  let S = (4.6, -2.0)
  let W = (10.7, -2.0)
  let (bx0, bx1, by0, by1) = (3.35, 12.1, -0.95, 0.85)
  let st = (paint: c.sub, thickness: 0.8pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  if route {
    let rt = (paint: c.purple.transparentize(45%), thickness: 5pt, cap: "round")
    line((0.55, hh), (D.at(0) - 1.3, D.at(1) - 0.12), stroke: rt)            // 第1章
    line((D.at(0) + 1.3, D.at(1)), (R.at(0) - 1.3, R.at(1)), stroke: rt)     // 第2章：割合
    line((4.6, D.at(1) - hh), (4.6, by1), stroke: rt)                        // 第2章：全反射
    line((0.55, -hh), (S.at(0) - 1.3, S.at(1) + 0.12), stroke: rt)           // 第3章
    line((S.at(0) + 1.3, S.at(1)), (W.at(0) - 1.3, W.at(1)), stroke: rt)     // 第4章
    line((10.7, R.at(1) - hh), (10.7, by1), stroke: rt)                      // 第5章
  }
  // 減る場の大きな箱
  rect((bx0, by0), (bx1, by1), radius: 0.12, fill: c.orange-l, stroke: (paint: c.orange, thickness: 1pt))
  content(((bx0 + bx1) / 2, by1 - 0.3), text(size: 9.5pt, weight: "bold", fill: c.orange)[進めずに減る場])
  for (x, a, b) in ((4.85, [全反射], [境目の向こう側]), (7.75, [細い管], [断面に波が入らない]), (10.7, [金属の皮], [電流が熱になる])) {
    content((x, -0.12), text(size: 9pt, weight: "bold", a))
    content((x, -0.56), lab(size: 8pt, fill: c.sub, b))
  }
  node(L, 1.1, [光・電波], c.ink, c.gray-l)
  node(D, 1.25, [曲がる向き], c.red, c.red-l)
  node(R, 1.25, [はね返る割合], c.red, c.red-l)
  node(S, 1.25, [明暗の縞と色], c.blue, c.blue-l)
  node(W, 1.25, [広がりと虹], c.blue, c.blue-l)
  line((0.55, hh + 0.06), (D.at(0) - 1.32, D.at(1) - 0.1), stroke: st, mark: mk)
  content((1.75, 1.45), anchor: "south-east", lab(size: 8.5pt)[山の並びをそろえる])
  line((D.at(0) + 1.32, D.at(1)), (R.at(0) - 1.33, R.at(1)), stroke: st, mark: mk)
  content(((D.at(0) + R.at(0)) / 2, D.at(1) + 0.1), anchor: "south", lab(size: 8.5pt)[電場と磁場もつなぐ])
  line((4.6, D.at(1) - hh - 0.05), (4.6, by1 + 0.07), stroke: st, mark: mk)
  content((4.8, 1.2), anchor: "west", lab(size: 8.5pt)[前へ進む分が残らない])
  line((10.7, R.at(1) - hh - 0.05), (10.7, by1 + 0.07), stroke: st, mark: mk)
  content((10.5, 1.2), anchor: "east", lab(size: 8.5pt)[よくはね返す])
  line((0.55, -hh - 0.06), (S.at(0) - 1.32, S.at(1) + 0.1), stroke: st, mark: mk)
  content((1.75, -1.5), anchor: "north-east", lab(size: 8.5pt)[2つに分けて足す])
  line((S.at(0) + 1.32, S.at(1)), (W.at(0) - 1.33, W.at(1)), stroke: st, mark: mk)
  content(((S.at(0) + W.at(0)) / 2, S.at(1) - 0.1), anchor: "north", lab(size: 8.5pt)[すき間の各点から足す])
  if route {
    let tag(p, n) = {
      circle(p, radius: 0.2, fill: c.purple, stroke: none)
      content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
    }
    tag((2.35, 1.22), 1)
    tag((7.65, 1.62), 2)
    tag((4.25, 1.2), 2)
    tag((2.35, -1.25), 3)
    tag((7.65, -1.67), 4)
    tag((11.05, 1.2), 5)
    tag((8.62, -0.12), 5)
  }
})
#let figmap = map-draw(route: false)
#let figmap2 = map-draw(route: true)

// ── 第1章 ─────────────────────────────────────────────
// 図1.1：水に差した棒。棒の先 T(0, −2) から出た2本の光（水の中の角 22°・28°）が水面で曲がり、目に届く。
// まっすぐさかのぼると、2本は T' で交わる。目には、先が T' にあるように見える
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let h = 2.0
  let (a1, a2) = (22deg, 28deg)
  let (x1, x2) = (h * calc.tan(a1), h * calc.tan(a2))
  let (b1, b2) = (calc.asin(nw * calc.sin(a1)), calc.asin(nw * calc.sin(a2)))
  let ya = (x1 - x2) / (calc.tan(b2) - calc.tan(b1))
  let xa = x1 + ya * calc.tan(b1)
  rect((-3.6, -2.6), (4.2, 0), fill: c.blue-l, stroke: none)
  line((-3.6, 0), (4.2, 0), stroke: (paint: c.ink, thickness: 0.9pt))
  // 棒（本物：太い線、見える棒：破線）。水面と交わる点 (−1.7, 0)
  let s0 = (-1.7, 0)
  let up = 1.35
  let ux = (0 - s0.at(0)) / h
  line((s0.at(0) - ux * up, up), (0, -h), stroke: (paint: c.ink, thickness: 2.4pt))
  line(s0, (xa, ya), stroke: (paint: c.sub, thickness: 1.8pt, dash: "dashed"))
  // 光
  let H = 1.75
  for (x, a, b) in ((x1, a1, b1), (x2, a2, b2)) {
    arr((0, -h), (x * 0.55, -h * 0.45), color: c.red, w: 0.9pt, s: 0.4)
    line((x * 0.55, -h * 0.45), (x, 0), stroke: (paint: c.red, thickness: 0.9pt))
    arr((x, 0), (x + H * calc.tan(b), H), color: c.red, w: 0.9pt, s: 0.4)
    line((x, 0), (xa, ya), stroke: (paint: c.red, thickness: 0.5pt, dash: "dotted"))
  }
  circle((0, -h), radius: 0.07, fill: c.ink, stroke: none)
  circle((xa, ya), radius: 0.07, fill: white, stroke: (paint: c.sub, thickness: 0.9pt))
  content((-0.12, -h - 0.05), anchor: "north-east", lab(size: 8pt)[本当の先])
  line((0.02, -0.46), (xa - 0.02, ya + 0.12), stroke: (paint: c.sub, thickness: 0.5pt))
  content((-0.05, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[見える先])
  content((2.1, H + 0.06), anchor: "south", lab(size: 8pt)[目へ])
  content((4.1, 0.08), anchor: "south-east", lab(size: 8pt)[空気])
  content((4.1, -0.1), anchor: "north-east", lab(size: 8pt)[水])
})

// 図1.2：(a) 空気から水へ、sinθ1 = 0.8 で当たる光の山の面（1 cm が 1 μm）。(b) 境目のところの拡大（750 nm を 2.4 cm で描く）
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let W = 2.75
  let H = 2.05
  let (l1, l2) = (0.6, 0.45)
  let seg(a, b, cc, x0, x1, y0, y1) = {
    let pts = ()
    for X in (x0, x1) {
      let Y = (cc - a * X) / b
      if Y >= y0 - 1e-6 and Y <= y1 + 1e-6 { pts.push((X, Y)) }
    }
    for Y in (y0, y1) {
      let X = (cc - b * Y) / a
      if X >= x0 - 1e-6 and X <= x1 + 1e-6 { pts.push((X, Y)) }
    }
    let best = none
    let bd = -1
    for p in pts {
      for q in pts {
        let d = calc.pow(p.at(0) - q.at(0), 2) + calc.pow(p.at(1) - q.at(1), 2)
        if d > bd { bd = d; best = (p, q) }
      }
    }
    if bd > 1e-4 { best } else { none }
  }
  rect((0, -H), (W, H), fill: c.blue-l, stroke: none)
  for j in range(-14, 15) {
    let p = seg(0.6, 0.8, j * l1, -W, 0, -H, H)
    if p != none { line(p.at(0), p.at(1), stroke: (paint: c.blue, thickness: 0.5pt)) }
    let q = seg(0.8, 0.6, j * l2, 0, W, -H, H)
    if q != none { line(q.at(0), q.at(1), stroke: (paint: c.blue, thickness: 0.5pt)) }
  }
  line((0, -H), (0, H), stroke: (paint: c.ink, thickness: 0.9pt))
  line((-W, 0), (W, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  for j in (-2, -1, 0, 1, 2) { circle((0, j * 0.75), radius: 0.06, fill: c.blue, stroke: none) }
  let L = 2.25
  let rs = (paint: c.red, thickness: 1.2pt)
  arr((-L * 0.6, -L * 0.8), (-0.45 * L * 0.6, -0.45 * L * 0.8), color: c.red, w: 1.2pt, s: 0.5)
  line((-0.45 * L * 0.6, -0.45 * L * 0.8), (0, 0), stroke: rs)
  arr((0, 0), (-L * 0.6, L * 0.8), color: c.red, w: 1.2pt, s: 0.5)
  arr((0, 0), (L * 0.8, L * 0.6), color: c.red, w: 1.2pt, s: 0.5)
  let sa = (paint: c.ink, thickness: 0.7pt)
  arc((0, 0), start: 180deg, stop: 180deg + t53, radius: 0.62, anchor: "origin", stroke: sa)
  arc((0, 0), start: 180deg - t53, stop: 180deg, radius: 0.72, anchor: "origin", stroke: sa)
  arc((0, 0), start: 0deg, stop: t37, radius: 0.72, anchor: "origin", stroke: sa)
  content((-1.0 * calc.cos(t53 / 2), -1.0 * calc.sin(t53 / 2)), bl([$53 degree$], c.ink))
  content((-1.1 * calc.cos(t53 / 2), 1.1 * calc.sin(t53 / 2)), bl([$53 degree$], c.ink))
  content((1.12 * calc.cos(t37 / 2), 1.12 * calc.sin(t37 / 2)), bl([$37 degree$], c.ink, bg: c.blue-l))
  content((-W / 2, H + 0.08), anchor: "south", lab(size: 8pt)[空気（波長 600 nm）])
  content((W / 2 + 0.12, H + 0.08), anchor: "south", lab(size: 8pt)[水（波長 450 nm）])
  content((-L * 0.6 - 0.08, -L * 0.8), anchor: "east", bl([入る光], c.red))
  content((-L * 0.6 - 0.08, L * 0.8), anchor: "east", bl([はね返る光], c.red))
  content((L * 0.8 + 0.02, L * 0.6 + 0.08), anchor: "south", bl([進む光], c.red, bg: c.blue-l))
  content((W - 0.05, -0.05), anchor: "north-east", bl([法線], c.sub, bg: c.blue-l))
  content((0, -H - 0.15), anchor: "north", lab(size: 8.5pt)[(a)　山の面の並び])
  // (b) 拡大
  let ox = 7.2
  let k = 2.4 / 0.75
  let y0 = -1.2
  let P = (ox, y0)
  let Q = (ox, y0 + 2.4)
  let F1 = (ox - l1 * k * 0.6, y0 + 2.4 - l1 * k * 0.8)
  let F2 = (ox + l2 * k * 0.8, y0 + l2 * k * 0.6)
  rect((ox, -H), (ox + 2.35, H), fill: c.blue-l, stroke: none)
  let cs = (paint: c.blue, thickness: 1.3pt)
  // 山の面：左は向き (−0.8, 0.6)、右は向き (0.6, −0.8)
  line(P, (P.at(0) - 0.8 * 2.6, P.at(1) + 0.6 * 2.6), stroke: cs)
  line(Q, (Q.at(0) - 0.8 * 1.3, Q.at(1) + 0.6 * 1.3), stroke: cs)
  line(P, (P.at(0) + 0.6 * 1.0, P.at(1) - 0.8 * 1.0), stroke: cs)
  line(Q, (Q.at(0) + 0.6 * 2.75, Q.at(1) - 0.8 * 2.75), stroke: cs)
  line((ox, -H), (ox, H), stroke: (paint: c.ink, thickness: 0.9pt))
  // 波長（山の面と垂直に測る）
  let ms = (paint: c.red, thickness: 0.9pt)
  let mm = (start: "stealth", end: "stealth", fill: c.red, scale: 0.4)
  line(Q, F1, stroke: ms, mark: mm)
  line(P, F2, stroke: ms, mark: mm)
  // 直角の印
  let ra(F, u, v) = {
    let e = 0.16
    line((F.at(0) + e * u.at(0), F.at(1) + e * u.at(1)), (F.at(0) + e * (u.at(0) + v.at(0)), F.at(1) + e * (u.at(1) + v.at(1))), (F.at(0) + e * v.at(0), F.at(1) + e * v.at(1)), stroke: (paint: c.ink, thickness: 0.5pt))
  }
  ra(F1, (0.6, 0.8), (0.8, -0.6))
  ra(F2, (-0.8, -0.6), (-0.6, 0.8))
  circle(P, radius: 0.07, fill: c.blue, stroke: none)
  circle(Q, radius: 0.07, fill: c.blue, stroke: none)
  arc(P, start: 90deg, stop: 90deg + t53, radius: 0.5, anchor: "origin", stroke: sa)
  arc(Q, start: -90deg, stop: -90deg + t37, radius: 0.55, anchor: "origin", stroke: sa)
  content((ox - 0.33, y0 + 0.66), lab(size: 8pt)[$theta_1$])
  content((ox + 0.27, y0 + 2.4 - 0.76), lab(size: 8pt)[$theta_2$])
  content(((Q.at(0) + F1.at(0)) / 2 - 0.1, (Q.at(1) + F1.at(1)) / 2 + 0.05), anchor: "south-east", lab(size: 8pt, fill: c.red)[600 nm])
  content(((P.at(0) + F2.at(0)) / 2 - 0.08, (P.at(1) + F2.at(1)) / 2 - 0.14), anchor: "north-west", lab(size: 8pt, fill: c.red)[450 nm])
  content((ox, y0 + 1.22), box(fill: white, inset: 1.5pt, radius: 1pt, lab(size: 8pt)[750 nm]))
  content((ox - 1.2, H + 0.08), anchor: "south", lab(size: 8pt)[空気])
  content((ox + 1.2, H + 0.08), anchor: "south", lab(size: 8pt)[水])
  content((ox, -H - 0.15), anchor: "north", lab(size: 8.5pt)[(b)　となりあう2つの山を拡大])
})

// 図1.3：入射角と、水の中の角。青が sinθ2 = (3/4) sinθ1、灰の破線が「角そのものが 3/4」としたもの（誤り）
#let T13(t) = calc.asin(0.75 * calc.sin(t * 1deg)) / 1deg
#let fig13 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.075, 0.043)
  xy-axes(x1: 90, y1: 70, sx: sx, sy: sy, xt: (30, 60, 90), yt: (20, 40, 60), xl: [空気の中の角（度）], yl: [水の中の角（度）])
  fplot(t => 0.75 * t, 0, 90, sx: sx, sy: sy, n: 2, stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  fplot(T13, 0, 90, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.3pt))
  let e = T13(90)
  line((0, e * sy), (90 * sx, e * sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  line((60 * sx, 0), (60 * sx, 45 * sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  circle((60 * sx, T13(60) * sy), radius: 0.06, fill: c.blue, stroke: none)
  circle((60 * sx, 45 * sy), radius: 0.055, fill: white, stroke: (paint: c.sub, thickness: 0.8pt))
  circle((90 * sx, e * sy), radius: 0.06, fill: c.blue, stroke: none)
  content((60 * sx + 0.1, T13(60) * sy - 0.06), anchor: "north-west", lab(size: 8pt, fill: c.blue)[$40.5 degree$])
  content((60 * sx - 0.08, 45 * sy + 0.06), anchor: "south-east", lab(size: 8pt, fill: c.sub)[$45 degree$])
  content((90 * sx + 0.1, e * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$48.6 degree$（行き止まり）])
  content((82 * sx, 0.75 * 82 * sy + 0.12), anchor: "south-east", lab(size: 8pt, fill: c.sub)[角が比例するなら])
})

// ── 第2章 ─────────────────────────────────────────────
// 図2.1：ガラスの面での、つながりの計算。電場は 1 − 0.2 = 0.8、磁場の強さは 1 + 0.2 = 1.2（1 を 1.6 cm で描く）
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let u = 1.6
  let panel(ox, r, col, name, l1, l2, l3) = {
    let top = (1 + r) * u
    rect((ox, -0.12), (ox + 2.3, 2.2), fill: c.gray-l, stroke: none)
    line((ox - 3.0, 0), (ox + 2.3, 0), stroke: (paint: c.line, thickness: 0.6pt))
    line((ox, -0.12), (ox, 2.2), stroke: (paint: c.ink, thickness: 0.9pt))
    line((ox - 1.35, top), (ox + 1.55, top), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
    line((ox - 2.35, u), (ox - 1.05, u), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
    arr((ox - 2.35, 0), (ox - 2.35, u), color: col, w: 1.5pt, s: 0.55)
    arr((ox - 1.05, u), (ox - 1.05, top), color: col, w: 1.5pt, s: 0.4)
    arr((ox + 1.1, 0), (ox + 1.1, top), color: col, w: 1.5pt, s: 0.55)
    content((ox - 2.47, u / 2), anchor: "east", lab(size: 8.5pt, fill: col, l1))
    content((ox - 0.93, u + r * u / 2), anchor: "west", box(fill: white, inset: 1pt, lab(size: 8.5pt, fill: col, l2)))
    content((ox + 1.22, top / 2), anchor: "west", lab(size: 8.5pt, fill: col, l3))
    content((ox - 2.35, -0.16), anchor: "north", lab(size: 8pt)[入る])
    content((ox - 1.05, -0.16), anchor: "north", lab(size: 8pt)[はね返る])
    content((ox + 1.1, -0.16), anchor: "north", lab(size: 8pt)[進む])
    content((ox - 0.08, 2.24), anchor: "south-east", lab(size: 8pt)[空気])
    content((ox + 0.08, 2.24), anchor: "south-west", lab(size: 8pt)[ガラス])
    content((ox - 0.35, -0.62), anchor: "north", lab(size: 8.5pt, name))
  }
  panel(0, -0.2, c.blue, [(a)　電場], [$1$], [$-0.2$], [$0.8$])
  panel(7.0, 0.2, c.green, [(b)　磁場の強さ], [$1$], [$+0.2$], [$1.2$])
})

// 図2.2：(a) 空気から水へ当たる光の反射率（s：青の実線、p：橙の破線）。(b) ブルースター角（53°）で当たる光
#let Rs(t) = {
  let (a, b) = (calc.cos(t * 1deg), calc.sqrt(1 - calc.pow(calc.sin(t * 1deg) / nw, 2)))
  calc.pow((a - nw * b) / (a + nw * b), 2)
}
#let Rp(t) = {
  let (a, b) = (calc.cos(t * 1deg), calc.sqrt(1 - calc.pow(calc.sin(t * 1deg) / nw, 2)))
  calc.pow((nw * a - b) / (nw * a + b), 2)
}
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.062, 3.1)
  xy-axes(x1: 90, y1: 1, sx: sx, sy: sy, xt: (30, 60, 90), yt: (0.5, 1), xl: [入射角（度）], yl: [反射する割合])
  fplot(Rs, 0, 90, sx: sx, sy: sy, n: 180, stroke: (paint: c.blue, thickness: 1.2pt))
  fplot(Rp, 0, 90, sx: sx, sy: sy, n: 180, stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  let tb = t53 / 1deg
  line((tb * sx, 0), (tb * sx, 0.19 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  content((tb * sx, 0.2 * sy), anchor: "south", lab(size: 8pt, fill: c.orange)[p は $53 degree$ で0])
  content((81 * sx - 0.05, 0.52 * sy), anchor: "east", lab(size: 8pt, fill: c.blue)[s 偏光])
  content((87 * sx + 0.12, Rp(85) * sy - 0.35), anchor: "west", lab(size: 8pt, fill: c.orange)[p 偏光])
  content((0.12, 0.05 * sy), anchor: "south-west", lab(size: 8pt, fill: c.sub)[$2%$])
  content((45 * sx, -0.62), anchor: "north", lab(size: 8.5pt)[(a)　角と、反射する割合])
  // (b)
  let ox = 11.0
  let oy = 1.55
  let H = 1.75
  let W = 1.95
  let q(x, y) = (ox + x, oy + y)
  rect(q(0, -H), q(W, H), fill: c.blue-l, stroke: none)
  line(q(0, -H), q(0, H), stroke: (paint: c.ink, thickness: 0.9pt))
  line(q(-W, 0), q(W, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  let L = 2.0
  let rs = (paint: c.red, thickness: 1.1pt)
  arr(q(-L * 0.6, -L * 0.8), q(-0.3 * L * 0.6, -0.3 * L * 0.8), color: c.red, w: 1.1pt, s: 0.45)
  line(q(-0.3 * L * 0.6, -0.3 * L * 0.8), q(0, 0), stroke: rs)
  arr(q(0, 0), q(-L * 0.6, L * 0.8), color: c.red, w: 1.1pt, s: 0.45)
  arr(q(0, 0), q(L * 0.8, L * 0.6), color: c.red, w: 1.1pt, s: 0.45)
  // 直角の印（はね返る光と進む光）
  let e = 0.2
  line(q(-0.6 * e, 0.8 * e), q(-0.6 * e + 0.8 * e, 0.8 * e + 0.6 * e), q(0.8 * e, 0.6 * e), stroke: (paint: c.ink, thickness: 0.6pt))
  let sdot(x, y) = {
    circle(q(x, y), radius: 0.095, stroke: (paint: c.blue, thickness: 0.8pt), fill: white)
    circle(q(x, y), radius: 0.032, fill: c.blue, stroke: none)
  }
  let parr(x, y, ux, uy) = line(q(x - 0.27 * ux, y - 0.27 * uy), q(x + 0.27 * ux, y + 0.27 * uy), stroke: (paint: c.orange, thickness: 1.1pt), mark: (start: "stealth", end: "stealth", fill: c.orange, scale: 0.35))
  for d in (0.95, 1.6) { sdot(-d * 0.6, -d * 0.8) }
  parr(-1.27 * 0.6, -1.27 * 0.8, -0.8, 0.6)
  for d in (0.8, 1.25) { sdot(-d * 0.6, d * 0.8) }
  for d in (0.75, 1.35) { sdot(d * 0.8, d * 0.6) }
  parr(1.05 * 0.8, 1.05 * 0.6, -0.6, 0.8)
  content(q(-W / 2, H + 0.08), anchor: "south", lab(size: 8pt)[空気])
  content(q(W / 2, H + 0.08), anchor: "south", lab(size: 8pt)[水])
  content(q(-W + 0.55, 0.62), anchor: "east", lab(size: 8pt, fill: c.blue)[s だけ])
  content(q(-W + 0.55, -0.6), anchor: "east", lab(size: 8pt)[s と p])
  content(q(0, -H - 0.42), anchor: "north", lab(size: 8.5pt)[(b)　$53 degree$ で当たる光])
})

// 図2.3：プールの底から見上げる。水の中の角が 48.6° より小さい向きには空、大きい向きには水の中が映る
#let fig23 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let h = 1.8
  let tc = calc.asin(0.75)
  let rr = h * calc.tan(tc)
  let W = 5.6
  rect((-W, -h - 0.25), (W, 0), fill: c.blue-l, stroke: none)
  line((-W, 0), (W, 0), stroke: (paint: c.ink, thickness: 0.9pt))
  line((-W, -h - 0.25), (W, -h - 0.25), stroke: (paint: c.sub, thickness: 0.9pt))
  // 外から入る光（空気の中の角 0°, ±30°, ±60°, ±88°）
  for (t, len) in ((0deg, 1.2), (30deg, 1.3), (-30deg, 1.3), (60deg, 1.5), (-60deg, 1.5), (88deg, 1.9), (-88deg, 1.9)) {
    let t2 = calc.asin(0.75 * calc.sin(t))
    let x = h * calc.tan(t2)
    let s = (x + len * calc.sin(t), len * calc.cos(t))
    line(s, (x, 0), stroke: (paint: c.red, thickness: 0.9pt))
    arr((x, 0), (x * 0.12, -h * 0.88), color: c.red, w: 0.9pt, s: 0.4)
  }
  // 全反射して届く光（水の中の角 62°）
  let t3 = 62deg
  for sg in (-1, 1) {
    let x = sg * h * calc.tan(t3)
    let x0 = x + sg * 1.0
    line((x0, -1.0 / calc.tan(t3)), (x, 0), stroke: (paint: c.red, thickness: 0.9pt, dash: "dashed"))
    line((x, 0), (x * 0.12, -h * 0.88), stroke: (paint: c.red, thickness: 0.9pt, dash: "dashed"), mark: (end: "stealth", fill: c.red, scale: 0.4))
  }
  circle((0, -h), radius: 0.13, fill: white, stroke: (paint: c.ink, thickness: 1pt))
  circle((0, -h), radius: 0.05, fill: c.ink, stroke: none)
  content((0.26, -h), anchor: "west", lab(size: 8pt)[目])
  arc((0, -h), start: 90deg, stop: 90deg + tc, radius: 0.75, anchor: "origin", stroke: (paint: c.ink, thickness: 0.7pt))
  content((-0.42, -h + 0.98), bl([$49 degree$], c.ink, bg: c.blue-l))
  // 空が見える範囲
  line((-rr, 1.55), (rr, 1.55), stroke: (paint: c.ink, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.4))
  line((-rr, 0.3), (-rr, 1.65), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  line((rr, 0.3), (rr, 1.65), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  content((0, 1.62), anchor: "south", lab(size: 8pt)[この丸の中に、外の景色が全部入る])
  content((W - 0.05, -0.85), anchor: "north-east", lab(size: 8pt)[#align(center)[丸の外は、\ 水の中が映る]])
  content((-W + 0.1, -0.1), anchor: "north-west", lab(size: 8pt)[水])
  content((-W + 0.1, 0.35), anchor: "south-west", lab(size: 8pt)[空気])
})

// 図2.4：水から空気へ sinθ1 = 0.8 で当たり、全反射する光と、エバネッセント波。
// 縮尺：境目にそった山の間隔 562.5 nm を 1.0 cm。1/κ = 257 nm は 0.457 cm
#let ks = 0.45735   // 1/κ ÷ 562.5 nm
#let fig24 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let H = 1.95
  let W = 3.0
  rect((-W, -H), (0, H), fill: c.blue-l, stroke: none)
  for Y in (-0.4, 0.6, 1.6) {
    for i in range(24) {
      let x0 = i * 0.1
      let a = calc.exp(-(x0 + 0.05) / ks)
      line((x0, Y), (x0 + 0.1, Y), stroke: (paint: c.blue.transparentize((1 - a) * 100%), thickness: 1.6pt))
    }
  }
  arr((1.55, -0.25), (1.55, 0.5), color: c.red, w: 1pt, s: 0.4)
  content((1.68, 0.12), anchor: "west", lab(size: 8pt, fill: c.red)[境目にそって進む])
  line((0.12, 0.6), (0.12, 1.6), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((0.62, 1.1), anchor: "west", lab(size: 8pt)[山の間隔 560 nm])
  let y0 = -1.55
  line((0, y0), (W + 0.6, y0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((W + 0.66, y0), anchor: "west", lab(size: 8pt, fill: c.sub)[境目からの距離])
  curve(X => (X, y0 + 0.85 * calc.exp(-X / ks)), 0, W, n: 80, stroke: (paint: c.orange, thickness: 1.2pt))
  line((ks, y0), (ks, y0 + 0.85 / calc.e), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  content((0.12, y0 - 0.06), anchor: "north-west", lab(size: 8pt, fill: c.sub)[260 nm])
  content((0.72, y0 + 0.62), anchor: "west", lab(size: 8pt, fill: c.orange)[場の強さ])
  line((0, -H), (0, H), stroke: (paint: c.ink, thickness: 0.9pt))
  line((-W, 0), (0, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  let L = 2.1
  let (ci, si) = (0.6, 0.8)
  arr((-L * ci, -L * si), (-0.45 * L * ci, -0.45 * L * si), color: c.red, w: 1.1pt, s: 0.5)
  line((-0.45 * L * ci, -0.45 * L * si), (0, 0), stroke: (paint: c.red, thickness: 1.1pt))
  arr((0, 0), (-L * ci, L * si), color: c.red, w: 1.1pt, s: 0.5)
  arc((0, 0), start: 180deg, stop: 180deg + t53, radius: 0.62, anchor: "origin", stroke: (paint: c.ink, thickness: 0.7pt))
  content((-1.0 * calc.cos(t53 / 2), -1.0 * calc.sin(t53 / 2)), bl([$53 degree$], c.ink, bg: c.blue-l))
  content((-L * ci - 0.08, -L * si), anchor: "east", lab(size: 8pt, fill: c.red)[入る光])
  content((-L * ci - 0.08, L * si), anchor: "east", lab(size: 8pt, fill: c.red)[全部戻る])
  content((-W / 2, H + 0.08), anchor: "south", lab(size: 8pt)[水])
  content((1.5, H + 0.08), anchor: "south", lab(size: 8pt)[空気])
})

// ── 第3章 ─────────────────────────────────────────────
// 図3.1：同じ大きさの2つの波（灰の実線と破線）を、位相の差 0・π/2・π で足したもの（青）と、明るさ 4・2・0
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let A = 0.42
  let LL = 2.9
  let kk = 2 * calc.pi / 1.45
  for (i, d, name, br) in ((0, 0, [ずれ 0], 4), (1, 0.5, [4分の1波長], 2), (2, 1, [半波長], 0)) {
    let ox = i * 4.65
    let ph = d * calc.pi
    line((ox, 0), (ox + LL, 0), stroke: (paint: c.line, thickness: 0.5pt))
    curve(x => (ox + x, A * calc.cos(kk * x)), 0, LL, n: 90, stroke: (paint: c.sub, thickness: 0.8pt))
    curve(x => (ox + x, A * calc.cos(kk * x - ph)), 0, LL, n: 90, stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
    curve(x => (ox + x, A * (calc.cos(kk * x) + calc.cos(kk * x - ph))), 0, LL, n: 90, stroke: (paint: c.blue, thickness: 1.7pt))
    // 明るさの棒（1 = 0.42 cm）
    let bx = ox + LL + 0.3
    if br > 0 { rect((bx, -0.85), (bx + 0.42, -0.85 + br * 0.42), fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.9pt)) }
    line((bx - 0.08, -0.85), (bx + 0.5, -0.85), stroke: (paint: c.sub, thickness: 0.7pt))
    content((bx + 0.21, -0.85 + br * 0.42 + 0.05), anchor: "south", lab(size: 8.5pt, fill: c.blue)[$#br$])
    content((ox + LL / 2, -1.02), anchor: "north", lab(size: 8.5pt)[#name])
    content((bx + 0.21, -1.02), anchor: "north", lab(size: 8pt, fill: c.blue)[明るさ])
  }
})

// 図3.2：波の列。2つに分けた光が、少しだけずれて重なる場合と、列の長さより大きくずれて重なる場合
#let ph32 = (0.4, 3.0, 5.1, 1.7, 4.2)      // 列ごとの、でたらめな位相
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let ell = 2.7
  let x0 = 0
  let x1 = 9.2
  let kk = 2 * calc.pi / 0.45
  let names = ([A], [B], [C], [D], [E])
  let fills = (c.blue-l, c.gray-l, c.purple-l, c.orange-l, c.green-l)
  let train(y, off) = {
    for i in range(5) {
      let a = calc.max(i * ell + off - 0.9, x0)
      let b = calc.min((i + 1) * ell + off - 0.9, x1)
      if b > a + 0.02 {
        rect((a, y - 0.3), (b, y + 0.3), fill: fills.at(i), stroke: (paint: c.line, thickness: 0.5pt))
        curve(x => (x, y + 0.2 * calc.cos(kk * (x - off) + ph32.at(i))), a, b, n: 160, stroke: (paint: c.blue, thickness: 0.8pt))
        if b - a > 0.7 { content(((a + b) / 2, y), box(fill: fills.at(i), inset: 1.5pt, text(size: 8.5pt, weight: "bold", names.at(i)))) }
      }
    }
  }
  // (a) ずれが小さい
  content((-0.12, 3.45), anchor: "east", lab(size: 8pt)[近道])
  content((-0.12, 2.75), anchor: "east", lab(size: 8pt)[遠回り])
  train(3.45, 0.9)
  train(2.75, 1.2)
  content((x1 + 0.15, 3.1), anchor: "west", lab(size: 8pt, fill: c.blue, w: 2.6cm, al: left)[同じ列どうし：\ ずれ方がいつも同じ])
  content((0, 3.86), anchor: "south-west", lab(size: 8.5pt)[(a)　道のりの差が、列より短い])
  // (b) ずれが大きい
  content((-0.12, 1.2), anchor: "east", lab(size: 8pt)[近道])
  content((-0.12, 0.5), anchor: "east", lab(size: 8pt)[遠回り])
  train(1.2, 0.9 - 2.7)
  train(0.5, 0.9 + 0.55)
  content((x1 + 0.15, 0.85), anchor: "west", lab(size: 8pt, fill: c.red, w: 2.6cm, al: left)[別の列どうし：\ ずれ方がでたらめ])
  content((0, 1.61), anchor: "south-west", lab(size: 8.5pt)[(b)　道のりの差が、列より長い])
})

// 図3.3：薄い膜での2つの反射（見やすいように斜めに描いた）。反射で電場の向きが逆になる面に「逆」の印
#let fig33 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let W = 5.4
  let hA = 1.35
  let film(ox, d, n, names, flips, cap) = {
    let a = 26deg
    let b = calc.asin(calc.sin(a) / n)
    rect((ox, -d), (ox + W, 0), fill: c.blue-l, stroke: none)
    if names.at(2) != none { rect((ox, -d - 0.6), (ox + W, -d), fill: c.gray-l, stroke: none) }
    line((ox, 0), (ox + W, 0), stroke: (paint: c.ink, thickness: 0.8pt))
    line((ox, -d), (ox + W, -d), stroke: (paint: c.ink, thickness: 0.8pt))
    let xA = ox + 0.55
    let P1 = (xA + hA * calc.tan(a), 0)
    let P2 = (P1.at(0) + d * calc.tan(b), -d)
    let P3 = (P2.at(0) + d * calc.tan(b), 0)
    let rs = (paint: c.red, thickness: 1.0pt)
    arr((xA, hA), ((xA + P1.at(0)) / 2, hA / 2), color: c.red, w: 1.0pt, s: 0.45)
    line(((xA + P1.at(0)) / 2, hA / 2), P1, stroke: rs)
    arr(P1, (P1.at(0) + hA * calc.tan(a), hA), color: c.red, w: 1.0pt, s: 0.45)
    line(P1, P2, stroke: rs)
    line(P2, P3, stroke: rs)
    arr(P3, (P3.at(0) + hA * calc.tan(a), hA), color: c.red, w: 1.0pt, s: 0.45)
    for (P, f, dy) in ((P1, flips.at(0), 0.0), (P2, flips.at(1), 0.0)) {
      circle(P, radius: 0.17, fill: if f { c.ink } else { white }, stroke: (paint: c.ink, thickness: 0.8pt))
      content(P, text(size: 8pt, weight: "bold", fill: if f { white } else { c.ink }, if f [逆] else [同]))
    }
    content((P1.at(0) + hA * calc.tan(a) + 0.02, hA + 0.04), anchor: "south", lab(size: 8pt, fill: c.red)[1])
    content((P3.at(0) + hA * calc.tan(a) + 0.02, hA + 0.04), anchor: "south", lab(size: 8pt, fill: c.red)[2])
    content((ox + W - 0.05, 0.08), anchor: "south-east", lab(size: 8pt, names.at(0)))
    content((ox + W - 0.95, -d / 2), anchor: "east", lab(size: 8pt, names.at(1)))
    if names.at(2) != none { content((ox + W - 0.95, -d - 0.31), anchor: "east", lab(size: 8pt, names.at(2))) } else { content((ox + W - 0.05, -d - 0.08), anchor: "north-east", lab(size: 8pt)[空気]) }
    line((ox + W - 0.45, 0), (ox + W - 0.45, -d), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
    content((ox + W / 2, -1.68), anchor: "north", lab(size: 8.5pt, cap))
  }
  film(0, 1.05, 4 / 3, ([空気], [せっけん水の膜], none), (true, false), [(a)　シャボン玉：片方だけ逆])
  film(6.9, 0.9, 1.38, ([空気], [コーティングの膜], [ガラス]), (true, true), [(b)　レンズ：両方とも逆])
})

// ── 第4章 ─────────────────────────────────────────────
#let sinc2(u) = if calc.abs(u) < 1e-6 { 1.0 } else { calc.pow(calc.sin(calc.pi * u) / (calc.pi * u), 2) }
// 図4.1：幅 0.10 mm と 0.05 mm のすき間を通った光（600 nm）の、2 m 先の明るさ。壁の上の 12 mm を 0.62 cm で描く
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.62 / 12          // 1 mm あたりの cm（壁の上）
  let Lx = 3.6
  let H = 1.75
  for (i, a, w, name) in ((0, 0.10, 12, [すき間 0.10 mm]), (1, 0.05, 24, [すき間 0.05 mm])) {
    let ox = i * 7.0
    let g = a * 1.7          // すき間の半分の見かけ（誇張）
    line((ox, -H), (ox, -g), stroke: (paint: c.ink, thickness: 2pt))
    line((ox, g), (ox, H), stroke: (paint: c.ink, thickness: 2pt))
    for yy in (-0.6, 0, 0.6) { arr((ox - 1.05, yy), (ox - 0.2, yy), color: c.red, w: 0.9pt, s: 0.4) }
    line((ox, -g), (ox, g), (ox + Lx, w * s), (ox + Lx, -w * s), close: true, fill: c.blue-l, stroke: none)
    line((ox, g), (ox + Lx, w * s), stroke: (paint: c.blue, thickness: 0.5pt, dash: "dashed"))
    line((ox, -g), (ox + Lx, -w * s), stroke: (paint: c.blue, thickness: 0.5pt, dash: "dashed"))
    line((ox + Lx, -H), (ox + Lx, H), stroke: (paint: c.sub, thickness: 1.2pt))
    curve(y => (ox + Lx + 0.05 + 1.0 * sinc2(y / s * a / 1.2), y), -H, H, n: 220, stroke: (paint: c.blue, thickness: 1.1pt))
    line((ox + Lx - 0.12, 0), (ox + Lx - 0.12, w * s), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
    content((ox + Lx - 0.2, w * s / 2), anchor: "east", bl([#w mm], c.ink, bg: c.blue-l))
    content((ox - 0.05, H + 0.06), anchor: "south", lab(size: 8pt)[#name])
    content((ox + Lx + 0.35, H + 0.06), anchor: "south", lab(size: 8pt, fill: c.blue)[壁の明るさ])
    line((ox, -H - 0.2), (ox + Lx, -H - 0.2), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
    content((ox + Lx / 2, -H - 0.26), anchor: "north", lab(size: 8pt)[2 m])
  }
})

// 図4.2：すき間を12の点に分け、各点からの波を小さな矢印にしてつなぐ。両端の道のりの差が 0、半波長、1波長
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let N = 12
  let l = 0.3
  let chain(ox, Phi) = {
    let pts = ((0, 0),)
    for j in range(N) {
      let t = (-(j + 0.5) / N + 0.5) * Phi
      let p = pts.last()
      pts.push((p.at(0) + l * calc.cos(t), p.at(1) + l * calc.sin(t)))
    }
    pts
  }
  // 正面
  let row(ox, w, Phi, ycap, caps) = {
    let pts = chain(0, Phi)
    let e = pts.last()
    let sx = ox + w / 2 - e.at(0) / 2
    let sy = 0
    for j in range(N) {
      let (p, q) = (pts.at(j), pts.at(j + 1))
      line((sx + p.at(0), sy + p.at(1)), (sx + q.at(0), sy + q.at(1)), stroke: (paint: c.sub, thickness: 0.9pt), mark: (end: "stealth", fill: c.sub, scale: 0.28))
    }
    if Phi == 0 {
      arr((sx, -0.28), (sx + e.at(0), -0.28), color: c.blue, w: 1.8pt, s: 0.6)
    } else if e.at(0) > 0.1 {
      arr((sx, 0), (sx + e.at(0), 0), color: c.blue, w: 1.8pt, s: 0.6)
    } else {
      circle((sx, 0), radius: 0.075, fill: c.blue, stroke: none)
    }
    content((ox + w / 2, ycap), anchor: "north", caps)
  }
  let cap(a, b, d) = align(center, { lab(size: 8.5pt, a); linebreak(); lab(size: 8pt, fill: c.sub, b); linebreak(); lab(size: 8.5pt, fill: c.blue, d) })
  row(0, 3.8, 0, -0.55, cap([正面], [ずれなし], [足すと 1、明るさ 1]))
  row(5.0, 3.2, 180deg, -0.55, cap([中心から 6 mm], [両端で半波長ずれ], [足すと 0.64、明るさ 0.41]))
  row(9.6, 3.4, 360deg, -0.55, cap([中心から 12 mm], [両端で1波長ずれ], [足すと 0、明るさ 0]))
})

// 図4.3：すき間の形（左）と、遠くの明るさ（右）。1つ、2つ、8つ。間隔 d = 3a
#let gN(u, N) = {
  let s = calc.sin(calc.pi * u)
  if calc.abs(s) < 1e-7 { 1.0 } else { calc.pow(calc.sin(N * calc.pi * u) / (N * s), 2) }
}
#let fig43 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 0.17
  let sx = 2.35
  let sy = 1.05
  let xc = 9.0
  for (i, N, name) in ((0, 1, [1つ]), (1, 2, [2つ]), (2, 8, [8つ])) {
    let y0 = -i * 1.55
    // すき間（板を上から見たもの。白い切れ目がすき間）
    let x0 = 0.3
    let x1 = 4.7
    let mid = (x0 + x1) / 2
    let first = mid - (N - 1) * 3 * a / 2
    let yb = y0 + 0.45
    let edges = (x0,)
    for j in range(N) {
      let p = first + j * 3 * a
      edges.push(p - a / 2)
      edges.push(p + a / 2)
    }
    edges.push(x1)
    for j in range(N + 1) {
      rect((edges.at(2 * j), yb - 0.09), (edges.at(2 * j + 1), yb + 0.09), fill: c.ink, stroke: none)
    }
    content((x0 - 0.12, yb), anchor: "east", lab(size: 8.5pt)[#name])
    line((x1 + 0.2, yb), (x1 + 0.62, yb), stroke: (paint: c.sub, thickness: 0.8pt), mark: (end: "stealth", fill: c.sub, scale: 0.5))
    // 遠くの明るさ
    let st = (paint: c.sub, thickness: 0.5pt)
    line((xc - 1.45 * sx, y0), (xc + 1.45 * sx, y0), stroke: st)
    if N > 1 { curve(u => (xc + u * sx, y0 + sy * sinc2(u)), -1.4, 1.4, n: 200, stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed")) }
    curve(u => (xc + u * sx, y0 + sy * sinc2(u) * gN(3 * u, N)), -1.4, 1.4, n: 700, stroke: (paint: c.blue, thickness: 1.1pt))
    if i == 0 {
      content((mid, y0 + sy + 0.2), anchor: "south", lab(size: 8.5pt)[すき間の形])
      content((xc, y0 + sy + 0.2), anchor: "south", lab(size: 8.5pt)[遠くの明るさ])
    }
    if i > 0 {
      for u in (-1, 1) {
        line((xc + u * sx, y0 + 0.42), (xc + u * sx, y0 + 0.07), stroke: (paint: c.red, thickness: 0.8pt), mark: (end: "stealth", fill: c.red, scale: 0.4))
      }
      if i == 1 { content((xc + sx, y0 + 0.45), anchor: "south", lab(size: 8pt, fill: c.red)[欠ける]) }
    }
  }
  content((xc, -2 * 1.55 - 0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[正面])
  content((xc + 1.45 * sx, -2 * 1.55 - 0.12), anchor: "north-east", lab(size: 8pt, fill: c.sub)[向きのずれ])
  // 下段は垂直入射の反射格子。上の溝から下の光線に垂線を下ろす。
  let y = -7.72
  let d = 2.3
  let guide = (paint: c.sub, thickness: 0.55pt, dash: "dashed")
  for (x, nm, label) in ((0.4, 450, [青　450 nm]), (6.95, 650, [赤　650 nm])) {
    let a = calc.asin(nm / 1600)
    let point(l, h) = (x + l * calc.cos(a), y + h + l * calc.sin(a))
    let extra = d * calc.sin(a)
    let base = point(0, 0)
    let top = point(0, d)
    line((x, y - 0.18), (x, y + d + 0.18), stroke: 1pt + c.ink)
    line(base, (x + 4.0, y), stroke: guide)
    for h in (0, d) {
      arr(point(0, h), point(3.65, h), color: c.red, w: 0.95pt, s: 0.48)
      circle(point(0, h), radius: 0.065, fill: c.ink, stroke: none)
    }
    line(top, point(extra, 0), stroke: guide)
    line(base, point(extra, 0), stroke: 2.5pt + c.blue)
    circle(point(extra, 0), radius: 0.065, fill: c.blue, stroke: none)
    arc(base, start: 0deg, stop: a, radius: 1.52, anchor: "origin", stroke: 0.65pt + c.sub)
    content((x + 2.26, y + 2.26 * calc.tan(a / 2)), lab[#calc.round(a.deg())°])
    content((x - 0.11, y + d / 2), anchor: "east", lab[1.6 μm])
    content((x + 2.44, y + 1.76), lab(label))
    content((x + 1.4, y - 0.46), lab(fill: c.blue)[道のりの差　#nm nm])
  }
})

// 図4.4：円い穴を通った2つの星の像。角の差が、レイリーの条件の 2倍・1倍・0.5倍
#let J1(x) = {
  let s = 0.0
  let n = 24
  for i in range(n) {
    let t = calc.pi * (i + 0.5) / n
    s += calc.cos((t - x * calc.sin(t)) * 1rad)
  }
  s / n
}
#let airy(u) = {            // u は、最初の暗い輪を1とした角。中心で1
  let x = 3.8317 * calc.abs(u)
  if x < 1e-3 { 1.0 } else { calc.pow(2 * J1(x) / x, 2) }
}
#let fig44 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let r = 0.62               // 最初の暗い輪の半径
  let stops = range(21).map(i => { let u = i / 20 * 1.0; (c.blue.transparentize((1 - airy(u)) * 100%), u * 100%) })
  let star(p) = circle(p, radius: r, fill: gradient.radial(..stops), stroke: none)
  for (i, d, name) in ((0, 2, [2つに見える]), (1, 1, [ぎりぎり見分けられる]), (2, 0.5, [1つに見える])) {
    let ox = i * 4.5 + 1.9
    for sg in (-1, 1) { star((ox + sg * d * r / 2, 1.95)) }
    let sy = 0.8
    line((ox - 1.75, 0), (ox + 1.75, 0), stroke: (paint: c.sub, thickness: 0.5pt))
    for sg in (-1, 1) {
      curve(x => (ox + x, sy * airy(x / r - sg * d / 2)), -1.7, 1.7, n: 90, stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"))
    }
    curve(x => (ox + x, sy * (airy(x / r - d / 2) + airy(x / r + d / 2)) / calc.max(1, 2 * airy(d / 2))), -1.7, 1.7, n: 120, stroke: (paint: c.blue, thickness: 1.2pt))
    content((ox, -0.12), anchor: "north", lab(size: 8.5pt)[#name])
  }
})

// ── 第5章 ─────────────────────────────────────────────
// 図5.1：よい導体の中の電場の、ある時刻の形（青）と、包む線 e^{−z/δ}（橙）。横軸は表皮の深さの何倍か
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.35
  let sy = 1.55
  rect((0, -0.75), (6.6 * sx, sy + 0.25), fill: c.gray-l, stroke: none)
  xy-axes(x0: 0, x1: 6.6, y0: -0.3, y1: 1.1, sx: sx, sy: sy, xt: (1, 2, 3, 4, 5, 6), yt: (), xl: [$z \/ delta$], yl: [電場])
  fplot(u => calc.exp(-u), 0, 6.5, sx: sx, sy: sy, n: 120, stroke: (paint: c.orange, thickness: 1.0pt, dash: "dashed"))
  fplot(u => calc.exp(-u) * calc.cos(u * 1rad), 0, 6.5, sx: sx, sy: sy, n: 220, stroke: (paint: c.blue, thickness: 1.5pt))
  line((1 * sx, 0), (1 * sx, sy / calc.e), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  content((1.05 * sx, sy / calc.e + 0.06), anchor: "south-west", lab(size: 8pt, fill: c.orange)[深さ $delta$ で約 0.37 倍])
  line((2 * calc.pi * sx, 0.12), (2 * calc.pi * sx, 0.5), stroke: (paint: c.sub, thickness: 0.6pt), mark: (start: "stealth", fill: c.sub, scale: 0.35))
  content((2 * calc.pi * sx + 0.05, 0.53), anchor: "south-east", lab(size: 8pt)[1波長進むと、約 500分の1])
  content((-0.2, 0.62 * sy), anchor: "east", lab(size: 8pt)[外（空気）])
  content((3.9 * sx, sy + 0.02), anchor: "center", lab(size: 8pt)[金属の中])
})

// 図5.2：幅 1.5 cm の導波管（遮断振動数 10 GHz）の中の、斜めに往復する平面波。20 GHz（30°）、12.5 GHz（53°）、10.2 GHz（79°）
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let h = 1.0
  let L = 6.6
  let ox = 2.2
  for (i, r, name, ang, vg) in ((0, 2, [20 GHz], [$30 degree$], [0.87]), (1, 1.25, [12.5 GHz], [$53 degree$], [0.60]), (2, 1.02, [10.2 GHz], [$79 degree$], [0.20])) {
    let y0 = -i * 1.45
    let th = calc.asin(1 / r)
    let dz = h / calc.tan(th)
    line((ox, y0), (ox + L, y0), stroke: (paint: c.ink, thickness: 1.8pt))
    line((ox, y0 + h), (ox + L, y0 + h), stroke: (paint: c.ink, thickness: 1.8pt))
    // 電場の大きさ（断面の半波長）
    line((ox - 0.85, y0), (ox - 0.85, y0 + h), stroke: (paint: c.sub, thickness: 0.5pt))
    curve(x => (ox - 0.85 + 0.5 * calc.sin(calc.pi * x / h * 1rad), y0 + x), 0, h, n: 40, stroke: (paint: c.blue, thickness: 1.3pt))
    // 斜めに往復する波
    let x = ox + 0.1
    let up = true
    let k = 0
    while x < ox + L - 0.15 and k < 60 {
      let x2 = calc.min(x + dz, ox + L - 0.1)
      let f = (x2 - x) / dz
      let (ya, yb) = if up { (y0, y0 + h * f) } else { (y0 + h, y0 + h - h * f) }
      line((x, ya), (x2, yb), stroke: (paint: c.red, thickness: 0.9pt))
      if f > 0.99 and (dz > 0.6 or calc.rem(k, 4) == 0) {
        let (mx, my) = (x + 0.55 * dz, if up { y0 + 0.55 * h } else { y0 + 0.45 * h })
        let (px, py) = (x + 0.35 * dz, if up { y0 + 0.35 * h } else { y0 + 0.65 * h })
        arr((px, py), (mx, my), color: c.red, w: 0.9pt, s: 0.45)
      }
      x = x2
      up = not up
      k += 1
    }
    content((ox - 1.05, y0 + h / 2), anchor: "east", lab(size: 8.5pt)[#name])
    content((ox + L + 0.15, y0 + h / 2 + 0.2), anchor: "west", lab(size: 8pt)[管となす角 #ang])
    content((ox + L + 0.15, y0 + h / 2 - 0.2), anchor: "west", lab(size: 8pt)[進む速さは光の #vg 倍])
  }
  content((ox - 0.62, h + 0.1), anchor: "south", lab(size: 8pt, fill: c.blue)[電場])
  arr((ox + 0.1, h + 0.28), (ox + 1.1, h + 0.28), color: c.sub, w: 0.7pt, s: 0.4)
  content((ox + 1.18, h + 0.28), anchor: "west", lab(size: 8pt, fill: c.sub)[管の向き])
})

// 図5.3：同じ長さの中に入る波の数の直角三角形。左：水から空気へ（9 μm あたり。空気 15、境目にそって 12 と 16）、
// 右：幅 1.5 cm の管（12 cm あたり。横 4、全体 5 と 3）。縦が斜辺より長いと、三角形が作れない
#let fig53 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let tri(ox, oy, V, Hy, u, lv, lh, lf, name) = {
    let (v, r) = (V * u, Hy * u)
    let ok = Hy > V
    line((ox, oy), (ox, oy + v), stroke: (paint: c.ink, thickness: 2pt))
    content((ox - 0.1, oy + v / 2), anchor: "east", lab(size: 8.5pt)[縦 #V])
    if ok {
      let f = calc.sqrt(r * r - v * v)
      line((ox, oy + v), (ox + f, oy), stroke: (paint: c.blue, thickness: 1.5pt))
      arr((ox, oy), (ox + f + 0.02, oy), color: c.red, w: 1.6pt, s: 0.55)
      content((ox + f / 2 + 0.12, oy + v / 2 + 0.05), anchor: "south-west", lab(size: 8.5pt, fill: c.blue)[全体 #Hy])
      content((ox + f / 2, oy - 0.1), anchor: "north", lab(size: 8.5pt, fill: c.red)[前へ #lf])
    } else {
      line((ox - 0.05, oy), (ox + 1.7, oy), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
      arc((ox, oy + v), start: -90deg - 4deg, stop: -35deg, radius: r, anchor: "origin", stroke: (paint: c.blue, thickness: 0.7pt, dash: "dashed"))
      line((ox, oy + v), (ox + r * calc.cos(-62deg), oy + v + r * calc.sin(-62deg)), stroke: (paint: c.blue, thickness: 1.5pt))
      content((ox + r * 0.5 * calc.cos(-62deg) + 0.12, oy + v - r * 0.5 * calc.sin(62deg) + 0.05), anchor: "south-west", lab(size: 8.5pt, fill: c.blue)[全体 #Hy])
      content((ox + 0.9, oy - 0.1), anchor: "north", lab(size: 8.5pt, fill: c.sub)[底に届かない])
    }
    content((ox + 0.85, oy + v + 0.15), anchor: "south", lab(size: 8.5pt, name))
  }
  tri(0, 0, 12, 15, 0.14, none, none, [9], [水の中で $37 degree$])
  tri(3.7, 0, 16, 15, 0.14, none, none, none, [水の中で $53 degree$])
  tri(7.6, 0, 4, 5, 0.5, none, none, [3], [12.5 GHz])
  tri(11.2, 0, 4, 3, 0.5, none, none, none, [7.5 GHz])
  line((6.45, -0.5), (6.45, 2.75), stroke: (paint: c.line, thickness: 0.7pt))
  content((2.4, -0.85), anchor: "north", lab(size: 8.5pt)[(a)　水から空気へ出る光（9 μm あたり）])
  content((9.6, -0.85), anchor: "north", lab(size: 8.5pt)[(b)　幅 1.5 cm の管（12 cm あたり）])
})
