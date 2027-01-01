#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題5.1・5.2・5.3 は、列が作る図形の面積・体積と、1次独立かどうかを、数の行列で調べる。ここは、1 の並ぶ列をつけて「点の位置」を行列式に入れ、三角形の面積と、3点が一直線にある条件（直線の式）を読み取る。列の操作を「原点の取りかえ」と読むのも、本編にない。

// 図1：3点 P1(1, 1)、P2(4, 2)、P3(2, 5) と三角形
#let fig-k05 = cetz.canvas(length: 0.72cm, {
  import cetz.draw: *
  for k in range(1, 6) { line((k, 0), (k, 6), stroke: (paint: c.line, thickness: 0.4pt)) }
  for k in range(1, 7) { line((0, k), (5, k), stroke: (paint: c.line, thickness: 0.4pt)) }
  line((1, 1), (4, 2), (2, 5), close: true, fill: c.blue-l, stroke: (paint: c.blue, thickness: 1.2pt))
  xy-axes(x0: 0, x1: 5, y0: 0, y1: 6, sx: 1, sy: 1, xt: (1, 2, 3, 4, 5), yt: (1, 2, 3, 4, 5, 6), xl: [$x$], yl: [$y$])
  for (x, y) in ((1, 1), (4, 2), (2, 5)) { circle((x, y), radius: 0.09, fill: c.ink, stroke: none) }
  let l(p, a, t) = content(p, anchor: a, box(fill: white, inset: 1.2pt, lab(t)))
  l((1.05, 0.82), "north-west", [$upright(P)_1 (1, 1)$])
  l((4.18, 2.0), "west", [$upright(P)_2 (4, 2)$])
  l((2.15, 5.1), "south-west", [$upright(P)_3 (2, 5)$])
})

#problem([5], level: "kihon", title: [3つの点と、行列式], fuda: "8-5", time: [15分], types: ([説明],))[
  平面の3点 $upright(P)_1 (x_1, y_1)$、$upright(P)_2 (x_2, y_2)$、$upright(P)_3 (x_3, y_3)$ の座標の左に1をつけて行に並べ、次の行列式 $D$ を作ります。
  $ D = det mat(1, x_1, y_1; 1, x_2, y_2; 1, x_3, y_3) $
  #zu([1], fig-k05, [(1) で使う3点と、3点を頂点とする三角形。])
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　行の操作で1列目に0を作り、$D$ を2行2列の行列式で表しなさい。それを使って、$|D|$ が、3点を頂点とする三角形の面積の2倍であることを示しなさい。また、図1の3点 $(1, 1)$、$(4, 2)$、$(2, 5)$ について、$D$ と三角形の面積を求めなさい。],
    [(2)　$D = 0$ となるのは、3点がどのように並ぶときですか。このことを使って、2点 $(1, 1)$、$(4, 2)$ を通る直線の式を、行列式から求めなさい。また、点 $(k, 5)$ がこの直線の上にあるとき、$k$ の値を求めなさい。],
    [(3)　3点をすべて同じだけずらして、$(x_i, y_i)$ を $(x_i + a, y_i + b)$ に変えます。$D$ の値が変わらないことを、行列式の列の性質を使って説明しなさい。また、このとき1の並ぶ列がしている役目を、図形の言葉で説明しなさい。],
  )
]
