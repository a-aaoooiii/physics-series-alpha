#import "/template/physics.typ": *

#ans-chapter([第1節　原子と電子の磁性])

#answer("s1.1", [1.1], aim: [フントの規則で有効磁気モーメントを求め、弱い磁場の和の公式を確かめ、常磁性の塩の磁化率を見積もり、3dのイオンで軌道角運動量が凍結する理由を言えること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$"Fe"^(3+)$：5~つのスピンがそろって$S = 5 slash 2$、$m_l = 2, 1, 0, -1, -2$で$L = 0$、$J = 5 slash 2$、$g_J = 2$なので、$mu_"eff" = 2 sqrt(35 slash 4) thin mu_"B" approx 5.92 mu_"B"$です。

  $"Ce"^(3+)$：$S = 1 slash 2$、$L = 3$、席の半分以下なので$J = L - S = 5 slash 2$で、$g_J$と$mu_"eff"$は次のとおりです。
  $ g_J = 1 + (35 slash 4 + 3 slash 4 - 12) / (2 times 35 slash 4) = 6 / 7, quad mu_"eff" = 6 / 7 sqrt(35 / 4) thin mu_"B" approx 2.54 mu_"B" $

  $"Ho"^(3+)$：10の電子のうち7~つが上向きで7~つの$m_l$を埋め（和は0）、残りの3~つが下向きで$m_l = 3, 2, 1$に入ります。

  $S = (7 - 3) slash 2 = 2$、$L = 6$、席の半分より多いので$J = L + S = 8$で、$g_J$と$mu_"eff"$は次のとおりです。
  $ g_J = 1 + (72 + 6 - 42) / (2 times 72) = 5 / 4, quad mu_"eff" = 5 / 4 sqrt(72) thin mu_"B" approx 10.6 mu_"B" $
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　左辺と右辺をくらべると
  $ J = 1 : quad (-1)^2 + 0^2 + 1^2 = 2 = (1 times 2 times 3) / 3, quad quad J = 3 / 2 : quad 2 times (9 / 4 + 1 / 4) = 5 = (3 slash 2 times 5 slash 2 times 4) / 3 $
  で、どちらも一致します。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$mu_"eff" = 7.94 mu_"B" = 7.94 times 9.27 times 10^(-24)$~J/T $approx 7.36 times 10^(-23)$~J/Tなので
  $ chi_"m" = (4 pi times 10^(-7) times 1.0 times 10^28 times (7.36 times 10^(-23))^2) / (3 times 1.381 times 10^(-23) times 300) approx 5.5 times 10^(-3) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　3dの殻はいちばん外側にあり、結晶の場がスピン軌道相互作用より強くはたらきます。イオンの状態の空間の部分が縮退していなければ、波動関数が実の関数にとれて$chevron.l hat(L)_z chevron.r = 0$になります（ステップ3）。4fの殻は5sと5pの殻の内側にあって結晶の場をほとんど受けず、自由なイオンの$J$のままです。
  ]
]

#answer("s1.2", [1.2], aim: [対称なゲージのベクトルポテンシャルを確かめ、2#sym.wj;次の項の形を導き、2#sym.wj;次の項のエネルギーが1#sym.wj;次の項よりずっと小さいことを見積もれること。], back: [#box[第16巻第4・7節]のベクトルポテンシャルと回転])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　一様な$bold(B)$では、ベクトル解析の公式から
  $ nabla times (bold(B) times bold(r)) = bold(B) (nabla dot bold(r)) - (bold(B) dot nabla) bold(r) = 3 bold(B) - bold(B) = 2 bold(B) $
  です。$bold(A)$には係数$1 slash 2$があるので、回転は$bold(B)$です。発散には次の公式を使います。
  $ nabla dot (bold(B) times bold(r)) = bold(r) dot (nabla times bold(B)) - bold(B) dot (nabla times bold(r)) $
  一様な磁場の回転は0です。位置ベクトルも、例えば$partial y slash partial x = partial x slash partial y = 0$なので、回転の各成分が0です。したがって$bold(A)$の発散も0です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$bold(B) = B bold(e)_z$では$bold(B) times bold(r) = (-B y, B x, 0)$なので、2#sym.wj;乗は$B^2 (x^2 + y^2)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　2#sym.wj;次の項は$e^2 B^2 chevron.l x^2 + y^2 chevron.r slash (8 m_e) approx e^2 B^2 r^2 slash (12 m_e)$で、$mu_"B" B = e ℏ B slash (2 m_e)$との比は
  $ (e B r^2) / (6 ℏ) = (1.602 times 10^(-19) times 1 times (1.0 times 10^(-10))^2) / (6 times 1.055 times 10^(-34)) approx 2.5 times 10^(-6) $
  です（球対称として$chevron.l x^2 + y^2 chevron.r = 2 r^2 slash 3$としました）。エネルギーは1#sym.wj;次の項の100万分の1ほどです。ただし常磁性は、熱で向きが$mu_"B" B slash (k_"B" T)$（室温・1~Tで$2 times 10^(-3)$）ほどしかそろわないので、磁化率では、反磁性は常磁性の100分の1から数百分の1ほどです（式を読むの「大きさ」）。
  ]
]

#answer("s1.3", [1.3], aim: [パウリ常磁性の磁化率を数値で求め、キュリーの法則との比を確かめ、温度によらない部分とイオンの常磁性を分ける方法を言えること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$mu_"B"^2 = (9.27 times 10^(-24))^2 approx 8.59 times 10^(-47)$~J#super[2]/T#super[2]なので
  $ chi_"m" = (3 times 4 pi times 10^(-7) times 2.53 times 10^28 times 8.59 times 10^(-47)) / (2 times 3.14 times 1.602 times 10^(-19)) approx 8.1 times 10^(-6) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　キュリーの法則では
  $ chi_"m" = (4 pi times 10^(-7) times 2.53 times 10^28 times 8.59 times 10^(-47)) / (1.381 times 10^(-23) times 300) approx 6.6 times 10^(-4) $
  です。比は
  $ (8.1 times 10^(-6)) / (6.6 times 10^(-4)) approx 0.012, quad 3 / 2 (k_"B" T) / epsilon_"F" = (1.5 times 0.0259) / 3.14 approx 0.012 $
  で、一致します。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　いろいろな温度で磁化率を測り、$1 slash T$に対してグラフを描きます。傾きがイオンの常磁性のキュリー定数$mu_0 n mu_"eff"^2 slash (3 k_"B")$、$1 slash T -> 0$の切片が、温度によらないパウリ常磁性とラーモア反磁性の和です。
  ]
]
