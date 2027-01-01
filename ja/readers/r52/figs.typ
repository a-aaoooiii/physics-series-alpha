// 読み物 第52巻の図（CeTZ）
// 曲線はすべて式から描く。式と、図に書いた数は checks/check_r52.py で確かめる。
// 色の意味は本編 第52巻と同じ：原子＝青（組の2つめの原子＝橙）、くり返しの印（格子点）＝小さな黒い点、
// 逆格子の点＝紫、逆格子ベクトル G＝緑、道の差＝橙の太い線、ゾーン＝うすい青、音響モード＝青、光学モード＝橙、フォノン＝橙の丸、力＝赤。
// 章のファイルからは、使う図の名前だけを import する（companion.typ の部品を上書きしないように）。

#import "@preview/cetz:0.5.3"
#import "/template/common/physics.typ": c
#import "/template/common/figs.typ": arr, curve, lab, xy-axes, fplot

#let axst = (paint: c.sub, thickness: 0.5pt)
#let axmk = (end: "stealth", fill: c.sub, scale: 0.4)
#let ml(body, size: 8pt, fill: c.ink, w: auto) = {
  set par(leading: 0.5em, first-line-indent: 0em, justify: false)
  align(center, text(size: size, fill: fill, body))
}

// ── 見取り図（はじめに 図0.1、おわりに 図0.2）─────────────────
#let map-draw(route: false) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.8pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  let (a0, a1) = (0, 2.5)        // 箱1：くり返しの並び
  let (b0, b1) = (4.0, 7.4)    // 箱2：中を進む波（上と下の部屋）
  let (d0, d1) = (9.1, 11.0)   // 箱3：フォノン
  let (e0, e1) = (12.45, 14.35)  // 箱4：比熱と熱の伝わりやすさ
  let (yt, yb) = (1.35, -0.75)   // 上の部屋・下の部屋の中心
  let hh = 0.68
  let yg = -2.75                 // 下の横長の箱の中心
  if route {
    let rt = (paint: c.purple.transparentize(45%), thickness: 5pt, cap: "round")
    line((a1, 0.55), (b0, yt), stroke: rt)
    line((a1, 0.05), (b0, yb), stroke: rt)
    line((b1, yb), (d0, yb), stroke: rt)
    line((d1, yb), (e0, yb), stroke: rt)
    line((1.15, yg + 0.35), (1.15, -0.45), stroke: rt)
    line((5.55, yg + 0.35), (5.55, yb - hh), stroke: rt)
  }
  // 箱1（小さな格子の絵つき）
  rect((a0, -0.45), (a1, 1.75), radius: 0.12, fill: c.blue-l, stroke: (paint: c.blue, thickness: 1pt))
  content(((a0 + a1) / 2, -0.05), text(size: 9pt, weight: "bold", fill: c.blue)[くり返しの並び])
  for i in range(4) { for j in range(3) {
    let p = (0.45 + i * 0.48 + j * 0.08, 0.42 + j * 0.42)
    circle(p, radius: 0.085, fill: c.blue, stroke: none)
    circle((p.at(0) + 0.17, p.at(1) + 0.13), radius: 0.05, fill: c.orange, stroke: none)
  } }
  // 箱2
  rect((b0, yt - hh), (b1, yt + hh), radius: 0.12, fill: c.purple-l, stroke: (paint: c.purple, thickness: 1pt))
  content(((b0 + b1) / 2, yt + 0.24), text(size: 9pt, weight: "bold", fill: c.purple)[外から来た波])
  content(((b0 + b1) / 2, yt - 0.26), lab(size: 8pt)[X線の斑点])
  rect((b0, yb - hh), (b1, yb + hh), radius: 0.12, fill: c.blue-l, stroke: (paint: c.blue, thickness: 1pt))
  content(((b0 + b1) / 2, yb + 0.24), text(size: 9pt, weight: "bold", fill: c.blue)[原子のゆれの波])
  content(((b0 + b1) / 2, yb - 0.26), lab(size: 8pt)[ゾーンの中の2つの枝])
  line(((b0 + b1) / 2, yb + hh + 0.02), ((b0 + b1) / 2, yt - hh - 0.02), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"))
  content(((b0 + b1) / 2, (yt + yb) / 2), box(fill: white, inset: 1.5pt, lab(size: 8pt, fill: c.sub)[ゾーンの端 ＝ 斑点の条件]))
  // 箱3・箱4
  rect((d0, yb - hh), (d1, yb + hh), radius: 0.12, fill: c.orange-l, stroke: (paint: c.orange, thickness: 1pt))
  content(((d0 + d1) / 2, yb + 0.24), text(size: 9pt, weight: "bold", fill: c.orange)[フォノン])
  content(((d0 + d1) / 2, yb - 0.26), lab(size: 8pt)[ゆれの粒])
  rect((e0, yb - hh), (e1, yb + hh), radius: 0.12, fill: c.red-l, stroke: (paint: c.red, thickness: 1pt))
  content(((e0 + e1) / 2, yb + 0.24), text(size: 9pt, weight: "bold", fill: c.red)[比熱])
  content(((e0 + e1) / 2, yb - 0.26), lab(size: 8pt)[熱の伝わり方])
  // 矢印
  line((a1 + 0.06, 0.58), (b0 - 0.07, yt - 0.04), stroke: st, mark: mk)
  line((a1 + 0.06, 0.03), (b0 - 0.07, yb + 0.04), stroke: st, mark: mk)
  content((3.2, 0.32), anchor: "center", box(fill: if route { none } else { white }, inset: 1pt, lab(size: 8pt)[波を選ぶ]))
  line((b1 + 0.06, yb), (d0 - 0.07, yb), stroke: st, mark: mk)
  content(((b1 + d0) / 2, yb + 0.14), anchor: "south", ml[$ℏ omega$ ずつ\ 数える])
  line((d1 + 0.06, yb), (e0 - 0.07, yb), stroke: st, mark: mk)
  content(((d1 + e0) / 2, yb + 0.14), anchor: "south", ml[たくわえ、\ 運ぶ])
  content(((d1 + e0) / 2, yb - 0.9), anchor: "north", ml(fill: c.red)[はみ出す衝突が、さまたげる])
  line(((d1 + e0) / 2, yb - 0.85), ((d1 + e0) / 2, yb - 0.12), stroke: (paint: c.red, thickness: 0.7pt), mark: (end: "|", fill: c.red, scale: 0.5))
  // 下の箱
  rect((a0, yg - 0.35), (b1, yg + 0.35), radius: 0.12, fill: c.green-l, stroke: (paint: c.green, thickness: 1pt))
  content(((a0 + b1) / 2, yg), text(size: 9pt, weight: "bold", fill: c.green)[引力と反発のつり合い])
  line((1.15, yg + 0.41), (1.15, -0.52), stroke: st, mark: mk)
  content((1.3, -1.7), anchor: "west", lab(size: 8pt)[並びを決める])
  line((5.55, yg + 0.41), (5.55, yb - hh - 0.07), stroke: st, mark: mk)
  content((5.7, -1.95), anchor: "west", lab(size: 8pt)[ばねの強さを決める])
  if route {
    let tag(p, n) = {
      circle(p, radius: 0.2, fill: c.purple, stroke: none)
      content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
    }
    tag((a0 + 0.05, 1.75), 1)
    tag((b0 + 0.05, yt + hh), 2)
    tag((b0 + 0.05, yb + hh), 3)
    tag((b0 + 0.5, yb + hh), 4)
    tag((d0 + 0.05, yb + hh), 5)
    tag((a0 + 0.05, yg + 0.35), 6)
  }
})
#let figmap = map-draw(route: false)
#let figmap2 = map-draw(route: true)

// ── 第1章 ─────────────────────────────────────────────
// 図1.1：くり返しの点 ＋ 原子の組 ＝ 結晶。a1 = (1.05, 0)、a2 = (0.38, 0.92)
#let A1 = (1.05, 0.0)
#let A2 = (0.38, 0.92)
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let P(ox, i, j) = (ox + i * A1.at(0) + j * A2.at(0), i * A1.at(1) + j * A2.at(1))
  let motif(p) = {
    circle(p, radius: 0.15, fill: c.blue.lighten(25%), stroke: none)
    circle((p.at(0) + 0.42, p.at(1) + 0.24), radius: 0.085, fill: c.orange, stroke: none)
  }
  // 左：点の並び
  for i in range(4) { for j in range(3) { circle(P(0, i, j), radius: 0.05, fill: c.ink, stroke: none) } }
  arr(P(0, 1, 0), P(0, 2, 0), color: c.green, w: 1.2pt, s: 0.5)
  arr(P(0, 1, 0), P(0, 1, 1), color: c.green, w: 1.2pt, s: 0.5)
  content((P(0, 1.5, 0).at(0), -0.1), anchor: "north", lab(size: 8pt, fill: c.green)[$bold(a)_1$])
  content((P(0, 1, 0.5).at(0) - 0.1, P(0, 1, 0.5).at(1) + 0.03), anchor: "east", lab(size: 8pt, fill: c.green)[$bold(a)_2$])
  content((1.95, -0.55), anchor: "north", lab[くり返しの点])
  content((4.75, 0.92), text(size: 15pt, fill: c.sub)[＋])
  // 中：原子の組
  motif((5.75, 0.8))
  circle((5.75, 0.8), radius: 0.04, fill: c.ink, stroke: none)
  content((5.95, -0.55), anchor: "north", lab[原子の組])
  content((7.2, 0.92), text(size: 15pt, fill: c.sub)[＝])
  // 右：結晶。組1つ分の箱（まっすぐ・斜めの2通り）
  let ox = 8.1
  line(P(ox, 0, 0), P(ox, 1, 0), P(ox, 1, 1), P(ox, 0, 1), close: true, fill: c.blue-l, stroke: 0.7pt + c.blue)
  line(P(ox, 2, 0), P(ox, 3, 0), P(ox, 4, 1), P(ox, 3, 1), close: true, stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  for i in range(5) { for j in range(3) {
    motif(P(ox, i, j))
    circle(P(ox, i, j), radius: 0.04, fill: c.ink, stroke: none)
  } }
  content((ox + 2.5, -0.55), anchor: "north", lab[結晶])
})

// 図1.2：(左) 正五角形3枚で 36° のすき間。(中) 60° なら、2本の矢印を継ぎ足した先が、となりの点。(右) 72° なら、0.618 倍のところ
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // 左：正五角形
  let (px, py) = (1.25, 1.35)
  let r5 = 0.72
  for k in range(3) {
    let th0 = 90deg + k * 108deg
    let cc = (px + r5 * calc.cos(th0), py + r5 * calc.sin(th0))
    let verts = range(5).map(i => (cc.at(0) + r5 * calc.cos(th0 + 180deg + i * 72deg), cc.at(1) + r5 * calc.sin(th0 + 180deg + i * 72deg)))
    line(..verts, close: true, fill: c.blue-l, stroke: 0.7pt + c.blue)
  }
  circle((px, py), radius: 0.05, fill: c.red, stroke: none)
  content((px + 0.66, py + 0.24), anchor: "west", lab(size: 8pt, fill: c.red)[$36 degree$])
  content((px, -0.35), anchor: "north", lab[正五角形のタイル])
  // 中・右：矢印の継ぎ足し
  let a = 1.35
  let panel(ox, th, body) = {
    let O = (ox, 1.35)
    let p1 = (O.at(0) + a * calc.cos(th), O.at(1) + a * calc.sin(th))
    let p2 = (O.at(0) + a * calc.cos(th), O.at(1) - a * calc.sin(th))
    let s = (O.at(0) + 2 * a * calc.cos(th), O.at(1))
    line(p1, s, stroke: (paint: c.blue, thickness: 0.8pt, dash: "dashed"))
    line(p2, s, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
    arr(O, p1, color: c.blue, w: 1.1pt, s: 0.5)
    arr(O, p2, color: c.blue, w: 1.1pt, s: 0.5)
    arc(O, start: 0deg, stop: th, radius: 0.25, anchor: "origin", stroke: 0.6pt + c.sub)
    content((O.at(0) + 0.3 / calc.tan(th) + 0.08, O.at(1) + 0.3), anchor: "west", box(fill: white, inset: 0.6pt, lab(size: 8pt, fill: c.sub)[#calc.round(th.deg())$degree$]))
    for q in (O, (O.at(0) + a, O.at(1)), p1, p2) { circle(q, radius: 0.055, fill: c.ink, stroke: none) }
    content((O.at(0) - 0.1, O.at(1)), anchor: "east", lab(size: 8pt)[O])
    body(O, s)
  }
  panel(5.2, 60deg, (O, s) => {
    circle(s, radius: 0.1, stroke: 1pt + c.green)
    content((s.at(0) + 0.17, s.at(1)), anchor: "west", ml(fill: c.green)[となりの\ 点に着く])
    content((O.at(0) + 0.75, -0.35), anchor: "north", lab[$60 degree$：矛盾しない])
  })
  panel(10.1, 72deg, (O, s) => {
    line((s.at(0) - 0.08, s.at(1) - 0.08), (s.at(0) + 0.08, s.at(1) + 0.08), stroke: 1.2pt + c.red)
    line((s.at(0) - 0.08, s.at(1) + 0.08), (s.at(0) + 0.08, s.at(1) - 0.08), stroke: 1.2pt + c.red)
    content((O.at(0) + a + 0.17, s.at(1)), anchor: "west", ml(fill: c.red)[手前の 0.618 倍に\ 点が要る])
    content((O.at(0) + 0.75, -0.35), anchor: "north", lab[$72 degree$：点があると、矛盾する])
  })
})

// ── 第2章 ─────────────────────────────────────────────
// 図2.1：長さ1の矢印を100本。そろえば長さ100。となりが 10° ずつ曲がると、36本で1周し、100本の先は 7.4
#let chain(n, th, s, o) = {
  let p = o
  let pts = (o,)
  for i in range(n) {
    p = (p.at(0) + s * calc.cos(i * th), p.at(1) + s * calc.sin(i * th))
    pts.push(p)
  }
  pts
}
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.085
  // 上：そろったとき
  for i in range(100) { line((i * s, 1.9), ((i + 0.8) * s, 1.9), stroke: 1.6pt + c.blue) }
  arr((0, 1.62), (100 * s, 1.62), color: c.red, w: 1.1pt, s: 0.5)
  content((100 * s + 0.2, 1.76), anchor: "west", ml[長さ 100\ 強さ $100^2 = 10000$])
  content((0, 2.05), anchor: "south-west", lab(size: 8.5pt)[そろった向き])
  // 下：10° ずつずれたとき（同じ縮尺と、4倍に拡大したもの）
  let o1 = (0.9, -0.95)
  let q1 = chain(100, 10deg, s, o1)
  line(..q1, stroke: 1pt + c.blue)
  arr(o1, q1.last(), color: c.red, w: 1.1pt, s: 0.35)
  content((0, 0.62), anchor: "south-west", lab(size: 8.5pt)[となりどうしが $10 degree$ ずつずれる向き])
  content((0.95, -1.15), anchor: "north", lab(size: 8pt, fill: c.sub)[同じ縮尺])
  line((1.9, -0.45), (3.9, -0.45), stroke: axst, mark: axmk)
  content((2.9, -0.38), anchor: "south", lab(size: 8pt, fill: c.sub)[拡大])
  let s2 = 0.18
  let o2 = (5.75, -1.45)
  let q2 = chain(100, 10deg, s2, o2)
  for i in range(36) {
    let (u, v) = (q2.at(i), q2.at(i + 1))
    line(u, (u.at(0) + 0.8 * (v.at(0) - u.at(0)), u.at(1) + 0.8 * (v.at(1) - u.at(1))), stroke: 1.6pt + c.blue)
  }
  arr(o2, q2.last(), color: c.red, w: 1.2pt, s: 0.5)
  content((7.2, -0.45), anchor: "west", ml[36本で1周する。100本の先は\ 長さ約7.4、強さ約54])
})

// 図2.2：間隔 d の2枚の面。銅の例の角 θ = 21.7° で描く。下の面を通る波は、橙の2つの区間の分だけ長く進む
#let TH22 = 21.7deg
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let d = 1.55
  let th = TH22
  for yv in (0, -d) {
    line((-4.4, yv), (4.4, yv), stroke: 0.6pt + c.line)
    for i in range(-4, 5) { circle((i * 1.0, yv), radius: 0.09, fill: c.blue, stroke: none) }
  }
  let L = 4.0
  let u = (calc.cos(th), calc.sin(th))
  let ray = 1.0pt + c.ink
  for y0 in (0, -d) {
    line((-L * u.at(0), L * u.at(1) + y0), (0, y0), stroke: ray, mark: (end: "stealth", fill: c.ink, scale: 0.45))
    line((0, y0), (L * u.at(0), L * u.at(1) + y0), stroke: ray, mark: (end: "stealth", fill: c.ink, scale: 0.45))
  }
  let s = d * calc.sin(th)
  let f1 = (-s * u.at(0), -d + s * u.at(1))
  let f2 = (s * u.at(0), -d + s * u.at(1))
  line((0, 0), f1, stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  line((0, 0), f2, stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  line(f1, (0, -d), stroke: 2.6pt + c.orange)
  line((0, -d), f2, stroke: 2.6pt + c.orange)
  circle((0, 0), radius: 0.09, fill: c.blue, stroke: none)
  circle((0, -d), radius: 0.09, fill: c.blue, stroke: none)
  content((-0.62, -d + 0.42), anchor: "east", box(fill: white, inset: 1pt, lab(size: 8pt, fill: c.orange)[$d sin theta$]))
  content((0.62, -d + 0.42), anchor: "west", box(fill: white, inset: 1pt, lab(size: 8pt, fill: c.orange)[$d sin theta$]))
  // 面の間隔
  line((4.65, 0), (4.65, -d), stroke: 0.6pt + c.ink)
  for yv in (0, -d) { line((4.57, yv), (4.73, yv), stroke: 0.6pt + c.ink) }
  content((4.8, -d / 2), anchor: "west", lab(size: 8.5pt)[$d$])
  // 角 θ
  arc((0, 0), start: 180deg - th, stop: 180deg, radius: 1.35, anchor: "origin", stroke: 0.7pt + c.sub)
  content((-1.45, 0.24), anchor: "east", lab(size: 8.5pt)[$theta$])
  arc((0, 0), start: 0deg, stop: th, radius: 1.35, anchor: "origin", stroke: 0.7pt + c.sub)
  content((1.45, 0.24), anchor: "west", lab(size: 8.5pt)[$theta$])
  // まっすぐ進んだ向きと、曲がった角 2θ
  let e = 2.6
  line((0, -d), (e * u.at(0), -d - e * u.at(1)), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"))
  arc((0, -d), start: -th, stop: th, radius: 2.0, anchor: "origin", stroke: 0.7pt + c.red)
  content((2.12, -d - 0.32), anchor: "west", box(fill: white, inset: 1pt, lab(size: 8pt, fill: c.red)[曲がった角 $2 theta$]))
  content((-4.0, 1.62), anchor: "south-west", lab(size: 8.5pt)[X線が入る])
  content((4.0, 1.62), anchor: "south-east", lab(size: 8.5pt)[この向きで、そろう])
})

// 図2.3：正方形の格子（間隔 a）に合った2つの波の山の線（緑）と、その波数ベクトルを点にした逆格子（紫、間隔 2π/a）
#let fig23 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.68
  let dots(ox) = for i in range(5) { for j in range(5) { circle((ox + i * s, j * s), radius: 0.05, fill: c.ink, stroke: none) } }
  let gst = 1pt + c.green
  // 波1：縦の線、間隔 a
  for i in range(5) { line((i * s, -0.22), (i * s, 4 * s + 0.22), stroke: gst) }
  dots(0)
  arr((2 * s, 2.5 * s), (3 * s + 0.35, 2.5 * s), color: c.green, w: 1.6pt, s: 0.55)
  content((2 * s, -0.42), anchor: "north", ml[波 (ア)\ 波長 $a$])
  // 波2：斜めの線 x + y = m、間隔 a/√2
  let o2 = 4.3
  for m in range(9) {
    let (xa, xb) = if m <= 4 { (0, m) } else { (m - 4, 4) }
    let e = 0.22
    line((o2 + xa * s - e, (m - xa) * s + e), (o2 + xb * s + e, (m - xb) * s - e), stroke: gst)
  }
  dots(o2)
  arr((o2 + 2 * s, 2 * s), (o2 + 3.3 * s, 3.3 * s), color: c.green, w: 1.6pt, s: 0.55)
  content((o2 + 2 * s, -0.42), anchor: "north", ml[波 (イ)\ 波長 $a \/ sqrt(2)$])
  // 逆格子
  let ox = 10.9
  let oy = 2 * s
  let g = 0.95
  line((ox - 1.75, oy), (ox + 2.05, oy), stroke: axst, mark: axmk)
  line((ox, oy - 1.55), (ox, oy + 1.75), stroke: axst, mark: axmk)
  content((ox + 2.12, oy), anchor: "west", lab(size: 8pt, fill: c.sub)[$k_x$])
  content((ox, oy + 1.8), anchor: "south", lab(size: 8pt, fill: c.sub)[$k_y$])
  for i in range(-1, 2) { for j in range(-1, 2) { circle((ox + i * g, oy + j * g), radius: 0.075, fill: c.purple, stroke: none) } }
  arr((ox, oy), (ox + g - 0.05, oy), color: c.green, w: 1.6pt, s: 0.5)
  arr((ox, oy), (ox + g - 0.05, oy + g - 0.05), color: c.green, w: 1.6pt, s: 0.5)
  content((ox + g + 0.1, oy - 0.08), anchor: "north-west", lab(size: 8pt, fill: c.green)[(ア)])
  content((ox + g + 0.12, oy + g), anchor: "west", lab(size: 8pt, fill: c.green)[(イ)])
  line((ox - g, oy - g - 0.24), (ox, oy - g - 0.24), stroke: 0.6pt + c.ink, mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((ox - g / 2, oy - g - 0.3), anchor: "north", lab(size: 8pt)[$2 pi \/ a$])
  content((ox + 1.05, oy + 1.72), anchor: "south", lab(size: 8.5pt, fill: c.purple)[逆格子])
})

// ── 第3章 ─────────────────────────────────────────────
// 図3.1：1コマに右回り 330°（上）と、左回り 30°（下）。写真に写る印の位置は同じ
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 0.62
  let xs = (0, 3.1, 6.2)
  for (row, y, name, col) in ((0, 2.0, [右へ $330 degree$ ずつ], c.blue), (1, 0, [左へ $30 degree$ ずつ], c.orange)) {
    content((-1.25, y), anchor: "east", lab(size: 8.5pt, fill: col, name))
    for (n, x) in xs.enumerate() {
      let th = 90deg + n * 30deg
      circle((x, y), radius: R, fill: c.gray-l, stroke: 1.2pt + c.ink)
      circle((x, y), radius: 0.05, fill: c.ink, stroke: none)
      line((x, y), (x + R * calc.cos(th), y + R * calc.sin(th)), stroke: 0.8pt + c.ink)
      circle((x + R * calc.cos(th), y + R * calc.sin(th)), radius: 0.1, fill: c.red, stroke: none)
      if n > 0 {
        let prev = th - 30deg
        if row == 0 {
          arc((x, y), start: prev, stop: prev - 330deg + 6deg, radius: 0.84, anchor: "origin", stroke: 1pt + col, mark: (end: "stealth", fill: col, scale: 0.45))
        } else {
          arc((x, y), start: prev, stop: th, radius: 0.84, anchor: "origin", stroke: 1pt + col, mark: (end: "stealth", fill: col, scale: 0.45))
        }
      }
    }
  }
  for (n, x) in xs.enumerate() { content((x, -0.98), anchor: "north", lab(size: 8pt, fill: c.sub)[#{n + 1}コマめ]) }
})

// 図3.2：間隔 a の原子の列の上の2つの波。k = −0.7π/a（青の実線）と 1.3π/a（橙の破線）は、原子の場所（黒い点）で同じ値
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 1.35
  let A = 0.95
  let k1 = 1.3 * calc.pi
  let k2 = -0.7 * calc.pi
  line((-0.35, 0), (7 * a + 0.4, 0), stroke: 0.5pt + c.sub)
  curve(t => (t * a, A * calc.cos(k1 * t)), 0, 7, n: 400, stroke: (paint: c.orange, thickness: 1pt, dash: "dashed"))
  curve(t => (t * a, A * calc.cos(k2 * t)), 0, 7, n: 260, stroke: 1.2pt + c.blue)
  for i in range(8) {
    let y = A * calc.cos(k1 * i)
    line((i * a, 0), (i * a, y), stroke: 0.6pt + c.ink)
    circle((i * a, y), radius: 0.085, fill: c.ink, stroke: none)
  }
  for (i, t, p) in ((0, [$1$], (0.14, 0.12)), (1, [$-0.59$], (-0.14, -0.2)), (2, [$-0.31$], (0.12, -0.24)), (3, [$0.95$], (0.16, 0.1))) {
    let y = A * calc.cos(k1 * i)
    content((i * a + p.at(0), y + p.at(1)), anchor: if i == 1 { "east" } else { "west" }, box(fill: white.transparentize(15%), inset: 0.8pt, lab(size: 8pt, t)))
  }
  line((5 * a, -1.25), (6 * a, -1.25), stroke: 0.6pt + c.ink, mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((5.5 * a, -1.31), anchor: "north", lab(size: 8pt)[$a$])
  content((7 * a + 0.5, 0.45), anchor: "west", lab(size: 8pt, fill: c.orange)[$k = 1.3 pi \/ a$])
  content((7 * a + 0.5, -0.45), anchor: "west", lab(size: 8pt, fill: c.blue)[$k = -0.7 pi \/ a$])
})


// 図3.3：左は原子の位置、右は隣同士の位相差。端は同じ1点。
#let fig33 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let r = 1.08
  let p(x, a, f: 1) = (x + f * r * calc.cos(a), f * r * calc.sin(a))
  for (x, title) in ((0, [原子の位置]), (6.8, [位相差])) {
    circle((x, 0), radius: r, stroke: 0.85pt + c.line)
    content((x, 0), lab(title, fill: c.sub))
  }
  for k in range(6) {
    let a = 60deg * k
    circle(p(0, a), radius: 0.133, fill: c.blue, stroke: none)
    content(p(0, a, f: 1.44), lab(fill: c.blue)[#(k + 1)])
    let q = p(6.8, a)
    let col = if k == 3 { c.red } else { c.purple }
    circle(q, radius: 0.088, fill: col, stroke: none)
    if k == 3 {
      content((5.48, 0), anchor: "east", lab(fill: col)[180° と −180°])
    } else {
      let n = if k > 3 { k - 6 } else { k }
      content(p(6.8, a, f: 1.57), lab(fill: col)[$#(60 * n) degree$])
    }
  }
  arc((6.8, 0), start: 6deg, stop: 54deg, radius: r, anchor: "origin", stroke: 1.12pt + c.purple, mark: (end: "stealth", fill: c.purple, scale: 0.43))
})

// 図3.4：正方形の逆格子（間隔 g = 2π/a）で、原点とまわりの点を結ぶ線の垂直二等分線を引く。囲まれた正方形がゾーン
#let fig34 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let g = 1.75
  let h = g / 2
  let R = 1.18 * g
  rect((-h, -h), (h, h), fill: c.blue.lighten(78%), stroke: 1.1pt + c.blue)
  for x in (-h, h) {
    line((x, -R), (x, R), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
    line((-R, x), (R, x), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  }
  arr((0, 0), (g - 0.06, 0), color: c.green, w: 1.5pt, s: 0.5)
  for i in (-1, 0, 1) { for j in (-1, 0, 1) { circle((i * g, j * g), radius: 0.075, fill: c.purple, stroke: none) } }
  content((g * 0.72, -0.1), anchor: "north", lab(size: 8.5pt, fill: c.green)[$bold(G)$])
  // 端の上の点と、2つの等しい距離
  let K = (h, 0.55 * h)
  line((0, 0), K, stroke: 1.2pt + c.orange)
  line((g, 0), K, stroke: 1.2pt + c.orange)
  circle(K, radius: 0.07, fill: c.ink, stroke: none)
  content((-0.1, -0.08), anchor: "north-east", lab(size: 8pt)[O])
  content((-0.43 * g, 0.36 * g), anchor: "west", lab(size: 8.5pt, fill: c.blue)[ゾーン])
  // 右の説明
  line((K.at(0) + 0.1, K.at(1) + 0.03), (g + 0.95, K.at(1) + 0.42), stroke: 0.5pt + c.sub)
  content((g + 1.02, K.at(1) + 0.42), anchor: "west", { set par(leading: 0.55em, first-line-indent: 0em); text(size: 8.5pt)[端の波数 $bold(k)$ は、原点 O からも、\ となりの点 $bold(G)$ からも、等しい距離]})
  content((g + 1.02, -0.5), anchor: "west", { set par(leading: 0.55em, first-line-indent: 0em); text(size: 8.5pt)[破線：原点とまわりの点の\ ちょうどまん中を通る線]})
})

// ── 第4章 ─────────────────────────────────────────────
// 図4.1：となりとの位相のずれ 60°・120°・180° の波。まん中の原子はずれ1（山）。両どなりとの差 1 − cos δ が 0.5・1.5・2
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 0.74
  let A = 0.5
  for (row, dl, t, w) in ((0, 60deg, [0.5], [波長 $6 a$]), (1, 120deg, [1.5], [波長 $3 a$]), (2, 180deg, [2], [波長 $2 a$])) {
    let y0 = -row * 1.75
    line((-6.35 * a, y0), (6.35 * a, y0), stroke: (paint: c.line, thickness: 0.6pt, dash: "dotted"))
    let P(i) = (i * a, y0 + A * calc.cos(i * dl))
    line(..range(-6, 7).map(P), stroke: 0.7pt + c.sub)
    for i in range(-6, 7) { circle(P(i), radius: 0.095, fill: if i == 0 { c.blue } else { c.blue.lighten(45%) }, stroke: none) }
    // となりとの差（赤）
    let yn = y0 + A * calc.cos(dl)
    line((0, yn), (a + 0.05, yn), stroke: (paint: c.red, thickness: 0.4pt, dash: "dotted"))
    line((0, yn), (-a - 0.05, yn), stroke: (paint: c.red, thickness: 0.4pt, dash: "dotted"))
    arr((0, y0 + A - 0.1), (0, yn), color: c.red, w: 1.3pt, s: 0.42)
    content((-6.6 * a, y0), anchor: "east", ml[#calc.round(dl.deg())$degree$\ #text(fill: c.sub, w)])
    content((6.6 * a, y0), anchor: "west", ml(fill: c.red)[となりとの差\ #t])
  }
})

// 図4.2：ω/ω_max = |sin(ka/2)|（0 ≤ k ≤ π/a）。破線は音の直線（傾き π/2）。原点から右への接線と ka = 60°、120°、180° の接線（橙）
#let F42(x) = calc.sin(x * calc.pi / 2)
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (6.0, 2.7)
  line((-0.2, 0), (1.12 * sx, 0), stroke: axst, mark: axmk)
  line((0, -0.1), (0, 1.22 * sy), stroke: axst, mark: axmk)
  content((1.12 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[波数 $k$])
  content((0, 1.22 * sy + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[$omega \/ omega_"max"$])
  line((sx, 0), (sx, 1.18 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  fplot(x => calc.pi / 2 * x, 0, 0.75, sx: sx, sy: sy, n: 2, stroke: (paint: c.ink, thickness: 0.8pt, dash: "dashed"))
  content((0.62 * sx - 0.1, 1.07 * sy), anchor: "east", lab(size: 8pt)[音の直線])
  fplot(F42, 0, 1, sx: sx, sy: sy, n: 120, stroke: 1.65pt + c.blue)
  // 原点は右側からの傾き。端での接線と同じ横幅で比べる。
  line((0, 0), (0.25 * sx, calc.pi / 8 * sy), stroke: 1.25pt + c.orange)
  circle((0, 0), radius: 0.075, fill: c.blue, stroke: none)
  content((0, -0.13), anchor: "north", lab(fill: c.sub)[0])
  for (y, t) in ((2.96, [中央から右へ]), (1.36, [ゾーンの端])) {
    content((10.9, y), lab(t))
  }
  for (y, m, t) in ((2.02, calc.pi / 2, [音速]), (0.55, 0, [速さ 0])) {
    let dy = 0.23 * sy * m / sx
    line((9.38, y - 3 * dy), (10.76, y + 3 * dy), stroke: 1.35pt + c.orange)
    circle((10.07, y), radius: 0.07, fill: c.blue, stroke: none)
    content((11.06, y), anchor: "west", lab(fill: c.orange, t))
  }
  for (x, name, v, g) in ((1 / 3, [$pi \/ (3 a)$], [0.50], [0.87]), (2 / 3, [$2 pi \/ (3 a)$], [0.87], [0.50]), (1, [$pi \/ a$], [1.00], [0])) {
    let y = F42(x)
    let m = calc.pi / 2 * calc.cos(x * calc.pi / 2)
    let e = 0.125
    line(((x - e) * sx, (y - m * e) * sy), ((x + e) * sx, (y + m * e) * sy), stroke: 1.8pt + c.orange)
    circle((x * sx, y * sy), radius: 0.075, fill: c.blue, stroke: none)
    line((x * sx, -0.06), (x * sx, 0.06), stroke: axst)
    content((x * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub, name))
    content((x * sx + 0.12, y * sy - 0.2), anchor: "north-west", lab(size: 8pt, fill: c.orange)[速さ #g])
  }
  for v in (0.5, 1) {
    line((-0.06, v * sy), (0.06, v * sy), stroke: axst)
    content((-0.12, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[#if v == 1 [1] else [0.5]])
  }
  content((sx + 0.95, 1.0 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[ゾーンの端])
})

// 図4.3：M1 = 2 M2 の列。左：k ≈ 0 での2つの動き方。右：分散関係（単位 √(C/M2)）。
// 音響 ω² = (3 − √(9 − 8s²))/2、光学 ω² = (3 + √(9 − 8s²))/2、s = sin(ka/2)。k = 0 で 0 と √3、端で 1 と √2
#let AC(x) = calc.sqrt((3 - calc.sqrt(9 - 8 * calc.pow(calc.sin(x * calc.pi / 2), 2))) / 2)
#let OP(x) = calc.sqrt((3 + calc.sqrt(9 - 8 * calc.pow(calc.sin(x * calc.pi / 2), 2))) / 2)
#let spring43(x1, x2, y) = {
  let n = 6
  let s0 = x1 + 0.24 * (x2 - x1)
  let s1 = x2 - 0.2 * (x2 - x1)
  let pts = ((x1, y), (s0, y))
  for i in range(n) { pts.push((s0 + (s1 - s0) * (i + 0.5) / n, y + (if calc.rem(i, 2) == 0 { 0.08 } else { -0.08 }))) }
  pts.push((s1, y))
  pts.push((x2, y))
  cetz.draw.line(..pts, stroke: 0.6pt + c.sub)
}
#let fig43 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let dx = 0.95
  for (y, opp, name, col) in ((2.35, true, [光学モード：組の中で、逆向きに], c.orange), (0.65, false, [音響モード：いっしょに], c.blue)) {
    for i in range(5) { spring43(i * dx, (i + 1) * dx, y) }
    for i in range(6) {
      let x = i * dx
      let heavy = calc.rem(i, 2) == 0
      if heavy { circle((x, y), radius: 0.17, fill: c.blue.lighten(20%), stroke: none) } else { circle((x, y), radius: 0.11, fill: c.orange, stroke: none) }
      let v = if heavy { 0.26 } else if opp { -0.52 } else { 0.26 }
      arr((x, y + 0.32), (x + v, y + 0.32), color: c.ink, w: 1pt, s: 0.38)
    }
    content((2.5 * dx, y + 0.55), anchor: "south", lab(size: 8.5pt, fill: col, name))
  }
  // 分散関係
  let ox = 9.0
  let (sx, sy) = (1.75, 1.55)
  let P(x, y) = (ox + x * sx, y * sy)
  rect(P(-1, 1), P(1, calc.sqrt(2)), fill: c.sub.lighten(78%), stroke: none)
  line((ox - sx - 0.3, 0), (ox + sx + 0.35, 0), stroke: axst, mark: axmk)
  line((ox, -0.1), (ox, 2.0 * sy), stroke: axst, mark: axmk)
  content((ox + sx + 0.42, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$k$])
  content((ox, 2.0 * sy + 0.04), anchor: "south", lab(size: 8pt, fill: c.sub)[$omega$])
  curve(x => P(x, AC(x)), -1, 1, n: 120, stroke: 1.4pt + c.blue)
  curve(x => P(x, OP(x)), -1, 1, n: 120, stroke: 1.4pt + c.orange)
  for (x, s) in ((-1, [$-pi \/ a$]), (1, [$pi \/ a$])) {
    line(P(x, 0), P(x, 1.85), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
    content((ox + x * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub, s))
  }
  content(P(0.52, 1.2), lab(size: 8pt)[波がない])
  content((ox + sx + 0.15, 0.93 * sy), anchor: "west", ml(fill: c.blue)[重い原子だけが\ ゆれる（1）])
  content((ox + sx + 0.15, 1.52 * sy), anchor: "west", ml(fill: c.orange)[軽い原子だけが\ ゆれる（1.41）])
})

// ── 第5章 ─────────────────────────────────────────────
// 図5.1：24個の原子の輪。許される波数の点（青）の上に積んだ丸が、その波のフォノンの数（平均に近い、ある瞬間の例）。
// ω = ω_max |sin(πm/24)|、ħω_max = 31 meV。左 300 K、右 50 K
#let OCC-W = (0, 6, 3, 2, 1, 1, 0, 1, 0, 1, 0, 1, 0)   // m = 0, 1, …, 12（右向き）
#let OCC-WL = (0, 5, 2, 1, 2, 0, 1, 1, 1, 0, 0, 0)     // m = 0, −1, …, −11（左向き）
#let OCC-C = (0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)
#let OCC-CL = (0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (2.75, 1.7)
  let f(x) = calc.abs(calc.sin(x * calc.pi / 2))
  for (ox, w, wl, name) in ((0, OCC-W, OCC-WL, [室温（300 K）]), (7.3, OCC-C, OCC-CL, [冷やす（50 K）])) {
    line((ox - sx - 0.25, 0), (ox + sx + 0.3, 0), stroke: axst, mark: axmk)
    line((ox, -0.1), (ox, 1.45 * sy), stroke: axst, mark: axmk)
    content((ox + sx + 0.36, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$k$])
    content((ox, 1.45 * sy + 0.04), anchor: "south", lab(size: 8pt, fill: c.sub)[$omega$])
    curve(x => (ox + x * sx, f(x) * sy), -1, 1, n: 120, stroke: 0.8pt + c.blue.lighten(35%))
    for m in range(-11, 13) {
      let x = m / 12
      let p = (ox + x * sx, f(x) * sy)
      circle(p, radius: 0.045, fill: c.blue, stroke: none)
      let n = if m >= 0 { w.at(m) } else { wl.at(-m) }
      for j in range(n) { circle((p.at(0), p.at(1) + 0.17 + j * 0.17), radius: 0.07, fill: c.orange-l, stroke: 0.8pt + c.orange) }
    }
    for (x, s) in ((-1, [$-pi \/ a$]), (1, [$pi \/ a$])) { content((ox + x * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub, s)) }
    content((ox - sx, 1.52 * sy), anchor: "west", lab(size: 8.5pt, name))
  }
})

// 図5.2：正方形のゾーンの中での波数の足し算（単位 π/a）。左 (0.3,0.5) + (0.4,−0.25) = (0.7,0.25)。右 (0.7,0.1) + (0.6,0.3) = (1.3,0.4) → (−0.7,0.4)
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.45
  let panel(ox, q1, q2, um, name) = {
    rect((ox - s, -s), (ox + s, s), fill: c.blue.lighten(86%), stroke: 0.8pt + c.blue)
    line((ox - 1.15 * s, 0), (ox + 1.6 * s, 0), stroke: 0.4pt + c.sub, mark: axmk)
    line((ox, -1.12 * s), (ox, 1.12 * s), stroke: 0.4pt + c.sub)
    let O = (ox, 0)
    let Q(p) = (ox + p.at(0) * s, p.at(1) * s)
    let sum = (q1.at(0) + q2.at(0), q1.at(1) + q2.at(1))
    let q3 = if um { (sum.at(0) - 2, sum.at(1)) } else { sum }
    if um { arr(Q(sum), Q(q3), color: c.green, w: 1pt, s: 0.5) }
    arr(O, Q(q1), color: c.blue, w: 1.3pt, s: 0.5)
    arr(Q(q1), Q(sum), color: c.blue, w: 1.3pt, s: 0.5)
    arr(O, Q(q3), color: c.orange, w: 1.8pt, s: 0.55)
    content((ox - 0.95 * s, -0.94 * s), anchor: "south-west", lab(size: 8pt, fill: c.blue)[ゾーン])
    content((ox, -1.2 * s), anchor: "north", lab(size: 8.5pt, name))
  }
  let (a1, a2) = ((0.3, 0.5), (0.4, -0.25))
  panel(0, a1, a2, false, [中におさまる：$0.3 + 0.4 = 0.7$])
  content((0.15 * s - 0.06, 0.25 * s + 0.08), anchor: "south-east", lab(size: 8pt, fill: c.blue)[$bold(q)_1$])
  content((0.5 * s + 0.05, 0.38 * s + 0.05), anchor: "south-west", lab(size: 8pt, fill: c.blue)[$bold(q)_2$])
  content((0.5 * s, -0.05), anchor: "north", lab(size: 8pt, fill: c.orange)[$bold(q)_3$])
  let ox = 7.0
  panel(ox, (0.7, 0.1), (0.6, 0.3), true, [はみ出す：$0.7 + 0.6 = 1.3$、もどって $-0.7$])
  content((ox + 0.4 * s, 0.03 * s - 0.08), anchor: "north", lab(size: 8pt, fill: c.blue)[$bold(q)_1$])
  content((ox + 1.08 * s + 0.08, 0.2 * s + 0.02), anchor: "north-west", lab(size: 8pt, fill: c.blue)[$bold(q)_2$])
  content((ox + 0.22 * s, 0.4 * s + 0.07), anchor: "south", lab(size: 8pt, fill: c.green)[$bold(G)$ だけもどす])
  content((ox - 0.42 * s, 0.2 * s - 0.06), anchor: "north-east", lab(size: 8pt, fill: c.orange)[$bold(q)_3$])
})

// ── 第6章 ─────────────────────────────────────────────
// 図6.1：食塩（左）とアルゴン（右、縦を40倍に拡大）のエネルギーの谷。原子（イオン）1つあたり、ばらばらのとき（食塩はイオン）を0とする。
// 食塩 u(r)/2、u = −A/r + B/r^7.8（A = 1.7476 × 1.440 eV·nm、r0 = 0.282 nm）。アルゴン 2ε(A12 (σ/R)^12 − A6 (σ/R)^6)（ε = 0.0104 eV、σ = 0.340 nm）
#let AS = 1.7476 * 1.440
#let NS = 7.8
#let RS = 0.282
#let BS = AS * calc.pow(RS, NS - 1) / NS
#let US(r) = (-AS / r + BS / calc.pow(r, NS)) / 2
#let UA(R) = 2 * 0.0104 * (12.1319 * calc.pow(0.340 / R, 12) - 14.4539 * calc.pow(0.340 / R, 6))
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 11.0
  let x0 = 0.2
  let X(r) = (r - x0) * sx
  let axes61(ox, sy, ylab) = {
    line((ox, 0), (ox + X(0.665), 0), stroke: axst, mark: axmk)
    line((ox, -4.6 * 0.62), (ox, 1.7 * 0.62), stroke: axst, mark: axmk)
    content((ox + X(0.665) + 0.05, -0.02), anchor: "west", lab(size: 8pt, fill: c.sub)[距離])
    content((ox - 0.45, 1.7 * 0.62 + 0.05), anchor: "south-west", lab(size: 8pt, fill: c.sub)[エネルギー（eV）])
    for (r, t) in ((0.3, [0.3]), (0.4, [0.4]), (0.5, [0.5]), (0.6, [0.6 nm])) {
      line((ox + X(r), -0.05), (ox + X(r), 0.05), stroke: axst)
      content((ox + X(r), 0.1), anchor: "south", lab(size: 8pt, fill: c.sub, t))
    }
  }
  // 左：同じ目盛り
  let sy = 0.62
  axes61(0, sy, none)
  for v in (-2, -4) {
    line((-0.05, v * sy), (0.05, v * sy), stroke: axst)
    content((-0.12, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#v$])
  }
  curve(r => (X(r), US(r) * sy), 0.2125, 0.63, n: 160, stroke: 1.4pt + c.orange)
  curve(r => (X(r), UA(r) * sy), 0.322, 0.63, n: 100, stroke: 1.4pt + c.blue)
  content((X(0.40), US(0.40) * sy - 0.12), anchor: "north-west", lab(size: 8.5pt, fill: c.orange)[食塩])
  content((X(0.47), -0.13), anchor: "north-west", lab(size: 8.5pt, fill: c.blue)[アルゴン])
  // 右：アルゴンだけ、縦を40倍
  let ox = 7.3
  let sa = sy * 40
  axes61(ox, sa, none)
  for (v, t) in ((-0.05, [$-0.05$]), (-0.1, [$-0.1$])) {
    line((ox - 0.05, v * sa), (ox + 0.05, v * sa), stroke: axst)
    content((ox - 0.12, v * sa), anchor: "east", lab(size: 8pt, fill: c.sub, t))
  }
  curve(r => (ox + X(r), UA(r) * sa), 0.3275, 0.63, n: 160, stroke: 1.4pt + c.blue)
  content((ox + X(0.44), UA(0.42) * sa - 0.1), anchor: "north-west", lab(size: 8.5pt, fill: c.blue)[アルゴン（縦を40倍に拡大）])
})

// 図6.2：1列に交互に並ぶイオン（上）と、両どなりから順に足した和 2(1 − 1/2 + 1/3 − …)（下）。行き先は 2 ln 2 = 1.386
#let S62(n) = {
  let s = 0
  for j in range(1, n + 1) { s += (if calc.rem(j, 2) == 1 { 2 / j } else { -2 / j }) }
  s
}
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let d = 0.98
  let y0 = 3.35
  let xc = 5.4
  line((xc - 4.5 * d, y0), (xc + 4.5 * d, y0), stroke: 0.5pt + c.line)
  for j in range(-4, 5) {
    let x = xc + j * d
    let pos = calc.rem(calc.abs(j), 2) == 0
    circle((x, y0), radius: 0.2, fill: if pos { c.orange } else { c.blue }, stroke: none)
    line((x - 0.1, y0), (x + 0.1, y0), stroke: 1.3pt + white)
    if pos { line((x, y0 - 0.1), (x, y0 + 0.1), stroke: 1.3pt + white) }
  }
  circle((xc, y0), radius: 0.29, fill: none, stroke: 1pt + c.ink)
  for (j, t) in ((1, [$2$]), (2, [$2\/2$]), (3, [$2\/3$]), (4, [$2\/4$])) {
    content((xc + j * d, y0 - 0.32), anchor: "north", lab(size: 8pt, fill: if calc.rem(j, 2) == 1 { c.blue } else { c.orange }, if calc.rem(j, 2) == 1 [$+$#t] else [$-$#t]))
  }
  content((xc - 4.5 * d - 0.15, y0), anchor: "east", lab(size: 8pt, fill: c.sub)[イオンの列])
  // 和
  let (sx, sy) = (0.52, 1.35)
  let yb = 0.8
  let P(n, v) = (0.3 + n * sx, (v - yb) * sy)
  line((0.3, 0), P(20.6, yb), stroke: axst, mark: axmk)
  line((0.3, 0), (0.3, (2.18 - yb) * sy), stroke: axst, mark: axmk)
  content((P(20.6, yb).at(0) + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[何番めの隣まで])
  content((0.3, (2.18 - yb) * sy + 0.04), anchor: "south", lab(size: 8pt, fill: c.sub)[足した値])
  for n in (1, 5, 10, 15, 20) {
    line((P(n, 0).at(0), -0.05), (P(n, 0).at(0), 0.05), stroke: axst)
    content((P(n, 0).at(0), -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[#n])
  }
  for v in (1, 2) { line((0.25, (v - yb) * sy), (0.35, (v - yb) * sy), stroke: axst); content((0.18, (v - yb) * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[#v]) }
  let lim = 2 * calc.ln(2)
  line(P(0, lim), P(20.4, lim), stroke: (paint: c.green, thickness: 0.9pt, dash: "dashed"))
  content((P(20.4, lim).at(0) + 0.1, P(0, lim).at(1)), anchor: "west", lab(size: 8pt, fill: c.green)[$2 ln 2 approx 1.39$])
  line(..range(1, 21).map(n => P(n, S62(n))), stroke: 0.9pt + c.sub)
  for n in range(1, 21) { circle(P(n, S62(n)), radius: 0.06, fill: c.ink, stroke: none) }
  for (n, t, an, dy) in ((1, [2], "west", 0.02), (2, [1], "north", -0.1), (3, [1.67], "south", 0.08), (4, [1.17], "north", -0.1)) {
    let p = P(n, S62(n))
    content((p.at(0) + (if n == 1 { 0.12 } else { 0 }), p.at(1) + dy), anchor: an, lab(size: 8pt, t))
  }
})
