#import "/template/physics.typ": *

#ans-chapter([第2節　星の静水圧平衡])

#answer("s2.1", [2.1], aim: [平均の密度を求め、柱の力のつり合いから静水圧平衡の式を導いて一様な密度の星で積分し、中心の圧力を見積もれること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　体積は$(4 pi slash 3) R_dot.o^3 = (4 pi slash 3)(6.957 times 10^8 "m")^3 approx 1.410 times 10^(27) space "m"^3$なので
  $ rho = (1.989 times 10^(30) "kg") / (1.410 times 10^(27) space "m"^3) approx 1.41 times 10^3 "kg/m³" $
  です。水の1.4~倍ほどです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　柱にはたらく力は、内側の面を外向きに押す$P(r) A$、外側の面を内向きに押す$P(r + dif r) A$、中心に向かう重力$G M(r) rho A dif r slash r^2$です。外向きを正として和を0とおき、$P(r + dif r) - P(r) = (dif P slash upright(d) r) dif r$を使って$A dif r$で割ると、$dif P slash upright(d) r = -G M(r) rho slash r^2$です。これに$M(r) = M (r slash R)^3$と$rho = 3 M slash (4 pi R^3)$を入れると、$dif P slash upright(d) r = -3 G M^2 r slash (4 pi R^6)$です。積分すると$P(r) = -3 G M^2 r^2 slash (8 pi R^6) + C$で、$P(R) = 0$から$C = 3 G M^2 slash (8 pi R^4)$なので
  $ P(r) = (3 G M^2) / (8 pi R^4) (1 - r^2 / R^2) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$P_"c" = 3 G M^2 slash (8 pi R^4)$に地球の値を入れると
  $ P_"c" = (3 times 6.674 times 10^(-11) times (5.97 times 10^24)^2) / (8 pi (6.37 times 10^6)^4) "Pa" med approx 1.7 times 10^(11) "Pa" $
  です。地球の中心の本当の圧力は約#box[$3.6 times 10^(11)$~Pa]で、中心に重い鉄の核があるぶん高くなります。
  ]
]

#answer("s2.2", [2.2], aim: [一様な密度の星の中心の温度を見積もり、自由落下時間の式を楕円軌道から導いて、星がつり合いの状態にあることを説明できること。], back: [#box[第6巻第7節]の楕円軌道の周期])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　一様な密度の星の$P_"c" = 3 G M^2 slash (8 pi R^4)$と$rho = 3 M slash (4 pi R^3)$を、#study-ref("read-2")[解説例「太陽の中心の温度の見積もり」]の$T = mu m_p P slash (rho k_"B")$に入れると
  $ T_"c" = (mu m_p G M) / (2 k_"B" R) $
  で、$M slash R$に比例します。太陽の値（$mu = 0.6$）では#box[$6.9 times 10^6$~K]なので、$M slash R$が太陽の2~倍のこの星では、約#box[$1.4 times 10^7$~K]です。重い星ほど、中心は熱くなります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　中心に向かってまっすぐ落ちる運動は、離心率が1に近づいた、とてもつぶれた楕円軌道とみなせます。落ちはじめの点（距離$R$）が遠点、中心が焦点なので、長半径は$a = R slash 2$です。周期は$2 pi sqrt(a^3 slash (G M))$で、中心までの時間はその半分です。
  $ t_"ff" = pi sqrt((R slash 2)^3 / (G M)) = pi sqrt(R^3 / (8 G M)) $
  $M = (4 pi slash 3) R^3 rho$を入れると、$t_"ff" = sqrt(pi^2 R^3 times 3 slash (8 G times 4 pi R^3 rho)) = sqrt(3 pi slash (32 G rho))$です。太陽の#box[$t_"ff" approx 1.8 times 10^3$~s]（約30分）は、年齢46#sym.wj;億年（#box[$1.5 times 10^17$~s]）の#box[$10^(-14)$~倍]ほどです。

  つり合いがずれていれば、30分ほどで大きさが目に見えて変わるはずなので、#box[何十億年]もほぼ同じ大きさで光る太陽は、ほぼ完全につり合いの状態にあるといえます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$t_"ff" = sqrt(3 pi slash (32 times 6.674 times 10^(-11) times 10^9)) "s" med approx 2.1 "s"$です。白色矮星は、2~秒ほどでつり合いに戻ります。
  ]
]

#answer("s2.3", [2.3], aim: [静水圧平衡の式から、密度の分布によらない中心の圧力の下限を導き、太陽の値と比べられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　積の微分と、静水圧平衡の式・$dif M slash upright(d) r = 4 pi r^2 rho$から
  $ dif / (dif r) (P + (G M^2) / (8 pi r^4)) = -(G M rho) / r^2 + G / (8 pi) ((2 M times 4 pi r^2 rho) / r^4 - (4 M^2) / r^5) = -(G M^2) / (2 pi r^5) $
  です。$G M rho slash r^2$の項が打ち消し合います。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　（1）の右辺は負なので、$f(r) = P + G M^2 slash (8 pi r^4)$は外へ行くほど減ります。中心の近くでは$M approx (4 pi slash 3) rho_"c" r^3$なので$G M^2 slash (8 pi r^4) prop r^2 -> 0$で、$f(0) = P_"c"$です。表面では$P(R) = 0$なので$f(R) = G M^2 slash (8 pi R^4)$です。$f$は減るので、$P_"c" = f(0) > f(R) = G M^2 slash (8 pi R^4)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　太陽では
  $ (G M_dot.o^2) / (8 pi R_dot.o^4) = (6.674 times 10^(-11) times (1.989 times 10^(30))^2) / (8 pi (6.957 times 10^8)^4) "Pa" med approx 4.5 times 10^(13) "Pa" $
  で、一様な密度の場合（#box[$1.3 times 10^(14)$~Pa]）の3#sym.wj;分の1です。本当の中心の圧力（#box[$2.5 times 10^(16)$~Pa]）は、この下限よりずっと大きくなっています。
  ]
]
