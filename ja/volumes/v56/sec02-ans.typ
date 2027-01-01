#import "/template/physics.typ": *

#ans-chapter([第2節　結合エネルギー])

#answer("s2.1", [2.1], aim: [原子の質量から結合エネルギーを計算でき、核子1~個を取り去るエネルギーとくらべて、ヘリウム4が特に強く結びついていることを確かめられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　#super[2]Hの質量の不足は
  $ 1.007825 "u" + 1.008665 "u" - 2.014102 "u" med = 0.002388 "u" $
  で、$B = 0.002388 times 931.494 "MeV" med approx 2.224$~MeV、$B slash A approx 1.112$~MeVです。#super[4]Heはステップ2のとおり、$B approx 28.30$~MeV、$B slash A approx 7.07$~MeVです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　#super[56]Feでは
  $ 26 times 1.007825 "u" + 30 times 1.008665 "u" - 55.934936 "u" med = 0.528464 "u" $
  で、$B approx 492.3$~MeV、$B slash A approx 8.79$~MeVです。#super[238]Uでは
  $ 92 times 1.007825 "u" + 146 times 1.008665 "u" - 238.050788 "u" med = 1.934202 "u" $
  で、$B approx 1801.7$~MeV、$B slash A approx 7.57$~MeVです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　必要なエネルギーは
  $ [M(""^3"He") + m_n - M(""^4"He")] c^2 = 0.022091 "u" med times c^2 approx 20.58 "MeV" $
  です。$B slash A = 7.07$~MeVの約3~倍で、#super[4]Heの核子は平均よりはるかに強く結びついています。

  図2.1で #super[4]Heが近くの原子核よりずっと上にあるのと同じことです。
  ]
]

#set text(size:11.3pt)
#set par(leading:1.27em)
#answer("s2.2", [2.2], aim: [クーロンの項・陽子と中性子を入れかえた組・フェルミ気体から、質量公式の係数や原子核の半径を見積もり、項の大きさの感覚をつかめること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$208^(1 slash 3) = 5.925$なので、$0.711 times 82 times 81 slash 5.925 "MeV" med approx 797$~MeVです。結合エネルギー1636~MeVの約半分にもなり、クーロン力がなければ、鉛はずっと強く結びつくことがわかります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　2~つの原子核で、核力による部分と、表面・非対称の項は同じです。クーロンの項の差は
  $ Delta E_C = 3 / 5 times (1.440 "MeV·fm") / R times (8 times 7 - 7 times 6) = (12.10 "MeV·fm") / R $
  です。これが$115.49 - 111.96 = 3.53$~MeVに等しいので、$R = 12.10 slash 3.53 "fm" med approx 3.4$~fmです。図1.2の #super[16]Oの3.48~fmとよく合います。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$k_"F" = (3 pi^2 times 0.069)^(1 slash 3) space "fm"^(-1) med approx 1.269$~fm#super[−1]です。$epsilon_"F" = ℏ^2 k_"F"^2 slash (2 m) = (ℏ c k_"F")^2 slash (2 m c^2)$なので
  $ epsilon_"F" = (197.3 times 1.269)^2 / (2 times 939) "MeV" med approx 33.4 "MeV" $
  で、$epsilon_"F" slash 3 approx 11$~MeVです。$a_A = 23.7$~MeVの約半分です。
  ]
]

#set text(size:10.5pt)
#set par(leading:1.05em)
#answer("s2.3", [2.3], aim: [質量公式の5~つの項を数で計算し、最も安定な原子番号とそれが$A slash 2$より小さい理由や、核子1~個あたりの結合エネルギーが最大になる質量数を求められること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$208^(1 slash 3) = 5.925$、$208^(2 slash 3) = 35.11$なので、5~つの項は
  $ a_V A = 3276.0, quad a_S A^(2 slash 3) = 624.9, quad a_C (82 times 81) / 5.925 = 797.0 $
  $ a_A 44^2 / 208 = 220.6, quad delta = 11.2 / sqrt(208) = 0.8 $
  （単位はMeV）なので
  $ B = 3276.0 - 624.9 - 797.0 - 220.6 + 0.8 = 1634.3 "MeV" $
  です。1636.4~MeVとの差は0.13%です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$120^(2 slash 3) = 24.33$なので$Z_0 = 60 slash (1 + 0.0075 times 24.33) approx 50.7$、$140^(2 slash 3) = 26.96$なので$Z_0 = 70 slash (1 + 0.0075 times 26.96) approx 58.2$です。どちらも、実際に安定な原子核の$Z$と合います。$Z$を$A slash 2$から減らして中性子にかえると、非対称の項は$(A - 2 Z)^2$なので初めは少ししか増えませんが、クーロンの項は$Z^2$に比例して減ります。そのつり合いで$Z_0 < A slash 2$になり、$A$が大きいほどクーロンの項の影響が強まるので、重い原子核ほど中性子の割合が大きくなります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$A$で微分して0とおくと
  $ a_S / 3 A^(-4 slash 3) - a_C / 6 A^(-1 slash 3) = 0, quad A = (2 a_S) / a_C = (2 times 17.8) / 0.711 approx 50 $
  です。$Z$を$Z_0$にして非対称の項も入れると、最大は$A approx 60$に移り、鉄やニッケルの付近の実際の最大と合います。
  ]
]
