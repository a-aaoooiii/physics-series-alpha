// 読み物 第37巻の図（CeTZ）
// 曲線はすべて式から描く。式と、図に書いた数は checks/check_r37.py で確かめる。
// 色の意味（巻を通して同じ）：上向き＝青、下向き＝橙、向きの境＝赤。
//   温度：T_c より下（そろう側）＝紫、T_c と臨界点＝緑、T_c より上＝灰。平均場近似などの比べる線は灰か黒の、線の種類で分ける。
//   （本編 第37巻は、温度に青・緑・橙を使う。読み物では上向き・下向きの青・橙と重なるので、温度の色を分けた。）
// 配置の絵のデータは、本編 第37巻の図3.1・6.2・10.1 と同じもの。1列の鎖（図2.3）は checks/check_r37.py の chain()、
// 三角格子（図5.3）は checks/tri_r37.c で作った。
// 章のファイルからは、使う図の名前だけを import する（companion.typ の部品を上書きしないように）。

#import "@preview/cetz:0.5.3"
#import "/template/common/physics.typ": c
#import "/template/common/figs.typ": arr, curve, lab, xy-axes, fplot

#let hot = c.sub      // T > T_c
#let crit = c.green   // T = T_c、臨界点
#let cold = c.purple  // T < T_c
#let ax-st = (paint: c.sub, thickness: 0.6pt)
#let ax-mk = (end: "stealth", fill: c.sub, scale: 0.45)

// 磁気モーメント1つの矢印（s = 1 なら上向き・青、−1 なら下向き・橙）
#let spin(x, y, s, h: 0.2, w: 1.0pt, col: auto) = {
  let k = if col == auto { if s > 0 { c.blue } else { c.orange } } else { col }
  cetz.draw.line((x, y - h * s), (x, y + h * s), stroke: (paint: k, thickness: w), mark: (end: "stealth", fill: k, scale: 0.4))
}

// ── 見取り図（はじめに 図0.1、おわりに 図0.2）─────────────────
// route: true のとき、この巻でたどった道を、章の番号つきの太い線で重ねる
#let map-draw(route: false) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let hw = 1.3
  let hh = 0.52
  let node(p, body, col, fc, w: hw) = {
    rect((p.at(0) - w, p.at(1) - hh), (p.at(0) + w, p.at(1) + hh), radius: 0.12, fill: fc, stroke: (paint: col, thickness: 1pt))
    content(p, align(center, par(leading: 0.45em, justify: false, first-line-indent: 0em, text(size: 9pt, weight: "bold", fill: col, body))))
  }
  let (x1, x2, x3) = (0, 5.35, 10.7)
  let (y1, y2, y3) = (2.75, 0, -2.75)
  let A = (x1, y1)
  let S = (x2, y1)
  let J = (x1, y2)
  let M = (x2, y2)
  let F = (x3, y2)
  let N = (x1, y3)
  let T = (x3, y3)
  let P = (x2 + 1.75, y3)
  let U = (x2 - 1.75, y3)
  let st = (paint: c.sub, thickness: 0.8pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  let g = 0.08
  if route {
    let rt = (paint: c.purple.transparentize(45%), thickness: 5pt, cap: "round")
    line((x1 + hw, y1), (x2 - hw, y1), stroke: rt)
    line((x1, y1 - hh), (x1, y2 + hh), stroke: rt)
    line((x1, y2 - hh), (x1, y3 + hh), stroke: rt)
    line((x1 + hw, y2), (x2 - hw, y2), stroke: rt)
    line((x2 - 0.55, y2 + hh), (x2 - 0.55, y2 + hh + 0.55), (x2 + 0.55, y2 + hh + 0.55), (x2 + 0.55, y2 + hh), stroke: rt)
    line((x2 + hw, y2), (x3 - hw, y2), stroke: rt)
    line((x3, y2 - hh), (x3, y3 + hh), stroke: rt)
    line((x3 - hw, y3), (P.at(0) + 0.85, y3), stroke: rt)
    line((P.at(0) - 0.85, y3), (U.at(0) + 1.3, y3), stroke: rt)
  }
  node(A, [影響し合わない\ 粒の集まり], c.sub, c.gray-l)
  node(S, [なめらかな\ 変化だけ], c.sub, c.gray-l)
  node(J, [隣どうしの\ 決まり $J$], c.ink, white)
  node(M, [全体のそろい\ （秩序変数 $m$）], cold, c.purple-l)
  node(F, [谷の形 $f(m)$], cold, c.purple-l)
  node(N, [1列の鎖は\ そろわない], c.sub, c.gray-l)
  node(T, [1次転移と\ 2次転移], cold, c.purple-l)
  node(P, [臨界点], crit, c.green-l, w: 0.85)
  node(U, [臨界指数と\ 普遍性], crit, c.green-l)
  let l(p, body, a: "south") = content(p, anchor: a, lab(size: 8pt)[#body])
  let l2(p, body, a: "south") = content(p, anchor: a, align(center, par(leading: 0.4em, justify: false, first-line-indent: 0em, text(size: 8pt, body))))
  line((x1 + hw + g, y1), (x2 - hw - g, y1), stroke: st, mark: mk)
  l(((x1 + x2) / 2, y1 + 0.12), [影響が熱にくらべて])
  l(((x1 + x2) / 2, y1 - 0.12), [弱いうちは], a: "north")
  line((x1, y1 - hh - g), (x1, y2 + hh + g), stroke: st, mark: mk)
  l((x1 + 0.14, (y1 + y2) / 2), [隣とのつながりを入れる], a: "west")
  line((x1, y2 - hh - g), (x1, y3 + hh + g), stroke: st, mark: mk)
  l((x1 + 0.14, (y2 + y3) / 2), [1列に並べる], a: "west")
  line((x1 + hw + g, y2), (x2 - hw - g, y2), stroke: st, mark: mk)
  l(((x1 + x2) / 2, y2 + 0.12), [面や立体に並べ、])
  l(((x1 + x2) / 2, y2 - 0.12), [十分に冷やす], a: "north")
  line((x2 - 0.55, y2 + hh + g), (x2 - 0.55, y2 + hh + 0.55), (x2 + 0.55, y2 + hh + 0.55), (x2 + 0.55, y2 + hh + g), stroke: st, mark: mk)
  l((x2 + 0.7, y2 + hh + 0.62), [まわりがそろうほど、自分もそろう], a: "west")
  line((x2 + hw + g, y2), (x3 - hw - g, y2), stroke: st, mark: mk)
  l(((x2 + x3) / 2, y2 + 0.12), [$m$ を横軸にして])
  l(((x2 + x3) / 2, y2 - 0.12), [谷の図を描く], a: "north")
  line((x3, y2 - hh - g), (x3, y3 + hh + g), stroke: st, mark: mk)
  l((x3 - 0.14, (y2 + y3) / 2), [離れた谷へ乗りかわるか、谷が分かれるか], a: "east")
  line((x3 - hw - g, y3), (P.at(0) + 0.85 + g, y3), stroke: st, mark: mk)
  l2(((x3 - hw + P.at(0) + 0.85) / 2, y3 - 0.12), [線の\ 終わり], a: "north")
  line((P.at(0) - 0.85 - g, y3), (U.at(0) + hw + g, y3), stroke: st, mark: mk)
  l2(((P.at(0) - 0.85 + U.at(0) + hw) / 2, y3 - 0.62), [相関長がのび、細かいことが消える], a: "north")
  if route {
    let tag(p, n) = {
      circle(p, radius: 0.2, fill: c.purple, stroke: none)
      content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
    }
    tag((x1 - hw, y1 + hh), 1)
    tag((x1 - hw, y2 + hh), 2)
    tag((x2 - hw, y2 + hh), 3)
    tag((x3 + hw, y2 + hh), 4)
    tag((U.at(0) - hw, y3 + hh), 5)
  }
})
#let figmap = map-draw(route: false)
#let figmap2 = map-draw(route: true)

// ── 第1章 ─────────────────────────────────────────────
// 図1.1：2つの分子のポテンシャルエネルギー u(r) = 4ε((σ/r)^12 − (σ/r)^6)（本編 図1.1 の青い線と同じ式）。横は r/σ、縦は u/ε
#let U11(r) = 4 * (calc.pow(r, -12) - calc.pow(r, -6))
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (2.1, 1.05)
  let X(r) = (r - 0.75) * sx
  line((X(0.75), 0), (X(3.1), 0), stroke: ax-st, mark: ax-mk)
  line((X(0.75), -1.25 * sy), (X(0.75), 2.0 * sy), stroke: ax-st, mark: ax-mk)
  content((X(3.1) + 0.06, 0.0), anchor: "west", lab(size: 8pt, fill: c.sub)[中心の間隔])
  content((X(0.75), 2.0 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[エネルギー])
  curve(r => (X(r), U11(r) * sy), 0.9565, 2.95, n: 160, stroke: (paint: c.ink, thickness: 1.3pt))
  content((X(1.06), 1.45 * sy), anchor: "west", lab(size: 8pt)[近すぎると押し返す])
  content((X(1.42), -0.78 * sy), anchor: "west", lab(size: 8pt)[少し離れると引き合う])
  content((X(2.1), 0.1), anchor: "south-west", lab(size: 8pt)[遠いと、ほぼ0])
  // 右：2つの分子の3つの場合（直径 0.62 を σ とみて、間隔 0.95σ、1.25σ、2.9σ）
  let d = 0.62
  let ox = 9.0
  for (y, r, name, k) in ((1.55, 0.95, [押し返す], 1), (0.35, 1.25, [引き合う], -1), (-0.85, 2.6, [影響し合わない], 0)) {
    let (xa, xb) = (ox - r * d / 2, ox + r * d / 2)
    for x in (xa, xb) { circle((x, y), radius: d / 2, fill: c.gray-l.transparentize(30%), stroke: (paint: c.ink, thickness: 0.8pt)) }
    if k == 1 {
      arr((xa - d / 2 - 0.05, y), (xa - d / 2 - 0.6, y), color: c.ink, w: 1pt)
      arr((xb + d / 2 + 0.05, y), (xb + d / 2 + 0.6, y), color: c.ink, w: 1pt)
    } else if k == -1 {
      arr((xa - d / 2 - 0.55, y), (xa - d / 2 - 0.05, y), color: c.ink, w: 1pt)
      arr((xb + d / 2 + 0.55, y), (xb + d / 2 + 0.05, y), color: c.ink, w: 1pt)
    }
    content((ox + 1.45, y), anchor: "west", lab(size: 8pt)[#name])
  }
})

// 図1.2：そろう割合 tanh x（x = μB/(k_BT)）。1 T で 300 K（x = 0.0022）と 1 K（x = 0.67）の点と、10個ずつの矢印
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.75, 2.4)
  line((-0.2, 0), (3.35 * sx, 0), stroke: ax-st, mark: ax-mk)
  line((0, -0.2), (0, 1.2 * sy), stroke: ax-st, mark: ax-mk)
  content((3.35 * sx, -0.14), anchor: "north-east", lab(size: 8pt, fill: c.sub)[$mu B \/ (k_upright(B) T)$])
  content((0, 1.2 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[そろった割合])
  for (k, t) in ((1, [1]), (2, [2])) {
    line((k * sx, -0.05), (k * sx, 0.05), stroke: ax-st)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[#t])
  }
  for (v, t) in ((0.5, [0.5]), (1.0, [1])) {
    line((-0.05, v * sy), (0.05, v * sy), stroke: ax-st)
    content((-0.12, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[#t])
  }
  line((0, sy), (3.25 * sx, sy), stroke: (paint: c.line, thickness: 0.6pt, dash: "dotted"))
  fplot(x => calc.tanh(x), 0, 3.2, sx: sx, sy: sy, n: 120, stroke: (paint: c.blue, thickness: 1.4pt))
  let xa = 0.0022
  let xb = 0.671
  circle((xa * sx, calc.tanh(xa) * sy), radius: 0.075, fill: c.ink, stroke: none)
  circle((xb * sx, calc.tanh(xb) * sy), radius: 0.075, fill: c.ink, stroke: none)
  line((xa * sx + 0.1, 0.06), (7.0, 0.72), stroke: (paint: c.line, thickness: 0.6pt))
  line((xb * sx + 0.1, calc.tanh(xb) * sy + 0.02), (7.0, 2.05), stroke: (paint: c.line, thickness: 0.6pt))
  for k in range(10) {
    spin(7.35 + 0.36 * k, 2.05, if k < 8 { 1 } else { -1 })
    spin(7.35 + 0.36 * k, 0.72, if k < 5 { 1 } else { -1 })
  }
  content((7.2, 2.42), anchor: "south-west", lab(size: 8pt)[1 K：差は 59%])
  content((7.2, 1.09), anchor: "south-west", lab(size: 8pt)[300 K：差は 0.2%])
})

// ── 第2章 ─────────────────────────────────────────────
// 図2.1：隣どうしの組のエネルギー（左）と、正方格子で1つの向きとつながる4つの隣（右）
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let pair(ox, y, a, b, e, name) = {
    spin(ox, y, a, h: 0.3, w: 1.3pt)
    spin(ox + 0.7, y, b, h: 0.3, w: 1.3pt)
    content((ox + 1.05, y), anchor: "west", lab(size: 8.5pt)[#name：$#e$])
  }
  pair(0, 1.45, 1, 1, $-J$, [同じ向き])
  pair(0, 0.55, -1, -1, $-J$, [同じ向き])
  pair(0, -0.35, 1, -1, $+J$, [逆向き])
  // 右：5×5 の正方格子
  let (ox, oy, a) = (6.2, -0.75, 0.68)
  let pat = ("11011", "01101", "11110", "10111", "11101")
  for i in range(5) { for j in range(5) {
    let hit = (i == 2 and j == 2) or (calc.abs(i - 2) + calc.abs(j - 2) == 1)
    let s = if pat.at(j).clusters().at(i) == "1" { 1 } else { -1 }
    let col = if s > 0 { c.blue } else { c.orange }
    if i == 2 and j == 2 {
      circle((ox + i * a, oy + j * a), radius: 0.29, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.8pt))
    }
    spin(ox + i * a, oy + j * a, s, h: 0.17, w: if hit { 1.3pt } else { 0.8pt }, col: if hit { col } else { col.lighten(60%) })
  } }
  for (dx, dy) in ((1, 0), (-1, 0), (0, 1), (0, -1)) {
    line((ox + 2 * a + dx * 0.31, oy + 2 * a + dy * 0.31), (ox + 2 * a + dx * (a - (if dy == 0 { 0.1 } else { 0.2 })), oy + 2 * a + dy * (a - (if dy == 0 { 0.1 } else { 0.2 }))), stroke: (paint: c.ink, thickness: 1pt))
  }
  content((ox + 4 * a + 0.35, oy + 2 * a + 0.2), anchor: "west", lab(size: 8pt)[影響し合うのは、])
  content((ox + 4 * a + 0.35, oy + 2 * a - 0.2), anchor: "west", lab(size: 8pt)[4つの隣とだけ])
})

// 図2.2：向きのそろった領域の境（赤）。本編 図3.2 と同じ配置
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for k in range(0, 12) {
    spin(k * 0.55, 2.65, if k < 5 { 1 } else { -1 }, h: 0.22)
  }
  line((4.5 * 0.55, 2.3), (4.5 * 0.55, 3.0), stroke: 1.4pt + c.red)
  content((4.5 * 0.55 + 0.1, 3.02), anchor: "south-west", lab(size: 8pt, fill: c.red)[境は1点。何個ひっくり返しても、損は $2 J$])
  content((-0.35, 2.65), anchor: "east", lab[列])
  let inside(i, j) = (i >= 2 and i <= 5 and j >= 1 and j <= 3) or (i == 6 and j == 2)
  for i in range(0, 12) { for j in range(0, 5) {
    spin(i * 0.55, j * 0.42, if inside(i, j) { -1 } else { 1 }, h: 0.14, w: 0.9pt)
  } }
  let (hx, hy, b) = (0.275, 0.21, 0.42)
  line((1.1 - hx, b - hy), (2.75 + hx, b - hy), (2.75 + hx, 2 * b - hy), (3.3 + hx, 2 * b - hy), (3.3 + hx, 2 * b + hy), (2.75 + hx, 2 * b + hy), (2.75 + hx, 3 * b + hy), (1.1 - hx, 3 * b + hy), close: true, stroke: 1.4pt + c.red)
  content((-0.35, 2 * b), anchor: "east", lab[面])
  content((11 * 0.55 + 0.35, 2 * b + 0.42), anchor: "west", lab(size: 8pt, fill: c.red)[境は線。長さ $L$ なら])
  content((11 * 0.55 + 0.35, 2 * b), anchor: "west", lab(size: 8pt, fill: c.red)[損は $2 J L$])
  content((11 * 0.55 + 0.35, 2 * b - 0.42), anchor: "west", lab(size: 8pt, fill: c.red)[（この島は $L = 16$）])
})

// 図2.3：1列の鎖（120個）を冷やす。checks/check_r37.py の chain() で、組ごとに確率 1/(e^(2J/k_BT) + 1) で境を入れて作った
#let chain23 = (
  "110001111111110001111001000000011001011111111110000011111110001101011111111110000101111110000111111111000000010000110111",
  "111111111111111000000000011000000000000000000011000000000000000000000001100000001111111000011111111111110000000110001111",
  "111111100000000000000000000000000000000000000000000000000000000000000000000111111111111111111111111111111111111111111111",
)
#let fig23 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 0.083
  for (k, (name, gap)) in (([$2 J$], [3.7]), ([$J$], [8.4]), ([$J \/ 2$], [56])).enumerate() {
    let y = -0.85 * k
    let cs = chain23.at(k).clusters()
    let n = cs.len()
    let j = 0
    while j < n {
      let e = j
      while e < n and cs.at(e) == cs.at(j) { e += 1 }
      let up = cs.at(j) == "1"
      rect((j * a, y - 0.17), (e * a, y + 0.17), fill: if up { c.blue } else { c.orange.lighten(55%) }, stroke: none)
      if e < n { line((e * a, y - 0.27), (e * a, y + 0.27), stroke: 0.9pt + c.red) }
      j = e
    }
    content((-0.15, y), anchor: "east", lab(size: 8.5pt)[$k_upright(B) T =$ #name])
    content((n * a + 0.15, y), anchor: "west", lab(size: 8.5pt, fill: c.red)[平均 #gap 個])
  }
  content((120 * a + 0.15, 0.34), anchor: "south-west", lab(size: 8pt, fill: c.red)[境の間隔])
})

// 図2.4：面を冷やす（本編 図3.1 と同じ配置）
#let snapA = (
  "11111111111111111111111111111111",
  "11111111111111111111111111111111",
  "11111111111111111111111111111111",
  "11111111111111111111111111111111",
  "11111111111111111111111111111111",
  "11111111111111111111111111111111",
  "11111111111111111111111111111111",
  "01111111111111111111111111111111",
  "11111111111111111111111111111111",
  "01111111111111111111111111111111",
  "11111111111111111111111111111111",
  "11111111111111111111111111111111",
  "11111111111111011111111111111111",
  "11111111111111001111111111111111",
  "11111111111111111111111111111111",
  "11111111111111101101111111111111",
  "11111111111111111111111111111111",
  "11111111111111111111111111111111",
  "11111111111111111111011111111111",
  "11111111111111111111111111111111",
  "11111111111101111111111111111111",
  "11111111111111111111111111111111",
  "11111111111111111111111111111111",
  "11111111111111111111111111111111",
  "11111111111111111111111111111111",
  "11111111111111110111111111111111",
  "11111111111111111111111110111111",
  "11111111011111111111111111111111",
  "11111111111111111111111111111111",
  "11111111111111111111111011111111",
  "11111111111011111101111011111111",
  "11111111111111111100111101111111",
)
#let snapB = (
  "11111111111111011111111111000111",
  "11111111111111111111110110111111",
  "11111111111100011111011111111111",
  "11111111101100000111111111111111",
  "11111111111110000110111111101111",
  "11111111111110000000100011100111",
  "11111111111110000111111111111111",
  "10111111111110000011111111111111",
  "10111111111111100011111111111111",
  "11111111111111110011111111011100",
  "10111001111111110011011111111111",
  "11111111111111111111111111111101",
  "11111111111111111101101111111111",
  "11111111111111100100001111001111",
  "11111111111110110000100010001111",
  "00000011110111110001110000000101",
  "00001111111111100000110000000001",
  "11111111110111000000000000000000",
  "11111111111100000000000000000000",
  "11111111111110000100000000000000",
  "11111111111110000010000000000110",
  "11111111111110000000000000001111",
  "11111011110110000000000000001111",
  "11110011111111000000000000001111",
  "11111111111110000000000000001111",
  "11011111111110001000000010011111",
  "11111111111111100000000000111011",
  "11111111111101100000000000111111",
  "11111111111111000000000001111101",
  "11111111111111100000110001111111",
  "01110111111111001101111101110111",
  "11111111111110011111111111000111",
)
#let snapC = (
  "01001111100010011111111011011111",
  "11111111000110011111000011011111",
  "11111101111111110000000111000011",
  "11111001111001110000000010001000",
  "11011011111111100100011011000000",
  "10000001111001100010101111111000",
  "11110101111100000011100101111110",
  "11110000001011000011000011111111",
  "01100010101010000011000111111111",
  "01100001111110110011100010010111",
  "11001011111110110011100000100001",
  "10000111110111000111000010110001",
  "11111101000001001111000011100000",
  "10000111110111000111000000001101",
  "11011111111111001100000000001111",
  "11011100111011100100010000001111",
  "00001110111111100001000010001111",
  "10011110011100100001000111101111",
  "10000001111100000001111010001111",
  "11100101111100000011110111011111",
  "00100111011100000001111101111111",
  "11010011011100000110000001110111",
  "11001111101000010100000001110001",
  "00001110011110100000000100000000",
  "00001110011000101001011110010001",
  "00100010001001000001011111000011",
  "11000011100000000111001111100010",
  "11010111110010110111011100000000",
  "01010111111111100011111110000000",
  "10110111000001110001111100000101",
  "11111011100011100000001101100101",
  "00001110000111001000001000000000",
)
// 1行ぶんの配置を、同じ向きの続くところごとに1つの長方形で描く（上向き＝青、下向き＝薄い橙）。
// 長方形を右と下に少しのばしておき、あとから描く隣の長方形で上書きすると、つなぎ目に白い線が出ない
#let cells-row(r, x0, y1, a, h, last: false, xmax: none) = {
  import cetz.draw: *
  let cs = r.clusters()
  let n = cs.len()
  let e = 0.03
  let j = 0
  while j < n {
    let k = j
    while k < n and cs.at(k) == cs.at(j) { k += 1 }
    let xr = x0 + k * a + (if k < n { e } else { 0 })
    let xr = if xmax == none { xr } else { calc.min(xr, xmax) }
    rect((x0 + j * a, y1 - h - (if last { 0 } else { e })), (xr, y1), fill: if cs.at(j) == "1" { c.blue } else { c.orange.lighten(70%) }, stroke: none)
    j = k
  }
}
#let snapshot(rows, x0, y0, a) = {
  import cetz.draw: *
  let n = rows.len()
  for (i, r) in rows.enumerate() { cells-row(r, x0, y0 + (n - i) * a, a, a, last: i == n - 1) }
  rect((x0, y0), (x0 + n * a, y0 + n * a), fill: none, stroke: 0.6pt + c.sub)
}
#let fig24 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 0.1
  let w = 32 * a
  for (k, (s, t)) in ((snapC, [$k_upright(B) T = 3.5 J$]), (snapB, [$k_upright(B) T = 2.3 J$]), (snapA, [$k_upright(B) T = 1.8 J$])).enumerate() {
    let x0 = k * (w + 1.25)
    snapshot(s, x0, 0, a)
    content((x0 + w / 2, -0.12), anchor: "north", lab(size: 8.5pt)[#t])
    if k < 2 { arr((x0 + w + 0.15, w / 2), (x0 + w + 1.1, w / 2), color: c.sub, w: 0.9pt) }
  }
  content((w + 0.625, w / 2 + 0.12), anchor: "south", lab(size: 8pt, fill: c.sub)[冷やす])
  content((2 * w + 1.25 + 0.625, w / 2 + 0.12), anchor: "south", lab(size: 8pt, fill: c.sub)[冷やす])
})

// ── 第3章 ─────────────────────────────────────────────
// 図3.2：入れ直しの階段。左：T = T_c/2 の y = tanh(2m)、右：T = 2T_c の y = tanh(m/2)。左は m = 0.10 から、右は 0.80 から始める
#let stair(ox, k, col, n, start, name, s: 3.3) = {
  import cetz.draw: *
  group({
    translate((ox, 0))
    line((-0.2, 0), (1.12 * s, 0), stroke: ax-st, mark: ax-mk)
    line((0, -0.2), (0, 1.12 * s), stroke: ax-st, mark: ax-mk)
    content((1.12 * s + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[入れる値])
    content((0, 1.12 * s + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[出てくる値])
    line((0, 0), (1.05 * s, 1.05 * s), stroke: (paint: c.line, thickness: 1pt))
    fplot(m => calc.tanh(k * m), 0, 1.05, sx: s, sy: s, n: 80, stroke: (paint: col, thickness: 1.5pt))
    let m = start
    let pts = ((m * s, 0),)
    for i in range(n) {
      let y = calc.tanh(k * m)
      pts.push((m * s, y * s))
      pts.push((y * s, y * s))
      m = y
    }
    line(..pts, stroke: (paint: c.ink, thickness: 0.8pt))
    circle((start * s, 0), radius: 0.06, fill: c.ink, stroke: none)
    name
  })
}
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 3.3
  stair(0, 2, cold, 7, 0.10, {
    let ms = 0.9575
    circle((ms * s, ms * s), radius: 0.08, fill: cold, stroke: none)
    content((0.10 * s, -0.12), anchor: "north", lab(size: 8pt)[0.10])
    for (v, t) in ((0.197, [0.20]), (0.375, [0.38]), (0.635, [0.64]), (0.854, [0.85])) {
      content((-0.08, v * s), anchor: "east", lab(size: 8pt)[#t])
      line((-0.04, v * s), (0.04, v * s), stroke: ax-st)
    }
    content((ms * s + 0.12, ms * s - 0.12), anchor: "north-west", lab(size: 8pt, fill: cold)[0.96])
    content((0.42 * s, 0.24 * s), anchor: "north-west", lab(size: 8pt, fill: cold)[$T = T_upright(c) \/ 2$：上っていく])
  })
  stair(7.3, 0.5, hot, 6, 0.80, {
    content((0.72 * s, -0.12), anchor: "north", lab(size: 8pt)[0.80])
    for (v, t) in ((0.380, [0.38]), (0.188, [0.19]), (0.094, [0.09])) {
      content((-0.08, v * s), anchor: "east", lab(size: 8pt)[#t])
      line((-0.04, v * s), (0.04, v * s), stroke: ax-st)
    }
    content((0.05 * s, 0.98 * s), anchor: "west", lab(size: 8pt, fill: hot)[$T = 2 T_upright(c)$：下りていく])
  })
})

// 図3.3：磁化を m に決めたときの、1つあたりの自由エネルギー（平均場近似、本編 図6.1 と同じ式）。左 T = 1.2T_c、右 T = 0.8T_c
#let S33(x) = -x * calc.ln(x) - (1 - x) * calc.ln(1 - x)
#let F33(m, tau) = -0.5 * m * m - tau * (S33((1 + m) / 2) - calc.ln(2))
#let fig33 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (2.2, 38.0)
  let panel(ox, tau, a, col, body) = group({
    translate((ox, 0))
    line((-1.12 * sx, 0), (1.18 * sx, 0), stroke: ax-st, mark: ax-mk)
    content((1.2 * sx + 0.04, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$m$])
    fplot(m => F33(m, tau), -a, a, sx: sx, sy: sy, n: 160, stroke: (paint: col, thickness: 1.5pt))
    body
  })
  panel(0, 1.2, 0.56, hot, {
    circle((0, 0.13), radius: 0.13, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.9pt))
    content((0, 1.75), anchor: "south", lab(size: 8.5pt, fill: hot)[$T_upright(c)$ より上：谷は1つ])
    for i in range(4) { for j in range(3) {
      let s = if (("1011", "0100", "1010").at(j)).clusters().at(i) == "1" { 1 } else { -1 }
      spin(-0.36 + 0.24 * i, -0.62 - 0.32 * j, s, h: 0.11, w: 0.8pt)
    } }
  })
  let m0 = 0.7104
  let v0 = F33(m0, 0.8)
  panel(6.6, 0.8, 0.965, cold, {
    circle((m0 * sx, v0 * sy + 0.13), radius: 0.13, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.9pt))
    content((0, 1.75), anchor: "south", lab(size: 8.5pt, fill: cold)[$T_upright(c)$ より下：谷は2つ])
    content((0, 0.1), anchor: "south", lab(size: 8pt, fill: c.sub)[山])
    for (cx, s) in ((-m0 * sx, -1), (m0 * sx, 1)) {
      for i in range(4) { for j in range(2) {
        spin(cx - 0.36 + 0.24 * i, v0 * sy - 0.36 - 0.32 * j, s, h: 0.11, w: 0.8pt)
      } }
    }
  })
})

// 図3.4：磁化の移り変わり（本編 図6.2 と同じデータ）。k_BT = 2.0J、h = 0、50 回ごとの値
#let ts6 = (0.78, 1.00, 0.78, 0.94, 0.94, 0.94, 0.89, 0.94, 1.00, -1.00, -0.94, -0.83, -1.00, -1.00, -0.94, -0.67, -0.83, -0.72, -1.00, -0.94, -1.00, -0.94, -1.00, -0.89, -0.89, -1.00, -1.00, -1.00, -0.94, -0.83, -0.94, -0.94, -0.78, -0.94, -0.83, -0.89, -0.89, -1.00, -0.94, -0.94, -0.89, -1.00, -0.94, -1.00, -1.00, -0.89, -0.94, -0.78, -0.89, -0.89, -1.00, -0.83, -1.00, 1.00, 1.00, 1.00, 1.00, 1.00, 0.89, 0.67, 0.94, 1.00, 1.00, 0.89, 0.94, 1.00, 1.00, 1.00, 1.00, 1.00, 1.00, -0.94, 0.89, 0.94, 0.94, 1.00, 0.06, -1.00, 1.00, 1.00, 1.00, 0.94, 1.00, 0.78, 0.83, 0.94, 1.00, 1.00, -0.11, -1.00, -0.89, -0.89, -1.00, -1.00, -1.00, -0.94, -0.94, -1.00, 0.83, 1.00, 1.00, 0.94, 1.00, 1.00, -1.00, -0.89, -0.89, -1.00, -0.78, 0.44, 1.00, 1.00, 1.00, 1.00, 0.89, 1.00, 1.00, 0.89, 1.00, 0.61, 1.00, 0.94, 1.00, 1.00, 1.00, -0.94, -0.78, -0.83, -0.83, -0.94, -1.00, -0.83, -1.00, -1.00, -0.89, -0.83, -0.94, -0.94, -1.00, -1.00, 1.00, 0.94, 0.89, 1.00, 0.67, 1.00, 1.00, 1.00, 1.00, 1.00, 1.00, 0.44, 1.00, 1.00, 0.94, 0.94, 1.00, 1.00, 0.78, 0.83, 0.83, 1.00, 1.00, 0.89, 1.00, 1.00, 1.00, 1.00, 1.00, 1.00, 1.00, 0.83, 0.89, 0.94, 0.89, 0.94, 0.83, 0.94, 0.94, 0.94, 1.00, 0.94, 0.94, 0.94, 0.28, 0.94, 0.89, 0.83, 0.94, 0.94, 0.94, 0.94, 0.89, 0.67, 0.94, 1.00, 1.00, 1.00, 1.00, 0.94, 0.78, 0.89, 0.94, 1.00, 0.89, 1.00, 1.00, 1.00, 0.94, 1.00, 0.94, 0.83, 1.00, 1.00, 0.83, 0.78, 0.94, 0.83, 0.89, 0.94, 1.00, 1.00, 0.89, 0.83, 0.94, 0.94, 1.00, 1.00, 1.00, 0.94, 1.00, 0.94, 1.00, 0.83, 1.00, -1.00, -1.00, -0.94, -0.89, -1.00, -0.94, -1.00, -1.00, -0.94, -0.94, -1.00, -0.89, -0.94, -0.89, -0.67, -0.94, -0.94, -1.00, -0.89, -0.94, -0.89, -0.83, -0.89, -1.00, -1.00, 0.33, 0.94, 0.83, 1.00, 0.94, 1.00, 0.83, 1.00, 1.00, 0.89, 0.78, 1.00, 0.94, 0.89, 0.17, 1.00, 0.39, 0.83, 0.94, 0.94, 1.00, 0.72, 0.94, 1.00, 1.00, 0.94, 1.00, 0.89, 1.00, 1.00, 0.89, 1.00, 1.00, 0.94, 0.94, 1.00, 0.94, 0.78, 1.00, 1.00, 1.00, 0.94, 1.00, 0.72, 0.94, 0.83, 0.56, -1.00, -0.94, -0.94, -0.83, -1.00, -1.00, 0.72, 1.00, 1.00, 0.72, 1.00, 1.00, 0.89, 0.83, 0.94, 1.00, 0.89, 1.00, 0.67, 1.00, 0.94, 0.83, 0.83, 0.94, -0.78, -0.94, -1.00, -0.94, -0.83, -0.89, -1.00, -1.00, -1.00, -0.78, -0.89, -0.94, -1.00, -1.00, -0.94, -1.00, -0.94, -0.78, -0.89, -1.00, -0.94, -0.94, -0.94, -0.89, -0.89, -0.89, -0.94, -0.83, -0.89, 0.83, 1.00, 0.89, 0.89, 0.94, 0.89, -1.00, -0.94, -1.00, -0.83, -0.83, -0.83, -0.94, -0.94, -1.00, -0.94, -0.94, -0.89, -0.72, -0.94, -1.00, -0.94, -0.78, -1.00, -1.00, -0.83, -1.00, -0.94, -0.94, -0.94, -1.00, -1.00, -0.94, -1.00, -0.89, -1.00, -0.33, -0.89, -0.94, -1.00)
#let ts12 = (0.93, 0.85, 0.88, 0.85, 0.90, 0.96, 0.88, 0.89, 0.92, 0.97, 0.96, 1.00, 0.93, 0.93, 0.99, 0.88, 0.90, 0.69, 0.88, 0.83, 0.90, 0.64, 1.00, 0.99, 0.86, 0.85, 0.88, 0.99, 0.90, 0.88, 0.93, 0.92, 0.92, 0.90, 0.92, 0.90, 0.89, 0.85, 0.99, 0.81, 0.72, 0.69, 0.85, 0.94, 0.82, 0.96, 0.96, 0.93, 0.94, 0.97, 0.90, 0.99, 0.92, 0.86, 0.96, 0.92, 0.94, 0.83, 0.83, 0.88, 0.88, 0.89, 0.93, 0.96, 0.90, 0.86, 0.97, 0.96, 0.93, 0.93, 0.99, 0.93, 0.92, 0.94, 0.90, 0.90, 0.94, 1.00, 0.96, 0.89, 0.94, 0.97, 0.89, 0.68, 0.81, 0.96, 0.85, 0.97, 1.00, 0.94, 0.93, 0.99, 0.88, 0.88, 0.97, 0.83, 0.97, 0.86, 0.92, 0.79, 0.86, 0.90, 0.93, 0.86, 0.94, 0.89, 0.85, 0.94, 0.89, 0.88, 0.97, 0.94, 0.96, 0.94, 0.86, 0.99, 0.92, 0.94, 1.00, 0.94, 0.99, 0.94, 0.85, 0.94, 0.92, 0.71, 0.85, 0.89, 0.88, 0.96, 0.99, 0.97, 0.94, 0.96, 0.89, 0.92, 0.88, 0.99, 0.88, 0.92, 0.90, 0.89, 0.97, 0.88, 0.93, 0.89, 0.83, 0.85, 0.89, 0.97, 0.93, 0.96, 0.94, 0.93, 0.94, 0.94, 0.97, 0.93, 0.96, 0.85, 0.82, 0.96, 0.94, 0.83, 0.97, 0.99, 0.92, 0.96, 0.76, 0.92, 0.92, 0.94, 0.88, 0.96, 0.75, 0.96, 0.93, 0.88, 0.94, 0.96, 0.89, 0.92, 0.88, 0.93, 0.76, 0.82, 0.97, 0.92, 0.94, 0.89, 0.90, 0.93, 0.86, 0.86, 0.97, 0.88, 0.88, 0.82, 0.97, 0.92, 0.96, 0.99, 0.96, 0.89, 0.88, 0.93, 0.88, 0.94, 0.96, 0.89, 0.86, 0.93, 0.93, 0.89, 0.93, 0.92, 0.96, 0.92, 0.90, 0.92, 0.79, 0.78, 0.85, 0.94, 0.94, 0.93, 0.96, 0.92, 0.90, 0.78, 0.85, 0.90, 0.72, 0.86, 0.89, 0.79, 0.93, 0.92, 0.88, 0.83, 0.94, 0.79, 0.90, 0.92, 0.99, 0.85, 0.93, 0.94, 0.86, 0.94, 0.88, 0.90, 0.85, 0.92, 0.93, 0.90, 0.88, 0.93, 0.39, 0.97, 0.94, 0.93, 0.90, 0.96, 0.94, 0.90, 0.88, 0.83, 0.97, 0.58, 0.86, 0.97, 0.67, 0.79, 0.96, 0.86, 0.92, 0.76, 0.90, 0.96, 0.89, 0.99, 0.92, 0.92, 0.86, 0.92, 0.89, 0.94, 0.90, 0.90, 0.90, 0.79, 0.90, 0.90, 0.83, 0.96, 0.90, 0.94, 0.92, 0.97, 0.90, 0.72, 0.78, 0.72, 0.88, 1.00, 0.94, 0.93, 0.96, 0.96, 0.89, 0.71, 0.92, 0.90, 0.89, 1.00, 0.96, 0.93, 0.75, 0.94, 0.97, 0.99, 0.93, 0.76, 0.99, 0.89, 0.92, 0.90, 0.86, 0.97, 0.89, 0.97, 0.92, 0.82, 0.93, 0.93, 0.93, 0.93, 0.94, 0.94, 0.88, 0.89, 0.97, 0.89, 0.93, 0.85, 0.85, 0.94, 0.96, 0.85, 0.97, 0.97, 0.62, 0.90, 0.83, 0.96, 0.94, 0.93, 1.00, 0.89, 0.85, 0.90, 0.92, 0.93, 0.99, 0.96, 0.97, 0.68, 0.90, 0.93, 0.96, 0.97, 0.92, 0.93, 0.93, 0.96, 0.82, 0.90, 0.69, 1.00, 0.99, 0.92, 0.82, 0.92, 0.81, 0.94, 0.92, 0.76, 0.88, 0.94, 0.92, 0.86, 0.97, 0.90, 0.83, 0.97, 1.00, 0.93, 1.00, 0.89)
#let fig34 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (w, hgt) = (10.0, 0.54)
  let panel(ts, y0, t) = {
    line((0, y0), (w + 0.2, y0), stroke: 0.5pt + c.sub)
    line((0, y0 - hgt * 1.15), (0, y0 + hgt * 1.2), stroke: ax-st)
    for (v, tt) in ((1, [1]), (-1, [$-1$])) {
      line((0, y0 + v * hgt), (-0.08, y0 + v * hgt), stroke: 0.5pt + c.sub)
      content((-0.12, y0 + v * hgt), anchor: "east", lab(size: 8pt, fill: c.sub)[#tt])
      line((0, y0 + v * hgt), (w, y0 + v * hgt), stroke: (paint: c.line, thickness: 0.4pt, dash: "dotted"))
    }
    let n = ts.len()
    line(..ts.enumerate().map(((i, v)) => (i * w / (n - 1), y0 + v * hgt)), stroke: 0.7pt + cold)
    content((w + 0.3, y0), anchor: "west", lab(size: 8.5pt)[#t])
  }
  panel(ts6, 1.68, [$6 times 6$ 個])
  panel(ts12, 0, [$12 times 12$ 個])
  line((0, -0.86), (w, -0.86), stroke: ax-st, mark: ax-mk)
  content((w + 0.1, -0.86), anchor: "west", lab(size: 8pt, fill: c.sub)[時間])
  content((-0.62, 0.84), anchor: "east", lab(size: 8.5pt)[$m$])
})

// ── 第4章 ─────────────────────────────────────────────
// 図4.1：谷が分かれる。左 f = a m² + m⁴（a = 0.3、0、−0.6）、右は谷の底 m = ±√(−a/2)（a ∝ T − T_c）
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (2.3, 3.6)
  line((-1.12 * sx, 0), (1.15 * sx, 0), stroke: ax-st, mark: ax-mk)
  content((1.15 * sx + 0.05, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$m$])
  line((0, -0.2 * sy), (0, 0.66 * sy), stroke: ax-st, mark: ax-mk)
  content((0, 0.66 * sy + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[$f - f_0$])
  fplot(m => 0.3 * m * m + calc.pow(m, 4), -0.8, 0.8, sx: sx, sy: sy, n: 120, stroke: (paint: hot, thickness: 1.3pt))
  fplot(m => calc.pow(m, 4), -0.88, 0.88, sx: sx, sy: sy, n: 120, stroke: (paint: crit, thickness: 1.3pt, dash: "dashed"))
  fplot(m => -0.6 * m * m + calc.pow(m, 4), -1.07, 1.07, sx: sx, sy: sy, n: 160, stroke: (paint: cold, thickness: 1.6pt))
  let m0 = calc.sqrt(0.3)
  for sg in (1, -1) {
    circle((sg * m0 * sx, -0.09 * sy), radius: 0.07, fill: cold, stroke: none)
  }
  content((m0 * sx, -0.09 * sy - 0.12), anchor: "north", lab(size: 8pt, fill: cold)[$0.55$])
  content((-m0 * sx, -0.09 * sy - 0.12), anchor: "north", lab(size: 8pt, fill: cold)[$-0.55$])
  // 名前
  for (k, (col, t, d)) in ((hot, [$T_upright(c)$ より上], none), (crit, [$T_upright(c)$ ちょうど], "dashed"), (cold, [$T_upright(c)$ より下], none)).enumerate() {
    let y = (0.56 - 0.14 * k) * sy
    line((1.24 * sx, y), (1.42 * sx, y), stroke: (paint: col, thickness: 1.4pt, dash: d))
    content((1.46 * sx, y), anchor: "west", lab(size: 8pt, fill: col)[#t])
  }
  // 右：谷の底の m
  group({
    translate((7.7, 0.75))
    let (w, h) = (3.6, 1.45)
    line((0, 0), (w + 0.3, 0), stroke: ax-st, mark: ax-mk)
    line((0, -h - 0.1), (0, h + 0.3), stroke: ax-st, mark: ax-mk)
    content((w + 0.36, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$T$])
    content((0, h + 0.36), anchor: "south", lab(size: 8pt, fill: c.sub)[谷の底の $m$])
    let xc = 2.2
    let up = range(0, 61).map(k => { let u = 1 - k / 60; (xc * (1 - u * u), h * u) })
    line(..up, stroke: (paint: cold, thickness: 1.6pt))
    line(..up.map(((x, y)) => (x, -y)), stroke: (paint: cold, thickness: 1.6pt))
    line((xc, 0), (w, 0), stroke: (paint: hot, thickness: 1.8pt))
    circle((xc, 0), radius: 0.08, fill: crit, stroke: none)
    content((xc + 0.05, 0.12), anchor: "south-west", lab(size: 8pt, fill: crit)[$T_upright(c)$])
    content((0.95, h * 0.95), anchor: "west", lab(size: 8pt, fill: cold)[0から続けて])
  })
})

// 図4.2：離れた谷へ乗りかわる。左 f = a m² − m⁴ + m⁶（a = 0.30、0.25、0.15。本編 図8.1 の3本）、右は平衡の m（m² = (1 + √(1 − 3a))/3）
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (2.5, 24.0)
  line((-1.06 * sx, 0), (1.1 * sx, 0), stroke: ax-st, mark: ax-mk)
  content((1.1 * sx + 0.05, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$m$])
  let F(a) = m => a * m * m - calc.pow(m, 4) + calc.pow(m, 6)
  fplot(F(0.30), -0.8724, 0.8724, sx: sx, sy: sy, n: 140, stroke: (paint: hot, thickness: 1.3pt))
  fplot(F(0.25), -0.9107, 0.9107, sx: sx, sy: sy, n: 140, stroke: (paint: c.ink, thickness: 1.3pt, dash: "dashed"))
  fplot(F(0.15), -0.9706, 0.9706, sx: sx, sy: sy, n: 160, stroke: (paint: cold, thickness: 1.6pt))
  let m1 = calc.sqrt(0.5)
  for x in (-m1, 0, m1) { circle((x * sx, 0), radius: 0.06, fill: c.ink, stroke: none) }
  for (k, (col, t, d)) in ((hot, [高い温度], none), (c.ink, [乗りかわる温度], "dashed"), (cold, [低い温度], none)).enumerate() {
    let y = (0.080 - 0.021 * k) * sy
    line((1.14 * sx, y), (1.3 * sx, y), stroke: (paint: col, thickness: 1.4pt, dash: d))
    content((1.34 * sx, y), anchor: "west", lab(size: 8pt, fill: col)[#t])
  }
  // 右：平衡の m
  group({
    translate((7.7, -0.35))
    let (w, h) = (3.6, 2.3)
    line((0, 0), (w + 0.3, 0), stroke: ax-st, mark: ax-mk)
    line((0, -0.15), (0, h + 0.25), stroke: ax-st, mark: ax-mk)
    content((w + 0.36, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$T$])
    content((0, h + 0.31), anchor: "south", lab(size: 8pt, fill: c.sub)[平衡の $m$（正の側）])
    let X(t) = (t + 0.12) / 0.57 * w
    let Y(m) = m / 0.9 * h
    let mo(t) = calc.sqrt((1 + calc.sqrt(1 - 3 * t)) / 3)
    line(..range(0, 41).map(k => { let t = -0.12 + 0.37 * k / 40; (X(t), Y(mo(t))) }), stroke: (paint: cold, thickness: 1.6pt))
    line((X(0.25), Y(m1)), (X(0.25), 0), stroke: (paint: c.ink, thickness: 0.9pt, dash: "dotted"))
    line((X(0.25), 0), (w, 0), stroke: (paint: hot, thickness: 1.8pt))
    content((X(0.25) + 0.12, Y(0.40)), anchor: "west", lab(size: 8pt)[ここでとぶ])
    content((X(0.25), -0.12), anchor: "north", lab(size: 8pt)[乗りかわる温度])
  })
})

// 図4.3：1次転移の線（紫）と、その終わりの臨界点（緑）。本編 図8.3 と同じ（右は模式図）
#let fig43 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (w, hh) = (3.7, 2.2)
  let ax(x0, yl) = {
    line((x0, 0), (x0 + w + 0.15, 0), stroke: ax-st, mark: ax-mk)
    line((x0, 0), (x0, hh + 0.15), stroke: ax-st, mark: ax-mk)
    content((x0 + w + 0.2, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[温度])
    content((x0, hh + 0.2), anchor: "south", lab(size: 8pt, fill: c.sub)[#yl])
  }
  ax(0, [磁場])
  let tc = 0.7 * w
  line((0, hh / 2), (tc, hh / 2), stroke: 2.4pt + cold)
  circle((tc, hh / 2), radius: 0.09, fill: crit, stroke: none)
  content((tc + 0.13, hh / 2 + 0.03), anchor: "west", lab(size: 8pt, fill: crit)[臨界点])
  content((-0.1, hh / 2), anchor: "east", lab(size: 8pt, fill: c.sub)[0])
  content((0.34 * w, hh * 0.8), lab(size: 8pt, fill: c.blue)[上向きにそろう])
  content((0.34 * w, hh * 0.2), lab(size: 8pt, fill: c.orange)[下向きにそろう])
  arr((0.05 * w, hh * 0.26), (0.05 * w, hh * 0.74), color: c.ink, w: 1pt)
  content((w / 2, -0.15), anchor: "north", lab(size: 8.5pt)[磁石])
  let x1 = w + 2.3
  ax(x1, [圧力])
  let P(u) = 0.1 + 0.75 * calc.pow(u, 1.8)
  line(..range(0, 31).map(k => { let u = k / 30; (x1 + (0.2 + 0.5 * u) * w, P(u) * hh) }), stroke: 2.4pt + cold)
  circle((x1 + 0.7 * w, 0.85 * hh), radius: 0.09, fill: crit, stroke: none)
  content((x1 + 0.7 * w + 0.13, 0.85 * hh + 0.03), anchor: "west", lab(size: 8pt, fill: crit)[臨界点])
  content((x1 + 0.26 * w, hh * 0.66), lab(size: 8pt)[液体])
  content((x1 + 0.78 * w, hh * 0.25), lab(size: 8pt)[気体])
  let yb = hh * 0.36
  arr((x1 + 0.27 * w, yb), (x1 + 0.72 * w, yb), color: c.ink, w: 1pt)
  content((x1 + w / 2, -0.15), anchor: "north", lab(size: 8.5pt)[液体と気体])
})

// ── 第5章 ─────────────────────────────────────────────
// 図5.1：臨界点に100倍近づくと。両対数。横は −t = (T_c − T)/T_c、縦は秩序変数（−t = 0.1 の値を1とした）
// 直線は (−t/0.1)^β：平均場近似 1/2、立体のイジング模型 0.326、面のイジング模型 1/8。点はアルゴン（本編 図9.2 の値を 1.613 で割ったもの）
#let ar51 = ((0.005, 0.552), (0.01, 0.706), (0.02, 0.906), (0.05, 1.26), (0.1, 1.613), (0.2, 2.046))
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (2.75, 3.0)
  let lg(v) = calc.log(v, base: 10)
  let X(t) = (lg(t) + 3.08) * sx
  let Y(y) = (lg(y) + 1.15) * sy
  let xe = X(0.33)
  let ye = Y(1.7)
  line((0, 0), (xe, 0), stroke: ax-st, mark: ax-mk)
  line((0, 0), (0, ye), stroke: ax-st, mark: ax-mk)
  content((xe / 2, -0.5), anchor: "north", lab(size: 8pt, fill: c.sub)[$T_upright(c)$ からの遠さ $(T_upright(c) - T) \/ T_upright(c)$])
  content((0, ye + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[秩序変数（遠さ 0.1 での値を1とする）])
  for (v, t) in ((0.001, [0.001]), (0.01, [0.01]), (0.1, [0.1])) {
    line((X(v), -0.05), (X(v), 0.05), stroke: ax-st)
    content((X(v), -0.13), anchor: "north", lab(size: 8pt, fill: c.sub)[#t])
  }
  line((-0.05, Y(1)), (0.05, Y(1)), stroke: ax-st)
  content((-0.12, Y(1)), anchor: "east", lab(size: 8pt, fill: c.sub)[1])
  let ln(b, st) = line((X(0.001), Y(calc.pow(0.01, b))), (X(0.2), Y(calc.pow(2, b))), stroke: st)
  ln(0.5, (paint: c.sub, thickness: 1.2pt, dash: "dashed"))
  ln(0.326, (paint: cold, thickness: 1.5pt))
  ln(0.125, (paint: c.sub, thickness: 1.2pt, dash: "dash-dotted"))
  for (t, y) in ar51 { circle((X(t), Y(y / 1.613)), radius: 0.075, fill: c.ink, stroke: none) }
  // 左の端（100倍近づいたところ）の値と、指数
  for (b, col, body) in ((0.125, c.sub, [面のイジング模型（指数 $1 \/ 8$）：1.8分の1]), (0.326, cold, [立体のイジング模型（0.326）：4.5分の1]), (0.5, c.sub, [平均場近似（$1 \/ 2$）：10分の1])) {
    circle((X(0.001), Y(calc.pow(0.01, b))), radius: 0.055, fill: white, stroke: (paint: c.ink, thickness: 0.8pt))
    content((-0.12, Y(calc.pow(0.01, b))), anchor: "east", lab(size: 8pt, fill: col)[#body])
  }
  content((X(0.016), Y(0.24)), anchor: "west", lab(size: 8pt)[黒い点は、アルゴンの])
  content((X(0.016), Y(0.175)), anchor: "west", lab(size: 8pt)[液体と気体の密度の差])
})

// 図5.2：かたまりが大きくなる（本編 図10.1 と同じ配置）。棒は相関長 2.1、6.0、16
#let snapD = (
  "110111101111111111111100000011110001001111101101",
  "001111111011111111111110010011111001001101111100",
  "011111111111011110111000000011111100001101111100",
  "001111111110011111100000000011011100001101111000",
  "001101111111111101010000000001101100001001111111",
  "111100111010000001011000010000001000100011111110",
  "011010011110000000000000110000011001000010011010",
  "000010111110000000000000111101110001100010011111",
  "000000011110000000000000011101110000001111111110",
  "000000000100000000111111111111110000000011111110",
  "100000000001011011111000000011110111000011111111",
  "100001111101110001111010000000000011000011111111",
  "111101111111111011000000010000010000000001111100",
  "111000111101111111100000111100100000000011101100",
  "101101111111111001000001111100000000000111011100",
  "111001111111000011100111111110000000000111111100",
  "111011101111000011111111111111000000000111111100",
  "110001111111000001101111111110100000001101110100",
  "110001101111100011101111110000111000001111101000",
  "000010101111110011101111100000000000001011001000",
  "000000111110010000010011000000100000010110011110",
  "010000011110110000000000011110000010111010111111",
  "010100101110000010000000001111100000111111111111",
  "111001111101111110110000001111010110111001101101",
  "101111111001011000000110011100011111110000000001",
  "100111000001100000010111000100000011011000000001",
  "001011111000001100100111000000000001111010000000",
  "001111111000000010111110000001000011111111000000",
  "100111111110000001010110000000000111100000000000",
  "000001111000000001010010110000001111000100000000",
  "011011011000000111000001100001111101100100100010",
  "001100111101001100000111101001111011110110000000",
  "111100110100000000000111000000111011101100000000",
  "101111011111000000010011111001101111001100000000",
  "111111110111110000000111111101111100000001011111",
  "111111010111111111000111000101110000010010000101",
  "111111111101110000000000001111110011110011111111",
  "101111011001110000000101111111111110000001000111",
  "100011111000000000110111111111101110001100000111",
  "001111110000000000111111111000100010001000000000",
  "001111100000011100000111111110110000001101100000",
  "001111100010111000100110011111111100011100000100",
  "011000000010011111101111110111111100111100001100",
  "000000010011111111101111111111111000111110111110",
  "010011110001110111101111111111110000001000101110",
  "010001010000111111011111111110000000011000111111",
  "000000000000000001111111100000000000111001111110",
  "110000000001000000001111110000000000100000111110",
)
#let snapE = (
  "100111111100110011111101111111111110000000000000",
  "110110111111100011111101011101111110000000000000",
  "110111011110000001110000011000000110000000000000",
  "110011111100001111000100011000001110000000000000",
  "110011111001111111000000001111001111100100001100",
  "111011111111111111000000001111011111101100000000",
  "111111111111111111000010000011111111111100001000",
  "111111111111111101100000001111111111110000100011",
  "111111111111111111100010111111000111111000011111",
  "100111111101111111100111111110000011100100011111",
  "000111101101111111100111111110000000000000001111",
  "000011101111111111111111111000000000000010111111",
  "000000101111111111111100000000000000000000111111",
  "000000111111111111110001110000000000000000011011",
  "110111111111111111111011100000001000001100000111",
  "111111101110111111111111110000000000001100000000",
  "111111111111111111111111100001000000100001000000",
  "111111110111111111111111111001110000001000010000",
  "111111111111011111111111111001111010001000000000",
  "111111111110111111110111111001111011111100000011",
  "111111100010011111111111111111100111111100001111",
  "011011000000011111111111001111111100101000001111",
  "011110000000011001111110001111111100000100001111",
  "010110000000110000000110000111101100000000000000",
  "111111110000000000100111111111111000000000000100",
  "110011110000000000010111111110000000000001000000",
  "100000000000000000111111111110010000000011000100",
  "000000001000000001111111100111000000000000000000",
  "000000011110001000110111100010000100000000000000",
  "000010111110000000000011100001100000000000000100",
  "110011110000000000000111110011000000000000000000",
  "110110110000100000000011111011000000000000000000",
  "001110100000111000000111111111000000000000010110",
  "001111110001111010000011101111000000000000101111",
  "000001110000111111110011101110000010000010111000",
  "000001111000101110111111111111000000010000011001",
  "000000001111100111111111011010000000000000001001",
  "000000101111111111111111011000000000000000000000",
  "011111111111111111111111110000000000000000000000",
  "011110011111111110111111110000000000000000000000",
  "011111111101111101111111111100100000000000011000",
  "111011111111111111001111111100000001100011111100",
  "111001111111111111111111110000000100011000110000",
  "111101111111110001111100110001101110000000110110",
  "110111111111000000001110010000000111010100111111",
  "110111110001000000001000100000000001110011111111",
  "111011110000010000000000000000000000000011111111",
  "111111100000000000000000000100000000000001111111",
)
#let snapF = (
  "011111010000000000000000100000000000001100000010",
  "111111110001000010101000000000000100101000001010",
  "111111110000000001101000000000000100000000001110",
  "111111110000111001100000000000000001110000011111",
  "111011110000011100111000000000000001111100011111",
  "111111110000111000001000000000001101111100111110",
  "111111100001111100000000000110001111111111111111",
  "011111100000001100000000000001111111111111111100",
  "011111100000000000000000000111000111111111111000",
  "001111111111000000000000001101010111111111111000",
  "011111111111000000010000111110011111111111111100",
  "011111111100000001010000111111001111111011101111",
  "011111111101000000000100111111011111111011111111",
  "010111111000000000010001111101111111111111111111",
  "111111111000000000001000011101101111111111011111",
  "010011111000000000000000011111111111111111011111",
  "000011100000010000000001011111011111111111111111",
  "000000000000000000100101101111111111111111111110",
  "001000000000000000001101111111111111111111111111",
  "000000000000000000001001111111111111111110111111",
  "100000000000100000111011111110111011111110111111",
  "100000000011110000010001011111101000111001111111",
  "000000100000010001000001110110110100111111111111",
  "000000110000000100000010011111111111111111111111",
  "010000000000001000000010011111111111111111111111",
  "100000000000001000000000001111111101100001111111",
  "111100000000000000001000001111111100000001111111",
  "111101110000000000000000000111111100000001111111",
  "111111111100000000000000000111110100001101111111",
  "111111110000000000000000000111110000001111111011",
  "111111111000000000000110100111110110001111111111",
  "111111011110000001000000000000111010000000111001",
  "111111011000000111000000001001111110000001110001",
  "111111011000001010000000000011111111100100011011",
  "111010011111000000000000010111111111111111111111",
  "110000111111000000010000011111111111111111111111",
  "110000100000000100000000111111001111011111111000",
  "100000000000000000000011110111111111111111011000",
  "000000000000000000000000111111111111111100111000",
  "000000000000000000000000001111001111111110111000",
  "000000000000000000000000001111001001111110011000",
  "000000010000000000001000101111111101111110110000",
  "000000100000000000000001111111111111111111110100",
  "100011110000000000000001111111111111111011111100",
  "000001110000000000000001111111111111111110011100",
  "111001000000000000000010111101111111111111111100",
  "010010001000000000000011111111001110111100000111",
  "000000011000000000000011111111101111111100001111",
)
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 0.082
  let w = 48 * a
  for (k, (s, t, xi, name)) in ((snapD, [$k_upright(B) T = 3.0 J$], 2.1, [2.1]), (snapE, [$k_upright(B) T = 2.5 J$], 6.0, [6.0]), (snapF, [$k_upright(B) T = 2.35 J$], 16.3, [16])).enumerate() {
    let x0 = k * (w + 0.55)
    snapshot(s, x0, 0, a)
    content((x0 + w / 2, w + 0.1), anchor: "south", lab(size: 8.5pt)[#t])
    line((x0, -0.25), (x0 + xi * a, -0.25), stroke: (paint: crit, thickness: 2.6pt))
    content((x0 + xi * a + 0.12, -0.25), anchor: "west", lab(size: 8pt, fill: crit)[相関長 #name])
  }
})

// 図5.3：遠くから見る。左 正方格子（図5.2 の 2.35J と同じ配置）、右 三角格子（checks/tri_r37.c、T_c の 1.036 倍で同じ近さ）
// 三角格子は、1行ごとに半個ずれ、行の間隔は √3/2 = 0.866
#let snapT = (
  "000001000000001111011111111111111111111111111110",
  "010100000000110010111111111111101111111011111010",
  "000001000000110000000011111011111111111111110111",
  "000010100000110100000011111110111111111111001111",
  "000111110000000111000001111110111111111111111111",
  "011111111000000111100011111111111111101111111111",
  "001111111101000111100111111111011101111111001111",
  "000011111000000001111111111111111011111110011111",
  "000111110000000001111111111111111111111011111111",
  "000101000000000011100000111110111111111111111111",
  "000000000000000011111100111110011111111111101111",
  "000000000000000011111111111100011111111110111111",
  "001000000000000001111111111100101111111111011101",
  "000000000000000001111111111111011111111111111111",
  "000000001000000111111111111011001111111111111011",
  "001000010000000111111111100010100111111111111111",
  "000000000010000001111111000010100001111111111111",
  "000000000000001110111101000111101011111111110111",
  "000000001000011110111110001001110111110111111011",
  "000000000000111111111110111011100001101111111111",
  "000000000001111111111011111111110000011111110111",
  "001100000111111100000001111101000000001111110111",
  "000001000001111111110010111111000000011111111110",
  "000000010000111111100001111111100000011111111000",
  "011111110111111111110001111111100000001111111110",
  "011111111111111111100011111100000000111111111111",
  "011011111111111111110011001110000000011111101111",
  "111101111011111111000000011100000000010011111111",
  "111101100011111111000000001100000000010001111111",
  "011101100011011110000000000000000000000111111011",
  "111111110000001100000000100010000000000000111001",
  "111111100001000000000000000000000000000100111100",
  "111111100000000000000000100001000000000000001111",
  "111111110000110000010000000000000000000000001111",
  "010111100000111000000110000000010000000000000110",
  "000100000000111000001000000000000000000000000000",
  "000001000000000100000000000000000000000000000001",
  "001000000000000000000010000100000000000000000011",
  "000000100000000000000000000011000000001000000111",
  "000000100000100000010000000100010000001000000111",
  "001110010000101110000000000111001000000000000001",
  "101100000000000100000000001100000001000000000000",
  "110000000000000110000000000100000001000000101011",
  "100000000001000000000010100100000111000000000111",
  "000000000000000001000011111110000111000000000001",
  "000000000100000000000011011101100111000000000001",
  "000000000000001000000001011110101101110000000001",
  "000000000000000100000001111111111111000000000011",
  "000000000000000000000001110111111111101000001011",
  "000000000000000000100001101111111111101100101111",
  "000000000000000000100000100110011111111111111111",
  "000000000000100000101010001000011111111111111111",
  "001000000001000000100100000011101111111101111111",
  "110010000000000000000000000011101111110111111111",
  "100000000000000000000000000000010111111111111111",
)
#let far-tri(x0, a) = {
  import cetz.draw: *
  let hy = 0.8660 * a
  let w = 48 * a
  rect((x0, 0), (x0 + w, w), fill: c.orange.lighten(70%), stroke: none)
  for (i, r) in snapT.enumerate() {
    let y1 = w - i * hy
    let h = calc.min(hy, y1)
    let sh = if calc.rem(i, 2) == 1 { 0.5 } else { 0 }
    cells-row(r, x0 + sh * a, y1, a, h, last: y1 - h < 0.031, xmax: x0 + w)
  }
  rect((x0, 0), (x0 + w, w), fill: none, stroke: 0.6pt + c.sub)
}
#let fig53 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 0.086
  let w = 48 * a
  let gap = 2.9
  let b = 0.34   // 近くで見たときの点の間隔
  let nn = 7
  let near(ox, oy, at, tri) = {
    let hy = if tri { 0.866 } else { 1 }
    let rows = if tri { 8 } else { nn }
    for i in range(rows) { for j in range(nn) {
      let sh = if tri and calc.rem(i, 2) == 1 { 0.5 } else { 0 }
      let col = if at(i, j) { c.blue } else { c.orange.lighten(55%) }
      circle((ox + (j + sh) * b, oy - i * hy * b), radius: 0.115, fill: col, stroke: none)
    } }
  }
  snapshot(snapF, 0, 0, a)
  far-tri(w + gap, a)
  content((w / 2, w + 0.1), anchor: "south", lab(size: 8.5pt)[正方格子])
  content((w + gap + w / 2, w + 0.1), anchor: "south", lab(size: 8.5pt)[三角格子])
  // 近くで見る：正方格子は 18〜24 行・20〜26 列、三角格子は 20〜27 行・7〜13 列
  let box(x0, r0, c0, nr, hy) = rect((x0 + c0 * a, w - (r0 + nr) * hy * a), (x0 + (c0 + nn) * a, w - r0 * hy * a), stroke: 1pt + c.red)
  box(0, 18, 20, nn, 1)
  box(w + gap, 20, 7, 8, 0.866)
  near(w + 0.4, w - 0.35, (i, j) => snapF.at(18 + i).clusters().at(20 + j) == "1", false)
  near(2 * w + gap + 0.4, w - 0.35, (i, j) => snapT.at(20 + i).clusters().at(7 + j) == "1", true)
  content((w + 0.4 + 3 * b, w - 0.35 - 6 * b - 0.3), anchor: "north", lab(size: 8pt, fill: c.red)[赤い枠を拡大])
  content((2 * w + gap + 0.4 + 3 * b, w - 0.35 - 6 * b - 0.3), anchor: "north", lab(size: 8pt, fill: c.red)[赤い枠を拡大])
})

// 図3.1　正方格子。中央の実際の向きは変えず、隣の4本だけを全体の平均で置き換える。
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let near = ((-1, 0, 1), (0, 1, 1), (1, 0, -1), (0, -1, 1))
  for (x, mean) in ((0, false), (7, true)) {
    for (u, v, sign) in near {
      let nx = x + u * 1.16
      let ny = v * 0.98
      line((x, 0), (nx, ny), stroke: (paint: c.line, thickness: 0.9pt))
      circle((nx, ny), radius: 0.37, fill: white, stroke: 0.5pt + c.line)
      spin(nx, ny, if mean { 0.5 } else { sign }, h: 0.29, w: 1.4pt)
    }
    circle((x, 0), radius: 0.38, fill: c.blue-l, stroke: 0.9pt + c.ink)
    spin(x, 0, 1, h: 0.29, w: 1.4pt)
  }
  arr((2.07, 0), (4.93, 0), color: c.sub)
  content((3.5, 0.5), lab()[隣を平均で置き換える])
  content((3.5, -0.45), lab()[$m = 0.5$ の例])
  content((0, -1.75), lab()[上が3本、下が1本])
  content((7, -1.75), lab()[隣の4本はどれも $+0.5$])
})
