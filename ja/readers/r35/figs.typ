// 読み物 第35巻の図（CeTZ）
// 曲線と棒はすべて式から描く。式と、図に書いた数は checks/check_r35.py で確かめる。
// 色の意味は本編 第35巻と同じ：左にいる分子＝青、右にいる分子＝橙（第1章）。状態数とエントロピー＝青、
// 傾きが正の温度＝橙、負の温度＝赤、圧力＝緑。分子の数（次元の数）が小さい・中くらい・大きい＝緑・橙・青。
// 章のファイルからは、使う図の名前だけを import する（companion.typ の部品を上書きしないように）。

#import "@preview/cetz:0.5.3"
#import "/template/common/physics.typ": c
#import "/template/common/figs.typ": arr, curve, lab, xy-axes, fplot

// ── 見取り図（はじめに 図0.1、おわりに 図0.2）─────────────────
// route: true のとき、この巻でたどった道を、章の番号つきの太い線で重ねる
#let map-draw(route: false) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let node(p, hw, hh, body, col, fc, dash: none) = {
    rect((p.at(0) - hw, p.at(1) - hh), (p.at(0) + hw, p.at(1) + hh), radius: 0.12, fill: fc, stroke: (paint: col, thickness: 1pt, dash: dash))
    content(p, align(center, par(leading: 0.45em, justify: false, first-line-indent: 0em, text(size: 9pt, fill: col, body))))
  }
  let st = (paint: c.sub, thickness: 0.8pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  let go(a, b) = line(a, b, stroke: st, mark: mk)
  let M = (1.3, 0)
  let W = (4.85, 0)
  let S = (8.85, 0)
  let T = (12.85, 1.2)
  let P = (12.85, -1.2)
  let G = (12.85, 0)
  let N = (12.85, 2.5)
  // 2つの世界
  rect((0, -2.1), (5.95, 2.95), radius: 0.15, fill: c.gray-l, stroke: none)
  rect((7.4, -2.1), (13.95, 2.95), radius: 0.15, fill: c.gray-l, stroke: none)
  content((0.2, 2.65), anchor: "west", lab(size: 8.5pt, fill: c.sub)[分子の並び方])
  content((7.6, 2.65), anchor: "west", lab(size: 8.5pt, fill: c.sub)[熱力学の量])
  if route {
    let rt = (paint: c.purple.transparentize(45%), thickness: 5pt, cap: "round")
    line((M.at(0) + 1.1, 0), (W.at(0) - 0.85, 0), stroke: rt)
    line((W.at(0), 1.15), (W.at(0), 0.45), stroke: rt)
    line((W.at(0) + 0.85, 0), (S.at(0) - 1.05, 0), stroke: rt)
    line((S.at(0) + 1.05, 0.2), (T.at(0) - 0.8, 1.1), stroke: rt)
    line((S.at(0) + 1.05, -0.2), (P.at(0) - 0.8, -1.1), stroke: rt)
    line((T.at(0), 1.6), (T.at(0), 2.16), stroke: rt)
  }
  node(M, 1.1, 0.52, [*微視状態*\ #text(size: 8pt)[1つの並び方]], c.ink, white)
  node((4.55, 1.55), 1.25, 0.4, [相空間のます目], c.sub, white)
  node((4.35, -1.45), 1.5, 0.5, [#text(size: 8pt)[同じ原子の入れかえは\ 1つと数える]], c.sub, white)
  node(W, 0.85, 0.42, [*状態数* $W$], c.blue, c.blue-l)
  node(S, 1.05, 0.52, [*エントロピー*\ $S$], c.blue, c.blue-l)
  node(T, 0.8, 0.4, [*温度* $T$], c.orange, c.orange-l)
  node(P, 0.8, 0.4, [*圧力* $P$], c.green, c.green-l)
  node(G, 0.98, 0.32, [*気体の法則*], c.ink, white)
  node(N, 0.95, 0.34, [*負の温度*], c.red, c.red-l)
  node((8.85, -1.55), 1.2, 0.36, [もどらない変化], c.sub, white)
  go((M.at(0) + 1.16, 0), (W.at(0) - 0.91, 0))
  content((3.2, 0.12), anchor: "south", lab(size: 8.5pt)[数える])
  go((W.at(0), 1.1), (W.at(0), 0.48))
  content((W.at(0) - 0.12, 0.8), anchor: "east", lab(size: 8pt)[つながった値も数える])
  go((W.at(0), -0.9), (W.at(0), -0.48))
  go((W.at(0) + 0.91, 0), (S.at(0) - 1.11, 0))
  content((6.68, 0.14), anchor: "south", lab(size: 8pt)[対数をとる])
  go((S.at(0) + 1.11, 0.22), (T.at(0) - 0.86, 1.1))
  content((11.2, 0.86), anchor: "south-east", lab(size: 8pt)[エネルギーで微分])
  go((S.at(0) + 1.11, -0.22), (P.at(0) - 0.86, -1.1))
  content((11.2, -0.86), anchor: "north-east", lab(size: 8pt)[体積で微分])
  go((T.at(0), 0.75), (T.at(0), 0.37))
  go((P.at(0), -0.75), (P.at(0), -0.37))
  go((T.at(0), 1.65), (T.at(0), 2.11))
  content((T.at(0) - 0.12, 1.88), anchor: "east", lab(size: 8pt)[エネルギーに上限があると])
  go((8.85, -0.57), (8.85, -1.14))
  if route {
    let tag(p, n) = {
      circle(p, radius: 0.2, fill: c.purple, stroke: none)
      content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
    }
    tag((3.2, -0.34), 1)
    tag((5.2, 0.8), 2)
    tag((6.68, -0.34), 3)
    tag((11.2, 0.3), 4)
    tag((11.2, -0.3), 5)
    tag((13.2, 1.88), 6)
  }
})
#let figmap = map-draw(route: false)
#let figmap2 = map-draw(route: true)

// ── 第1章 ─────────────────────────────────────────────
// 図1.1：4個の分子 A〜D が左右のどちらにいるか。16通りを、左にいる数 n ごとの列に並べる（本編 図1.1 と同じ配置）
#let mol-box(x, y, left, right) = {
  import cetz.draw: *
  let (w, h) = (2.0, 0.46)
  rect((x, y), (x + w, y + h), stroke: 0.6pt + c.sub, fill: white)
  line((x + w / 2, y), (x + w / 2, y + h), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  content((x + w / 4, y + h / 2), lab(size: 8pt, fill: c.blue, left))
  content((x + 3 * w / 4, y + h / 2), lab(size: 8pt, fill: c.orange, right))
}
#let cols11 = (
  (4, (("ABCD", ""),)),
  (3, (("ABC", "D"), ("ABD", "C"), ("ACD", "B"), ("BCD", "A"))),
  (2, (("AB", "CD"), ("AC", "BD"), ("AD", "BC"), ("BC", "AD"), ("BD", "AC"), ("CD", "AB"))),
  (1, (("A", "BCD"), ("B", "ACD"), ("C", "ABD"), ("D", "ABC"))),
  (0, (("", "ABCD"),)),
)
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for (k, col) in cols11.enumerate() {
    let (n, states) = col
    let x = k * 2.45
    for (i, s) in states.enumerate() { mol-box(x, i * 0.52, s.at(0), s.at(1)) }
    content((x + 1.0, -0.14), anchor: "north", lab(size: 8pt)[左に #n 個])
    content((x + 1.0, -0.54), anchor: "north", lab(size: 8.5pt, fill: c.sub)[#states.len() 通り])
  }
})

// 図1.2：左にいる割合の分布（山の高さを1にそろえる）。N = 4、100、10000
// W(n)/W(N/2) を、頂上から順に W(n+1)/W(n) = (N − n)/(n + 1) をかけて作る
#let ratios(N, kmax) = {
  let out = (1.0,)
  let r = 1.0
  for k in range(kmax) {
    let n = N / 2 + k
    r = r * (N - n) / (n + 1)
    out.push(r)
  }
  out
}
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 9.0
  let h = 1.05
  for (row, N, kmax, col, name) in ((2, 4, 2, c.green, [4個]), (1, 100, 50, c.orange, [100個]), (0, 10000, 250, c.blue, [1万個])) {
    let oy = row * 1.38
    line((-0.35, oy), (sx + 0.35, oy), stroke: (paint: c.sub, thickness: 0.5pt))
    content((-0.55, oy + 0.45), anchor: "east", lab(size: 9pt, fill: col, strong(name)))
    let r = ratios(N, kmax)
    if N <= 100 {
      let bw = if N == 4 { 0.5 } else { 0.075 }
      for k in range(kmax + 1) {
        for sg in (if k == 0 { (1,) } else { (1, -1) }) {
          let x = (0.5 + sg * k / N) * sx
          rect((x - bw / 2, oy), (x + bw / 2, oy + r.at(k) * h), fill: col.lighten(60%), stroke: (paint: col, thickness: 0.4pt))
        }
      }
    } else {
      let right = range(kmax + 1).map(k => ((0.5 + k / N) * sx, oy + r.at(k) * h))
      let left = range(1, kmax + 1).rev().map(k => ((0.5 - k / N) * sx, oy + r.at(k) * h))
      line(..left, ..right, close: true, fill: col.lighten(60%), stroke: (paint: col, thickness: 0.7pt))
    }
  }
  for (x, t) in ((0, [0%]), (0.25, [25%]), (0.5, [50%]), (0.75, [75%]), (1, [100%])) {
    line((x * sx, 0), (x * sx, -0.08), stroke: (paint: c.sub, thickness: 0.5pt))
    content((x * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  content((0.5 * sx, -0.55), anchor: "north", lab(size: 8pt, fill: c.sub)[左にいる分子の割合])
})

// ── 第2章 ─────────────────────────────────────────────
// 図2.1：長さ L の箱の中の原子。エネルギーが E 以下の点は長方形。面積 h のます目を敷く（ます目は大きく描いた）
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (W, H) = (5.2, 1.2)
  rect((0, -H), (W, H), fill: c.blue-l, stroke: 0.8pt + c.blue)
  for i in range(1, 13) { line((i * W / 13, -H), (i * W / 13, H), stroke: 0.4pt + c.line) }
  for j in range(1, 6) { line((0, -H + j * 2 * H / 6), (W, -H + j * 2 * H / 6), stroke: 0.4pt + c.line) }
  line((-0.3, 0), (W + 0.6, 0), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -H - 0.3), (0, H + 0.45), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((W + 0.66, 0), anchor: "west", lab(size: 8pt)[位置 $q$])
  content((0, H + 0.5), anchor: "south", lab(size: 8pt)[運動量 $p$])
  content((W, -H - 0.1), anchor: "north", lab(size: 8pt)[$L$])
  content((-0.1, H), anchor: "east", lab(size: 8pt)[$sqrt(2 m E)$])
  content((-0.1, -H), anchor: "east", lab(size: 8pt)[$-sqrt(2 m E)$])
  rect((9 * W / 13, H - 2 * H / 6), (10 * W / 13, H), fill: c.orange-l, stroke: 0.9pt + c.orange)
  line((9.5 * W / 13, H - H / 6), (9.5 * W / 13 + 0.5, H + 0.32), stroke: 0.5pt + c.orange)
  content((9.5 * W / 13 + 0.55, H + 0.34), anchor: "west", lab(size: 8pt, fill: c.orange)[ます目1つの面積 $h$])
})

// 図2.2：力を受けない原子の点の集まり。q → q + (定数)×p なので長方形が平行四辺形になる。底辺も高さも同じ
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (q0, a, p0, b, sh) = (0.5, 1.5, 0.45, 1.1, 3.6)
  line((-0.3, 0), (8.6, 0), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.3), (0, 2.0), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((8.66, 0), anchor: "west", lab(size: 8pt)[位置 $q$])
  content((0, 2.05), anchor: "south", lab(size: 8pt)[運動量 $p$])
  let P(q, p) = (q + sh * p, p)
  rect((q0, p0), (q0 + a, p0 + b), fill: c.blue-l, stroke: 0.8pt + c.blue)
  line(P(q0, p0), P(q0 + a, p0), P(q0 + a, p0 + b), P(q0, p0 + b), close: true, fill: c.orange-l, stroke: 0.8pt + c.orange)
  // 同じ点を、前とあとで
  for i in range(4) {
    for j in range(3) {
      let (q, p) = (q0 + a * (i + 0.5) / 4, p0 + b * (j + 0.5) / 3)
      circle((q, p), radius: 0.045, fill: c.blue, stroke: none)
      circle(P(q, p), radius: 0.045, fill: c.orange, stroke: none)
    }
  }
  content((q0 + a / 2, p0 + b + 0.08), anchor: "south", lab(size: 8pt, fill: c.blue)[はじめ])
  content((q0 + a / 2 + sh * (p0 + b), p0 + b + 0.08), anchor: "south", lab(size: 8pt, fill: c.orange)[しばらくあと])
  // 底辺と高さの印
  let mk = (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35)
  line((q0, p0 - 0.16), (q0 + a, p0 - 0.16), stroke: 0.6pt + c.ink, mark: mk)
  line((q0 + sh * p0, p0 - 0.16), (q0 + a + sh * p0, p0 - 0.16), stroke: 0.6pt + c.ink, mark: mk)
  content((3.75, p0 - 0.17), anchor: "west", lab(size: 8pt)[底辺は同じ])
  line((7.95, p0), (7.95, p0 + b), stroke: 0.6pt + c.ink, mark: mk)
  content((8.05, p0 + b / 2), anchor: "west", lab(size: 8pt)[高さも同じ])
})

// ── 第3章 ─────────────────────────────────────────────
// 図3.1：状態数はかけ算、肩の数（対数）は足し算
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let bx(x, w, t1, t2, col, fc) = {
    rect((x, 0), (x + w, 1.25), fill: fc, stroke: 0.9pt + col, radius: 2pt)
    content((x + w / 2, 0.85), lab(size: 8.5pt, fill: col, t1))
    content((x + w / 2, 0.38), lab(size: 10pt, fill: c.ink, t2))
  }
  bx(0, 2.9, [箱 A：分子4個], [$16 = 2^4$ 通り], c.blue, c.blue-l)
  bx(3.7, 2.9, [箱 B：分子3個], [$8 = 2^3$ 通り], c.blue, c.blue-l)
  bx(8.3, 3.6, [まとめて見ると], [$16 times 8 = 2^7$ 通り], c.blue, c.blue-l)
  content((3.3, 0.62), lab(size: 11pt)[$times$])
  arr((6.85, 0.62), (8.05, 0.62), color: c.sub, w: 0.9pt)
  content((1.45, -0.32), lab(size: 9pt)[*肩の数 $4$*])
  content((3.3, -0.32), lab(size: 11pt)[$+$])
  content((5.15, -0.32), lab(size: 9pt)[*肩の数 $3$*])
  arr((6.85, -0.32), (8.05, -0.32), color: c.sub, w: 0.9pt)
  content((10.1, -0.32), lab(size: 9pt)[*肩の数 $7$*])
})

// 図3.2：仕切りを取る（点の位置は、見やすく散らすために一度だけ決めて固定。本編 図4.2 と同じ）
#let dots-a = ((0.25, 0.3), (0.6, 0.85), (0.95, 0.45), (0.35, 1.25), (1.2, 1.05), (0.75, 1.5), (1.3, 0.2), (0.2, 1.65), (1.05, 1.7), (0.55, 0.15), (1.35, 1.45), (0.9, 1.05))
#let dots-b = ((0.3, 0.4), (0.9, 1.3), (1.6, 0.5), (2.3, 1.55), (2.75, 0.3), (0.55, 1.6), (1.25, 0.9), (2.0, 1.1), (2.55, 0.85), (1.85, 0.2), (0.25, 1.05), (1.4, 1.65))
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  rect((0, 0), (1.5, 1.9), fill: c.blue-l, stroke: none)
  rect((0, 0), (3.0, 1.9), stroke: 0.8pt + c.ink)
  line((1.5, 0), (1.5, 1.9), stroke: 1.6pt + c.ink)
  for p in dots-a { circle(p, radius: 0.06, fill: c.blue, stroke: none) }
  content((2.25, 0.95), lab(size: 8pt, fill: c.sub)[真空])
  content((1.5, -0.12), anchor: "north", lab(size: 8pt)[左半分に $N$ 個])
  arr((3.3, 0.95), (5.3, 0.95), color: c.sub, w: 0.9pt)
  content((4.3, 1.06), anchor: "south", lab(size: 8pt, fill: c.sub)[仕切りを取る])
  rect((5.6, 0), (8.6, 1.9), fill: c.blue-l, stroke: 0.8pt + c.ink)
  line((7.1, 0), (7.1, 1.9), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  for (x, y) in dots-b { circle((5.6 + x, y), radius: 0.06, fill: c.blue, stroke: none) }
  content((7.1, -0.12), anchor: "north", lab(size: 8pt)[居場所はどれも2倍：状態数は $2^N$ 倍])
})

// 図3.3：左右の入れかわりのまね。全部が左から始め、1回ごとに、どの分子も5分の1の確率で、左右をでたらめに選び直す。
// 数は Python の random（種 1）で一度だけ作って固定した。作り直しと照らし合わせは checks/check_r35.py
#let run4 = (4, 3, 3, 3, 3, 4, 4, 4, 3, 2, 2, 2, 2, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 1, 1, 2, 2, 3, 3, 4, 4, 4, 3, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3, 4, 4, 4, 4, 4, 4, 4, 4, 2, 2, 2, 2, 1, 3, 3, 2, 2, 3, 2, 2, 2, 3, 3, 3, 3, 3, 3, 3, 1, 0, 0, 1, 1, 1, 0, 0, 0, 2, 2, 1, 1, 1, 1, 2, 2, 2, 2, 2, 1, 0, 0, 0, 0, 1, 2, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 2, 3, 3, 3, 2, 3, 3, 3, 3, 3, 3, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 1, 1, 1, 2, 1, 1, 2, 2, 2, 2, 2, 2, 4, 4, 3, 3, 2, 2, 3, 3, 2, 3, 3, 3, 1, 0, 0, 0, 0, 0, 0, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 3, 3, 3, 3, 3, 3, 3, 3, 3, 2, 3, 3, 3, 3, 3, 2, 2, 2, 2, 2, 3, 3, 3, 3, 3, 3, 3)
#let run100 = (100, 91, 86, 77, 69, 63, 57, 54, 58, 57, 55, 52, 48, 51, 52, 54, 58, 54, 56, 53, 54, 53, 54, 51, 50, 48, 48, 46, 43, 42, 47, 48, 46, 43, 42, 45, 51, 49, 52, 54, 50, 50, 48, 53, 53, 49, 45, 43, 48, 45, 47, 48, 47, 47, 49, 46, 43, 43, 40, 41, 46, 53, 57, 55, 50, 44, 45, 48, 50, 51, 49, 50, 51, 49, 45, 46, 50, 48, 49, 51, 50, 51, 49, 51, 53, 50, 54, 57, 53, 58, 57, 54, 52, 50, 50, 53, 53, 52, 51, 51, 56, 53, 50, 50, 48, 48, 48, 49, 53, 51, 58, 57, 61, 57, 54, 54, 56, 57, 56, 59, 51, 53, 58, 57, 58, 58, 58, 55, 57, 56, 58, 57, 55, 56, 56, 53, 53, 51, 58, 59, 56, 55, 48, 44, 43, 46, 45, 44, 48, 45, 48, 51, 54, 50, 47, 47, 45, 46, 48, 43, 41, 41, 45, 42, 40, 44, 43, 42, 43, 47, 49, 49, 44, 47, 44, 47, 48, 48, 47, 46, 48, 48, 54, 53, 52, 57, 54, 55, 49, 50, 46, 46, 44, 46, 46, 47, 47, 44, 46, 45, 48)
#let run10k = (10000, 8989, 8176, 7500, 6968, 6588, 6267, 6009, 5810, 5604, 5518, 5389, 5247, 5154, 5126, 5051, 5078, 5036, 5020, 5033, 5080, 5107, 5053, 5040, 5059, 5089, 5107, 5072, 5020, 5043, 4979, 5016, 4980, 4970, 4982, 5006, 5011, 4965, 5015, 5024, 5016, 4966, 4952, 4970, 4973, 4982, 4997, 4967, 4962, 4974, 5012, 5014, 4959, 4918, 4926, 4954, 4967, 4901, 4876, 4880, 4880, 4866, 4871, 4805, 4897, 4878, 4914, 4936, 4927, 4947, 5007, 5036, 5045, 5008, 5025, 5077, 5043, 5005, 4997, 4950, 4931, 4874, 4932, 4888, 4908, 4916, 4958, 4941, 4979, 5016, 4998, 5008, 4982, 5002, 5001, 5054, 5053, 5074, 5060, 5008, 5017, 5078, 5048, 5017, 5060, 5069, 5000, 4945, 4988, 4987, 4991, 4966, 5018, 5050, 5010, 5004, 4990, 4983, 4972, 4938, 4959, 4963, 4987, 4975, 4949, 4967, 4962, 4980, 4967, 4998, 4983, 4981, 4992, 4934, 4942, 4967, 4989, 5069, 5095, 5109, 5080, 5095, 5045, 4983, 4942, 4962, 5001, 5075, 5029, 5026, 5008, 5019, 5042, 5037, 5059, 5047, 4989, 5013, 4991, 4997, 5053, 5025, 5046, 5060, 5045, 5043, 5049, 5029, 5039, 5037, 5055, 4999, 4965, 4990, 5031, 5087, 5070, 5015, 5022, 5035, 5025, 5038, 5047, 5050, 5024, 5050, 5037, 5050, 5029, 5010, 5040, 5044, 5024, 4988, 5006, 4943, 4983, 5014, 4995, 4944, 4947)
#let fig33 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.05
  let h = 1.15
  for (row, N, data, col, name) in ((2, 4, run4, c.green, [4個]), (1, 100, run100, c.orange, [100個]), (0, 10000, run10k, c.blue, [1万個])) {
    let oy = row * 1.6
    line((0, oy), (200 * sx + 0.2, oy), stroke: 0.4pt + c.line)
    line((0, oy + h), (200 * sx + 0.2, oy + h), stroke: 0.4pt + c.line)
    line((0, oy + h / 2), (200 * sx + 0.2, oy + h / 2), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
    line((0, oy), (0, oy + h), stroke: 0.5pt + c.sub)
    line(..data.enumerate().map(((i, v)) => (i * sx, oy + v / N * h)), stroke: (paint: col, thickness: 0.9pt))
    content((-0.1, oy + h), anchor: "east", lab(size: 8pt, fill: c.sub)[全部が左])
    content((-0.1, oy + h / 2), anchor: "east", lab(size: 8pt, fill: c.sub)[半分])
    content((200 * sx + 0.35, oy + h / 2), anchor: "west", lab(size: 9pt, fill: col, strong(name)))
  }
  for k in (0, 50, 100, 150, 200) {
    line((k * sx, 0), (k * sx, -0.07), stroke: 0.5pt + c.sub)
    content((k * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[#k])
  }
  content((100 * sx, -0.5), anchor: "north", lab(size: 8pt, fill: c.sub)[回数（時間のかわり）])
})

// ── 第4章 ─────────────────────────────────────────────
// 図4.1：粒子3個ずつの2組で7粒を分ける。1組で q 粒を分ける並び方は (q + 2)(q + 1)/2 通り
#let c2(q) = calc.quo((q + 2) * (q + 1), 2)
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.25
  let sy = 0.0145
  line((-0.6, 0), (7 * sx + 0.6, 0), stroke: 0.5pt + c.sub)
  for r in range(8) {
    let l = 7 - r
    let w = c2(l) * c2(r)
    let hot = r == 1
    rect((r * sx - 0.36, 0), (r * sx + 0.36, w * sy), fill: if hot { c.blue.lighten(35%) } else { c.blue-l }, stroke: 0.8pt + c.blue)
    content((r * sx, w * sy + 0.06), anchor: "south", lab(size: 8.5pt, fill: c.blue)[#w])
    content((r * sx, -0.14), anchor: "north", lab(size: 8pt)[#l 粒])
    content((r * sx, -0.52), anchor: "north", lab(size: 8pt)[#r 粒])
  }
  content((-0.75, -0.14), anchor: "north-east", lab(size: 8pt, fill: c.sub)[左の組])
  content((-0.75, -0.52), anchor: "north-east", lab(size: 8pt, fill: c.sub)[右の組])
  content((-0.75, 1.0), anchor: "east", lab(size: 8pt, fill: c.sub, w: 1.6cm)[全体の\ 並び方の数])
  // はじめの分け方から、増える向きへ
  let y0(r) = c2(7 - r) * c2(r) * sy
  for k in (1, 2) {
    arr((k * sx + 0.3, y0(k) + 0.26), ((k + 1) * sx - 0.32, y0(k + 1) + 0.26), color: c.ink, w: 0.9pt)
  }
  content((1 * sx - 0.1, y0(1) + 0.45), anchor: "south", lab(size: 8pt)[はじめ])
})

// 図4.2：S = ln E（単位は省く）の曲線と、E = 1（冷たい）・E = 3（熱い）の接線。同じ幅 0.5 のエネルギーを渡したときの増減
#let S42(e) = calc.ln(e)
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.3
  let sy = 1.5
  let y0 = 0.95  // 縦の位置をずらして描く（縦軸の値は書かない）
  let P(e) = (e * sx, (S42(e) + y0) * sy)
  line((0, 0), (4.0 * sx, 0), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 2.6 * sy), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4.0 * sx + 0.06, 0), anchor: "west", lab(size: 8pt)[エネルギー $E$])
  content((0, 2.6 * sy + 0.05), anchor: "south", lab(size: 8pt)[エントロピー $S$])
  line(..range(91).map(i => P(0.45 + 3.4 * i / 90)), stroke: 1.3pt + c.blue)
  let d = 0.5
  // 接線
  for (e, w) in ((1, 0.52), (3, 0.85)) {
    line(((e - w) * sx, (S42(e) - w / e + y0) * sy), ((e + w) * sx, (S42(e) + w / e + y0) * sy), stroke: 1pt + c.orange)
  }
  // 同じ幅のエネルギーを渡す
  let (a, b) = (P(1), P(1 + d))
  line(a, (b.at(0), a.at(1)), stroke: 0.7pt + c.ink, mark: (end: "stealth", fill: c.ink, scale: 0.4))
  line((b.at(0), a.at(1)), b, stroke: 2.4pt + c.blue)
  content((b.at(0) + 0.1, (a.at(1) + b.at(1)) / 2), anchor: "west", lab(size: 8pt, fill: c.blue)[大きく増える])
  let (a2, b2) = (P(3), P(3 - d))
  line(a2, (b2.at(0), a2.at(1)), stroke: 0.7pt + c.ink, mark: (end: "stealth", fill: c.ink, scale: 0.4))
  line((b2.at(0), a2.at(1)), b2, stroke: 2.4pt + c.blue)
  content((b2.at(0) - 0.1, a2.at(1) + 0.02), anchor: "south-east", lab(size: 8pt, fill: c.blue)[少し減る])
  circle(a, radius: 0.07, fill: c.ink, stroke: none)
  circle(a2, radius: 0.07, fill: c.ink, stroke: none)
  content((a.at(0) + 0.05, a.at(1) - 0.16), anchor: "north-west", lab(size: 8.5pt)[冷たい物（傾きが急）])
  content((a2.at(0) + 0.05, a2.at(1) - 0.14), anchor: "north-west", lab(size: 8.5pt)[熱い物（傾きがゆるい）])
  // 渡すエネルギー
  line((b2.at(0), 0.3), (b.at(0), 0.3), stroke: 0.9pt + c.ink, mark: (end: "stealth", fill: c.ink, scale: 0.5))
  content(((b.at(0) + b2.at(0)) / 2, 0.42), anchor: "south", lab(size: 8pt)[同じ量のエネルギー])
})

// ── 第5章 ─────────────────────────────────────────────
// 図5.1：皮の厚さが半径の1割の「みかん」と、次元ごとの皮の体積の割合 1 − 0.9^n
#let skin(n) = 1 - calc.pow(0.9, n)
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.25
  circle((0, 1.25), radius: R, fill: c.green.lighten(45%), stroke: 0.8pt + c.green)
  circle((0, 1.25), radius: 0.9 * R, fill: white, stroke: 0.5pt + c.green)
  line((0, 1.25), (0.9 * R, 1.25), stroke: 0.6pt + c.sub)
  content((0.45 * R, 1.33), anchor: "south", lab(size: 8pt, fill: c.sub)[0.9])
  line((0.95 * R, 1.25), (R + 0.35, 1.7), stroke: 0.5pt + c.sub)
  content((R + 0.4, 1.75), anchor: "west", lab(size: 8pt, fill: c.sub)[皮 0.1])
  let (ox, sy) = (4.4, 2.2)
  line((ox - 0.2, 0), (ox + 6.4, 0), stroke: 0.5pt + c.sub)
  for (k, n, col, t) in ((0, 3, c.green, [27%]), (1, 30, c.orange, [96%]), (2, 300, c.blue, [ほぼ全部])) {
    let x = ox + 0.9 + 2.2 * k
    rect((x - 0.5, 0), (x + 0.5, sy), fill: white, stroke: (paint: c.line, thickness: 0.7pt))
    rect((x - 0.5, 0), (x + 0.5, skin(n) * sy), fill: col.lighten(60%), stroke: 0.8pt + col)
    content((x, sy + 0.12), anchor: "south", lab(size: 8.5pt, fill: col, strong(t)))
    content((x, -0.12), anchor: "north", lab(size: 8pt)[#n 次元])
  }
  content((ox + 3.1, -0.52), anchor: "north", lab(size: 8pt, fill: c.sub)[球の体積のうち、皮が占める割合])
  content((0, -0.52), anchor: "north", lab(size: 8pt, fill: c.sub)[半径1の球（切り口）])
})

// 図5.3：(a) 同じ気体に仕切りを入れる。(b) 違う種類の気体の仕切りを取る（点の位置は本編 図7.2 と同じもので固定）
#let pts-l = ((0.25, 0.35), (0.7, 1.15), (1.1, 0.5), (0.4, 1.55), (1.25, 1.35), (0.85, 0.2), (0.2, 0.95), (1.05, 0.9))
#let pts-r = ((1.75, 0.4), (2.3, 1.2), (2.6, 0.35), (1.95, 1.6), (2.75, 1.5), (2.15, 0.75), (1.7, 1.1), (2.55, 0.85))
#let mix-a = ((0.25, 0.35), (1.7, 1.15), (2.6, 0.5), (0.4, 1.55), (2.25, 1.35), (0.85, 0.2), (1.2, 0.95), (2.85, 0.9))
#let mix-b = ((1.75, 0.4), (0.7, 1.2), (2.2, 0.25), (1.35, 1.6), (0.25, 1.1), (2.4, 0.8), (1.05, 0.6), (2.7, 1.6))
#let fig53 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let frame(x0, wall) = {
    rect((x0, 0), (x0 + 3.0, 1.8), stroke: 0.8pt + c.ink)
    if wall { line((x0 + 1.5, 0), (x0 + 1.5, 1.8), stroke: 1.6pt + c.ink) }
  }
  let ball(x0, p) = circle((x0 + p.at(0), p.at(1)), radius: 0.06, fill: c.blue, stroke: none)
  let sq(x0, p) = rect((x0 + p.at(0) - 0.06, p.at(1) - 0.06), (x0 + p.at(0) + 0.06, p.at(1) + 0.06), fill: c.orange, stroke: none)
  for p in pts-l + pts-r { ball(0, p); ball(3.7, p) }
  frame(0, false)
  frame(3.7, true)
  arr((3.08, 0.9), (3.62, 0.9), color: c.sub, w: 0.9pt)
  content((3.35, -0.12), anchor: "north", lab(size: 8pt)[(a) 同じ気体に、仕切りを入れる])
  for p in pts-l { ball(7.4, p) }
  for p in pts-r { sq(7.4, p) }
  for p in mix-a { ball(11.1, p) }
  for p in mix-b { sq(11.1, p) }
  frame(7.4, true)
  frame(11.1, false)
  arr((10.48, 0.9), (11.02, 0.9), color: c.sub, w: 0.9pt)
  content((10.75, -0.12), anchor: "north", lab(size: 8pt)[(b) 違う種類の気体で、仕切りを取る])
})

// 図5.4：2個の原子の位置の正方形。入れかえは対角線での折り返し（本編 図7.1 と同じ）
#let fig54 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let L = 2.6
  line((0, 0), (L, 0), (L, L), close: true, fill: c.blue-l, stroke: none)
  rect((0, 0), (L, L), stroke: 0.8pt + c.ink)
  line((0, 0), (L, L), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"))
  line((-0.2, 0), (L + 0.5, 0), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.2), (0, L + 0.45), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((L + 0.56, 0), anchor: "west", lab(size: 8pt)[原子1の位置])
  content((0, L + 0.5), anchor: "south", lab(size: 8pt)[原子2の位置])
  let P = (2.0, 0.8)
  let Q = (0.8, 2.0)
  line(P, Q, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  circle(P, radius: 0.08, fill: c.blue, stroke: none)
  circle(Q, radius: 0.08, fill: c.orange, stroke: none)
  line(P, (L + 0.25, P.at(1)), stroke: 0.4pt + c.blue)
  content((L + 0.3, P.at(1)), anchor: "west", lab(size: 8pt, fill: c.blue)[原子1が右、原子2が左])
  line(Q, (-0.25, Q.at(1)), stroke: 0.4pt + c.orange)
  content((-0.3, Q.at(1)), anchor: "east", lab(size: 8pt, fill: c.orange)[原子1が左、原子2が右])
})

// ── 第6章 ─────────────────────────────────────────────
// 図6.1：2準位系のエントロピー S/(N k_B) = −x ln x − (1 − x) ln(1 − x)（x = 上の準位にいる割合）と、4個の要素の絵
#let s61(x) = if x <= 0 or x >= 1 { 0 } else { -x * calc.ln(x) - (1 - x) * calc.ln(1 - x) }
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (8.8, 3.3)
  line((-0.3, 0), (sx + 0.6, 0), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.1), (0, 0.86 * sy), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((sx + 0.66, 0), anchor: "west", lab(size: 8pt)[エネルギー])
  content((0, 0.87 * sy), anchor: "south", lab(size: 8pt)[エントロピー $S$])
  fplot(s61, 0.0005, 0.9995, sx: sx, sy: sy, n: 200, stroke: 1.3pt + c.blue)
  for (x0, col, w) in ((0.2, c.orange, 0.13), (0.5, c.sub, 0.12), (0.8, c.red, 0.13)) {
    let sl = calc.ln((1 - x0) / x0)
    line(((x0 - w) * sx, (s61(x0) - w * sl) * sy), ((x0 + w) * sx, (s61(x0) + w * sl) * sy), stroke: 1pt + col)
    circle((x0 * sx, s61(x0) * sy), radius: 0.06, fill: col, stroke: none)
  }
  content((0.3 * sx, 0.42 * sy), anchor: "north", lab(size: 8.5pt, fill: c.orange, w: 2.4cm)[傾きが正\ $T > 0$])
  content((0.7 * sx, 0.42 * sy), anchor: "north", lab(size: 8.5pt, fill: c.red, w: 2.4cm)[傾きが負\ $T < 0$])
  content((0.5 * sx, s61(0.5) * sy + 0.1), anchor: "south", lab(size: 8pt, fill: c.sub)[傾きが0：$T$ は無限大])
  // 4個の要素
  for n in range(5) {
    let x = n / 4 * sx
    let (yl, yu) = (-1.15, -0.55)
    for y in (yl, yu) { line((x - 0.55, y), (x + 0.55, y), stroke: 0.7pt + c.sub) }
    for i in range(4) {
      circle((x - 0.42 + 0.28 * i, (if i < n { yu } else { yl }) + 0.1), radius: 0.09, fill: c.ink, stroke: none)
    }
    content((x, -1.28), anchor: "north", lab(size: 8.5pt)[#calc.binom(4, n) 通り])
  }
  content((-0.7, -0.5), anchor: "east", lab(size: 8pt, fill: c.sub)[上の準位])
  content((-0.7, -1.1), anchor: "east", lab(size: 8pt, fill: c.sub)[下の準位])
})

// 図6.2：上の準位にいる割合 1/(e^(ε/(k_B T)) + 1)（横は k_B T/ε）
#let up62(t) = if t <= 0 { 0 } else { 1 / (calc.exp(1 / t) + 1) }
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.7, 4.4)
  line((-0.2, 0), (5.35 * sx, 0), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.2), (0, 0.62 * sy), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((5.35 * sx + 0.06, 0), anchor: "west", lab(size: 8pt)[$k_upright(B) T \/ epsilon$])
  content((0, 0.62 * sy + 0.05), anchor: "south", lab(size: 8pt)[上の準位にいる割合])
  for k in (1, 2, 3, 4, 5) {
    line((k * sx, 0), (k * sx, -0.07), stroke: 0.5pt + c.sub)
    content((k * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  line((0, 0.5 * sy), (5.2 * sx, 0.5 * sy), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"))
  content((-0.1, 0.5 * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[半分])
  fplot(up62, 0.06, 5.2, sx: sx, sy: sy, n: 160, stroke: 1.3pt + c.orange)
  for (t, name) in ((0.5, [12%]), (1, [27%]), (5, [45%])) {
    circle((t * sx, up62(t) * sy), radius: 0.065, fill: c.orange, stroke: none)
    content((t * sx + 0.08, up62(t) * sy - 0.06), anchor: "north-west", lab(size: 8pt, fill: c.orange, name))
  }
})

// 図6.3：冷たい → 熱い の並び。ε/k_B = 300 K の2準位系で、上の準位にいる割合 x の位置に、温度を書く
#let x63(T) = 1 / (calc.exp(300 / T) + 1)
#let fig63 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 11.0
  line((-0.4, 0), (sx + 0.6, 0), stroke: 1.2pt + c.ink, mark: (end: "stealth", fill: c.ink, scale: 0.6))
  line((0, 0), (0.5 * sx, 0), stroke: 3pt + c.orange.lighten(30%))
  line((0.5 * sx, 0), (sx, 0), stroke: 3pt + c.red.lighten(30%))
  for (x, t, col, p) in (
    (0, [$+0$~K], c.orange, [0%]), (x63(300), [$+300$~K], c.orange, [27%]), (0.5, [$plus.minus infinity$], c.ink, [50%]),
    (x63(-300), [$-300$~K], c.red, [73%]), (1, [$-0$~K], c.red, [100%]),
  ) {
    line((x * sx, -0.12), (x * sx, 0.12), stroke: 0.9pt + c.ink)
    content((x * sx, 0.2), anchor: "south", lab(size: 9pt, fill: col, t))
    content((x * sx, -0.2), anchor: "north", lab(size: 8pt, fill: c.sub, p))
  }
  content((-0.5, 0.75), anchor: "west", lab(size: 8.5pt)[冷たい])
  content((sx + 0.6, 0.75), anchor: "east", lab(size: 8.5pt)[熱い])
  content((0.5 * sx, -0.6), anchor: "north", lab(size: 8pt, fill: c.sub)[上の準位にいる割合])
})

// 図5.2　単原子理想気体。粒子数を固定し、E と V は基準値との比で描く。
// 中央の点は E = V = 1。右の断面図の破線はその点での接線。
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s(e, v) = 1.5 * calc.ln(e) + calc.ln(v)
  let p(e, v) = (1.6 * e - v, 0.56 * s(e, v) + 0.55 * v)
  let grid = (paint: c.blue.transparentize(55%), thickness: 0.55pt)
  for i in range(9) {
    let u = 0.4 + i * 0.2
    curve(t => p(t, u), 0.4, 2, stroke: grid)
    curve(t => p(u, t), 0.4, 2, stroke: grid)
  }
  curve(t => p(t, 1), 0.4, 2, stroke: 1.6pt + c.orange)
  curve(t => p(1, t), 0.4, 2, stroke: 1.6pt + c.green)
  circle(p(1, 1), radius: 0.08, fill: c.ink, stroke: none)
  content((2.5, 1.14), lab(fill: c.orange)[$E$])
  content((-0.65, 1.65), lab(fill: c.green)[$V$])
  content((0.7, 2.45), lab(fill: c.blue)[エントロピーの面])
  for (x, a, label, fixed, slope, col) in (
    (3.73, 1.5, [$E$], [体積一定], [$1 \/ T$], c.orange),
    (7.98, 1, [$V$], [エネルギー一定], [$P \/ T$], c.green),
  ) {
    let q(t, h) = (x + 1.76 * t, 0.68 + 0.95 * h)
    arr((x, -0.94), (x, 1.98), color: c.sub)
    arr((x, -0.94), (x + 3.68, -0.94), color: c.sub)
    content((x - 0.22, 1.97), lab()[$S$])
    content((x + 3.84, -0.94), lab()[#label])
    content((x + 1.82, 2.45), lab()[#fixed])
    curve(t => q(t, a * calc.ln(t)), 0.4, 2, stroke: 1.4pt + col)
    line(q(0.32, -0.68 * a), q(1.94, 0.94 * a), stroke: (paint: c.ink, thickness: 0.85pt, dash: "dashed"))
    circle(q(1, 0), radius: 0.08, fill: c.ink, stroke: none)
    content((x + 2.54, -0.29), lab()[傾き #slope])
  }
})
