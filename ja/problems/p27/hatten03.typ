#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題6.1 は板のない平面のグリーン関数、確認問題5.3 はばねの床の上の弦、第6節 ステップ4 は板が1枚の像。ここは板が2枚の線電荷で、2つを組み合わせて級数を作り、複素数の対数で閉じた形にまとめ、板に現れる電荷の合計を、像も級数も使わずに第2の恒等式から出す。

// 図1：接地した2枚の板と線電荷（断面）
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let W = 3.6
  let d = 1.9
  let st = (paint: c.sub, thickness: 0.5pt)
  rect((-W, d), (W, d + 0.2), fill: c.gray-l, stroke: none)
  rect((-W, -0.2), (W, 0), fill: c.gray-l, stroke: none)
  line((-W, d), (W, d), stroke: (paint: c.ink, thickness: 1pt))
  line((-W, 0), (W, 0), stroke: (paint: c.ink, thickness: 1pt))
  line((0, -0.5), (0, d + 0.6), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, d + 0.66), anchor: "south", lab(size: 8pt, fill: c.sub)[$z$])
  arr((W + 0.1, 0), (W + 0.7, 0), color: c.sub, w: 0.5pt, s: 0.4)
  content((W + 0.76, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  circle((0, 0.7), radius: 0.075, fill: c.red, stroke: none)
  content((0.14, 0.72), anchor: "west", lab(size: 8.5pt, fill: c.red)[線電荷 $lambda$])
  content((-0.12, 0.7), anchor: "east", lab(size: 8.5pt)[$z_0$])
  line((-W + 0.35, 0), (-W + 0.35, d), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((-W + 0.45, d / 2), anchor: "west", lab(size: 8.5pt)[$d$])
  content((W + 0.12, d + 0.02), anchor: "west", lab(size: 8.5pt)[接地])
})

#problem([3], level: "hatten", title: [接地した2枚の板のあいだの線電荷], fuda: "27-5, 27-6, 27-8, 25-5", time: [85分], types: ([長い計算],))[
  接地した平行で広い導体の板が、平面 $z = 0$ と $z = d$ にあります。板のあいだの $x = 0$、$z = z_0$（$0 < z_0 < d$）に、細くてまっすぐな線電荷を、紙面に垂直な $y$ の向きに置きます（図1）。長さあたりの電荷は $lambda$ で、線はどこまでものびています。板のあいだの静電ポテンシャル $phi(x, z)$ は、次の式を満たします。
  $ (partial^2 phi) / (partial x^2) + (partial^2 phi) / (partial z^2) = -lambda / epsilon_0 delta(x) delta(z - z_0) $
  また、$abs(x) -> infinity$ で0に近づきます。

  #zu([1], fig1, [2枚の板と線電荷の断面。線電荷は、紙面に垂直にのびている。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$phi$ を、両方の板の上で0になる $z$ の関数の和で書き、係数の $x$ の関数を決めて、$phi(x, z)$ を無限級数で求めなさい。],
    [(2)　(1) の和をとって、和の記号を含まない式にしなさい。$abs(w) < 1$ の複素数 $w$ について $-ln(1 - w) = sum_(n = 1)^infinity w^n \/ n$ が成り立つことを使ってかまいません。また、線電荷のすぐ近く（線からの距離 $s$ が、$d$ や板までの距離よりずっと小さいところ）と、遠く（$abs(x)$ が $d$ よりずっと大きいところ）での $phi$ の形を求め、板がないときの遠くの減り方と比べなさい。],
    [(3)　下の板に現れる電荷の、長さあたりの合計 $lambda_1$ を求めます。はじめに、級数を使わずに、グリーンの第2の恒等式
      $ integral_V (u nabla^2 v - v nabla^2 u) dif V = integral.surf_S (u (partial v) / (partial n) - v (partial u) / (partial n)) dif S $
      の一方の関数に $phi$ を、もう一方に、うまく選んだ、ラプラス方程式を満たす簡単な関数を入れて求めなさい（$partial \/ partial n$ は、表面 $S$ の外向きの法線の向きの微分です）。次に、(1) の級数からも求め、2つが一致することを確かめなさい。$0 < theta < 2 pi$ で $sum_(n = 1)^infinity sin(n theta) \/ n = (pi - theta) \/ 2$ となることを使ってかまいません。],
  )
]
