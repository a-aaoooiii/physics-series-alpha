// 読み物第29巻の図（CeTZ）
// 曲線と点はすべて式から描く。式と、図に書いた数は checks/check_r29.py で確かめる（図を直したら、検算も直す）。
// 色の意味（どの章でも同じ）：動くもの（列車・船・その軸）＝青、光＝橙、「同時」の線＝緑、地面・地球に止まったもの＝黒、注目する数＝赤。
// 章のファイルからは、使う図の名前だけを import する（companion.typ の部品を上書きしないように）。

#import "@preview/cetz:0.5.3"
#import "/template/common/physics.typ": c
#import "/template/common/figs.typ": arr, curve, lab, xy-axes, fplot

// 両はしに矢印のある寸法線
#let dimline(a, b, color: c.sub, w: 0.6pt) = cetz.draw.line(a, b, stroke: (paint: color, thickness: w), mark: (start: "stealth", end: "stealth", fill: color, scale: 0.4))

// 針が1本の小さな時計。ang は12時から時計回りの角（度）
#let clockface(p, r: 0.24, ang: 60, color: c.ink) = {
  import cetz.draw: *
  circle(p, radius: r, fill: white, stroke: (paint: color, thickness: 0.9pt))
  let a = (90 - ang) * 1deg
  line(p, (p.at(0) + r * 0.78 * calc.cos(a), p.at(1) + r * 0.78 * calc.sin(a)), stroke: (paint: color, thickness: 1pt, cap: "round"))
  line((p.at(0), p.at(1) + r), (p.at(0), p.at(1) + r * 0.78), stroke: (paint: color, thickness: 0.6pt))
}

// ── 見取り図（はじめに図0.1、おわりに図0.2）─────────────────
// route: true のとき、各章の関係を、章の番号つきの太い線で重ねる
#let map-draw(route: false) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let hh = 0.4
  let node(p, w, body, col, fc) = {
    rect((p.at(0) - w, p.at(1) - hh), (p.at(0) + w, p.at(1) + hh), radius: 0.12, fill: fc, stroke: (paint: col, thickness: 1pt))
    content(p, text(size: 9pt, weight: "bold", fill: col, body))
  }
  let (xa, xb, xc) = (1.6, 6.35, 11.6)
  let (y0, y1, y2, y3) = (0, -1.95, -3.65, -5.35)
  let st = (paint: c.sub, thickness: 0.8pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  let path(a, b) = {
    if route { line(a, b, stroke: (paint: c.purple.transparentize(50%), thickness: 5pt, cap: "round")) }
    line(a, b, stroke: st, mark: mk)
  }
  // 矢印
  path((xa, y0 - hh), (xa, y1 + hh + 0.05))
  path((4.6, y0 - hh), (5.8, y1 + hh + 0.05))
  path((xb + 1.6, y1), (xc - 1.65, y1))
  path((xb, y1 - hh), (xb, y2 + hh + 0.05))
  path((xa + 1.1, y1 - hh), (xb - 1.65, y2 + 0.18))
  path((xc - 1.1, y1 - hh), (xb + 1.65, y2 + 0.18))
  path((xb + 1.6, y2 - 0.12), (xc - 1.65, y2 - 0.12))
  path((xc, y2 - hh), (xc, y3 + hh + 0.05))
  path((xb, y2 - hh), (xb, y3 + hh + 0.05))
  path((xa, y1 - hh), (xa, y3 + hh + 0.05))
  // 箱
  rect((-0.15, y0 - 0.62), (13.35, y0 + 0.62), radius: 0.15, stroke: (paint: c.line, thickness: 0.8pt, dash: "dashed"))
  node((2.95, y0), 2.75, [真空中の光速はどの慣性系でも $c$], c.orange, c.orange-l)
  node((9.9, y0), 3.15, [どの慣性系でも物理法則は同じ形], c.ink, c.gray-l)
  node((xa, y1), 1.6, [動く時計の遅れ], c.blue, c.blue-l)
  node((xb, y1), 1.6, [「同時」のずれ], c.green, c.green-l)
  node((xc, y1), 1.6, [動く物の縮み], c.blue, c.blue-l)
  node((xb, y2), 1.6, [ローレンツ変換], c.purple, c.purple-l)
  node((xc, y2), 1.6, [時空図], c.purple, c.purple-l)
  node((xa, y3), 1.6, [光の色の変化], c.orange, c.orange-l)
  node((xb, y3), 1.6, [速さの合わさり方], c.blue, c.blue-l)
  node((xc, y3), 1.75, [不変間隔、固有時], c.red, c.red-l)
  // 矢印の名前
  let nm(p, a, body) = content(p, anchor: a, lab(size: 8.5pt, body))
  nm((xa + 0.12, -1.08), "west", [走る光の時計])
  nm((5.72, -1.0), "west", [列車の真ん中で光を出す])
  nm(((xb + xc) / 2, y1 + 0.1), "south", [同時に読む])
  nm((xb + 0.12, (y1 + y2) / 2 + 0.1), "west", [まとめる])
  nm(((xb + xc) / 2 + 0.0, y2 - 0.24), "north", [図にかく])
  nm((xc - 0.22, (y2 + y3) / 2 - 0.12), "east", [時間と距離を比べる])
  nm((xb - 0.12, (y2 + y3) / 2), "east", [距離 $div$ 時間])
  nm((xa + 0.18, (y2 + y3) / 2 + 0.75), "west", [山の間隔を測る])
  // 章の番号
  if route {
    let tag(p, n) = {
      circle(p, radius: 0.2, fill: c.purple, stroke: none)
      content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
    }
    tag((-0.15, 0.62), 1)
    tag((xb - 1.6, y1 + 0.42), 2)
    tag((xa - 1.6, y1 + 0.42), 3)
    tag((xc + 1.6, y1 + 0.42), 3)
    tag((xb - 1.6, y2 + 0.55), 3)
    tag((xc + 1.6, y2 + 0.42), 4)
    tag((xc + 1.75, y3 + 0.42), 5)
    tag((xb - 1.6, y3 + 0.42), 6)
    tag((xa - 1.6, y3 + 0.42), 6)
  }
})
#let figmap = map-draw(route: false)
#let figmap2 = map-draw(route: true)

// ── 第1章 ─────────────────────────────────────────────
// 図1.1：追いかけると遅くなる。相手の速さを 4.5 cm の矢印で描き、追いかける人の速さ（青）と、残りを、同じ縮尺で並べる
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let W = 5.2
  let x0 = 0
  let ys = (0, -1.5, -3.0)
  let names = ([前の車], [音], [光])
  let top = ([30 m/s], [340 m/s], [$c$])
  let me = ([20 m/s], [40 m/s], [$0.60 c$])
  let rest = ([10 m/s], [300 m/s], [引き算なら $0.40 c$])
  let fr = (20 / 30, 40 / 340, 0.6)
  for i in range(3) {
    let y = ys.at(i)
    let col = if i == 2 { c.orange } else { c.ink }
    content((x0 - 0.35, y - 0.25), anchor: "east", text(size: 9.5pt, weight: "bold", fill: col, names.at(i)))
    arr((x0, y), (x0 + W, y), color: col, w: 1.3pt)
    content((x0 + W + 0.15, y), anchor: "west", lab(size: 8.5pt, fill: col)[地面で測る速さ #top.at(i)])
    let xm = x0 + W * fr.at(i)
    arr((x0, y - 0.55), (xm, y - 0.55), color: c.blue, w: 1.3pt)
    content(((x0 + xm) / 2, y - 0.64), anchor: "north", lab(size: 8pt, fill: c.blue, me.at(i)))
    if i < 2 {
      arr((xm + 0.04, y - 0.55), (x0 + W, y - 0.55), color: c.red, w: 1.3pt)
      content((x0 + W + 0.15, y - 0.55), anchor: "west", lab(size: 8.5pt, fill: c.red)[追いかける人が測る速さ #rest.at(i)])
    } else {
      line((xm + 0.04, y - 0.55), (x0 + W, y - 0.55), stroke: (paint: c.sub, thickness: 1.1pt, dash: "dashed"), mark: (end: "stealth", fill: c.sub, scale: 0.55))
      content((x0 + W + 0.15, y - 0.55), anchor: "west", lab(size: 8.5pt, fill: c.sub, rest.at(i)))
      arr((x0, y - 1.3), (x0 + W, y - 1.3), color: c.red, w: 1.3pt)
      content((x0 + W + 0.15, y - 1.3), anchor: "west", lab(size: 8.5pt, fill: c.red)[追いかける人が測る速さ $c$])
    }
  }
})

// 図1.2：(a) 2本の腕の装置（風の速さを 0.60c としたとき、腕にそって進む光の速さ）
// (b) 干渉の縞。明るさは cos²(π(x − ずれ))、x は縞の本数。予想のずれは 0.37 本、実際は予想の 20 分の1より小さい
#let bright(x, shift) = calc.pow(calc.cos(calc.pi * (x - shift)), 2)
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // (a)
  let A = 2.7
  for k in range(3) {
    line((A + 1.75, 0.75 + k * 0.5), (A + 0.75, 0.75 + k * 0.5), stroke: (paint: c.sub, thickness: 0.9pt), mark: (end: "stealth", fill: c.sub, scale: 0.45))
  }
  content((A + 1.25, 2.0), anchor: "south", lab(size: 8.5pt, fill: c.sub)[エーテルの風])
  content((A + 1.25, 0.62), anchor: "north", lab(size: 8pt, fill: c.sub)[$0.60 c$])
  rect((-1.55, -0.17), (-1.05, 0.17), fill: c.orange-l, stroke: 0.7pt + c.orange)
  content((-1.3, 0.25), anchor: "south", lab(size: 8pt, fill: c.orange)[光源])
  line((-1.05, 0), (0, 0), stroke: 1pt + c.orange)
  line((-0.27, -0.27), (0.27, 0.27), stroke: 2pt + c.ink)
  arr((0.1, 0.09), (A - 0.05, 0.09), color: c.orange, w: 1pt)
  arr((A - 0.05, -0.09), (0.1, -0.09), color: c.orange, w: 1pt)
  line((A, -0.35), (A, 0.35), stroke: 2pt + c.ink)
  content((A / 2 + 0.1, 0.17), anchor: "south", lab(size: 8pt, fill: c.orange)[行き $0.40 c$])
  content((A / 2 + 0.1, -0.17), anchor: "north", lab(size: 8pt, fill: c.orange)[帰り $1.60 c$])
  arr((-0.09, 0.1), (-0.09, A - 0.05), color: c.orange, w: 1pt)
  arr((0.09, A - 0.05), (0.09, 0.1), color: c.orange, w: 1pt)
  line((-0.35, A), (0.35, A), stroke: 2pt + c.ink)
  content((0.2, A * 0.62), anchor: "west", lab(size: 8pt, fill: c.orange)[行きも帰りも $0.80 c$])
  line((0, 0), (0, -0.95), stroke: 1pt + c.orange)
  rect((-0.27, -1.3), (0.27, -0.95), fill: c.gray-l, stroke: 0.7pt + c.sub)
  content((0.38, -1.12), anchor: "west", lab(size: 8pt, fill: c.sub)[重ねて縞を見る])
  content((-1.6, A + 0.2), anchor: "south-west", lab(size: 8.5pt)[(a)])
  // (b)
  let bx = 6.6
  let bw = 4.4   // 4本分
  let n = 176
  content((bx - 0.35, A + 0.2), anchor: "south-west", lab(size: 8.5pt)[(b)])
  let rows = ((1.95, 0.0, [装置を回す前]), (0.6, 0.37, [予想したずれ　$0.37$ 本]), (-0.75, 0.37 / 40, [実測のずれは予想の20分の1未満]))
  for (y, sh, name) in rows {
    for i in range(n) {
      let x = 4 * (i + 0.5) / n
      let b = bright(x, sh)
      rect((bx + bw * i / n, y), (bx + bw * (i + 1) / n + 0.01, y + 0.55), stroke: none, fill: color.mix((c.orange.lighten(35%), b * 100%), (c.ink, (1 - b) * 100%)))
    }
    line((bx + bw / 2, y - 0.08), (bx + bw / 2, y + 0.6), stroke: (paint: white, thickness: 1.2pt, dash: "densely-dashed"))
    content((bx, y + 0.66), anchor: "south-west", lab(size: 8pt, name))
  }
})

// ── 第2章 ─────────────────────────────────────────────
// 図2.1：列車の中で測ると、真ん中で出た光は、前と後ろの壁に同時に届く
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let H = 4.0
  rect((-H, 0), (H, 1.0), fill: c.blue-l, stroke: 1pt + c.blue, radius: 2pt)
  circle((0, 0.5), radius: 0.11, fill: c.orange, stroke: none)
  arr((-0.2, 0.5), (-H + 0.08, 0.5), color: c.orange, w: 1.2pt)
  arr((0.2, 0.5), (H - 0.08, 0.5), color: c.orange, w: 1.2pt)
  content((0, 1.1), anchor: "south", lab(size: 8.5pt, fill: c.orange)[真ん中で光を出す])
  clockface((-H + 0.3, 1.38), ang: 90, color: c.blue)
  clockface((H - 0.3, 1.38), ang: 90, color: c.blue)
  content((-H + 0.65, 1.38), anchor: "west", lab(size: 8pt)[後ろの時計])
  content((H - 0.65, 1.38), anchor: "east", lab(size: 8pt)[前の時計])
  dimline((-H, -0.22), (0, -0.22))
  dimline((0, -0.22), (H, -0.22))
  content((-H / 2, -0.32), anchor: "north", lab(size: 8pt, fill: c.sub)[同じ距離])
  content((H / 2, -0.32), anchor: "north", lab(size: 8pt, fill: c.sub)[同じ距離])
})

// 図2.2：同じ光を地面から測る。V = 0.60c、地面で測った長さ 8 m（1 m を 0.52 cm で描く）。上から、光が 0、2.5、10 m 進んだ瞬間
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.52
  let b = 0.6
  let h = 0.3
  let rows = (
    (0, [光が出る]),
    (2.5, [光が $2.5$~m 進むと、\ 後ろの壁に届く]),
    (10, [光が $10$~m 進むと、\ 前の壁に届く]),
  )
  line((0, 0.5), (0, -2.95), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  for (k, row) in rows.enumerate() {
    let (tt, name) = row
    let y = -k * 1.12
    let xc = b * tt
    rect(((xc - 4) * s, y - h), ((xc + 4) * s, y + h), fill: c.blue-l, stroke: 1pt + c.blue, radius: 2pt)
    if k == 0 {
      circle((0, y), radius: 0.12, fill: c.orange, stroke: none)
    } else {
      if k == 1 {
        arr((0, y), (-tt * s + 0.12, y), color: c.orange, w: 1.2pt)
        arr((0, y), (tt * s, y), color: c.orange, w: 1.2pt)
        circle((-tt * s, y), radius: 0.1, fill: c.red, stroke: none)
      } else {
        arr((0, y), (tt * s - 0.12, y), color: c.orange, w: 1.2pt)
        circle((tt * s, y), radius: 0.1, fill: c.red, stroke: none)
      }
    }
    content((10.8 * s, y), anchor: "west", lab(size: 8.5pt, al: left, w: 4.0cm, name))
  }
  arr((-4 * s, 0.55), (-4 * s + 1.0, 0.55), color: c.blue, w: 1.1pt)
  content((-4 * s + 1.1, 0.55), anchor: "west", lab(size: 8pt, fill: c.blue)[列車の速さ $0.60 c$])
  // 地面の目盛り
  let yg = -2.95
  line((-4.6 * s, yg), (10.6 * s, yg), stroke: (paint: c.ink, thickness: 0.8pt))
  for k in range(-4, 11, step: 2) {
    line((k * s, yg), (k * s, yg - 0.1), stroke: (paint: c.ink, thickness: 0.6pt))
    content((k * s, yg - 0.15), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  content((10.75 * s, yg), anchor: "west", lab(size: 8pt, fill: c.sub)[地面の目盛り（m）])
})

// ── 第3章 ─────────────────────────────────────────────
// 図3.1：光の時計。高さ 4、横 3、斜め 5（1 m を 0.6 cm で描く）
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.6
  let d = 4 * s
  let mir(x, col: c.ink, t: 1.8pt) = {
    line((x - 0.5, 0), (x + 0.5, 0), stroke: (paint: col, thickness: t))
    line((x - 0.5, d), (x + 0.5, d), stroke: (paint: col, thickness: t))
  }
  mir(0, col: c.blue)
  arr((-0.07, 0.05), (-0.07, d - 0.05), color: c.orange, w: 1.3pt)
  line((0.09, d - 0.05), (0.09, 0.05), stroke: (paint: c.orange, thickness: 0.9pt, dash: "dashed"))
  content((-0.2, d / 2), anchor: "east", lab(size: 9pt, fill: c.orange)[$4$~m])
  content((0, -0.25), anchor: "north", lab(size: 8.5pt)[列車の中で測ると])
  let x0 = 4.2
  let w = 3 * s
  for k in range(3) { mir(x0 + k * w, col: if k == 1 { c.blue } else { c.blue.lighten(45%) }) }
  line((x0 + w, 0), (x0 + w, d), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dotted"))
  arr((x0, 0.05), (x0 + w - 0.02, d - 0.05), color: c.orange, w: 1.3pt)
  line((x0 + w + 0.02, d - 0.05), (x0 + 2 * w, 0.05), stroke: (paint: c.orange, thickness: 0.9pt, dash: "dashed"))
  content((x0 + w * 0.42, d * 0.56), anchor: "east", lab(size: 9pt, fill: c.orange)[$5$~m])
  content((x0 + w + 0.1, d * 0.36), anchor: "west", lab(size: 9pt, fill: c.sub)[$4$~m])
  dimline((x0, -0.2), (x0 + w, -0.2), color: c.blue)
  content((x0 + w / 2, -0.28), anchor: "north", lab(size: 9pt, fill: c.blue)[$3$~m])
  content((x0 + w, -0.7), anchor: "north", lab(size: 8.5pt)[地面で測ると])
  arr((x0 + 2 * w + 0.75, d / 2), (x0 + 2 * w + 1.65, d / 2), color: c.blue, w: 1.1pt)
  content((x0 + 2 * w + 1.2, d / 2 + 0.1), anchor: "south", lab(size: 8.5pt, fill: c.blue)[$0.60 c$])
})

// 図3.1 下段：ローレンツ因子 γ = 1/√(1 − β²)
#let G32(b) = 1 / calc.sqrt(1 - b * b)
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (9.2, 0.52)
  xy-axes(x1: 1.0, y1: 5.2, sx: sx, sy: sy, xt: (0.2, 0.4, 0.6, 0.8, 1), yt: (1, 2, 3, 4, 5), xl: [$beta = V \/ c$], yl: [$gamma$])
  line((sx, 0), (sx, 5.2 * sy), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  fplot(G32, 0, 0.98, sx: sx, sy: sy, n: 220, stroke: (paint: c.blue, thickness: 1.5pt))
  for (b, t) in ((0.1, [$1.005$]), (0.5, [$1.15$]), (0.6, [$1.25$]), (0.8, [$1.67$])) {
    circle((b * sx, G32(b) * sy), radius: 0.07, fill: c.red, stroke: none)
    let dx = if b == 0.5 { -0.12 } else if b == 0.6 { 0.12 } else { 0 }
    content((b * sx + dx, G32(b) * sy + 0.15), anchor: "south", lab(size: 8.5pt, fill: c.red, t))
  }
})

// 図3.3：ミュー粒子の2通りの説明。大気の厚さは 10.4 km と 0.66 km（同じ縮尺：10.4 km を 3.0 cm）
#let fig33 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let H = 3.0
  let h2 = H * 0.66 / 10.4
  let w = 2.0
  let ground(x) = {
    line((x - w / 2 - 0.2, 0), (x + w / 2 + 0.2, 0), stroke: 1.4pt + c.ink)
    for k in range(9) { line((x - w / 2 - 0.1 + k * 0.27, 0), (x - w / 2 - 0.25 + k * 0.27, -0.13), stroke: 0.5pt + c.ink) }
  }
  let muon(p) = {
    circle(p, radius: 0.17, fill: c.red-l, stroke: 0.9pt + c.red)
    content(p, text(size: 8pt, fill: c.red)[$mu$])
  }
  // 地上から測る
  rect((-w / 2, 0), (w / 2, H), fill: c.gray-l, stroke: 0.6pt + c.line)
  ground(0)
  muon((0, H))
  arr((-0.3, H - 0.3), (-0.3, H - 1.35), color: c.blue, w: 1.2pt)
  content((-0.18, H - 0.95), anchor: "west", lab(size: 8pt, fill: c.blue)[$0.998 c$])
  dimline((-w / 2 - 0.3, 0), (-w / 2 - 0.3, H))
  content((-w / 2 - 0.4, H / 2), anchor: "east", lab(size: 8.5pt)[大気\ 10.4 km])
  content((w / 2 + 0.20, H - 0.2), anchor: "west", lab(size: 8.5pt, al: left)[平均寿命\ 約35 μs])
  content((0, -0.3), anchor: "north", lab(size: 8.5pt)[地上から測ると])
  // 粒から測る
  let x2 = 7.6
  let y2 = H - 0.17 - h2 - 0.02
  rect((x2 - w / 2, y2), (x2 + w / 2, y2 + h2), fill: c.gray-l, stroke: 0.6pt + c.line)
  line((x2 - w / 2 - 0.2, y2), (x2 + w / 2 + 0.2, y2), stroke: 1.4pt + c.ink)
  for k in range(9) { line((x2 - w / 2 - 0.1 + k * 0.27, y2), (x2 - w / 2 - 0.25 + k * 0.27, y2 - 0.13), stroke: 0.5pt + c.ink) }
  muon((x2, H))
  arr((x2, y2 - 1.25), (x2, y2 - 0.22), color: c.blue, w: 1.2pt)
  content((x2 + 0.12, y2 - 0.9), anchor: "west", lab(size: 8pt, fill: c.blue)[$0.998 c$])
  content((x2 - w / 2 - 0.35, y2 + h2 / 2), anchor: "east", lab(size: 8.5pt)[大気 0.66 km])
  content((x2 + w / 2 + 0.3, H - 0.2), anchor: "west", lab(size: 8.5pt, al: left)[平均寿命\ 2.2 μs])
  content((x2, -0.3), anchor: "north", lab(size: 8.5pt)[粒といっしょに動きながら測ると])
})

// ── 第4章 ─────────────────────────────────────────────
// 時空図の座標軸（横 x、縦 ct。どちらも同じ縮尺 s）
#let st-axes(x0, x1, y1, s, xt: (), yt: (), xl: [$x$（m）], yl: [$c t$（m）], y0: 0) = {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.6pt)
  line((x0 * s, 0), (x1 * s + 0.3, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, y0 * s - 0.15), (0, y1 * s + 0.3), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((x1 * s + 0.36, 0), anchor: "west", lab(size: 8pt, fill: c.sub, xl))
  content((0, y1 * s + 0.36), anchor: "south", lab(size: 8pt, fill: c.sub, yl))
  for k in xt {
    line((k * s, -0.06), (k * s, 0.06), stroke: st)
    content((k * s, -0.13), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  for k in yt {
    line((-0.06, k * s), (0.06, k * s), stroke: st)
    content((-0.12, k * s), anchor: "east", lab(size: 8pt, fill: c.sub)[$#k$])
  }
}

// 図4.1：時空図の読み方。止まった柱（x = −2）、列車の真ん中（x = 0.60 ct）、光（x = ct）
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.62
  st-axes(-3, 6.2, 5.6, s, xt: (-2, 2, 4, 6), yt: (2, 4))
  line((-2 * s, 0), (-2 * s, 5.5 * s), stroke: 1.6pt + c.ink)
  line((0, 0), (0.6 * 5.5 * s, 5.5 * s), stroke: 1.6pt + c.blue)
  line((0, 0), (5.5 * s, 5.5 * s), stroke: 1.6pt + c.orange)
  content((-2 * s - 0.1, 5.1 * s), anchor: "east", lab(size: 8.5pt)[止まった柱])
  content((0.6 * 5.5 * s, 5.5 * s + 0.08), anchor: "south", lab(size: 8.5pt, fill: c.blue)[列車の真ん中])
  content((5.5 * s + 0.12, 5.5 * s), anchor: "west", lab(size: 8.5pt, fill: c.orange)[光])
  line((0, 5 * s), (5 * s, 5 * s), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  circle((3 * s, 5 * s), radius: 0.08, fill: c.blue, stroke: none)
  circle((5 * s, 5 * s), radius: 0.08, fill: c.orange, stroke: none)
  content((-0.12, 5 * s), anchor: "east", lab(size: 8pt, fill: c.red)[$5$])
  for (k, col) in ((3, c.blue), (5, c.orange)) {
    line((k * s, 5 * s), (k * s, 0), stroke: (paint: col, thickness: 0.6pt, dash: "dotted"))
    content((k * s, -0.13), anchor: "north", lab(size: 8pt, fill: col)[$#k$])
  }
})

// 図4.2：列車の帯（両端 x = ±4 + 0.60 ct）と光。R(−2.5, 2.5)、F(10, 10)。地面の同時（ct = 2.5）と、列車の同時（傾き 0.60）で切る
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.5
  let b = 0.6
  let top = 11
  line((-4 * s, 0), ((-4 + b * top) * s, top * s), ((4 + b * top) * s, top * s), (4 * s, 0), close: true, fill: c.blue-l, stroke: none)
  line((-4 * s, 0), ((-4 + b * top) * s, top * s), stroke: 1.4pt + c.blue)
  line((4 * s, 0), ((4 + b * top) * s, top * s), stroke: 1.4pt + c.blue)
  st-axes(-5, 11.4, 11.2, s, xt: (-4, 4, 8), yt: (10,))
  content((-4 * s - 0.1, 0.35), anchor: "east", lab(size: 8.5pt, fill: c.blue)[後ろの壁])
  content(((4 + b * 1.0) * s + 0.18, 0.4), anchor: "west", lab(size: 8.5pt, fill: c.blue)[前の壁])
  line((0, 0), (-2.5 * s, 2.5 * s), stroke: 1.2pt + c.orange)
  line((0, 0), (10 * s, 10 * s), stroke: 1.2pt + c.orange)
  // 地面の同時
  line((-2.5 * s, 2.5 * s), (5.5 * s, 2.5 * s), stroke: 1.5pt + c.green)
  content((5.5 * s + 0.15, 2.5 * s), anchor: "west", lab(size: 8.5pt, fill: c.green)[地面の「同時」：$8$~m])
  // 列車の同時
  line((-4.3 * s, (2.5 - 1.8 * b) * s), (11.4 * s, (10 + 1.4 * b) * s), stroke: (paint: c.green, thickness: 0.8pt, dash: "dashed"))
  line((-2.5 * s, 2.5 * s), (10 * s, 10 * s), stroke: (paint: c.green, thickness: 1.5pt, dash: "dashed"))
  content((11.4 * s + 0.1, (10 + 1.4 * b) * s), anchor: "west", lab(size: 8.5pt, fill: c.green)[列車の「同時」：$10$~m])
  circle((-2.5 * s, 2.5 * s), radius: 0.09, fill: c.red, stroke: none)
  circle((10 * s, 10 * s), radius: 0.09, fill: c.red, stroke: none)
  content((-2.5 * s - 0.14, 2.5 * s + 0.12), anchor: "south-east", lab(size: 8.5pt, fill: c.red)[後ろに届く])
  content((10 * s + 0.15, 10 * s - 0.02), anchor: "north-west", lab(size: 8.5pt, fill: c.red)[前に届く])
})

// 図4.3：たがいさまの時計（β = 0.60、単位は秒と光秒）。A の 5 と同時なのは B の 4、B の 4 と同時なのは A の 3.2
#let fig43 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.92
  st-axes(-0.4, 4.4, 5.5, s, xt: (1, 2, 3, 4), xl: [$x$（光秒）], yl: [$c t$（光秒）])
  line((0, 0), (0, 5.5 * s), stroke: 1.7pt + c.ink)
  line((0, 0), (0.6 * 5.6 * s, 5.6 * s), stroke: 1.7pt + c.blue)
  content((-0.16, 5.5 * s), anchor: "east", lab(size: 9pt)[A])
  content((0.6 * 5.6 * s + 0.1, 5.6 * s), anchor: "west", lab(size: 9pt, fill: c.blue)[B])
  for k in range(1, 6) {
    circle((0, k * s), radius: 0.065, fill: white, stroke: 1pt + c.ink)
    if k != 5 { content((-0.16, k * s - if k == 3 { 0.14 } else { 0 }), anchor: "east", lab(size: 8pt)[$#k$]) }
  }
  for k in range(1, 5) {
    circle((0.75 * k * s, 1.25 * k * s), radius: 0.065, fill: white, stroke: 1pt + c.blue)
    if k != 4 { content((0.75 * k * s + 0.13, 1.25 * k * s - 0.05), anchor: "west", lab(size: 8pt, fill: c.blue)[$#k$]) }
  }
  line((0.07, 5 * s), (3 * s - 0.07, 5 * s), stroke: 1.5pt + c.green)
  line((0.05, 3.23 * s), (3 * s - 0.06, 5 * s - 0.04), stroke: (paint: c.green, thickness: 1.5pt, dash: "dashed"))
  circle((0, 3.2 * s), radius: 0.075, fill: c.red, stroke: none)
  circle((0, 5 * s), radius: 0.075, fill: c.red, stroke: none)
  circle((3 * s, 5 * s), radius: 0.075, fill: c.red, stroke: none)
  content((-0.16, 5 * s), anchor: "east", lab(size: 9pt, fill: c.red)[A の時計 $5$])
  content((-0.16, 3.28 * s), anchor: "east", lab(size: 9pt, fill: c.red)[A の時計 $3.2$])
  content((3 * s + 0.16, 5 * s - 0.05), anchor: "west", lab(size: 9pt, fill: c.red)[B の時計 $4$])
  content((1.55 * s, 5 * s + 0.06), anchor: "south", lab(size: 8.5pt, fill: c.green)[A の「同時」])
  content((0.16, 4.62 * s), anchor: "west", lab(size: 8.5pt, fill: c.green)[Bの同時刻])
})

// 図4.4：光円錐と、傾きの違う2本の「同時」の線（傾き 0 と 0.60）。P(0.7, 2.0) は O の未来、Q(2.6, 0.8) はどちらでもない領域
#let fig44 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 2.35
  line((-R, R), (0, 0), (R, R), close: true, fill: c.orange-l, stroke: none)
  line((-R, -R * 0.75), (0, 0), (R, -R * 0.75), close: true, fill: white, stroke: none)
  line((-R * 0.75, -R * 0.75), (0, 0), (R * 0.75, -R * 0.75), close: true, fill: c.orange-l, stroke: none)
  line((-R * 0.75, -R * 0.75), (R, R), stroke: 1.2pt + c.orange)
  line((R * 0.75, -R * 0.75), (-R, R), stroke: 1.2pt + c.orange)
  content((-R - 0.1, R), anchor: "east", lab(size: 8.5pt, fill: c.orange)[O を通る光])
  line((-3.4, 0), (3.6, 0), stroke: 1.4pt + c.green)
  line((-3.2, -1.92), (3.6, 2.16), stroke: (paint: c.green, thickness: 1.4pt, dash: "dashed"))
  content((3.68, 0), anchor: "west", lab(size: 8.5pt, fill: c.green)[地面の「同時」])
  content((3.68, 2.12), anchor: "west", lab(size: 8.5pt, fill: c.green, al: left)[$0.60 c$ で動く\ 慣性系の「同時」])
  line((0, -1.9), (0, 2.75), stroke: (paint: c.sub, thickness: 0.6pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 2.8), anchor: "south", lab(size: 8pt, fill: c.sub)[$c t$])
  content((-0.62, 1.7), lab(size: 9pt)[未来])
  content((-0.42, -1.35), lab(size: 9pt)[過去])
  content((-2.3, 0.62), lab(size: 8.5pt, fill: c.sub)[どちらでもない])
  circle((0, 0), radius: 0.09, fill: c.ink, stroke: none)
  content((-0.61, 0.11), anchor: "south", lab(size: 9pt)[O])
  circle((0.7, 2.0), radius: 0.09, fill: c.red, stroke: none)
  content((0.82, 2.0), anchor: "west", lab(size: 9pt, fill: c.red)[P])
  circle((2.6, 0.8), radius: 0.09, fill: c.red, stroke: none)
  content((2.72, 0.76), anchor: "west", lab(size: 9pt, fill: c.red)[Q])
})

// ── 第5章 ─────────────────────────────────────────────
// 図5.1：左は、地図の向きを変えたときの町の座標（円 x² + y² = 25）。右は、慣性系をかえたときのできごとの座標（双曲線 (ct)² − x² = 16）
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.52
  let ax(xl, yl, x1, y1) = {
    let st = (paint: c.sub, thickness: 0.6pt)
    line((-x1 * s, 0), (x1 * s, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((0, -0.2), (0, y1 * s), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((x1 * s + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub, xl))
    content((0, y1 * s + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub, yl))
  }
  let pt(x, y, body, a, col: c.red, dx: 0.12, dy: 0.0) = {
    circle((x * s, y * s), radius: 0.09, fill: col, stroke: none)
    content((x * s + dx, y * s + dy), anchor: a, lab(size: 8.5pt, fill: col, body))
  }
  // 左：地図
  ax([右], [上], 5.6, 6.4)
  curve(a => (5 * s * calc.cos(a), 5 * s * calc.sin(a)), 0, calc.pi, n: 120, stroke: (paint: c.line, thickness: 1.4pt))
  line((0, 0), (3 * s, 4 * s), stroke: (paint: c.red, thickness: 0.8pt, dash: "dotted"))
  line((0, 0), (0, 5 * s), stroke: (paint: c.blue, thickness: 0.8pt, dash: "dotted"))
  pt(3, 4, [$(3, 4)$], "south-west", dx: 0.06, dy: 0.05)
  pt(0, 5, [$(0, 5)$], "south-east", col: c.blue, dx: -0.08, dy: 0.06)
  content((0, -0.35), anchor: "north", lab(size: 8.5pt)[地図：$3^2 + 4^2 = 0^2 + 5^2$])
  // 右：時空
  group({
    translate((7.2, 0))
    ax([$x$], [$c t$], 5.6, 6.4)
    line((0, 0), (5.3 * s, 5.3 * s), stroke: (paint: c.orange, thickness: 1pt))
    line((0, 0), (-5.3 * s, 5.3 * s), stroke: (paint: c.orange, thickness: 1pt))
    content((5.3 * s, 5.3 * s + 0.02), anchor: "west", lab(size: 8pt, fill: c.orange)[光])
    curve(u => (4 * s * calc.sinh(u), 4 * s * calc.cosh(u)), -0.95, 0.95, n: 120, stroke: (paint: c.line, thickness: 1.4pt))
    pt(3, 5, [$(3, 5)$], "south-east", dx: 0.02, dy: 0.12)
    pt(0, 4, [$(0, 4)$], "north-east", col: c.blue, dx: -0.1, dy: -0.06)
    content((0, -0.35), anchor: "north", lab(size: 8.5pt)[時空：$5^2 - 3^2 = 4^2 - 0^2$])
  })
})

// 図5.2：双子の旅（地球の系。単位は年と光年）。A は10個、B は6個の目盛り。B は β = 0.80 で4光年先へ
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.39
  st-axes(-0.6, 5.0, 10.6, s, xt: (2, 4), xl: [$x$（光年）], yl: [$c t$（光年）])
  line((4 * s, 0), (4 * s, 10.4 * s), stroke: (paint: c.line, thickness: 1.2pt, dash: "dashed"))
  content((4 * s + 0.1, 9.9 * s), anchor: "west", lab(size: 8.5pt, fill: c.sub)[星])
  line((0, 0), (0, 10 * s), stroke: 1.8pt + c.ink)
  line((0, 0), (4 * s, 5 * s), (0, 10 * s), stroke: 1.8pt + c.blue)
  for k in range(1, 11) { circle((0, k * s), radius: 0.075, fill: white, stroke: 1pt + c.ink) }
  for k in range(1, 7) {
    let tt = k * 5 / 3
    let xx = if k <= 3 { 0.8 * tt } else { 4 - 0.8 * (tt - 5) }
    circle((xx * s, tt * s), radius: 0.075, fill: white, stroke: 1pt + c.blue)
  }
  content((-0.25, 5 * s), anchor: "east", lab(size: 9pt, al: right)[A（地球）\ $10$ 年])
  content((4 * s + 0.2, 2.5 * s), anchor: "west", lab(size: 9pt, fill: c.blue)[行き：$5^2 - 4^2 = 3^2$ で $3$ 年])
  content((4 * s + 0.2, 7.5 * s), anchor: "west", lab(size: 9pt, fill: c.blue)[帰り：同じく $3$ 年])
  content((4 * s + 0.2, 5 * s), anchor: "west", lab(size: 9pt, fill: c.blue)[B（船）が折り返す])
})

// ── 第6章 ─────────────────────────────────────────────
// 図6.2：前へ 0.50c ずつ積み重ねた速さ。相対論では (3^n − 1)/(3^n + 1)。足し算なら 0.5n
#let U61(n) = (calc.pow(3, n) - 1) / (calc.pow(3, n) + 1)
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.25, 2.2)
  xy-axes(x1: 6.3, y1: 1.45, sx: sx, sy: sy, xt: (1, 2, 3, 4, 5, 6), yt: (0.5, 1), xl: [段], yl: [速さ（$c$ を1として）])
  line((0, sy), (6.5 * sx, sy), stroke: (paint: c.orange, thickness: 1.2pt))
  content((6.5 * sx + 0.08, sy), anchor: "west", lab(size: 8.5pt, fill: c.orange)[光の速さ $c$])
  line((0, 0), (2.9 * sx, 1.45 * sy), stroke: (paint: c.sub, thickness: 1pt, dash: "dashed"))
  content((2.9 * sx + 0.1, 1.42 * sy), anchor: "west", lab(size: 8.5pt, fill: c.sub)[ふつうの足し算なら])
  for n in range(1, 7) {
    circle((n * sx, U61(n) * sy), radius: 0.085, fill: c.blue, stroke: none)
  }
  for (n, t) in ((1, [$0.50$]), (2, [$0.80$]), (3, [$0.93$]), (4, [$0.98$])) {
    content((n * sx + 0.05, U61(n) * sy - 0.14), anchor: "north-west", lab(size: 8.5pt, fill: c.blue, t))
  }
})

// 図6.3：0.60c で右へ動く光源が出した山。地面で測った間隔 1.25 ごとに、光源は 0.75 進む（単位：1秒と1光秒）
// 時刻 5 での半径は 5 − 1.25k、中心は 0.75k（k = 0〜4）。前の間隔 0.50、後ろの間隔 2.0
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.42
  line((-6.6 * s, 0), (6.9 * s, 0), stroke: (paint: c.line, thickness: 0.6pt))
  for k in range(4) {
    circle((0.75 * k * s, 0), radius: (5 - 1.25 * k) * s, stroke: (paint: c.orange, thickness: 1pt))
    circle((0.75 * k * s, 0), radius: 0.045, fill: c.blue.lighten(40%), stroke: none)
  }
  circle((3 * s, 0), radius: 0.1, fill: c.blue, stroke: none)
  arr((5 * s + 0.54, 0.38), (5 * s + 2.22, 0.38), color: c.blue, w: 1.2pt)
  // 前と後ろの間隔
  for x in (4.5, 5) { line((x * s, 0), (x * s, -2.05), stroke: (paint: c.red, thickness: 0.6pt, dash: "dotted")) }
  for x in (-5, -3) { line((x * s, 0), (x * s, -2.05), stroke: (paint: c.red, thickness: 0.6pt, dash: "dotted")) }
  dimline((-5 * s, -2.05), (-3 * s, -2.05), color: c.red)
  line((4.5 * s, -2.05), (5 * s, -2.05), stroke: 1.2pt + c.red)
  content((5 * s + 0.1, -2.05), anchor: "west", lab(size: 8.5pt, fill: c.red)[前では $0.50$ 秒おきに届く])
  content((-5 * s - 0.1, -2.05), anchor: "east", lab(size: 8.5pt, fill: c.red)[後ろでは $2.0$ 秒おきに届く])
  content((5 * s + 0.5, 0.75), anchor: "west", lab(size: 8.5pt, fill: c.blue)[光源（$0.60 c$）])
})

// 検算と作図で座標を共有する。光路は地面の x、世界線と速度の図は (x, ct) の順。
#let data29 = json("fig-data.json")
#let note29(p, body, color: c.ink, anchor: "center", sz: 9pt) = {
  cetz.draw.content(p, anchor: anchor, lab(size: sz, fill: color, body))
}

// 図2.3　光が壁に届く2つのできごとを、各地点の時計で記録する。
#let fig-arrival = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let d = data29.train
  let half = d.proper / 2
  note29((0, 0), [地面の時計])
  note29((0, -0.63), [車内の時計], color: c.blue)
  for (k, t) in ([後ろの壁に到着], [前の壁に到着]).enumerate() {
    let x = 3.35 + 4.15 * k
    circle((x - 1.48, 0.68), radius: 0.08, stroke: none, fill: c.orange)
    note29((x, 0.68), t)
    let dist = calc.abs(d.rays.at(k).at(1))
    note29((x, 0), [#dist~m])
    note29((x, -0.63), [#half~m], color: c.blue)
  }
  line((-1.1, 0.35), (9.1, 0.35), stroke: 0.5pt + c.sub)
  line((4.18, -0.63), (6.65, -0.63), stroke: 0.8pt + c.green)
  note29((9.35, -0.63), [同時], color: c.green)
})

// 図3.2　地面に固定した共通の目盛り。光の向きが変わるところだけ上下にずらす。
#let fig-round = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let d = data29.train
  let s = 0.64
  let (rear, front) = d.rays
  let x0 = rear.first() * s
  let x1 = rear.last() * s
  let mid = (x0 + x1) / 2
  for (x, t) in ((x0, [発光　$0$~m]), (x1, [中央に戻る　$#(rear.last())$~m])) {
    line((x, 0.1), (x, -2.84), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
    note29((x, 0.38), t)
  }
  for (k, ray) in d.rays.enumerate() {
    let (start, wall, end) = ray
    let y = -0.38 - 1.52 * k
    let sign = if k == 0 { -1 } else { 1 }
    let xw = wall * s
    let yo = y - 0.65
    line((xw, y + 0.31), (xw, yo - 0.31), stroke: 2pt + c.blue)
    note29((xw + sign * 0.17, y - 0.325), if k == 0 [後ろの壁] else [前の壁],
      color: c.blue, anchor: if k == 0 { "east" } else { "west" })
    circle((x0,y), radius: 0.075, fill: c.orange, stroke: none)
    arr((x0, y), (xw - sign * 0.04, y), color: c.orange, w: 1.35pt)
    arr((xw - sign * 0.04, yo), (x1 + sign * 0.09, yo), color: c.orange, w: 1.35pt)
    circle((x1,yo), radius: 0.075, fill: c.orange, stroke: none)
    note29(((x0 + xw) / 2, y + 0.12), [$#(calc.abs(wall - start))$~m], color: c.orange, anchor: "south")
    note29(((x1 + xw) / 2, yo + 0.12), [$#(calc.abs(end - wall))$~m], color: c.orange, anchor: "south")
  }
  note29((mid, -3.16), [どちらも往復 $#(d.round)$~m], color: c.red)
  for (y, len, col, tag) in ((-3.84, d.snapshot.last() - d.snapshot.first(), c.ink, [地面で同時]), (-4.52, d.proper, c.blue, [車内で同時])) {
    let dx = len * s / 2
    note29((mid - d.proper * s / 2 - 0.36, y), tag, color: c.green, anchor: "east")
    line((mid - dx, y), (mid + dx, y), stroke: 2pt + col)
    for edge in (-dx, dx) { line((mid + edge, y - 0.12), (mid + edge, y + 0.12), stroke: 1pt + col) }
    note29((mid + dx + 0.23, y), [$#len$~m], color: col, anchor: "west")
  }
})

// 図3.4　地面で t = 0 の一斉記録。針の1周は光が12 m進む時間。
#let fig-offset = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let d = data29.train
  let s = 1.0
  note29((0, 1.37), [地面で同時に記録　$c t = 0$], color: c.green)
  line((-5.4, 0), (5.4, 0), stroke: 1.25pt + c.green)
  for (i, x) in d.snapshot.enumerate() {
    let t = d.clocks.at(i)
    note29((x*s, 0.85), [#(("後ろ", "中央", "前").at(i))　 $x = #x$~m])
    clockface((x*s, 0), r: 0.46, ang: t * 30, color: c.blue)
    let sign = if t > 0 [+] else []
    note29((x*s, -0.85), [$c t' = #sign#t$~m], color: c.red, sz: 9.5pt)
  }
  dimline((d.snapshot.first()*s, -1.33), (d.snapshot.last()*s, -1.33), color: c.blue)
  note29((0, -1.72), [前の時計は光が #(d.clocks.first() - d.clocks.last()) m 進む時間だけ遅い], color: c.blue)
})

// 図5.3　座標は1/3光年刻み。地球は左へ、帰りの船は地球を追う。
#let fig53 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let d = data29.outbound
  let s = 0.105
  let pt(k) = d.thirds.at(k).map(v => v * s)
  let (o, turn, meet) = (pt(0), pt(1), pt(2))
  let (xm, ym) = meet
  let yt = turn.last()
  let denom = d.denominator
  let guide = (paint: c.sub, thickness: 0.65pt, dash: "dotted")
  line((xm - 0.6, 0), (0.93, 0), stroke: 0.65pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.42))
  line((0, 0), (0, ym + 0.42), stroke: 0.65pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.42))
  note29((1.05, 0), [$x'$（光年）], anchor: "west")
  note29((0.12, ym + 0.42), [$t'$（年）], anchor: "west")
  line((xm, 0), meet, (0, ym), stroke: guide)
  line(o, meet, stroke: 1.7pt + c.ink)
  line(o, turn, meet, stroke: 1.7pt + c.blue)
  let (age, go, back) = d.ages
  for k in range(1, age) {
    circle((xm * k / age, ym * k / age), radius: 0.057, stroke: 0.85pt + c.ink, fill: white)
  }
  for k in range(1, go) {
    circle((0, yt * k / go), radius: 0.057, stroke: 0.85pt + c.blue, fill: white)
  }
  for k in range(1, back) {
    circle((xm * k / back, yt + (ym - yt) * k / back), radius: 0.057, stroke: 0.85pt + c.blue, fill: white)
  }
  for p in (o, turn, meet) { circle(p, radius: 0.085, stroke: none, fill: c.red) }
  note29((xm, -0.32), [$#(d.thirds.last().first()) \/ #denom$], color: c.red)
  note29((0, -0.32), [出発　$0$])
  note29((xm, ym + 0.33), [再会], color: c.red)
  note29((0.15, ym), [$#(d.thirds.last().last()) \/ #denom$], color: c.red, anchor: "west")
  note29((0.16, yt), [$#go$ 年で折り返す], color: c.blue, anchor: "west")
  note29((xm - 0.22, ym * 0.46), [地球のA　#age 年], anchor: "east")
  line((xm - 0.14, ym * 0.46), (xm * 0.46 - 0.13, ym * 0.46), stroke: 0.6pt + c.ink)
  line((xm * 0.5 + 0.12, (ym + yt) / 2 + 0.04), (-0.33, (ym + yt) / 2 + 0.04), stroke: 0.6pt + c.blue)
  note29((0.17, (ym + yt) / 2 + 0.04), [Bの時計　帰り#back 年], color: c.blue, anchor: "west")
  dimline((3.78, yt), (3.78, ym), color: c.sub)
  note29((3.96, (ym + yt) / 2), [$#(d.return) \/ #denom$ 年], anchor: "west")
})

// 図6.1　同じ2つのできごとを記録する。各段で破線の長さは同じ時間に光が進む距離。
#let fig-probe = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let d = data29.probe
  let g = 1 / calc.sqrt(1 - d.beta * d.beta)
  let s = 2.0
  for (k, row) in (d.ship, d.earthPerGamma).enumerate() {
    let (x, t) = row
    let mult = if k == 0 { 1 } else { g }
    let y = -k * 2.1
    let ship = if k == 0 { 0 } else { d.shipPerGamma * g * s }
    let probe = x * mult * s
    let light = t * mult * s
    let factor = if k == 0 [] else [$gamma$]
    note29((-0.55, y+0.38), if k == 0 [船で測る] else [地球で測る], color: if k == 0 { c.blue } else { c.ink }, anchor: "east")
    note29((-0.55, y - 0.19), [$#t#factor$ 秒後], color: c.red, anchor: "east")
    line((0, y), (light, y), stroke: (paint: c.orange, thickness: 0.9pt, dash: "dashed"))
    circle((light, y), radius: 0.07, fill: c.orange, stroke: none)
    note29((light + 0.15, y), [光], color: c.orange, anchor: "west")
    line((0, y - 0.14), (0, y + 0.14), stroke: 1pt + c.ink)
    line((ship - 0.23, y + 0.11), (ship + 0.04, y + 0.11), (ship + 0.28, y), (ship + 0.04, y - 0.11), (ship - 0.23, y - 0.11), close: true, stroke: 0.8pt + c.blue, fill: c.blue-l)
    note29((ship, y+0.39), if k == 0 [船] else [船 $0.50 c$], color: c.blue)
    circle((probe, y), radius: 0.10, fill: c.blue, stroke: none)
    note29((probe, y+0.39), [探査機], color: c.blue)
    dimline((0, y - 0.35), (probe, y - 0.35), color: c.ink)
    note29((probe/2, y - 0.68), [$#x#factor$ 光秒], color: c.red)
    note29((7.06, y+0.35), [探査機の速さ], anchor: "west", sz: 8.5pt)
    note29((7.06, y - 0.14), if k == 0 [$(1 div 2)c = 0.50 c$] else [$(2 div 2.5)c = 0.80 c$], color: c.red, anchor: "west", sz: 9pt)
  }
})

// 図6.4　観測者の系で、光源が真横に来た瞬間の速度と光の向き。
#let fig-side = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let d = data29.transverse
  let p = d.source
  let q = d.observer
  line((-2.6, 0), p, stroke: (paint: c.blue, thickness: 0.7pt, dash: "dashed"))
  arr(p, d.velocity.map(v => 4 * v), color: c.blue, w: 1.45pt)
  arr(p, (q.first(), q.last() + 0.13), color: c.orange, w: 1.5pt)
  line((0.29, 0), (0.29, -0.29), (0, -0.29), stroke: 0.8pt + c.ink)
  circle(p, radius: 0.115, fill: c.blue, stroke: none)
  circle(q, radius: 0.115, fill: c.ink, stroke: none)
  note29((-0.18, 0.36), [光源], color: c.blue, anchor: "east")
  note29((1.55, 0.36), [$0.60 c$], color: c.blue)
  note29((-0.17, -1.08), [光], color: c.orange, anchor: "east")
  note29((0, q.last() - 0.36), [観測者])
  note29((3.36, -0.12), [近づく速さは $#(d.radial)$], anchor: "west")
  note29((3.36, -1.05), [光源の1秒は観測者の #(d.period) 秒], anchor: "west")
  note29((3.36, -1.98), [届く光の振動数は $0.80$ 倍], anchor: "west", color: c.red, sz: 10pt)
})
