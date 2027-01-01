#import "/template/physics.typ": *

#ans-chapter([第6節　ゼーマン効果])

#block(breakable:false)[
#answer("s6.1", [6.1], aim: [ランデのg因子を準位ごとに計算し、$s = 1 slash 2$の場合の式を確かめ、弱い磁場での準位のずれを数値で求められること。])[
  #strong[(1)]　$2 upright(s)_(1 slash 2)$は$l = 0$で$g_J = 2$です。$3 upright(d)$は$l = 2$なので、$j = 5 slash 2$では$g_J = 1 + 1 slash 5 = 6 slash 5$、$j = 3 slash 2$では$g_J = 1 - 1 slash 5 = 4 slash 5$です。

  #strong[(2)]　$j = l - 1 slash 2$では$j (j + 1) = (l - 1 slash 2)(l + 1 slash 2) = l^2 - 1 slash 4$なので、分子は
  $ l^2 - 1 / 4 + 3 / 4 - l^2 - l = -l + 1 / 2 = -(2 l - 1) / 2 $
  です。分母は
  $ 2 (l - 1 / 2)(l + 1 / 2) = ((2 l - 1)(2 l + 1)) / 2 $
  なので、比は$-1 slash (2 l + 1)$で、$g_J = 1 - 1 slash (2 l + 1)$です。

  #strong[(3)]　$g_J mu_"B" B = (4 slash 3) times 5.79 times 10^(-6) "eV" approx 7.72 times 10^(-6)$~eVに$m_j$をかけて、$m_j = plus.minus 3 slash 2$で$plus.minus 1.16 times 10^(-5)$~eV、$m_j = plus.minus 1 slash 2$で$plus.minus 3.9 times 10^(-6)$~eVです。
]
]

#block(breakable:false)[
#answer("s6.2", [6.2], aim: [強い磁場での準位を$m_l + 2 m_s$で数え、スピン軌道相互作用の補正が縮退を解くかどうかを確かめ、2~つの極限の境目の磁場を見積もれること。], back: [#box[第5節]の#study-ref("read-4")[解説例「水素原子の2pの分かれ幅」]])[
  #strong[(1)]　$(m_l, m_s)$と$m_l + 2 m_s$は、$(1, 1 slash 2) : 2$、$(0, 1 slash 2) : 1$、$(1, -1 slash 2) : 0$、$(-1, 1 slash 2) : 0$、$(0, -1 slash 2) : -1$、$(-1, -1 slash 2) : -2$です。$(1, -1 slash 2)$と$(-1, 1 slash 2)$が縮退しています。

  #strong[(2)]　$m_l m_s$はどちらも$-1 slash 2$なので、補正は同じ$-zeta slash 2$で、1~次では縮退は解けません。

  #strong[(3)]　$B = 4.5 times 10^(-5) slash (5.79 times 10^(-5)) "T" approx 0.78$~Tです。これより十分弱ければ弱い磁場、十分強ければ強い磁場として扱えます。
]
]

#answer("s6.3", [6.3], aim: [$m_j$を決めた2~つの状態の中で$hat(bold(L)) dot hat(bold(S))$と磁場の摂動の行列を作って厳密に対角化し、弱い磁場と強い磁場の極限を確かめられること。], back: [#box[第41巻]#box[第3節]の昇降演算子])[
  #strong[(1)]　$|0 chevron.r lr(|arrow.t chevron.r)$では$hat(L)_z hat(S)_z = 0$、$|1 chevron.r lr(|arrow.b chevron.r)$では$1 times (-1 slash 2) = -1 slash 2$です（$ℏ^2$を単位）。$(hat(L)_+ hat(S)_-) slash 2$は$|0 chevron.r lr(|arrow.t chevron.r)$を$(1 slash 2) sqrt(2) times 1 |1 chevron.r lr(|arrow.b chevron.r)$に移すので、非対角成分は$1 slash sqrt(2)$です。固有値は
  $ lambda^2 + lambda / 2 - 1 / 2 = 0, quad lambda = 1 / 2, quad -1 $
  です。

  #strong[(2)]　$hat(H)_"Z"$は$|0 chevron.r lr(|arrow.t chevron.r)$で$mu_"B" B$、$|1 chevron.r lr(|arrow.b chevron.r)$で0なので、$zeta$を単位に、行列は1~行目$(x, 1 slash sqrt(2))$、2~行目$(1 slash sqrt(2), -1 slash 2)$です。固有値は
  $ E_plus.minus = 1 / 2 (x - 1 / 2 plus.minus sqrt((x + 1 / 2)^2 + 2)) $
  です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$x$で微分すると$(1 slash 2)(1 plus.minus (x + 1 slash 2) slash sqrt((x + 1 slash 2)^2 + 2))$で、$x = 0$では$(1 slash 2)(1 plus.minus 1 slash 3)$、つまり$2 slash 3$と$1 slash 3$です。$j = 3 slash 2$、$m_j = 1 slash 2$の$g_J m_j = (4 slash 3)(1 slash 2)$と、$j = 1 slash 2$の$(2 slash 3)(1 slash 2)$に一致します。$x$が大きいと、$sqrt((x + 1 slash 2)^2 + 2) approx x + 1 slash 2$なので、$E_+ approx x$、$E_- approx -1 slash 2$で、強い磁場の$m_l + 2 m_s = 1$（補正0）と、$m_l + 2 m_s = 0$（補正$-zeta slash 2$）に近づきます。
  ]
]
