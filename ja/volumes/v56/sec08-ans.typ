#import "/template/physics.typ": *

#ans-chapter([第8節　β崩壊とニュートリノ])

#answer("s8.1", [8.1], aim: [原子の質量から3~種類のβ崩壊の$Q$を求め、電子の質量の扱いに注意して、どの崩壊が起こりうるかを判定できること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　原子の質量の差は
  $ (14.003242 - 14.003074) "u" med = 0.000168 "u" $
  なので、$Q approx 0.000168 times 931.494 "MeV" med approx 0.156$~MeVです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　原子の質量の差は$0.001777$~u、つまり約1.655~MeVです。β#super[+]崩壊では電子2~個分を引いて、$Q approx 1.655 - 1.022 = 0.633$~MeV、電子捕獲では$Q approx 1.655$~MeVです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　β#super[−]崩壊は$(39.963998 - 39.962591) "u" med = 0.001407$~uで$Q approx 1.311$~MeV、電子捕獲は$0.001615$~uで$Q approx 1.504$~MeVです。β#super[+]崩壊は$1.504 - 1.022 = 0.482$~MeV $> 0$なので、エネルギーの上では起こりえます（実際に、ごくまれに起こります）。
  ]
]

#answer("s8.2", [8.2], aim: [2~つに分かれる崩壊ではエネルギーが決まり、角運動量が保存できないことを保存則で示し、反跳の小ささと、ニュートリノの質量が端点に与える影響の小ささを見積もれること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　静止していた中性子が2~つに分かれると、2~つの運動量は大きさが等しく向きが逆です。その大きさを$p$とすると、エネルギーの保存は
  $ sqrt((p c)^2 + (m_p c^2)^2) + sqrt((p c)^2 + (m_e c^2)^2) = m_n c^2 $
  の1~つの式です。左辺は$p$とともに増えるので、これを満たす$p$はただ1~つで、電子の運動エネルギーも1~つの値に決まります。

  また、陽子と電子のスピン$1 slash 2$どうしを合わせると0か1で、軌道角運動量$l$は整数なので、全体の角運動量は整数です。

  はじめの中性子の$1 slash 2$にはならないので、角運動量も保存できません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　陽子はとても重いので、電子の運動エネルギーはほぼ$Q$です。電子の運動量は
  $ p c = sqrt(0.782 times (0.782 + 1.022)) "MeV" med approx 1.19 "MeV" $
  で、陽子の運動エネルギーは
  $ (p c)^2 / (2 m_p c^2) = (1.19 "MeV")^2 / (2 times 938.27 "MeV") approx 0.75 "keV" $
  で、$Q$の約1000#sym.wj;分の1です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$Q - m_nu c^2 = 18.6 "keV" - 0.001 "keV" med = 18.599$~keVです。端点がわずか1~eVずれるだけなので、端点の近くを、きわめて精密に測る必要があります。
  ]
]

#answer("s8.3", [8.3], aim: [状態の数から分布の形を導いて、電子のエネルギーの変数を運動量から運動エネルギーに移し、相対論的な極限で崩壊定数が$Q^5$に比例することと、エネルギーの平均の分け方を確かめられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　電子の運動量を$p$に決めると、エネルギーの保存から$p_nu = (Q - T) slash c$です。ニュートリノの状態の数$V 4 pi p_nu^2 dif p_nu slash (2 pi ℏ)^3$を、全体のエネルギー$E_f$あたりに直すと、$dif p_nu slash upright(d) E_f = 1 slash c$から$V 4 pi (Q - T)^2 slash ((2 pi ℏ)^3 c^3)$で、$(Q - T)^2$に比例します。これに電子の状態の数をかけて$dif lambda prop p^2 (Q - T)^2 dif p$です。

  次に、$(p c)^2 = T^2 + 2 T m_e c^2$を$T$で微分すると$2 p c^2 dif p = (2 T + 2 m_e c^2) dif T$なので、$p dif p = (T + m_e c^2) dif T slash c^2 = E dif T slash c^2$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$T = Q x$とおくと
  $ integral_0^Q T^2 (Q - T)^2 dif T = Q^5 integral_0^1 (x^2 - 2 x^3 + x^4) dif x = Q^5 (1 / 3 - 1 / 2 + 1 / 5) = Q^5 / 30 $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　同じように
  $ integral_0^Q T^3 (Q - T)^2 dif T = Q^6 (1 / 4 - 2 / 5 + 1 / 6) = Q^6 / 60 $
  なので、平均は$(Q^6 slash 60) slash (Q^5 slash 30) = Q slash 2$です。ニュートリノは、平均で残りの$Q slash 2$を持ち去ります。
  ]
]
