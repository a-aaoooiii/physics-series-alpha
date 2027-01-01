#import "/template/physics.typ": *

#ans-chapter([第6節　非可換ゲージ理論])

#answer("s6.1", [6.1], aim: [ゲージ場の変換の式を導き、各項がエルミートであることを確かめ、0の場から変換で作った場の強さが0であることと、場所によらない変換でゲージ場がベクトルのように回ることを示せること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　ステップ2のとおり、$D'_mu (U psi)$を積の微分で開いて$U D_mu psi$とくらべ、両辺の$U partial_mu psi$を消すと、どんな$psi$でも次の1~つめの式が成り立ちます。右から$U^dagger$をかけると2~つめの式です。
  $ (partial_mu U) - ii g A'_mu U = -ii g U A_mu, quad A'_mu = U A_mu U^dagger - ii / g (partial_mu U) U^dagger $
  次に、$U U^dagger = 1$を微分すると$(partial_mu U) U^dagger = -U partial_mu U^dagger$なので、$X = (partial_mu U) U^dagger$とおくと
  $ X^dagger = U (partial_mu U^dagger) = -X, quad (-ii / g X)^dagger = ii / g X^dagger = -ii / g X $
  で、#h(1.2pt)$-(ii slash g) X$はエルミートです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$A_mu = 0$では、場の強さも$F_(mu nu) = 0$です。ステップ4の変わり方から、変換のあとの場の強さは$F'_(mu nu) = U F_(mu nu) U^dagger = 0$です。この$A'_mu$はゲージの選び方を変えただけで、場の強さをもちません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$partial_mu alpha^c = 0$なので、1#sym.wj;次の近さで
  $ sum_c A_mu^(prime c) A_nu^(prime c) approx sum_c A_mu^c A_nu^c - g alpha^a epsilon_(a b c) (A_mu^b A_nu^c + A_mu^c A_nu^b) $
  です。かっこの中は$b$と$c$の入れかえで変わらず、$epsilon_(a b c)$は符号が変わるので、和は0です。長さの2#sym.wj;乗が変わらない、3~次元の回転と同じ変わり方です。
  ]
]

#answer("s6.2", [6.2], aim: [パウリ行列で交換関係を確かめ、2#sym.wj;次の項を成分で書き、1~つの成分だけのゲージ場が電磁場と同じになることと、ラグランジアン密度の2~つの書き方が等しいことを示せること。], back: [#box[第42巻第2節]のパウリ行列])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　行列の積を計算すると
  $ sigma_1 sigma_2 = mat(0, 1; 1, 0) mat(0, -ii; ii, 0) = mat(ii, 0; 0, -ii) = ii sigma_3 $
  で、同じように$sigma_2 sigma_1 = -ii sigma_3$なので
  $ [T^1, T^2] = 1 / 4 (sigma_1 sigma_2 - sigma_2 sigma_1) = 1 / 4 times 2 ii sigma_3 = ii T^3 $
  で、$epsilon_(1 2 3) = 1$と合います。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$F_(mu nu)^3$の2#sym.wj;次の項は$g epsilon_(a b 3) A_mu^a A_nu^b$で、$epsilon_(1 2 3) = 1$、$epsilon_(2 1 3) = -1$なので、$g (A_mu^1 A_nu^2 - A_mu^2 A_nu^1)$です。第3の成分だけなら$[A_mu, A_nu] = A_mu^3 A_nu^3 [T^3, T^3] = 0$なので、$F_(mu nu) = (partial_mu A_nu^3 - partial_nu A_mu^3) T^3$です。1~つの成分だけなら、生成子どうしの交換子が0になり、電磁場と同じです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$F_(mu nu) = F_(mu nu)^a T^a$なので
  $ op("tr")(F_(mu nu) F^(mu nu)) = F_(mu nu)^a F^(b mu nu) op("tr")(T^a T^b) = 1 / 2 F_(mu nu)^a F^(a mu nu) $
  で、#h(1.2pt)$-1 slash 2$~倍すると$-(1 slash 4) F_(mu nu)^a F^(a mu nu)$です。
  ]
]

#answer("s6.3", [6.3], aim: [生成子の数からゲージ粒子の数を求め、ヤン-ミルズのラグランジアン密度を展開して、ゲージ粒子3~つ・4~つの結合の項を読み取り、質量の項がない理由を説明できること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　エルミート行列は、実数の対角成分$N$~個と、複素数の非対角成分$N(N - 1) slash 2$~個（実数で$N(N - 1)$~個）で決まり、合わせて$N^2$~個の実数です。対角和0で1~つ減って$N^2 - 1$です。SU（$N$）の生成子はこの行列の基底（ステップ5）なので、生成子もゲージ粒子も、SU（2）は3、SU（3）は8です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　展開すると
  $ cal(L) = -1 / 4 f^a f^a - 1 / 2 g epsilon_(a b c) f^a A^b A^c - 1 / 4 g^2 epsilon_(a b c) epsilon_(a d e) A^b A^c A^d A^e $
  で、$g^0$、$g^1$、$g^2$の項が出ます。$g^0$の項はゲージ粒子が自由に進むこと、$g^1$の項（ゲージ場の3#sym.wj;次）はゲージ粒子3~つの結合、$g^2$の項（4#sym.wj;次）はゲージ粒子4~つの結合を表します。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　U（1）の変換は数の位相で、ゲージ場も数なので、$[A_mu, A_nu] = 0$です。場の強さに$A$の2#sym.wj;次の項がなく、ラグランジアン密度は$A$の2#sym.wj;次だけで、ゲージ粒子どうしの結合の項がありません（光子どうしの散乱は、電子の対を途中に通すときにだけ、ごくわずかに起こります）。

  質量の項$op("tr")(A_mu A^mu)$は、変換の2~つめの項$-(ii slash g)(partial_mu U) U^dagger$のために変わり（小さな変換では$A^(a mu) partial_mu alpha^a$だけ）、#box[第5節]の$A_mu A^mu$と同じく、ゲージ不変でないので入れられません。
  ]
]
