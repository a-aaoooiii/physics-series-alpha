// 読み物 第4巻の図（CeTZ）
// 曲線と点の位置はすべて式から計算して描く。式と、図に書いた数は checks/check_r04.py で確かめる。
// 色の意味（章をまたいで変えない。本編 第4巻の図4.2・図10.2と同じ）：
//   位置・変位・道＝青、速度＝緑、加速度・力＝赤、勾配＝橙、エネルギー＝紫。等高線は灰色（U が一定の線は紫）。
// 章のファイルからは、使う図の名前だけを import する（companion.typ の部品を上書きしないように）。

#import "@preview/cetz:0.5.3"
#import "/template/common/physics.typ": c
#import "/template/common/figs.typ": arr, curve, lab, xy-axes, fplot

// ── 見取り図（はじめに 図0.1、おわりに 図0.2）─────────────────
// route: true のとき、この巻でたどった道を、章の番号つきの太い線で重ねる
#let map-draw(route: false) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let hh = 0.42
  let kh = 0.52
  let node(p, w, h, body, col, fc) = {
    rect((p.at(0) - w, p.at(1) - h), (p.at(0) + w, p.at(1) + h), radius: 0.12, fill: fc, stroke: (paint: col, thickness: 1pt))
    content(p, align(center, { set par(leading: 0.35em, first-line-indent: 0em); text(size: 9.5pt, weight: "bold", fill: col, body) }))
  }
  let (R, V, A, F) = ((0, 0), (3.6, 0), (7.2, 0), (11.4, 0))
  let (K, W, U) = ((2.3, -3.1), (6.75, -3.1), (11.4, -3.1))
  let (wr, wv, wa, wf, wk, ww, wu) = (0.95, 0.95, 1.1, 0.85, 1.15, 0.75, 1.15)
  let st = (paint: c.sub, thickness: 0.8pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  // 下の段の枠（K + U は変わらない）
  rect((0.75, -4.35), (12.85, -2.35), radius: 0.15, fill: c.purple-l, stroke: (paint: c.purple, thickness: 0.6pt, dash: "dashed"))
  content((6.75, -4.02), lab(size: 8.5pt, fill: c.purple)[$K + U$ は変わらない（仕事をするのが保存力だけのとき）])
  if route {
    let rt = (paint: c.orange.transparentize(50%), thickness: 5pt, cap: "round")
    line((R.at(0) + wr, 0), (V.at(0) - wv, 0), stroke: rt)
    line((V.at(0) + wv, 0), (A.at(0) - wa, 0), stroke: rt)
    line((F.at(0) - wf, 0), (A.at(0) + wa, 0), stroke: rt)
    line((F.at(0) - 0.5, -hh), (W.at(0) + 0.45, W.at(1) + kh), stroke: rt)
    line((W.at(0) + ww, W.at(1)), (U.at(0) - wu, U.at(1)), stroke: rt)
    line((W.at(0) - ww, W.at(1)), (K.at(0) + wk, K.at(1)), stroke: rt)
    line((U.at(0), U.at(1) + kh), (F.at(0), -hh), stroke: rt)
  }
  node(R, wr, hh, [位置 $bold(r)$], c.blue, c.blue-l)
  node(V, wv, hh, [速度 $bold(v)$], c.green, c.green-l)
  node(A, wa, hh, [加速度 $bold(a)$], c.red, c.red-l)
  node(F, wf, hh, [力 $bold(F)$], c.red, c.red-l)
  node(K, wk, kh, [運動 \ エネルギー $K$], c.purple, white)
  node(W, ww, kh, [仕事], c.purple, white)
  node(U, wu, kh, [ポテンシャル \ エネルギー $U$], c.purple, white)
  // 上の段
  line((R.at(0) + wr + 0.08, 0), (V.at(0) - wv - 0.08, 0), stroke: st, mark: mk)
  line((V.at(0) + wv + 0.08, 0), (A.at(0) - wa - 0.08, 0), stroke: st, mark: mk)
  content(((R.at(0) + V.at(0)) / 2, 0.14), anchor: "south", align(center, lab(size: 8.5pt)[成分ごとに \ 微分]))
  content(((V.at(0) + wv + A.at(0) - wa) / 2, 0.14), anchor: "south", align(center, lab(size: 8.5pt)[成分ごとに \ 微分]))
  line((F.at(0) - wf - 0.08, 0), (A.at(0) + wa + 0.08, 0), stroke: st, mark: mk)
  content(((F.at(0) - wf + A.at(0) + wa) / 2, 0.14), anchor: "south", align(center, lab(size: 8.5pt)[運動方程式 \ $m bold(a) = bold(F)$]))
  // 力 → 仕事
  line((F.at(0) - 0.56, -hh - 0.07), (W.at(0) + 0.52, W.at(1) + kh + 0.07), stroke: st, mark: mk)
  content((8.55, -1.2), anchor: "east", align(right, lab(size: 8.5pt)[進む向きの分を取り出し、\ 道に沿って足す]))
  // 仕事 → K、仕事 → U
  line((W.at(0) - ww - 0.08, W.at(1)), (K.at(0) + wk + 0.08, K.at(1)), stroke: st, mark: mk)
  content(((W.at(0) - ww + K.at(0) + wk) / 2, W.at(1) + 0.12), anchor: "south", lab(size: 8pt)[合力の仕事の])
  content(((W.at(0) - ww + K.at(0) + wk) / 2, W.at(1) - 0.14), anchor: "north", lab(size: 8pt)[分だけ変わる])
  line((W.at(0) + ww + 0.08, W.at(1)), (U.at(0) - wu - 0.08, U.at(1)), stroke: st, mark: mk)
  content(((W.at(0) + ww + U.at(0) - wu) / 2, W.at(1) + 0.12), anchor: "south", lab(size: 8pt)[道によらなければ])
  content(((W.at(0) + ww + U.at(0) - wu) / 2, W.at(1) - 0.14), anchor: "north", lab(size: 8pt)[値が決まる])
  // U → 力
  line((U.at(0), U.at(1) + kh + 0.08), (F.at(0), -hh - 0.08), stroke: st, mark: mk)
  content((U.at(0) + 0.14, -1.38), anchor: "west", align(left, lab(size: 8.5pt)[いちばん急に \ 下がる向き \ （$-nabla U$）]))
  if route {
    let tag(p, n) = {
      circle(p, radius: 0.2, fill: c.orange, stroke: none)
      content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
    }
    tag((5.35, -0.42), 2)
    tag((8.95, -0.95), 1)
    tag((10.95, -1.5), 3)
    tag((8.05, -1.9), 4)
    tag((4.72, -2.35), 5)
  }
})
#let figmap = map-draw(route: false)
#let figmap2 = map-draw(route: true)

// ── 第1章 ─────────────────────────────────────────────
// 図1.1：ドローンの変位 (2, 3, 6) m。東＝右、北＝奥、上＝上に描く
#let Q11(x, y, z) = (0.5 * (x * 1.15 + 0.66 * y), 0.5 * (z + 0.36 * y))
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (a, b, h) = (2, 3, 6)
  let ds = (paint: c.line, thickness: 0.7pt)
  // 箱
  for (p, q) in (
    ((0, 0, 0), (0, b, 0)), ((0, b, 0), (a, b, 0)), ((0, 0, h), (a, 0, h)), ((a, 0, h), (a, b, h)),
    ((a, b, h), (0, b, h)), ((0, b, h), (0, 0, h)), ((0, 0, 0), (0, 0, h)), ((a, 0, 0), (a, 0, h)), ((0, b, 0), (0, b, h)),
  ) { line(Q11(..p), Q11(..q), stroke: ds) }
  // 地面の上のななめの線
  line(Q11(0, 0, 0), Q11(a, b, 0), stroke: (paint: c.sub, thickness: 0.9pt, dash: "dashed"))
  // 3つの向きに進む分
  let bl = (paint: c.blue, thickness: 1pt)
  let mk = (end: "stealth", fill: c.blue, scale: 0.45)
  line(Q11(0, 0, 0), Q11(a, 0, 0), stroke: bl, mark: mk)
  line(Q11(a, 0, 0), Q11(a, b, 0), stroke: bl, mark: mk)
  line(Q11(a, b, 0), Q11(a, b, h), stroke: bl, mark: mk)
  // 直角の印（地面のななめの線と、上への線）
  let n = calc.sqrt(a * a + b * b)
  let q = 0.45
  line(Q11(a - q * a / n, b - q * b / n, 0), Q11(a - q * a / n, b - q * b / n, q), Q11(a, b, q), stroke: (paint: c.sub, thickness: 0.5pt))
  // 変位
  line(Q11(0, 0, 0), Q11(a, b, h), stroke: (paint: c.blue, thickness: 2pt), mark: (end: "stealth", fill: c.blue, scale: 0.7))
  circle(Q11(0, 0, 0), radius: 0.06, fill: c.ink, stroke: none)
  content((Q11(0, 0, 0).at(0) - 0.12, 0), anchor: "east", lab[飛び立ったところ])
  content((Q11(a, b, h).at(0) + 0.1, Q11(a, b, h).at(1) + 0.05), anchor: "west", lab(fill: c.blue)[ドローン $(2, 3, 6)$])
  content((Q11(a / 2, 0, 0).at(0), -0.1), anchor: "north", lab(fill: c.blue)[東へ 2 m])
  content((Q11(a, b / 2, 0).at(0) + 0.12, Q11(a, b / 2, 0).at(1) - 0.04), anchor: "north-west", lab(fill: c.blue)[北へ 3 m])
  content((Q11(a, b, h / 2).at(0) + 0.12, Q11(a, b, h / 2).at(1)), anchor: "west", lab(fill: c.blue)[上へ 6 m])
  content((-0.75, 2.1), anchor: "east", lab(size: 9.5pt, fill: c.blue)[まっすぐ測ると 7 m])
  line((-0.7, 2.1), (Q11(0.45 * a, 0.45 * b, 0.45 * h).at(0) - 0.05, Q11(0.45 * a, 0.45 * b, 0.45 * h).at(1)), stroke: (paint: c.blue, thickness: 0.5pt))
})

// 図1.2：同じ大きさ 10 N の力を、進む向きから 60°・90°・120° に向ける。進む向きの直線への「影」が、進む向きの分（1 N を 0.2 cm で描く）
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let L = 2.0
  let y0 = 0.78
  let yb = -0.55
  for (i, th, comp, work) in ((0, 60, [$5.0$~N], [$20$~J]), (1, 90, [$0$], [$0$]), (2, 120, [$-5.0$~N], [$-20$~J])) {
    group({
      translate((i * 4.65, 0))
      line((-1.6, 0), (1.6, 0), stroke: (paint: c.sub, thickness: 0.9pt))
      rect((-0.62, 0.18), (0.62, y0), fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.8pt), radius: 1.5pt)
      for wx in (-0.36, 0.36) { circle((wx, 0.13), radius: 0.12, fill: white, stroke: (paint: c.ink, thickness: 0.7pt)) }
      let tip = (L * calc.cos(th * 1deg), y0 + L * calc.sin(th * 1deg))
      // 光の向き（直線に垂直）
      line((0, y0), (0, yb), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
      if th != 90 { line(tip, (tip.at(0), yb), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted")) }
      // 進む向きの直線と、影
      line((-1.6, yb), (1.75, yb), stroke: (paint: c.blue, thickness: 0.8pt), mark: (end: "stealth", fill: c.blue, scale: 0.45))
      if th != 90 {
        line((0, yb), (tip.at(0), yb), stroke: (paint: c.red, thickness: 2.6pt), mark: (end: "stealth", fill: c.red, scale: 0.6))
      } else { circle((0, yb), radius: 0.07, fill: c.red, stroke: none) }
      // 力と角
      arr((0, y0), tip, color: c.red, w: 1.4pt)
      line((0, y0), (0.95, y0), stroke: (paint: c.blue, thickness: 0.6pt, dash: "dashed"))
      arc((0, y0), start: 0deg, stop: th * 1deg, radius: 0.42, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
      content((0.47, y0 + 0.13), anchor: "south-west", lab(size: 8pt)[$#th degree$])
      content((tip.at(0), tip.at(1) + 0.08), anchor: "south", lab(size: 8.5pt, fill: c.red)[10 N])
      content((0, yb - 0.16), anchor: "north", lab(size: 8.5pt, fill: c.red)[進む向きの分 #comp])
      content((0, yb - 0.62), anchor: "north", lab(size: 9pt)[仕事 #work])
    })
  }
  content((1.75, yb + 0.08), anchor: "south", lab(size: 8pt, fill: c.blue)[進む向き])
})

// 図1.3：2本の棒 A・B が張る平行四辺形と、面に垂直な外積の矢印（右ねじの進む向き）
#let Q13(x, y, z) = (1.45 * (x + 0.62 * y), 1.45 * (z + 0.6 * y))
#let fig13 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let A = (3.0, 0, 0)
  let B = (0.9, 1.786, 0)   // 長さ 2（0.9² + 1.786² = 4.0）
  let S = (A.at(0) + B.at(0), A.at(1) + B.at(1), 0)
  line(Q13(0, 0, 0), Q13(..A), Q13(..S), Q13(..B), close: true, fill: c.blue-l, stroke: none)
  for p in (A, B) { line(Q13(..p), Q13(..S), stroke: (paint: c.blue, thickness: 0.6pt, dash: "dashed")) }
  arr(Q13(0, 0, 0), Q13(..A), color: c.blue, w: 1.6pt)
  arr(Q13(0, 0, 0), Q13(..B), color: c.blue, w: 1.6pt)
  arr(Q13(0, 0, 0), Q13(0, 0, 1.9), color: c.ink, w: 1.9pt, s: 0.65)
  // A から B へ回す向き
  let thB = calc.atan2(B.at(0), B.at(1))
  line(..range(0, 25).map(i => { let a = thB * i / 24; Q13(0.75 * calc.cos(a), 0.75 * calc.sin(a), 0) }), stroke: (paint: c.ink, thickness: 0.8pt), mark: (end: "stealth", fill: c.ink, scale: 0.4))
  content((Q13(0.8 * calc.cos(thB / 2), 0.8 * calc.sin(thB / 2), 0).at(0) + 0.08, Q13(0.8 * calc.cos(thB / 2), 0.8 * calc.sin(thB / 2), 0).at(1)), anchor: "west", lab[$theta$])
  // 右ねじの回る向き（矢印 A×B のまわりの輪）
  let ring(a) = { let p = Q13(0.3 * calc.cos(a), 0.3 * calc.sin(a), 1.25); p }
  line(..range(0, 29).map(i => ring(-150deg + 290deg * i / 28)), stroke: (paint: c.ink, thickness: 0.8pt), mark: (end: "stealth", fill: c.ink, scale: 0.4))
  content((Q13(1.6, 0, 0).at(0), -0.1), anchor: "north", lab(size: 9pt, fill: c.blue)[$bold(A)$（長さ 3 m）])
  content((Q13(..B).at(0) + 0.1, Q13(..B).at(1) + 0.08), anchor: "south", lab(size: 9pt, fill: c.blue)[$bold(B)$（長さ 2 m）])
  content((0.12, Q13(0, 0, 1.9).at(1) + 0.02), anchor: "west", lab(size: 9pt)[$bold(A) times bold(B)$])
  content((-0.62, Q13(0, 0, 1.25).at(1)), anchor: "east", lab(size: 8.5pt)[右ねじを回すと、\ この向きに進む])
  content(Q13(2.0, 0.95, 0), lab(size: 9pt, fill: c.blue)[面積が、外積の大きさ])
})

// ── 第2章 ─────────────────────────────────────────────
// 図2.1：半径 50 m のカーブを 10 m/s で回る車。2 s ごと（0.4 rad ごと）の4つの位置と速度。右は、速度の矢印を1点に集めたもの
#let ang21 = (-0.6, -0.2, 0.2, 0.6)
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 3.2
  // 左：道と車
  line(..range(0, 41).map(i => { let a = (-0.86 + 1.86 * i / 40) * 1rad; (R * calc.cos(a), R * calc.sin(a)) }), stroke: (paint: c.gray-l, thickness: 11pt))
  line(..range(0, 41).map(i => { let a = (-0.86 + 1.86 * i / 40) * 1rad; (R * calc.cos(a), R * calc.sin(a)) }), stroke: (paint: c.blue, thickness: 0.7pt, dash: "dashed"))
  circle((0, 0), radius: 0.06, fill: c.ink, stroke: none)
  content((0, -0.12), anchor: "north", lab[カーブの中心])
  for (k, q) in ang21.enumerate() {
    let (cs, sn) = (calc.cos(q * 1rad), calc.sin(q * 1rad))
    let P = (R * cs, R * sn)
    line((0, 0), P, stroke: (paint: c.line, thickness: 0.5pt, dash: "dotted"))
    arr(P, (P.at(0) - 1.05 * sn, P.at(1) + 1.05 * cs), color: c.green, w: 1.4pt)
    arr(P, (P.at(0) - 0.85 * cs, P.at(1) - 0.85 * sn), color: c.red, w: 1.3pt)
    circle(P, radius: 0.12, fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.9pt))
    content((P.at(0) + 0.32 * cs, P.at(1) + 0.32 * sn), lab(size: 9pt, fill: c.blue)[#(k + 1)])
  }
  let P1 = (R * calc.cos(-0.6rad), R * calc.sin(-0.6rad))
  content((P1.at(0) + 0.95, P1.at(1) + 0.55), anchor: "west", lab(size: 8.5pt, fill: c.green)[速度])
  content((1.55, -1.5), anchor: "east", lab(size: 8.5pt, fill: c.red)[加速度])
  // 右：速度の矢印を1点に集める
  group({
    translate((8.4, -1.3))
    let L = 2.8
    line(..range(0, 41).map(i => { let a = (-0.72 + 1.44 * i / 40) * 1rad; (-L * calc.sin(a), L * calc.cos(a)) }), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
    for (k, q) in ang21.enumerate() {
      let (cs, sn) = (calc.cos(q * 1rad), calc.sin(q * 1rad))
      let T = (-L * sn, L * cs)
      arr((0, 0), T, color: c.green, w: 1.4pt)
      arr(T, (T.at(0) - 0.85 * cs, T.at(1) - 0.85 * sn), color: c.red, w: 1.3pt)
      content((T.at(0) * 1.09, T.at(1) * 1.09), lab(size: 9pt, fill: c.blue)[#(k + 1)])
    }
    circle((0, 0), radius: 0.05, fill: c.ink, stroke: none)
    content((0, -0.12), anchor: "north", lab(size: 8.5pt)[根もとをそろえる])
    content((1.15, 1.2), anchor: "west", lab(size: 8.5pt, fill: c.green)[長さはどれも 10 m/s])
    content((-2.4, 1.62), anchor: "north", lab(size: 8.5pt, fill: c.red)[先が動く向き])
  })
})

// 図2.2：同じ高さから、静かに落としたボールと、水平に 2.0 m/s で投げたボール。0.1 s ごとの位置（z = −4.9 t²、x = 2.0 t）
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 2.7
  let xd = -0.85   // 落としたボールの横の位置
  let z(t) = -4.9 * t * t
  let ball(p) = circle(p, radius: 0.049, fill: c.blue, stroke: none)
  let zb = z(0.5) * s
  for k in range(6) {
    let t = k / 10
    line((xd * s, z(t) * s), (2.0 * t * s, z(t) * s), stroke: (paint: c.line, thickness: 0.6pt))
  }
  line((xd * s, 0), (xd * s, zb), stroke: (paint: c.blue, thickness: 0.6pt, dash: "dotted"))
  curve(t => (2.0 * t * s, z(t) * s), 0, 0.5, stroke: (paint: c.blue, thickness: 0.6pt, dash: "dotted"))
  for k in range(6) {
    let t = k / 10
    ball((xd * s, z(t) * s))
    ball((2.0 * t * s, z(t) * s))
    if k != 1 { content((xd * s - 0.2, z(t) * s), anchor: "east", lab(size: 8pt, fill: c.sub)[$#(calc.round(t, digits: 1))$~s]) }
    line((2.0 * t * s, zb - 0.28), (2.0 * t * s, zb - 0.42), stroke: (paint: c.sub, thickness: 0.6pt))
  }
  line((0, zb - 0.35), (1.0 * s, zb - 0.35), stroke: (paint: c.sub, thickness: 0.6pt))
  content((0.5 * s, zb - 0.53), anchor: "north", lab(size: 8.5pt)[横には 0.1 s ごとに 0.20 m ずつ])
  arr((0.1, 0.0), (1.3, 0.0), color: c.green, w: 1.4pt)
  content((1.38, 0.0), anchor: "west", lab(size: 8.5pt, fill: c.green)[投げる速度 2.0 m/s])
  arr((2.0 * 0.4 * s, z(0.4) * s), (2.0 * 0.4 * s, z(0.4) * s - 0.95), color: c.red, w: 1.4pt)
  content((2.0 * 0.4 * s + 0.4, z(0.4) * s - 0.5), anchor: "west", lab(size: 8.5pt, fill: c.red)[力は重力だけ])
  content((xd * s, 0.22), anchor: "south", lab(size: 8.5pt)[静かに落とす])
  content((0, 0.22), anchor: "south", lab(size: 8.5pt)[水平に投げる])
  // 0.5 s で 1.2 m
  let xr = 1.0 * s + 1.75
  line((4.05, 0), (xr + 0.1, 0), stroke: (paint: c.line, thickness: 0.6pt))
  line((1.0 * s + 0.15, zb), (xr + 0.1, zb), stroke: (paint: c.line, thickness: 0.6pt))
  line((xr, 0), (xr, zb), stroke: (paint: c.ink, thickness: 0.7pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.4))
  content((xr + 0.1, zb * 0.5), anchor: "west", lab(size: 8.5pt)[0.5 s で 1.2 m])
})

// ── 第3章 ─────────────────────────────────────────────
// この章の山：h = 100 − 0.001x² − 0.002y²（本編 第4巻の図6.1と同じ）
#let hill(x, y) = 100 - 0.001 * x * x - 0.002 * y * y
#let contour-ellipse(hv, s, ..style) = {
  let a = calc.sqrt(1000 * (100 - hv))
  let b = a / calc.sqrt(2)
  cetz.draw.line(..range(0, 73).map(i => { let th = 360deg * i / 72; (a * calc.cos(th) * s, b * calc.sin(th) * s) }), ..style)
}
#let peak-mark(s) = {
  import cetz.draw: *
  line((-0.09, -0.06), (0.09, -0.06), (0, 0.1), close: true, fill: c.ink, stroke: none)
  content((0, -0.1), anchor: "north", lab(size: 8pt)[頂上 100 m])
}

// 図3.1：左は等高線（5 m ごと）と、点 (60, 40) を通る東西・南北の線。右は y = 40 で切った断面 h(x, 40) = 96.8 − 0.001x²（縦軸は 70 m から）
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.0175
  for hv in (95, 90, 85, 80) {
    contour-ellipse(hv, s, stroke: (paint: c.sub.lighten(30%), thickness: 0.7pt))
    let pl = if hv == 95 or hv == 85 { (0, -calc.sqrt(500 * (100 - hv)) * s) } else { (-calc.sqrt(1000 * (100 - hv)) * s, 0) }
    content(pl, box(fill: white, inset: 0.8pt, lab(size: 8pt, fill: c.sub)[#hv]))
  }
  peak-mark(s)
  let P = (60 * s, 40 * s)
  line((-150 * s, 40 * s), (150 * s, 40 * s), stroke: (paint: c.blue, thickness: 0.9pt, dash: "dashed"))
  line((60 * s, -105 * s), (60 * s, 118 * s), stroke: (paint: c.blue, thickness: 0.9pt, dash: "dotted"))
  arr(P, (P.at(0) + 0.95, P.at(1)), color: c.blue, w: 1.6pt)
  arr(P, (P.at(0), P.at(1) + 0.95), color: c.blue, w: 1.6pt)
  circle(P, radius: 0.07, fill: c.ink, stroke: none)
  content((P.at(0) - 0.06, P.at(1) + 0.06), anchor: "south-east", box(fill: white, inset: 1pt, lab(size: 8pt)[$(60, 40)$]))
  content((150 * s + 0.06, 40 * s), anchor: "west", lab(size: 8.5pt, fill: c.blue)[東])
  content((60 * s, 118 * s + 0.04), anchor: "south", lab(size: 8.5pt, fill: c.blue)[北])
  // 右：断面
  group({
    translate((5.05, -1.75))
    let (sx, sy, h0) = (0.034, 0.12, 70)
    xy-axes(x0: 0.25 / 0.034, x1: 150, y0: 0.25 / 0.12, y1: 31, sx: sx, sy: sy, xt: (30, 60, 90, 120), yt: (), xl: [$x$（m）], yl: [高さ（m）])
    for v in (70, 80, 90, 100) {
      line((-0.06, (v - h0) * sy), (0.06, (v - h0) * sy), stroke: (paint: c.sub, thickness: 0.5pt))
      content((-0.12, (v - h0) * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#v$])
    }
    fplot(x => hill(x, 40) - h0, 0, 148, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.4pt))
    fplot(x => 93.2 - 0.12 * (x - 60) - h0, 12, 118, sx: sx, sy: sy, stroke: (paint: c.orange, thickness: 1.1pt))
    line((60 * sx, 0), (60 * sx, (93.2 - h0) * sy), stroke: (paint: c.line, thickness: 0.6pt, dash: "dashed"))
    circle((60 * sx, (93.2 - h0) * sy), radius: 0.07, fill: c.ink, stroke: none)
    content((66 * sx, (93.2 - h0) * sy + 0.1), anchor: "south-west", lab(size: 8.5pt, fill: c.orange)[接線の傾き $-0.12$])
    content((74 * sx, 11 * sy), lab(size: 8.5pt, fill: c.blue)[$y = 40$ で切った断面])
  })
})

// 図3.2：点 (60, 40) のまわり（±14 m）を拡大。細い線は 1 m ごとの等高線。8つの向きの傾き 0.20 cos θ（θ は勾配の向きから測った角。0.20 を 2.1 cm で描く）
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.19
  let (cx, cy, w) = (60, 40, 14)
  let sc(x, y) = ((x - cx) * s, (y - cy) * s)
  for hv in range(89, 99) {
    let pts = ()
    for i in range(0, 85) {
      let x = cx - w + 2 * w * i / 84
      let q = (100 - hv - 0.001 * x * x) / 0.002
      if q > 0 {
        let y = calc.sqrt(q)
        if y >= cy - w and y <= cy + w { pts.push(sc(x, y)) }
      }
    }
    if pts.len() > 1 { line(..pts, stroke: (paint: c.line, thickness: 0.8pt)) }
  }
  for hv in (93, 94, 95, 96) {
    let y = calc.sqrt((100 - hv - 0.001 * (cx - w) * (cx - w)) / 0.002)
    content((sc(cx - w, y).at(0) - 0.05, sc(cx - w, y).at(1)), anchor: "east", lab(size: 8pt, fill: c.sub)[#hv m])
  }
  let g = (-0.12, -0.16)
  let ga = calc.atan2(g.at(0), g.at(1))
  let unit = 2.1 / 0.20
  for k in range(8) {
    let sl = 0.20 * calc.cos(45deg * k)
    let a = ga + 45deg * k
    let d = (calc.cos(a), calc.sin(a))
    if calc.abs(sl) < 1e-6 {
      line((0, 0), (0.95 * d.at(0), 0.95 * d.at(1)), stroke: (paint: c.ink, thickness: 1.1pt))
      if k == 2 { content((1.05 * d.at(0) + 0.02, 1.05 * d.at(1) - 0.02), anchor: "north-west", box(fill: white, inset: 1pt, lab(size: 8.5pt)[$0$（平ら）])) }
    } else {
      let l = calc.abs(sl) * unit
      let col = if sl > 0 { c.orange } else { c.sub }
      let sk = if sl > 0 { (paint: col, thickness: if k == 0 { 2.2pt } else { 1.4pt }) } else { (paint: col, thickness: 1.1pt, dash: "dashed") }
      line((0, 0), (l * d.at(0), l * d.at(1)), stroke: sk, mark: (end: "stealth", fill: col, scale: 0.55))
      let num = if calc.abs(calc.abs(sl) - 0.2) < 1e-6 { "0.20" } else { "0.14" }
      content(((l + 0.46) * d.at(0), (l + 0.24) * d.at(1)), box(fill: white, inset: 1pt, lab(size: 8.5pt, fill: col)[$#(if sl > 0 { "+" } else { "−" })#num$]))
    }
  }
  circle((0, 0), radius: 0.08, fill: c.ink, stroke: none)
  // 方角
  line((3.6, 1.5), (3.6, 2.3), stroke: (paint: c.sub, thickness: 0.7pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((3.6, 1.5), (4.4, 1.5), stroke: (paint: c.sub, thickness: 0.7pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.6, 2.36), anchor: "south", lab(size: 8pt, fill: c.sub)[北])
  content((4.46, 1.5), anchor: "west", lab(size: 8pt, fill: c.sub)[東])
  line((3.3, -0.9), (4.0, -0.9), stroke: (paint: c.orange, thickness: 1.4pt), mark: (end: "stealth", fill: c.orange, scale: 0.5))
  content((4.1, -0.9), anchor: "west", lab(size: 8.5pt, fill: c.orange)[登り])
  line((3.3, -1.4), (4.0, -1.4), stroke: (paint: c.sub, thickness: 1.1pt, dash: "dashed"), mark: (end: "stealth", fill: c.sub, scale: 0.5))
  content((4.1, -1.4), anchor: "west", lab(size: 8.5pt, fill: c.sub)[下り])
})

// 図3.3：同じ山の等高線と、いくつかの点での勾配 ∇h = (−0.002x, −0.004y)（傾き 0.1 を 0.36 cm で描く）
#let fig33 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.021
  for hv in (95, 90, 85, 80) {
    contour-ellipse(hv, s, stroke: (paint: c.sub.lighten(30%), thickness: 0.7pt))
    let xl = calc.sqrt(1000 * (100 - hv)) * s
    let th = if hv == 80 or hv == 90 { 11deg } else { 0deg }
    content((xl * calc.cos(th), xl / calc.sqrt(2) * calc.sin(th)), box(fill: white, inset: 0.8pt, lab(size: 8pt, fill: c.sub)[#hv]))
  }
  let a2 = calc.sqrt(6800)
  line(..range(0, 31).map(i => { let th = -30deg + 5deg * i; (a2 * calc.cos(th) * s, a2 / calc.sqrt(2) * calc.sin(th) * s) }), stroke: (paint: c.sub.lighten(30%), thickness: 0.7pt, dash: "dotted"))
  // (60, 40) から頂上へ向かう線
  line((60 * s, 40 * s), (0, 0), stroke: (paint: c.blue, thickness: 0.8pt, dash: "dashed"))
  peak-mark(s)
  let k = 3.6
  for (px, py) in ((60, 40), (110, -38.0789), (-30, -83.9643), (-100, 0), (-70, 71.0634), (20, 98.9949)) {
    let P = (px * s, py * s)
    arr(P, (P.at(0) - k * 0.002 * px, P.at(1) - k * 0.004 * py), color: c.orange, w: 1.6pt)
    circle(P, radius: 0.05, fill: c.ink, stroke: none)
  }
  content((60 * s + 0.08, 40 * s + 0.04), anchor: "south-west", box(fill: white, inset: 1pt, lab(size: 8pt)[$(60, 40)$]))
  content((4.0, 1.75), anchor: "west", lab(size: 8.5pt, fill: c.orange)[勾配（いちばん急な登り）])
  line((3.3, 1.75), (3.9, 1.75), stroke: (paint: c.orange, thickness: 1.6pt), mark: (end: "stealth", fill: c.orange, scale: 0.55))
  content((4.0, 1.3), anchor: "west", lab(size: 8.5pt, fill: c.blue)[頂上へ向かう線])
  line((3.3, 1.3), (3.9, 1.3), stroke: (paint: c.blue, thickness: 0.8pt, dash: "dashed"))
})

// ── 第4章 ─────────────────────────────────────────────
// 図4.1：山道（横から見た形）を、7つの短い矢印に分ける。右は1区間の拡大（リュックにはたらく重力と、変位）
#let path41(t) = (6.4 * t, 0.25 + 2.35 * t + 0.42 * calc.sin(9.0 * t * 1rad))
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let n = 7
  curve(path41, 0, 1, stroke: (paint: c.sub, thickness: 0.7pt))
  for k in range(n) {
    let P = path41(k / n)
    let Q = path41((k + 1) / n)
    arr(P, (P.at(0), P.at(1) - 0.55), color: c.red, w: 1pt, s: 0.4)
    arr(P, Q, color: c.blue, w: 1.5pt, s: 0.5)
  }
  for k in (0, n) { circle(path41(k / n), radius: 0.07, fill: c.ink, stroke: none) }
  content((path41(0).at(0) - 0.12, path41(0).at(1)), anchor: "east", lab[出発])
  content((path41(1).at(0) + 0.05, path41(1).at(1) + 0.1), anchor: "south", lab[頂上])
  // 拡大
  let m = 4
  let P = path41(m / n)
  let Q = path41((m + 1) / n)
  let mid = ((P.at(0) + Q.at(0)) / 2, (P.at(1) + Q.at(1)) / 2)
  circle(mid, radius: 0.62, stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  let C = (10.0, 1.2)
  circle(C, radius: 1.75, stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"), fill: white)
  line((mid.at(0) + 0.3, mid.at(1) + 0.543), (C.at(0) - 0.72, C.at(1) + 1.595), stroke: (paint: c.line, thickness: 0.6pt))
  line((mid.at(0) + 0.3, mid.at(1) - 0.543), (C.at(0) - 0.72, C.at(1) - 1.595), stroke: (paint: c.line, thickness: 0.6pt))
  let d = (Q.at(0) - P.at(0), Q.at(1) - P.at(1))
  let l = calc.sqrt(d.at(0) * d.at(0) + d.at(1) * d.at(1))
  let u = (d.at(0) / l, d.at(1) / l)
  let S = (C.at(0) - 0.75, C.at(1) - 0.05)
  arr(S, (S.at(0) + 1.75 * u.at(0), S.at(1) + 1.75 * u.at(1)), color: c.blue, w: 1.9pt, s: 0.65)
  arr(S, (S.at(0), S.at(1) - 1.15), color: c.red, w: 1.9pt, s: 0.65)
  circle(S, radius: 0.09, fill: c.ink, stroke: none)
  arc(S, start: -90deg, stop: calc.atan2(u.at(0), u.at(1)), radius: 0.4, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((S.at(0) + 0.42, S.at(1) - 0.18), anchor: "north-west", lab[$theta$])
  content((S.at(0) + 0.1, S.at(1) + 0.75), anchor: "south", lab(size: 9pt, fill: c.blue)[変位 $Delta bold(r)$])
  content((S.at(0) + 0.14, S.at(1) - 0.95), anchor: "west", lab(size: 9pt, fill: c.red)[力 $bold(F)$])
})

// 図4.2：回す向きの力 F = (−y, x)（N、位置は m）と、A(1, 0) から B(0, 1) への2つの道。右は、円弧で行って近道で帰る1周
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 2.7
  let base() = {
    line((-0.15, 0), (1.4 * s, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((0, -0.15), (0, 1.36 * s), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((1.4 * s + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
    content((0, 1.36 * s + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
    for p in ((s, 0), (0, s)) { circle(p, radius: 0.07, fill: c.ink, stroke: none) }
    content((s, -0.12), anchor: "north", lab[A（1 m）])
    content((-0.12, s), anchor: "east", lab[B（1 m）])
  }
  let arcp(a0, a1) = range(0, 41).map(i => { let a = a0 + (a1 - a0) * i / 40; (s * calc.cos(a), s * calc.sin(a)) })
  base()
  let k = 0.17
  for i in range(1, 6) {
    for j in range(1, 6) {
      if (i, j) in ((1, 1), (2, 1), (3, 1), (1, 3), (2, 2), (3, 3), (4, 3), (5, 3)) { continue }
      let (x, y) = (0.24 * i, 0.24 * j)
      line((x * s, y * s), ((x - k * y) * s, (y + k * x) * s), stroke: (paint: c.red.lighten(50%), thickness: 0.8pt), mark: (end: "stealth", fill: c.red.lighten(50%), scale: 0.35))
    }
  }
  line(..arcp(0deg, 90deg), stroke: (paint: c.blue, thickness: 1.7pt))
  arr((s * calc.cos(44deg), s * calc.sin(44deg)), (s * calc.cos(48deg), s * calc.sin(48deg)), color: c.blue, w: 1.7pt, s: 0.7)
  line((s, 0), (0, s), stroke: (paint: c.blue, thickness: 1.7pt, dash: "dashed"))
  arr((0.52 * s, 0.48 * s), (0.47 * s, 0.53 * s), color: c.blue, w: 1.7pt, s: 0.7)
  content((0.8 * s, 0.8 * s), anchor: "south-west", box(fill: white, inset: 1.5pt, lab(size: 9pt, fill: c.blue)[円弧：約 1.57 J]))
  content((0.32 * s, 0.32 * s), box(fill: white, inset: 1.5pt, lab(size: 9pt, fill: c.blue)[近道：1 J]))
  // 右：1周
  group({
    translate((8.0, 0))
    base()
    line(..arcp(0deg, 90deg), (s, 0), close: true, fill: c.blue-l, stroke: none)
    line(..arcp(0deg, 90deg), stroke: (paint: c.blue, thickness: 1.7pt))
    arr((s * calc.cos(44deg), s * calc.sin(44deg)), (s * calc.cos(48deg), s * calc.sin(48deg)), color: c.blue, w: 1.7pt, s: 0.7)
    line((0, s), (s, 0), stroke: (paint: c.blue, thickness: 1.7pt, dash: "dashed"))
    arr((0.48 * s, 0.52 * s), (0.53 * s, 0.47 * s), color: c.blue, w: 1.7pt, s: 0.7)
    content((0.78 * s, 0.78 * s), anchor: "south-west", lab(size: 9pt, fill: c.blue)[行き $+1.57$~J])
    content((0.3 * s, 0.3 * s), box(fill: white, inset: 1.5pt, lab(size: 9pt, fill: c.blue)[帰り $-1$~J]))
    content((0.62 * s, 1.24 * s), anchor: "west", text(size: 9pt, weight: "bold")[1周で約 0.57 J])
  })
})

// 図4.4：U = (x² + 2y²)/2（J、位置は m）の、U が一定の線（紫）と、力 F = −∇U = (−x, −2y)（1 N を 0.42 cm で描く）
#let fig44 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.35
  line((-2.55 * s, 0), (2.75 * s, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.75 * s), (0, 1.9 * s), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.75 * s + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$（東）])
  content((0, 1.9 * s + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$（北）])
  for (uv, w) in ((0.5, 0.8pt), (1.5, 1.1pt), (2.5, 0.8pt)) {
    let a = calc.sqrt(2 * uv)
    let b = calc.sqrt(uv)
    line(..range(0, 73).map(i => { let th = 360deg * i / 72; (a * calc.cos(th) * s, b * calc.sin(th) * s) }), stroke: (paint: c.purple, thickness: w))
  }
  let k = 0.42 / 1.35
  let ra = calc.sqrt(3)
  let rb = calc.sqrt(1.5)
  for q in range(8) {
    let th = 45deg * q
    let (px, py) = (ra * calc.cos(th), rb * calc.sin(th))
    arr((px * s, py * s), ((px - k * px) * s, (py - k * 2 * py) * s), color: c.red, w: 1.5pt, s: 0.5)
    circle((px * s, py * s), radius: 0.05, fill: c.ink, stroke: none)
  }
  for (uv, th) in ((0.5, 20deg), (1.5, 22deg), (2.5, 24deg)) {
    let p = (calc.sqrt(2 * uv) * calc.cos(-th) * s, calc.sqrt(uv) * calc.sin(-th) * s)
    content(p, box(fill: white, inset: 0.8pt, lab(size: 8pt, fill: c.purple)[$#uv$~J]))
  }
  arr((3.0, 2.0), (3.6, 2.0), color: c.red, w: 1.5pt, s: 0.5)
  content((3.7, 2.0), anchor: "west", lab(size: 8.5pt, fill: c.red)[力 $bold(F) = -nabla U$])
  line((3.0, 1.55), (3.6, 1.55), stroke: (paint: c.purple, thickness: 1pt))
  content((3.7, 1.55), anchor: "west", lab(size: 8.5pt, fill: c.purple)[$U$ が一定の線])
})

// ── 第5章 ─────────────────────────────────────────────
// 図5.1：高さ 2.5 m の3つのすべり台（1 m を 0.9 cm で描く）。形は次の式（どれも下の端で水平）。
//   まっすぐ：x ≤ 2.6 は傾き −5/6 の直線、そのあと放物線（L = 3.4）
//   急なもの：2.5 (1 − x/2.6)³（L = 2.6）
//   なみ形：3つの放物線をなめらかにつないだもの（L ≈ 4.53）
#let sl-a(x) = if x <= 2.6 { 2.5 - x * 2.5 / 3.0 } else { (2.5 / 3.0) / 1.6 * calc.pow(3.4 - x, 2) }
#let sl-b(x) = 2.5 * calc.pow(1 - x / 2.6, 3)
#let sl-c(x) = {
  let (m0, s1, x1, a2, s2) = (2.3, 0.12, 1.0, 0.42, 0.88)
  let a1 = (s1 + m0) / x1
  let y1 = 2.5 - m0 * x1 + a1 * x1 * x1 / 2
  let x2 = (s1 + s2) / a2
  let y2 = y1 + s1 * x2 - a2 * x2 * x2 / 2
  let x3 = 2 * y2 / s2
  let Lc = x1 + x2 + x3
  if x <= x1 { 2.5 - m0 * x + a1 * x * x / 2 } else if x <= x1 + x2 { let u = x - x1; y1 + s1 * u - a2 * u * u / 2 } else { (s2 / x3) * calc.pow(Lc - x, 2) / 2 }
}
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.9
  let Lc = 4.5292
  let H = 2.5
  let W = 13.25
  // そろえた高さの線
  line((-0.25, H * s), (W, H * s), stroke: (paint: c.line, thickness: 0.7pt, dash: "dashed"))
  line((-0.25, 0.9 * s), (W, 0.9 * s), stroke: (paint: c.line, thickness: 0.7pt, dash: "dashed"))
  line((-0.25, -0.05), (W, -0.05), stroke: (paint: c.sub, thickness: 0.8pt))
  for (ox, f, L, x9, name, tm) in (
    (0, sl-a, 3.4, 1.92, [まっすぐ], [1.17 s]),
    (4.4, sl-b, 2.6, 0.7504, [はじめに急], [0.95 s]),
    (8.15, sl-c, Lc, 2.8699, [なみ形], [1.31 s]),
  ) {
    group({
      translate((ox, 0))
      curve(x => (x * s, f(x) * s), 0, L, stroke: (paint: c.blue, thickness: 1.8pt))
      line((0, 0), (0, H * s), stroke: (paint: c.sub, thickness: 0.7pt))
      circle((0.02, H * s + 0.13), radius: 0.12, fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.9pt))
      circle((x9 * s, 0.9 * s), radius: 0.07, fill: c.ink, stroke: none)
      arr((L * s, 0.13), (L * s + 0.95, 0.13), color: c.green, w: 1.7pt, s: 0.6)
      content((L * s / 2, -0.2), anchor: "north", align(center, [#text(size: 9pt, weight: "bold")[#name]#h(4pt)#lab(size: 8.5pt)[時間 #tm]]))
    })
  }
  content((3.4 * s + 0.4, 0.27), anchor: "south", lab(size: 8.5pt, fill: c.green)[7.0 m/s])
  content((4.4 + 2.6 * s + 0.4, 0.27), anchor: "south", lab(size: 8.5pt, fill: c.green)[7.0 m/s])
  content((8.15 + Lc * s + 0.4, 0.27), anchor: "south", lab(size: 8.5pt, fill: c.green)[7.0 m/s])
  content((-0.32, H * s), anchor: "east", lab(size: 8.5pt)[2.5 m])
  content((-0.32, -0.05), anchor: "east", lab(size: 8.5pt)[0])
  for (ox, x9) in ((0, 1.92), (4.4, 0.7504), (8.15, 2.8699)) {
    content((ox + x9 * s + 0.1, 0.9 * s + 0.05), anchor: "south-west", lab(size: 8.5pt, fill: c.green)[5.6 m/s])
  }
})

// 図5.2：長さ 1.8 m の振り子を 60° から放す（1 m を 1.65 cm）。速度は 4.2 m/s を 1.5 cm、張力は重力の2倍（いちばん下）を 1.9 cm で描く
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let L = 1.8 * 1.65
  let g = 9.8
  let ell = 1.8
  let pos(th) = (L * calc.sin(th), -L * calc.cos(th))
  let v2(th) = 2 * g * ell * (calc.cos(th) - calc.cos(60deg))
  line((-0.9, 0), (0.9, 0), stroke: (paint: c.sub, thickness: 1.3pt))
  for i in range(0, 7) { line((-0.84 + 0.26 * i, 0), (-0.68 + 0.26 * i, 0.15), stroke: (paint: c.sub, thickness: 0.5pt)) }
  line(..range(0, 61).map(i => pos(-60deg + 2deg * i)), stroke: (paint: c.blue, thickness: 0.8pt, dash: "dashed"))
  line((0, 0), pos(-60deg), stroke: (paint: c.line, thickness: 0.9pt))
  circle(pos(-60deg), radius: 0.14, fill: white, stroke: (paint: c.blue, thickness: 0.9pt))
  content((pos(-60deg).at(0) - 0.22, pos(-60deg).at(1)), anchor: "east", lab(size: 8.5pt)[静かに放す])
  for th in (-30deg, 0deg, 30deg) {
    let P = pos(th)
    line((0, 0), P, stroke: (paint: c.sub, thickness: 0.8pt))
    let v = calc.sqrt(v2(th))
    let T = (g * calc.cos(th) + v2(th) / ell) / g   // 張力 ÷ 重力
    let lv = v / 4.2 * 1.5
    let lt = T / 2 * 1.9
    arr(P, (P.at(0) - lt * calc.sin(th), P.at(1) + lt * calc.cos(th)), color: c.red, w: 1.7pt, s: 0.6)
    arr(P, (P.at(0) + lv * calc.cos(th), P.at(1) + lv * calc.sin(th)), color: c.green, w: 1.7pt, s: 0.6)
    circle(P, radius: 0.14, fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.9pt))
  }
  arc((0, 0), start: 210deg, stop: 270deg, radius: 0.5, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((-0.42, -0.62), anchor: "north", box(fill: white, inset: 0.6pt, lab(size: 8pt)[$60 degree$]))
  content((1.6, pos(0deg).at(1) - 0.02), anchor: "west", lab(size: 8.5pt, fill: c.green)[速度 4.2 m/s])
  content((0.12, -1.55), anchor: "west", lab(size: 8.5pt, fill: c.red)[張力])
  // 下がった高さ
  let xe = -2.95
  line((-0.2, pos(0deg).at(1)), (xe - 0.12, pos(0deg).at(1)), stroke: (paint: c.line, thickness: 0.7pt, dash: "dashed"))
  line((xe, pos(-60deg).at(1) - 0.24), (xe, pos(0deg).at(1)), stroke: (paint: c.ink, thickness: 0.7pt), mark: (end: "stealth", fill: c.ink, scale: 0.4))
  content((xe - 0.12, (pos(-60deg).at(1) + pos(0deg).at(1)) / 2 - 0.1), anchor: "east", lab(size: 8.5pt)[0.90 m 下がる])
})

// 図5.3：7.0 m/s で、40°・60°・80° に投げ上げたボール（1 m を 1.65 cm）。高さ 0.90 m を上っていくときの速度（5.6 m/s を 1.35 cm で描く）
#let fig53 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.65
  let (v0, g, h) = (7.0, 9.8, 0.90)
  line((-0.4, 0), (5.3 * s, 0), stroke: (paint: c.sub, thickness: 0.9pt))
  line((-0.4, h * s), (5.3 * s, h * s), stroke: (paint: c.line, thickness: 0.8pt, dash: "dashed"))
  content((-0.47, h * s), anchor: "east", lab(size: 8.5pt)[0.90 m])
  for al in (40, 60, 80) {
    let (vx, vz) = (v0 * calc.cos(al * 1deg), v0 * calc.sin(al * 1deg))
    let T = 2 * vz / g
    curve(t => (vx * t * s, (vz * t - g * t * t / 2) * s), 0, T, stroke: (paint: c.blue, thickness: 0.9pt))
    let w = calc.sqrt(vz * vz - 2 * g * h)
    let t1 = (vz - w) / g
    let P = (vx * t1 * s, h * s)
    let k = 1.35 / 5.6
    arr(P, (P.at(0) + vx * k, P.at(1) + w * k), color: c.green, w: 1.8pt, s: 0.6)
    circle(P, radius: 0.09, fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.9pt))
  }
  circle((0, 0), radius: 0.07, fill: c.ink, stroke: none)
  content((0, -0.12), anchor: "north", lab(size: 8.5pt)[7.0 m/s で投げる])
  for (al, x, y) in ((40, 2.75, 1.04), (60, 3.15, 1.62), (80, 1.3, 2.38)) {
    content((x * s, y * s), anchor: "south-west", lab(size: 8.5pt, fill: c.blue)[$#al degree$])
  }
  content((4.0 * s, 1.95 * s), anchor: "west", lab(size: 8.5pt, fill: c.green)[速さは、どれも 5.6 m/s])
})

// 速さの2乗に比例する抵抗の水平成分。両図で目盛りをそろえる。
#let fig23 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for (u, vy, name) in ((0, 0, [水平に進む]), (6.3, -4, [斜め下に進む])) {
    let speed = calc.sqrt(9 + vy*vy)
    content((u + 0.45, 0.93), lab(name))
    line((u, 0), (u+1.8, 0), (u+1.8, 0.6*vy), stroke: (paint: c.sub, dash: "dashed", thickness: 0.65pt))
    arr((u, 0), (u+1.8, 0.6*vy), color: c.green, w: 1.4pt)
    content((u+0.9, 0.34), lab[3 m/s])
    if vy < 0 {
      content((u+2.08, -1.2), anchor: "west", lab[4 m/s])
      content((u+0.43, -1.62), lab(fill: c.green)[5 m/s])
    }
    arr((u, 0), (u - 0.14*3*speed, 0), color: c.red, w: 1.35pt)
    content((u - 1.02, -0.46), lab(fill: c.red)[水平の抵抗])
    circle((u, 0), radius: 0.06, fill: c.ink, stroke: none)
  }
})

// 水平面の西と南を負にとり、2方向を同じ長さで比較する。
#let fig34 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for (u, a, b, name) in ((0, 3, 2, [頂上へ]), (6.4, 3, 4, [最も急な登り])) {
    let d = calc.sqrt(a*a + b*b)
    let p = (u - 3.3*a/d, -3.3*b/d)
    content((u - 1.3, 0.63), lab(name))
    line((u, 0), (p.at(0), 0), p, stroke: (paint: c.sub, thickness: 0.65pt, dash: "dashed"))
    arr((u, 0), p, color: if b == 2 { c.blue } else { c.orange }, w: 1.55pt)
    circle((u, 0), radius: 0.055, fill: c.ink, stroke: none)
    content(((u + p.at(0))/2, 0.22), lab(if b == 2 [西 $3 \/ sqrt(13)$] else [西 $3 \/ 5$]))
    content((p.at(0) - 0.18, p.at(1)/2), anchor: "east", lab(if b == 2 [南 $2 \/ sqrt(13)$] else [南 $4 \/ 5$]))
    content((u - 1.3, -3.1), lab(if b == 2 [傾き 約0.19] else [傾き 0.20]))
  }
})

// 進行方向を右にとる。左向きの法線は元の座標で (−1, −1)/√2。
#let fig43 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for (u, q, name) in ((0, 0, [出発点 A]), (4.2, 0.5, [中点]), (8.4, 1, [到着点 B])) {
    let h = 1.55*(2*q - 1)
    content((u+0.775, 2.05), lab(name))
    rect((u, -1.63), (u+1.55, 1.63), stroke: none, fill: c.blue-l)
    line((u - 0.4, 0), (u+1.97, 0), stroke: 0.7pt + c.blue)
    if q != 0.5 {
      line((u+1.55, 0), (u+1.55, h), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"))
    }
    arr((u, 0), (u+1.55, h), color: c.red, w: 1.5pt)
    circle((u, 0), radius: 0.06, stroke: none, fill: c.ink)
    content((u+0.775, -2.02), lab[$1 \/ sqrt(2)$~N])
  }
})
