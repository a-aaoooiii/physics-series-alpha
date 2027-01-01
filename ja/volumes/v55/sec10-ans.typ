#import "/template/physics.typ": *

#ans-chapter([第10節　レーザー冷却])

#answer("s10.1", [10.1], aim: [光子1~つの運動量で決まるはね返りの速さと、いちばん大きな減速から、原子を止める光子の数・時間・距離を見積もり、自然放出のはね返りが平均で消える理由を説明できること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$v_"r" = 6.626 times 10^(-34) slash (3.82 times 10^(-26) times 589 times 10^(-9)) "m/s" med approx 2.9 times 10^(-2)$~#box[m/s]です。1~回の吸収で2.9~#box[cm/s]ずつ遅くなるので、500~#box[m/s]を止めるには$500 slash 0.029 approx 1.7 times 10^4$~個の光子を吸います。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$a_"max" approx 9.2 times 10^5$~#box[m/s]#super[2]なので、時間は
  $ t = v / a_"max" = 500 / (9.2 times 10^5) "s" med approx 5.4 times 10^(-4) "s" $
  で、距離は$v^2 slash (2 a_"max") = 500^2 slash (2 times 9.2 times 10^5) "m" med approx 0.14$~mです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　自然放出の向きはでたらめで、ある向きと、その逆の向きに出る確率は等しいので、はね返りの運動量のベクトルの平均は0です。1~回ごとの運動量は変わりますが、平均の力にはなりません（ゆらぎとして、原子を温めます）。
  ]
]

#answer("s10.2", [10.2], aim: [上の準位にいる割合の式から散乱の速さを導き、飽和の強度を数で求め、摩擦の係数を微分で導いて離調の符号の意味を確かめられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$dif P_e slash upright(d) t = 0$から$P_e = W slash (Gamma + 2 W)$です。$L = 1 slash (1 + 4 delta^2 slash Gamma^2)$とおくと$W = Gamma s L slash 2$なので
  $ R = Gamma P_e = (Gamma W) / (Gamma + 2 W) = Gamma / 2 (s L) / (1 + s L) = Gamma / 2 s / (1 slash L + s) = Gamma / 2 s / (1 + s + 4 delta^2 slash Gamma^2) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$sigma_0 = (589 times 10^(-9))^2 slash (2 pi) space "m"^2 med approx 5.52 times 10^(-14)$~m#super[2]、$ℏ omega = h c slash lambda approx 3.37 times 10^(-19)$~Jなので
  $ I_"s" = (ℏ omega Gamma) / (2 sigma_0) = (3.37 times 10^(-19) times 6.25 times 10^7) / (2 times 5.52 times 10^(-14)) space "W/m"^2 med approx 1.9 times 10^2 space "W/m"^2 $
  で、19~mW/cm#super[2]です。$s = 1$、$delta = 0$では$R = Gamma slash 4 approx 1.6 times 10^7$~s#super[−1]です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$s << 1$で$R = (Gamma s slash 2)(1 + 4 delta^2 slash Gamma^2)^(-1)$を微分すると
  $ R'(delta) = -(Gamma s) / 2 times (8 delta slash Gamma^2) / (1 + 4 delta^2 slash Gamma^2)^2 = -(4 s delta) / (Gamma (1 + 4 delta^2 slash Gamma^2)^2) $
  で、$beta = 2 ℏ k^2 R'(delta)$がステップ4の式になります。$delta > 0$では$beta < 0$で、力が速度と同じ向きになり、原子はますます速くなります（温まります）。
  ]
]

#answer("s10.3", [10.3], aim: [加熱と摩擦のつり合いから到達温度を導き、その最小からドップラー限界を求め、ほかの原子で見積もり、冷えた気体ではドップラー幅が自然幅より小さくなることを確かめられること。], back: [#box[第9節]ステップ4のドップラー幅])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$dif chevron.l p^2 chevron.r slash upright(d) t = 0$から$chevron.l p^2 chevron.r = 2 m R (ℏ k)^2 slash beta$で、等分配則$chevron.l p^2 chevron.r = m k_"B" T$と合わせると$k_"B" T = 2 R (ℏ k)^2 slash beta$です。$s << 1$の$R = (Gamma s slash 2) slash (1 + 4 delta^2 slash Gamma^2)$とステップ4の$beta$を入れ、$delta < 0$で$-delta = abs(delta)$とし、$y = abs(delta) slash Gamma$とおくと
  $ k_"B" T = (ℏ Gamma) / 8 (1 / y + 4 y) $
  です。$y$で微分すると$-1 slash y^2 + 4$で、これが0になるのは$y = 1 slash 2$のときです。そのとき$k_"B" T = (ℏ Gamma slash 8)(2 + 2) = ℏ Gamma slash 2$です（相加平均と相乗平均の関係からも$1 slash y + 4 y >= 4$）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$Gamma = 2 pi times 6.07 times 10^6 space "s"^(-1) med approx 3.81 times 10^7$~s#super[−1]なので
  $ T_"D" = (1.055 times 10^(-34) times 3.81 times 10^7) / (2 times 1.381 times 10^(-23)) "K" med approx 1.5 times 10^(-4) "K" med = 150 "μK" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$k_"B" T slash (m c^2) = ℏ Gamma slash (2 m c^2)$で、
  $ (ℏ Gamma) / (2 m c^2) = (1.055 times 10^(-34) times 6.25 times 10^7) / (2 times 3.82 times 10^(-26) times (2.998 times 10^8)^2) approx 9.6 times 10^(-19) $
  です。
  $ (Delta nu)_"D" = 5.09 times 10^(14) "Hz" med times sqrt(8 ln 2 times 9.6 times 10^(-19)) approx 1.2 "MHz" $
  で、自然幅9.9~MHzの8分の1ほどです。ドップラー限界まで冷やすと、線の幅はほとんど自然幅で決まるようになります。
  ]
]
