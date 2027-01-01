// 読み物 第62巻の図（CeTZ）
// 曲線はすべて式から描く。式と、図に書いた数は checks/check_r62.py で確かめる。
// 色の意味は本編 第62巻と同じ：状態の矢印＝橙、球の上の点の名前と、割合の棒＝青、
// 当たり・縮んだあとの点・食いちがい・裏返ったところ＝赤、球のまん中（I/2）と平均の線＝緑。たどった道＝紫。
// 0と1、当たりと外れは、色だけでなく文字でも示す。
// 章のファイルからは、使う図と ket などの名前だけを import する（companion.typ の部品を上書きしないように）。

#import "@preview/cetz:0.5.3"
#import "/template/common/physics.typ": c, ii
#import "/template/common/figs.typ": arr, curve, lab, xy-axes, fplot

// ── 式の書き方（本編 volumes/v62/qcirc.typ と同じ）─────────────
#let ket(x) = $lr(|#x chevron.r)$
#let bra(x) = $lr(chevron.l #x|)$
#let braket(a, b) = $chevron.l class("normal", #a)|class("normal", #b) chevron.r$

// ── 回路とブロッホ球の部品（本編 volumes/v62/qcirc.typ から写したもの）──
#let qwire(x0, x1, y, col: c.ink) = cetz.draw.line((x0, y), (x1, y), stroke: 0.7pt + col)
#let gate(x, y, body, w: 0.5, h: 0.44, bg: white, col: c.ink, size: 8.5pt) = {
  import cetz.draw: *
  rect((x - w / 2, y - h / 2), (x + w / 2, y + h / 2), fill: bg, stroke: 0.7pt + col, radius: 0.03)
  content((x, y), text(size: size, fill: col, body))
}
#let cnot(x, yc, yt, col: c.ink, r: 0.14) = {
  import cetz.draw: *
  line((x, yc), (x, yt), stroke: 0.7pt + col)
  circle((x, yc), radius: 0.065, fill: col, stroke: none)
  circle((x, yt), radius: r, fill: white, stroke: 0.7pt + col)
  line((x - r, yt), (x + r, yt), stroke: 0.7pt + col)
  line((x, yt - r), (x, yt + r), stroke: 0.7pt + col)
}
#let meter(x, y, w: 0.56, h: 0.44, col: c.ink) = {
  import cetz.draw: *
  rect((x - w / 2, y - h / 2), (x + w / 2, y + h / 2), fill: white, stroke: 0.7pt + col, radius: 0.03)
  let r = 0.16
  let pts = range(0, 21).map(i => (x + r * calc.cos(calc.pi * i / 20), y - 0.09 + r * calc.sin(calc.pi * i / 20)))
  line(..pts, stroke: 0.6pt + col)
  line((x, y - 0.09), (x + 0.12, y + 0.14), stroke: 0.6pt + col, mark: (end: ">", fill: col, scale: 0.28))
}
// 3次元の点 v = (x, y, z) を紙の上へ写す（本編と同じ向き：x は左下の手前、y は右、z は上）
#let bP(v, R: 1.4) = (R * (-0.5 * v.at(0) + 0.866 * v.at(1)), R * (-0.296 * v.at(0) - 0.171 * v.at(1) + 0.940 * v.at(2)))
#let bsphere(R: 1.4, axis: true) = {
  import cetz.draw: *
  circle((0, 0), radius: R, stroke: 0.6pt + c.sub, fill: white)
  let eq = range(0, 121).map(i => bP((calc.cos(2 * calc.pi * i / 120), calc.sin(2 * calc.pi * i / 120), 0), R: R))
  line(..eq, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  if axis {
    for v in ((1, 0, 0), (0, 1, 0), (0, 0, 1)) {
      let w = v.map(t => -t)
      line(bP(w, R: R), bP(v, R: R), stroke: 0.4pt + c.line)
    }
  }
}
#let bvec(v, R: 1.4, col: c.orange, w: 1.4pt) = cetz.draw.line((0, 0), bP(v, R: R), stroke: w + col, mark: (end: ">", fill: col, scale: 0.5))
#let bdot(v, R: 1.4, col: c.blue, r: 0.06) = cetz.draw.circle(bP(v, R: R), radius: r, fill: col, stroke: none)

// 2行の小さな文字
#let two(a, b, size: 8pt, col: c.ink, al: center) = box(align(al, { set par(leading: 0.5em, first-line-indent: 0em, justify: false); text(size: size, fill: col)[#a \ #b] }))

// ── 見取り図（はじめに 図0.1、おわりに 図0.2）─────────────────
// route: true のとき、この巻でたどった道を、章の番号つきの太い線で重ねる
#let map-draw(route: false) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.8pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  let head(p, body, col, size: 9.5pt) = content(p, text(size: size, weight: "bold", fill: col, body))
  let (yt, yb) = (0, -1.9)          // 上の段の箱の上と下
  let (zt, zb) = if route { (-2.8, -4.0) } else { (-3.55, -4.95) }  // 下の段の箱の上と下（おわりには1ページに収めるため、少し詰める）
  let ybus = if route { -2.2 } else { -2.35 }  // 2つの箱をまとめる横の線
  let xs = (2.1, 7.05, 12.0)        // 下の段の箱のまん中
  let hw = 2.1
  if route {
    let rt = (paint: c.purple.transparentize(45%), thickness: 5pt, cap: "round")
    line((8.75, -0.95), (10.7, -0.95), stroke: rt)
    line((6.7, yb), (6.7, ybus), stroke: rt)
    line((12.3, -1.6), (12.3, ybus), stroke: rt)
    line((xs.at(0), ybus), (12.3, ybus), stroke: rt)
    for x in xs { line((x, ybus), (x, zt), stroke: rt) }
  }
  // 前の巻から
  rect((0, -1.6), (2.65, -0.3), radius: 0.12, fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.8pt))
  head((1.325, -0.62), [量子力学の約束], c.sub, size: 8.5pt)
  content((1.325, -1.18), two([重ね合わせ・測定], [もつれ], col: c.sub))
  line((2.73, -0.95), (4.57, -0.95), stroke: st, mark: mk)
  content((3.65, -0.85), anchor: "south", lab(size: 8pt)[情報をのせる])
  // 量子ビット
  rect((4.65, yb), (8.75, yt), radius: 0.12, fill: c.orange-l, stroke: (paint: c.orange, thickness: 1pt))
  head((6.7, -0.3), [量子ビット：球の上の1点], c.orange, size: 8.8pt)
  circle((5.3, -1.2), radius: 0.5, stroke: 0.5pt + c.sub, fill: white)
  circle((5.3, -1.2), radius: (0.5, 0.15), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dashed"))
  arr((5.3, -1.2), (5.3 + 0.5 * calc.sin(40deg), -1.2 + 0.5 * calc.cos(40deg)), color: c.orange, w: 1.4pt, s: 0.5)
  for (k, t) in ([1回では読めない], [写せない], [見ると変わる]).enumerate() {
    content((5.95, -0.8 - 0.4 * k), anchor: "west", lab(size: 8pt)[#t])
  }
  // 自分にもどる矢印（回す）
  curve(t => (6.7 + 0.7 * calc.cos(t), 0.06 + 0.42 * calc.sin(t)), calc.pi, 0.0, n: 40, stroke: st, mark: mk)
  content((6.7, 0.56), anchor: "south", lab(size: 8pt)[回す（量子ゲート）])
  // もつれ
  line((8.83, -0.95), (10.62, -0.95), stroke: st, mark: mk)
  content((9.725, -0.85), anchor: "south", lab(size: 8pt)[2つをつなぐ])
  content((9.725, -1.06), anchor: "north", lab(size: 8pt)[（CNOT）])
  rect((10.7, -1.6), (14.1, -0.3), radius: 0.12, fill: c.blue-l, stroke: (paint: c.blue, thickness: 1pt))
  head((12.4, -0.62), [もつれ], c.blue)
  content((12.4, -1.18), two([全体を知っても], [半分はわからない]))
  // 2つの箱から、3つの使い道へ
  line((6.7, yb), (6.7, ybus), stroke: st)
  line((12.3, -1.6), (12.3, ybus), stroke: st)
  line((xs.at(0), ybus), (12.3, ybus), stroke: st)
  let goals = (
    ([運ぶ], [テレポーテーション], [盗み見が見つかる鍵], [関係だけを測る], c.green, c.green-l),
    ([計算する], [当たりを強める], [くり返しを読む], [足し引きする], c.green, c.green-l),
    ([守る], [中身を見ずに], [誤りだけを直す], [違いだけを聞く], c.green, c.green-l),
  )
  for (x, (t, a, b, how, col, fc)) in xs.zip(goals) {
    line((x, ybus), (x, zt + 0.07), stroke: st, mark: mk)
    content((x + (if route { 0.42 } else { 0.12 }), (ybus + zt) / 2), anchor: "west", lab(size: 8pt)[#how])
    rect((x - hw, zb), (x + hw, zt), radius: 0.12, fill: fc, stroke: (paint: col, thickness: 1pt))
    head((x, zt - (if route { 0.23 } else { 0.28 })), t, col)
    content((x, zt - (if route { 0.79 } else { 0.88 })), two(a, b))
  }
  // まわりの環境（守るの箱へ、下から）
  let (et, eb) = if route { (-4.55, -5.0) } else { (-5.9, -6.45) }
  rect((xs.at(2) - hw, eb), (xs.at(2) + hw, et), radius: 0.12, fill: c.red-l, stroke: (paint: c.red, thickness: 0.8pt))
  head((xs.at(2), (et + eb) / 2), [まわりの環境], c.red, size: 9pt)
  line((xs.at(2), et), (xs.at(2), zb - 0.1), stroke: (paint: c.red, thickness: 1pt, dash: "dashed"), mark: (end: "stealth", fill: c.red, scale: 0.5))
  content((xs.at(2) - (if route { 0.5 } else { 0.15 }), (et + zb) / 2 - (if route { 0.03 } else { 0 })), anchor: "east", lab(size: 8pt, fill: c.red)[勝手にもつれる（デコヒーレンス）])
  if route {
    let tag(p, n) = {
      circle(p, radius: 0.2, fill: c.purple, stroke: none)
      content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
    }
    tag((4.65, 0), 1)
    tag((14.1, -0.3), 2)
    tag((xs.at(0) - hw, zt), 3)
    tag((xs.at(1) - hw, zt), 4)
    tag((xs.at(1) - hw + 0.45, zt), 5)
    tag((xs.at(2) - hw, zt), 6)
  }
})
#let figmap = map-draw(route: false)
#let figmap2 = map-draw(route: true)

// ── 第1章 ─────────────────────────────────────────────
// 図1.1：ブロッホ球。6つの状態の点と、状態の例の矢印（θ = 0.9、φ = −π/3。手前の左上を向く）
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.55
  bsphere(R: R)
  let (th, ph) = (0.9, -calc.pi / 3)
  let n = (calc.sin(th) * calc.cos(ph), calc.sin(th) * calc.sin(ph), calc.cos(th))
  bvec(n, R: R, w: 1.7pt)
  content(bP(n, R: R), anchor: "south-east", padding: 0.07, lab(size: 8.5pt, fill: c.orange)[状態の矢印])
  for v in ((0, 0, 1), (0, 0, -1), (1, 0, 0), (-1, 0, 0), (0, 1, 0), (0, -1, 0)) { bdot(v, R: R) }
  let nm(v, t, a, p: 0.1) = content(bP(v, R: R), anchor: a, padding: p, lab(size: 9pt, fill: c.blue, t))
  nm((0, 0, 1), ket(0), "south-east")
  nm((0, 0, -1), ket(1), "north-east")
  nm((1, 0, 0), ket($+$), "north-west")
  nm((-1, 0, 0), ket($-$), "south-west")
  content((R + 0.06, bP((0, 1, 0), R: R).at(1)), anchor: "west", lab(size: 9pt, fill: c.blue, ket($+ii$)))
  content((-R - 0.06, bP((0, -1, 0), R: R).at(1)), anchor: "east", lab(size: 9pt, fill: c.blue, ket($-ii$)))
  // 右に、北極・赤道・南極の読み方
  let note(y, p, t) = {
    line(p, (3.0, y), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
    content((3.08, y), anchor: "west", lab(size: 8.5pt, t))
  }
  note(1.7, (0.12, bP((0, 0, 1), R: R).at(1) + 0.02), [北極：0・1で測ると、必ず 0])
  note(-0.85, (1.06, -0.55), [点線の輪（赤道）：0と1が半々])
  note(-1.7, (0.12, bP((0, 0, -1), R: R).at(1) - 0.02), [南極：0・1で測ると、必ず 1])
})

// 図1.2：状態の矢印と測る向きのなす角 Θ と、「その向き」と出る割合 cos²(Θ/2)
#let P12(t) = calc.pow(calc.cos(t * calc.pi / 360), 2)
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.056
  let sy = 1.75
  xy-axes(x0: 0, x1: 180, y0: 0, y1: 1, sx: sx, sy: sy, xt: (0, 60, 90, 120, 180), yt: (0.5, 1), xl: [$Theta$（度）], yl: [割合])
  fplot(P12, 0, 180, sx: sx, sy: sy, stroke: 1.4pt + c.blue)
  for (t, nm, a) in ((0, [$1$], "south-west"), (60, [$3 \/ 4$], "south-west"), (90, [$1 \/ 2$], "south-west"), (120, [$1 \/ 4$], "south-west"), (180, [$0$], "south")) {
    line((t * sx, 0), (t * sx, P12(t) * sy), stroke: (paint: c.line, thickness: 0.5pt, dash: "dashed"))
    circle((t * sx, P12(t) * sy), radius: 0.07, fill: c.blue, stroke: none)
    content((t * sx, P12(t) * sy), anchor: a, padding: 0.1, lab(size: 9pt, fill: c.blue, nm))
  }
  // 軸の下に、状態の矢印（橙）と測る向き（灰）の小さな絵
  for t in (0, 60, 90, 120, 180) {
    let (px, py) = (t * sx, -1.15)
    let r = 0.44
    circle((px, py), radius: r, stroke: 0.5pt + c.line, fill: white)
    arr((px, py), (px, py + r + 0.12), color: c.sub, w: 2.4pt, s: 0.5)
    arr((px, py), (px + r * calc.sin(t * 1deg), py + r * calc.cos(t * 1deg)), color: c.orange, w: 1.3pt, s: 0.5)
  }
  content((180 * sx + 0.62, -0.95), anchor: "west", lab(size: 8pt, fill: c.sub)[灰：測る向き])
  content((180 * sx + 0.62, -1.35), anchor: "west", lab(size: 8pt, fill: c.orange)[橙：状態の矢印])
})

// 図1.3：H を2回。測らなければ必ず 0、あいだで測ると半々。同じかき混ぜを2回したコインは、半々のまま
#let fig13 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let ys = (0, -1.25, -2.55)
  let bars(y, p0, a, b) = {
    let x = 9.75
    for (k, (t, p)) in ((a, p0), (b, 1 - p0)).enumerate() {
      let yy = y + 0.21 - 0.42 * k
      content((x - 0.1, yy), anchor: "east", lab(size: 8.5pt, t))
      rect((x, yy - 0.13), (x + 2.0, yy + 0.13), stroke: 0.4pt + c.line, fill: white)
      if p > 0 { rect((x, yy - 0.13), (x + 2.0 * p, yy + 0.13), fill: c.blue-l, stroke: 0.6pt + c.blue) }
      content((x + 2.1, yy), anchor: "west", lab(size: 8.5pt, if p == 1 [必ず] else if p == 0 [出ない] else [$1 \/ 2$]))
    }
  }
  content((9.75 + 1.0, 0.62), anchor: "south", lab(size: 8pt, fill: c.sub)[さいごに測った割合])
  // 上：測らずに2回
  let y = ys.at(0)
  content((2.1, y), anchor: "east", lab(size: 8.5pt)[あいだで測らない])
  content((2.85, y), anchor: "east", lab(size: 9pt, ket(0)))
  qwire(2.95, 7.9, y)
  gate(3.8, y, [$H$])
  gate(6.75, y, [$H$])
  content((5.2, y + 0.1), anchor: "south", lab(size: 9pt, fill: c.blue, ket($+$)))
  meter(7.9, y)
  bars(y, 1, [0], [1])
  // 中：あいだで測る
  let y = ys.at(1)
  content((2.1, y), anchor: "east", lab(size: 8.5pt)[あいだで測る])
  content((2.85, y), anchor: "east", lab(size: 9pt, ket(0)))
  qwire(2.95, 7.9, y)
  gate(3.8, y, [$H$])
  meter(4.75, y, col: c.red)
  content((5.76, y + 0.1), anchor: "south", lab(size: 9pt, fill: c.blue)[#ket(0)か#ket(1)])
  gate(6.75, y, [$H$])
  meter(7.9, y)
  bars(y, 0.5, [0], [1])
  // 下：コイン
  line((0, (ys.at(1) + ys.at(2)) / 2), (12.8, (ys.at(1) + ys.at(2)) / 2), stroke: (paint: c.line, thickness: 0.5pt, dash: "dashed"))
  let y = ys.at(2)
  content((2.1, y), anchor: "east", lab(size: 8.5pt)[コイン])
  content((2.85, y), anchor: "east", lab(size: 8.5pt)[表])
  qwire(2.95, 7.9, y, col: c.sub)
  gate(3.8, y, [混ぜる], w: 1.0, size: 8pt)
  gate(6.75, y, [混ぜる], w: 1.0, size: 8pt)
  content((5.27, y + 0.1), anchor: "south", lab(size: 8pt, fill: c.sub)[表か裏])
  gate(8.0, y, [見る], w: 0.75, size: 8pt)
  bars(y, 0.5, [表], [裏])
})

// ── 第2章 ─────────────────────────────────────────────
// 図2.1：左は CNOT の4つの入力の行き先。右は、H と CNOT でベル状態をつくる流れ
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // 左：表
  content((1.55, 0.72), anchor: "south", lab(size: 8.5pt)[CNOT のはたらき])
  for (k, (a, b, f)) in (($00$, $00$, false), ($01$, $01$, false), ($10$, $11$, true), ($11$, $10$, true)).enumerate() {
    let y = 0.35 - 0.48 * k
    content((0.55, y), lab(size: 9.5pt, ket(a)))
    arr((1.0, y), (2.05, y), color: if f { c.red } else { c.sub }, w: 0.9pt)
    content((2.5, y), lab(size: 9.5pt, fill: if f { c.red } else { c.ink }, ket(b)))
    if f { content((2.95, y), anchor: "west", lab(size: 8pt, fill: c.red)[裏返る]) }
  }
  // 右：回路
  let x0 = 6.2
  let (y1, y2) = (0.15, -0.95)
  content((x0 + 2.6, 0.72), anchor: "south", lab(size: 8.5pt)[ベル状態をつくる])
  qwire(x0, x0 + 4.6, y1)
  qwire(x0, x0 + 4.6, y2)
  content((x0 - 0.08, y1), anchor: "east", lab(size: 9pt, ket(0)))
  content((x0 - 0.08, y2), anchor: "east", lab(size: 9pt, ket(0)))
  gate(x0 + 0.9, y1, [$H$])
  cnot(x0 + 3.2, y1, y2)
  line((x0 + 4.72, y1 + 0.15), (x0 + 4.84, y1 + 0.15), (x0 + 4.84, y2 - 0.15), (x0 + 4.72, y2 - 0.15), stroke: 0.6pt + c.ink)
  content((x0 + 4.95, (y1 + y2) / 2), anchor: "west", lab(size: 9pt, fill: c.orange, ket($Phi^+$)))
  for (x, t) in ((2.05, [00 と 10]), (4.05, [00 と 11])) {
    line((x0 + x, y1 + 0.25), (x0 + x, y2 - 0.25), stroke: (paint: c.line, thickness: 0.6pt, dash: "dashed"))
    content((x0 + x, y2 - 0.32), anchor: "north", lab(size: 8pt, fill: c.blue)[#t])
  }
})

// 図2.2：ベル状態と「00 か 11 の半々の箱」を、0・1 と ± で測ったときの、結果の組の割合（色は本編 図3.2 と同じ青）
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sy = 1.7
  let la = ([00], [01], [10], [11])
  let lb = ([$+ +$], [$+ -$], [$- +$], [$- -$])
  let panels = (
    (0, 0, la, (0.5, 0, 0, 0.5)), (1, 0, lb, (0.5, 0, 0, 0.5)),
    (0, 1, la, (0.5, 0, 0, 0.5)), (1, 1, lb, (0.25, 0.25, 0.25, 0.25)),
  )
  let (px, py) = (4.7, 1.95)
  for (cx, t) in ((0, [2つとも 0・1 で測る]), (1, [2つとも $plus.minus$ で測る])) {
    content((cx * px + 1.75, 1.12), anchor: "south", lab(size: 8.5pt, t))
  }
  for (ry, t) in ((0, [ベル状態]), (1, [00 か 11 の\ 半々の箱])) {
    content((-0.75, -ry * py + 0.42), anchor: "east", lab(size: 8.5pt, w: 1.9cm, t))
  }
  for (cx, ry, labels, ps) in panels {
    let (x0, y0) = (cx * px, -ry * py)
    line((x0, y0), (x0 + 3.5, y0), stroke: 0.5pt + c.sub)
    line((x0, y0), (x0, y0 + 0.6 * sy), stroke: 0.5pt + c.sub)
    for (yv, yt) in ((0.25, [$1 \/ 4$]), (0.5, [$1 \/ 2$])) {
      line((x0 - 0.05, y0 + yv * sy), (x0 + 0.05, y0 + yv * sy), stroke: 0.5pt + c.sub)
      content((x0 - 0.1, y0 + yv * sy), anchor: "east", lab(size: 8pt, fill: c.sub, yt))
    }
    for (j, (l, p)) in labels.zip(ps).enumerate() {
      let xc = x0 + 0.5 + j * 0.85
      if p > 0 { rect((xc - 0.25, y0), (xc + 0.25, y0 + p * sy), fill: c.blue-l, stroke: 0.7pt + c.blue) }
      content((xc, y0 - 0.08), anchor: "north", lab(size: 8.5pt, l))
    }
  }
  content((px + 3.65, 0.42), anchor: "west", lab(size: 8.5pt)[必ずそろう])
  content((px + 3.65, -py + 0.42), anchor: "west", lab(size: 8.5pt, fill: c.red, w: 1.6cm)[そろうのは\ 半分だけ])
})

// 図2.3　上はベル基底での測定、下は片側の測定。確率の棒は共通の縮尺。
#let fig23 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for (y, title, col, bits) in ((2.48, [全体], c.orange, [0ビット]), (0, [片側], c.green, [1ビット])) {
    content((0, y), lab(fill: col, title))
    content((11.22, y), lab(fill: col, bits))
    if y > 0 {
      rect((0.92, y - 0.63), (4.27, y + 0.63), radius: 0.14, stroke: 0.9pt + col, fill: c.orange-l)
      content((2.59, y), lab()[ベル状態 $ket(Phi^+)$])
    } else {
      group({
        translate((2.59, y))
        bsphere(R: 0.88, axis: false)
        for q in ((0, 0, 1), (1, 0, 0)) {
          let v = q.map(t => -t)
          line(bP(q, R: 0.88), bP(v, R: 0.88), stroke: (paint: c.green, thickness: 0.7pt, dash: "dashed"))
          bdot(q, R: 0.88)
          bdot(v, R: 0.88)
        }
        circle((0, 0), radius: 0.115, fill: c.green, stroke: none)
      })
    }
    let labels = if y > 0 { ([$Phi^+$], [$Phi^-$], [$Psi^+$], [$Psi^-$]) } else { ([0], [1]) }
    let vals = if y > 0 { (1, 0, 0, 0) } else { (0.5, 0.5) }
    let base = y - 0.57
    line((5.02, base), (9.69, base), stroke: 0.65pt + c.sub)
    for (j, v) in vals.enumerate() {
      let x = 5.04 + (j + 0.5) * 4.6 / vals.len()
      if v > 0 { rect((x - 0.29, base), (x + 0.29, base + 1.28 * v), fill: col, stroke: none) }
      content((x, base - 0.31), lab(size: 8pt, labels.at(j)))
      content((x, base + 1.28 * v + 0.27), lab(size: 8pt, fill: col, if v == 0.5 [1/2] else [#v]))
    }
  }
  arr((2.59, 1.7), (2.59, 1.04), color: c.green, s: 0.46)
  content((7.35, 3.92), lab()[測定結果の確率])
  content((11.22, 3.92), lab()[わからなさ])
})

// ── 第3章 ─────────────────────────────────────────────
// 図3.1：テレポーテーションの流れ。上がアリス、下がボブ。時間は左から右
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (ya, yb) = (0, -2.35)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  let st = (paint: c.sub, thickness: 0.9pt)
  rect((-0.1, -1.05), (13.3, 1.0), radius: 0.12, fill: c.gray-l, stroke: none)
  rect((-0.1, -3.1), (13.3, -1.65), radius: 0.12, fill: c.gray-l, stroke: none)
  content((0.05, 0.9), anchor: "north-west", text(size: 9pt, weight: "bold", fill: c.blue)[アリス])
  content((0.05, -1.75), anchor: "north-west", text(size: 9pt, weight: "bold", fill: c.blue)[ボブ])
  // 送りたい量子ビット
  circle((2.6, 0.45), radius: 0.2, fill: c.orange, stroke: none)
  content((2.9, 0.45), anchor: "west", lab(size: 8.5pt, fill: c.orange)[送りたい状態])
  // ベル状態の片方ずつ
  circle((2.6, -0.5), radius: 0.2, fill: c.green, stroke: none)
  content((2.9, -0.5), anchor: "west", lab(size: 8.5pt, fill: c.green)[ベル状態の片方])
  circle((2.6, yb), radius: 0.2, fill: c.green, stroke: none)
  content((2.9, yb), anchor: "west", lab(size: 8.5pt, fill: c.green)[もう片方])
  line((2.6, -0.74), (2.6, yb + 0.24), stroke: (paint: c.green, thickness: 1.1pt, dash: "dashed"))
  // 関係だけを測る
  line((5.2, -0.02), (6.15, -0.02), stroke: st, mark: mk)
  rect((6.2, -0.55), (8.8, 0.55), radius: 0.08, fill: white, stroke: 0.9pt + c.ink)
  content((7.5, 0), two([2つの関係だけを], [測る], size: 8.5pt))
  // 電話
  line((8.88, 0), (10.35, 0), (10.35, yb + 0.6), stroke: (paint: c.red, thickness: 1.2pt), mark: (end: "stealth", fill: c.red, scale: 0.55))
  content((10.5, -0.5), anchor: "west", lab(size: 8.5pt, fill: c.red)[2ビットを電話で])
  // 直す
  line((4.55, yb), (9.05, yb), stroke: st, mark: mk)
  rect((9.15, yb - 0.5), (11.55, yb + 0.5), radius: 0.08, fill: white, stroke: 0.9pt + c.ink)
  content((10.35, yb), two([4通りの], [直し方のどれか], size: 8.5pt))
  line((11.62, yb), (12.3, yb), stroke: st, mark: mk)
  circle((12.65, yb), radius: 0.2, fill: c.orange, stroke: none)
})

// 図3.2：知らせが届く前のボブの、4つの可能性（本編 図6.2 と同じ向き）。平均は、まん中
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.55
  bsphere(R: R)
  let r0 = (-0.22, 0.47, 0.86)
  let l = calc.sqrt(r0.map(t => t * t).sum())
  let r = r0.map(t => t / l)
  let vs = (
    (r, [送りたい状態のまま], c.orange, "south-west"),
    ((-r.at(0), -r.at(1), r.at(2)), [$Z$ がかかった状態], c.blue, "south-east"),
    ((r.at(0), -r.at(1), -r.at(2)), [$X$ がかかった状態], c.blue, "north-east"),
    ((-r.at(0), r.at(1), -r.at(2)), [両方がかかった状態], c.blue, "north-west"),
  )
  for (v, t, col, an) in vs {
    bvec(v, R: R, col: col, w: 1.3pt)
    let p = bP(v, R: R)
    let q = calc.sqrt(p.at(0) * p.at(0) + p.at(1) * p.at(1))
    content((p.at(0) / q * (R + 0.08), p.at(1) / q * (R + 0.08)), anchor: an, lab(size: 8.5pt, fill: col, t))
  }
  circle((0, 0), radius: 0.09, fill: c.green, stroke: none)
  line((0.12, 0), (2.2, 0), stroke: (paint: c.green, thickness: 0.5pt))
  content((2.25, 0), anchor: "west", lab(size: 8.5pt, fill: c.green)[4つの平均])
})

// 図3.3：写す機械（CNOT）に、|0⟩、|1⟩、|+⟩ を入れる
#let fig33 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let rows = (
    (ket(0), [#ket(0)#ket(0)], [写せた], false),
    (ket(1), [#ket(1)#ket(1)], [写せた], false),
    (ket($+$), ket($Phi^+$), [もつれた状態。#ket($+$)#ket($+$) ではない], true),
  )
  rect((2.6, -1.5), (5.0, 0.3), radius: 0.12, fill: c.gray-l, stroke: 0.9pt + c.sub)
  content((3.8, -0.6), two([#ket(0)と#ket(1)を], [写す機械], size: 8.5pt))
  for (k, (a, b, t, bad)) in rows.enumerate() {
    let y = 0 - 0.6 * k
    let col = if bad { c.red } else { c.ink }
    content((1.3, y), lab(size: 9.5pt, a))
    arr((1.65, y), (2.5, y), color: c.sub)
    arr((5.1, y), (5.95, y), color: c.sub)
    content((6.05, y), anchor: "west", lab(size: 9.5pt, fill: col, b))
    content((7.3, y), anchor: "west", lab(size: 8.5pt, fill: col, t))
  }
})

// 図3.4：イブが途中で測ってつくり直すとき。アリスとボブの向きが同じ位置だけを見る（例：アリスが |+⟩ を送る）
#let fig34 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.9pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  for (x, t) in ((1.0, [アリスが送る]), (4.3, [イブが測って、つくり直す]), (9.0, [ボブが、横で測る])) {
    content((x, 1.05), lab(size: 8.5pt, fill: c.sub, t))
  }
  circle((1.0, -0.75), radius: 0.36, fill: c.orange-l, stroke: 0.9pt + c.orange)
  content((1.0, -0.75), lab(size: 9pt, ket($+$)))
  for (y, t, s, r) in ((0.15, [横で測る], ket($+$), none), (-1.65, [縦で測る], [#ket(0)か#ket(1)], 1)) {
    line((1.45, -0.75 + (y + 0.75) * 0.28), (3.0, y), stroke: st, mark: mk)
    content((2.1, y * 0.5 - 0.375 + (if y > -0.75 { 0.36 } else { -0.36 })), lab(size: 8.5pt)[$1 \/ 2$])
    rect((3.1, y - 0.27), (4.7, y + 0.27), radius: 0.06, fill: white, stroke: 0.8pt + c.ink)
    content((3.9, y), lab(size: 8.5pt, t))
    line((4.75, y), (5.35, y), stroke: st, mark: mk)
    content((5.45, y), anchor: "west", lab(size: 9pt, fill: c.blue, s))
  }
  line((6.05, 0.15), (8.1, 0.15), stroke: st, mark: mk)
  content((8.2, 0.15), anchor: "west", lab(size: 8.5pt)[必ず一致する])
  line((6.95, -1.6), (8.1, -1.2), stroke: st, mark: mk)
  line((6.95, -1.7), (8.1, -2.1), stroke: st, mark: mk)
  content((7.45, -1.18), lab(size: 8.5pt)[$1 \/ 2$])
  content((7.45, -2.14), lab(size: 8.5pt)[$1 \/ 2$])
  content((8.2, -1.2), anchor: "west", lab(size: 8.5pt)[たまたま一致する])
  content((8.2, -2.1), anchor: "west", text(size: 8.5pt, weight: "bold", fill: c.red)[食いちがう：$1 \/ 2 times 1 \/ 2 = 1 \/ 4$])
})

// ── 第4章 ─────────────────────────────────────────────
// 図4.1：4つの候補の係数。当たり（3番目）だけ符号を変え、平均 1/4 のまわりで折り返すと、当たり 1、外れ 0
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sy = 1.5
  let bw = 0.42
  let stages = (
    ([① 全部を同じだけ], (0.5, 0.5, 0.5, 0.5), none),
    ([② 当たりだけ、符号を変える], (0.5, 0.5, -0.5, 0.5), 0.25),
    ([③ 平均のまわりで折り返す], (0, 0, 1, 0), 0.25),
  )
  let sp = 4.7
  for (k, (title, amps, mean)) in stages.enumerate() {
    let x0 = k * sp
    line((x0 - 0.1, 0), (x0 + 3.1, 0), stroke: 0.6pt + c.sub)
    for (j, a) in amps.enumerate() {
      let xc = x0 + 0.42 + j * 0.72
      let col = if j == 2 { c.red } else { c.blue }
      if a != 0 { rect((xc - bw / 2, 0), (xc + bw / 2, a * sy), fill: if j == 2 { c.red-l } else { c.blue-l }, stroke: 0.8pt + col) }
      let t = if a == 0.5 { $1 \/ 2$ } else if a == -0.5 { $-1 \/ 2$ } else if a == 1 { $1$ } else { $0$ }
      content((xc, calc.max(a, 0) * sy + 0.07), anchor: "south", lab(size: 8.5pt, fill: col, if a < 0 { [] } else { t }))
      if a < 0 { content((xc, a * sy - 0.07), anchor: "north", lab(size: 8.5pt, fill: col, t)) }
    }
    if mean != none {
      line((x0 - 0.1, mean * sy), (x0 + 3.1, mean * sy), stroke: (paint: c.green, thickness: 0.9pt, dash: "dashed"))
      content((x0 + 3.14, mean * sy), anchor: "west", lab(size: 8pt, fill: c.green)[平均])
    }
    content((x0 + 1.5, -1.45), lab(size: 8.5pt, title))
  }
  content((0.42 + 2 * 0.72, -0.1), anchor: "north", lab(size: 8pt, fill: c.red)[当たり])
  for k in (0, 1) { arr((k * sp + 3.4 + k * 0.45, 0.95 * sy), (k * sp + 4.2 + k * 0.3, 0.95 * sy), color: c.sub, w: 1pt) }
})

// 図4.2：左は N = 64 で k 回くり返したあとの当たりの確率 sin²((2k+1)θ)（本編 図8.2 と同じ）。右は、当たりの向きへ回っていく矢印（1回ごとに 2θ）
#let th42 = calc.asin(1 / 8)
#let P42(k) = calc.pow(calc.sin((2 * k + 1) * th42), 2)
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.42
  let sy = 2.1
  xy-axes(x0: 0, x1: 16, y0: 0, y1: 1, sx: sx, sy: sy, xt: (0, 6, 12), yt: (0.5, 1), xl: [回数 $k$], yl: [当たりの確率])
  fplot(P42, 0, 16, sx: sx, sy: sy, n: 160, stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  for k in range(0, 17) {
    circle((k * sx, P42(k) * sy), radius: 0.07, fill: if k == 6 { c.red } else { c.blue }, stroke: none)
  }
  content((6 * sx, P42(6) * sy + 0.08), anchor: "south", lab(size: 8.5pt, fill: c.red)[6回])
  content((8.6 * sx, 0.82 * sy), anchor: "west", lab(size: 8.5pt, fill: c.blue)[続けすぎると下がる])
  // 右：回る矢印
  group({
    translate((9.6, 0))
    let L = 2.1
    line((0, 0), (L + 0.35, 0), stroke: 0.5pt + c.sub)
    line((0, 0), (0, L + 0.35), stroke: 0.5pt + c.sub)
    content((L + 0.3, -0.1), anchor: "north", lab(size: 8.5pt)[外れ])
    content((0.05, L + 0.38), anchor: "south-west", lab(size: 8.5pt, fill: c.red)[当たり])
    for k in range(0, 7) {
      let a = (2 * k + 1) * th42
      let col = if k == 0 { c.blue } else if k == 6 { c.red } else { c.sub }
      line((0, 0), (L * calc.cos(a), L * calc.sin(a)), stroke: (paint: col, thickness: if k in (0, 6) { 1.5pt } else { 0.6pt }), mark: (end: ">", fill: col, scale: 0.45))
    }
    content((L * calc.cos(th42) + 0.06, L * calc.sin(th42) + 0.02), anchor: "west", lab(size: 8.5pt, fill: c.blue)[はじめ])
    let a5 = 7 * th42
    content((L * calc.cos(a5) + 0.12, L * calc.sin(a5) + 0.1), anchor: "west", lab(size: 8.5pt, fill: c.sub)[1回ごとに、同じ角])
    content((L * calc.cos(13 * th42) - 0.1, L * calc.sin(13 * th42) - 0.05), anchor: "east", lab(size: 8.5pt, fill: c.red)[6回])
  })
})

// ── 第5章 ─────────────────────────────────────────────
// 図5.1、図5.2：|1⟩ + |5⟩ + |9⟩ + |13⟩ に量子フーリエ変換をかける。
#let chain51(y, o, L, col) = {
  import cetz.draw: *
  let p = o
  for x in (1, 5, 9, 13) {
    let a = 2 * calc.pi * x * y / 16
    let q = (p.at(0) + L * calc.cos(a), p.at(1) + L * calc.sin(a))
    line(p, q, stroke: 1.5pt + col, mark: (end: ">", fill: col, scale: 0.5))
    p = q
  }
}
#let bars51(ox, oy, probs, col, name, sx: 0.36, sy: 3.4) = {
  import cetz.draw: *
  line((ox - 0.1, oy), (ox + 16 * sx + 0.05, oy), stroke: 0.5pt + c.sub)
  for (i, p) in probs.enumerate() {
    let xc = ox + (i + 0.5) * sx
    if p > 0 {
      rect((xc - 0.11, oy), (xc + 0.11, oy + p * sy), fill: col.transparentize(60%), stroke: 0.7pt + col)
      content((xc, oy - 0.07), anchor: "north", lab(size: 8.5pt)[#i])
    } else {
      line((xc, oy), (xc, oy - 0.05), stroke: 0.4pt + c.line)
    }
  }
  content((ox - 0.15, oy + 0.25 * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$1 \/ 4$])
  content((ox + 8 * sx, oy - 0.62), lab(size: 8.5pt, name))
}
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // 図5.1　矢印の足し算
  let yb = 0
  content((0.35, yb + 1.95), anchor: "west", lab(size: 8.5pt)[$y = 4$ の4本])
  chain51(4, (1.3, yb), 0.42, c.red)
  content((1.6, yb + 0.85), anchor: "west", two([全部が同じ向き。], [長さは4本分], size: 8.5pt, al: left))
  content((7.75, yb + 1.95), anchor: "west", lab(size: 8.5pt)[$y = 1$ の4本])
  chain51(1, (8.75, yb + 0.25), 0.95, c.blue)
  content((10.1, yb + 0.85), anchor: "west", two([4分の1回転ずつ回り、], [輪になって0], size: 8.5pt, al: left))
})

// 図5.2　変換の前後で測った確率
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  bars51(0, 0, range(16).map(x => if calc.rem(x, 4) == 1 { 0.25 } else { 0 }), c.blue, [かける前：番号 $x$ は4つおき])
  bars51(7.4, 0, range(16).map(y => if calc.rem(y, 4) == 0 { 0.25 } else { 0 }), c.red, [かけたあと：$y = 0, 4, 8, 12$ だけ])
  arr((6.05, 0.42), (6.85, 0.42), color: c.sub, w: 1pt)
})

// ── 第6章 ─────────────────────────────────────────────
// 図6.1：左は、位相が薄まるときの球の上の点の動き（縦の成分はそのまま、軸へ縮む）。右は 0.995^N（cos 0.1 の N 乗）
#let g61(N) = calc.pow(calc.cos(0.1), N)
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.4
  group({
    translate((0, 0.95))
    bsphere(R: R)
    line(bP((0, 0, -1), R: R), bP((0, 0, 1), R: R), stroke: 0.9pt + c.sub)
    for (v, k) in (((0, 1, 0), 0.06), ((0, 0.866, 0.5), 0.06)) {
      let (a, b) = (v.at(1), v.at(2))
      line(bP((0, a, b), R: R), bP((0, k, b), R: R), stroke: (paint: c.red, thickness: 1.2pt, dash: "dashed"), mark: (end: ">", fill: c.red, scale: 0.45))
      bdot(v, R: R, col: c.orange, r: 0.075)
    }
    circle((0, 0), radius: 0.07, fill: c.green, stroke: none)
    content((-0.1, bP((0, 0, 1), R: R).at(1) + 0.08), anchor: "south-east", lab(size: 9pt, fill: c.blue, ket(0)))
    content((-0.1, bP((0, 0, -1), R: R).at(1) - 0.08), anchor: "north-east", lab(size: 9pt, fill: c.blue, ket(1)))
    content((R + 0.12, bP((0, 1, 0), R: R).at(1)), anchor: "west", two([軸のほうへ], [縮む], col: c.red, al: left))
  })
  group({
    translate((5.2, 0))
    let sx = 0.0118
    let sy = 2.0
    xy-axes(x0: 0, x1: 500, y0: 0, y1: 1, sx: sx, sy: sy, xt: (0, 100, 200, 300, 400, 500), yt: (0.5, 1), xl: [粒子の数], yl: [残った割合])
    fplot(g61, 0, 500, sx: sx, sy: sy, n: 160, stroke: 1.3pt + c.red)
    for (N, t, a, d) in ((1, [1個：0.995倍], "west", (0.12, 0.08)), (100, [100個：0.61倍], "west", (0.1, 0.1)), (500, [500個：0.08倍], "south", (-0.35, 0.3))) {
      circle((N * sx, g61(N) * sy), radius: 0.07, fill: c.red, stroke: none)
      content((N * sx + d.at(0), g61(N) * sy + d.at(1)), anchor: a, lab(size: 8.5pt, t))
    }
  })
})

// 図6.2：3個に広げた状態の、裏返りの4通りと、2つの質問の答え
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  content((1.0, 0.78), lab(size: 8.5pt, fill: c.sub)[誤り])
  content((4.23, 0.78), lab(size: 8.5pt, fill: c.sub)[3個の状態の、2つの項])
  for (x, t) in ((8.2, [1個目と2個目]), (10.9, [2個目と3個目])) {
    content((x, 0.78), lab(size: 8.5pt, fill: c.sub, t))
  }
  let rows = (([なし], 0), ([1個目が裏返る], 1), ([2個目が裏返る], 2), ([3個目が裏返る], 3))
  for (k, (t, e)) in rows.enumerate() {
    let y = -0.62 * k + 0.1
    if calc.even(k) { rect((-0.35, y - 0.31), (12.4, y + 0.31), fill: c.gray-l, stroke: none) }
    content((1.0, y), lab(size: 8.5pt, t))
    for s in (0, 1) {
      for j in (1, 2, 3) {
        let v = if j == e { 1 - s } else { s }
        let x = 2.75 + s * 1.95 + (j - 1) * 0.5
        circle((x, y), radius: 0.2, fill: if j == e { c.red-l } else { white }, stroke: (paint: if j == e { c.red } else { c.sub }, thickness: if j == e { 1.2pt } else { 0.6pt }))
        content((x, y), lab(size: 8.5pt, fill: if j == e { c.red } else { c.ink })[#v])
      }
    }
    content((4.23, y), lab(size: 8.5pt)[と])
    for (x, dif) in ((8.2, e in (1, 2)), (10.9, e in (2, 3))) {
      content((x, y), text(size: 9pt, weight: if dif { "bold" } else { "regular" }, fill: if dif { c.red } else { c.ink }, if dif [違う] else [同じ]))
    }
  }
})
