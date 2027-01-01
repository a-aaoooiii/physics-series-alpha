// 読み物 第40巻の図（CeTZ）
// 曲線はすべて式から描く。式と、図に書いた数は checks/check_r40.py で確かめる。
// 色の意味は本編 第40巻と同じ：状態の矢印（測る前）＝青、測ったあとの状態・影＝橙、もう1つの影＝緑、軸＝黒か灰色。
// 2つの井戸は左＝青、右＝橙、エネルギーの状態は低いほう＝緑、高いほう＝紫。はしごは上げる＝青、下げる＝橙。
// 章のファイルからは、使う図の名前だけを import する（companion.typ の部品を上書きしないように）。

#import "@preview/cetz:0.5.3"
#import "/template/common/physics.typ": c, ii
#import "/template/common/figs.typ": arr, curve, lab, fplot

#let tip(col, s: 0.5) = (end: "stealth", fill: col, scale: s)

// ── 見取り図（はじめに 図0.1、おわりに 図0.2）─────────────────
// route: true のとき、この巻でたどった道を、章の番号つきの太い線で重ねる
#let map-draw(route: false) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let node(p, w, h, body, col, fc, size: 9.5pt) = {
    rect((p.at(0) - w, p.at(1) - h), (p.at(0) + w, p.at(1) + h), radius: 0.12, fill: fc, stroke: (paint: col, thickness: 1pt))
    content(p, box(width: 2cm * w - 4pt, align(center, par(leading: 0.5em, justify: false, first-line-indent: 0em, text(size: size, weight: "bold", fill: col, body)))))
  }
  let S = (0, 0)          // 状態
  let V = (0, 2.75)        // 測って出る値と確率
  let W = (-5.55, 0.85)   // 波動関数
  let C = (-5.55, -0.95)  // エネルギーごとの係数
  let A = (5.3, 0.55)    // 演算子
  let D = (5.3, -1.75)   // 順番のちがい
  let yb = -4.35          // 下の段
  let ybus = -2.75
  let xs = (-5.35, -1.8, 1.75, 5.3)   // 揺れる波、はしご、時間、下限
  let bw = 1.45
  let bh = 0.48
  let st = (paint: c.sub, thickness: 0.8pt)
  let mk = tip(c.sub)
  if route {
    let rt = (paint: c.purple.transparentize(45%), thickness: 5pt, cap: "round", join: "round")
    line((-0.3, 0.55), (-0.3, 2.25), stroke: rt)
    line((0.3, 2.25), (0.3, 0.55), stroke: rt)
    line((-1.65, 0.2), (W.at(0) + 1.3, W.at(1) - 0.05), stroke: rt)
    line((-1.65, -0.2), (C.at(0) + 1.3, C.at(1) + 0.05), stroke: rt)
    line((A.at(0) - 1.35, A.at(1) - 0.05), (1.65, 0.1), stroke: rt)
    line((A.at(0), A.at(1) - 0.5), (D.at(0), D.at(1) + 0.5), stroke: rt)
    line((D.at(0), D.at(1) - 0.5), (D.at(0), yb + bh), stroke: rt)
    line((D.at(0), ybus), (xs.at(1) - 1.1, ybus), (xs.at(1) - 1.1, yb + bh), stroke: rt)
    line((xs.at(2) - 1.1, ybus), (xs.at(2) - 1.1, yb + bh), stroke: rt)
    line((xs.at(1) - bw, yb), (xs.at(0) + bw, yb), stroke: rt)
  }
  node(S, 1.6, 0.52, [状態 $|psi chevron.r$\ （1本の矢印）], c.blue, c.blue-l)
  node(V, 1.75, 0.42, [測って出る値と確率], c.orange, c.orange-l)
  node(W, 1.25, 0.42, [波動関数 $psi(x)$], c.ink, white, size: 9pt)
  node(C, 1.25, 0.52, [エネルギー\ ごとの係数 $c_n$], c.ink, white, size: 9pt)
  node(A, 1.3, 0.5, [演算子 $hat(A)$\ （観測量）], c.green, c.green-l)
  node(D, 1.4, 0.5, [順番のちがい\ $[hat(x), hat(p)] = ii ℏ$], c.purple, c.purple-l, size: 9pt)
  node((xs.at(0), yb), bw, bh, [崩れずに\ 揺れる波], c.purple, c.purple-l, size: 9pt)
  node((xs.at(1), yb), bw, bh, [エネルギーの\ はしご], c.purple, c.purple-l, size: 9pt)
  node((xs.at(2), yb), bw, bh, [変わる量と\ 変わらない量], c.purple, c.purple-l, size: 9pt)
  node((xs.at(3), yb), bw, bh, [広がりの下限], c.purple, c.purple-l, size: 9pt)
  // 測る（上へ行って、戻る）
  line((-0.3, 0.58), (-0.3, 2.27), stroke: st, mark: mk)
  line((0.3, 2.27), (0.3, 0.58), stroke: st, mark: mk)
  content((-0.5, 1.72), anchor: "east", lab(size: 8.5pt, w: 2.6cm, al: right)[影の長さの\ 2乗を読む])
  content((0.5, 1.6), anchor: "west", lab(size: 8.5pt, w: 2.7cm, al: left)[出た値の影が、\ 次の状態になる])
  // 読む
  line((-1.68, 0.2), (W.at(0) + 1.33, W.at(1) - 0.05), stroke: st, mark: mk)
  line((-1.68, -0.2), (C.at(0) + 1.33, C.at(1) + 0.05), stroke: st, mark: mk)
  content((-2.9, 0.82), anchor: "south", lab(size: 8.5pt)[位置の軸で読む])
  content((-3.05, -0.95), anchor: "north", lab(size: 8.5pt, w: 2.2cm)[エネルギーの\ 軸で読む])
  // 演算子
  line((A.at(0) - 1.38, A.at(1) - 0.05), (1.7, 0.1), stroke: st, mark: mk)
  content((2.95, 0.02), anchor: "north", lab(size: 8.5pt, w: 2.6cm)[矢印を変える\ （軸を選ぶと行列）])
  line((A.at(0), A.at(1) - 0.53), (D.at(0), D.at(1) + 0.56), stroke: st, mark: mk)
  content((A.at(0) + 0.16, (A.at(1) + D.at(1)) / 2), anchor: "west", lab(size: 8.5pt, w: 1.7cm, al: left)[順番を\ 入れかえる])
  // 下の段
  line((D.at(0), D.at(1) - 0.53), (D.at(0), yb + bh + 0.05), stroke: st, mark: mk)
  line((D.at(0), ybus), (xs.at(1) - 1.1, ybus), (xs.at(1) - 1.1, yb + bh + 0.05), stroke: st, mark: mk)
  line((xs.at(2) - 1.1, ybus), (xs.at(2) - 1.1, yb + bh + 0.05), stroke: st, mark: mk)
  let yl = (ybus + yb + bh) / 2
  content((xs.at(1) - 0.92, yl), anchor: "west", lab(size: 8.5pt, w: 2.6cm, al: left)[2乗の和を積に\ 分けた余り])
  content((xs.at(2) - 0.92, yl), anchor: "west", lab(size: 8.5pt, w: 2.5cm, al: left)[エネルギーとの\ 順番のちがい])
  content((D.at(0) - 0.16, yl), anchor: "east", lab(size: 8.5pt, w: 2.0cm, al: right)[2つの量の\ 散らばり])
  line((xs.at(1) - bw - 0.03, yb), (xs.at(0) + bw + 0.05, yb), stroke: st, mark: mk)
  content((xs.at(0) + bw + 0.05, yb + bh + 0.1), anchor: "south-east", lab(size: 8.5pt)[段を重ね合わせる])
  if route {
    let tag(p, n) = {
      circle(p, radius: 0.2, fill: c.purple, stroke: none)
      content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
    }
    tag((0, 1.45), 1)
    tag((-1.95, -0.62), 2)
    tag((-1.95, 0.62), 3)
    tag((A.at(0) - 0.35, -0.6), 4)
    tag((-3.13, -2.75), 5)
  }
})
#let figmap = map-draw(route: false)
#let figmap2 = map-draw(route: true)

// ── 第1章 ─────────────────────────────────────────────
// 図1.1：E₁ と 4E₁ の位置に、確率 0.36、0.64 と同じ重さ（高さ）のおもりをのせた棒。つり合いは 0.36·1 + 0.64·4 = 2.92
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.9
  let sy = 1.55
  // 棒
  rect((0.45 * sx, -0.09), (4.6 * sx, 0), fill: c.gray-l, stroke: 0.7pt + c.ink)
  for (e, w, t) in ((1, 0.36, [$0.36$]), (4, 0.64, [$0.64$])) {
    rect((e * sx - 0.36, 0), (e * sx + 0.36, w * sy), fill: c.blue-l, stroke: 0.9pt + c.blue)
    content((e * sx, w * sy / 2), lab(fill: c.blue)[#t])
  }
  // 支点
  let xm = 2.92 * sx
  line((xm, -0.09), (xm - 0.24, -0.5), (xm + 0.24, -0.5), close: true, fill: c.ink, stroke: none)
  content((xm + 0.36, -0.36), anchor: "west", lab(size: 8.5pt)[平均 $2.92 E_1$])
  // 目盛り
  let ya = -0.95
  line((0.45 * sx, ya), (4.75 * sx, ya), stroke: 0.6pt + c.sub, mark: tip(c.sub, s: 0.45))
  content((4.8 * sx, ya), anchor: "west", lab(size: 8pt, fill: c.sub)[エネルギー])
  for (e, t) in ((1, [$E_1$]), (2, [$2 E_1$]), (3, [$3 E_1$]), (4, [$4 E_1$])) {
    line((e * sx, ya - 0.06), (e * sx, ya + 0.06), stroke: 0.6pt + c.sub)
    content((e * sx, ya - 0.13), anchor: "north", lab(size: 8pt, fill: c.sub)[#t])
  }
})

// 図1.2：測る前の確率 0.36、0.64（青）から、それぞれの確率で、1本だけの棒（橙）の状態へ移る
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let bw = 0.42
  let sy = 1.15
  let panel(o, vals, col, fc) = {
    let (ox, oy) = o
    line((ox, oy), (ox + 2.05, oy), stroke: 0.6pt + c.sub)
    for (i, v) in vals.enumerate() {
      let x = ox + 0.2 + i * 0.62
      if v > 0 { rect((x, oy), (x + bw, oy + v * sy), fill: fc, stroke: 0.9pt + col) }
      content((x + bw / 2, oy - 0.08), anchor: "north", lab(size: 8pt)[#([$E_1$], [$4 E_1$], [$9 E_1$]).at(i)])
    }
  }
  panel((0, 0.4), (0.36, 0.64, 0), c.blue, c.blue-l)
  content((1.02, 1.35), anchor: "south", lab(size: 8.5pt)[測る前：$0.6 phi_1 + 0.8 phi_2$])
  let ox = 7.0
  panel((ox, 1.25), (1, 0, 0), c.orange, c.orange-l)
  panel((ox, -0.75), (0, 1, 0), c.orange, c.orange-l)
  content((ox + 2.2, 1.8), anchor: "west", lab(size: 8.5pt, al: left, w: 2.6cm)[$E_1$ が出たあと：\ 状態は $phi_1$])
  content((ox + 2.2, -0.2), anchor: "west", lab(size: 8.5pt, al: left, w: 2.6cm)[$4 E_1$ が出たあと：\ 状態は $phi_2$])
  arr((2.5, 0.85), (ox - 0.3, 1.75), color: c.sub)
  arr((2.5, 0.55), (ox - 0.3, -0.25), color: c.sub)
  content((4.5, 1.5), anchor: "south-east", lab(size: 8.5pt)[確率 $0.36$])
  content((4.5, 0.0), anchor: "north-east", lab(size: 8.5pt)[確率 $0.64$])
})

// 図1.3：運動量 p₁ の状態で、パリティを測り、続けて運動量を測る。枝の確率はどれも 1/2
#let fig13 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let bx(pos, hw, body, col, fc) = {
    rect((pos.at(0) - hw, pos.at(1) - 0.29), (pos.at(0) + hw, pos.at(1) + 0.29), stroke: 0.9pt + col, fill: fc, radius: 0.08)
    content(pos, lab(size: 8.5pt)[#body])
  }
  let st = 0.8pt + c.sub
  let b1 = (4.75, 0.82)
  let b2 = (4.75, -0.82)
  for (q, s) in ((b1, 1), (b2, -1)) {
    line((1.05, 0.08 * s), (q.at(0) - 1.55, q.at(1)), stroke: st, mark: tip(c.sub))
    content((2.05, 0.52 * s), anchor: if s > 0 { "south" } else { "north" }, lab(size: 8.5pt)[$1 \/ 2$])
  }
  bx((0, 0), 1.0, [運動量 $p_1$], c.blue, c.blue-l)
  bx(b1, 1.5, [$+1$（コサイン）], c.orange, c.orange-l)
  bx(b2, 1.5, [$-1$（サイン）], c.orange, c.orange-l)
  for (b, ys) in ((b1, (1.2, 0.42)), (b2, (-0.42, -1.2))) {
    for (k, y) in ys.enumerate() {
      let s = if k == 0 { 1 } else { -1 }
      line((b.at(0) + 1.5, b.at(1) + 0.08 * s), (8.45, y), stroke: st, mark: tip(c.sub))
      content((7.35, b.at(1) + 0.27 * s), anchor: if k == 0 { "south" } else { "north" }, lab(size: 8.5pt)[$1 \/ 2$])
      bx((9.5, y), 1.0, if k == 0 [運動量 $p_1$] else [運動量 $-p_1$], c.orange, c.orange-l)
    }
  }
  content((0, -1.6), anchor: "north", lab(size: 8.5pt, fill: c.sub)[はじめ])
  content((4.75, -1.6), anchor: "north", lab(size: 8.5pt, fill: c.sub)[パリティを測る])
  content((9.5, -1.6), anchor: "north", lab(size: 8.5pt, fill: c.sub)[運動量を測る])
})

// ── 第2章 ─────────────────────────────────────────────
// 図2.1：第1章の状態 0.6φ₁ + 0.8φ₂。左は曲線 0.6 sin πt + 0.8 sin 2πt（t = x/L、縦は √(2/L) が単位）、右は係数
#let psi21(t) = 0.6 * calc.sin(calc.pi * t) + 0.8 * calc.sin(2 * calc.pi * t)
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 4.4
  let sy = 1.05
  line((-0.2, 0), (1.1 * sx, 0), stroke: 0.6pt + c.sub, mark: tip(c.sub, s: 0.45))
  content((1.12 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  line((0, -0.65 * sy), (0, 1.5 * sy), stroke: 0.6pt + c.sub, mark: tip(c.sub, s: 0.45))
  content((0, 1.55 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[$psi(x)$])
  content((-0.08, -0.08), anchor: "north-east", lab(size: 8pt, fill: c.sub)[$0$])
  content((sx, 0.08), anchor: "south", lab(size: 8pt, fill: c.sub)[$L$])
  fplot(psi21, 0, 1, sx: sx, sy: sy, n: 160, stroke: 1.4pt + c.blue)
  content((0.5 * sx, -0.85 * sy), anchor: "north", lab(size: 8.5pt)[位置ごとの値をつないだ曲線])
  let ox = 7.4
  let by = 1.7
  line((ox - 0.15, 0), (ox + 3.75, 0), stroke: 0.6pt + c.sub)
  for (i, v) in (0.6, 0.8, 0, 0, 0).enumerate() {
    let x = ox + i * 0.72
    if v > 0 { rect((x, 0), (x + 0.46, v * by), fill: c.blue-l, stroke: 0.9pt + c.blue) }
    content((x + 0.23, v * by + 0.07), anchor: "south", lab(size: 8pt, fill: c.blue)[$#v$])
    content((x + 0.23, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[$phi_#(i + 1)$])
  }
  content((ox + 1.7, -0.85 * sy), anchor: "north", lab(size: 8.5pt)[固有関数ごとの係数])
})

// 図2.2：同じ矢印 (0.6, 0.8) を2組の軸で読む。左：左・右の軸。右：45° 回した軸（成分 1.4/√2 = 0.99、−0.2/√2 = −0.14）
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let r = 2.7
  let h = calc.sqrt(0.5)
  let ax = 1.4pt + c.ink
  let psiarrow(ox) = {
    line((ox, 0), (ox + 0.6 * r, 0.8 * r), stroke: 1.8pt + c.blue, mark: tip(c.blue, s: 0.7))
    content((ox + 0.6 * r + 0.1, 0.8 * r + 0.02), anchor: "west", lab(fill: c.blue)[$|psi chevron.r$])
  }
  let dot = (paint: c.blue, thickness: 0.8pt, dash: "dotted")
  // 左：井戸の軸
  line((0, 0), (r, 0), stroke: ax, mark: tip(c.ink, s: 0.55))
  line((0, 0), (0, r), stroke: ax, mark: tip(c.ink, s: 0.55))
  content((r + 0.08, 0), anchor: "west", lab[左])
  content((0, r + 0.06), anchor: "south", lab[右])
  line((0.6 * r, 0.8 * r), (0.6 * r, 0), stroke: dot)
  line((0.6 * r, 0.8 * r), (0, 0.8 * r), stroke: dot)
  content((0.6 * r, -0.1), anchor: "north", lab(fill: c.blue)[$0.6$])
  content((-0.1, 0.8 * r), anchor: "east", lab(fill: c.blue)[$0.8$])
  psiarrow(0)
  // 右：45° 回した軸
  let ox = 6.6
  line((ox - 0.16 * r, 0.16 * r), (ox, 0), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"))
  line((ox, 0), (ox + h * r * 1.12, h * r * 1.12), stroke: ax, mark: tip(c.ink, s: 0.55))
  line((ox, 0), (ox + h * r * 0.62, -h * r * 0.62), stroke: ax, mark: tip(c.ink, s: 0.55))
  content((ox + h * r * 1.12 + 0.12, h * r * 1.12 - 0.05), anchor: "west", lab[足した向き])
  content((ox + h * r * 0.62 + 0.1, -h * r * 0.62), anchor: "west", lab[引いた向き])
  line((ox + 0.6 * r, 0.8 * r), (ox + 0.7 * r, 0.7 * r), stroke: dot)
  line((ox + 0.6 * r, 0.8 * r), (ox - 0.1 * r, 0.1 * r), stroke: dot)
  content((ox + 0.7 * r + 0.12, 0.7 * r - 0.14), anchor: "north-west", lab(fill: c.blue)[$0.99$])
  content((ox - 0.1 * r - 0.12, 0.1 * r - 0.02), anchor: "north-east", lab(fill: c.blue)[$-0.14$])
  line((ox, 0), (ox + 0.6 * r, 0.8 * r), stroke: 1.8pt + c.blue, mark: tip(c.blue, s: 0.7))
  content((ox + 0.6 * r - 0.02, 0.8 * r + 0.1), anchor: "south", lab(fill: c.blue)[$|psi chevron.r$])
})

// 図2.3：2つの井戸（外の壁 |x| = 1.5、まんなかの壁 |x| < 0.25）の状態。式と定数は本編 第40巻 図4.1 と同じ（ℏ²/(2m) = 1、壁の高さ 40）。
// 偶関数 φ+：k = 2.200920、κ = 5.929245。奇関数 φ−（左で正）：k = 2.249056、κ = 5.911154。|L⟩ = (φ+ + φ−)/√2、|R⟩ = (φ+ − φ−)/√2。
// 縦の位置と大きさは見やすくそろえた（目盛りどおりではない）。
#let pe(x) = { let ax = calc.abs(x); 0.833709 * (if ax >= 0.25 { calc.sin(2.200920 * (1.5 - ax)) } else { 0.164397 * calc.cosh(5.929245 * x) }) }
#let po(x) = { 0.845138 * (if x <= -0.25 { calc.sin(2.249056 * (1.5 + x)) } else if x >= 0.25 { -calc.sin(2.249056 * (1.5 - x)) } else { -0.156098 * calc.sinh(5.911154 * x) }) }
#let fig23 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.25
  let well(ox) = line((ox - 1.5 * sx, 3.3), (ox - 1.5 * sx, 0), (ox - 0.25 * sx, 0), (ox - 0.25 * sx, 2.75), (ox + 0.25 * sx, 2.75), (ox + 0.25 * sx, 0), (ox + 1.5 * sx, 0), (ox + 1.5 * sx, 3.3), stroke: 0.9pt + c.sub)
  let cv(ox, y0, a, f, col, x0: -1.5, x1: 1.5, d: none) = line(..range(0, 201).map(i => { let x = x0 + (x1 - x0) * i / 200; (ox + x * sx, y0 + a * f(x)) }), stroke: (paint: col, thickness: 1.4pt, dash: d))
  let (E0, El, Eh) = (1.35, 0.7, 2.0)
  // 壁が厚いとき：井戸を w0 だけ外へ離す。|L⟩、|R⟩ を同じだけずらし、広げた壁の中（|x| < w0）は減り方 κ = 5.92 で0へ延ばす
  let w0 = 0.32
  let W = 1.5 + w0
  let q = 0.25 + w0
  line((-W * sx, 3.3), (-W * sx, 0), (-q * sx, 0), (-q * sx, 2.75), (q * sx, 2.75), (q * sx, 0), (W * sx, 0), (W * sx, 3.3), stroke: 0.9pt + c.sub)
  line((-W * sx, E0), (W * sx, E0), stroke: 0.6pt + c.ink)
  let fl(x) = if x <= -w0 { (pe(x + w0) + po(x + w0)) / calc.sqrt(2) } else { pe(0) / calc.sqrt(2) * calc.exp(-5.92 * (x + w0)) }
  cv(0, E0, 0.55, fl, c.blue, x0: -W, x1: 0)
  cv(0, E0, 0.55, x => fl(-x), c.orange, x0: 0, x1: W)
  content((-(0.875 + w0) * sx, E0 + 0.72), anchor: "south", lab(fill: c.blue)[左])
  content(((0.875 + w0) * sx, E0 + 0.72), anchor: "south", lab(fill: c.orange)[右])
  content((-W * sx - 0.1, E0), anchor: "east", lab[$E_0$])
  content((0, -0.15), anchor: "north", lab(size: 8.5pt)[壁が厚いとき])
  let ox = 6.45
  well(ox)
  line((ox - 1.5 * sx, El), (ox + 1.5 * sx, El), stroke: 0.6pt + c.ink)
  line((ox - 1.5 * sx, Eh), (ox + 1.5 * sx, Eh), stroke: 0.6pt + c.ink)
  cv(ox, El, 0.5, pe, c.green)
  cv(ox, Eh, 0.5, po, c.purple)
  content((ox + 1.5 * sx + 0.12, El), anchor: "west", lab(fill: c.green)[$E_0 - Delta$（足した状態）])
  content((ox + 1.5 * sx + 0.12, Eh), anchor: "west", lab(fill: c.purple)[$E_0 + Delta$（引いた状態）])
  content((ox, -0.15), anchor: "north", lab(size: 8.5pt)[行き来ができるとき])
  let ds = (paint: c.sub, thickness: 0.7pt, dash: "dashed")
  line((W * sx + 0.05, E0), (ox - 1.5 * sx - 0.05, El), stroke: ds)
  line((W * sx + 0.05, E0), (ox - 1.5 * sx - 0.05, Eh), stroke: ds)
})

// ── 第3章 ─────────────────────────────────────────────
// 図3.1：(0.6, 0.8) から2組の軸への影。左 (0.6, 0) と (0, 0.8)、右 (0.7, 0.7) と (−0.1, 0.1)
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let r = 2.7
  let h = calc.sqrt(0.5)
  let ax = 0.9pt + c.sub
  let ds = (paint: c.sub, thickness: 0.7pt, dash: "dashed")
  let sh(ox, a, b) = {
    line((ox + a.at(0) * r, a.at(1) * r), (ox + 0.6 * r, 0.8 * r), stroke: ds)
    line((ox + b.at(0) * r, b.at(1) * r), (ox + 0.6 * r, 0.8 * r), stroke: ds)
    line((ox, 0), (ox + 0.6 * r, 0.8 * r), stroke: 1.8pt + c.blue, mark: tip(c.blue, s: 0.7))
    line((ox, 0), (ox + a.at(0) * r, a.at(1) * r), stroke: 1.8pt + c.orange, mark: tip(c.orange, s: 0.6))
    line((ox, 0), (ox + b.at(0) * r, b.at(1) * r), stroke: 1.8pt + c.green, mark: tip(c.green, s: 0.6))
  }
  line((-0.3, 0), (r, 0), stroke: ax)
  line((0, -0.3), (0, r), stroke: ax)
  sh(0, (0.6, 0), (0, 0.8))
  content((r + 0.08, 0), anchor: "west", lab(fill: c.sub)[左])
  content((0, r + 0.06), anchor: "south", lab(fill: c.sub)[右])
  content((0.33 * r, -0.12), anchor: "north", lab(fill: c.orange)[$(0.6, 0)$])
  content((-0.12, 0.45 * r), anchor: "east", lab(fill: c.green)[$(0, 0.8)$])
  content((0.6 * r + 0.12, 0.8 * r), anchor: "west", lab(fill: c.blue)[$(0.6, 0.8)$])
  let ox = 6.8
  line((ox - 0.2, -0.2), (ox + 0.98 * h * r * 1.05, 0.98 * h * r * 1.05), stroke: ax)
  line((ox - 0.3 * r, 0.3 * r), (ox + 0.25 * r, -0.25 * r), stroke: ax)
  sh(ox, (0.7, 0.7), (-0.1, 0.1))
  content((ox + 0.42 * r + 0.12, 0.42 * r - 0.05), anchor: "north-west", lab(fill: c.orange)[$(0.7, 0.7)$])
  content((ox - 0.1 * r - 0.1, 0.1 * r - 0.04), anchor: "north-east", lab(fill: c.green)[$(-0.1, 0.1)$])
  content((ox + 0.6 * r - 0.02, 0.8 * r + 0.08), anchor: "south", lab(fill: c.blue)[$(0.6, 0.8)$])
})

// 図3.2：平面への影（係数が実数の場合）。成分は (p₁, −p₁, 0) の順に (1/√2, 1/2, 1/2)（2乗が 1/2、1/4、1/4）
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 3.0
  let p(a, b, h) = (s * (a - 0.55 * b), s * (0.38 * b + 0.85 * h))
  let a1 = calc.sqrt(0.5)
  line(p(-0.12, -0.12, 0), p(1.2, -0.12, 0), p(1.2, 1.0, 0), p(-0.12, 1.0, 0), close: true, fill: c.gray-l, stroke: 0.5pt + c.line)
  let ax = 1.0pt + c.ink
  line(p(0, 0, 0), p(1.3, 0, 0), stroke: ax, mark: tip(c.ink))
  line(p(0, 0, 0), p(0, 1.12, 0), stroke: ax, mark: tip(c.ink))
  line(p(0, 0, 0), p(0, 0, 0.95), stroke: ax, mark: tip(c.ink))
  content(p(1.33, 0, 0), anchor: "west", lab[運動量 $p_1$])
  content(p(0, 1.15, 0), anchor: "south-east", lab[運動量 $-p_1$])
  content(p(0, 0, 0.98), anchor: "south", lab[運動量 $0$])
  let t = p(a1, 0.5, 0.5)
  let q = p(a1, 0.5, 0)
  let u = p(0, 0, 0.5)
  let ds = (paint: c.sub, thickness: 0.7pt, dash: "dashed")
  line(t, q, stroke: ds)
  line(t, u, stroke: ds)
  line(p(0, 0, 0), q, stroke: 1.7pt + c.orange, mark: tip(c.orange, s: 0.6))
  line(p(0, 0, 0), u, stroke: 1.7pt + c.green, mark: tip(c.green, s: 0.6))
  line(p(0, 0, 0), t, stroke: 1.8pt + c.blue, mark: tip(c.blue, s: 0.7))
  content((t.at(0) + 0.1, t.at(1) + 0.02), anchor: "west", lab(fill: c.blue)[$|psi chevron.r$])
  content((q.at(0) + 0.12, q.at(1) - 0.02), anchor: "west", lab(fill: c.orange)[平面への影])
  content((u.at(0) - 0.12, u.at(1)), anchor: "east", lab(fill: c.green)[残りの影])
})

// 図3.3：図2.1 の状態を、位置の区間ごとの成分で書く。成分は（区間のまん中の ψ）× √幅。高さは ψ の目盛りにそろえて描く。
#let fig33 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 3.55
  let sy = 0.95
  let gap = 4.75
  for (j, n, name) in ((0, 8, [8つの区間]), (1, 32, [32の区間]), (2, 0, [限りなく細かい区間])) {
    let ox = j * gap
    line((ox - 0.15, 0), (ox + sx + 0.2, 0), stroke: 0.6pt + c.sub)
    if n > 0 {
      for k in range(n) {
        let y = psi21((k + 0.5) / n) * sy
        rect((ox + k / n * sx, 0), (ox + (k + 1) / n * sx, y), fill: c.blue-l, stroke: (if n < 10 { 0.9pt } else { 0.6pt }) + c.blue)
      }
    } else {
      group({
        translate((ox, 0))
        fplot(psi21, 0, 1, sx: sx, sy: sy, n: 160, stroke: 1.4pt + c.blue)
      })
      content((ox + 0.44 * sx, 1.2 * sy), anchor: "west", lab(fill: c.blue)[$psi(x)$])
    }
    content((ox + sx / 2, -0.62 * sy), anchor: "north", lab(size: 8.5pt)[#name])
    if j < 2 { arr((ox + sx + 0.42, 0.45), (ox + gap - 0.35, 0.45), color: c.sub) }
  }
})

// ── 第4章 ─────────────────────────────────────────────
// 図4.1：本（直方体）を2通りの順に 90° ずつ回す。x は右、y は上、z は手前。表紙は手前の面、背は左の面。
// 回す（縦の軸のまわり）：(x, y, z) → (z, y, −x)。倒す（左右の軸のまわりに、奥へ）：(x, y, z) → (x, z, −y)。
#let turnY(v) = (v.at(2), v.at(1), -v.at(0))
#let fallX(v) = (v.at(0), v.at(2), -v.at(1))
#let compose(..fs) = v => { let w = v; for f in fs.pos() { w = f(w) }; w }
#let bookview = {
  let d = (0.62, 0.62, 1.0)          // 見る向き（物から目へ）
  let n = calc.sqrt(d.at(0) * d.at(0) + d.at(1) * d.at(1) + d.at(2) * d.at(2))
  let d = d.map(q => q / n)
  let m = calc.sqrt(d.at(0) * d.at(0) + d.at(2) * d.at(2))
  let r = (d.at(2) / m, 0, -d.at(0) / m)
  let u = (d.at(1) * r.at(2) - d.at(2) * r.at(1), d.at(2) * r.at(0) - d.at(0) * r.at(2), d.at(0) * r.at(1) - d.at(1) * r.at(0))
  (d: d, r: r, u: u)
}
#let ip(a, b) = a.at(0) * b.at(0) + a.at(1) * b.at(1) + a.at(2) * b.at(2)
#let book(o, f) = {
  import cetz.draw: *
  let (a, b, t) = (0.62, 0.85, 0.17)
  let P(v) = { let w = f(v); (o.at(0) + ip(w, bookview.r), o.at(1) + ip(w, bookview.u)) }
  let vis(nv) = ip(f(nv), bookview.d) > 0.001
  let face(nv, pts, fc) = if vis(nv) { line(..pts.map(P), close: true, fill: fc, stroke: (paint: c.blue, thickness: 0.9pt, join: "round")) }
  let paper = white
  face((0, 0, -1), ((-a, -b, -t), (a, -b, -t), (a, b, -t), (-a, b, -t)), c.gray-l)
  face((1, 0, 0), ((a, -b, -t), (a, -b, t), (a, b, t), (a, b, -t)), paper)
  face((0, 1, 0), ((-a, b, -t), (a, b, -t), (a, b, t), (-a, b, t)), paper)
  face((0, -1, 0), ((-a, -b, -t), (a, -b, -t), (a, -b, t), (-a, -b, t)), paper)
  face((-1, 0, 0), ((-a, -b, -t), (-a, -b, t), (-a, b, t), (-a, b, -t)), c.blue)
  face((0, 0, 1), ((-a, -b, t), (a, -b, t), (a, b, t), (-a, b, t)), c.blue-l)
  if vis((0, 0, 1)) {
    for (y0, y1) in ((0.42, 0.62), (0.14, 0.24), (-0.08, 0.02)) {
      line(..((-0.42, y0, t), (0.44, y0, t), (0.44, y1, t), (-0.42, y1, t)).map(P), close: true, fill: c.blue, stroke: none)
    }
  }
}
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let id(v) = v
  let dx = 4.3
  let row(y, f1, f2, n1, n2) = {
    book((0, y), id)
    book((dx, y), f1)
    book((2 * dx, y), compose(f1, f2))
    arr((1.15, y), (dx - 1.25, y), color: c.orange, w: 1.2pt)
    arr((dx + 1.25, y), (2 * dx - 1.25, y), color: c.orange, w: 1.2pt)
    content((dx / 2 - 0.05, y + 0.14), anchor: "south", lab(size: 8.5pt, fill: c.orange)[#n1])
    content((1.5 * dx, y + 0.14), anchor: "south", lab(size: 8.5pt, fill: c.orange)[#n2])
  }
  row(0, turnY, fallX, [回す], [倒す])
  row(-2.55, fallX, turnY, [倒す], [回す])
  content((0, 1.3), anchor: "south", lab(size: 8.5pt)[はじめ])
  content((2 * dx, 1.3), anchor: "south", lab(size: 8.5pt)[終わり])
})

// 図4.3：左の井戸から出た粒子が、左（cos²(Δt/ℏ)）と右（sin²(Δt/ℏ)）に見つかる確率。横は位相の差 2Δt/ℏ を回転の数で書く
#let fig43 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 3.6   // 1回転（2Δt/ℏ = 2π）を 3.6 cm
  let sy = 1.9
  line((0, 0), (2.15 * sx, 0), stroke: 0.6pt + c.sub, mark: tip(c.sub, s: 0.45))
  content((2.17 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub, w: 1.7cm, al: left)[2つの位相\ の差])
  line((0, 0), (0, 1.2 * sy), stroke: 0.6pt + c.sub, mark: tip(c.sub, s: 0.45))
  content((0, 1.22 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[確率])
  content((-0.12, sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$1$])
  content((-0.12, 0), anchor: "east", lab(size: 8pt, fill: c.sub)[$0$])
  line((-0.06, sy), (0.06, sy), stroke: 0.6pt + c.sub)
  for (v, t) in ((0.5, [半回転]), (1, [1回転]), (1.5, [1回転半]), (2, [2回転])) {
    line((v * sx, 0), (v * sx, sy), stroke: (paint: c.line, thickness: 0.6pt, dash: "dotted"))
    content((v * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[#t])
  }
  fplot(u => calc.pow(calc.cos(calc.pi * u), 2), 0, 2, sx: sx, sy: sy, n: 200, stroke: 1.4pt + c.blue)
  fplot(u => calc.pow(calc.sin(calc.pi * u), 2), 0, 2, sx: sx, sy: sy, n: 200, stroke: (paint: c.orange, thickness: 1.4pt, dash: "dashed"))
  content((0.08 * sx, 1.06 * sy), anchor: "south-west", lab(fill: c.blue)[左])
  content((0.5 * sx, 1.04 * sy), anchor: "south", lab(fill: c.orange)[右])
})

// 図4.4：左：軸は止まり、状態が 50° から 20° へ回る。右：状態は 50° のまま、軸が 30° 回る。状態と軸の角はどちらも 20°
#let fig44 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let r = 2.2
  let pol(ox, a, rr) = (ox + rr * calc.cos(a), rr * calc.sin(a))
  let axs(ox, base, dash: none, col: c.ink, w: 1.2pt) = {
    for a in (base, base + 90deg) {
      line((ox, 0), pol(ox, a, r), stroke: (paint: col, thickness: w, dash: dash), mark: tip(col))
    }
  }
  axs(0, 0deg)
  line((0, 0), pol(0, 50deg, r), stroke: (paint: c.blue, thickness: 1pt, dash: "dashed"), mark: tip(c.blue))
  line((0, 0), pol(0, 20deg, r), stroke: 1.8pt + c.blue, mark: tip(c.blue, s: 0.7))
  arc((0, 0), start: 48deg, stop: 23deg, radius: 1.45, anchor: "origin", stroke: 1pt + c.orange, mark: tip(c.orange))
  arc((0, 0), start: 0deg, stop: 20deg, radius: 0.8, anchor: "origin", stroke: 0.7pt + c.sub)
  content(pol(0, 9.5deg, 1.25), anchor: "center", lab(size: 8pt, fill: c.sub)[$20 degree$])
  content((pol(0, 20deg, r).at(0) + 0.08, pol(0, 20deg, r).at(1)), anchor: "west", lab(fill: c.blue)[いまの状態])
  content((pol(0, 50deg, r).at(0) + 0.05, pol(0, 50deg, r).at(1) + 0.05), anchor: "south-west", lab(fill: c.blue)[はじめの状態])
  content((1.1, -0.25), anchor: "north", lab(size: 8.5pt)[矢印が回る])
  let ox = 6.4
  axs(ox, 0deg, dash: "dashed", col: c.sub, w: 0.8pt)
  axs(ox, 30deg)
  line((ox, 0), pol(ox, 50deg, r), stroke: 1.8pt + c.blue, mark: tip(c.blue, s: 0.7))
  arc((ox, 0), start: 2deg, stop: 27deg, radius: 1.45, anchor: "origin", stroke: 1pt + c.orange, mark: tip(c.orange))
  arc((ox, 0), start: 30deg, stop: 50deg, radius: 0.8, anchor: "origin", stroke: 0.7pt + c.sub)
  content(pol(ox, 40deg, 1.5), anchor: "center", lab(size: 8pt, fill: c.sub)[$20 degree$])
  content((pol(ox, 50deg, r).at(0) + 0.05, pol(ox, 50deg, r).at(1) + 0.05), anchor: "south-west", lab(fill: c.blue)[状態（止まっている）])
  content((pol(ox, 30deg, r).at(0) + 0.08, pol(ox, 30deg, r).at(1)), anchor: "west", lab[いまの軸])
  content((ox + r + 0.08, 0), anchor: "west", lab(fill: c.sub)[はじめの軸])
  content((ox + 1.1, -0.25), anchor: "north", lab(size: 8.5pt)[軸が逆に回る])
})

// ── 第5章 ─────────────────────────────────────────────
// 図5.1：エネルギーのはしご。ポテンシャル y²/2（y = x/ℓ）と、E/(ℏω) = n + 1/2（n = 0〜4）。準位は折り返し点 ±√(2n + 1) まで
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.8
  let sy = 0.68
  fplot(y => y * y / 2, -3.25, 3.25, sx: sx, sy: sy, n: 120, stroke: 1.0pt + c.sub)
  line((-3.5 * sx, 0), (3.6 * sx, 0), stroke: 0.6pt + c.sub, mark: tip(c.sub, s: 0.45))
  content((3.65 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  for n in range(5) {
    let e = n + 0.5
    let yt = calc.sqrt(2 * n + 1)
    line((-yt * sx, e * sy), (yt * sx, e * sy), stroke: 1.4pt + c.ink)
    content((-yt * sx - 0.3, e * sy), anchor: "east", lab(size: 8.5pt)[$#n$ 段目])
  }
  for n in range(4) {
    let e = n + 0.5
    line((4.3 * sx, (e + 0.12) * sy), (4.3 * sx, (e + 0.88) * sy), stroke: 1.2pt + c.blue, mark: tip(c.blue))
    line((5.6 * sx, (e + 0.88) * sy), (5.6 * sx, (e + 0.12) * sy), stroke: 1.2pt + c.orange, mark: tip(c.orange))
  }
  content((4.3 * sx, 4.7 * sy), anchor: "south", lab(fill: c.blue)[$hat(a)^dagger$])
  content((5.6 * sx, 4.7 * sy), anchor: "south", lab(fill: c.orange)[$hat(a)$])
  line((0, 1.55 * sy), (0, 2.45 * sy), stroke: 0.7pt + c.sub, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((0.1, 2.0 * sy), anchor: "west", lab(size: 8pt)[$ℏ omega$])
  line((1.75 * sx, 0.0), (1.75 * sx, 0.5 * sy), stroke: 0.7pt + c.sub, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.3))
  line((1.0 * sx, 0.5 * sy), (1.9 * sx, 0.5 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  content((1.9 * sx, 0.27 * sy), anchor: "west", lab(size: 8pt)[$ℏ omega \/ 2$])
})

// 図5.2：確率の密度（y = x/ℓ）。0段目 e^{−y²}/√π、1段目 2y² e^{−y²}/√π、
// 半々の重ね合わせ (1 + 2y² + 2√2 y cos ωt) e^{−y²}/(2√π)（ωt = 0、π/2、π）
#let rho0(y) = calc.exp(-y * y) / calc.sqrt(calc.pi)
#let rho1(y) = 2 * y * y * calc.exp(-y * y) / calc.sqrt(calc.pi)
#let rho01(y, ct) = (1 + 2 * y * y + 2 * calc.sqrt(2) * y * ct) * calc.exp(-y * y) / (2 * calc.sqrt(calc.pi))
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.6
  let sy = 2.2
  let gap = 4.75
  for (j, name) in ((0, [0段目だけ]), (1, [1段目だけ]), (2, [0段目 $+$ 1段目])) {
    group({
      translate((j * gap, 0))
      line((-3.1 * sx, 0), (3.2 * sx, 0), stroke: 0.6pt + c.sub, mark: tip(c.sub, s: 0.45))
      line((0, -0.06), (0, 0.06), stroke: 0.6pt + c.sub)
      content((0, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[$0$])
      for v in (-2, 2) {
        line((v * sx, -0.06), (v * sx, 0.06), stroke: 0.6pt + c.sub)
        content((v * sx, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[$#v$])
      }
      if j == 0 { fplot(rho0, -3, 3, sx: sx, sy: sy, n: 120, stroke: 1.4pt + c.blue) }
      if j == 1 { fplot(rho1, -3, 3, sx: sx, sy: sy, n: 120, stroke: 1.4pt + c.blue) }
      if j == 2 {
        fplot(y => rho01(y, 0), -3, 3, sx: sx, sy: sy, n: 120, stroke: (paint: c.sub, thickness: 1.1pt, dash: "dotted"))
        fplot(y => rho01(y, 1), -3, 3, sx: sx, sy: sy, n: 120, stroke: 1.4pt + c.blue)
        fplot(y => rho01(y, -1), -3, 3, sx: sx, sy: sy, n: 120, stroke: (paint: c.orange, thickness: 1.4pt, dash: "dashed"))
        content((1.35 * sx, 0.56 * sy), anchor: "south-west", lab(size: 8pt, fill: c.blue)[はじめ])
        content((-1.35 * sx, 0.56 * sy), anchor: "south-east", lab(size: 8pt, fill: c.orange)[半周期後])
      }
      content((0, -0.62), anchor: "north", lab(size: 8.5pt)[#name])
    })
  }
})

// 図5.3：左：コヒーレント状態（A = 3ℓ）の確率密度 ∝ exp(−(y − 3 cos ωt)²)、ωt = 0、π/6、…、π。
// 右：山の帯（中心 ± 広がり ℓ/√2）を振幅 A で割って描く。A = 3ℓ で ±0.236、A = 30ℓ で ±0.0236。1周期
#let fig53 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.5
  let dy = 0.46
  let A = 3.0
  for k in range(7) {
    let y0 = -k * dy
    let c0 = A * calc.cos(calc.pi * k / 6)
    line((-5 * sx, y0), (5 * sx, y0), stroke: 0.4pt + c.line)
    line(..range(0, 161).map(i => { let x = -5 + 10 * i / 160; (x * sx, y0 + 0.45 * calc.exp(-calc.pow(x - c0, 2))) }), stroke: 1.2pt + c.blue)
  }
  for (k, t) in ((0, [はじめ]), (3, [$1 \/ 4$ 周期]), (6, [半周期])) {
    content((5.15 * sx, -k * dy + 0.05), anchor: "west", lab(size: 8pt)[#t])
  }
  for (v, t) in ((-3, [$-3 ell$]), (0, [$0$]), (3, [$3 ell$])) {
    line((v * sx, -6 * dy), (v * sx, -6 * dy - 0.08), stroke: 0.6pt + c.sub)
    content((v * sx, -6 * dy - 0.13), anchor: "north", lab(size: 8pt, fill: c.sub)[#t])
  }
  content((0, -6 * dy - 0.55), anchor: "north", lab(size: 8.5pt)[振幅 $3 ell$ の山])
  let H = 6 * dy + 0.3
  for (ox, a, name) in ((6.3, 3.0, [振幅 $3 ell$]), (9.4, 30.0, [振幅 $30 ell$])) {
    let w = 1.05
    let s = 1 / (a * calc.sqrt(2))
    let pt(i, d) = { let u = i / 120; (ox + w * (calc.cos(2 * calc.pi * u) + d), 0.3 - H * u) }
    line(..range(121).map(i => pt(i, s)), ..range(121).rev().map(i => pt(i, -s)), close: true, fill: c.blue.lighten(45%), stroke: 0.5pt + c.blue)
    line((ox - 1.4, 0.3), (ox - 1.4, 0.3 - H), stroke: 0.6pt + c.sub, mark: tip(c.sub, s: 0.4))
    content((ox, -6 * dy - 0.55), anchor: "north", lab(size: 8.5pt)[#name])
  }
  content((6.3 - 1.4, 0.36), anchor: "south", lab(size: 8pt, fill: c.sub)[時間])
  content((9.4 - 1.4, 0.36), anchor: "south", lab(size: 8pt, fill: c.sub)[時間])
})

// 図4.2　運動量のうち微分だけを書き、共通因子は図の外に出す。
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let term(x, y, t, col) = {
    rect((x - 0.7, y - 0.37), (x + 0.7, y + 0.37), radius: 0.12, fill: col.lighten(88%), stroke: 0.8pt + col)
    content((x, y), text(size: 11pt, fill: col, t))
  }
  term(0, 0, [$x^2$], c.blue)
  for (y, col, a, b, mid, res) in ((0.83, c.orange, [微分する], [$x$ をかける], [$2 x$], [$2 x^2$]), (-0.83, c.green, [$x$ をかける], [微分する], [$x^3$], [$3 x^2$])) {
    line((0.72, 0), (1.2, 0), (1.2, y), (1.55, y), stroke: 0.7pt + c.sub)
    arr((1.55, y), (4.74, y), color: c.sub)
    content((3.05, y + 0.33), lab[#a])
    term(5.56, y, mid, col)
    arr((6.36, y), (9.9, y), color: c.sub)
    content((8.13, y + 0.33), lab[#b])
    term(10.7, y, res, col)
  }
})
