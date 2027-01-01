// 読み物 第1巻の図（CeTZ）
// 曲線はすべて式から描く。式と、図に書いた数は checks/check_r01.py で確かめる。
// 色の意味は本編 第1巻と同じ：位置＝青、速度＝橙、加速度＝緑。力＝赤、エネルギー＝紫。
// 章のファイルからは、使う図の名前だけを import する（companion.typ の部品を上書きしないように）。

#import "@preview/cetz:0.5.3"
#import "/template/common/physics.typ": c
#import "/template/common/figs.typ": arr, curve, lab, xy-axes, fplot

// ── 見取り図（はじめに 図0.1、おわりに 図0.2）─────────────────
// route: true のとき、この巻でたどった道を、章の番号つきの太い線で重ねる
#let map-draw(route: false) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let hw = 1.0   // 箱の半分の幅
  let hh = 0.42  // 箱の半分の高さ
  let node(p, w, body, col, fc) = {
    rect((p.at(0) - w, p.at(1) - hh), (p.at(0) + w, p.at(1) + hh), radius: 0.12, fill: fc, stroke: (paint: col, thickness: 1pt))
    content(p, text(size: 9.5pt, weight: "bold", fill: col, body))
  }
  let X = (0, 0)
  let V = (3.7, 0)
  let A = (7.4, 0)
  let F = (11.4, 0)
  let E = (5.55, -2.35)
  let st = (paint: c.sub, thickness: 0.8pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  // 道（太い線）は矢印の下に敷く
  if route {
    let rt = (paint: c.purple.transparentize(45%), thickness: 5pt, cap: "round")
    line((X.at(0) + hw, 0.2), (A.at(0) - hw, 0.2), stroke: rt)          // 第2章：微分
    line((A.at(0) - hw, -0.2), (X.at(0) + hw, -0.2), stroke: rt)        // 第3章：積分
    line((F.at(0) - 0.9, 0.0), (A.at(0) + hw, 0.0), stroke: rt)          // 第4章：運動方程式
    line((9.5, -0.12), (E.at(0) + 1.3, E.at(1) + 0.3), stroke: rt)      // 第5章：時間を消す
  }
  node(X, hw, [位置 $x$], c.blue, c.blue-l)
  node(V, hw, [速度 $v$], c.orange, c.orange-l)
  node(A, hw, [加速度 $a$], c.green, c.green-l)
  node(F, 0.9, [力 $F$], c.red, c.red-l)
  node(E, 1.3, [エネルギー], c.purple, c.purple-l)
  // 微分（上、右向き）と積分（下、左向き）
  for (p, q) in ((X, V), (V, A)) {
    line((p.at(0) + hw + 0.08, 0.2), (q.at(0) - hw - 0.08, 0.2), stroke: st, mark: mk)
    content(((p.at(0) + q.at(0)) / 2, 0.32), anchor: "south", lab(size: 8.5pt)[微分])
    line((q.at(0) - hw - 0.08, -0.2), (p.at(0) + hw + 0.08, -0.2), stroke: st, mark: mk)
    content(((p.at(0) + q.at(0)) / 2, -0.32), anchor: "north", lab(size: 8.5pt)[積分])
  }
  // 運動方程式（力 → 加速度）
  line((F.at(0) - 0.98, 0), (A.at(0) + hw + 0.08, 0), stroke: st, mark: mk)
  content(((F.at(0) - 0.9 + A.at(0) + hw) / 2, 0.12), anchor: "south", lab(size: 8.5pt)[運動方程式])
  // 時間を消す（運動方程式 → エネルギー）
  line((9.5, -0.12), (E.at(0) + 1.36, E.at(1) + 0.26), stroke: st, mark: mk)
  content((8.62, -1.05), anchor: "west", lab(size: 8.5pt)[時間を消す])
  // 章の番号
  if route {
    let tag(p, n) = {
      circle(p, radius: 0.2, fill: c.purple, stroke: none)
      content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
    }
    tag((-1.25, 0.55), 1)
    tag((3.7, 0.72), 2)
    tag((3.7, -0.78), 3)
    tag((9.5, 0.78), 4)
    tag((7.55, -1.05), 5)
  }
})
#let figmap = map-draw(route: false)
#let figmap2 = map-draw(route: true)

// ── 第1章 ─────────────────────────────────────────────
// 図1.1：まっすぐな道に、原点と正の向きを決める（目盛りは 10 m ごと）
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  line((-4.7, 0), (6.6, 0), stroke: (paint: c.sub, thickness: 0.8pt), mark: (end: "stealth", fill: c.sub, scale: 0.5))
  content((6.7, 0), anchor: "west", lab[$x$])
  for k in range(-4, 7) {
    line((k, -0.08), (k, 0.08), stroke: (paint: c.sub, thickness: 0.6pt))
  }
  for k in (-4, -2, 2, 4, 6) {
    content((k, -0.3), anchor: "north", lab(size: 8pt, fill: c.sub)[$#(k * 10)$])
  }
  circle((0, 0), radius: 0.07, fill: c.ink, stroke: none)
  content((0, -0.3), anchor: "north", lab[原点 O])
  // 車（x = 40 m）
  rect((3.6, 0.12), (4.4, 0.48), fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.9pt), radius: 2pt)
  circle((4, 0.3), radius: 0.05, fill: c.blue, stroke: none)
  content((4, 0.62), anchor: "south", lab(fill: c.blue)[車（$x = 40$~m）])
  // 人（x = −30 m）
  circle((-3, 0.3), radius: 0.13, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.8pt))
  content((-3, 0.55), anchor: "south", lab[人（$x = -30$~m）])
  // 正の向き（軸の矢印の先）
  content((6.6, 0.12), anchor: "south-east", lab[正の向き])
})

// 図1.2：時刻ごとの写真を横に並べると、x-t グラフになる
// 動き：x(t) = t²(6 − t)/4（0 ≤ t ≤ 6。t = 4 でいちばん遠く x = 8、そのあと戻る）
#let X12(t) = t * t * (6 - t) / 4
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.25, 0.26)
  // 写真（縦の帯）
  for k in range(7) {
    let X = k * sx
    rect((X - 0.24, -0.12), (X + 0.24, 8 * sy + 0.18), fill: c.gray-l, stroke: (paint: c.line, thickness: 0.6pt), radius: 1.5pt)
    line((X, 0), (X, 8 * sy), stroke: (paint: c.sub, thickness: 0.5pt))
  }
  fplot(X12, 0, 6, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.2pt))
  for k in range(7) {
    circle((k * sx, X12(k) * sy), radius: 0.08, fill: c.blue, stroke: none)
    content((k * sx, -0.25), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  // 軸
  line((-0.7, -0.12), (-0.7, 8 * sy + 0.5), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((-0.7, 8 * sy + 0.56), anchor: "south", lab(size: 8pt, fill: c.sub)[位置 $x$])
  line((-0.7, -0.75), (6 * sx + 0.7, -0.75), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((6 * sx + 0.76, -0.75), anchor: "west", lab(size: 8pt, fill: c.sub)[時刻 $t$（s）])
})

// 図1.3：東へ 500 m、西へ 200 m。変位は +300 m、道のりは 700 m（1 m を 0.018 cm で描く）
#let fig13 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.018
  line((-0.6, 0), (10.0, 0), stroke: (paint: c.sub, thickness: 0.8pt), mark: (end: "stealth", fill: c.sub, scale: 0.5))
  content((10.1, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$（m）])
  for k in range(6) {
    line((k * 100 * s, -0.08), (k * 100 * s, 0.08), stroke: (paint: c.sub, thickness: 0.6pt))
    content((k * 100 * s, -0.25), anchor: "north", lab(size: 8pt, fill: c.sub)[$#(k * 100)$])
  }
  for (x, name) in ((0, [家]), (300, [郵便局]), (500, [店])) {
    circle((x * s, 0), radius: 0.07, fill: c.ink, stroke: none)
    content((x * s, 0.14), anchor: "south", lab[#name])
  }
  // 歩いた道（道のり）
  let pst = (paint: c.ink, thickness: 0.9pt)
  line((0, 0.75), (500 * s, 0.75), stroke: pst, mark: (end: "stealth", fill: c.ink, scale: 0.5))
  content((250 * s, 0.85), anchor: "south", lab[東へ 500 m])
  line((500 * s, 0.75), (500 * s, 1.25), stroke: pst)
  line((500 * s, 1.25), (300 * s, 1.25), stroke: pst, mark: (end: "stealth", fill: c.ink, scale: 0.5))
  content((400 * s, 1.35), anchor: "south", lab[西へ 200 m])
  // 変位
  line((0, -0.85), (300 * s, -0.85), stroke: (paint: c.blue, thickness: 1.6pt), mark: (end: "stealth", fill: c.blue, scale: 0.6))
  content((150 * s, -0.95), anchor: "north", lab(fill: c.blue)[変位 $+300$~m])
})

// ── 第2章 ─────────────────────────────────────────────
// 図2.1：x = t² の点 P（t = 1）を通る直線。幅を縮めると、傾きは 3、2.5 と変わり、接線の傾き 2 に近づく
#let X21(t) = t * t
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (2.2, 0.5)
  let te = 2.3
  xy-axes(x1: 2.45, y1: 5.0, sx: sx, sy: sy, xt: (1, 2), yt: (1, 2, 3, 4), xl: [$t$（s）], yl: [$x$（m）])
  fplot(X21, 0, 2.2, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.3pt))
  content((1.95 * sx - 0.2, 4.3 * sy), anchor: "east", lab(fill: c.blue)[$x = t^2$])
  let P = (1 * sx, 1 * sy)
  for (h, m) in ((1, 3), (0.5, 2.5)) {
    let t0 = 0.62
    line((t0 * sx, (1 + m * (t0 - 1)) * sy), (te * sx, (1 + m * (te - 1)) * sy), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"))
    circle(((1 + h) * sx, X21(1 + h) * sy), radius: 0.055, fill: c.ink, stroke: none)
    content((te * sx + 0.08, (1 + m * (te - 1)) * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[幅 $#h$~s：傾き $#m$])
  }
  line((0.55 * sx, (1 + 2 * (0.55 - 1)) * sy), (te * sx, (1 + 2 * (te - 1)) * sy), stroke: (paint: c.red, thickness: 1.1pt))
  content((te * sx + 0.08, (1 + 2 * (te - 1)) * sy), anchor: "west", lab(size: 8pt, fill: c.red)[接線：傾き $2$])
  circle(P, radius: 0.07, fill: c.red, stroke: none)
  content((1 * sx + 0.08, 1 * sy - 0.1), anchor: "north-west", lab(fill: c.red)[P])
})

// 図2.2：なめらかな曲線は拡大するとまっすぐに近づき、角は拡大しても角のまま
// なめらか：x = t²（P = (1, 1)）。角：x = 2 − 1.5|t − 1| − 0.5(t − 1)²（はね返る瞬間 t = 1）
#let F22a(t) = t * t
#let F22b(t) = 2 - 1.5 * calc.abs(t - 1) - 0.5 * (t - 1) * (t - 1)
#let zoombox(o, f, t0, x0, w, b, col, mark-next: true) = {
  import cetz.draw: *
  let (ox, oy) = o
  rect((ox, oy), (ox + b, oy + b), stroke: (paint: c.sub, thickness: 0.6pt), fill: white)
  let pts = ()
  for i in range(121) {
    let t = t0 - w + 2 * w * i / 120
    let x = f(t)
    if x >= x0 - 2 * w - 1e-9 and x <= x0 + 2 * w + 1e-9 {
      pts.push((ox + (t - t0 + w) / (2 * w) * b, oy + (x - x0 + 2 * w) / (4 * w) * b))
    }
  }
  line(..pts, stroke: (paint: col, thickness: 1.2pt))
  circle((ox + b / 2, oy + b / 2), radius: 0.05, fill: c.red, stroke: none)
  if mark-next {
    let q = b / 10
    rect((ox + b / 2 - q, oy + b / 2 - q), (ox + b / 2 + q, oy + b / 2 + q), stroke: (paint: c.red, thickness: 0.5pt, dash: "densely-dashed"))
  }
}
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let b = 1.75
  let gap = 1.35
  for (row, f, x0, col, name, last) in (
    (1, F22a, 1, c.blue, [なめらかな動き], [まっすぐに近づく]),
    (0, F22b, 2, c.blue, [はね返る瞬間（角）], [角のまま]),
  ) {
    let oy = row * (b + 1.0)
    content((0, oy + b + 0.12), anchor: "south-west", text(size: 8.5pt, weight: "bold", name))
    for (j, w, z) in ((0, 1, [全体]), (1, 0.2, [5倍]), (2, 0.04, [25倍])) {
      let ox = j * (b + gap)
      zoombox((ox, oy), f, 1, x0, w, b, col, mark-next: j < 2)
      content((ox + b / 2, oy - 0.08), anchor: "north", lab(size: 8pt, fill: c.sub)[#z])
      if j < 2 {
        arr((ox + b + 0.15, oy + b / 2), (ox + b + gap - 0.15, oy + b / 2), color: c.sub, w: 0.7pt)
        content((ox + b + gap / 2, oy + b / 2 + 0.1), anchor: "south", lab(size: 8pt, fill: c.sub)[拡大])
      }
    }
    content((2 * (b + gap) + b + 0.15, oy + b / 2), anchor: "west", lab(size: 8.5pt, fill: c.red)[#last])
  }
})

// 図2.3：積の微分を長方形の面積で見る
#let fig23 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (F, G, dF, dG) = (3.0, 1.65, 1.15, 0.5)
  rect((0, 0), (F, G), fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.8pt))
  rect((F, 0), (F + dF, G), fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.8pt))
  rect((0, G), (F, G + dG), fill: c.green-l, stroke: (paint: c.green, thickness: 0.8pt))
  rect((F, G), (F + dF, G + dG), fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.8pt))
  content((F / 2, G / 2), lab(fill: c.blue)[$f g$])
  content((F + dF / 2, G / 2), lab(fill: c.orange)[$Delta f dot g$])
  content((F / 2, G + dG / 2), lab(fill: c.green)[$f dot Delta g$])
  content((F + dF + 0.15, G + dG / 2), anchor: "west", lab(size: 8pt, fill: c.sub)[$Delta f dot Delta g$（とても小さい）])
  content((F / 2, -0.12), anchor: "north", lab(fill: c.sub)[$f$])
  content((F + dF / 2, -0.12), anchor: "north", lab(fill: c.sub)[$Delta f$])
  content((-0.12, G / 2), anchor: "east", lab(fill: c.sub)[$g$])
  content((-0.12, G + dG / 2), anchor: "east", lab(fill: c.sub)[$Delta g$])
})

// 図2.4：速度と加速度の符号の4通り。灰色の点は、同じ時間ごとの位置
#let fig24 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let cw = 5.0
  let ch = 1.5
  let x0 = 2.6
  // 見出し
  content((x0 + cw / 2, 2 * ch + 0.15), anchor: "south", lab(size: 8.5pt, fill: c.green)[加速度が右向き（$a > 0$）])
  content((x0 + cw * 1.5, 2 * ch + 0.15), anchor: "south", lab(size: 8.5pt, fill: c.green)[加速度が左向き（$a < 0$）])
  content((x0 - 0.15, ch * 1.5), anchor: "east", lab(size: 8.5pt, fill: c.orange)[右へ動く（$v > 0$）])
  content((x0 - 0.15, ch * 0.5), anchor: "east", lab(size: 8.5pt, fill: c.orange)[左へ動く（$v < 0$）])
  for i in range(3) {
    line((x0, i * ch), (x0 + 2 * cw, i * ch), stroke: (paint: c.line, thickness: 0.5pt))
    line((x0 + i * cw, 0), (x0 + i * cw, 2 * ch), stroke: (paint: c.line, thickness: 0.5pt))
  }
  for (row, sv) in ((1, 1), (0, -1)) {
    for (col, sa) in ((0, 1), (1, -1)) {
      let ox = x0 + col * cw
      let oy = row * ch
      let cy = oy + ch * 0.45
      let same = sv * sa > 0
      // 同じ時間ごとの位置（速くなるなら間が広がり、遅くなるならせままる）
      let gaps = if same { (0.3, 0.5, 0.72) } else { (0.72, 0.5, 0.3) }
      let px = if sv > 0 { ox + 0.25 } else { ox + 2.85 }
      let pts = (px,)
      for g in gaps { px = px + sv * g; pts.push(px) }
      for p in pts.slice(0, 3) { circle((p, cy), radius: 0.065, fill: c.sub.lighten(45%), stroke: none) }
      let pb = pts.last()
      circle((pb, cy), radius: 0.12, fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.8pt))
      // 速度（橙）と加速度（緑）
      arr((pb + sv * 0.18, cy + 0.36), (pb + sv * 0.95, cy + 0.36), color: c.orange, w: 1pt)
      content((pb + sv * 1.02, cy + 0.36), anchor: if sv > 0 { "west" } else { "east" }, lab(size: 8pt, fill: c.orange)[$v$])
      arr((pb + sa * 0.18, cy - 0.33), (pb + sa * 0.75, cy - 0.33), color: c.green, w: 1pt)
      content((pb + sa * 0.82, cy - 0.33), anchor: if sa > 0 { "west" } else { "east" }, lab(size: 8pt, fill: c.green)[$a$])
      content((ox + cw - 0.2, oy + ch / 2), anchor: "east", text(size: 9pt, weight: "bold", fill: if same { c.blue } else { c.red }, if same [速くなる] else [遅くなる]))
    }
  }
})

// ── 第3章 ─────────────────────────────────────────────
// 図3.1：第2章の車（x = t²）の速度 v = 2t の下に、1 s から 3 s まで、区間のはじめの高さの長方形を4本と16本
#let V31(t) = 2 * t
#let rects31(n, w, ox) = {
  import cetz.draw: *
  let (sx, sy) = (1.4, 0.36)
  group({
    translate((ox, 0))
    let dt = 2 / n
    for k in range(n) {
      let t0 = 1 + k * dt
      rect((t0 * sx, 0), ((t0 + dt) * sx, V31(t0) * sy), fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.6pt))
    }
    xy-axes(x1: 3.45, y1: 6.9, sx: sx, sy: sy, xt: (1, 2, 3), yt: (2, 4, 6), xl: [$t$（s）], yl: [$v$（m/s）])
    fplot(V31, 0, 3.2, sx: sx, sy: sy, stroke: (paint: c.orange, thickness: 1.3pt))
    content((0.3 * sx, 5.2 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[#(n)本（幅 #w s）])
  })
}
#let fig31 = cetz.canvas(length: 1cm, {
  rects31(4, 0.5, 0)
  rects31(16, 0.125, 6.6)
})

// 図3.2：打ち消し合う階段。同じ車の位置 x = t² を、1 s から 3 s まで 0.5 s ごとに区切る（出発点の位置は 1 m で、0ではない）
#let X32(t) = t * t
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (2.3, 0.4)
  xy-axes(x1: 3.3, y1: 10, sx: sx, sy: sy, xt: (1, 2, 3), yt: (1, 4, 9), xl: [$t$（s）], yl: [$x$（m）])
  fplot(X32, 0, 3.1, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.2pt))
  for k in range(4) {
    let (t0, t1) = (1 + k / 2, 1.5 + k / 2)
    line((t0 * sx, X32(t0) * sy), (t1 * sx, X32(t0) * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
    line((t1 * sx, X32(t0) * sy), (t1 * sx, X32(t1) * sy), stroke: (paint: c.orange, thickness: 2pt))
  }
  for k in range(5) {
    let t0 = 1 + k / 2
    circle((t0 * sx, X32(t0) * sy), radius: 0.06, fill: c.blue, stroke: none)
  }
  content((2.5 * sx + 0.1, (X32(2) + X32(2.5)) / 2 * sy - 0.1), anchor: "west", lab(size: 8pt, fill: c.orange)[1段の高さ])
  // 全体の差
  let bx = 3 * sx + 0.75
  line((bx, X32(1) * sy), (bx, X32(3) * sy), stroke: (paint: c.red, thickness: 0.8pt), mark: (start: "stealth", end: "stealth", fill: c.red, scale: 0.45))
  line((1 * sx, X32(1) * sy), (bx + 0.1, X32(1) * sy), stroke: (paint: c.red, thickness: 0.4pt, dash: "dotted"))
  line((3 * sx, X32(3) * sy), (bx + 0.1, X32(3) * sy), stroke: (paint: c.red, thickness: 0.4pt, dash: "dotted"))
  content((bx + 0.12, (X32(1) + X32(3)) * sy / 2), anchor: "west", lab(fill: c.red)[$9 - 1 = 8$~m])
})

// 図3.3：同じ速度の記録 v = 2 − t/2 から描ける x-t グラフ（出発点が 0、2、4 m）
#let X33(t) = 2 * t - t * t / 4
#let fig33 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.35, 0.36)
  xy-axes(x1: 4.5, y1: 8.8, sx: sx, sy: sy, xt: (1, 2, 3, 4), yt: (2, 4, 6, 8), xl: [$t$（s）], yl: [$x$（m）])
  for (x0, d) in ((0, none), (2, "dashed"), (4, "dotted")) {
    let stv = if d == none { (paint: c.blue, thickness: 1.3pt) } else { (paint: c.blue, thickness: 1.3pt, dash: d) }
    fplot(t => x0 + X33(t), 0, 4, sx: sx, sy: sy, stroke: stv)
    circle((0, x0 * sy), radius: 0.06, fill: c.blue, stroke: none)
    content((4 * sx + 0.12, (x0 + X33(4)) * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[出発点 $#x0$~m])
  }
})

// 図3.4：時刻 s₁ と s₂ に、同じだけ速度を増やすひと押し（Δv）。帯の面積が、時刻 t の位置に足される分
#let fig34 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.55, 0.95)
  let (s1, s2, tt) = (1, 3, 5)
  rect((s1 * sx, 0), (tt * sx, 1 * sy), fill: c.orange-l, stroke: none)
  rect((s2 * sx, 1 * sy), (tt * sx, 2 * sy), fill: c.gray-l, stroke: none)
  xy-axes(x1: 5.6, y1: 2.6, sx: sx, sy: sy, xt: (), yt: (), xl: [時刻], yl: [$v$])
  // 速度（階段の形）
  line((0, 0), (s1 * sx, 0), (s1 * sx, 1 * sy), (s2 * sx, 1 * sy), (s2 * sx, 2 * sy), (tt * sx, 2 * sy), stroke: (paint: c.orange, thickness: 1.4pt))
  line((tt * sx, 0), (tt * sx, 2 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  content(((s1 + tt) / 2 * sx, 0.5 * sy), lab(size: 8.5pt)[1回目のひと押しの分])
  content(((s2 + tt) / 2 * sx, 1.5 * sy), lab(size: 8.5pt)[2回目の分])
  for (p, y, name) in ((s1, -0.68, $t - s_1$), (s2, -1.12, $t - s_2$)) {
    line((p * sx, y), (tt * sx, y), stroke: (paint: c.ink, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.4))
    content((p * sx - 0.1, y), anchor: "east", lab(size: 8pt)[残りの時間 #name])
  }
  content((s1 * sx - 0.08, 0.5 * sy), anchor: "east", lab(size: 8pt, fill: c.orange)[$Delta v$])
  content((s2 * sx - 0.08, 1.5 * sy), anchor: "east", lab(size: 8pt, fill: c.orange)[$Delta v$])
  for (p, name) in ((s1, $s_1$), (s2, $s_2$), (tt, $t$)) {
    line((p * sx, -0.06), (p * sx, 0.06), stroke: (paint: c.sub, thickness: 0.5pt))
    content((p * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[#name])
  }
})

// ── 第4章 ─────────────────────────────────────────────
// 図4.1：投げ上げたボール。速度（橙）は変わるが、力（赤）はいつも下向きで同じ
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  line((-1.3, 0), (8.9, 0), stroke: (paint: c.sub, thickness: 1pt))
  for (X, y, vdir, name) in ((0, 1.5, 1, [上っているとき]), (3.8, 2.35, 0, [いちばん高いところ]), (7.6, 1.5, -1, [下りているとき])) {
    line((X, 0.05), (X, 2.75), stroke: (paint: c.line, thickness: 0.5pt, dash: "dotted"))
    circle((X, y), radius: 0.18, fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.9pt))
    if vdir != 0 {
      arr((X - 0.42, y), (X - 0.42, y + vdir * 0.85), color: c.orange, w: 1.2pt)
      content((X - 0.55, y + vdir * 0.5), anchor: "east", lab(size: 8pt, fill: c.orange)[速度])
    } else {
      content((X - 0.32, y + 0.05), anchor: "east", lab(size: 8pt, fill: c.orange)[速度 0])
    }
    arr((X + 0.42, y), (X + 0.42, y - 0.75), color: c.red, w: 1.2pt)
    content((X + 0.55, y - 0.4), anchor: "west", lab(size: 8pt, fill: c.red)[力])
    content((X, -0.15), anchor: "north", lab(size: 8.5pt)[#name])
  }
})

// 図4.2：氷の上で押し合う2人。2つの力は、別々の人にはたらく
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  line((-0.6, 0), (6.6, 0), stroke: (paint: c.sub, thickness: 1pt))
  let person(x, s, col) = {
    // s = 1 なら右を向き、−1 なら左を向く
    circle((x, 1.78), radius: 0.22, fill: white, stroke: (paint: col, thickness: 1pt))
    line((x, 1.55), (x, 0.75), stroke: (paint: col, thickness: 1.1pt))
    line((x, 0.75), (x - 0.28, 0.02), stroke: (paint: col, thickness: 1.1pt))
    line((x, 0.75), (x + 0.28, 0.02), stroke: (paint: col, thickness: 1.1pt))
    line((x, 1.35), (x + s * 0.95, 1.3), stroke: (paint: col, thickness: 1.1pt))
  }
  person(2.05, 1, c.blue)
  person(3.95, -1, c.green)
  content((2.05, 2.08), anchor: "south", lab(fill: c.blue)[A])
  content((3.95, 2.08), anchor: "south", lab(fill: c.green)[B])
  // 力
  arr((2.98, 1.0), (1.6, 1.0), color: c.red, w: 1.3pt)
  arr((3.02, 1.0), (4.4, 1.0), color: c.red, w: 1.3pt)
  content((1.5, 1.0), anchor: "east", lab(size: 8pt, fill: c.red)[B が A を押す力])
  content((4.5, 1.0), anchor: "west", lab(size: 8pt, fill: c.red)[A が B を押す力])
})

// 図4.4：面積が同じ2つの押し方（質量 0.5 kg のボール）
// 強く短く：0.01 s のあいだに 0 → 1000 N → 0（三角形）。弱く長く：250 N を 0.02 s（長方形）。どちらも面積 5 N·s
#let F43a(t) = if t <= 0.005 { 1000 * t / 0.005 } else if t <= 0.01 { 1000 * (0.01 - t) / 0.005 } else { 0 }
#let V43a(t) = if t <= 0.005 { 200000 * t * t } else if t <= 0.01 { 10 - 200000 * (0.01 - t) * (0.01 - t) } else { 10 }
#let V43b(t) = if t <= 0.02 { 500 * t } else { 10 }
#let fig44 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 190  // 1 s を 190 cm（0.01 s が 1.9 cm）
  group({
    let sy = 0.0018
    line((0, 0), (0.005 * sx, 1000 * sy), (0.01 * sx, 0), close: true, fill: c.red-l, stroke: (paint: c.red, thickness: 1.2pt))
    rect((0, 0), (0.02 * sx, 250 * sy), fill: none, stroke: (paint: c.red, thickness: 1.2pt, dash: "dashed"))
    xy-axes(x1: 0.026, y1: 1150, sx: sx, sy: sy, xt: (0.01, 0.02), yt: (250, 1000), xl: [$t$（s）], yl: [$F$（N）])
    content((0.0065 * sx, 800 * sy), anchor: "west", lab(size: 8pt, fill: c.red)[強く短く])
    content((0.0205 * sx, 330 * sy), anchor: "south", lab(size: 8pt, fill: c.red)[弱く長く])
  })
  group({
    translate((7.0, 0))
    let sy = 0.17
    xy-axes(x1: 0.026, y1: 11.5, sx: sx, sy: sy, xt: (0.01, 0.02), yt: (10,), xl: [$t$（s）], yl: [$v$（m/s）])
    fplot(V43a, 0, 0.025, sx: sx, sy: sy, stroke: (paint: c.orange, thickness: 1.3pt))
    fplot(V43b, 0, 0.025, sx: sx, sy: sy, stroke: (paint: c.orange, thickness: 1.3pt, dash: "dashed"))
    content((0.0102 * sx, 10.75 * sy), anchor: "south-west", lab(size: 8pt, fill: c.orange)[強く短く])
    content((0.0135 * sx, 5.0 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[弱く長く])
  })
})

// ── 第5章 ─────────────────────────────────────────────
// 図5.1：位置で変わる力 F = 2.5 − 0.9x + 0.08x² の仕事は、F-x グラフの面積
#let F51(x) = 2.5 - 0.9 * x + 0.08 * x * x
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.6, 1.0)
  let (x1, x2) = (0.5, 3.5)
  let pts = range(61).map(i => { let x = x1 + (x2 - x1) * i / 60; (x * sx, F51(x) * sy) })
  line((x1 * sx, 0), ..pts, (x2 * sx, 0), close: true, fill: c.purple-l, stroke: none)
  // 細い帯（F dx）
  let xs = 2.2
  let dx = 0.12
  rect((xs * sx, 0), ((xs + dx) * sx, F51(xs) * sy), fill: c.purple.transparentize(55%), stroke: (paint: c.purple, thickness: 0.6pt))
  xy-axes(x1: 4.2, y1: 2.8, sx: sx, sy: sy, xt: (), yt: (), xl: [$x$], yl: [$F$])
  fplot(F51, 0, 4.0, sx: sx, sy: sy, stroke: (paint: c.red, thickness: 1.3pt))
  content((0.35 * sx, F51(0.35) * sy + 0.08), anchor: "south-west", lab(fill: c.red)[$F(x)$])
  for (p, name) in ((x1, $x_1$), (x2, $x_2$)) {
    line((p * sx, -0.06), (p * sx, 0.06), stroke: (paint: c.sub, thickness: 0.5pt))
    content((p * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[#name])
  }
  content((1.25 * sx, 0.5 * sy), lab(size: 8.5pt, fill: c.purple)[仕事 $W$])
  content(((xs + dx / 2) * sx + 0.2, F51(xs) * sy + 0.55), anchor: "south-west", lab(size: 8pt, fill: c.purple)[細い長方形 $F dif x$])
  line(((xs + dx / 2) * sx + 0.2, F51(xs) * sy + 0.55), ((xs + dx / 2) * sx, F51(xs) * sy * 0.6), stroke: (paint: c.purple, thickness: 0.5pt))
})

// 図5.3：エネルギー図。U = −x³/2 + 3x²/2（谷は x = 0、山は x = 2 で高さ 2）、E = 1
// 折り返し点は U = E の x = 1 − √3 と x = 1
#let U52(x) = -0.5 * x * x * x + 1.5 * x * x
#let fig53 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.75, 0.9)
  let E = 1
  let xa = 1 - calc.sqrt(3)
  let xb = 1
  let xl = -1.4
  // U と E のあいだ（運動エネルギー）に色をつける
  let pts = range(61).map(i => { let x = xa + (xb - xa) * i / 60; (x * sx, U52(x) * sy) })
  line(..pts, (xb * sx, E * sy), (xa * sx, E * sy), close: true, fill: c.orange-l, stroke: none)
  // 軸（縦軸は左に置き、谷の底と重ならないようにする）
  line((xl * sx, 0), (2.85 * sx, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.85 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  line((xl * sx, -0.05), (xl * sx, 2.65 * sy), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((xl * sx, 2.65 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[エネルギー])
  fplot(U52, -1.05, 2.62, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.3pt))
  content((-0.95 * sx + 0.15, U52(-0.95) * sy), anchor: "west", lab(fill: c.blue)[$U(x)$])
  line((xl * sx, E * sy), (2.85 * sx, E * sy), stroke: (paint: c.red, thickness: 1.1pt))
  content((2.85 * sx + 0.06, E * sy), anchor: "west", lab(fill: c.red)[$E$])
  content((2 * sx, U52(2) * sy + 0.1), anchor: "south", lab(size: 8pt, fill: c.sub)[山])
  // ある位置での U と K
  let x1 = 0.45
  line((x1 * sx, 0), (x1 * sx, U52(x1) * sy), stroke: (paint: c.blue, thickness: 2.2pt))
  line((x1 * sx, U52(x1) * sy), (x1 * sx, E * sy), stroke: (paint: c.orange, thickness: 2.2pt))
  content((x1 * sx + 0.1, U52(x1) * sy / 2 + 0.02), anchor: "west", lab(size: 8pt, fill: c.blue)[$U$])
  content((x1 * sx + 0.1, (U52(x1) + E) / 2 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$K$])
  // 折り返し点と、動ける範囲
  for p in (xa, xb) {
    line((p * sx, 0), (p * sx, E * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
    circle((p * sx, E * sy), radius: 0.07, fill: c.red, stroke: none)
  }
  for p in (xa, xb) {
    content((p * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.red)[折り返し点])
  }
  line((xa * sx, -0.66), (xb * sx, -0.66), stroke: (paint: c.ink, thickness: 0.8pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.4))
  content(((xa + xb) / 2 * sx, -0.74), anchor: "north", lab(size: 8pt)[動ける範囲])
})

// 初速度を保った部分と、速度が増えた部分。
#let fig43 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (w, h, rise) = (6, 1.1, 1.6)
  rect((0, 0), (w, h), fill: c.orange-l, stroke: none)
  line((0, h), (w, h), (w, h + rise), close: true, fill: c.green-l, stroke: none)
  line((0, h), (w, h), (w, 0), stroke: 0.6pt + c.sub)
  line((w, h), (w, h + rise), stroke: 1pt + c.green)
  line((0, h), (w, h + rise), stroke: 1.6pt + c.orange)
  arr((0, 0), (w + 0.8, 0), color: c.ink)
  arr((0, 0), (0, 3.1), color: c.ink)
  content((-0.54, 3), lab[速度])
  content((-0.32, h), lab[$v_0$])
  content((w, -0.28), lab[$t$])
  content((w + 1.31, 0), lab[時刻])
  content((w + 0.4, h + rise / 2), lab(fill: c.green)[$a t$])
  content((w / 2, h / 2), lab(size: 10pt)[$v_0 t$])
  content((w * 0.72, h + 0.45), lab(size: 10pt)[$a t^2 \/ 2$])
})

// 高さの比がそのままポテンシャルエネルギーの割合になる。
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for (y, f, label) in ((2, 0, [投げた直後]), (1, 0.5, [高さは半分]), (0, 1, [最高点])) {
    let u = 8 * f
    content((-0.35, y), anchor: "east", lab(label))
    if f > 0 {
      rect((0, y - 0.32), (u, y + 0.32), fill: c.blue-l, stroke: 0.7pt + c.blue)
      content((u / 2, y), lab(fill: c.blue)[ポテンシャルエネルギー])
    }
    if f < 1 {
      rect((u, y - 0.32), (8, y + 0.32), fill: c.orange-l, stroke: 0.7pt + c.orange)
      content(((u + 8) / 2, y), lab(fill: c.orange)[運動エネルギー])
    }
    content((8.48, y), lab(fill: c.purple)[$E$])
  }
})
