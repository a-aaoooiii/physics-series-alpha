#import "/template/physics.typ": *

#ans-chapter([第8節　レイノルズ数])

#answer("s8.1", [8.1], aim: [代表的な速さと長さを選んでレイノルズ数を見積もり、運ばれる項と粘性の項のどちらが大きいかを判断し、項の大きさをくらべて次元のない比を作れること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$"Re" med = (5.0 times 10^(-4) times 5.0 times 10^(-5)) slash (1.0 times 10^(-6)) = 2.5 times 10^(-2)$で、$"Re" << 1$です。粘性が勝ち、泳ぐのをやめるとすぐに止まります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$"Re" med = (1.5 times 0.50) slash (1.5 times 10^(-5)) = 5.0 times 10^4$で、$"Re" >> 1$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$"Re" med = (1.0 times 0.020) slash (1.0 times 10^(-6)) = 2.0 times 10^4$で、$"Re" >> 1$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　比は$(U slash tau) slash (nu U slash L^2) = L^2 slash (nu tau)$で、$L = sqrt(nu tau)$のとき1になります（#box[第7節]の$sqrt(nu t)$と同じ形）。水で$tau = 0.010$~sなら$L = sqrt(1.0 times 10^(-6) times 0.010)$~m $= 1.0 times 10^(-4)$~m（0.10~mm）で、これより薄い層では粘性の項が勝ちます。
  ]
]

#answer("s8.2", [8.2], aim: [相似則で模型の条件を決め、模型で測った圧力を本物の圧力に直せること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　本物は$"Re" med = 60 times 2.0 slash (1.5 times 10^(-5)) = 8.0 times 10^6$です。模型で同じ値にするには
  $ U = ("Re" thin nu) / L = (8.0 times 10^6 times 1.0 times 10^(-6)) / 0.20 "m/s" med = 40 "m/s" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　相似則では、圧力を$rho U^2$で測った値$p^*$が同じです。したがって
  $ Delta p_"本物" = Delta p_"模型" times (rho_"空気" U_"本物"^2) / (rho_"水" U_"模型"^2) = 1.0 times 10^5 times (1.2 times 60^2) / (1.0 times 10^3 times 40^2) "Pa" med = 2.7 times 10^2 "Pa" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$2.7 times 10^2 times 30$~N $approx 8.1 times 10^3$~Nです。約830~kgの重さを支えられる大きさです。
  ]
]

#answer("s8.3", [8.3], aim: [抗力係数の定義から、レイノルズ数が小さいときと大きいときの抵抗力の形を使い分け、どちらの形になるかをレイノルズ数で説明できること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$A = pi d^2 slash 4$なので
  $ C_D = F / (1/2 rho U^2 A) = (3 pi eta U d times 8) / (rho U^2 pi d^2) = (24 eta) / (rho U d) = 24 / "Re" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$F = C_D (1 slash 2) rho U^2 (pi d^2 slash 4)$は$U^2 d^2$に比例するので、速さを2~倍にすると4~倍、直径を2~倍にしても4~倍です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　雨粒の重さは$m g = rho_"水" (pi d^3 slash 6) g$なので、$3 pi eta U d = m g$から
  $ U = (rho_"水" g d^2) / (18 eta) = (1.0 times 10^3 times 9.81 times (2.0 times 10^(-3))^2) / (18 times 1.8 times 10^(-5)) "m/s" med approx 1.2 times 10^2 "m/s" $
  で、実際の約6~#box[m/s]の20~倍ほどです。6~#box[m/s]でも$"Re" med approx 8 times 10^2$（表）で、1よりずっと大きいので、（1）の式は使えません。

  流れに運ばれる項を無視できず、$C_D$は0.5ほど（図8.1）になり、$24 slash "Re" med approx 0.03$の約17~倍です。抵抗力が（1）の式よりずっと大きいので、ずっと遅い速さで重さとつり合います。
  ]
]
