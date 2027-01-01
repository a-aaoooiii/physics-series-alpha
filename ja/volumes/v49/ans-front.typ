#import "/template/physics.typ": *

#ans-chapter([入口テストの解答])

#answer("in1", [1], kind: [入口テスト], aim: [4#sym.wj;元速度の規格化、動く粒子の集まりの数の密度、エネルギー運動量テンソルの成分の意味を確かめられること。], back: [#box[第30巻]#sym.wj;#box[第2節]の4#sym.wj;元速度、#box[第29巻]#sym.wj;#box[第4節]の長さの縮み、#box[第31巻]#sym.wj;#box[第8・9節]の電磁場])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$gamma = 1 slash sqrt(1 - v^2)$として$u^mu = gamma (1, v, 0, 0)$です。
  $ eta_(mu nu) u^mu u^nu = gamma^2 (-1 + v^2) = -(1 - v^2) / (1 - v^2) = -1 $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　静止系で、長さ$L_0$の箱の中に$N$~個の粒子があるとします（数の密度$n_0 = N slash (L_0 S)$、$S$は動く向きに垂直な面積）。動いて見える系では、動く向きの長さが$L_0 slash gamma$に縮み、垂直な面積は変わりません。粒子の数$N$は同じなので、数の密度は$N slash (L_0 S slash gamma) = gamma n_0$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$T^(0 0)$はエネルギーの密度、$T^(0 i)$は$i$の向きの運動量の密度（$c = 1$では、$i$の向きのエネルギーの流れ$T^(i 0)$と同じ）、$T^(i j)$は$i$の向きへ流れる、運動量の$j$#sym.wj;成分（運動量の流れ）です。
  ]
]

#answer("in2", [2], kind: [入口テスト], aim: [計量からクリストッフェル記号と共変発散を計算し、曲率テンソルを縮約してリッチテンソルとスカラー曲率を求められること。], back: [#box[第47巻]#sym.wj;#box[第4・5節]の共変微分と発散、#box[第7・8節]の曲率と縮約])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$g_(r r) = 1$、$g_(phi phi) = r^2$で、$r$による微分だけが0でないので
  $ Gamma^r_(phi phi) = -1 / 2 partial_r (r^2) = -r, quad Gamma^phi_(r phi) = Gamma^phi_(phi r) = (partial_r (r^2)) / (2 r^2) = 1 / r $
  で、ほかは0です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$g = r^2$なので$sqrt(abs(g)) = r$で
  $ nabla_i V^i = 1 / r partial_r (r times 1 / r) + partial_phi 0 = 1 / r partial_r (1) = 0 $
  です。外向きに$1 slash r$で弱くなる場は、原点の外では湧き出しがありません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$R^phi""_(phi phi phi) = 0$なので、$R_(phi phi) = R^theta""_(phi theta phi) = sin^2 theta$です。$R_(theta theta) = R^phi""_(theta phi theta)$は、添字を下げた
  $ R_(phi theta phi theta) = R_(theta phi theta phi) = g_(theta theta) R^theta""_(phi theta phi) = a^2 sin^2 theta $
  を$g_(phi phi) = a^2 sin^2 theta$で割って1です。スカラー曲率は
  $ R = g^(theta theta) R_(theta theta) + g^(phi phi) R_(phi phi) = 1 / a^2 times 1 + 1 / (a^2 sin^2 theta) times sin^2 theta = 2 / a^2 $
  です。
  ]
]

#answer("in3", [3], kind: [入口テスト], aim: [計量から止まった時計の進み方を読み、シュヴァルツシルト半径の大きさを求められること。], back: [#box[第48巻]#sym.wj;#box[第3・6節]の計量、時計の進み方、シュヴァルツシルト半径])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　止まった時計では$upright(d) tau^2 = -g_(0 0) dif t^2 = (1 + 2 Phi) dif t^2$なので、$upright(d) tau slash upright(d) t = sqrt(1 + 2 Phi) approx 1 + Phi$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$upright(d) tau slash upright(d) t = sqrt(1 - 2 M slash r) = sqrt(1 - 2 slash 4) = sqrt(0.5) approx 0.71$~倍です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$r_"s" = 2 G M slash c^2 = 2 times 1.33 times 10^20 slash (3.0 times 10^8)^2 approx 2.96 times 10^3$~m、つまり約3.0~kmです。
  ]
]

#answer("in4", [4], kind: [入口テスト], aim: [平面波の分散関係、電磁気のゲージ変換、遅延ポテンシャルの形を確かめられること。], back: [#box[第11巻]#sym.wj;#box[第10節]の平面波、#box[第21巻]#sym.wj;#box[第7節]のゲージ変換、#box[第28巻]#sym.wj;#box[第1節]の遅延ポテンシャル])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$partial_t^2 f = -omega^2 f$、#h(1.2pt)$nabla^2 f = -|bold(k)|^2 f$なので、$(-omega^2 + |bold(k)|^2) f = 0$です。$omega = |bold(k)|$（光の速さで進む）が条件です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$bold(E) = -nabla phi - partial_t bold(A)$は
  $ -nabla (phi - partial_t chi) - partial_t (bold(A) + nabla chi) = -nabla phi - partial_t bold(A) + nabla partial_t chi - partial_t nabla chi = bold(E) $
  で変わりません。$bold(B) = nabla times bold(A)$も、#h(1.2pt)$nabla times nabla chi = 0$なので変わりません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$R = |bold(r) - bold(r)'|$として
  $ A^mu (bold(r), t) = mu_0 / (4 pi) integral (J^mu (bold(r)', t - R)) / R dif V' $
  です。源の各点の、光が距離$R$を進む時間だけ前の値で決まります。
  ]
]

#answer("in5", [5], kind: [入口テスト], aim: [円軌道の連星の角速度とエネルギー、電荷の分布の4~重極モーメント、光の干渉の強度を求められること。], back: [#box[第6巻]#sym.wj;#box[第3・7節]の連星、#box[第18巻]#sym.wj;#box[第7節]の4~重極、#box[第24巻]#sym.wj;#box[第4節]の干渉])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　相対運動は、換算質量$mu = m_1 m_2 slash M$（$M = m_1 + m_2$）の物体が、引力$G m_1 m_2 slash a^2$を受けて半径$a$の円を回る運動です。$mu a Omega^2 = G m_1 m_2 slash a^2$から
  $ Omega^2 = (G M) / a^3 $
  です。運動エネルギーは$(1 slash 2) mu a^2 Omega^2 = G m_1 m_2 slash (2 a)$なので
  $ E = (G m_1 m_2) / (2 a) - (G m_1 m_2) / a = -(G m_1 m_2) / (2 a) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　2~つの電荷は$(plus.minus d, 0, 0)$で、$r^2 = d^2$です。
  $ Q_(x x) = 2 q (3 d^2 - d^2) = 4 q d^2, quad Q_(y y) = Q_(z z) = 2 q (0 - d^2) = -2 q d^2 $
  です（対角の和は0）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$I = I_0 + I_0 + 2 sqrt(I_0 I_0) cos Delta phi = 2 I_0 (1 + cos Delta phi)$で、$upright(d) I slash upright(d) (Delta phi) = -2 I_0 sin Delta phi$です。$Delta phi = pi slash 2$のあたりで、位相の小さな変化に対する強度の変化がいちばん大きくなります。
  ]
]
