#import "/template/physics.typ": *

#ans-chapter([第5節　ゲージ原理])

#answer("s5.1", [5.1], aim: [大域的な位相の変換と確率の保存の関係を説明し、局所的な変換で確率流が変わること、ゲージ場を入れた確率流は変わらないことを示し、ゲージ場の変わり方を導き、共変微分を2~回かけても位相の因子だけで変わることを確かめられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$psi' = ee^(ii alpha) psi$なら$nabla psi' = ee^(ii alpha) (nabla psi + ii (nabla alpha) psi)$なので
  $ psi'^* nabla psi' = psi^* nabla psi + ii (nabla alpha) abs(psi)^2 $
  です。虚部をとって$m$でわると、$bold(j)' = bold(j) + (nabla alpha slash m) abs(psi)^2$です。$alpha$が定数なら$nabla alpha = bold(0)$で、$rho = abs(psi)^2$も$bold(j)$も変わりません。

  ステップ1のとおり、この連続的な対称性にネーターの定理で対応する保存量が確率（電荷）で、その保存を表すのが、$rho$と$bold(j)$の連続の式$partial_t rho + nabla dot bold(j) = 0$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$alpha = q Lambda$で、第1#sym.wj;項は（1）から$(q nabla Lambda slash m) abs(psi)^2$だけ増えます。第2#sym.wj;項は$bold(A) -> bold(A) + nabla Lambda$で$-(q nabla Lambda slash m) abs(psi)^2$だけ変わり（#h(1.2pt)$abs(psi)^2$は変わりません）、2~つが打ち消すので、確率流は変わりません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　変換のあとの$D'_mu = partial_mu - ii q A'_mu$では、積の微分から、どんな関数$chi$でも
  $ D'_mu (ee^(ii q Lambda) chi) = ee^(ii q Lambda) [D_mu chi + ii q (partial_mu Lambda + A_mu - A'_mu) chi] $
  です。余分な項が消えるのは$A'_mu = A_mu + partial_mu Lambda$のときで、そのとき$D'_mu (ee^(ii q Lambda) chi) = ee^(ii q Lambda) D_mu chi$です。$chi = D_nu psi$とおくと
  $ D'_mu D'_nu psi' = D'_mu (ee^(ii q Lambda) D_nu psi) = ee^(ii q Lambda) D_mu D_nu psi $
  です。
  ]
]

#answer("s5.2", [5.2], aim: [交換子から場の強さを導き、一様なゲージ場は場の強さをもたずゲージ変換で消せること、質量の項がゲージ変換で変わること、電磁場のラグランジアン密度が電場と磁場で書けることを確かめられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$D_mu D_nu psi$を展開した5~つの項（ステップ4）のうち、#h(1.2pt)$partial_mu partial_nu psi$、$A_mu A_nu psi$の項と、$A_nu partial_mu psi$と$A_mu partial_nu psi$の項の和は、$mu$と$nu$を入れかえても変わらないので、交換子では消えます。残る$-ii q (partial_mu A_nu) psi$の項から、$[D_mu, D_nu] psi = -ii q F_(mu nu) psi$です。$A_mu$が定数なら、微分はどれも0なので$F_(mu nu) = 0$です。$Lambda = -A_nu x^nu$とすると$partial_mu Lambda = -A_mu$なので、$A_mu + partial_mu Lambda = 0$にできます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$partial_0 Lambda = lambda$、#h(1.2pt)$nabla Lambda = bold(0)$なので、$A_0 -> A_0 + lambda$、つまり$A^0 -> A^0 - lambda$で、$bold(A)$は変わりません。$A_mu A^mu = -(A^0)^2 + bold(A)^2$は
  $ -(A^0 - lambda)^2 + bold(A)^2 = A_mu A^mu + 2 lambda A^0 - lambda^2 $
  に変わり、$lambda != 0$なら同じではありません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$F_(0 j) = partial_t A_j - partial_j A_0 = partial_t A_j + partial_j A^0 = -E_j$で、添字を上げると$F^(0 j) = -F_(0 j) = E_j$です。$F_(i j) = partial_i A_j - partial_j A_i$は$bold(B) = nabla times bold(A)$の成分（たとえば$F_(1 2) = B_3$）で、$F^(i j) = F_(i j)$です。和は$(0, j)$と$(j, 0)$の両方をふくむので
  $ F_(mu nu) F^(mu nu) = 2 sum_j F_(0 j) F^(0 j) + sum_(i, j) F_(i j) F^(i j) = -2 bold(E)^2 + 2 bold(B)^2 $
  で、$cal(L) = -(1 slash 4) F_(mu nu) F^(mu nu) = (bold(E)^2 - bold(B)^2) slash 2$です。
  ]
]

#answer("s5.3", [5.3], aim: [同じ磁場を表す2~つのベクトルポテンシャルがゲージ変換で移り合うことを確かめ、閉じた経路にそった積分が磁束になってゲージ不変であることと、複素スカラー場の結合がゲージ不変であることを示せること。], back: [#box[第16巻第3節]のストークスの定理])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$nabla times bold(A)$の$z$#sym.wj;成分は、$bold(A)$では$partial_x (B x slash 2) - partial_y (-B y slash 2) = B$、$bold(A)'$では$0 - partial_y (-B y) = B$で、ほかの成分はどちらも0です。#h(1.2pt)$nabla Lambda = (-B y slash 2, -B x slash 2, 0)$なので
  $ bold(A) + nabla Lambda = (-B y slash 2 - B y slash 2, thin B x slash 2 - B x slash 2, thin 0) = (-B y, 0, 0) = bold(A)' $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　2~つの経路をつなぐと、1~つの閉じた経路になります。ストークスの定理から
  $ integral.cont bold(A) dot dif bold(l) = integral (nabla times bold(A)) dot hat(bold(n)) dif S = integral bold(B) dot hat(bold(n)) dif S = Phi $
  なので（$hat(bold(n))$は、経路に沿って回す右ねじの向きの単位法線）、位相の差は$q Phi$です。ゲージ変換では$integral.cont nabla Lambda dot dif bold(l)$が加わりますが、1~周してもとの点に戻ると$Lambda$の変化は0なので、この積分は0で、位相の差は変わりません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　ステップ3と同じ計算で、共変微分とその複素共役は
  $ D_mu phi -> ee^(ii q Lambda) D_mu phi, quad (D_mu phi)^* -> ee^(-ii q Lambda) (D_mu phi)^* $
  と変わります。積$(D_mu phi)^* (D^mu phi)$では位相の因子が打ち消し、$phi^* phi$も変わらないので、ラグランジアン密度は変わりません。
  ]
]
