// 読み物第7巻の図（CeTZ）
// 曲線はすべて式から描く。式と、図に書いた数は checks/check_r07.py で確かめる。
// 色の意味（章をまたいで同じ）：速度と道すじ＝橙、重力（とそのトルク）＝赤、手・糸・面の力＝青、
//   加速度と、回転にかかわる向き（角速度・角運動量・回る向き・曲がる角）＝緑、慣性力＝紫の破線（いつも破線）。
// 章のファイルからは、使う図の名前だけを import する（companion.typ の部品を上書きしないように）。

#import "@preview/cetz:0.5.3"
#import "/template/common/physics.typ": c
#import "/template/common/figs.typ": arr, curve, lab

#let cv = c.orange   // 速度・道すじ
#let cg = c.red      // 重力
#let cf = c.blue     // 手・糸・面の力
#let cr = c.green    // 加速度・回転の向き
#let ci = c.purple   // 慣性力（破線）

// 破線の矢印（慣性力）。先だけを実線の矢印で描く
#let darr(a, b, color: ci, w: 1.2pt) = {
  let (dx, dy) = (b.at(0) - a.at(0), b.at(1) - a.at(1))
  let n = calc.sqrt(dx * dx + dy * dy)
  let m = (b.at(0) - 0.13 * dx / n, b.at(1) - 0.13 * dy / n)
  cetz.draw.line(a, m, stroke: (paint: color, thickness: w, dash: "densely-dashed"))
  arr((b.at(0) - 0.16 * dx / n, b.at(1) - 0.16 * dy / n), b, color: color, w: w)
}
// 両矢印の寸法線
#let dim(a, b, color: c.ink) = cetz.draw.line(a, b, stroke: (paint: color, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: color, scale: 0.4))
// 回る向きの弧（度で渡す）
#let turn(o, r, a0, a1, color: cr, w: 1pt) = cetz.draw.arc(o, start: a0, stop: a1, radius: r, anchor: "origin", stroke: (paint: color, thickness: w), mark: (end: "stealth", fill: color, scale: 0.5))

// ── 見取り図（はじめに図0.1、おわりに図0.2）─────────────────
// route: true のとき、この巻でたどった3本の道を、章の番号つきの太い線で重ねる
#let map-draw(route: false) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let node(p, w, h, body, col, fc) = {
    rect((p.at(0) - w, p.at(1) - h), (p.at(0) + w, p.at(1) + h), radius: 0.12, fill: fc, stroke: (paint: col, thickness: 1pt))
    content(p, box(width: w * 2cm - 4pt, align(center, par(leading: 0.55em, justify: false, first-line-indent: 0em, text(size: 9pt, weight: "bold", fill: col, body)))))
  }
  let st = (paint: c.sub, thickness: 0.8pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  let hw = 2.1
  let xs = (2.1, 7.0, 11.9)
  let yh = -1.55                    // 道の名前の箱
  let ys = (-2.85, -4.0, -5.15)     // その下の箱
  let (hh, hi) = (0.36, 0.46)
  let rt = (paint: c.purple.transparentize(45%), thickness: 5pt, cap: "round", join: "round")
  let rail(x) = x - hw + 0.22
  let inn = 0.55                    // 下の箱の左端（道の名前の箱の左端から）
  // たどった道（太い線）は、箱と矢印の下に敷く
  if route {
    line((xs.at(1) - 1.4, -0.4), (xs.at(0), yh + hh), stroke: rt)
    line((xs.at(1), -0.4), (xs.at(1), yh + hh), stroke: rt)
    line((xs.at(1) + 1.4, -0.4), (xs.at(2), yh + hh), stroke: rt)
    for (x, k) in ((xs.at(0), 2), (xs.at(1), 3)) {
      line((rail(x), yh - hh), (rail(x), ys.at(k - 1)), stroke: rt)
      for i in range(k) { line((rail(x), ys.at(i)), (x - hw + inn, ys.at(i)), stroke: rt) }
    }
    line((xs.at(2), yh - hh), (xs.at(2), ys.at(2) + hi), stroke: rt)
  }
  node((xs.at(1), 0), 2.4, 0.42, [運動の法則 $m bold(a) = bold(F)$], c.ink, c.gray-l)
  line((xs.at(1) - 1.4, -0.42), (xs.at(0), yh + hh + 0.05), stroke: st, mark: mk)
  line((xs.at(1), -0.42), (xs.at(1), yh + hh + 0.05), stroke: st, mark: mk)
  line((xs.at(1) + 1.4, -0.42), (xs.at(2), yh + hh + 0.05), stroke: st, mark: mk)
  let cols = ((cr, c.green-l), (c.blue, c.blue-l), (c.orange, c.orange-l))
  for (i, name) in ((0, [回る物体に使う]), (1, [立場を変えて使う]), (2, [曲がり方から逆に読む])) {
    node((xs.at(i), yh), hw, hh, name, cols.at(i).at(0), cols.at(i).at(1))
  }
  // 左と中の道：道の名前の箱から枝分かれする
  let item(i, k, cond, res) = {
    let x = xs.at(i)
    let y = ys.at(k)
    line((rail(x), y), (x - hw + inn - 0.05, y), stroke: st, mark: mk)
    let w = hw - inn / 2
    node((x + inn / 2, y), w, hi, [#text(size: 8pt, weight: "regular", fill: c.sub, cond)\ #res], cols.at(i).at(0), white)
  }
  for (i, k) in ((0, 2), (1, 3)) { line((rail(xs.at(i)), yh - hh), (rail(xs.at(i)), ys.at(k - 1)), stroke: st) }
  item(0, 0, [軸に沿ったトルクは], [回る速さを変える])
  item(0, 1, [軸に垂直なトルクは], [軸の向きを変える])
  item(1, 0, [一定の速度で動く立場], [法則は同じ形のまま])
  item(1, 1, [加速する立場], [慣性力を1つ加える])
  item(1, 2, [回る立場], [遠心力とコリオリ力])
  // 右の道：上から順につながる
  for (k, name) in ((0, [ねらいのずれ]), (1, [曲がる角]), (2, [的の大きさ])) {
    node((xs.at(2), ys.at(k)), hw - inn / 2, 0.34, name, cols.at(2).at(0), white)
  }
  line((xs.at(2), yh - hh), (xs.at(2), ys.at(0) + 0.4), stroke: st, mark: mk)
  line((xs.at(2), ys.at(0) - 0.34), (xs.at(2), ys.at(1) + 0.4), stroke: st, mark: mk)
  line((xs.at(2), ys.at(1) - 0.34), (xs.at(2), ys.at(2) + 0.4), stroke: st, mark: mk)
  content((xs.at(2) + 0.15, (ys.at(0) + ys.at(1)) / 2), anchor: "west", lab(size: 8pt, fill: c.sub)[力が曲げる])
  content((xs.at(2) + 0.15, (ys.at(1) + ys.at(2)) / 2), anchor: "west", lab(size: 8pt, fill: c.sub)[数えて面積に直す])
  if route {
    let tag(p, n) = {
      circle(p, radius: 0.2, fill: c.purple, stroke: none)
      content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
    }
    let xr(i) = xs.at(i) + hw
    tag((xr(0), ys.at(0) + hi), 1)
    tag((xr(0), ys.at(1) + hi), 2)
    tag((xr(1), ys.at(0) + hi), 3)
    tag((xr(1), ys.at(1) + hi), 3)
    tag((xr(1), ys.at(2) + hi), 4)
    tag((xr(2) - inn / 2, ys.at(2) - 0.3), 5)
  }
})
#let figmap = map-draw(route: false)
#let figmap2 = map-draw(route: true)

// ── 第1章 ─────────────────────────────────────────────
// 図1.1：上から見たドア（幅 0.80 m、質量 15 kg、I = 3.2 kg·m²）。面に垂直に 8.0 N で押す。
// 1 s 後の角 = α t²/2：0.20 m なら 0.25 rad、0.60 m なら 0.75 rad（1 m を 4.0 cm で描く）
#let door11(ox, s, ang, title, slab, alab) = {
  import cetz.draw: *
  let k = 4.0
  let w = 0.80 * k
  group({
    translate((ox, 0))
    content((w / 2, 2.4), anchor: "south", text(size: 8.5pt, weight: "bold", title))
    line((0, 0), (w, 0), stroke: (paint: c.sub, thickness: 2.4pt, dash: "dashed"))
    line((0, 0), (w * calc.cos(ang * 1rad), w * calc.sin(ang * 1rad)), stroke: (paint: c.ink, thickness: 3pt))
    circle((0, 0), radius: 0.12, fill: white, stroke: (paint: c.ink, thickness: 1pt))
    turn((0, 0), 1.75, 0deg, ang * 1rad, w: 1.1pt)
    content((1.92 * calc.cos(ang / 2 * 1rad), 1.92 * calc.sin(ang / 2 * 1rad)), anchor: "west", box(fill: white, inset: 1pt, lab(size: 8pt, fill: cr)[#alab]))
    arr((s * k, -1.0), (s * k, -0.08), color: cf, w: 1.5pt)
    content((s * k + 0.1, -0.7), anchor: "west", lab(size: 8pt, fill: cf)[8.0 N])
    dim((0, -1.25), (s * k, -1.25))
    line((0, -0.15), (0, -1.35), stroke: (paint: c.line, thickness: 0.5pt))
    content((s * k + 0.12, -1.25), anchor: "west", lab(size: 8pt)[#slab])
  })
}
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  door11(0, 0.20, 0.25, [ちょうつがいの近くを押す], [0.20 m], [1 s で約 14°])
  door11(6.2, 0.60, 0.75, [3倍遠いところを押す], [0.60 m], [1 s で約 43°])
  content((-0.2, 0.12), anchor: "south-east", lab(size: 8pt)[ちょうつがい])
})

// 図1.2：長さ 5.0 m のはしご。足もとは壁から 3.0 m、上の端は高さ 4.0 m（1 m を 0.8 cm、100 N を 1.3 cm で描く）
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let k = 0.8
  let f = 0.013
  let (A, B, G) = ((3 * k, 0), (0, 4 * k), (1.5 * k, 2 * k))
  line((0, -0.02), (0, 4.55 * k), stroke: (paint: c.ink, thickness: 1pt))
  line((-0.02, 0), (5.2 * k, 0), stroke: (paint: c.ink, thickness: 1pt))
  line(A, B, stroke: (paint: c.sub.lighten(30%), thickness: 3.4pt))
  // 力
  arr(G, (G.at(0), G.at(1) - 100 * f), color: cg, w: 1.3pt)
  content((G.at(0) - 0.1, G.at(1) - 0.75), anchor: "east", lab(size: 8pt, fill: cg)[重力\ 100 N])
  arr(A, (A.at(0), 100 * f), color: cf, w: 1.3pt)
  content((A.at(0) + 0.12, 0.95), anchor: "west", lab(size: 8pt, fill: cf)[床が支える力 100 N])
  arr((A.at(0) - 0.02, 0.09), (A.at(0) - 37.5 * f, 0.09), color: cf, w: 1.3pt)
  content((A.at(0) + 0.12, 0.3), anchor: "west", lab(size: 8pt, fill: cf)[床の摩擦力 37.5 N])
  arr(B, (37.5 * f, B.at(1)), color: cf, w: 1.3pt)
  content((37.5 * f + 0.1, B.at(1) + 0.03), anchor: "west", lab(size: 8pt, fill: cf)[壁が押す力 37.5 N])
  circle(G, radius: 0.06, fill: c.ink, stroke: none)
  circle(A, radius: 0.08, fill: c.ink, stroke: none)
  // 寸法
  dim((-0.4, 0), (-0.4, 4 * k))
  content((-0.5, 2 * k), anchor: "east", lab(size: 8pt)[4.0 m])
  line((G.at(0), -0.05), (G.at(0), -0.42), stroke: (paint: c.line, thickness: 0.5pt))
  line((A.at(0), -0.05), (A.at(0), -0.42), stroke: (paint: c.line, thickness: 0.5pt))
  dim((G.at(0), -0.35), (A.at(0), -0.35))
  content(((G.at(0) + A.at(0)) / 2, -0.43), anchor: "north", lab(size: 8pt)[1.5 m])
  content((A.at(0) + 0.1, -0.12), anchor: "north-west", lab(size: 8pt)[足もと])
})

// 図1.3：転がる車輪 ＝ 進む動き ＋ 回る動き。3.0 m/s を 0.85 cm で描く
#let fig13 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 0.85
  let u = 0.85
  let wheel(ox, title, top, mid, bot, lt, lm, lb) = {
    group({
      translate((ox, 0))
      line((-1.35, 0), (1.95, 0), stroke: (paint: c.sub, thickness: 0.8pt))
      circle((0, R), radius: R, fill: c.gray-l, stroke: (paint: c.ink, thickness: 1.1pt))
      content((0.2, 2 * R + 0.62), anchor: "south", text(size: 8.5pt, weight: "bold", title))
      for (y, v, name) in ((2 * R, top, lt), (R, mid, lm), (0, bot, lb)) {
        if v != 0 {
          arr((0, y), (v * u, y), color: cv, w: 1.4pt)
          if y == 0 { content((v * u, -0.12), anchor: "north", lab(size: 8pt, fill: cv)[#name]) } else { content((v * u + 0.08, y), anchor: "west", lab(size: 8pt, fill: cv)[#name]) }
        } else if y == 0 {
          content((0, -0.12), anchor: "north", lab(size: 8pt, fill: cv)[#name])
        } else {
          content((0.12, y + 0.05), anchor: "south-west", lab(size: 8pt, fill: cv)[#name])
        }
        circle((0, y), radius: 0.06, fill: if v == 0 { cv } else { c.ink }, stroke: none)
      }
    })
  }
  wheel(0, [進む動き], 1, 1, 1, [3.0], [3.0], [3.0])
  wheel(5.0, [重心のまわりの回転], 1, 0, -1, [3.0], [0], [3.0])
  wheel(9.8, [転がる動き], 2, 1, 0, [6.0], [3.0], [0])
  content((2.75, R), text(size: 14pt, weight: "bold", [＋]))
  content((7.75, R), text(size: 14pt, weight: "bold", [＝]))
})

// 図1.4：左は、同じ高さから同時に転がした球と輪。球が下に着いたとき、輪は 7/10 のところ（加速度の比 1/2 : 5/7）。
// 右は、重力のした仕事の分かれ方。輪は 1/2 と 1/2、球は 5/7 と 2/7
#let fig14 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let th = 20deg
  let L = 5.4
  let R = 0.3
  let d = (calc.cos(th), -calc.sin(th))
  let n = (calc.sin(th), calc.cos(th))
  let H = L * calc.sin(th)
  let W = L * calc.cos(th)
  line((0, 0), (W, 0), (0, H), close: true, fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.8pt))
  let ell = 4.6     // 転がった距離（球）
  let s0 = 0.35
  let at(s) = ((s0 + s) * d.at(0) + R * n.at(0), H + (s0 + s) * d.at(1) + R * n.at(1))
  // 出発点
  circle(at(0), radius: R, stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"))
  content((at(0).at(0) + 0.1, at(0).at(1) + 0.38), anchor: "south", lab(size: 8pt, fill: c.sub)[出発])
  // 輪と球
  circle(at(0.7 * ell), radius: R - 0.03, fill: white, stroke: (paint: c.ink, thickness: 2.2pt))
  content((at(0.7 * ell).at(0) + 0.05, at(0.7 * ell).at(1) + 0.38), anchor: "south", lab(size: 8.5pt)[輪])
  circle(at(ell), radius: R, fill: c.sub.lighten(35%), stroke: (paint: c.ink, thickness: 0.9pt))
  content((at(ell).at(0) + 0.05, at(ell).at(1) + 0.38), anchor: "south", lab(size: 8.5pt)[球])
  // エネルギーの分かれ方
  let bx = 7.2
  let bw = 5.4
  content((bx + bw / 2, 2.28), anchor: "south", text(size: 8.5pt, weight: "bold")[重力のした仕事の分かれ方])
  for (y, name, fr) in ((1.35, [球], 5 / 7), (0.35, [輪], 1 / 2)) {
    rect((bx, y), (bx + bw * fr, y + 0.62), fill: c.orange-l, stroke: (paint: cv, thickness: 0.9pt))
    rect((bx + bw * fr, y), (bx + bw, y + 0.62), fill: c.green-l, stroke: (paint: cr, thickness: 0.9pt))
    content((bx - 0.12, y + 0.31), anchor: "east", lab(size: 8.5pt)[#name])
  }
  content((bx + bw * 5 / 14, 1.66), lab(size: 8pt, fill: cv)[進む分 5/7])
  content((bx + bw * 6 / 7, 1.66), lab(size: 8pt, fill: cr)[回る分 2/7])
  content((bx + bw / 4, 0.66), lab(size: 8pt, fill: cv)[進む分 1/2])
  content((bx + bw * 3 / 4, 0.66), lab(size: 8pt, fill: cr)[回る分 1/2])
})

// ── 第2章 ─────────────────────────────────────────────
// 図2.2：回る円板と角速度ベクトル。点の速度は ω×r で、軸からの距離に比例する（斜め上から見た図。奥行きを k 倍に縮める）
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let S = 2.3
  let k = 0.36
  let p(r, a) = (r * calc.cos(a), k * r * calc.sin(a))
  line((0, -1.35), (0, -k * S), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  line(..range(73).map(i => p(S, 5deg * i)), close: true, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.9pt))
  line(..range(73).map(i => p(S / 2, 5deg * i)), close: true, stroke: (paint: c.line, thickness: 0.6pt))
  line((0, 0), p(S, -55deg), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  let vs = 0.55
  for (r, a) in ((S, -55deg), (S / 2, -55deg), (S, 35deg), (S, 125deg), (S, 215deg)) {
    let q = p(r, a)
    let v = (-r * calc.sin(a) * vs, k * r * calc.cos(a) * vs)
    circle(q, radius: 0.06, fill: c.ink, stroke: none)
    arr(q, (q.at(0) + v.at(0), q.at(1) + v.at(1)), color: cv, w: 1.3pt)
  }
  content((p(S, -55deg).at(0) + 1.15, p(S, -55deg).at(1) + 0.18), anchor: "west", lab(size: 8pt, fill: cv)[点の速度（場所ごとに別の向き）])
  arr((0, 0), (0, 2.0), color: cr, w: 2pt, s: 0.7)
  circle((0, 0), radius: 0.06, fill: c.ink, stroke: none)
  content((0.18, 1.8), anchor: "west", lab(size: 8.5pt, fill: cr)[角速度ベクトル $bold(omega)$（軸の向き、1本）])
  // 軸のまわりの回る向き（上から見て反時計回り）
  let q(a) = (0.42 * calc.cos(a), 1.12 + k * 0.42 * calc.sin(a))
  line(..range(28).map(i => q(120deg + 10deg * i)), stroke: (paint: cr, thickness: 1pt), mark: (end: "stealth", fill: cr, scale: 0.45))
})

// 図2.3：止まったこま（左）と回っているこま（右）に、同じ重力のトルクが短い時間 Δt だけ加える N Δt。
// 斜め上から見た図：(x, y, z) → (x, z + k y)。こまは方位 ph に、鉛直から角 th だけ傾く。N は傾きの真横（水平）を向く
#let top22(ox, spinning) = {
  import cetz.draw: *
  let k = 0.36
  let th = 32deg
  let ph = -35deg
  let P(x, y, z) = (x, z + k * y)
  let ax(l, a) = P(l * calc.sin(th) * calc.cos(a), l * calc.sin(th) * calc.sin(a), l * calc.cos(th))
  let nd = 0.95     // N Δt の長さ（左右で同じ）
  let nv(a) = (-nd * calc.sin(a), k * nd * calc.cos(a))
  group({
    translate((ox, 0))
    line((-1.9, 0), (2.5, 0), stroke: (paint: c.sub, thickness: 0.8pt))
    line((0, 0), (0, 3.15), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
    let Lm = 3.0
    if spinning {
      // L の先が動く水平な円
      line(..range(73).map(i => ax(Lm, 5deg * i)), close: true, stroke: (paint: cr, thickness: 0.7pt, dash: "dashed"))
    }
    // 本体（軸に垂直な円板を楕円で）
    let g = ax(1.75, ph)
    let e = (g.at(0) / 1.75, g.at(1) / 1.75)
    let en = calc.sqrt(e.at(0) * e.at(0) + e.at(1) * e.at(1))
    let (ex, ey) = (e.at(0) / en, e.at(1) / en)
    let pts = range(73).map(i => { let a = 5deg * i; let (u, v) = (0.72 * calc.cos(a), 0.2 * calc.sin(a)); (g.at(0) + u * ey + v * ex, g.at(1) - u * ex + v * ey) })
    line((0, 0), g, stroke: (paint: c.ink, thickness: 1.6pt))
    line(..pts, close: true, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.9pt))
    line(g, ax(2.3, ph), stroke: (paint: c.ink, thickness: 1.6pt))
    arr(g, (g.at(0), g.at(1) - 0.8), color: cg, w: 1.1pt)
    content((g.at(0) + 0.1, g.at(1) - 0.62), anchor: "west", lab(size: 8pt, fill: cg)[重力])
    if spinning {
      let tip = ax(Lm, ph)
      arr((0, 0), tip, color: cr, w: 2pt, s: 0.7)
      let v = nv(ph)
      let t2 = (tip.at(0) + v.at(0), tip.at(1) + v.at(1))
      arr(tip, t2, color: cg, w: 1.4pt)
      content((t2.at(0) + 0.08, t2.at(1) + 0.02), anchor: "west", lab(size: 8.5pt, fill: cg)[$bold(N) Delta t$])
      content((tip.at(0) + 0.16, tip.at(1) - 0.06), anchor: "north-west", lab(size: 8.5pt, fill: cr)[$bold(L)$])
      circle(tip, radius: 0.05, fill: cr, stroke: none)
    } else {
      let v = nv(ph)
      arr((0, 0), v, color: cg, w: 1.4pt)
      content((v.at(0) + 0.08, v.at(1) - 0.04), anchor: "west", lab(size: 8.5pt, fill: cg)[$bold(N) Delta t$])
      // 倒れる向き
      let a = ax(2.5, ph)
      arr((a.at(0) + 0.1, a.at(1) - 0.02), (a.at(0) + 0.72, a.at(1) - 0.75), color: cv, w: 1.3pt)
      content((a.at(0) + 0.75, a.at(1) - 0.42), anchor: "west", lab(size: 8.5pt, fill: cv)[倒れる])
    }
    circle((0, 0), radius: 0.06, fill: c.ink, stroke: none)
    content((0.25, 3.5), anchor: "south", text(size: 8.5pt, weight: "bold", if spinning [速く回っているこま] else [止まったこま]))
    content((0.25, -0.15), anchor: "north", lab(size: 8pt, fill: c.sub, if spinning [大きな $bold(L)$ の先に、横向きの分が加わる] else [もとの角運動量は0]))
  })
}
#let fig23 = cetz.canvas(length: 1cm, {
  top22(0, false)
  top22(6.7, true)
})

// ── 第3章 ─────────────────────────────────────────────
// 図3.1：20 m/s で走る電車の中で、高さ 1.2 m から落としたボール。左は電車の中から、右は地面から。
// 0.495 s を3等分した時刻の位置（横は縦より縮めて描く）
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let h = 1.75
  let D = 5.4
  let car(x, on) = {
    let s = if on { (paint: c.ink, thickness: 0.9pt) } else { (paint: c.sub, thickness: 0.6pt, dash: "dashed") }
    rect((x - 0.85, 0.32), (x + 0.85, 2.6), radius: 0.12, stroke: s, fill: if on { c.gray-l } else { none })
    for dx in (-0.5, 0.5) { circle((x + dx, 0.16), radius: 0.15, stroke: s, fill: white) }
  }
  let ball(x, i, n) = circle((x, 0.42 + h - h * (i / n) * (i / n)), radius: 0.085, fill: cv, stroke: none)
  // 左
  car(0, true)
  line((-1.3, 0), (1.3, 0), stroke: (paint: c.sub, thickness: 0.8pt))
  line((0, 0.42 + h), (0, 0.42), stroke: (paint: cv, thickness: 0.7pt, dash: "dashed"))
  for i in range(4) { ball(0, i, 3) }
  dim((-1.1, 0.42), (-1.1, 0.42 + h))
  content((-1.18, 1.3), anchor: "east", lab(size: 8pt)[1.2 m])
  content((0, 2.75), anchor: "south", text(size: 8.5pt, weight: "bold")[電車の中から見ると])
  // 右
  let x0 = 3.6
  line((x0 - 1.1, 0), (x0 + D + 1.9, 0), stroke: (paint: c.sub, thickness: 0.8pt))
  car(x0, false)
  car(x0 + D, true)
  line(..range(41).map(i => (x0 + D * i / 40, 0.42 + h - h * (i / 40) * (i / 40))), stroke: (paint: cv, thickness: 0.7pt, dash: "dashed"))
  for i in range(4) { ball(x0 + D * i / 3, i, 3) }
  dim((x0, -0.25), (x0 + D, -0.25))
  content((x0 + D / 2, -0.33), anchor: "north", lab(size: 8pt)[電車もボールも 9.9 m 進む])
  arr((x0 + D + 0.98, 1.5), (x0 + D + 1.8, 1.5), color: cv, w: 1.2pt)
  content((x0 + D + 1.4, 1.6), anchor: "south", lab(size: 8pt, fill: cv)[20 m/s])
  content((x0 + D / 2, 2.75), anchor: "south", text(size: 8.5pt, weight: "bold")[地面から見ると])
})

// 図3.2：右向きに加速する電車につるしたおもり。左は地面の立場（力は2つ）、右は電車の中の立場（慣性力を加えて3つ）。
// 傾きは 24° に描く（本当は 12° ほど）。力の長さは重力 : 慣性力 : 糸 = 1 : tan : 1/cos に合わせる
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let th = 24deg
  let G = 1.15
  let panel(ox, inside) = group({
    translate((ox, 0))
    let sk = (paint: c.ink, thickness: 0.9pt)
    rect((-2.3, 0.32), (2.3, 3.35), radius: 0.14, stroke: sk, fill: c.gray-l)
    for dx in (-1.5, 1.5) { circle((dx, 0.16), radius: 0.15, stroke: sk, fill: white) }
    line((-2.7, 0), (2.7, 0), stroke: (paint: c.sub, thickness: 0.8pt))
    let top = (0.35, 3.35)
    let l = 1.55
    let b = (top.at(0) - l * calc.sin(th), top.at(1) - l * calc.cos(th))
    line(top, (top.at(0), top.at(1) - 1.75), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
    line(top, b, stroke: (paint: c.ink, thickness: 0.8pt))
    let T = G / calc.cos(th)
    arr(b, (b.at(0) + T * calc.sin(th), b.at(1) + T * calc.cos(th)), color: cf, w: 1.5pt)
    content((b.at(0) - 0.02, b.at(1) + 0.62), anchor: "east", lab(size: 8pt, fill: cf)[糸の力])
    arr(b, (b.at(0), b.at(1) - G), color: cg, w: 1.5pt)
    content((b.at(0) + 0.12, b.at(1) - 0.85), anchor: "west", lab(size: 8pt, fill: cg)[重力])
    if inside {
      darr((b.at(0) - 0.08, b.at(1)), (b.at(0) - G * calc.tan(th) - 0.08, b.at(1)), w: 1.5pt)
      content((b.at(0) - G * calc.tan(th) - 0.12, b.at(1) - 0.16), anchor: "north", lab(size: 8pt, fill: ci)[慣性力])
      content((0.5, 1.55), anchor: "west", lab(size: 8pt)[つり合って\ 止まっている])
    } else {
      arr((b.at(0) + 0.8, b.at(1) - 0.12), (b.at(0) + 1.5, b.at(1) - 0.12), color: cr, w: 1.5pt)
      content((b.at(0) + 0.8, b.at(1) - 0.3), anchor: "north-west", lab(size: 8pt, fill: cr)[加速度])
    }
    circle(b, radius: 0.12, fill: c.ink, stroke: none)
    content((0, 3.5), anchor: "south", text(size: 8.5pt, weight: "bold", if inside [電車の中から見ると] else [地面から見ると]))
  })
  panel(0, false)
  panel(6.2, true)
})

// ── 第4章 ─────────────────────────────────────────────
// 図4.1：上から見て反時計回りに 0.50 rad/s で回る、半径 2.0 m のなめらかな床。中心から 1.0 m/s でボールをすべらせる。
// 0.5 s ごとの位置（2.0 s で縁に届き、床は 1.0 rad ＝ 約 57° 回る）。床に描いた線は、投げた瞬間にボールの向き
#let W41 = 0.5
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let k = 0.95      // 1 m を 0.95 cm
  let R = 2.0 * k
  let man() = { circle((0, 0), radius: 0.13, fill: white, stroke: (paint: c.ink, thickness: 1pt)) }
  // 左：上から（地面に立って）見る
  circle((0, 0), radius: R, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.9pt))
  line((0, 0), (0, R), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  let a = 90deg + W41 * 2 * 1rad
  line((0, 0), (R * calc.cos(a), R * calc.sin(a)), stroke: (paint: c.sub, thickness: 2pt))
  turn((0, 0), 0.75 * R, 94deg, a - 2deg)
  content((-0.56, 0.93), lab(size: 8pt, fill: cr)[約 57°])
  line((0, 0), (0, R), stroke: (paint: cv, thickness: 0.8pt, dash: "dashed"))
  for i in range(1, 5) { circle((0, i * 0.5 * k), radius: 0.085, fill: cv, stroke: none) }
  man()
  content((R * calc.cos(a) - 0.05, R * calc.sin(a) + 0.05), anchor: "south-east", lab(size: 8pt, fill: c.sub)[床に描いた線])
  content((0, R + 0.35), anchor: "south", text(size: 8.5pt, weight: "bold")[上から見る人])
  turn((0, 0), R + 0.2, -60deg, -25deg)
  content((R * 0.95, -R * 0.75), anchor: "west", lab(size: 8pt, fill: cr)[床の回る向き])
  // 右：床の上の人が見る
  group({
    translate((7.0, 0))
    circle((0, 0), radius: R, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.9pt))
    line((0, 0), (0, R), stroke: (paint: c.sub, thickness: 2pt))
    let q(t) = (k * t * calc.sin(W41 * t * 1rad), k * t * calc.cos(W41 * t * 1rad))
    line(..range(41).map(i => q(2.0 * i / 40)), stroke: (paint: cv, thickness: 0.8pt, dash: "dashed"))
    for i in range(1, 5) { circle(q(i * 0.5), radius: 0.085, fill: cv, stroke: none) }
    man()
    content((-0.12, 1.15), anchor: "east", lab(size: 8pt, fill: c.sub, w: 1.2cm)[床に\ 描いた線])
    content((0, R + 0.35), anchor: "south", text(size: 8.5pt, weight: "bold")[いっしょに回る人])
    content((0.3, 0.3), anchor: "west", lab(size: 8pt, fill: cv)[右へ曲がる])
  })
})

// 図4.2：上から見て反時計回りに 0.50 rad/s で回る床の、中心から 4.0 m の3人。床に対する速さは 0、1.0、1.0 m/s。
// 遠心力 ω²s = 1.0 m/s²、コリオリ力 2ωv = 1.0 m/s²（質量 1 kg あたり）なので、矢印はどれも同じ長さ
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.75
  let F = 0.85
  circle((0, 0), radius: 2.0, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.9pt))
  circle((0, 0), radius: s, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  circle((0, 0), radius: 0.05, fill: c.ink, stroke: none)
  turn((0, 0), 0.6, 200deg, 320deg)
  content((0, -0.72), anchor: "north", lab(size: 8pt, fill: cr)[床の回る向き])
  let man(p) = circle(p, radius: 0.12, fill: white, stroke: (paint: c.ink, thickness: 1pt))
  // 立っている人（左）
  let A = (-s, 0)
  darr((A.at(0) - 0.12, 0), (A.at(0) - 0.12 - F, 0))
  content((A.at(0) - 0.2 - F, 0), anchor: "east", lab(size: 8pt, fill: ci)[遠心力])
  man(A)
  content((A.at(0) + 0.2, 0.05), anchor: "west", lab(size: 8pt)[立つ人])
  // 回る向きに歩く人（右）：速度は上向き、遠心力とコリオリ力はどちらも外（右）向き
  let B = (s, 0)
  arr((B.at(0), 0.12), (B.at(0), 1.0), color: cv, w: 1.5pt)
  content((B.at(0) + 0.32, 0.92), anchor: "west", lab(size: 8pt, fill: cv)[回る向きに歩く])
  darr((B.at(0) + 0.1, 0.1), (B.at(0) + 0.12 + F, 0.1))
  darr((B.at(0) + 0.1, -0.12), (B.at(0) + 0.12 + F, -0.12))
  content((B.at(0) + 0.2 + F, 0.22), anchor: "west", lab(size: 8pt, fill: ci)[コリオリ力])
  content((B.at(0) + 0.2 + F, -0.22), anchor: "west", lab(size: 8pt, fill: ci)[遠心力])
  man(B)
  // 中心へ歩く人（上）：速度は下向き、コリオリ力は進む向きの右（図の左）、遠心力は外（上）向き
  let C = (0, s)
  arr((0, s - 0.12), (0, s - 1.0), color: cv, w: 1.5pt)
  content((0.12, s - 0.75), anchor: "west", lab(size: 8pt, fill: cv)[中心へ歩く])
  darr((0, s + 0.12), (0, s + 0.12 + F))
  content((0.12, s + 0.1 + F), anchor: "west", lab(size: 8pt, fill: ci)[遠心力])
  darr((-0.12, s), (-0.12 - F, s))
  content((-0.2 - F, s + 0.1), anchor: "east", lab(size: 8pt, fill: ci)[コリオリ力])
  man(C)
})

// 図4.3：地球の断面。北緯 35° の点で、地軸の向きの ω を、鉛直の分 ω sin λ と北向きの分 ω cos λ に分ける
#let fig43 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.75
  let lam = 35deg
  circle((0, 0), radius: R, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.9pt))
  line((0, -R - 0.3), (0, R + 0.3), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  line((-R - 0.15, 0), (R + 0.15, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  content((-R - 0.2, 0), anchor: "east", lab(size: 8pt, fill: c.sub)[赤道])
  content((-0.1, R - 0.12), anchor: "north-east", lab(size: 8pt, fill: c.sub)[北極])
  content((-0.1, -R + 0.15), anchor: "south-east", lab(size: 8pt, fill: c.sub)[地軸])
  let P = (R * calc.cos(lam), R * calc.sin(lam))
  line((0, 0), P, stroke: (paint: c.sub, thickness: 0.7pt))
  arc((0, 0), start: 0deg, stop: lam, radius: 0.55, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((0.68, 0.21), anchor: "west", lab(size: 8pt)[35°])
  let up = (calc.cos(lam), calc.sin(lam))
  let no = (-calc.sin(lam), calc.cos(lam))
  // 地面（P での接線）
  line((P.at(0) - 1.0 * no.at(0), P.at(1) - 1.0 * no.at(1)), (P.at(0) + 0.3 * no.at(0), P.at(1) + 0.3 * no.at(1)), stroke: (paint: c.ink, thickness: 1.4pt))
  content((P.at(0) - 1.0 * no.at(0) + 0.08, P.at(1) - 1.0 * no.at(1)), anchor: "west", lab(size: 8pt)[地面])
  let wl = 1.75
  let wu = wl * calc.sin(lam)
  let wn = wl * calc.cos(lam)
  let W = (P.at(0), P.at(1) + wl)
  let U = (P.at(0) + wu * up.at(0), P.at(1) + wu * up.at(1))
  let N = (P.at(0) + wn * no.at(0), P.at(1) + wn * no.at(1))
  line(U, W, stroke: (paint: cr, thickness: 0.5pt, dash: "dotted"))
  line(N, W, stroke: (paint: cr, thickness: 0.5pt, dash: "dotted"))
  arr(P, W, color: cr, w: 1.1pt)
  content((W.at(0), W.at(1) + 0.06), anchor: "south", lab(size: 8.5pt, fill: cr)[地球の $bold(omega)$（地軸の向き）])
  arr(P, U, color: cr, w: 2pt, s: 0.65)
  content((U.at(0) + 0.1, U.at(1) + 0.05), anchor: "west", lab(size: 8pt, fill: cr)[鉛直の分 $omega sin lambda$（水平な進路を曲げる）])
  arr(P, N, color: cr, w: 1.1pt)
  content((N.at(0) - 0.08, N.at(1) + 0.02), anchor: "east", lab(size: 8pt, fill: cr)[北向きの分])
  circle(P, radius: 0.07, fill: c.ink, stroke: none)
})

// 図4.4：上から見たフーコーの振り子の揺れる向き。はじめ（灰色）と6時間後（橙）。
// 時計回りに 360° × 6/23.93 × sin λ：北極 90.3°、北緯 35° 51.8°、赤道 0°
#let fig44 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.15
  for (i, name, ang, txt) in ((0, [北極], 90.3, [約 90°]), (1, [北緯 35°], 51.8, [約 52°]), (2, [赤道], 0, [0°])) {
    let ox = i * 4.1
    circle((ox, 0), radius: R + 0.12, fill: c.gray-l, stroke: (paint: c.line, thickness: 0.8pt))
    line((ox, -R), (ox, R), stroke: (paint: c.sub, thickness: 1pt, dash: "dashed"))
    let a = 90deg - ang * 1deg
    line((ox - R * calc.cos(a), -R * calc.sin(a)), (ox + R * calc.cos(a), R * calc.sin(a)), stroke: (paint: cv, thickness: 2pt))
    if ang > 0 {
      turn((ox, 0), 0.72, 88deg, a + 3deg)
      let m = 90deg - ang / 2 * 1deg
      content((ox + (R + 0.2) * calc.cos(m), (R + 0.2) * calc.sin(m)), anchor: "south-west", lab(size: 8pt, fill: cr)[#txt])
    } else {
      content((ox + 0.95, 1.0), anchor: "south-west", lab(size: 8pt, fill: cr)[#txt])
    }
    circle((ox, 0), radius: 0.06, fill: c.ink, stroke: none)
    content((ox, -R - 0.25), anchor: "north", lab(size: 8.5pt)[#name])
  }
})

// ── 第5章 ─────────────────────────────────────────────
// 図5.1：左は、半径 a のなめらかな硬い球に、ずれ b で当たる粒の道すじ（b = a cos(θ/2)）。
// 右は、粒の来る側から見た的。内側の円（半径 a/√2）を通った粒は 90° より大きく曲がり、面積は影全体のちょうど半分
#let B51 = (0, 0.5, 0.70710678, 0.95, 1.2)
#let fig51 = cetz.canvas(length: 0.88cm, {
  import cetz.draw: *
  let a = 1.35
  circle((0, 0), radius: a, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.9pt))
  line((-3.4, 0), (a + 0.5, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  for f in B51 {
    let b = f * a
    if f >= 1 {
      line((-3.4, b), (2.6, b), stroke: (paint: cv, thickness: 1.1pt), mark: (end: "stealth", fill: cv, scale: 0.55))
    } else {
      let Q = (-calc.sqrt(a * a - b * b), b)
      let th = 2 * calc.acos(f)
      line((-3.4, b), Q, stroke: (paint: cv, thickness: 1.1pt))
      arr((-3.4, b), (-2.75, b), color: cv, w: 1.1pt)
      if f > 0 {
        let len = if f < 0.6 { 1.3 } else if f < 0.8 { 1.2 } else { 1.6 }
        arr(Q, (Q.at(0) + len * calc.cos(th), Q.at(1) + len * calc.sin(th)), color: cv, w: 1.1pt)
      }
      circle(Q, radius: 0.05, fill: c.ink, stroke: none)
    }
  }
  // 正面の粒は来た道を戻る
  arr((-a, -0.09), (-2.35, -0.09), color: cv, w: 1.1pt)
  content((-2.0, -0.24), anchor: "north", lab(size: 8pt, fill: cr)[180°])
  content((-1.88, 1.84), anchor: "south", lab(size: 8pt, fill: cr)[120°])
  content((-0.95, 2.2), anchor: "south", lab(size: 8pt, fill: cr)[90°])
  content((0.95, 2.26), anchor: "west", lab(size: 8pt, fill: cr)[約 36°])
  content((2.65, 1.2 * a), anchor: "west", lab(size: 8pt, fill: cr)[0°])
  // ずれ b
  dim((-3.6, 0), (-3.6, 0.5 * a))
  content((-3.68, 0.25 * a), anchor: "east", lab(size: 8pt)[ずれ $b$])
  content((0.1, -a - 0.2), anchor: "north", text(size: 8.5pt, weight: "bold")[横から見た道すじ])
  // 右：粒の来る側から見る
  group({
    translate((6.2, 0))
    let inner = a / calc.sqrt(2)
    circle((0, 0), radius: a, fill: c.gray-l, stroke: c.ink + 0.9pt)
    circle((0, 0), radius: inner, fill: c.green-l, stroke: cr + 1pt)
    line((0, 0), (-inner, 0), stroke: cr + 1.1pt)
    circle((0, 0), radius: 0.055, fill: c.ink, stroke: none)
    line((-inner, 0), (-1.48, 1.75), stroke: cr + 0.7pt)
    content((-1.48, 1.92), anchor: "south", lab(fill: cr)[半径は約 $0.71 a$])
    for (p, y, label, col) in (((0.46, 0.4), 0.88, [内円　90°より大], cr),
      ((1.02, -0.48), -0.6, [外の環　90°より小], c.ink)) {
      line(p, (1.82, y), stroke: col + 0.7pt)
      content((1.99, y), anchor: "west", lab(fill: col, label))
      content((1.99, y - 0.47), anchor: "west", lab(fill: col)[$pi a^2 \/ 2$])
    }
    content((0, -1.95), anchor: "north", text(size: 8.5pt, weight: "bold")[粒の来る側から見た的])
  })
})

// 図5.2：反発するクーロン力で曲がる α 粒子（本編図10.1 と同じ軌道の式 1/r = C cos φ − A）。
// κ/(2E) を 0.4 cm で描く（金と 8.0×10⁻¹³ J の α 粒子なら 2.3×10⁻¹⁴ m）。θ = 2 arctan(0.4/b)。正面の粒は κ/E = 0.8 cm で引き返す
#let H52 = 0.4
#let B52 = ((0.15, 3.5, 9), (0.45, 3.9, 9), (0.95, 3.5, 9), (1.9, 9, 4.6), (3.1, 9, 4.6))   // (ずれ b, 描く高さの上限, 横の上限)
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (xl, xr) = (-4.6, 4.6)
  line((xl, 0), (xr, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  for (b, ym, xm) in B52 {
    let th = 2 * calc.atan(H52 / b)
    let pinf = (180deg - th) / 2
    let A = calc.tan(th / 2) / b
    let C = 1 / (b * calc.sin(pinf))
    let rho = pinf - 180deg
    let pts = ()
    for i in range(0, 1201) {
      let ph = -pinf + 2 * pinf * i / 1200
      let u = C * calc.cos(ph) - A
      if u > 0.02 {
        let r = 1 / u
        let (x, y) = (r * calc.cos(ph), r * calc.sin(ph))
        let q = (x * calc.cos(rho) - y * calc.sin(rho), -(x * calc.sin(rho) + y * calc.cos(rho)))
        if q.at(0) >= xl and q.at(0) <= xm and q.at(1) <= ym { pts.push(q) }
      }
    }
    // 入ってくる端（左の枠）をそろえる
    line((xl, pts.at(0).at(1)), ..pts, stroke: (paint: cv, thickness: 1.2pt), mark: (end: "stealth", fill: cv, scale: 0.55))
    arr((xl, pts.at(0).at(1)), (xl + 0.6, pts.at(0).at(1)), color: cv, w: 1.2pt)
    let e = pts.last()
    let name = str(calc.round(th / 1deg)) + "°"
    if e.at(0) > xr - 0.3 { content((e.at(0) + 0.1, e.at(1)), anchor: "west", lab(size: 8pt, fill: cr)[約 #name]) } else { content((e.at(0), e.at(1) + 0.08), anchor: "south", lab(size: 8pt, fill: cr)[約 #name]) }
  }
  // 正面の粒
  let rm = 2 * H52
  line((xl, 0), (-rm, 0), stroke: (paint: cv, thickness: 1.2pt))
  arr((xl, 0), (xl + 0.6, 0), color: cv, w: 1.2pt)
  arr((-rm, -0.1), (-2.2, -0.1), color: cv, w: 1.2pt)
  content((-2.0, -0.2), anchor: "north", lab(size: 8pt, fill: cr)[正面の粒は引き返す（180°）])
  circle((-rm, 0), radius: 0.055, fill: c.ink, stroke: none)
  circle((0, 0), radius: 0.1, fill: c.ink, stroke: none)
  content((0.1, -0.12), anchor: "north-west", lab(size: 8pt)[原子核])
})

// 図2.1　同じ傾きで支点から重力の作用線までの距離を比べる。
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for (x, f, label) in ((0, 0.5, [棒]), (6.5, 1, [糸とおもり])) {
    let dx = 2.85 * calc.sin(35deg)
    let dy = -2.85 * calc.cos(35deg)
    let g = x + f * dx
    line((x, 0), (x + dx, dy), stroke: if f == 1 { cf + 0.9pt } else { cf + 4pt })
    circle((x, 0), radius: 0.09, fill: c.ink, stroke: none)
    content((x - 0.2, 0), anchor: "east", lab()[支点])
    content((x - 0.3, -1.52), anchor: "east", lab(fill: cf, label))
    line((g, 0), (g, f * dy), stroke: (paint: cg, dash: "dashed"))
    dim((x, 0), (g, 0))
    content(((x + g)/2, 0.36), lab()[腕])
    circle((g, f * dy), radius: 0.13, fill: cg, stroke: none)
    content((g + 0.24, f * dy + 0.16), anchor: "west", lab()[重心])
    arr((g, f * dy), (g, f * dy - 0.96), color: cg, w: 1.3pt)
    content((g - 0.16, f * dy - 0.73), anchor: "east", lab(fill: cg)[重力])
  }
})
