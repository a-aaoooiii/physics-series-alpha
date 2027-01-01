#import "/template/physics.typ": *

#ans-chapter([入口テストの解答])

#answer("in1", [1], kind: [入口テスト], aim: [2~つの光子の不変質量を4#sym.wj;元運動量から求め、自然単位系で長さをエネルギーの逆数に直せること。], back: [#box[第30巻第4節]の不変質量と#box[第50巻第1節]の自然単位系])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　不変質量の2#sym.wj;乗は、全エネルギーの2#sym.wj;乗から全運動量の2#sym.wj;乗を引いたものです。光子は$abs(bold(p)) = E$なので
  $ M^2 = (E_1 + E_2)^2 - abs(bold(p)_1 + bold(p)_2)^2 = 2 E_1 E_2 (1 - cos theta) $
  です。$theta = 90 degree$では$M^2 = 2 times 3.0 times 4.0 space "GeV"^2 med = 24 space "GeV"^2$で、$M approx 4.9$~GeVです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$ℏ c = 0.1973$~#box[GeV·fm]を1とおくので
  $ 1 "fm" med = 1 / (0.1973 "GeV") approx 5.07 space "GeV"^(-1) $
  です。
  ]
]

#set text(size:11.6pt)
#set par(leading:1.45em)
#answer("in2", [2], kind: [入口テスト], aim: [下降演算子で合成した状態を積の基底に分け、SU（2）の生成子の交換関係と、SU（3）の表現の積の分解を確かめられること。], back: [#box[第41巻第3節]の昇降演算子、#box[第42巻第2・6節]のパウリ行列と角運動量の合成、#box[第46巻第5・8節]の群と表現])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$hat(J)_- = hat(J)_-^((1)) + hat(J)_-^((2))$を両辺にかけます。左辺は$hat(J)_- |3 slash 2, 3 slash 2 chevron.r = sqrt(3) |3 slash 2, 1 slash 2 chevron.r$、右辺は$hat(J)_-^((1)) |1 chevron.r = sqrt(2) |0 chevron.r$、$hat(J)_-^((2)) lr(|arrow.t chevron.r) = lr(|arrow.b chevron.r)$から
  $ sqrt(3) |3 slash 2, 1 slash 2 chevron.r = sqrt(2) |0 chevron.r lr(|arrow.t chevron.r) + |1 chevron.r lr(|arrow.b chevron.r), quad |3 slash 2, 1 slash 2 chevron.r = sqrt(2 / 3) |0 chevron.r lr(|arrow.t chevron.r) + sqrt(1 / 3) |1 chevron.r lr(|arrow.b chevron.r) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$sigma_1 sigma_2 = ii sigma_3$、$sigma_2 sigma_1 = -ii sigma_3$なので
  $ [T^1, T^2] = 1 / 4 (sigma_1 sigma_2 - sigma_2 sigma_1) = 1 / 4 times 2 ii sigma_3 = ii T^3 $
  です。SU（3）では$bold(3) times.o overline(bold(3)) = bold(8) plus.o bold(1)$（$3 times 3 = 8 + 1$）で、8~次元と1~次元に分かれます。
  ]
]

#set text(size:10.5pt)
#set par(leading:1.05em)
#set text(size:11.6pt)
#set par(leading:1.45em)
#answer("in3", [3], kind: [入口テスト], aim: [ゲージ変換で電磁場テンソルが変わらないことと、位相の変換の対称性から保存則が出ることを示し、ガンマ行列の2#sym.wj;乗と反交換を確かめられること。], back: [#box[第21巻第7節]のゲージ変換、#box[第31巻第3節]の電磁場テンソル、#box[第13巻第2節]のネーターの定理、#box[第51巻第1節]の複素スカラー場、#box[第50巻第3節]のガンマ行列])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$F_(mu nu) -> partial_mu (A_nu + partial_nu Lambda) - partial_nu (A_mu + partial_mu Lambda) = F_(mu nu) + partial_mu partial_nu Lambda - partial_nu partial_mu Lambda = F_(mu nu)$です。微分の順序は入れかえられるので、最後の2~つの項は打ち消します。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$alpha$は定数なので、#h(1.2pt)$partial_mu phi -> ee^(ii alpha) partial_mu phi$、#h(1.2pt)$partial_mu phi^* -> ee^(-ii alpha) partial_mu phi^*$で、積$partial_mu phi^* partial^mu phi$も$phi^* phi$も変わりません。連続的な変換で作用が変わらないので、ネーターの定理から、保存する流れ$j^mu$（連続の式$partial_mu j^mu = 0$を満たす電荷の流れ）があり、全電荷が保存します。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$beta = "diag"(I, -I)$、$alpha_1$は非対角のブロックに$sigma_1$を置いた行列なので、$gamma^1 = beta alpha_1$は、右上に$sigma_1$、左下に$-sigma_1$を置いた行列です。$(gamma^0)^2 = "diag"(I, I) = I$です。$(gamma^1)^2$は、ブロックのかけ算で対角に$-sigma_1^2 = -I$が並ぶので$-I$です。$gamma^0 gamma^1$は右上が$sigma_1$、左下が$sigma_1$、$gamma^1 gamma^0$は右上が$-sigma_1$、左下が$-sigma_1$なので、和は0です。
  ]
]

#set text(size:10.5pt)
#set par(leading:1.05em)
#answer("in4", [4], kind: [入口テスト], aim: [やりとりする粒子の質量から力の到達距離を、幅から寿命を求め、β崩壊の$Q$値を計算できること。], back: [#box[第56巻第3・8節]の湯川ポテンシャルとβ崩壊、#box[第44巻第10節]の幅と寿命])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　到達距離は、やりとりする粒子の質量の逆数です。SIでは$a = ℏ slash (m c) = ℏ c slash (m c^2)$なので、$a = 197.3 slash 140$~fm $approx 1.4$~fmです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$tau = ℏ slash Gamma = 6.582 times 10^(-22) slash 120 "s" med approx 5.5 times 10^(-24) "s"$です。幅が大きいほど寿命は短く、100~MeVほどの幅は、強い相互作用ですぐに崩れる粒子（共鳴）の目安です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　式は$n -> p + e^- + overline(nu)_e$で、ニュートリノの質量を無視すると
  $ Q = m_n - m_p - m_e = 939.565 - 938.272 - 0.511 "MeV" med approx 0.782 "MeV" $
  です。このエネルギーを電子と反ニュートリノ（と、わずかに陽子）が分け合うので、電子の運動エネルギーは0から約0.78~MeVまで連続的に広がります。
  ]
]
