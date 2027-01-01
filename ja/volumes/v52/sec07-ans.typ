#import "/template/physics.typ": *

#ans-chapter([第7節　格子比熱と熱伝導])

#answer("s7.1", [7.1], aim: [群速度から状態密度を求め、低温の格子比熱をフォノンの気体として導いて、デバイ模型の低温の式と結びつけられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$k > 0$では$omega = omega_"max" sin(k a slash 2)$なので
  $ (dif omega) / (dif k) = (a omega_"max") / 2 cos(k a slash 2), quad cos(k a slash 2) = sqrt(1 - sin^2 (k a slash 2)) = sqrt(1 - omega^2 / omega_"max"^2) $
  で、#h(1.2pt)$abs(dif omega slash upright(d) k) = (a slash 2) sqrt(omega_"max"^2 - omega^2)$です。ステップ2の$g = L slash (pi abs(dif omega slash upright(d) k))$に$L = N a$を入れると、$g = 2 N slash (pi sqrt(omega_"max"^2 - omega^2))$です。$omega = omega_"max" sin phi$とおくと
  $ integral_0^(omega_"max") (2 N) / (pi sqrt(omega_"max"^2 - omega^2)) dif omega = (2 N) / pi integral_0^(pi slash 2) dif phi = N $
  で、振動子の数$N$に一致します。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$omega = (k_"B" T slash ℏ) x$とおくと
  $ ℏ omega^3 dif omega = (k_"B" T)^4 / ℏ^3 x^3 dif x $
  です。係数は$(1 slash (2 pi^2)) times pi^4 slash 15 = pi^2 slash 30$です。$T^4$を微分すると$4 T^3$なので、$V$で割って
  $ C = pi^2 / 30 (1 / v_"L"^3 + 2 / v_"T"^3) (4 k_"B"^4 T^3) / ℏ^3 = (2 pi^2) / 15 k_"B" ((k_"B" T) / ℏ)^3 (1 / v_"L"^3 + 2 / v_"T"^3) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　かっこの中を$3 slash v^3$にすると
  $ C = (2 pi^2) / 5 k_"B" ((k_"B" T) / (ℏ v))^3 $
  です。$theta_"D"$の式から$(k_"B" T slash (ℏ v))^3 = 6 pi^2 n (T slash theta_"D")^3$なので、体積$V$をかけると
  $ C V = (2 pi^2) / 5 V k_"B" times 6 pi^2 n (T / theta_"D")^3 = (12 pi^4) / 5 N k_"B" (T / theta_"D")^3 $
  で、同じです。
  ]
]

#answer("s7.2", [7.2], aim: [熱伝導率の目安の式で平均自由行程を見積もり、高温と極低温で熱伝導率がどう決まるかを説明できること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　次のとおりで、シリコンの約6~倍です。
  $ ell approx (3 kappa) / (C v) = (3 times 2000) / (1.8 times 10^6 times 1.4 times 10^4) "m" med approx 2.4 times 10^(-7) "m" med = 240 "nm" $
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$C$と$v$が一定で$ell prop 1 slash T$なので、$kappa prop 1 slash T$で、温度が2~倍になると熱伝導率は半分になります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$k_"B" T slash (ℏ v) = 1.381 times 10^(-23) slash (1.055 times 10^(-34) times 6.35 times 10^3) approx 2.06 times 10^7 space "m"^(-1)$で、定理の式のかっこの中を$3 slash v^3$にすると、単位体積あたりの熱容量は
  $ C = (2 pi^2) / 5 k_"B" ((k_"B" T) / (ℏ v))^3 approx 3.95 times 1.381 times 10^(-23) times (2.06 times 10^7)^3 approx 0.48 "J/(m³·K)" $
  です。熱伝導率は
  $ kappa approx 1 / 3 times 0.48 times 6.35 times 10^3 times 1.0 times 10^(-3) "W/(m·K)" med approx 1.0 "W/(m·K)" $
  です。室温に比べて平均自由行程は約2万倍に延びますが、熱容量は約350万分の1に減ります。熱伝導率は室温の約150分の1です。
  ]
]

#answer("s7.3", [7.3], aim: [波数の和がゾーンの外に出るかどうかでノーマル過程とウムクラップ過程を見分け、ウムクラップ過程で向きが逆になることを確かめられること。], back: [#box[第4節]ステップ2の波数の選び方と#box[第5節]ステップ2の群速度の符号])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$q_1 + q_2 = 1.3 pi slash a$はゾーンの外なので、$G = 2 pi slash a$を引いて$q_3 = -0.7 pi slash a$です。$q_1 + q_2 = q_3 + G$（$G != 0$）なので、ウムクラップ過程です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$q_1 + q_2 = 0.7 pi slash a$はゾーンの中なので、$q_3 = 0.7 pi slash a$で、ノーマル過程です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　群速度は$(a omega_"max" slash 2) cos(k a slash 2)$に$k$の符号をつけたもので、$q_1$、$q_2$のフォノン（$k > 0$）は右へ、$q_3 = -0.7 pi slash a$のフォノンは左へ進みます。ウムクラップ過程では、熱を運ぶ向きが逆になります。
  ]
]
