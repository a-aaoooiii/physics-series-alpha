#import "/template/physics.typ": *

#ans-chapter([第6節　ギンツブルグ-ランダウ理論])

#answer("s6.1", [6.1], aim: [一様なときのGL理論の自由エネルギーを書き、係数と2~つの長さの温度による変化を調べ、測れる量（臨界磁場と侵入長）で係数を表し、上部臨界磁場との関係を導けること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$abs(psi_0)^2 = abs(alpha) slash beta$は$T_"c" - T$に比例するので
  $ lambda prop abs(psi_0)^(-1) prop (T_"c" - T)^(-1 slash 2), quad xi = ℏ / sqrt(2 m^* abs(alpha)) prop (T_"c" - T)^(-1 slash 2) $
  です。比は
  $ kappa^2 = lambda^2 / xi^2 = (m^* beta) / (mu_0 q^(*2) abs(alpha)) times (2 m^* abs(alpha)) / ℏ^2 = (2 m^(*2) beta) / (mu_0 q^(*2) ℏ^2) $
  で、$alpha$が消えるので、温度によりません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$psi$が一様で磁場がなければ（$bold(A) = bold(0)$にとれます）、勾配の項と$B^2 slash (2 mu_0)$が消え、体積あたり$f_"n" + alpha abs(psi)^2 + (beta slash 2) abs(psi)^4$です。$lambda$の式からは$beta slash abs(alpha) = mu_0 q^(*2) lambda^2 slash m^*$で、これを$mu_0 H_"c"^2 = alpha^2 slash beta = abs(alpha) times abs(alpha) slash beta$に入れると
  $ abs(alpha) = (mu_0^2 q^(*2) lambda^2 H_"c"^2) / m^*, quad beta = abs(alpha) (mu_0 q^(*2) lambda^2) / m^* = (mu_0^3 q^(*4) lambda^4 H_"c"^2) / m^(*2) $
  です（$T < T_"c"$では$alpha = -abs(alpha)$）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$mu_0 H_"c" = sqrt(mu_0) abs(alpha) slash sqrt(beta)$、(1)から$kappa = sqrt(2) m^* sqrt(beta) slash (sqrt(mu_0) abs(q^*) ℏ)$なので
  $ sqrt(2) kappa mu_0 H_"c" = sqrt(2) times (sqrt(2) m^* sqrt(beta)) / (sqrt(mu_0) abs(q^*) ℏ) times (sqrt(mu_0) abs(alpha)) / sqrt(beta) = (2 m^* abs(alpha)) / (abs(q^*) ℏ) = mu_0 H_"c2" $
  です。
  ]
]

#answer("s6.2", [6.2], aim: [コヒーレンス長の解を確かめて秩序変数のもどり方をつかみ、2~つの長さの比で超伝導体の種類を判定できること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$s = x slash (sqrt(2) xi)$とすると、$tanh s$の導関数は$1 slash cosh^2 s = 1 - tanh^2 s$（#box[第2巻第7節]）なので、$g' = (1 - g^2) slash (sqrt(2) xi)$、$g'' = -2 g g' slash (sqrt(2) xi) = -g (1 - g^2) slash xi^2$です。よって
  $ xi^2 g'' = -(1 - g^2) g = -g + g^3 $
  で、$xi^2 g'' + g - g^3 = 0$です。$tanh 0 = 0$、$s -> infinity$で$tanh s -> 1$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$g(xi) = tanh(1 slash sqrt(2)) approx 0.61$、$g(2 xi) = tanh(sqrt(2)) approx 0.89$、$g(3 xi) = tanh(3 slash sqrt(2)) approx 0.97$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$1 slash sqrt(2) approx 0.71$とくらべます。鉛は$kappa = 37 slash 83 approx 0.45$、スズは$34 slash 230 approx 0.15$で、どちらも第1種です。ニオブは$39 slash 38 approx 1.0$で、第2種です。
  ]
]

#answer("s6.3", [6.3], aim: [上部臨界磁場の温度による変化と大きさを求め、第1種の超伝導体で$H_"c2"$と$H_"c"$のどちらが意味をもつかを判断できること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$mu_0 H_"c2" = ℏ slash (abs(q^*) xi^2)$で、$xi^2 prop (T_"c" - T)^(-1)$なので、$H_"c2" prop T_"c" - T$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　確認問題6.1(3)から$H_"c2" = sqrt(2) times 0.45 times H_"c" approx 0.64 H_"c"$です。磁場を弱めていくと、$H_"c"$で超伝導の自由エネルギーの方が低くなるので、超伝導は$H_"c"$で現れます。$H_"c2"$は、常伝導のままそこまで保たれたときに、超伝導が現れ始める磁場です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$xi = sqrt(ℏ slash (2 e B_"c2"))$から
  $ xi = sqrt((1.055 times 10^(-34)) / (2 times 1.602 times 10^(-19) times 30)) "m" med approx 3.3 times 10^(-9) "m" $
  で、約3.3~nmです。
  ]
]
