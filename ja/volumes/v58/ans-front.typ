#import "/template/physics.typ": *

#ans-chapter([入口テストの解答])

#answer("in1", [1], kind: [入口テスト], aim: [円軌道の速さと万有引力から中心の天体の質量を求め、重力ポテンシャルエネルギーから脱出速度を求められること。], back: [#box[第6巻第7節]（ケプラーの法則）、#box[第6巻第1節]（万有引力）、#box[第6巻第2節]（重力ポテンシャル）])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　円軌道では、万有引力が向心力になるので$G M m slash r^2 = m v^2 slash r$、$v = 2 pi r slash T$です。$M$について解くと（ケプラーの第3法則）
  $ M = (4 pi^2 r^3) / (G T^2) = (4 pi^2 times (1.496 times 10^11)^3) / (6.674 times 10^(-11) times (3.156 times 10^7)^2) "kg" med approx 2.0 times 10^30 "kg" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　無限に遠くで速さが0になるぎりぎりの条件は、$(1 slash 2) m v^2 - G M m slash R = 0$です。
  $ v = sqrt((2 G M) / R) = sqrt((2 times 6.674 times 10^(-11) times 1.989 times 10^30) / (6.957 times 10^8)) "m/s" med approx 6.2 times 10^5 "m/s" $
  で、約620~#box[km/s]です。
  ]
]

#answer("in2", [2], kind: [入口テスト], aim: [等分配則で熱運動のエネルギーを求め、黒体放射のエネルギー密度と圧力を計算し、縮退した電子のフェルミ運動量から相対論が要るかを判断できること。], back: [#box[第36巻第5節]（等分配則）、#box[第45巻第6・8・9節]（縮退圧と白色矮星、黒体放射、放射の法則）、#box[第23巻第4節]（放射圧）])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　運動の向きが3~つあり、1~つの向きに$(1 slash 2) k_"B" T$ずつなので
  $ (3 / 2) k_"B" T = 1.5 times 1.381 times 10^(-23) times 1.5 times 10^7 "J" med approx 3.1 times 10^(-16) "J" $
  です。#box[$1 "keV" med = 1.602 times 10^(-16)$~J]で割ると、約1.9~keVです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$u = a_"rad" T^4$、$a_"rad" = 4 sigma slash c = 7.57 times 10^(-16) "J/(m³·K⁴)"$なので
  $ u = 7.57 times 10^(-16) times (1.5 times 10^7)^4 space "J/m"^3 med approx 3.8 times 10^13 space "J/m"^3, quad P = u / 3 approx 1.3 times 10^13 "Pa" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$(3 pi^2 times 1.0 times 10^36)^(1 slash 3) approx 3.09 times 10^12 space "m"^(-1)$なので
  $ p_"F" approx 1.055 times 10^(-34) times 3.09 times 10^12 "kg·m/s" med approx 3.3 times 10^(-22) "kg·m/s" $
  です。$m_e c = 9.109 times 10^(-31) times 2.998 times 10^8 "kg·m/s" med approx 2.7 times 10^(-22) "kg·m/s"$の約1.2~倍で、いちばん速い電子は光の速さに近く、相対論を使う必要があります。
  ]
]

#answer("in3", [3], kind: [入口テスト], aim: [質量の差から結合エネルギーを求め、クーロンの障壁が熱運動のエネルギーよりずっと高いことから、トンネル効果が必要なことを説明できること。], back: [#box[第56巻第2・4・10節]（結合エネルギー、重陽子、核分裂と核融合）、#box[第39巻第2節]（トンネル効果）])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　結合エネルギーは、ばらばらの核子の静止エネルギーの和と、原子核の静止エネルギーの差です。
  $ B = (938.272 + 939.565 - 1875.613) "MeV" med = 2.224 "MeV" $
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　クーロンのエネルギーと熱運動のエネルギーは
  $ (1.440 "MeV·fm") / (2.0 "fm") = 0.72 "MeV" $
  $ k_"B" T = 1.381 times 10^(-23) times 1.5 times 10^7 "J" med approx 2.07 times 10^(-16) "J" med approx 1.3 "keV" $
  です。障壁は熱運動のエネルギーの約560~倍も高く、古典力学では、陽子どうしはほとんど近づけません。

  量子力学では、障壁より低いエネルギーでも、ある確率で障壁を抜けられます（トンネル効果）。熱運動の分布の、エネルギーの高いほうのすそにある陽子が、トンネル効果で障壁を抜けるので、反応が起こります。
  ]
]

#answer("in4", [4], kind: [入口テスト], aim: [シュヴァルツシルト半径と臨界密度を数で求め、フリードマン方程式から物質だけの宇宙の膨張のしかたを導けること。], back: [#box[第48巻第6節]（シュヴァルツシルト時空）、#box[第49巻第9節]（フリードマン方程式）])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$r_"s" = 2 G M slash c^2$なので
  $ r_"s" = (2 times 6.674 times 10^(-11) times 1.989 times 10^30) / (2.998 times 10^8)^2 "m" med approx 2.95 times 10^3 "m" $
  で、約3~kmです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$rho_"c" = 3 H^2 slash (8 pi G)$なので
  $ rho_"c" = (3 times (2.2 times 10^(-18))^2) / (8 pi times 6.674 times 10^(-11)) space "kg/m"^3 med approx 8.7 times 10^(-27) space "kg/m"^3 $
  です。1~m³に陽子5~個ほどの質量です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$k = 0$のフリードマン方程式に$rho = rho_0 (a_0 slash a)^3$を入れると
  $ (dot(a) / a)^2 = (8 pi G) / 3 rho_0 a_0^3 / a^3, quad dot(a) = C a^(-1 slash 2) quad (C = sqrt(8 pi G rho_0 a_0^3 slash 3)) $
  です（膨張しているので$dot(a) > 0$）。$a^(1 slash 2) dif a = C dif t$を、$t = 0$で$a = 0$として積分すると$(2 slash 3) a^(3 slash 2) = C t$なので、$a = (3 C t slash 2)^(2 slash 3) prop t^(2 slash 3)$です。
  ]
]
