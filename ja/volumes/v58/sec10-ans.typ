#import "/template/physics.typ": *

#ans-chapter([第10節　宇宙背景放射])

#answer("s10.1", [10.1], aim: [黒体放射の形が保たれて温度が$1 slash a$に比例することを示し、昔の温度と山の波長、温度の向きのちがいから私たちの速さを見積もれること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　温度と山の波長は
  $ T = T_0 (1 + z) = 2.725 "K" med times 1101 approx 3000 "K", quad lambda_"max" = (2.898 times 10^(-3) "m·K") / (3000 "K") approx 9.7 times 10^(-7) "m" $
  で、山は約970~nmの近赤外線です。今の宇宙では、同じ光の山の波長は約1.06~mmで、#box[$1 + z = 1101$~倍]にのびています（波長あたりで見た山です。図10.1の振動数あたりの山160~GHzの$c slash f approx 1.9$~mmとは、山の数え方がちがいます）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　共動座標の領域の体積は$V prop a^3$、光子の角振動数は$omega prop 1 slash a$なので、プランク分布の$dif N$のうち$V omega^2 dif omega$は$a^3 times a^(-2) times a^(-1)$で変わりません。どの光子についても$dif N$が変わらないためには、$ℏ omega slash (k_"B" T)$が一定、つまり$T prop omega prop 1 slash a$でなければなりません。このとき分布は、温度$T$のプランク分布の形のままです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$v = c thin Delta T slash T_0 = 2.998 times 10^5 "km/s" med times 3.36 times 10^(-3) slash 2.725 approx 370$~#box[km/s]です。太陽系が銀河系の中を回る速さや、銀河系そのものの動きを合わせた速さです。
  ]
]

#set text(size:11.4pt)
#set par(leading:1.35em)
#answer("s10.2", [10.2], aim: [光子のエネルギー密度と数の密度を臨界密度やふつうの物質と比べ、光子の平均のエネルギーが13.6~eVよりずっと小さいことを確かめられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　臨界密度に$c^2$をかけると
  $ rho_"c" c^2 = 8.6 times 10^(-27) times (2.998 times 10^8)^2 space "J/m"^3 med approx 7.7 times 10^(-10) space "J/m"^3 $
  なので、$4.2 times 10^(-14) slash (7.7 times 10^(-10)) approx 5.4 times 10^(-5)$~倍です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　ふつうの物質の密度を陽子の質量で割ると
  $ n_"b" = (0.049 times 8.6 times 10^(-27)) / (1.673 times 10^(-27)) space "m"^(-3) med approx 0.25 space "m"^(-3) $
  で、#study-ref("read-10")[解説例「今の宇宙の光子」]の$n_gamma$から$eta = 0.25 slash (4.1 times 10^8) approx 6.1 times 10^(-10)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$u$を$n_gamma$で割ると、$(k_"B" T)^3 slash (ℏ c)^3$が消えて
  $ u / n_gamma = (pi^2 slash 15) / (2 zeta(3) slash pi^2) k_"B" T = pi^4 / (30 zeta(3)) k_"B" T approx 97.4 / 36.1 k_"B" T approx 2.7 k_"B" T $
  です。#box[$T = 3000$~K]では#box[$2.7 times 8.617 times 10^(-5) times 3000$~eV] #box[$approx 0.70$~eV]で、13.6~eVの約20#sym.wj;分の1です。平均がここまで小さくなって、ようやく水素は中性になりました。

  「式を読む」で見たように、光子の総数が多く、エネルギーの高い光子だけでも電離が続いたからです。
  ]
]

#set text(size:10.5pt)
#set par(leading:1.05em)
#answer("s10.3", [10.3], aim: [化学ポテンシャルのつり合いからサハの式を導き、再結合の温度を数値で確かめ、それが電離のエネルギーよりずっと低い理由を説明できること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　ステップ5の式を解くと、陽子と電子では$ee^(mu_i slash (k_"B" T)) = (n_i slash g_i) (2 pi ℏ^2 slash (m_i k_"B" T))^(3 slash 2)$で、水素原子では、これをさらに$ee^(B slash (k_"B" T))$で割ったものです。$ee^(mu_p slash (k_"B" T)) ee^(mu_e slash (k_"B" T)) = ee^(mu_"H" slash (k_"B" T))$に入れて整理すると
  $ (n_p n_e) / n_"H" = (g_p g_e) / g_"H" ((m_p m_e) / m_"H" (k_"B" T) / (2 pi ℏ^2))^(3 slash 2) ee^(-B slash (k_"B" T)) $
  です。$g_p g_e slash g_"H" = 1$、$m_p slash m_"H" approx 1$なので、サハの式になります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　#box[$k_"B" T = 8.617 times 10^(-5) times 3760$~eV] #box[$= 0.324$~eV]です。
  $ pi^2 / (2 times 1.202 times 6.1 times 10^(-10)) approx 6.7 times 10^9, quad ((511 times 10^3) / (2 pi times 0.324))^(3 slash 2) approx 1.3 times 10^8 $
  $ ee^(-13.6 slash 0.324) approx 6 times 10^(-19) $
  で、右辺はこれらの積の約0.5です。$x^2 slash (1 - x) = 0.5$の解は$x = 0.5$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$3760 slash (1.6 times 10^5) approx 1 slash 43$で、約40#sym.wj;分の1です。光子が陽子の16#sym.wj;億倍もあり、また、ばらばらの陽子と電子のほうが、運動の状態の数（右辺の$(m_e k_"B" T slash (2 pi ℏ^2))^(3 slash 2)$の因子）が多いので、$ee^(-B slash (k_"B" T))$がとても小さくなるまで、電離した状態が勝ち続けるからです。
  ]
]
