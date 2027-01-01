// 読み物 第47巻の図（CeTZ）
// 曲線と点はすべて式から描く。式と、図に書いた数は checks/check_r47.py で確かめる。
// 色の意味（章をまたいで変えない）：
//   灰＝目盛り（網・座標の線）、青＝中心から外へ向かう道・変位・まっすぐな道（測地線）、
//   橙＝横へ回る向き・円・緯線、緑＝風と流れ・運ばれる矢印、紫＝気温（等温線）、赤＝差・ずれ・回った角。
// 本編 第47巻の図と違うところ：本編の図1.2 は等高線が緑、図7.2 は戻った矢印が橙、図8.2 は接する直線が青・面が橙。
//   ここでは緑を「運ばれる矢印」、橙を「円」にとっておくため、等温線を紫、戻った矢印を緑の破線、接する平面を灰、面を青にした。
// 章のファイルからは、使う図の名前だけを import する（companion.typ の部品を上書きしないように）。

#import "@preview/cetz:0.5.3"
#import "/template/common/physics.typ": c
#import "/template/common/figs.typ": arr, curve
// 図の中の文字。2行になるときの行のあいだを詰める
#let lab(body, size: 8.5pt, fill: c.ink) = { set par(leading: 0.5em, justify: false, first-line-indent: 0em); text(size: size, fill: fill, body) }

// ── 小さな部品 ─────────────────────────────────────
#let dot(p, col: c.ink, r: 0.055) = cetz.draw.circle(p, radius: r, fill: col, stroke: none)
// 破線の矢印（矢じりは実線）
#let darr(a, b, color: c.green, w: 1.3pt, s: 0.5) = cetz.draw.line(
  a, b, stroke: (paint: color, thickness: w, dash: "dashed"), mark: (end: "stealth", fill: color, scale: s, stroke: (paint: color, thickness: w, dash: none)),
)
// 球面の点（北極からの角 t、東へ測る角 p）を、北極が手前に来るように tilt だけ傾けて正射影する。
// 返す値は（横, 縦, 奥行き）。奥行きが0以下の点が見える側
#let sph(a, tilt, t, p) = {
  let X = a * calc.sin(t) * calc.cos(p)
  let Y = a * calc.sin(t) * calc.sin(p)
  let Z = a * calc.cos(t)
  (X, Y * calc.sin(tilt) + Z * calc.cos(tilt), Y * calc.cos(tilt) - Z * calc.sin(tilt))
}
// ふつうの点 (X, Y, Z) の正射影（sph と同じ傾け方）
#let proj3(tilt, X, Y, Z) = (X, Y * calc.sin(tilt) + Z * calc.cos(tilt))
// 点の列を、見える側は実線、裏側は破線で描く
#let visline(pts, front, back) = {
  import cetz.draw: *
  for k in range(pts.len() - 1) {
    let (p1, p2) = (pts.at(k), pts.at(k + 1))
    if p1.at(2) <= 0.001 and p2.at(2) <= 0.001 {
      line((p1.at(0), p1.at(1)), (p2.at(0), p2.at(1)), stroke: front)
    } else if back != none {
      line((p1.at(0), p1.at(1)), (p2.at(0), p2.at(1)), stroke: back)
    }
  }
}

// ── 見取り図（はじめに 図0.1、おわりに 図0.2）─────────────────
#let map-draw(route: false) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let node(p, w, body, col, fc, hh: 0.55) = {
    rect((p.at(0) - w, p.at(1) - hh), (p.at(0) + w, p.at(1) + hh), radius: 0.12, fill: fc, stroke: (paint: col, thickness: 1pt))
    content(p, align(center, { set par(leading: 0.45em, first-line-indent: 0em); text(size: 9pt, weight: "bold", fill: col, body) }))
  }
  let (yt, yb) = (2.55, 0)
  // 上の段と下の段の帯
  rect((0, yt - 0.85), (14.1, yt + 1.25), fill: c.gray-l, stroke: none, radius: 0.1)
  content((0.15, yt + 1.12), anchor: "north-west", lab(size: 8.5pt, fill: c.sub)[目盛りを変えると、変わるもの])
  rect((0, yb - 1.9), (14.1, yb + 0.85), fill: white, stroke: (paint: c.line, thickness: 0.7pt), radius: 0.1)
  content((0.15, yb - 1.78), anchor: "south-west", lab(size: 8.5pt, fill: c.sub)[目盛りを変えても、変わらないもの])
  let N = (1.35, yt)
  let G = (4.25, yt)
  let H = (8.1, yt)
  let S = (1.35, yb)
  let L = (4.25, yb)
  let M = (8.1, yb)
  let K = (10.55, yb)
  let R = (13.05, yb)
  let st = (paint: c.sub, thickness: 0.8pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  if route {
    let rt = (paint: c.purple.transparentize(50%), thickness: 5pt, cap: "round")
    line((1.35, yt - 0.6), (1.35, yb + 0.68), stroke: rt)
    line((4.25, yt - 0.6), (4.25, yb + 0.68), stroke: rt)
    line((5.42, yt), (6.6, yt), stroke: rt)
    line((8.1, yt - 0.6), (8.1, yb + 0.68), stroke: rt)
    line((9.03, yb), (9.6, yb), stroke: rt)
    line((11.42, yb), (12.02, yb), stroke: rt)
    bezier((4.6, yb - 0.62), (10.35, yb - 0.68), (5.4, yb - 1.55), (9.55, yb - 1.55), stroke: rt)
  }
  node(N, 1.1, [成分\ $V^i$、$W_i$], c.sub, white)
  node(G, 1.1, [計量の表\ $g_(i j)$], c.sub, white)
  node(H, 1.42, [クリストッフェル\ 記号 $Gamma$], c.sub, white)
  node(S, 1.1, [矢印と勾配、\ かけた数], c.purple, c.purple-l)
  node(L, 1.1, [長さ・角度・\ 面積], c.blue, c.blue-l)
  node(M, 0.86, [まっすぐ\ （測地線）], c.blue, c.blue-l)
  node(K, 0.88, [曲がり\ $R^i""_(j k l)$、$K$], c.red, c.red-l)
  node(R, 0.95, [縮めた表\ $R_(j l)$、$R$], c.green, c.green-l)
  line((1.35, yt - 0.58), (1.35, yb + 0.6), stroke: st, mark: mk)
  content((1.45, (yt + yb) / 2 - 0.0), anchor: "west", lab(size: 8pt)[上と下を\ 組にする])
  line((4.25, yt - 0.58), (4.25, yb + 0.6), stroke: st, mark: mk)
  content((4.35, (yt + yb) / 2 - 0.0), anchor: "west", lab(size: 8pt)[長さに\ 直す])
  line((5.38, yt), (6.65, yt), stroke: st, mark: mk)
  content((6.02, yt + 0.1), anchor: "south", lab(size: 8pt)[場所での\ 変わり方])
  line((8.1, yt - 0.58), (8.1, yb + 0.6), stroke: st, mark: mk)
  content((8.2, (yt + yb) / 2 - 0.0), anchor: "west", lab(size: 8pt)[目盛りの分を足して、\ 本当の変化を見る])
  line((8.99, yb), (9.64, yb), stroke: st, mark: mk)
  content((9.3, yb + 0.14), anchor: "south", lab(size: 8pt)[1周])
  line((11.4, yb), (12.06, yb), stroke: st, mark: mk)
  content((11.85, yb - 0.72), anchor: "north", lab(size: 8pt)[足し合わせる])
  line((11.73, yb - 0.7), (11.73, yb - 0.1), stroke: (paint: c.sub, thickness: 0.4pt))
  bezier((4.6, yb - 0.6), (10.35, yb - 0.62), (5.4, yb - 1.55), (9.55, yb - 1.55), stroke: st)
  line((10.2, yb - 0.76), (10.37, yb - 0.6), stroke: st, mark: mk)
  content((7.4, yb - 1.42), anchor: "north", lab(size: 8pt)[小さな円の周を測る])
  if route {
    let tag(p, n) = {
      circle(p, radius: 0.2, fill: c.purple, stroke: none)
      content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
    }
    tag((1.0, 1.27), 1)
    tag((3.9, 1.27), 2)
    tag((6.02, 2.25), 3)
    tag((7.75, 1.27), 3)
    tag((7.3, -0.62), 4)
    tag((9.25, -0.36), 5)
    tag((11.8, 0.36), 6)
    tag((5.5, -1.3), 2)
    circle((10.55, 0), radius: (0.99, 0.7), stroke: (paint: c.red, thickness: 1.1pt, dash: "dashed"))
  }
})
#let figmap = map-draw(route: false)
#let figmap2 = map-draw(route: true)

// ── 第1章 ─────────────────────────────────────────────
// 図1.1：気球が真上へ 3 km 上がる。気温は 1 km あたり 6 ℃ 下がる（地面で 24 ℃）。
// 左は 1 km ごと、右は 500 m ごとの目盛り。等温線は 3 ℃ ごと（500 m ごと）
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.0
  let panel(ox, n, unit, d, drop) = {
    let u = 3 / n
    // 等温線（3 ℃ ごと）
    for k in range(7) {
      line((ox + 0.35, k * 0.5 * s), (ox + 2.6, k * 0.5 * s), stroke: (paint: c.purple, thickness: 0.8pt))
      if calc.rem(k, 2) == 0 {
        content((ox + 2.68, k * 0.5 * s), anchor: "west", lab(size: 8pt, fill: c.purple)[$#(24 - 3 * k)$ ℃])
      }
    }
    // 目盛り
    line((ox, -0.15), (ox, 3 * s + 0.35), stroke: (paint: c.sub, thickness: 0.8pt), mark: (end: "stealth", fill: c.sub, scale: 0.45))
    for k in range(n + 1) {
      line((ox - 0.09, k * u * s), (ox + 0.09, k * u * s), stroke: (paint: c.sub, thickness: 0.8pt))
      content((ox - 0.16, k * u * s), anchor: "east", lab(size: 8pt, fill: c.sub)[$#k$])
    }
    content((ox + 1.5, 3 * s + 0.4), anchor: "south", lab(size: 8.5pt)[#text(weight: "bold")[目盛りは #unit ごと]])
    // 変位
    arr((ox + 1.15, 0), (ox + 1.15, 3 * s), color: c.blue, w: 1.8pt, s: 0.7)
    content((ox + 1.5, -0.35), anchor: "north", lab(size: 8.5pt)[#text(fill: c.blue)[変位 $#n$]、#text(fill: c.purple)[1目盛りあたり $-#drop$ ℃]\ かけると、$#n times (-#drop) = -18$])
  }
  panel(0.6, 3, [1 km], 1, 6)
  panel(7.0, 6, [500 m], 0.5, 3)
})

// 図1.2：同じ矢印と同じ等温線に、2通りの網を重ねる。目盛り1つは 100 km。
// 気温は T = −2x + y（東へ1目盛りで 2 ℃ 下がり、北へ1目盛りで 1 ℃ 上がる）。矢印は (0,0) から (3,2)。
// 右の網は、横 (1,0) と斜め (1,1)。矢印は、横に1、斜めに2
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.05
  let (x0, x1, y0, y1) = (-0.6, 4.0, -0.6, 2.7)
  let gst = (paint: c.sub.lighten(45%), thickness: 0.6pt)
  let panel(ox, slant, title, l1, l2) = {
    let P(x, y) = (ox + x * s, y * s)
    // 網
    for k in range(0, 3) { line(P(x0, k), P(x1, k), stroke: gst) }
    if slant {
      for k in range(-3, 5) {
        // x − y = k の線を、枠の中だけ
        let ya = calc.max(y0, x0 - k)
        let yb = calc.min(y1, x1 - k)
        if yb > ya { line(P(ya + k, ya), P(yb + k, yb), stroke: gst) }
      }
    } else {
      for k in range(0, 5) { line(P(k, y0), P(k, y1), stroke: gst) }
    }
    // 等温線 −2x + y = k（1 ℃ ごと）
    for i in range(0, 7) {
      let k = 0.5 - i
      line(P((y0 - k) / 2, y0), P((y1 - k) / 2, y1), stroke: (paint: c.purple, thickness: 0.8pt, dash: "dashed"))
    }
    // 成分に分けた道
    let m = if slant { (1, 0) } else { (3, 0) }
    line(P(0, 0), P(..m), stroke: (paint: c.blue, thickness: 1pt))
    line(P(..m), P(3, 2), stroke: (paint: c.blue, thickness: 1pt))
    dot(P(0, 0), col: c.blue)
    dot(P(..m), col: c.blue, r: 0.045)
    arr(P(0, 0), P(3, 2), color: c.blue, w: 2pt, s: 0.75)
    content((ox + 1.7 * s, y1 * s + 0.15), anchor: "south", lab(size: 8.5pt)[#text(weight: "bold", title)])
    l1(P)
    l2(P)
  }
  let tag(p, a, body) = content(p, anchor: a, box(fill: white.transparentize(15%), inset: (x: 1.5pt, y: 1pt), lab(size: 8.5pt, fill: c.blue, body)))
  panel(0.6, false, [真四角の網],
    P => tag(P(1.5, -0.1), "north", [横に 3]),
    P => tag(P(3.12, 1), "west", [縦に 2]))
  panel(7.6, true, [ななめの網],
    P => tag(P(0.5, -0.1), "north", [横に 1]),
    P => tag(P(2.2, 0.85), "west", [ななめに 2]))
})

// ── 第2章 ─────────────────────────────────────────────
// 図2.1：極座標の網。中心から 1 m と 2 m の点で、外へ 0.4、横へ 0.4 だけ数字を増やす（横の長さは r × 0.4）。右に、その場所の表
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.5
  for rr in (1, 2) { arc((0, 0), start: 0deg, stop: 90deg, radius: rr * s, anchor: "origin", stroke: (paint: c.sub.lighten(45%), thickness: 0.6pt)) }
  for ang in (0deg, 30deg, 60deg, 90deg) { line((0, 0), (2.55 * s * calc.cos(ang), 2.55 * s * calc.sin(ang)), stroke: (paint: c.sub.lighten(45%), thickness: 0.6pt)) }
  dot((0, 0))
  content((-0.1, -0.05), anchor: "north-east", lab(size: 8pt)[中心])
  let d = 0.4
  let ph = 30deg
  for rr in (1, 2) {
    let P = (rr * s * calc.cos(ph), rr * s * calc.sin(ph))
    arr(P, (P.at(0) + d * s * calc.cos(ph), P.at(1) + d * s * calc.sin(ph)), color: c.blue, w: 1.5pt, s: 0.5)
    // 横へ 0.4 rad：円の弧に沿って
    let e = ph + 0.4 * 1rad
    arc((0, 0), start: ph, stop: e - 2deg / rr, radius: rr * s, anchor: "origin", stroke: (paint: c.orange, thickness: 1.5pt))
    arr((rr * s * calc.cos(e - 5deg / rr), rr * s * calc.sin(e - 5deg / rr)), (rr * s * calc.cos(e), rr * s * calc.sin(e)), color: c.orange, w: 1.5pt, s: 0.5)
    dot(P)
  }
  content((s * calc.cos(ph) + 0.02, s * calc.sin(ph) - 0.12), anchor: "north-west", lab(size: 8pt)[1 m])
  content((2 * s * calc.cos(ph) + 0.02, 2 * s * calc.sin(ph) - 0.12), anchor: "north-west", lab(size: 8pt)[2 m])
  // 表
  let table22(o, title, v) = {
    let (ox, oy) = o
    let (w, h) = (0.95, 0.55)
    content((ox + w, oy + 2 * h + 0.62), anchor: "south", lab(size: 8.5pt)[#text(weight: "bold", title)])
    content((ox + w / 2, oy + 2 * h + 0.08), anchor: "south", lab(size: 8.5pt, fill: c.blue)[外へ])
    content((ox + w * 1.5, oy + 2 * h + 0.08), anchor: "south", lab(size: 8.5pt, fill: c.orange)[横へ])
    content((ox - 0.1, oy + 1.5 * h), anchor: "east", lab(size: 8.5pt, fill: c.blue)[外へ])
    content((ox - 0.1, oy + 0.5 * h), anchor: "east", lab(size: 8.5pt, fill: c.orange)[横へ])
    for i in range(2) {
      for j in range(2) {
        rect((ox + j * w, oy + (1 - i) * h), (ox + (j + 1) * w, oy + (2 - i) * h), fill: if i == j { c.gray-l } else { white }, stroke: (paint: c.sub, thickness: 0.7pt))
        content((ox + (j + 0.5) * w, oy + (1.5 - i) * h), text(size: 10pt, weight: if v.at(i).at(j) == 4 { "bold" } else { "regular" }, fill: if v.at(i).at(j) == 4 { c.red } else { c.ink })[$#v.at(i).at(j)$])
      }
    }
  }
  table22((5.6, 1.1), [中心から 1 m の表], ((1, 0), (0, 1)))
  table22((9.3, 1.1), [中心から 2 m の表], ((1, 0), (0, 4)))
})

// 図2.2：球面の北極から赤道まで張ったひもと、赤道の円。右は、同じ長さのひもで平面に描いた円（同じ縮尺）
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 1.35
  let tilt = 24deg
  let cx = 1.6
  group({
    translate((cx, 0))
    circle((0, 0), radius: a, stroke: (paint: c.ink, thickness: 0.9pt), fill: c.gray-l)
    visline(range(0, 73).map(k => sph(a, tilt, 90deg, k * 5deg)), (paint: c.orange, thickness: 1.8pt), (paint: c.orange, thickness: 0.9pt, dash: "dashed"))
    let m = range(0, 19).map(k => { let q = sph(a, tilt, k * 5deg, 290deg); (q.at(0), q.at(1)) })
    line(..m, stroke: (paint: c.blue, thickness: 1.8pt))
    dot(m.first())
    content((m.first().at(0) + 0.05, a + 0.12), anchor: "south", lab(size: 8.5pt)[北極の杭])
    line((0.02, a + 0.12), m.first(), stroke: (paint: c.ink, thickness: 0.4pt))
    content((0, -a - 0.3), anchor: "north", lab(size: 8.5pt)[球面：ひもは#text(fill: c.blue)[赤道まで]\ 円の周は、ひもの #text(weight: "bold", fill: c.red)[4倍]])
  })
  let R = a * calc.pi / 2
  let px = 8.4
  let py = 0.45
  circle((px, py), radius: R, stroke: (paint: c.orange, thickness: 1.8pt))
  line((px, py), (px + R, py), stroke: (paint: c.blue, thickness: 1.8pt))
  dot((px, py))
  content((px, py + 0.1), anchor: "south", lab(size: 8.5pt)[杭])
  content((px + R / 2, py - 0.1), anchor: "north", lab(size: 8.5pt, fill: c.blue)[同じ長さ])
  content((px, -a - 0.45), anchor: "north", lab(size: 8.5pt)[平面：円の周は、ひもの #text(weight: "bold", fill: c.red)[6.28倍]])
})

// 図2.3：円柱（半径 b）の上に、面に沿ってひもの長さ ρ = 1.1b で描いた円と、切り開いた紙の上の円
#let fig23 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let b = 1.0
  let hh = 1.55
  let rho = 1.1
  let tilt = 18deg
  let P(w, z) = proj3(tilt, b * calc.sin(w / b * 1rad), -b * calc.cos(w / b * 1rad), z)
  let ell(z, t0, t1, st) = {
    let pts = range(0, 41).map(k => { let q = t0 + (t1 - t0) * k / 40; P(b * q / 1rad, z) })
    line(..pts, stroke: st)
  }
  let ink = (paint: c.ink, thickness: 0.9pt)
  ell(hh, -180deg, 180deg, ink)
  ell(-hh, -90deg, 90deg, ink)
  ell(-hh, 90deg, 270deg, (paint: c.line, thickness: 0.7pt, dash: "dashed"))
  line(P(-b * calc.pi / 2, -hh), P(-b * calc.pi / 2, hh), stroke: ink)
  line(P(b * calc.pi / 2, -hh), P(b * calc.pi / 2, hh), stroke: ink)
  let circ = range(0, 73).map(k => P(rho * calc.cos(k * 5deg), rho * calc.sin(k * 5deg)))
  line(..circ, stroke: (paint: c.orange, thickness: 1.8pt))
  line(..range(0, 21).map(k => P(rho * k / 20, 0)), stroke: (paint: c.blue, thickness: 1.8pt))
  dot(P(0, 0))
  // 切り開いた紙
  let ox = 7.1
  let W = calc.pi * b
  rect((ox - W, -hh), (ox + W, hh), stroke: ink, fill: c.gray-l)
  circle((ox, 0), radius: rho, stroke: (paint: c.orange, thickness: 1.8pt), fill: white)
  line((ox, 0), (ox + rho, 0), stroke: (paint: c.blue, thickness: 1.8pt))
  dot((ox, 0))
  arr((1.45, 0), (3.4, 0), color: c.sub, w: 0.9pt)
  content((2.42, 0.12), anchor: "south", lab(size: 8.5pt, fill: c.sub)[切り開く])
  content((ox + W + 0.15, 0), anchor: "west", lab(size: 8.5pt)[円の周は、\ ひもの\ #text(weight: "bold", fill: c.red)[6.28倍]])
})

// ── 第3章 ─────────────────────────────────────────────
// 図3.1 左：東へ吹く強さ1の風と、4つの場所の基準の矢印。位置は 1 m = 1.1 cm、矢印は 1 = 0.62 cm（e_φ の長さは r）
// 右は半径2での移動前後。成分の表示は小数第3位まで、角は実際の0.1 rad。
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.1
  let u = 0.62
  for rr in (1, 2) { circle((0, 0), radius: rr * s, stroke: (paint: c.sub.lighten(45%), thickness: 0.6pt)) }
  dot((0, 0), r: 0.045)
  content((0.07, -0.05), anchor: "north-west", lab(size: 8pt)[旗])
  for (r, ph, off) in ((2, 0deg, (0, -0.21)), (1, 90deg, (0, 0)), (2, 90deg, (0, 0)), (2, 180deg, (0, 0))) {
    let P = (r * s * calc.cos(ph), r * s * calc.sin(ph))
    let (co, si) = (calc.cos(ph), calc.sin(ph))
    arr(P, (P.at(0) + u * co, P.at(1) + u * si), color: c.blue, w: 1.2pt, s: 0.5)
    arr(P, (P.at(0) - u * r * si, P.at(1) + u * r * co), color: c.orange, w: 1.2pt, s: 0.5)
    arr((P.at(0) + off.at(0), P.at(1) + off.at(1)), (P.at(0) + u + off.at(0), P.at(1) + off.at(1)), color: c.green, w: 2pt, s: 0.6)
    dot(P)
  }
  let num(p, a, body) = content(p, anchor: a, box(fill: white, inset: 1.5pt, lab(size: 8.5pt, body)))
  num((2 * s + 0.72, 0), "west", [$(1, 0)$])
  num((0.68, 2 * s + 0.05), "west", [$(0, -1 \/ 2)$])
  num((0.68, s + 0.05), "west", [$(0, -1)$])
  num((-2 * s - 0.72, 0), "east", [$(-1, 0)$])
  content((2 * s + 0.12, 0.95), anchor: "west", lab(size: 8.5pt, fill: c.orange)[$bold(e)_phi$])
  content((2 * s + 0.42, 0.18), anchor: "south", lab(size: 8.5pt, fill: c.blue)[$bold(e)_r$])
  content((2 * s + 0.42, -0.35), anchor: "north", lab(size: 8.5pt, fill: c.green)[風])
  // 同じ東向きの風を1目盛り下に平行移動して描く
  for (x, ph, t, v) in ((5.1, 0rad, [移動前], [$(1, 0)$]), (8.1, 0.1rad, [移動後], [$(0.995, -0.050)$])) {
    let u = 1.14
    let (co, si) = (calc.cos(ph), calc.sin(ph))
    let y = -0.63
    arr((x, y), (x + u * co, y + u * si), color: c.blue, w: 1.4pt)
    arr((x, y), (x - 2 * u * si, y + 2 * u * co), color: c.orange, w: 1.4pt)
    dot((x, y))
    arr((x, y - 0.46), (x + u, y - 0.46), color: c.green, w: 1.8pt)
    content((x + 0.48, 2.11), lab(t))
    content((x + 0.48, -1.64), lab(v))
  }
  content((7.08, 0.57), lab(fill: c.sub)[0.1 rad])
  arr((6.44, 0.19), (7.59, 0.19), color: c.sub)
  content((7.08, -2.2), lab(fill: c.green)[風は東向きに 1 m/s])
})

// 図3.2：中心から広がる流れ。速さは 1/r。半径 1 m と 2 m の輪
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.95
  let u = 0.85
  for rr in (1, 2) { circle((0, 0), radius: rr * s, stroke: (paint: c.orange, thickness: 1.6pt)) }
  dot((0, 0), col: c.green, r: 0.09)
  for k in range(8) {
    let ang = k * 45deg + 22.5deg
    for rr in (1, 2) {
      let P = (rr * s * calc.cos(ang), rr * s * calc.sin(ang))
      arr(P, (P.at(0) + u / rr * calc.cos(ang), P.at(1) + u / rr * calc.sin(ang)), color: c.green, w: 1.6pt, s: 0.5)
    }
  }
  line((s * calc.cos(-60deg), s * calc.sin(-60deg)), (3.3, -1.1), stroke: (paint: c.orange, thickness: 0.5pt))
  line((2 * s * calc.cos(40deg), 2 * s * calc.sin(40deg)), (3.3, 1.1), stroke: (paint: c.orange, thickness: 0.5pt))
  content((3.4, 1.1), anchor: "west", lab(size: 8.5pt)[#text(fill: c.orange, weight: "bold")[半径 2 m の輪]\ 速さ $1 \/ 2$~m/s、周 $4 pi$ m\ 通る量は $(1 \/ 2) times 4 pi = 2 pi$ m²/s])
  content((3.4, -1.1), anchor: "west", lab(size: 8.5pt)[#text(fill: c.orange, weight: "bold")[半径 1 m の輪]\ 速さ 1 m/s、周 $2 pi$ m\ 通る量は $1 times 2 pi = 2 pi$ m²/s])
})

// ── 第4章 ─────────────────────────────────────────────
// 図4.1 左：北緯 60°（北極からの角 30°）で、経度が 180° ちがう2つの町。緯線の道（橙の破線）と、北極を越える道（青）。
// 右：真上から見たところ。緯線の道を進む人は、進む向きを左へ変え続けている
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 2.0
  let tilt = 52deg
  let gst = (paint: c.sub.lighten(45%), thickness: 0.5pt)
  circle((0, 0), radius: a, stroke: (paint: c.ink, thickness: 0.9pt), fill: c.gray-l)
  for t in (30deg, 60deg, 90deg) { visline(range(0, 73).map(k => sph(a, tilt, t, k * 5deg)), gst, none) }
  for p in range(0, 12) { visline(range(0, 19).map(k => sph(a, tilt, k * 5deg, p * 30deg)), gst, none) }
  let q(t, p) = { let v = sph(a, tilt, t, p); (v.at(0), v.at(1)) }
  line(..range(0, 37).map(k => q(30deg, 180deg + k * 5deg)), stroke: (paint: c.orange, thickness: 1.8pt, dash: "dashed"))
  line(..range(0, 13).map(k => q(30deg - k * 2.5deg, 180deg)), ..range(1, 13).map(k => q(k * 2.5deg, 0deg)), stroke: (paint: c.blue, thickness: 1.9pt))
  let N = q(0deg, 0deg)
  dot(N)
  content((N.at(0), N.at(1) + 0.08), anchor: "south", box(fill: c.gray-l, inset: (x: 1pt, y: 0.5pt), lab(size: 8pt)[北極]))
  dot(q(30deg, 180deg), r: 0.08)
  dot(q(30deg, 0deg), r: 0.08)
  content((q(30deg, 180deg).at(0) - 0.1, q(30deg, 180deg).at(1) + 0.02), anchor: "east", lab(size: 8.5pt)[A])
  content((q(30deg, 0deg).at(0) + 0.1, q(30deg, 0deg).at(1) + 0.02), anchor: "west", lab(size: 8.5pt)[B])
  // 右：真上から
  let cx = 6.4
  let R = 1.55
  circle((cx, 0), radius: R, stroke: gst)
  arc((cx, 0), start: 180deg, stop: 360deg, radius: R, anchor: "origin", stroke: (paint: c.orange, thickness: 1.8pt, dash: "dashed"))
  line((cx - R, 0), (cx + R, 0), stroke: (paint: c.blue, thickness: 1.9pt))
  for ang in (205deg, 250deg, 295deg) {
    let P = (cx + R * calc.cos(ang), R * calc.sin(ang))
    let d = ang + 90deg
    line(P, (P.at(0) + 0.95 * calc.cos(d), P.at(1) + 0.95 * calc.sin(d)), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dotted"))
    arr(P, (P.at(0) + 0.5 * calc.cos(d), P.at(1) + 0.5 * calc.sin(d)), color: c.orange, w: 1.5pt, s: 0.5)
  }
  dot((cx, 0))
  dot((cx - R, 0), r: 0.08)
  dot((cx + R, 0), r: 0.08)
  content((cx, 0.1), anchor: "south", lab(size: 8pt)[北極])
  content((cx - R - 0.12, 0), anchor: "east", lab(size: 8.5pt)[A])
  content((cx + R + 0.12, 0), anchor: "west", lab(size: 8.5pt)[B])
  content((cx + R + 0.55, 0.95), anchor: "west", lab(size: 8.5pt, fill: c.blue)[北極を越える道\ 約 6700 km])
  content((cx + R + 0.55, -0.95), anchor: "west", lab(size: 8.5pt, fill: c.orange)[緯線の道\ 約 1万 km\ （左へ左へと\ 曲がっている）])
})


// 図4.2：図4.1と同じ2地点。中心角60度の短い弧と300度の長い弧。
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let p(t) = (1.28 * calc.cos(t), 1.28 * calc.sin(t))
  circle((0, 0), radius: 1.28, fill: c.gray-l, stroke: none)
  curve(p, 60deg, 120deg, stroke: 2.2pt + c.blue)
  curve(p, 120deg, 420deg, stroke: (paint: c.blue, thickness: 1.45pt, dash: "dashed"))
  line(p(120deg), (0, 0), p(60deg), stroke: 0.65pt + c.sub)
  dot((0, 0))
  for (a, t, k) in ((120deg, [A], -1), (60deg, [B], 1)) {
    dot(p(a), r: 0.075)
    content((k * 1.19, 0.99), lab(t))
  }
  content((0, 0.65), lab(fill: c.sub)[60°])
  for (a, y, t) in ((90deg, 1.28, [北極を通る短い弧　60°]), (270deg, -1.28, [南極を通る長い弧　300°])) {
    dot(p(a), col: c.blue)
    line((0, y), (2.0, y), stroke: 0.55pt + c.sub)
    content((2.15, y), anchor: "west", lab(fill: c.blue, t))
  }
})

// 図4.3 左：北緯 30°（北極からの角 60°）の緯線で球に接する円すい。
// 右：切り開いた扇形（中心角 360° × sin 30° = 180°）。同じ向きの矢印（緑）と、その場所の北（灰）
#let fig43 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 1.3
  let t0 = 60deg
  let tilt = 14deg
  circle((0, 0), radius: a, stroke: (paint: c.ink, thickness: 0.9pt), fill: c.gray-l)
  // 円すい：頂点の高さ a / cos t0、緯線の半径 a sin t0
  let ap = proj3(tilt, 0, 0, a / calc.cos(t0))
  let ring = range(0, 73).map(k => sph(a, tilt, t0, k * 5deg))
  // 輪郭の母線は、頂点から緯線の楕円に引いた接線
  let ex = a * calc.sin(t0)
  let ey = ex * calc.sin(tilt)
  let zc = a * calc.cos(t0) * calc.cos(tilt)
  let h = ap.at(1) - zc
  let ty = ey * ey / h
  let tx = ex * calc.sqrt(1 - ty * ty / (ey * ey))
  line(ap, (tx, zc + ty), stroke: (paint: c.purple, thickness: 1pt))
  line(ap, (-tx, zc + ty), stroke: (paint: c.purple, thickness: 1pt))
  line(..ring.filter(p => true).map(p => (p.at(0), p.at(1))), stroke: (paint: c.orange, thickness: 0.7pt, dash: "dashed"))
  line(..range(0, 37).map(k => { let p = sph(a, tilt, t0, 180deg + k * 5deg); (p.at(0), p.at(1)) }), stroke: (paint: c.orange, thickness: 1.8pt))
  content((ap.at(0) + 0.12, ap.at(1) - 0.05), anchor: "west", lab(size: 8.5pt, fill: c.purple)[紙の円すい])
  content((ex + 0.12, zc - 0.05), anchor: "west", lab(size: 8.5pt, fill: c.orange)[北緯 $30 degree$])
  // 扇形
  let cx = 7.2
  let cy = -0.75
  let L = 2.3
  arc((cx, cy), start: 0deg, stop: 180deg, radius: L, anchor: "origin", stroke: (paint: c.orange, thickness: 1.8pt), fill: c.purple-l)
  line((cx - L, cy), (cx + L, cy), stroke: (paint: c.purple, thickness: 1pt))
  dot((cx, cy))
  content((cx, cy + 0.1), anchor: "south", lab(size: 8pt)[頂点（北）])
  for ang in (0deg, 45deg, 90deg, 135deg, 180deg) {
    let Q = (cx + L * calc.cos(ang), cy + L * calc.sin(ang))
    if ang != 0deg and ang != 180deg {
      line(Q, (Q.at(0) - 0.8 * calc.cos(ang), Q.at(1) - 0.8 * calc.sin(ang)), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dotted"))
    }
    arr(Q, (Q.at(0) - 0.72, Q.at(1)), color: c.green, w: 1.9pt, s: 0.6)
    dot(Q)
  }
  content((cx + L, cy - 0.2), anchor: "north", lab(size: 8.5pt)[出発：#text(fill: c.green)[北向き]])
  content((cx, cy + L + 0.2), anchor: "south", lab(size: 8.5pt)[途中：#text(fill: c.green)[東向き]])
  content((cx - L, cy - 0.2), anchor: "north", lab(size: 8.5pt)[1周後：#text(fill: c.green)[南向き]])
  arr((1.75, 0.9), (3.4, 0.9), color: c.sub, w: 0.9pt)
  content((2.55, 1.02), anchor: "south", lab(size: 8.5pt, fill: c.sub)[切り開く])
})

// ── 第5章 ─────────────────────────────────────────────
// 図5.1：3つの角が直角の三角形 N（北極）、A（赤道、経度 225°）、B（赤道、経度 315°）。正射影で 52° 傾ける（本編 図7.2 と同じ形）
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 2.0
  let tilt = 52deg
  let pt(t, p) = { let q = sph(a, tilt, t, p); (q.at(0), q.at(1)) }
  let pv(v) = proj3(tilt, ..v)
  circle((0, 0), radius: a, stroke: (paint: c.ink, thickness: 0.9pt), fill: c.gray-l)
  visline(range(0, 73).map(k => sph(a, tilt, 90deg, k * 5deg)), (paint: c.sub, thickness: 0.6pt), (paint: c.line, thickness: 0.6pt, dash: "dashed"))
  let (pA, pB) = (225deg, 315deg)
  let tri = range(0, 19).map(k => pt(k * 5deg, pA)) + range(1, 19).map(k => pt(90deg, pA + k * 5deg)) + range(1, 18).map(k => pt(90deg - k * 5deg, pB))
  line(..tri, close: true, fill: c.blue-l, stroke: (paint: c.blue, thickness: 1.6pt))
  // 進む向きの印
  for (p1, p2) in ((pt(66deg, pA), pt(70deg, pA)), (pt(90deg, 246deg), pt(90deg, 251deg)), (pt(26deg, pB), pt(22deg, pB))) {
    line(p1, p2, stroke: (paint: c.blue, thickness: 1.4pt), mark: (end: "stealth", fill: c.blue, scale: 0.75))
  }
  let eth(t, p) = (calc.cos(t) * calc.cos(p), calc.cos(t) * calc.sin(p), -calc.sin(t))
  let L = 0.72
  let car(t, p, dashed: false, l: 0.72) = {
    let s = pt(t, p)
    let d = pv(eth(t, p))
    let e = (s.at(0) + l * d.at(0), s.at(1) + l * d.at(1))
    if dashed { darr(s, e, color: c.green, w: 1.9pt, s: 0.55) } else { arr(s, e, color: c.green, w: 1.9pt, s: 0.55) }
  }
  car(40deg, pA)
  car(90deg, pA)
  car(90deg, 270deg)
  car(90deg, pB)
  car(48deg, pB)
  car(0deg, pA, l: 0.95)
  car(0deg, pB, l: 0.95, dashed: true)
  let N = pt(0deg, 0deg)
  let ap = range(0, 19).map(k => { let p = pA + k * 5deg; let q = pv((0.4 * calc.cos(p), 0.4 * calc.sin(p), 0)); (N.at(0) + q.at(0), N.at(1) + q.at(1)) })
  line(..ap, stroke: (paint: c.red, thickness: 1.1pt))
  content((N.at(0), N.at(1) - 0.42), anchor: "north", lab(size: 8.5pt, fill: c.red)[$90 degree$])
  dot(N)
  content((N.at(0), N.at(1) + 0.1), anchor: "south", box(fill: c.gray-l, inset: (x: 1pt, y: 0.5pt), lab(size: 8.5pt)[北極 N]))
  let (Ap, Bp) = (pt(90deg, pA), pt(90deg, pB))
  content((Ap.at(0) - 0.12, Ap.at(1) + 0.12), anchor: "south-east", lab(size: 8.5pt)[A])
  content((Bp.at(0) + 0.12, Bp.at(1) + 0.12), anchor: "south-west", lab(size: 8.5pt)[B])
  content((a + 0.35, 0.95), anchor: "west", lab(size: 8.5pt)[#text(fill: c.green)[緑の矢印]：出発のとき、A の向き。\ 向きを変えずに運ぶと、\ B の向きで戻ってくる（破線）。])
  content((a + 0.35, -0.75), anchor: "west", lab(size: 8.5pt)[赤道の上では、\ ずっと南向きのまま])
})

// 図5.2：3×2 の小さな四角を、1つずつ反時計回りに回る。となりどうしの共通の辺は、逆向きに2回通るので打ち消し合う
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let w = 1.45
  let g = 0.17
  let (nx, ny) = (3, 2)
  let st = (paint: c.blue, thickness: 1.2pt)
  for i in range(nx) {
    for j in range(ny) {
      let (x0, y0) = (i * w, j * w)
      rect((x0, y0), (x0 + w, y0 + w), stroke: (paint: c.sub.lighten(45%), thickness: 0.6pt))
      let (l, r, b, t) = (x0 + g, x0 + w - g, y0 + g, y0 + w - g)
      rect((l, b), (r, t), stroke: st, radius: 0.1)
      let (mx, my) = ((l + r) / 2, (b + t) / 2)
      for (p, q) in (((mx - 0.1, b), (mx + 0.14, b)), ((r, my - 0.1), (r, my + 0.14)), ((mx + 0.1, t), (mx - 0.14, t)), ((l, my + 0.1), (l, my - 0.14))) {
        line(p, q, stroke: st, mark: (end: "stealth", fill: c.blue, scale: 0.55))
      }
    }
  }
  // 共通の辺の1つに印
  circle((w, 1.5 * w), radius: (0.32, 0.52), stroke: (paint: c.red, thickness: 1.1pt, dash: "dashed"))
  line((w + 0.05, 2 * w - 0.2), (w + 0.35, 2 * w + 0.28), stroke: (paint: c.red, thickness: 0.6pt))
  content((w + 0.38, 2 * w + 0.2), anchor: "south-west", lab(size: 8.5pt, fill: c.red)[逆向きに2回通るので、打ち消し合う])
  // 右：ふちだけ
  let ox = 3 * w + 2.0
  content((ox - 1.0, w), text(size: 14pt, fill: c.sub)[$arrow.r$])
  rect((ox, 0), (ox + nx * w, ny * w), stroke: (paint: c.blue, thickness: 2pt), fill: c.blue-l)
  for (p, q) in (((ox + 1.4 * w, 0), (ox + 1.6 * w, 0)), ((ox + 3 * w, 0.9 * w), (ox + 3 * w, 1.1 * w)), ((ox + 1.6 * w, 2 * w), (ox + 1.4 * w, 2 * w)), ((ox, 1.1 * w), (ox, 0.9 * w))) {
    line(p, q, stroke: (paint: c.blue, thickness: 2pt), mark: (end: "stealth", fill: c.blue, scale: 0.75))
  }
  content((ox + 1.5 * w, w), lab(size: 8.5pt)[残るのは、ふちだけ])
})

// 図5.3：曲がりが正・0・負の面と、面に沿って長さ ρ = a のひもを張って描いた円。
// 球面（半径 a）と円柱（半径 a）は式どおり。くらの形は z = (y² − x²)/(2a)（まん中の曲がりが −1/a²）の上の円の模式図
#let fig53 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 1.0
  let tilt = 30deg
  let gst = (paint: c.sub.lighten(45%), thickness: 0.5pt)
  let ost = (paint: c.orange, thickness: 1.8pt)
  let bst = (paint: c.blue, thickness: 1.8pt)
  let ink = (paint: c.ink, thickness: 0.9pt)
  let cap(title, ratio, note) = {
    content((0, 1.5), anchor: "south", lab(size: 8.5pt)[#text(weight: "bold", title)])
    content((0, -1.5), anchor: "north", align(center, lab(size: 8.5pt)[円の周は、ひもの\ #text(weight: "bold", fill: c.red)[#ratio]\ #note]))
  }
  // 球面
  group({
    translate((1.9, 0))
    circle((0, 0), radius: a, stroke: ink, fill: c.gray-l)
    for t in (30deg, 90deg, 120deg) { visline(range(0, 73).map(k => sph(a, tilt, t, k * 5deg)), gst, none) }
    for p in range(0, 12) { visline(range(0, 37).map(k => sph(a, tilt, k * 5deg, p * 30deg)), gst, none) }
    visline(range(0, 73).map(k => sph(a, tilt, 1rad, k * 5deg)), ost, (paint: c.orange, thickness: 0.9pt, dash: "dashed"))
    line(..range(0, 13).map(k => { let q = sph(a, tilt, k / 12 * 1rad, 300deg); (q.at(0), q.at(1)) }), stroke: bst)
    let q = sph(a, tilt, 0deg, 0deg)
    dot((q.at(0), q.at(1)))
    cap([曲がりが正（球面）], [5.29倍], [矢印は、左まわりに回る])
  })
  // 円柱（軸は縦）
  group({
    translate((6.75, 0))
    let hh = 1.15
    let tl = 16deg
    let P(w, z) = proj3(tl, a * calc.sin(w / a * 1rad), -a * calc.cos(w / a * 1rad), z)
    let el(z, t0, t1, st) = line(..range(0, 41).map(k => P(a * (t0 + (t1 - t0) * k / 40) / 1rad, z)), stroke: st)
    let side = range(0, 41).map(k => P(a * (-90deg + 180deg * k / 40) / 1rad, -hh)) + range(0, 41).map(k => P(a * (90deg + 180deg * k / 40) / 1rad, hh))
    line(..side, close: true, stroke: none, fill: c.gray-l)
    for t in range(-2, 3) { line(P(a * t * 30deg / 1rad, -hh), P(a * t * 30deg / 1rad, hh), stroke: gst) }
    for z in (-0.575, 0, 0.575) { el(z, -90deg, 90deg, gst) }
    el(hh, -180deg, 180deg, ink)
    el(-hh, -90deg, 90deg, ink)
    line(P(-a * calc.pi / 2, -hh), P(-a * calc.pi / 2, hh), stroke: ink)
    line(P(a * calc.pi / 2, -hh), P(a * calc.pi / 2, hh), stroke: ink)
    line(..range(0, 73).map(k => P(a * calc.cos(k * 5deg), a * calc.sin(k * 5deg))), stroke: ost)
    line(..range(0, 21).map(k => P(a * k / 20, 0)), stroke: bst)
    dot(P(0, 0))
    cap([曲がりが0（円柱・平面）], [6.28倍], [矢印は、もとの向きに戻る])
  })
  // くらの形
  group({
    translate((11.6, 0.05))
    let rot = 30deg
    let f(u, v) = proj3(34deg, u * calc.cos(rot) - v * calc.sin(rot), u * calc.sin(rot) + v * calc.cos(rot), (v * v - u * u) / (2 * a))
    let m = 1.2
    let n = 6
    line(..range(0, 21).map(k => f(-m + 2 * m * k / 20, -m)), ..range(1, 21).map(k => f(m, -m + 2 * m * k / 20)), ..range(1, 21).map(k => f(m - 2 * m * k / 20, m)), ..range(1, 20).map(k => f(-m, m - 2 * m * k / 20)), close: true, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.8pt))
    for i in range(1, n) {
      let w = -m + 2 * m * i / n
      line(..range(0, 21).map(k => f(w, -m + 2 * m * k / 20)), stroke: gst)
      line(..range(0, 21).map(k => f(-m + 2 * m * k / 20, w)), stroke: gst)
    }
    let rh = 1.0
    line(..range(0, 73).map(k => f(rh * calc.cos(k * 5deg), rh * calc.sin(k * 5deg))), stroke: ost)
    line(..range(0, 11).map(k => f(rh * k / 10, 0)), stroke: bst)
    dot(f(0, 0))
    cap([曲がりが負（くらの形）], [7.38倍], [矢印は、右まわりに回る])
  })
})

// ── 第6章 ─────────────────────────────────────────────
// 図6.1：どの階も半径1の球面になっている建物。床（1と2の面）の曲がりは1、床の上の大円を上へのばした2枚の縦の面の曲がりは0。右に、足し算の表
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 2.6
  let tilt = 38deg
  let rot = 30deg
  let m = 26deg
  let H = 1.15
  let P(x, y, z) = {
    let X = x * calc.cos(rot) - y * calc.sin(rot)
    let Y = x * calc.sin(rot) + y * calc.cos(rot)
    proj3(tilt, X, Y, z)
  }
  // 床の点：2つの角 (u, v)。球面の点は、北極のまわりの (u, v) の向きへ、角 sqrt(u² + v²) だけ離れた点
  let F(u, v, k) = {
    let r = calc.sqrt((u / 1rad) * (u / 1rad) + (v / 1rad) * (v / 1rad))
    if r < 1e-6 { P(0, 0, k * H) } else {
      let t = r * 1rad
      P(a * calc.sin(t) * (u / 1rad) / r, a * calc.sin(t) * (v / 1rad) / r, a * calc.cos(t) - a + k * H)
    }
  }
  let n = 12
  let edge(k) = range(0, n + 1).map(i => F(-m + 2 * m * i / n, -m, k)) + range(1, n + 1).map(i => F(m, -m + 2 * m * i / n, k)) + range(1, n + 1).map(i => F(m - 2 * m * i / n, m, k)) + range(1, n).map(i => F(-m, m - 2 * m * i / n, k))
  for k in range(3) {
    line(..edge(k), close: true, fill: c.orange-l.transparentize(25%), stroke: (paint: c.orange, thickness: 0.8pt))
    line(..range(0, n + 1).map(i => F(-m + 2 * m * i / n, 0deg, k)), stroke: (paint: c.blue, thickness: 1pt))
    line(..range(0, n + 1).map(i => F(0deg, -m + 2 * m * i / n, k)), stroke: (paint: c.blue, thickness: 1pt))
    if k < 2 {
      // 縦の面（床の大円を、次の階まで上へのばしたもの）
      line(..range(0, n + 1).map(i => F(-m + 2 * m * i / n, 0deg, k)), ..range(0, n + 1).map(i => F(m - 2 * m * i / n, 0deg, k + 1)), close: true, fill: c.blue.transparentize(80%), stroke: (paint: c.blue, thickness: 0.5pt))
      line(..range(0, n + 1).map(i => F(0deg, -m + 2 * m * i / n, k)), ..range(0, n + 1).map(i => F(0deg, m - 2 * m * i / n, k + 1)), close: true, fill: c.blue.transparentize(80%), stroke: (paint: c.blue, thickness: 0.5pt))
    }
  }
  let O = F(0deg, 0deg, 2)
  dot(O, r: 0.07)
  let e1 = F(m * 1.28, 0deg, 2)
  let e2 = F(0deg, m * 1.28, 2)
  let e3 = P(0, 0, 2 * H + 1.05)
  for (e, n, an) in ((e1, [1], "north-west"), (e2, [2], "south-east"), (e3, [3（上）], "west")) {
    arr(O, e, color: c.ink, w: 1.3pt, s: 0.55)
    content((e.at(0) + (if n == [3（上）] { 0.1 } else if n == [1] { 0.05 } else { -0.05 }), e.at(1)), anchor: an, lab(size: 8.5pt)[#n])
  }
  // 右の表
  let (tx, ty) = (4.2, 2.55)
  let cw = (1.55, 2.0, 2.0, 1.45)
  let rh = 0.62
  let cell(i, j, body, col: c.ink, fl: none) = {
    let x = tx + cw.slice(0, j).sum(default: 0)
    let y = ty - i * rh
    rect((x, y), (x + cw.at(j), y - rh), stroke: (paint: c.line, thickness: 0.7pt), fill: fl)
    content((x + cw.at(j) / 2, y - rh / 2), lab(size: 8.5pt, fill: col, body))
  }
  let hd = c.gray-l
  cell(0, 0, [向き], fl: hd)
  content((tx + cw.at(0), ty + 0.1), anchor: "south-west", lab(size: 8.5pt)[その向きをふくむ2枚の面の、曲がりを足す])
  cell(0, 1, [1枚めの面], fl: hd)
  cell(0, 2, [2枚めの面], fl: hd)
  cell(0, 3, [足した数], fl: hd)
  let f = text(fill: c.orange)[床 1]
  let v = text(fill: c.blue)[縦の面 0]
  cell(1, 0, [1]); cell(1, 1, f); cell(1, 2, v); cell(1, 3, [*1*])
  cell(2, 0, [2]); cell(2, 1, f); cell(2, 2, v); cell(2, 3, [*1*])
  cell(3, 0, [3（上）]); cell(3, 1, v); cell(3, 2, v); cell(3, 3, [*0*])
  content((tx + cw.sum(), ty - 4 * rh - 0.12), anchor: "north-east", lab(size: 8.5pt)[全部足すと、*2*])
})

// 図6.2：球面（断面の円、半径 a）と、点 P で接する平面。P からの距離が同じところのずれは、およそ s²/(2a)
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 3.4
  let g(th) = (a * calc.sin(th), a * calc.cos(th) - a)
  line(..range(0, 61).map(k => g(-57deg + k * 1.9deg)), stroke: (paint: c.blue, thickness: 1.8pt))
  line((-3.3, 0), (3.3, 0), stroke: (paint: c.sub, thickness: 1.2pt))
  for k in (-3, -2, -1, 1, 2, 3) {
    let s = k * 0.95
    line((s, -0.07), (s, 0.07), stroke: (paint: c.sub, thickness: 0.9pt))
    let S = g(s / a * 1rad)
    dot(S, col: c.blue)
    line((s, 0), S, stroke: (paint: c.red, thickness: if calc.abs(k) == 1 { 1.2pt } else { 1pt }))
  }
  dot((0, 0), r: 0.07)
  content((0, 0.12), anchor: "south", lab(size: 8.5pt)[P])
  content((0.95, 0.12), anchor: "south", lab(size: 8pt, fill: c.sub)[$s$])
  content((1.9, 0.12), anchor: "south", lab(size: 8pt, fill: c.sub)[$2 s$])
  content((2.85, 0.12), anchor: "south", lab(size: 8pt, fill: c.sub)[$3 s$])
  content((-3.45, 0), anchor: "east", lab(size: 8.5pt, fill: c.sub)[P で接する平面])
  content((-2.95, -1.3), anchor: "east", lab(size: 8.5pt, fill: c.blue)[球面])
  content((3.45, -0.55), anchor: "west", lab(size: 8.5pt, fill: c.red)[ずれは\ およそ 1倍、4倍、9倍])
})

// 図6.3：小さな立方体の6つの面を、外から見て反時計回りに1周ずつ回る。どの辺も、となり合う2つの面で逆向きに通る
#let fig63 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let w = 2.3
  let (dx, dy) = (0.95, 0.75)
  // 見える3つの面：前（x–z）、右（y–z）、上（x–y）。面の上の点を2つの割合 (p, q) で表す
  let fr(p, q) = (p * w, q * w)
  let ri(p, q) = (w + p * dx, q * w + p * dy)
  let up(p, q) = (p * w + q * dx, w + q * dy)
  let face(f, gx, gy, ax, ay) = {
    line(f(0, 0), f(1, 0), f(1, 1), f(0, 1), close: true, stroke: (paint: c.sub, thickness: 0.8pt), fill: white)
    let (l, r, b, t) = (gx, 1 - gx, gy, 1 - gy)
    line(f(l, b), f(r, b), f(r, t), f(l, t), close: true, stroke: (paint: c.blue, thickness: 1.3pt))
    for (p, q) in (((0.5 - ax, b), (0.5 + ax, b)), ((r, 0.5 - ay), (r, 0.5 + ay)), ((0.5 + ax, t), (0.5 - ax, t)), ((l, 0.5 + ay), (l, 0.5 - ay))) {
      line(f(..p), f(..q), stroke: (paint: c.blue, thickness: 1.3pt), mark: (end: "stealth", fill: c.blue, scale: 0.55))
    }
  }
  face(fr, 0.1, 0.1, 0.07, 0.07)
  face(ri, 0.2, 0.1, 0.16, 0.07)
  face(up, 0.1, 0.2, 0.07, 0.16)
  line(fr(1, 0), fr(1, 1), stroke: (paint: c.red, thickness: 2pt))
  line((w + 0.03, 0.55), (4.1, 0.35), stroke: (paint: c.red, thickness: 0.6pt))
  content((4.2, 0.35), anchor: "west", lab(size: 8.5pt, fill: c.red)[この辺は、前の面では上へ、\ 右の面では下へ通る])
  content((4.2, 2.1), anchor: "west", lab(size: 8.5pt)[立方体の辺は12本。\ どの辺も、2つの面に1回ずつ、\ 逆向きに入っている])
})
