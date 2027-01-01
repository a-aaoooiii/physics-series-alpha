#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の確認問題3.1 は半円の弧の電場を求め、別冊の注で「弧と無限に長い直線は同じ」と述べる。ここはその考えを、有限の針金と「見込む角」に広げて使い、どんな三角形の針金にも電場が0になる点があることを示す。

// 図1：点 P と針金、P を中心とする半径 s の円弧。小さな角の部分を両方に描く
#let fig-arc = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 2.2
  let (b1, b2) = (-30deg, 55deg)
  // P から、垂線（真上）から角 b の向き、距離 r の点
  let at(b, r) = (r * calc.sin(b), r * calc.cos(b))
  let on(b) = at(b, s / calc.cos(b))
  // 見込む角のおうぎ形
  line((0, 0), on(b1), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  line((0, 0), on(b2), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  // 垂線
  line((0, 0), (0, s), stroke: (paint: c.sub, thickness: 0.5pt))
  line((0, s - 0.16), (0.16, s - 0.16), (0.16, s), stroke: (paint: c.sub, thickness: 0.5pt))
  content((-0.07, 1.35), anchor: "east", lab[$s$])
  // 針金と弧
  line(on(b1), on(b2), stroke: (paint: c.red, thickness: 2pt))
  curve(t => at(t * 1deg, s), -30, 55, stroke: (paint: c.blue, thickness: 1.4pt, dash: "dashed"))
  // 小さな部分
  let (c1, c2) = (34deg, 40deg)
  line((0, 0), on(c1), stroke: (paint: c.orange, thickness: 0.5pt))
  line((0, 0), on(c2), stroke: (paint: c.orange, thickness: 0.5pt))
  line(on(c1), on(c2), stroke: (paint: c.orange, thickness: 4pt))
  curve(t => at(t * 1deg, s), 34, 40, n: 6, stroke: (paint: c.orange, thickness: 4pt))
  content((on(b2).at(0) + 0.1, s), anchor: "west", lab(fill: c.red)[針金])
  content((at(-30deg, s).at(0) - 0.12, at(-30deg, s).at(1) - 0.18), anchor: "east", lab(fill: c.blue)[円弧（半径 $s$）])
  // 見込む角 ψ
  curve(t => at(t * 1deg, 0.5), -30, 55, stroke: (paint: c.ink, thickness: 0.6pt))
  content(at(12deg, 0.74), lab[$psi$])
  circle((0, 0), radius: 0.05, fill: c.ink, stroke: none)
  content((0, -0.1), anchor: "north", lab[P])
})

#problem([2], level: "hyojun", title: [三角形の針金の中に、電場が0の点がある], fuda: "17-3", time: [35分], types: ([作図], [説明]))[
  細いまっすぐな針金に、線電荷密度 $lambda$（$lambda > 0$）の電荷が一様に固定されています。針金の太さは無視します。針金の外の点 P から、針金をのばした直線までの距離を $s$ とします。針金の両端と P を結ぶ2本の線分がつくる角 $psi$ を、「P から針金を見込む角」と呼びます（図1）。

  #zu([1], fig-arc, [点 P から見た針金（赤）と、P を中心とする半径 $s$ の円弧（青の破線）。橙は、P から見て同じ小さな角の範囲にある部分。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　P を中心とする半径 $s$ の円弧で、P から見て針金と同じ角の範囲をおおうものを考えます。円弧にも、同じ線電荷密度 $lambda$ の電荷があるとします。針金が P につくる電場は、この円弧が P につくる電場に等しいことを、P から見て同じ小さな角の範囲にある部分どうしを比べて示しなさい。],
    [(2)　針金が P につくる電場の大きさを、$lambda$、$s$、$psi$ で表しなさい。電場はどちらを向きますか。],
    [(3)　同じ $lambda$ の3本の針金で、三角形を作ります。どんな形の三角形でも、3つの辺のすべてに内側から接する円の中心では、電場が0になることを示しなさい。],
    [(4)　辺の長さの比が $3 : 4 : 5$ の直角三角形で、(3) の円の半径を $r_0$ とします。いちばん長い辺の針金だけを取り去ると、同じ点の電場の大きさは、$lambda \/ (2 pi epsilon_0 r_0)$ の何倍になりますか。向きも図に描きなさい。$sin 67.5 degree = 0.924$ です。],
    [(5)　同じ $lambda$ の4本の針金で、正方形ではない長方形を作ります。長方形の中心の電場も0です。その理由を、(3) との違いがわかるように説明しなさい。],
  )
]
