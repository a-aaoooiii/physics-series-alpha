#import "/template/physics.typ": *

#ans-chapter([第7節　曲率])

#answer("s7.1", [7.1], aim: [定義の式の反対称性を確かめ、平らな面では、曲がった座標でも、外から見て曲がった面でも、曲率テンソルが0になることを計算できること。], back: [#study-ref("fig-7.1")[図7.1]の2つの道、#box[第3節]ステップ4の円周])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　定義の$k$と$l$を入れかえると
  $ R^i""_(j l k) = partial_l Gamma^i_(k j) - partial_k Gamma^i_(l j) + Gamma^i_(l m) Gamma^m_(k j) - Gamma^i_(k m) Gamma^m_(l j) $
  です。第1~項と第2~項、第3~項と第4~項が、それぞれ入れかわって符号が変わっているので、全体は$-R^i""_(j k l)$です。

  先に$x^l$の向きに進むと、ステップ2の$k$と$l$、$epsilon$と$eta$を入れかえることになり、変化は$-R^i""_(j l k) V^j eta epsilon = R^i""_(j k l) V^j epsilon eta$です。

  四角を逆向きに回ると変化の符号が逆になることと合います。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　定義で$i = r$、$j = phi$、$k = r$、$l = phi$とおくと
  $ R^r""_(phi r phi) = partial_r Gamma^r_(phi phi) - partial_phi Gamma^r_(r phi) + Gamma^r_(r m) Gamma^m_(phi phi) - Gamma^r_(phi m) Gamma^m_(r phi) $
  です。第1~項は$partial_r (-r) = -1$です。$Gamma^r_(r r) = Gamma^r_(r phi) = 0$なので、第2・3~項は0です。第4~項は$m = phi$だけが残り、$Gamma^r_(phi phi) Gamma^phi_(r phi) = -r times 1 slash r = -1$です。

  合わせて$R^r""_(phi r phi) = -1 - 0 + 0 - (-1) = 0$です。極座標の$Gamma$は0ではありませんが、曲率テンソルは0です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　計量の成分$g_(phi phi) = b^2$、$g_(z z) = 1$がどこでも同じ定数なので、#box[第4節]の定理の式で、クリストッフェル記号はすべて0です。定義の4~つの項は、どれも$Gamma$かその微分を含むので、$R$はすべて0です。#box[第3節]では、円柱の上の小さな円の周は$2 pi rho$で、曲がりの大きさは0でした。切り開くと平面になる円柱は、中に住む人にとって平らで、曲率テンソルもそれと合います。
  ]
]

#answer("s7.2", [7.2], aim: [球面の曲率テンソルの別の成分と添字の反対称性、共変微分の順番を入れかえた差を計算し、地球の上の小さな四角で回る角を見積もれること。], back: [#box[第4節]ステップ6の球面、#box[第7節]ステップ3・4の共変微分の順番と曲率])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　定義で$i = phi$、$j = theta$、$k = phi$、$l = theta$とおくと
  $ R^phi""_(theta phi theta) = partial_phi Gamma^phi_(theta theta) - partial_theta Gamma^phi_(phi theta) + Gamma^phi_(phi m) Gamma^m_(theta theta) - Gamma^phi_(theta m) Gamma^m_(phi theta) $
  です。$Gamma^phi_(theta theta) = 0$なので第1~項は0、$Gamma^m_(theta theta) = 0$（$m = theta$、$phi$のどちらも）なので第3~項も0です。第2~項は
  $ -partial_theta (cos theta) / (sin theta) = -(-sin^2 theta - cos^2 theta) / (sin^2 theta) = 1 / (sin^2 theta) $
  です。第4~項は$m = phi$だけが残り、$Gamma^phi_(theta phi) Gamma^phi_(phi theta) = cos^2 theta slash sin^2 theta$です。合わせて
  $ R^phi""_(theta phi theta) = 1 / (sin^2 theta) - (cos^2 theta) / (sin^2 theta) = 1 $
  です。下げると$R_(phi theta phi theta) = g_(phi phi) R^phi""_(theta phi theta) = a^2 sin^2 theta$で、ステップ4の$R_(theta phi theta phi) = a^2 sin^2 theta$と等しくなります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　後ろの2~つを入れかえると符号が変わるので$R_(theta phi phi theta) = -R_(theta phi theta phi) = -a^2 sin^2 theta$です。前の2~つを入れかえても符号が変わるので$R_(phi theta theta phi) = -R_(theta phi theta phi) = -a^2 sin^2 theta$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　回る角は$K times$面積$= (100 "km")^2 slash (6371 "km")^2$です。
  $ (1.0 times 10^4) / (4.059 times 10^7) approx 2.46 times 10^(-4) "rad" $
  で、$1 "rad" = (180 slash pi) times 3600 med "秒角" approx 2.06 times 10^5 med "秒角"$なので、約51~秒角です。地球の曲がりは、100~kmの広さでは、ベクトルの向きのずれとしてはとても小さいことがわかります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$nabla_l V^i = Gamma^i_(l phi)$なので、#h(1.2pt)$nabla_theta V^phi = cos theta slash sin theta$、#h(1.2pt)$nabla_phi V^theta = -sin theta cos theta$、#h(1.2pt)$nabla_theta V^theta = nabla_phi V^phi = 0$です。もう1回共変微分すると、0になる項を除いて
  $ nabla_theta nabla_phi V^theta = partial_theta (-sin theta cos theta) - Gamma^phi_(theta phi) nabla_phi V^theta = sin^2 theta - cos^2 theta + cos^2 theta = sin^2 theta $
  $ nabla_phi nabla_theta V^theta = Gamma^theta_(phi phi) nabla_theta V^phi - Gamma^phi_(phi theta) nabla_phi V^theta = -cos^2 theta + cos^2 theta = 0 $
  です。差は$sin^2 theta$で、$R^theta""_(phi theta phi) V^phi = sin^2 theta$と一致します。
  ]
]

#answer("s7.3", [7.3], aim: [計量からクリストッフェル記号と曲率を計算して、ガウス曲率が負の面があることと、そのときの回る向きを説明できること。], back: [#box[第4節]ステップ5のクリストッフェル記号、#box[第7節]ステップ5のガウス曲率])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$g_(x x) = g_(y y) = 1 slash y^2$、$g_(x y) = 0$なので$g^(x x) = g^(y y) = y^2$です。計量は$y$だけにより、#h(1.2pt)$partial_y g_(x x) = partial_y g_(y y) = -2 slash y^3$です。#box[第4節]の定理$Gamma^l_(i j) = (1 slash 2) g^(l k) (partial_i g_(j k) + partial_j g_(i k) - partial_k g_(i j))$から
  $ Gamma^x_(x y) = 1 / 2 y^2 partial_y g_(x x) = -1 / y, quad Gamma^y_(x x) = 1 / 2 y^2 (-partial_y g_(x x)) = 1 / y, quad Gamma^y_(y y) = 1 / 2 y^2 partial_y g_(y y) = -1 / y $
  です。$Gamma^x_(x x)$、$Gamma^x_(y y)$、$Gamma^y_(x y)$は、どれも$x$での微分か、$g_(x y) = 0$の微分しか含まないので0です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　定義で$i = x$、$j = y$、$k = x$、$l = y$とおくと
  $ R^x""_(y x y) = partial_x Gamma^x_(y y) - partial_y Gamma^x_(x y) + Gamma^x_(x m) Gamma^m_(y y) - Gamma^x_(y m) Gamma^m_(x y) $
  です。第1~項は0、第2~項は$-partial_y (-1 slash y) = -1 slash y^2$です。第3~項は$m = y$だけが残り$Gamma^x_(x y) Gamma^y_(y y) = 1 slash y^2$、第4~項は$m = x$だけが残り$Gamma^x_(y x) Gamma^x_(x y) = 1 slash y^2$です。合わせて
  $ R^x""_(y x y) = 0 - 1 / y^2 + 1 / y^2 - 1 / y^2 = -1 / y^2 $
  です。$R_(x y x y) = g_(x x) R^x""_(y x y) = -1 slash y^4$、$g = 1 slash y^4$なので$K = R_(x y x y) slash g = -1$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$K < 0$なので、回る角$K times$面積は負です。ベクトルは、1~周する向き（反時計回り）と逆の、時計回りに回ります。球面（$K > 0$）では、1~周する向きと同じ反時計回りでした。回る大きさは、どちらも$abs(K) times$面積です。
  ]
]
