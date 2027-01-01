#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第5節の例題と確認問題5.1〜5.3 は、張力が一定の弦（係数が一定）。ここは係数 κ(x) が場所で変わる一般の式で、1/κ を足した量 P(x) を使うとグリーン関数が1つの形にまとまることを示し、継ぎ目のある棒で、熱の分かれ方と、いちばん熱くなる場所を決める。

// 図1：左右で熱伝導率の違う棒と、点 x' の熱源
#let fig-rod = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let W = 7.2
  let h = 0.5
  let xs = 0.36 * W
  rect((0, 0), (W / 2, h), fill: c.blue-l, stroke: 0.7pt + c.blue)
  rect((W / 2, 0), (W, h), fill: c.orange-l, stroke: 0.7pt + c.orange)
  content((W * 0.14, h / 2), lab(size: 8pt, fill: c.blue)[$kappa_0$])
  content((W * 0.75, h / 2), lab(size: 8pt, fill: c.orange)[$3 kappa_0$])
  for (x, a) in ((0, "east"), (W, "west")) {
    content((x + (if a == "east" { -0.12 } else { 0.12 }), h / 2), anchor: a, lab(size: 8pt)[$0$ ℃])
  }
  arr((xs, h + 0.65), (xs, h + 0.05), color: c.red, w: 1.3pt)
  content((xs + 0.12, h + 0.45), anchor: "west", lab(fill: c.red)[1秒あたり $Q$ の熱])
  arr((xs - 0.12, h / 2), (xs - 0.95, h / 2), color: c.red, w: 0.8pt, s: 0.4)
  arr((xs + 0.12, h / 2), (xs + 0.95, h / 2), color: c.red, w: 0.8pt, s: 0.4)
  for (x, tx) in ((0, [$x = 0$]), (xs, [$x'$]), (W / 2, [$L \/ 2$]), (W, [$L$])) {
    line((x, -0.05), (x, -0.14), stroke: (paint: c.sub, thickness: 0.5pt))
    content((x, -0.48), anchor: "base", lab(size: 8pt, fill: c.sub, tx))
  }
})

#problem([6], level: "hyojun", title: [場所で性質が変わる棒：$1 \/ kappa$ で測る道のり], display: [場所で性質が変わる棒：\ $1 \/ kappa$ で測る道のり], fuda: "27-5, 15-9", time: [30分], types: ([説明],))[
  長さ $L$、断面積 1 m² の細い棒が $0 <= x <= L$ にあります。側面は断熱し、両端を 0 ℃ に保ちます。熱伝導率 $kappa(x) > 0$ は、場所によって変わってもよいものとします。棒の点 $x'$ に、1秒あたり $Q$（W）の熱を加えつづけ、温度が時刻によらなくなったときの温度を $u(x)$（℃）とします。フーリエの法則から、点 $x$ を右向きに通る熱は、1秒あたり $-kappa(x) u'(x)$ です。

  場所の関数
  $ P(x) = integral_0^x (dif xi) / (kappa(xi)) $
  を使います。熱伝導率の小さい、熱を通しにくいところほど大きく数えた「道のり」です。

  #zu([1], fig-rod, [(2)〜(4) の、左半分と右半分で熱伝導率の違う棒。点 $x'$ で加えた熱は、左右に分かれて両端へ流れる。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$x < x'$ と $x > x'$ では、それぞれ $kappa u'$ が一定になります。その理由を言い、点 $x'$ でのつなぎの条件を2つ書いて、次の式を示しなさい。
    $ u(x) = Q G(x, x'), quad G(x, x') = cases(P(x) (P(L) - P(x')) \/ P(L) quad & (x <= x'), P(x') (P(L) - P(x)) \/ P(L) & (x >= x')) $
    $x$ と $x'$ を入れかえても $G$ が同じであることと、$kappa$ が一定のときの形も確かめなさい。],
    [(2)　左半分の熱伝導率が $kappa_0$、右半分が $3 kappa_0$ の棒を考えます（図1）。棒のまん中 $x' = L \/ 2$ に熱を加えるとき、熱は左右にどんな割合で分かれて流れますか。まん中の温度も求めなさい。],
    [(3)　(2) の棒で、熱を加える点 $x'$ を動かします。加えた点の温度がいちばん高くなるのは、$x'$ がどこのときですか。そのときの温度も求めなさい。],
    [(4)　$s = P(x)$ を新しい変数にすると、$-(kappa u')' = Q delta(x - x')$ はどんな方程式になりますか。(3) の棒の温度のグラフが、横軸を $x$ にしたときと $s$ にしたときで、それぞれどこで折れ曲がるかを説明しなさい。],
  )
]
