#import "/template/physics.typ": *

#ans-chapter([第4節　縮退フェルミ気体])

#answer("s4.1", [4.1], aim: [温度0の分布から$epsilon_"F"$を導き、運動量の平均と、$epsilon_"F"$のまわりの状態の割合を計算できること。], back: [#box[第3節]ステップ2・3の状態数と状態密度])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$g_s = 2$では$N = V k_"F"^3 slash (3 pi^2)$なので、$n = N slash V$として$k_"F" = (3 pi^2 n)^(1 slash 3)$です。これを$epsilon_"F" = ℏ^2 k_"F"^2 slash (2 m)$に入れると
  $ epsilon_"F" = ℏ^2 / (2 m) (3 pi^2 n)^(2 slash 3) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$p_"F" = ℏ k_"F"$として、重み$p^2$で平均すると
  $ chevron.l p chevron.r = (integral_0^(p_"F") p dot p^2 dif p) / (integral_0^(p_"F") p^2 dif p) = (p_"F"^4 slash 4) / (p_"F"^3 slash 3) = 3 / 4 ℏ k_"F" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$N(epsilon) = (epsilon slash epsilon_"F")^(3 slash 2) N$を微分すると、$g(epsilon_"F") = (3 slash 2) N slash epsilon_"F"$です。幅$k_"B" T$に入る電子の割合は
  $ (g(epsilon_"F") k_"B" T) / N = 3 / 2 (k_"B" T) / epsilon_"F" approx 1.5 times 0.025 / 7.0 approx 0.005 $
  で、約0.5%です。
  ]
]

#answer("s4.2", [4.2], aim: [$epsilon_"F"$、$T_"F"$、$v_"F"$を数値で求め、金属の電子のエネルギーが熱のエネルギーよりずっと大きいことを確かめられること。], back: [#study-ref("read-4")[解説例「金属の電子のフェルミエネルギー」]])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$k_"F" = (3 pi^2 times 2.65 times 10^28)^(1 slash 3) space "m"^(-1) approx 9.22 times 10^9 space "m"^(-1)$なので
  $ epsilon_"F" = ((1.055 times 10^(-34) times 9.22 times 10^9)^2) / (2 times 9.11 times 10^(-31)) "J" approx 5.19 times 10^(-19) "J" approx 3.2 "eV" $
  です。$T_"F" = epsilon_"F" slash k_"B" approx 3.8 times 10^4$~K、$v_"F" = ℏ k_"F" slash m approx 1.07 times 10^6$~#box[m/s]です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　1~cm³の物質の量は$2.70 slash 27.0 = 0.100$~molです。アルミニウムの原子1つから電子が3つ出るので、電子の数は
  $ 3 times 0.100 times 6.02 times 10^23 approx 1.81 times 10^23 $
  です。この数を体積$1 space "cm"^3=10^(-6) space "m"^3$で割って、自由な電子の数密度を求めます。
  $ n = 3 times 0.100 times 6.02 times 10^23 space "cm"^(-3) approx 1.81 times 10^29 space "m"^(-3) $
  です。$k_"F" approx 1.75 times 10^10 space "m"^(-1)$なので、$epsilon_"F" approx 1.87 times 10^(-18)$~J、つまり約11.7~eVです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　温度0の1~粒子あたりの平均と、室温の古典的な値は
  $ 3 / 5 times 3.24 "eV" approx 1.9 "eV", quad 3 / 2 k_"B" T approx 1.5 times 0.025 "eV" approx 0.038 "eV" $
  で、温度0の電子のほうが約50~倍大きいです。
  ]
]

#answer("s4.3", [4.3], aim: [$g_s$と質量の異なるフェルミ粒子の系で$epsilon_"F"$と$T_"F"$を見積もり、縮退しているかを温度とくらべて判断できること。], back: [#box[第4節]ステップ2のスピンの数とフェルミ波数])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$k_"F" = (6 pi^2 n slash 4)^(1 slash 3) = (1.5 pi^2 times 0.16)^(1 slash 3) space "fm"^(-1) approx 1.33 space "fm"^(-1)$です。
  $ epsilon_"F" = ((ℏ c k_"F")^2) / (2 m c^2) = ((197 times 1.33)^2) / (2 times 939) "MeV" approx 37 "MeV" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　数密度と原子の質量は
  $ n = 0.082 / 3.016 times 6.02 times 10^23 space "cm"^(-3) approx 1.64 times 10^28 space "m"^(-3) $
  $ m = (3.016 times 10^(-3) "kg") / (6.02 times 10^23) approx 5.01 times 10^(-27) "kg" $
  です。$k_"F" = (3 pi^2 n)^(1 slash 3) approx 7.86 times 10^9 space "m"^(-1)$なので
  $ T_"F" = (ℏ^2 k_"F"^2) / (2 m k_"B") approx (6.9 times 10^(-23) "J") / (1.38 times 10^(-23) "J/K") approx 5.0 "K" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　1~Kでは$T slash T_"F" approx 0.2$で、幅$k_"B" T$に入る粒子の割合$(3 slash 2) T slash T_"F"$（確認問題4.1(3)）が0.3にもなり、分布は段の形からかなりなまっています。すでに量子統計が必要な温度ですが、温度0の段で近似するには十分に低いとは言えません。0.1~Kまで下げると、この割合は約0.03になります。
  ]
]
