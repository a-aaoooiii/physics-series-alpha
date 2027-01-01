#import "/template/physics.typ": *

#ans-chapter([第1節　天体の観測量])

#answer("s1.1", [1.1], aim: [年周視差の定義から距離の単位を換算し、測る精度から距離が決まる範囲を見積もれること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　距離を光の速さ$c = 2.998 times 10^8$~#box[m/s]で割ると、1~auは$1.496 times 10^(11) slash (2.998 times 10^8)$から約499~s（8分20~秒）です。1~pcは
  $ 3.086 times 10^16 "m" slash (2.998 times 10^8 "m/s") approx 1.029 times 10^8 "s" med approx 3.26 med "年" $
  （1~年#box[$= 3.156 times 10^7$~s]）で、1~pcが3.26光年であることと合います。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$d = 1 slash 0.10 "pc" med = 10 "pc"$で、$10 times 3.26 approx 33$~光年です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$d = 1 slash p$なので、$p$の誤差$delta p$による距離の誤差の割合は$delta d slash d = delta p slash p$です。これが0.1以下になるのは$p >= 0.00002 slash 0.1 = 0.0002$~秒角のときで、$d <= 1 slash 0.0002 "pc" med = 5000 "pc"$までの星です。
  ]
]

#answer("s1.2", [1.2], aim: [等級の差を流束の比に直し、距離指数で絶対等級と距離を求められること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$F_1 slash F_2 = 10^(-0.4 (m_1 - m_2))$なので、1等の差では#box[$10^(0.4) approx 2.512$~倍]、10等の差では#box[$10^4 = 10000$~倍]です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　距離指数の式から
  $ M = m - 5 log_(10) d / (10 "pc") = -1.46 - 5 log_(10) 0.264 approx -1.46 + 2.89 = 1.43 $
  です。太陽との差は$4.83 - 1.43 = 3.40$等なので、明るさの比は#box[$10^(0.4 times 3.40) = 10^(1.36) approx 23$~倍]です（目に見える光で比べた値）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$m - M = 16 - (-19) = 35$なので、$5 log_(10) (d slash 10 "pc") = 35$から
  $ d = 10 "pc" med times 10^(35 slash 5) = 10^8 "pc" $
  です（1#sym.wj;億pc、約3#sym.wj;億光年）。
  ]
]

#answer("s1.3", [1.3], aim: [ウィーンの変位則で温度から色を、光度と温度から半径を、ケプラーの第3法則から連星の質量を見積もれること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$lambda_"max" = b slash T$から、12000~Kでは$2.898 times 10^(-3) slash 12000 "m" med approx 240 "nm"$（紫外線）、3000~Kでは$2.898 times 10^(-3) slash 3000 "m" med approx 966 "nm"$（赤外線）です。目に見える光の範囲（380〜750~nm）では、12000~Kの星は短い波長ほど強く、青白く見えます。3000~Kの星は長い波長ほど強く、赤く見えます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　半径は
  $ R = 800 R_dot.o = 800 times 6.957 times 10^8 "m" med approx 5.6 times 10^(11) "m" med approx 3.7 "au" $
  です（$5.6 times 10^(11) slash (1.496 times 10^(11)) approx 3.7$）。太陽の位置に置くと、火星の軌道（1.52~au）をすっかりのみこむ大きさです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$M_1 + M_2 = a^3 slash P^2 = 23.4^3 slash 79.9^2 M_dot.o approx 12813 slash 6384 M_dot.o approx 2.0 M_dot.o$です。和だけでは1~つずつの質量は決まりませんが、重心からの距離の比も使うと、Aが約$1.1 M_dot.o$、Bが約$0.9 M_dot.o$で、2~つとも太陽ほどの質量の星です。
  ]
]
