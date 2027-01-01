// 読み物第6巻の図（CeTZ）
// 曲線はすべて式から描く。式と、図に書いた数は checks/check_r06.py で確かめる。
// 色の意味（章をまたいで変えない）：
//   ポテンシャルエネルギーと有効ポテンシャル＝青、力＝赤、速度＝橙
//   全エネルギーの線と軌道：円＝緑、とらわれた軌道（E < 0）＝赤、さかい目（E = 0）＝紫の破線、遠くへ去る軌道（E > 0）＝橙
//   太陽＝橙の丸、掃いた面積＝紫
// 第4〜6章は同じ惑星で通す：円軌道の距離を1、そこでの引力の谷の深さを100とする。
//   U = −100/x、回る分 50/x²、U_eff = −100/x + 50/x²。E = −50（円）、−37.5（x = 2/3 〜 2、e = 0.5）、0（e = 1）、62.5（e = 1.5、x = 0.4 まで）
// 章のファイルからは、使う図の名前だけを import する（companion.typ の部品を上書きしないように）。

#import "@preview/cetz:0.5.3"
#import "/template/common/physics.typ": c
#import "/template/common/figs.typ": arr, curve, lab, xy-axes, fplot

// ── 見取り図（はじめに図0.1、おわりに図0.2）─────────────────
// route: true のとき、この巻でたどった道を、章の番号つきの太い線で重ねる
#let map-draw(route: false) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let hh = 0.36
  let xl = 4.6
  let xr = 11.2
  let (y0, y1, y2, y3, y4) = (0, -1.35, -2.7, -4.05, -5.4)
  let wl = 1.95
  let wr = 2.1
  let node(p, w, body, col, fc) = {
    rect((p.at(0) - w, p.at(1) - hh), (p.at(0) + w, p.at(1) + hh), radius: 0.12, fill: fc, stroke: (paint: col, thickness: 1pt))
    content(p, text(size: 9pt, weight: "bold", fill: col, body))
  }
  let st = (paint: c.sub, thickness: 0.8pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  if route {
    let rt = (paint: c.purple.transparentize(45%), thickness: 5pt, cap: "round")
    line((xr - wr, y0), (xl + wl, y0), stroke: rt)
    line((xr, y0 - hh), (xr, y1 + hh), stroke: rt)
    for (a, b) in ((y0, y1), (y1, y2), (y2, y3), (y3, y4)) { line((xl, a - hh), (xl, b + hh), stroke: rt) }
    line((xr - wr + 0.1, y1 - hh), (xl + wl, y3 + hh - 0.05), stroke: rt)
    line((xl + wl, y3), (xr - wr, y3), stroke: rt)
    line((xr, y3 + hh), (xr, y2 - hh), stroke: rt)
  }
  // 数を減らす道（左、上から下へ）
  node((xl, y0), wl, [2つの天体：6つの数], c.blue, c.blue-l)
  node((xl, y1), wl, [1つの物体：3つの数], c.blue, c.blue-l)
  node((xl, y2), wl, [平面の上：$r$ と $phi$], c.blue, c.blue-l)
  node((xl, y3), wl, [距離 $r$ だけ], c.blue, c.blue-l)
  // 入口と、戻す道（右）
  node((xr, y0), wr, [万有引力], c.red, c.red-l)
  node((xr, y1), wr, [引力の谷と脱出速度], c.purple, c.purple-l)
  node((xr, y2), wr, [時刻表（1周の時間）], c.orange, c.orange-l)
  node((xr, y3), wr, [軌道の形（楕円など）], c.orange, c.orange-l)
  node((xl, y4), wl, [円からの小さなずれ], c.green, c.green-l)
  let dn(x, a, b) = line((x, a - hh - 0.05), (x, b + hh + 0.08), stroke: st, mark: mk)
  dn(xl, y0, y1); dn(xl, y1, y2); dn(xl, y2, y3); dn(xl, y3, y4); dn(xr, y0, y1)
  line((xr - wr - 0.05, y0), (xl + wl + 0.08, y0), stroke: st, mark: mk)
  line((xr - wr + 0.1, y1 - hh - 0.05), (xl + wl + 0.02, y3 + hh + 0.06), stroke: st, mark: mk)
  line((xl + wl + 0.05, y3), (xr - wr - 0.08, y3), stroke: st, mark: mk)
  line((xr, y3 + hh + 0.05), (xr, y2 - hh - 0.08), stroke: st, mark: mk)
  let ll(y, body) = content((xl - 0.18, y), anchor: "east", lab(size: 8.5pt, body))
  ll((y0 + y1) / 2, [重心の動きを分ける])
  ll((y1 + y2) / 2, [角運動量の向きは一定])
  ll((y2 + y3) / 2, [角運動量の大きさは一定])
  ll((y3 + y4) / 2, [谷の底を少しずらす])
  content(((xl + wl + xr - wr) / 2, y0 + 0.12), anchor: "south", lab(size: 8.5pt)[球を1点に])
  content((xr + 0.18, (y0 + y1) / 2), anchor: "west", lab(size: 8.5pt)[エネルギーで見る])
  content((8.42, (y1 + y2) / 2), anchor: "east", lab(size: 8.5pt)[回る分を足す])
  content(((xl + wl + xr - wr) / 2, y3 - 0.12), anchor: "north", lab(size: 8.5pt)[角を戻す])
  content((xr + 0.18, (y2 + y3) / 2), anchor: "west", lab(size: 8.5pt)[時刻を戻す])
  if route {
    let tag(p, n) = {
      circle(p, radius: 0.2, fill: c.purple, stroke: none)
      content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
    }
    tag((7.8, -0.32), 1)
    tag((10.75, (y0 + y1) / 2), 2)
    tag((5.0, (y0 + y1) / 2), 3)
    tag((5.0, (y1 + y2) / 2), 3)
    tag((5.0, (y2 + y3) / 2), 4)
    tag((8.3, y2 - 0.1), 4)
    tag((7.8, y3 + 0.32), 5)
    tag((10.75, (y2 + y3) / 2), 5)
    tag((5.0, (y3 + y4) / 2), 6)
  }
})
#let figmap = map-draw(route: false)
#let figmap2 = map-draw(route: true)

// ── 第1章 ─────────────────────────────────────────────
// 図1.1：地球、地表のりんご、60倍遠くの月（縮尺は正しくない）
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.15
  let xm = 9.6
  circle((0, 0), radius: R, fill: c.blue-l, stroke: (paint: c.blue, thickness: 1pt))
  content((-0.12, 0.42), lab[地球])
  circle((0, 0), radius: 0.05, fill: c.ink, stroke: none)
  // りんご
  let xa = R + 0.14
  circle((xa, 0), radius: 0.13, fill: c.red-l, stroke: (paint: c.red, thickness: 0.9pt))
  content((xa + 0.1, 0.2), anchor: "south-west", lab[りんご])
  arr((xa - 0.13, 0), (xa - 0.98, 0), color: c.red, w: 1.4pt)
  content((xa + 0.26, -0.02), anchor: "west", lab(fill: c.red)[引力 $1$])
  // 月
  circle((xm, 0), radius: 0.3, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.9pt))
  content((xm, 0.42), anchor: "south", lab[月])
  arr((xm - 0.3, 0), (xm - 0.68, 0), color: c.red, w: 1.4pt)
  content((xm - 0.78, 0), anchor: "east", lab(fill: c.red)[引力 $1 \/ 3600$])
  // 距離
  let dim(x1, y, body) = {
    line((0, y), (x1, y), stroke: (paint: c.sub, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
    content((x1 / 2, y - 0.08), anchor: "north", lab(size: 8pt, fill: c.sub, body))
  }
  line((0, -0.08), (0, -2.35), stroke: (paint: c.line, thickness: 0.5pt))
  line((xa, -0.16), (xa, -1.65), stroke: (paint: c.line, thickness: 0.5pt))
  line((xm, -0.34), (xm, -2.35), stroke: (paint: c.line, thickness: 0.5pt))
  line((0, -1.5), (xa, -1.5), stroke: (paint: c.sub, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((xa + 0.12, -1.5), anchor: "west", lab(size: 8pt, fill: c.sub)[中心からの距離 $1$（地球の半径）])
  dim(xm, -2.2, [中心からの距離約 $60$])
})

// 図1.2：同じ円すいが切り取る2つの壁は、同じ強さで引く
// 左：殻（半径1）の中、中心から 1/2 の点 P。近い壁まで 1/2、遠い壁まで 3/2（比 1 : 3）
// 右：殻の外、中心から 2 の点 P。手前の壁まで 1、奥の壁まで 3（比 1 : 3）。P から見えるのは ±60° の部分
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 1.55
  let ha = 9deg
  // 点 (px, 0) から角 t の向きへ進んだときの、円との交点までの距離（大きいほう・小さいほう）
  let hit(px, t, sgn) = -px * calc.cos(t) + sgn * calc.sqrt(a * a - calc.pow(px * calc.sin(t), 2))
  let pat(px, t0, sgn, col) = {
    let pts = range(13).map(i => { let t = t0 - ha + 2 * ha * i / 12; let s = hit(px, t, sgn); (px + s * calc.cos(t), s * calc.sin(t)) })
    line(..pts, stroke: (paint: col, thickness: 3.6pt))
  }
  let edge(px, t, sgn) = { let s = hit(px, t, sgn); (px + s * calc.cos(t), s * calc.sin(t)) }
  let cst = (paint: c.sub, thickness: 0.5pt)
  // 左
  group({
    let px = a / 2
    line((px, 0), edge(px, ha, 1), edge(px, -ha, 1), close: true, fill: c.gray-l, stroke: none)
    line((px, 0), edge(px, 180deg + ha, 1), edge(px, 180deg - ha, 1), close: true, fill: c.gray-l, stroke: none)
    circle((0, 0), radius: a, stroke: (paint: c.ink, thickness: 0.9pt))
    for t in (ha, -ha, 180deg + ha, 180deg - ha) { line((px, 0), edge(px, t, 1), stroke: cst) }
    pat(px, 0deg, 1, c.blue)
    pat(px, 180deg, 1, c.blue)
    arr((px, 0), (px + 0.55, 0), color: c.red, w: 1.4pt)
    arr((px, 0), (px - 0.55, 0), color: c.red, w: 1.4pt)
    circle((px, 0), radius: 0.07, fill: c.ink, stroke: none)
    content((px, 0.14), anchor: "south", lab[P])
    content((-a - 0.12, 0.17), anchor: "east", lab(size: 8pt, fill: c.blue)[遠い壁])
    content((-a - 0.12, -0.17), anchor: "east", lab(size: 8pt, fill: c.blue)[距離 $3$])
    content((a + 0.12, 0.17), anchor: "west", lab(size: 8pt, fill: c.blue)[近い壁])
    content((a + 0.12, -0.17), anchor: "west", lab(size: 8pt, fill: c.blue)[距離 $1$])
    content((0, -a - 0.2), anchor: "north", lab[殻の中：反対向きで、打ち消し合う])
  })
  // 右
  group({
    translate((7.3, 0))
    let px = 2 * a
    let P = (px, 0)
    // P から見える部分（中心から見て ±60°）
    line(P, edge(px, 180deg - ha, 1), edge(px, 180deg + ha, 1), close: true, fill: c.gray-l, stroke: none)
    arc((0, 0), start: 60deg, stop: 300deg, radius: a, anchor: "origin", stroke: (paint: c.ink, thickness: 0.9pt))
    arc((0, 0), start: -60deg, stop: 60deg, radius: a, anchor: "origin", stroke: (paint: c.green, thickness: 1.8pt))
    let T = (a * calc.cos(60deg), a * calc.sin(60deg))
    line(P, T, stroke: (paint: c.green, thickness: 0.5pt, dash: "dashed"))
    line(P, (T.at(0), -T.at(1)), stroke: (paint: c.green, thickness: 0.5pt, dash: "dashed"))
    for t in (180deg + ha, 180deg - ha) { line(P, edge(px, t, 1), stroke: cst) }
    pat(px, 180deg, 1, c.blue)
    pat(px, 180deg, -1, c.blue)
    arr((px, 0.1), (px - 0.6, 0.1), color: c.red, w: 1.4pt)
    arr((px, -0.1), (px - 0.6, -0.1), color: c.red, w: 1.4pt)
    circle(P, radius: 0.07, fill: c.ink, stroke: none)
    content((px + 0.14, 0), anchor: "west", lab[P])
    content((-a - 0.12, 0.17), anchor: "east", lab(size: 8pt, fill: c.blue)[奥の壁])
    content((-a - 0.12, -0.17), anchor: "east", lab(size: 8pt, fill: c.blue)[距離 $3$])
    content((1.55, -1.28), anchor: "west", lab(size: 8pt, fill: c.blue)[手前の壁　距離 $1$])
    line((1.95, -1.1), (a + 0.05, -0.3), stroke: (paint: c.blue, thickness: 0.4pt))
    content((1.55, 1.28), anchor: "west", lab(size: 8pt, fill: c.green)[P から見える部分])
    content((0.7, -a - 0.2), anchor: "north", lab[殻の外：同じ向きで、足し合わさる])
  })
})

// 図1.3：一様な球（半径 R）が中心から r の点におよぼす力の大きさ。表面での値を1とする
#let fig13 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.1
  let sy = 2.1
  xy-axes(x0: 0, x1: 3.2, y0: 0, y1: 1.12, sx: sx, sy: sy, xt: (0.5, 1, 2, 3), yt: (), xl: [中心からの距離（球の半径の何倍か）], yl: [引力の強さ])
  line((0, 0), (sx, sy), stroke: (paint: c.red, thickness: 1.4pt))
  line(..range(51).map(i => { let q = 1 + 2.2 * i / 50; (q * sx, sy / (q * q)) }), stroke: (paint: c.red, thickness: 1.4pt))
  line((sx, 0), (sx, sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  circle((0.5 * sx, 0.5 * sy), radius: 0.065, fill: c.red, stroke: none)
  circle((sx, sy), radius: 0.065, fill: c.red, stroke: none)
  circle((2 * sx, 0.25 * sy), radius: 0.065, fill: c.red, stroke: none)
  content((0.5 * sx - 0.1, 0.5 * sy + 0.08), anchor: "south-east", lab[$1 \/ 2$])
  content((sx + 0.12, sy + 0.02), anchor: "west", lab[$1$（表面）])
  content((2 * sx + 0.08, 0.25 * sy + 0.1), anchor: "south-west", lab[$1 \/ 4$])
  content((0.68 * sx, 0.1), anchor: "south", lab(size: 8pt, fill: c.sub)[球の中])
  content((1.5 * sx, 0.1), anchor: "south", lab(size: 8pt, fill: c.sub)[球の外])
})

// ── 第2章 ─────────────────────────────────────────────
// 図2.1：引力の谷。地表での深さを100とする U = −100/x（x は中心からの距離で、地球の半径の何倍か）
// 5.0 km/s → K = 20、E = −80、x = 1.25 まで。7.9 km/s → K = 50、E = −50、x = 2 まで。12 km/s → K = 115、E = 15
#let U21(x) = -100 / x
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.05
  let sy = 0.03
  let xe = 5.0
  // 地球の中（x < 1）
  rect((0, -100 * sy - 0.25), (sx, 0.9), fill: c.gray-l, stroke: none)
  content((0.5 * sx, -0.5), lab(size: 8pt, fill: c.sub)[地球の中])
  line((0, 0), (xe * sx + 0.3, 0), stroke: (paint: c.sub, thickness: 0.6pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((xe * sx + 0.36, 0), anchor: "west", lab(size: 8pt, fill: c.sub, w: 2.1cm, al: left)[中心からの距離（半径の何倍か）])
  line((sx, -100 * sy - 0.25), (sx, 0.9), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  fplot(U21, 1, xe, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.4pt))
  content((3.3 * sx, U21(3.3) * sy - 0.1), anchor: "north-west", lab(fill: c.blue)[ポテンシャルエネルギー $U$])
  // E < 0
  for (E, x, name) in ((-80, 1.25, [5.0 km/s]), (-50, 2, [7.9 km/s])) {
    line((sx, E * sy), (x * sx, E * sy), stroke: (paint: c.red, thickness: 1.3pt))
    circle((x * sx, E * sy), radius: 0.06, fill: c.red, stroke: none)
    line((x * sx, E * sy), (x * sx, 0), stroke: (paint: c.red, thickness: 0.4pt, dash: "dotted"))
    content((x * sx, 0.08), anchor: "south", lab(size: 8pt, fill: c.red)[$#x$])
    content((sx - 0.1, E * sy), anchor: "east", lab(size: 8pt, fill: c.red)[#name])
  }
  content((sx + 0.12, -100 * sy - 0.1), anchor: "west", lab(size: 8pt, fill: c.blue)[$-100$（地表）])
  content((1.25 * sx + 0.12, -80 * sy - 0.16), anchor: "west", lab(size: 8pt, fill: c.red)[$E = -80$])
  content((2 * sx + 0.12, -50 * sy - 0.2), anchor: "west", lab(size: 8pt, fill: c.red)[$E = -50$])
  // E > 0
  line((sx, 15 * sy + 0.12), (xe * sx + 0.15, 15 * sy + 0.12), stroke: (paint: c.orange, thickness: 1.3pt))
  content((sx - 0.1, 15 * sy + 0.0), anchor: "east", lab(size: 8pt, fill: c.orange)[12 km/s])
  content((3.4 * sx, 15 * sy + 0.18), anchor: "south", lab(size: 8pt, fill: c.orange)[$E > 0$：どこまでも遠ざかる])
})

// 図2.2：地表の近くの拡大。mgh は、本当の U の地表での接線。K = 20 で上がる高さは 0.2R と 0.25R
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 6370
  let sx = 0.0034
  let sy = 0.085
  let y0 = -100
  let px(h) = h * sx
  let py(u) = (u - y0) * sy
  line((0, 0), (2350 * sx, 0), stroke: (paint: c.sub, thickness: 0.6pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 3.05), stroke: (paint: c.sub, thickness: 0.6pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2350 * sx + 0.08, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[地表からの高さ])
  content((0, 3.1), anchor: "south", lab(size: 8pt, fill: c.sub)[$U$])
  for u in (-100, -90, -80, -70) {
    line((-0.06, py(u)), (0.06, py(u)), stroke: (paint: c.sub, thickness: 0.5pt))
    content((-0.12, py(u)), anchor: "east", lab(size: 8pt, fill: c.sub)[$#u$])
  }
  line((0, 0), (px(2150), py(-100 + 100 * 2150 / R)), stroke: (paint: c.sub, thickness: 1.2pt, dash: "dashed"))
  line(..range(61).map(i => { let h = 2300 * i / 60; (px(h), py(-100 / (1 + h / R))) }), stroke: (paint: c.blue, thickness: 1.4pt))
  line((0, py(-80)), (px(2300), py(-80)), stroke: (paint: c.red, thickness: 1.1pt))
  content((px(2300) + 0.08, py(-80)), anchor: "west", lab(size: 8pt, fill: c.red)[$E = -80$])
  for (h, col) in ((0.2 * R, c.sub), (0.25 * R, c.blue)) {
    circle((px(h), py(-80)), radius: 0.065, fill: col, stroke: none)
    line((px(h), py(-80)), (px(h), 0), stroke: (paint: col, thickness: 0.6pt, dash: "dotted"))
  }
  content((px(0.2 * R) + 0.05, -0.1), anchor: "north-east", lab(size: 8pt, fill: c.sub)[約 1300 km])
  content((px(0.25 * R) - 0.05, -0.1), anchor: "north-west", lab(size: 8pt, fill: c.blue)[約 1600 km])
  content((px(2150) + 0.08, py(-100 + 100 * 2150 / R)), anchor: "west", lab(size: 8pt, fill: c.sub)[$m g h$ の坂])
  content((px(2300) + 0.08, py(-100 / (1 + 2300 / R)) + 0.0), anchor: "west", lab(size: 8pt, fill: c.blue)[本当の $U$])
})

// ── 第3章 ─────────────────────────────────────────────
// 図3.1：質量の比 1 : 3 の2つの星が、重心のまわりを回る。半径の比は 3 : 1、速さの比も 3 : 1
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (r1, r2) = (2.1, 0.7)
  let ph = 28deg
  circle((0, 0), radius: r1, stroke: (paint: c.blue, thickness: 0.8pt, dash: "dashed"))
  circle((0, 0), radius: r2, stroke: (paint: c.green, thickness: 0.8pt, dash: "dashed"))
  let P1 = (r1 * calc.cos(ph), r1 * calc.sin(ph))
  let P2 = (-r2 * calc.cos(ph), -r2 * calc.sin(ph))
  let t = (-calc.sin(ph), calc.cos(ph))
  let u = (calc.cos(ph), calc.sin(ph))
  line(P2, P1, stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  // 速度（長さの比 3 : 1）
  arr(P1, (P1.at(0) + 1.65 * t.at(0), P1.at(1) + 1.65 * t.at(1)), color: c.orange, w: 1.2pt)
  arr(P2, (P2.at(0) - 0.55 * t.at(0), P2.at(1) - 0.55 * t.at(1)), color: c.orange, w: 1.2pt, s: 0.45)
  // 引き合う力（同じ長さ）
  arr(P1, (P1.at(0) - 0.6 * u.at(0), P1.at(1) - 0.6 * u.at(1)), color: c.red, w: 1.3pt)
  arr(P2, (P2.at(0) + 0.6 * u.at(0), P2.at(1) + 0.6 * u.at(1)), color: c.red, w: 1.3pt)
  circle(P1, radius: 0.13, fill: c.blue, stroke: none)
  circle(P2, radius: 0.18, fill: c.green, stroke: none)
  circle((0, 0), radius: 0.075, fill: white, stroke: (paint: c.ink, thickness: 1pt))
  content((P1.at(0) + 0.22, P1.at(1) - 0.08), anchor: "west", lab(fill: c.blue)[軽い星（質量 $1$）：大きな円])
  content((-r1 - 0.15, P2.at(1)), anchor: "east", lab(fill: c.green)[重い星（質量 $3$）：小さな円])
  line((-r1 - 0.1, P2.at(1)), (P2.at(0) - 0.25, P2.at(1)), stroke: (paint: c.green, thickness: 0.4pt))
  content((0.35, -1.15), anchor: "north-west", lab[重心])
  line((0.42, -1.15), (0.05, -0.1), stroke: (paint: c.ink, thickness: 0.4pt))
})

// 図3.3：動く物体といっしょに向きを変える2本の矢印。道すじは第4〜6章で使う e = 0.5 の軌道 r = 1/(1 + 0.5 cos φ)
#let r05(ph) = 1 / (1 + 0.5 * calc.cos(ph))
#let fig33 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.75
  let pt(ph) = (r05(ph) * calc.cos(ph) * s, r05(ph) * calc.sin(ph) * s)
  line(..range(121).map(i => pt(360deg * i / 120)), stroke: (paint: c.line, thickness: 1.2pt))
  for (ph, name, ar, ap) in ((48deg, [A], "west", "south-west"), (138deg, [B], "south-east", "north-east")) {
    let P = pt(ph)
    let er = (calc.cos(ph), calc.sin(ph))
    let ep = (-calc.sin(ph), calc.cos(ph))
    let L = 0.95
    line((0, 0), P, stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
    arr(P, (P.at(0) + L * er.at(0), P.at(1) + L * er.at(1)), color: c.red, w: 1.3pt)
    arr(P, (P.at(0) + L * ep.at(0), P.at(1) + L * ep.at(1)), color: c.blue, w: 1.3pt)
    circle(P, radius: 0.07, fill: c.ink, stroke: none)
    content((P.at(0) + 1.08 * er.at(0), P.at(1) + 1.08 * er.at(1)), anchor: ar, lab(fill: c.red)[$bold(e)_r$])
    content((P.at(0) + 1.08 * ep.at(0), P.at(1) + 1.08 * ep.at(1)), anchor: ap, lab(fill: c.blue)[$bold(e)_phi$])
    content((P.at(0) - 0.2 * er.at(0) + 0.18 * ep.at(0) * (if ph < 90deg { -1 } else { 1 }), P.at(1) - 0.2 * er.at(1) + 0.18 * ep.at(1) * (if ph < 90deg { -1 } else { 1 })), lab[#name])
  }
  line((0, 0), (1.55, 0), stroke: (paint: c.sub, thickness: 0.6pt))
  arc((0, 0), start: 0deg, stop: 48deg, radius: 0.5, anchor: "origin", stroke: (paint: c.ink, thickness: 0.7pt))
  content((0.6, 0.24), anchor: "west", lab[$phi$])
  content((0.42, 0.78), anchor: "south-east", lab[$r$])
  circle((0, 0), radius: 0.12, fill: c.orange, stroke: none)
  content((0, -0.18), anchor: "north", lab(size: 8pt)[中心])
})

// ── 第4章 ─────────────────────────────────────────────
// 図4.1：地表すれすれを横に飛ぶ物体。まっすぐ進む道から、丸い地面の低くなった分だけ落ちる（大きく描いてある）
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 8.5
  let st = 20deg
  let P(t) = (R * calc.sin(t), R * calc.cos(t) - R)
  let g = R - 0.14
  let G(t) = (g * calc.sin(t), g * calc.cos(t) - R)
  // 地面
  line(..range(61).map(i => G(-27deg + 54deg * i / 60)), (g * calc.sin(27deg), -1.75), (g * calc.sin(-27deg), -1.75), close: true, fill: c.gray-l, stroke: none)
  line(..range(61).map(i => G(-27deg + 54deg * i / 60)), stroke: (paint: c.sub, thickness: 1pt))
  content((0, -1.2), lab(fill: c.sub)[丸い地面])
  // 道すじ（円）
  line(..range(61).map(i => P(-20deg + 45deg * i / 60)), stroke: (paint: c.green, thickness: 1.4pt))
  for t0 in (-20deg, 0deg) {
    let A = P(t0)
    let d = (calc.cos(t0), -calc.sin(t0))
    let ell = R * calc.tan(st)
    let B = (A.at(0) + ell * d.at(0), A.at(1) + ell * d.at(1))
    arr(A, B, color: c.orange, w: 1.1pt)
    arr(B, P(t0 + st), color: c.red, w: 1.3pt)
  }
  for t in (-20deg, 0deg, 20deg) { circle(P(t), radius: 0.09, fill: c.ink, stroke: none) }
  content((0.2, 0.07), anchor: "south-west", lab(fill: c.orange)[まっすぐ進む（1秒に 7.9 km）])
  content((3.35, -0.2), anchor: "west", lab(fill: c.red)[落ちる分（1秒に 4.9 m）])
  content((R * calc.sin(25deg) + 0.1, R * calc.cos(25deg) - R), anchor: "west", lab(fill: c.green)[本当の道])
})

// 図4.3：有効ポテンシャル U_eff = −100/x + 50/x²（x は中心からの距離。円軌道の距離を1とする）
#let Ueff(x) = -100 / x + 50 / (x * x)
#let fig43 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.2
  let sy = 0.026
  let xe = 4.4
  let pts(f, a, b) = range(101).map(i => { let x = a + (b - a) * i / 100; (x * sx, f(x) * sy) })
  line((0, 0), (xe * sx + 0.3, 0), stroke: (paint: c.sub, thickness: 0.6pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -72 * sy), (0, 92 * sy), stroke: (paint: c.sub, thickness: 0.6pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((xe * sx + 0.36, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[距離])
  content((-0.1, 88 * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[エネルギー])
  content((-0.1, 0), anchor: "east", lab(size: 8pt, fill: c.sub)[$0$])
  line(..pts(x => -100 / x, 1.42, xe), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  line(..pts(x => 50 / (x * x), 0.76, xe), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dotted"))
  content((1.8 * sx, -66 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[引力の谷 $U$])
  content((1.15 * sx, 42 * sy), anchor: "south-west", lab(size: 8pt, fill: c.sub)[回る分])
  line(..pts(Ueff, 0.366, xe), stroke: (paint: c.blue, thickness: 1.5pt))
  content((0.366 * sx + 0.1, Ueff(0.366) * sy + 0.02), anchor: "west", lab(fill: c.blue)[$U_"eff"$])
  // 円
  line((0, -50 * sy), (sx, -50 * sy), stroke: (paint: c.green, thickness: 0.5pt, dash: "dotted"))
  circle((sx, -50 * sy), radius: 0.075, fill: c.green, stroke: none)
  content((sx, -50 * sy - 0.12), anchor: "north", lab(size: 8pt, fill: c.green)[円])
  content((-0.1, -51 * sy), anchor: "east", lab(size: 8pt, fill: c.green)[$-50$])
  // 行き来
  let E2 = -37.5
  line((0, E2 * sy), (2 / 3 * sx, E2 * sy), stroke: (paint: c.red, thickness: 0.5pt, dash: "dotted"))
  line((2 / 3 * sx, E2 * sy), (2 * sx, E2 * sy), stroke: (paint: c.red, thickness: 1.4pt))
  for (x, name) in ((2 / 3, $2 \/ 3$), (2, $2$)) {
    circle((x * sx, E2 * sy), radius: 0.065, fill: c.red, stroke: none)
    line((x * sx, E2 * sy), (x * sx, 0), stroke: (paint: c.red, thickness: 0.4pt, dash: "dotted"))
    content((x * sx + (if x < 1 { 0.08 } else { 0 }), 0.06), anchor: "south", lab(size: 8pt, fill: c.red)[#name])
  }
  content((-0.1, E2 * sy + 0.05), anchor: "east", lab(size: 8pt, fill: c.red)[$-37.5$])
  content((4 / 3 * sx, E2 * sy + 0.07), anchor: "south", lab(size: 8pt, fill: c.red)[行ったり来たり])
  // 遠くへ去る
  let E3 = 62.5
  line((0, E3 * sy), (0.4 * sx, E3 * sy), stroke: (paint: c.orange, thickness: 0.5pt, dash: "dotted"))
  line((0.4 * sx, E3 * sy), (xe * sx, E3 * sy), stroke: (paint: c.orange, thickness: 1.4pt))
  circle((0.4 * sx, E3 * sy), radius: 0.065, fill: c.orange, stroke: none)
  content((-0.1, E3 * sy), anchor: "east", lab(size: 8pt, fill: c.orange)[$62.5$])
  content((3.2 * sx, E3 * sy + 0.08), anchor: "south", lab(size: 8pt, fill: c.orange)[近づいて、遠くへ去る])
})

// ── 第5章 ─────────────────────────────────────────────
// 図5.1：左は軌道 r = 1/(1 + 0.5 cos φ)、右は距離の逆数 1/r = 1 + 0.5 cos φ（2周分）
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.45
  let pt(ph) = (r05(ph) * calc.cos(ph) * s, r05(ph) * calc.sin(ph) * s)
  let num(p, n) = { circle(p, radius: 0.17, fill: white, stroke: (paint: c.red, thickness: 0.9pt)); content(p, text(size: 8pt, fill: c.red, weight: "bold", str(n))) }
  // 左：軌道
  line((-2 * s, 0), (2 / 3 * s, 0), stroke: (paint: c.line, thickness: 0.6pt))
  line((0, -s), (0, s), stroke: (paint: c.line, thickness: 0.6pt))
  line(..range(121).map(i => pt(360deg * i / 120)), stroke: (paint: c.red, thickness: 1.3pt))
  circle((0, 0), radius: 0.12, fill: c.orange, stroke: none)
  content((-0.1, -0.14), anchor: "north-east", lab(size: 8pt)[太陽])
  let C = -2 / 3 * s
  line((C - 0.07, -0.07), (C + 0.07, 0.07), stroke: (paint: c.sub, thickness: 0.8pt))
  line((C - 0.07, 0.07), (C + 0.07, -0.07), stroke: (paint: c.sub, thickness: 0.8pt))
  content((C, 0.12), anchor: "south", lab(size: 8pt, fill: c.sub)[楕円の中心])
  content((1 / 3 * s + 0.02, 0.05), anchor: "south", lab(size: 8pt)[$2 \/ 3$])
  content((-1.5 * s, -0.06), anchor: "north", lab(size: 8pt)[$2$])
  content((0.08, 0.6 * s), anchor: "west", lab(size: 8pt)[$1$])
  for (ph, n) in ((0deg, 1), (90deg, 2), (180deg, 3), (270deg, 4)) { num(pt(ph), n) }
  content((2 / 3 * s + 0.24, 0), anchor: "west", lab(size: 8pt, fill: c.red)[近点])
  content((-2 * s - 0.24, 0), anchor: "east", lab(size: 8pt, fill: c.red)[遠点])
  // 右：1/r と角
  group({
    translate((3.35, -1.35))
    let sx = 0.0083
    let sy = 1.6
    let stv = (paint: c.sub, thickness: 0.5pt)
    line((-0.1, 0), (720 * sx + 0.3, 0), stroke: stv, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((0, -0.1), (0, 1.5 * sy + 0.45), stroke: stv, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((720 * sx + 0.3, -0.12), anchor: "north-east", lab(size: 8pt, fill: c.sub)[2周])
    content((360 * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[1周])
    content((180 * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[半周])
    content((0, 1.5 * sy + 0.5), anchor: "south", lab(size: 8pt, fill: c.sub)[距離の逆数 $1 \/ r$])
    for (y, name) in ((0.5, $0.5$), (1, $1$), (1.5, $1.5$)) {
      line((0, y * sy), (720 * sx, y * sy), stroke: (paint: c.line, thickness: 0.5pt, dash: if y == 1 { "solid" } else { "dotted" }))
      content((-0.26, y * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[#name])
    }
    line((360 * sx, 0), (360 * sx, 1.5 * sy), stroke: (paint: c.line, thickness: 0.6pt))
    line(..range(145).map(i => { let ph = 720 * i / 144; (ph * sx, (1 + 0.5 * calc.cos(ph * 1deg)) * sy) }), stroke: (paint: c.red, thickness: 1.3pt))
    for (ph, n) in ((0, 1), (90, 2), (180, 3), (270, 4), (360, 1), (450, 2), (540, 3), (630, 4), (720, 1)) {
      num((ph * sx, (1 + 0.5 * calc.cos(ph * 1deg)) * sy), n)
    }
  })
})

// 図5.2：同じ p（= 1）で離心率 e の違う4つの軌道。色は図4.3と同じ
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.15
  let (xmin, xmax, ymax) = (-3.3, 1.3, 2.05)
  let conic(e) = {
    let lim = if e < 1 { 180deg } else if e == 1.0 { 179.5deg } else { calc.acos(-1 / e) - 0.5deg }
    let pts = ()
    for i in range(0, 721) {
      let ph = -lim + 2 * lim * i / 720
      let r = 1 / (1 + e * calc.cos(ph))
      let (x, y) = (r * calc.cos(ph), r * calc.sin(ph))
      if x >= xmin and x <= xmax and y >= -ymax and y <= ymax { pts.push((x * s, y * s)) }
    }
    pts
  }
  line((xmin * s, 0), (xmax * s, 0), stroke: (paint: c.line, thickness: 0.6pt))
  line(..conic(0.0), stroke: (paint: c.green, thickness: 1.3pt))
  line(..conic(0.5), stroke: (paint: c.red, thickness: 1.3pt))
  line(..conic(1.0), stroke: (paint: c.purple, thickness: 1.3pt, dash: "dashed"))
  line(..conic(1.5), stroke: (paint: c.orange, thickness: 1.3pt))
  circle((0, 0), radius: 0.12, fill: c.orange, stroke: none)
  content((-0.1, -0.14), anchor: "north-east", lab(size: 8pt)[太陽])
  let xl = 1.75
  for (y, col, body) in ((1.55, c.green, [円（$e = 0$）：$E = -50$]), (0.85, c.red, [楕円（$e = 0.5$）：$E = -37.5$]), (0.15, c.purple, [放物線（$e = 1$）：$E = 0$]), (-0.55, c.orange, [双曲線（$e = 1.5$）：$E = 62.5$])) {
    line((xl, y), (xl + 0.55, y), stroke: (paint: col, thickness: 1.5pt, dash: if col == c.purple { "dashed" } else { "solid" }))
    content((xl + 0.7, y), anchor: "west", lab(fill: col, body))
  }
})

// 図5.3：e = 0.5 の軌道で、周期の 1/8 の時間に掃く面積。近点のまわり ±66.51°、遠点のまわり ±8.73°（ケプラー方程式を解いた値）
#let fig53 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.75
  let pt(ph) = (r05(ph) * calc.cos(ph) * s, r05(ph) * calc.sin(ph) * s)
  let sector(fa, fb, n) = ((0, 0),) + range(n + 1).map(i => pt(fa + (fb - fa) * i / n))
  let (f1, f2) = (66.51deg, 8.73deg)
  let sty = (fill: c.purple.transparentize(72%), stroke: (paint: c.purple, thickness: 0.7pt))
  line(..sector(-f1, f1, 40), close: true, ..sty)
  line(..sector(180deg - f2, 180deg + f2, 16), close: true, ..sty)
  line(..range(181).map(i => pt(360deg * i / 180)), stroke: (paint: c.red, thickness: 1.3pt))
  line(..range(21).map(i => pt(-f1 + 2 * f1 * i / 20)), stroke: (paint: c.red, thickness: 3pt))
  line(..range(9).map(i => pt(180deg - f2 + 2 * f2 * i / 8)), stroke: (paint: c.red, thickness: 3pt))
  for ph in (110deg, 250deg) { line(pt(ph), pt(ph + 5deg), stroke: (paint: c.red, thickness: 1.3pt), mark: (end: "stealth", fill: c.red, scale: 0.55)) }
  circle((0, 0), radius: 0.13, fill: c.orange, stroke: none)
  content((-0.05, 0.2), anchor: "south-east", lab(size: 8pt)[太陽])
  content((2 / 3 * s + 0.15, 0), anchor: "west", lab(fill: c.red)[近い：速い])
  content((-2 * s - 0.15, 0), anchor: "east", lab(fill: c.red)[遠い：遅い])
})

// ── 第6章 ─────────────────────────────────────────────
// 図6.1：左は逆2乗の引力の U_eff（|最小値| = 1 とする −2/x + 1/x²）。右は4乗に反比例する引力の U_eff（−1/(3x³) + 1/(2x²)）
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.2
  let axes(ox, ylo, yhi) = {
    let st = (paint: c.sub, thickness: 0.6pt)
    line((ox, 0), (ox + 4.0 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((ox, ylo), (ox, yhi), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((ox + 4.0 * sx + 0.05, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[距離])
    content((ox + 0.1, yhi), anchor: "west", lab(size: 8pt, fill: c.blue)[$U_"eff"$])
  }
  let ball(p) = circle(p, radius: 0.11, fill: c.green, stroke: none)
  let hop(a, b) = line(a, b, stroke: (paint: c.red, thickness: 1.2pt), mark: (end: "stealth", fill: c.red, scale: 0.5))
  // 左
  let ua(x) = -2 / x + 1 / (x * x)
  let sya = 1.25
  axes(0, -1.6, 1.3)
  line(..range(101).map(i => { let x = 0.43 + 3.4 * i / 100; (x * sx, ua(x) * sya) }), stroke: (paint: c.blue, thickness: 1.4pt))
  ball((sx, -sya + 0.11))
  // 振動の範囲 E = −0.8：x = (2 ± √0.8)/1.6
  let q = calc.sqrt(1 - 0.8)
  let (xa, xb) = (1 / (1 + q), 1 / (1 - q))
  line((xa * sx, -0.8 * sya), (xb * sx, -0.8 * sya), stroke: (paint: c.red, thickness: 1.2pt), mark: (start: "stealth", end: "stealth", fill: c.red, scale: 0.45))
  content((xb * sx + 0.12, -0.8 * sya - 0.12), anchor: "west", lab(size: 8pt, fill: c.red)[距離が振動するだけ])
  content((2.0 * sx, -1.75), anchor: "north", lab[距離の2乗に反比例：谷の底])
  // 右
  let ox = 7.0
  let ub(x) = -1 / (3 * x * x * x) + 1 / (2 * x * x)
  let syb = 6.0
  axes(ox, -1.6, 1.3)
  line(..range(101).map(i => { let x = 0.572 + 3.25 * i / 100; (ox + x * sx, ub(x) * syb) }), stroke: (paint: c.blue, thickness: 1.4pt))
  ball((ox + sx, ub(1) * syb + 0.11))
  hop((ox + 0.78 * sx, 0.85), (ox + 0.5 * sx, -0.35))
  hop((ox + 1.22 * sx, ub(1.22) * syb + 0.2), (ox + 1.95 * sx, ub(1.95) * syb + 0.2))
  content((ox + 1.6 * sx, ub(1.4) * syb + 0.42), anchor: "south-west", lab(size: 8pt, fill: c.red)[どんどん離れていく])
  content((ox + 2.0 * sx, -1.75), anchor: "north", lab[距離の4乗に反比例：山の頂上])
})

// 図6.2：歩調のずれた軌道。r = r0 (1 − A cos νφ)、ν = ω_r/ω_φ = 0.88、A = 0.3（円からのずれは大きく描いてある）
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let r0 = 1.3
  let A = 0.3
  let nu = 0.88
  let phmax = 2 * calc.pi * 3 / nu
  let rr(ph) = r0 * (1 - A * calc.cos(nu * ph))
  line(..range(0, 601).map(i => { let ph = phmax * i / 600; (rr(ph) * calc.cos(ph), rr(ph) * calc.sin(ph)) }), stroke: (paint: c.red, thickness: 1pt))
  let rmin = r0 * (1 - A)
  for k in range(0, 4) {
    let ph = 2 * calc.pi * k / nu
    line((0, 0), (1.5 * r0 * calc.cos(ph), 1.5 * r0 * calc.sin(ph)), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
    circle((rmin * calc.cos(ph), rmin * calc.sin(ph)), radius: 0.08, fill: c.ink, stroke: none)
    content((1.64 * r0 * calc.cos(ph), 1.64 * r0 * calc.sin(ph)), text(size: 9pt, weight: "bold", str(k + 1)))
  }
  let dl = 2 * calc.pi * (1 / nu - 1)
  arc((0, 0), start: 0deg, stop: dl * 1rad, radius: 0.5, anchor: "origin", stroke: (paint: c.blue, thickness: 1pt), mark: (end: "stealth", fill: c.blue, scale: 0.4))
  content((2.2, 0.62), anchor: "west", lab(fill: c.blue)[約 $49 degree$ ずつ進む])
  line((2.15, 0.62), (0.5 * calc.cos(dl / 2), 0.5 * calc.sin(dl / 2)), stroke: (paint: c.blue, thickness: 0.4pt))
  circle((0, 0), radius: 0.12, fill: c.orange, stroke: none)
  content((-0.15, -0.1), anchor: "north-east", lab(size: 8pt)[太陽])
})

// 図3.2　図5.3と同じ楕円を斜めと真上から見る。
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for (x, k) in ((0, 0.42), (7, 1)) {
    let p(a) = (x + 1.5 * r05(a) * calc.cos(a), 1.5 * k * r05(a) * calc.sin(a))
    if x == 0 {
      line((-3.7, -1.05), (1.1, -1.05), (2, 1.05), (-2.8, 1.05), close: true, fill: c.blue-l, stroke: c.blue + 0.5pt)
      arr((0, 0), (0, 1.85), color: c.purple, w: 1.3pt)
      content((0.22, 1.58), anchor: "west", lab(fill: c.purple)[角運動量])
      content((-1, -1.39), lab(fill: c.blue)[軌道面])
    } else {
      for (a, d) in ((0deg, 66.51deg), (180deg, 8.73deg)) {
        line((x, 0), ..range(61).map(i => p(a - d + d * i / 30)), close: true,
          fill: c.purple.transparentize(67%), stroke: c.purple + 0.8pt)
      }
      content((x - 1.5, 0.68), lab(fill: c.purple)[遠い側])
      content((x + 1.23, 1.28), lab(fill: c.purple)[近い側])
    }
    line(..range(181).map(i => p(2deg * i)), stroke: c.red + 1pt)
    arr(p(110deg), p(120deg), color: c.red)
    circle((x, 0), radius: 0.105, fill: c.orange, stroke: none)
  }
})

// 図4.2　同じ角運動量で引力と回転の分を順に足す。
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for (x, r, label) in ((0, 1, [距離1]), (6.4, 0.5, [距離 $1/2$])) {
    let u = -100 / r
    let sum = Ueff(r)
    let y = 0.012 * u
    let h = 0.012 * sum
    line((x - 0.5, 0), (x + 3.45, 0), stroke: c.sub + 0.5pt)
    content((x + 1, 0.37), lab(label))
    arr((x, 0), (x, y), color: c.blue, w: 1.4pt)
    line((x, y), (x + 1.9, y), stroke: (paint: c.sub, dash: "dashed"))
    arr((x + 1.9, y), (x + 1.9, h), color: c.orange, w: 1.4pt)
    content((x - 0.17, y / 2), anchor: "east", lab(fill: c.blue)[引力の分 $#u$])
    content((x + 0.95, (y + h) / 2), lab(fill: c.orange)[$+#(sum - u)$])
    line((x + 1.9, h), (x + 2.38, h), stroke: c.blue + 2pt)
    content((x + 2.43, h - 0.22), anchor: "west", lab(fill: c.blue)[計 $#sum$])
    content((x + 1.9, y - 0.32), lab(fill: c.orange)[回る分])
  }
})
