#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題7.2 は両側に壁のある列で、おもり1だけをずらしてはなす。確認問題8.1 は基準座標のエネルギーの式を書く。ここは縦につるした列で、同じおもりを「力で引いてはなす」ときと「たたく」ときの、基準振動へのエネルギーの分かれ方を比べ、違いが 1/ω² から来ることを示す。

// 図1：天井からつるした、ばね 3k・おもり1・ばね 2k・おもり2。つり合いの位置と、下向きのずれ
#let fig-hang = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  line((-1.0, 0), (1.0, 0), stroke: (paint: c.sub, thickness: 1.4pt))
  for i in range(8) { line((-0.95 + 0.26 * i, 0), (-0.8 + 0.26 * i, 0.16), stroke: (paint: c.sub, thickness: 0.4pt)) }
  let spring(y0, y1, nm) = {
    let n = 9
    let pts = ((0, y0), (0, y0 - 0.12))
    for j in range(n) { pts.push((if calc.rem(j, 2) == 0 { 0.13 } else { -0.13 }, y0 - 0.12 - (y0 - y1 - 0.24) * (j + 0.5) / n)) }
    pts.push((0, y1 + 0.12))
    pts.push((0, y1))
    line(..pts, stroke: (paint: c.ink, thickness: 0.7pt))
    content((-0.3, (y0 + y1) / 2), anchor: "east", lab[#nm])
  }
  let ys = (-1.2, -2.5)
  spring(0, ys.at(0) + 0.24, [$3 k$])
  spring(ys.at(0) - 0.24, ys.at(1) + 0.24, [$2 k$])
  for i in range(2) {
    let y = ys.at(i)
    rect((-0.34, y - 0.24), (0.34, y + 0.24), fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.9pt))
    content((0, y), lab(fill: c.orange)[#(i + 1)])
    line((0.42, y), (1.5, y), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
    arr((1.25, y), (1.25, y - 0.62), color: c.red, w: 1.0pt)
    content((1.36, y - 0.4), anchor: "west", lab(fill: c.red)[$x_#(i + 1)$])
    content((1.56, y), anchor: "west", lab(size: 8pt, fill: c.sub)[つり合いの位置])
  }
})

#problem([7], level: "hyojun", title: [引いてはなすのと、たたくのと], fuda: "9-7, 9-8, 5-1", time: [35分], types: ([説明],))[
  天井から、ばね定数 $3 k$ のばねでおもり1をつるし、その下に、ばね定数 $2 k$ のばねでおもり2をつるします（図1）。おもりの質量はどちらも $m$ で、ばねの質量は無視できます。おもりは上下にだけ動きます。それぞれのつり合いの位置から下向きに測ったずれを $x_1$、$x_2$ とし、重力の加速度の大きさを $g$ とします。

  #zu([1], fig-hang, [天井からつるした2つのおもり。ずれは、つり合いの位置から下向きに測る。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　運動方程式が、次の形になることを示しなさい。重力の項が現れない理由も説明しなさい。また、基準振動の形と角振動数を求めなさい。
      $ m mat(x_1; x_2)'' = -k mat(5, -2; -2, 2) mat(x_1; x_2) $],
    [(2)　おもり2を、下向きの力 $F_0$ で静かに引き下げて止めておき、$t = 0$ に静かにはなします。はじめのずれ $x_1 (0)$、$x_2 (0)$ を求めなさい。また、全体のエネルギー（つり合いの位置で止まっているときを0とする）のうち、2つの基準振動がもつ割合をそれぞれ求め、その合計が、引き下げる力のした仕事に等しいことを確かめなさい。],
    [(3)　こんどは、つり合いの位置で止まっているおもり2を、下からたたきます。位置がずれないうちに、おもり2だけに、上向きの大きさ $J$ の力積を与えるとします。2つの基準振動がもつエネルギーの割合を求めなさい。],
    [(4)　同じ質量 $m$ のおもりの列なら、どんなつなぎ方でも、次のことが成り立つことを示しなさい。$bold(u)_i$ は長さ1にそろえた基準振動の形、$omega_i$ はその角振動数（0でないとする）です。力の組 $bold(F)$ で静かに引いてはなすと、$bold(u)_i$ の基準振動のエネルギーは $(bold(u)_i dot bold(F))^2 \/ omega_i^2$ に比例します。力積の組 $bold(J)$ でたたくと、$(bold(u)_i dot bold(J))^2$ に比例します。これを使って、(2) と (3) の割合が違うわけを、言葉で説明しなさい。],
  )
]
