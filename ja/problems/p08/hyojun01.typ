#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題1.2・6.4(1)、到達テスト1(2) は、数だけの3つの式で、解がある条件と階数を調べる。ここは式の数（4つ）が未知数（3つ）より多く、解がある条件が「同じ球の影である」という意味をもつ。条件を、床に描いた図の向きと長さでも読む。

// 図1：斜めから見た床。x 軸は左の手前へ、y 軸は右へ、z 軸は上へ。球から、2つの光の向き (1, 0, −1)、(0, 2, −1) に進んだ先に影ができる（球の位置は一例）
#let fig-shadow = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let pr(x, y, z) = (-0.60 * x + 0.86 * y, -0.36 * x - 0.07 * y + 0.95 * z)
  let st = (paint: c.sub, thickness: 0.5pt)
  // 床
  line(pr(-0.5, -0.6, 0), pr(4.6, -0.6, 0), pr(4.6, 7.4, 0), pr(-0.5, 7.4, 0), close: true, fill: c.gray-l, stroke: none)
  line(pr(0, 0, 0), pr(4.3, 0, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line(pr(0, 0, 0), pr(0, 7.0, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line(pr(0, 0, 0), pr(0, 0, 2.3), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((pr(4.3, 0, 0).at(0) - 0.05, pr(4.3, 0, 0).at(1) - 0.02), anchor: "east", lab(size: 8pt, fill: c.sub)[$x$])
  content(pr(0, 7.05, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$y$])
  content(pr(0, 0, 2.33), anchor: "south", lab(size: 8pt, fill: c.sub)[$z$])
  // 球と、その真下の点
  let (px, py, h) = (1.3, 1.6, 2.2)
  let P = pr(px, py, h)
  let F = pr(px, py, 0)
  let A = pr(px + h, py, 0)
  let B = pr(px, py + 2 * h, 0)
  line(P, F, stroke: (paint: c.ink, thickness: 0.6pt, dash: "dashed"))
  // 光（球の手前から影まで）
  let up = 0.42
  line(pr(px - up, py, h + up), A, stroke: (paint: c.orange, thickness: 1pt), mark: (end: "stealth", fill: c.orange, scale: 0.45))
  line(pr(px, py - 2 * up, h + up), B, stroke: (paint: c.blue, thickness: 1pt, dash: "dashed"), mark: (end: "stealth", fill: c.blue, scale: 0.45))
  circle(P, radius: 0.09, fill: c.ink, stroke: none)
  content((P.at(0) + 0.2, P.at(1) + 0.14), anchor: "west", lab[球 $(x, y, z)$])
  circle(F, radius: 0.045, fill: c.ink, stroke: none)
  circle(A, radius: (0.13, 0.06), fill: c.ink, stroke: none)
  circle(B, radius: (0.13, 0.06), fill: c.ink, stroke: none)
  content((A.at(0) + 0.2, A.at(1) - 0.03), anchor: "west", lab(fill: c.orange)[影 $(X_1, Y_1)$])
  content((B.at(0) + 0.05, B.at(1) - 0.12), anchor: "north", lab(fill: c.blue)[影 $(X_2, Y_2)$])
})

#problem([1], level: "hyojun", title: [2つの影から、高さを言い当てる], fuda: "8-1, 8-2, 8-6", time: [30分], types: ([作図], [説明]))[
  広くて平らな床の上に $x$ 軸と $y$ 軸をとり、鉛直上向きに $z$ 軸をとります（床は $z = 0$。長さの単位は m）。床より上の点 $(x, y, z)$ に、小さな球が止まっています。球に太陽の光が当たると、床に影ができます。太陽の光は、どこでも同じ向きに進む平行な光とみなし、球の大きさは無視します。

  ある時刻には、光は $(1, 0, -1)$ の向きに進み、影は床の点 $(X_1, Y_1)$ にありました。別の時刻には、光は $(0, 2, -1)$ の向きに進み、影は床の点 $(X_2, Y_2)$ にありました（図1）。

  #zu([1], fig-shadow, [斜めから見た床と球。実線は1つ目の時刻の光、青の破線は2つ目の時刻の光。球の真下の点も小さな点で示した。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　球の位置 $(x, y, z)$ から1つ目の影の位置 $(X_1, Y_1)$ を作る操作を、行列で書きなさい。その行列の階数を求め、影が同じ点 $(X_1, Y_1)$ にできる球の位置の全体が、どんな図形になるかを答えなさい。],
    [(2)　2つの影の位置を表す4つの式を、$bold(x) = (x, y, z)$ についての連立方程式 $A bold(x) = bold(b)$ にまとめ、$A$ の階数を求めなさい。また、解があるために $X_1$、$Y_1$、$X_2$、$Y_2$ が満たす条件を求めなさい。],
    [(3)　2つの影が次の位置にあったとき、球の位置を求めなさい。求められないときは、そのことが何を意味するかを答えなさい。\ 　(a)　$(5, 1)$ と $(2, 7)$　　　(b)　$(5, 1)$ と $(2, 6)$],
    [(4)　光の向きを、一般に $(a_1, b_1, -1)$、$(a_2, b_2, -1)$ とします。1つ目の影から2つ目の影へ向かうベクトルを、$z$ と光の向きで表しなさい。(3) の (a) について、床を真上から見た図に、球の真下の点と2つの影を描き、(2) の条件が何を言っているのかを説明しなさい。また、2つの光が同じ向きだと高さが決まらない理由を、$A$ の階数を使って説明しなさい。],
  )
]
