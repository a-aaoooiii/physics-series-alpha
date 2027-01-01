#import "/template/physics.typ": *

#ans-chapter([第5節　線形化した重力])

#answer("s5.1", [5.1], aim: [$h$の1~次のリッチテンソルから線形化した方程式を導き、弱い重力の計量でニュートンの運動方程式が出ることを確かめられること。], back: [#box[第48巻]#sym.wj;#box[第5節]の測地線方程式の近似])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　ローレンツゲージでは$partial_lambda overline(h)^lambda""_nu = 0$と$overline(h) = -h$から、#h(1.2pt)$partial_lambda h^lambda""_nu = -(1 slash 2) partial_nu overline(h) = (1 slash 2) partial_nu h$です。ステップ2の式の第1~項と第2~項はどちらも$(1 slash 2) partial_mu partial_nu h$で、第4~項と打ち消すので、$R_(mu nu) = -(1 slash 2) square h_(mu nu)$、$R = -(1 slash 2) square h$です。次の式から$square overline(h)_(mu nu) = -16 pi G T_(mu nu)$です。
  $ G_(mu nu) = -1 / 2 square h_(mu nu) + 1 / 4 eta_(mu nu) square h = -1 / 2 square overline(h)_(mu nu) = 8 pi G T_(mu nu) $
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　時間によらないので$partial_0 h = 0$です。$eta^(i i) = 1$、$eta^(0 0) = -1$から、次のようになります。
  $ Gamma^i_(0 0) = 1 / 2 (0 + 0 - partial_i h_(0 0)) = -1 / 2 partial_i (-2 Phi) = partial_i Phi $
  $ Gamma^0_(0 i) = 1 / 2 eta^(0 0) (partial_0 h_(0 i) + partial_i h_(0 0) - partial_0 h_(0 i)) = -1 / 2 partial_i (-2 Phi) = partial_i Phi $
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　#box[第48巻]#sym.wj;#box[第5節]のニュートン極限では、$h_(i j)$を含む項には速度がかかるので省けます。測地線方程式には$Gamma^i_(0 0)$の項だけが残り、$upright(d)^2 x^i slash upright(d) t^2=-Gamma^i_(0 0)=-partial_i Phi$となります。
  ]
]

#answer("s5.2", [5.2], aim: [ゲージ変換で曲率が変わらないことを確かめ、ローレンツゲージの選び方と、一定のずれの意味を説明できること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$h^lambda""_nu = partial^lambda xi_nu + partial_nu xi^lambda$、$h = 2 partial_lambda xi^lambda$なので、ステップ2の式のかっこの中の4~つの項は
  $ partial_lambda partial_mu h^lambda""_nu = square partial_mu xi_nu + partial_mu partial_nu partial_lambda xi^lambda, quad partial_lambda partial_nu h^lambda""_mu = square partial_nu xi_mu + partial_nu partial_mu partial_lambda xi^lambda $
  $ -square h_(mu nu) = -square partial_mu xi_nu - square partial_nu xi_mu, quad -partial_mu partial_nu h = -2 partial_mu partial_nu partial_lambda xi^lambda $
  です（偏微分の順番は入れかえられます）。足すとすべて打ち消し、$R_(mu nu) = 0$です。曲率テンソルの1~次$partial_mu Gamma^rho_(nu sigma) - partial_nu Gamma^rho_(mu sigma)$も、$Gamma^rho_(nu sigma) = partial_nu partial_sigma xi^rho$から0です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$overline(h)'_(mu nu)$の式の発散をとります。
  $ partial^mu overline(h)'_(mu nu) = partial^mu overline(h)_(mu nu) - square xi_nu - partial_nu partial^mu xi_mu + partial_nu partial_alpha xi^alpha $
  で、#h(1.2pt)$partial^mu xi_mu = partial_alpha xi^alpha$なので、第3~項と第4~項が打ち消します。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$xi_0 = eta_(0 0) xi^0 = -epsilon t$なので
  $ h'_(0 0) = h_(0 0) - 2 partial_0 xi_0 = h_(0 0) + 2 epsilon $
  です。新しい時間は$t' = (1 + epsilon) t$で、時計の目盛りを$1 + epsilon$~倍に細かくしたことにあたります。$h_(0 0) = -2 Phi$なので$Phi' = Phi - epsilon$で、$Phi$に定数を足しても、座標の選び方が変わるだけです。

  ニュートンの重力で、ポテンシャルの基準を自由に選べることにあたります。
  ]
]

#answer("s5.3", [5.3], aim: [線形化した方程式から点の質量のまわりの計量を求め、空間の部分が光の曲がりを2~倍にする理由を説明できること。], back: [#box[第17巻]#sym.wj;#box[第9節]のポアソン方程式、#box[第2巻]#sym.wj;#box[第4節]のテイラー展開])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$r != 0$では$nabla^2 (1 slash r)=0$です。原点を囲む球面では、$4 G M slash r$の動径微分に面積をかけると$(-4 G M slash r^2) times 4 pi r^2=-16 pi G M$です。発散定理から、これは方程式の右辺を球内で積分した値に一致します。$Phi=-G M slash r$をステップ6の$h_(i j)=-2 Phi delta_(i j)$に入れると、$g_(i j)=(1+2 G M slash r) delta_(i j)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$upright(d) s^2 = 0$で$x$の向きに進む光では、補正があると
  $ (dif x) / (dif t) = sqrt((1 + 2 Phi) / (1 - 2 Phi)) approx (1 + Phi)(1 + Phi) approx 1 + 2 Phi $
  補正がないと$sqrt(1 + 2 Phi) approx 1 + Phi$です。光が曲がるのは、場所によって光の速さ（座標で測ったもの）が違い、遅い側に向きが曲がるからです。速さのずれが2~倍なので、曲がる角も2~倍になります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$2 Phi = -1.4 times 10^(-9)$なので、$1.4 times 10^(-9)$だけ遅くなります。
  ]
]
