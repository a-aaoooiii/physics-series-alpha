#import "/template/physics.typ": *

#ans-chapter([第6節　位置表示と運動量表示])

#block(breakable:false)[
#answer("s6.1", [6.1], aim: [デルタ関数の積分の式から完全性の関係を確かめ、規格化できる状態の運動量表示が、確率として1にそろうことを確かめられること。], back: [#study-ref("qin3")[入口テスト3]のデルタ関数、第6節ステップ2・3])[
  #strong[(1)]　あいだの積分の中に$chevron.l x|p chevron.r chevron.l p|x' chevron.r$が出るので
  $ integral chevron.l x|p chevron.r chevron.l p|x' chevron.r dif p = 1 / (2 pi ℏ) integral ee^(ii p (x - x') slash ℏ) dif p = 1 / (2 pi) integral ee^(ii k (x - x')) dif k = delta(x - x') $
  です（$p = ℏ k$、$dif p = ℏ dif k$と置換し、$integral ee^(ii k u) dif k = 2 pi delta(u)$を使いました）。

  #strong[(2)]　$psi$が0でない範囲だけを積分して
  $ chevron.l p|psi chevron.r = 1 / sqrt(2 pi ℏ a) integral_(-a slash 2)^(a slash 2) ee^(-ii p x slash ℏ) dif x = 1 / sqrt(2 pi ℏ a) dot (2 ℏ) / p sin (p a slash (2 ℏ)) = sqrt((2 ℏ) / (pi a)) (sin (p a slash (2 ℏ))) / p $
  です（$[ee^(-ii p x slash ℏ)]$の両端の差が$-2 ii sin (p a slash (2 ℏ))$になります）。

  #strong[(3)]　$u = p a slash (2 ℏ)$と置換すると、$p = 2 ℏ u slash a$、$dif p = (2 ℏ slash a) dif u$なので
  $ integral |chevron.l p|psi chevron.r|^2 dif p = (2 ℏ) / (pi a) integral (sin^2 u) / (4 ℏ^2 u^2 slash a^2) (2 ℏ) / a dif u = 1 / pi integral (sin^2 u) / u^2 dif u = 1 $
  です。
]
]

#block(breakable:false)[
#answer("s6.2", [6.2], aim: [位置表示と運動量表示の関係を使い、ずらす操作が運動量表示では位相をかけることになり、運動量表示の$hat(x)$で位置の期待値が求まることを示せること。], back: [第6節ステップ5のフーリエ変換])[
  #strong[(1)]　$u = x - x_0$と置換すると
  $ chevron.l p|psi_2 chevron.r = 1 / sqrt(2 pi ℏ) integral ee^(-ii p x slash ℏ) psi(x - x_0) dif x = ee^(-ii p x_0 slash ℏ) 1 / sqrt(2 pi ℏ) integral ee^(-ii p u slash ℏ) psi(u) dif u = ee^(-ii p x_0 slash ℏ) f(p) $
  です。

  #strong[(2)]　$|ee^(-ii p x_0 slash ℏ)| = 1$なので、$|chevron.l p|psi_2 chevron.r|^2 = |f(p)|^2$です。ずらしても、運動量の分布は変わりません。

  #strong[(3)]　運動量表示では、$hat(x)$は$ii ℏ upright(d) slash upright(d) p$をほどこすことです。$g(p) = ee^(-ii p x_0 slash ℏ) f(p)$とおくと
  $ g' = ee^(-ii p x_0 slash ℏ) (-(ii x_0) / ℏ f + f') $
  なので
  $ chevron.l x chevron.r = integral g^* (ii ℏ g') dif p = integral f (x_0 f + ii ℏ f') dif p = x_0 integral f^2 dif p + ii ℏ [f^2 / 2]_(-infinity)^infinity = x_0 $
  です（$integral f^2 dif p = 1$、$f$は遠くで0）。
]
]

#answer("s6.3", [6.3], aim: [井戸の定常状態の運動量表示を積分で求め、閉じこめられた粒子の運動量が1~つの値に決まらない理由を、有限の長さの波の幅で説明できること。], back: [#study-ref("qin3")[入口テスト3]の変換の約束、第6節ステップ5])[
  #strong[(1)]　$sin (a x) = (ee^(ii a x) - ee^(-ii a x)) slash (2 ii)$なので
  $ integral_0^L sin (a x) ee^(-ii k x) dif x = 1 / (2 ii) ((ee^(ii (a - k) L) - 1) / (ii (a - k)) - (ee^(-ii (a + k) L) - 1) / (-ii (a + k))) $
  です。$a L = pi$なので$ee^(plus.minus ii a L) = -1$で、2~つの分子はどちらも$-(1 + ee^(-ii k L))$です。かっこの中は
  $ -(1 + ee^(-ii k L)) / ii (1 / (a - k) + 1 / (a + k)) = -(1 + ee^(-ii k L)) / ii dot (2 a) / (a^2 - k^2) $
  で、$1 slash (2 ii)$をかけると$ii^2 = -1$から$a (1 + ee^(-ii k L)) slash (a^2 - k^2)$になります。

  #strong[(2)]　$|1 + ee^(-ii k L)|^2 = 2 + 2 cos k L = 4 cos^2 (k L slash 2)$なので
  $ |chevron.l p|phi_1 chevron.r|^2 = 1 / (2 pi ℏ) dot 2 / L dot (4 a^2 cos^2 (k L slash 2)) / (a^2 - k^2)^2 = (4 a^2) / (pi ℏ L) (cos^2 (k L slash 2)) / (a^2 - k^2)^2 $
  です。$k=plus.minus a$での値は極限をとります。$p = 0$では$4 slash (pi ℏ L a^2) = 4 L slash (pi^3 ℏ)$です。$k L = plus.minus 3 pi$では$cos (3 pi slash 2) = 0$で、分母は$a^2 - 9 a^2 != 0$なので、0です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　$phi_1$が$ee^(plus.minus ii pi x slash L)$の重ね合わせなのは井戸の中だけで、外では0です。長さ$L$で切れた波の列には、第10巻の幅の反比例関係により、$2 pi slash L$くらいの幅の波数がふくまれます。その幅は$pi slash L$と同程度のため、$plus.minus pi ℏ slash L$の2~つの山は重なって、$p = 0$を中心に広がった1~つの山になります（図6.2の青）。
  ]
]
