#import "/template/physics.typ": *

#ans-chapter([第3節　曲がった時空])

#answer("s3.1", [3.1], aim: [$c = 1$の単位とSIのあいだを、時間・加速度・式のそれぞれで行き来できること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　時間に$c$をかけると長さになります。
  $ 1 "ns" -> 3.0 times 10^8 times 10^(-9) = 0.30 "m", quad 1 med "年" med -> 3.0 times 10^8 times 3.16 times 10^7 approx 9.5 times 10^(15) "m" $
  です。1~年は約$9.5 times 10^(15)$~m（1光年）です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　加速度は$c^2$で割ります。$9.8 slash (3.0 times 10^8)^2 approx 1.1 times 10^(-16) space "m"^(-1)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$g$を$g slash c^2$に置きかえるので、$upright(d) tau slash upright(d) t = 1 + g h slash c^2$です（$t$と$tau$は秒、$h$はm）。
  ]
]

#answer("s3.2", [3.2], aim: [座標の取りかえから加速する系の計量を導き、観測者の加速度と時計の進み方を読めること。], back: [#box[第2巻]#sym.wj;#box[第7節]の双曲線関数、#box[第2節]ステップ4の時計の比較])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　ステップ4の式を2~乗すると
  $ dif T^2 = sinh^2(g t) dif x^2 + 2 (1 + g x) sinh(g t) cosh(g t) dif x dif t + (1 + g x)^2 cosh^2(g t) dif t^2 $
  $ dif X^2 = cosh^2(g t) dif x^2 + 2 (1 + g x) sinh(g t) cosh(g t) dif x dif t + (1 + g x)^2 sinh^2(g t) dif t^2 $
  です。$dif X^2$から$dif T^2$を引くと、$dif x dif t$の項は消え、$cosh^2 - sinh^2 = 1$から
  $ -upright(d) T^2 + dif X^2 = upright(d) x^2 - (1 + g x)^2 dif t^2 $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$x$を止めて$X' = X + 1 slash g$、$rho = 1 slash g + x$とおくと
  $ X' = rho cosh(g t), quad T = rho sinh(g t), quad X'^2 - T^2 = rho^2 $
  で、半径$rho$の双曲線です。加速度は
  $ 1 / rho = 1 / (1 slash g + x) = g / (1 + g x) $
  です。床（$x = 0$）では$g$で、上ほど小さくなります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　静止した時計は$upright(d) tau = (1 + g x) dif t$で進むので、天井と床の比は$(1 + g h) slash 1 = 1 + g h$です。SIでは$1 + g h slash c^2$で、#box[第2節]の重力赤方偏移と同じです。
  ]
]

#answer("s3.3", [3.3], aim: [計量の$0 0$~成分から時計の進み方を読み、平らな時空を加速する系の座標で書いた計量の曲率が0になることを計算で確かめられること。], back: [#box[第47巻]#sym.wj;#box[第4・7節]のクリストッフェル記号と曲率])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　回る座標で静止した時計は$upright(d) tau = sqrt(-g_(t t)) dif t = sqrt(1 - Omega^2 r^2) dif t$で進みます。$V = Omega r$とおくと$sqrt(1 - V^2) dif t$で、#box[第29巻]の時間の遅れ（$c = 1$）と同じです。回る座標では、運動による時間の遅れが、計量の成分として現れます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$g_(t t) = -(1 + g x)^2$、$g_(x x) = 1$で、計量は$x$だけの関数です。#box[第47巻]#sym.wj;#box[第4節]の式から
  $ Gamma^x_(t t) = -1 / 2 g^(x x) partial_x g_(t t) = g (1 + g x), quad Gamma^t_(t x) = Gamma^t_(x t) = 1 / 2 g^(t t) partial_x g_(t t) = g / (1 + g x) $
  です。ほかの成分（$Gamma^t_(t t)$、$Gamma^t_(x x)$、$Gamma^x_(t x)$、$Gamma^x_(x x)$）は、$t$での微分か、定数の$g_(x x)$と$g_(t x) = 0$の微分しか含まないので0です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　#box[第47巻]#sym.wj;#box[第7節]の定義で$i = x$、$j = t$、$k = x$、$l = t$とおくと
  $ R^x""_(t x t) = partial_x Gamma^x_(t t) - partial_t Gamma^x_(x t) + Gamma^x_(x m) Gamma^m_(t t) - Gamma^x_(t m) Gamma^m_(x t) $
  です。第1~項は$g^2$、第2~項と第3~項は0（$Gamma^x_(x t) = 0$、$Gamma^x_(x x) = 0$）、第4~項は$m = t$だけが残り$g (1 + g x) times g slash (1 + g x) = g^2$です。合わせて
  $ R^x""_(t x t) = g^2 - 0 + 0 - g^2 = 0 $
  です。2~次元では、曲率テンソルの0でない成分は符号を除いてこの1~つだけ（#box[第47巻]#sym.wj;#box[第7節]）なので、時空は平らです。
  ]
]
