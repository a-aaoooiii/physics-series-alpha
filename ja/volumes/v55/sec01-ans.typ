#import "/template/physics.typ": *

#ans-chapter([第1節　微細構造])

#answer("s1.1", [1.1], aim: [微細構造定数でボーア半径と電子の速さと補正の大きさを書き直し、原子核の電荷が大きいと微細構造が急に大きくなることを確かめられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$a_0 = 4 pi epsilon_0 ℏ^2 slash (m_e e^2)$の分子と分母に$c$をかけて
  $ a_0 = ℏ / (m_e c) times (4 pi epsilon_0 ℏ c) / e^2 = ℏ / (alpha m_e c) $
  です。$ℏ slash (m_e c) = ℏ c slash (m_e c^2)$なので
  $ a_0 = (ℏ c) / (alpha m_e c^2) approx (197.3 "eV·nm" med times 137) / (5.11 times 10^5 "eV") approx 0.0529 "nm" $
  です。速さは$ℏ slash (m_e a_0) = alpha c approx c slash 137$ほどで、ステップ1の値と同じです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　1sは$n = 1$、$l = 0$なので、ステップ6の式から
  $ E_"rel" = -(E_1^2) / (2 m_e c^2) (4 / (1 slash 2) - 3) = -(5 E_1^2) / (2 m_e c^2) $
  です。$E_1 = -alpha^2 m_e c^2 slash 2$を入れると$E_"rel" = -(5 slash 8) alpha^4 m_e c^2$で
  $ E_"rel" approx -5 / 8 times (1 slash 137)^4 times 5.11 times 10^5 "eV" med approx -9.1 times 10^(-4) "eV" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　導き方は、$k$をそのまま文字で使っているので、$k$を$2 k$にかえるだけです。$E_n = -m_e k^2 slash (2 ℏ^2 n^2)$は4~倍になり、補正は$E_n^2 slash (m_e c^2)$に比例するので16~倍です。$"He"^+$の2p#sub[3/2]と2p#sub[1/2]の間隔は、水素の$4.53 times 10^(-5)$~eVの16~倍の$7.25 times 10^(-4)$~eVで、振動数は約175~GHzです。
  ]
]

#answer("s1.2", [1.2], aim: [期待値の公式を具体的な波動関数で確かめ、$j = l - 1 slash 2$でも準位が$j$だけで決まることと、$n = 3$の準位の並びを確かめられること。], back: [#box[第1巻第6節]の部分積分と入口テスト1の動径積分])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$r = a_0 rho$とおくと
  $ R_(2 1)^2 r^2 dif r = (rho^4 ee^(-rho)) / 24 dif rho $
  です（#h(1.2pt)$integral_0^infinity rho^4 ee^(-rho) dif rho = 4! = 24$なので、規格化されています）。#h(1.2pt)$integral_0^infinity rho^m ee^(-rho) dif rho = m!$を使うと
  $ chevron.l 1 / r chevron.r = 1 / (24 a_0) integral_0^infinity rho^3 ee^(-rho) dif rho = (3!) / (24 a_0) = 1 / (4 a_0), quad chevron.l 1 / r^2 chevron.r = 1 / (24 a_0^2) integral_0^infinity rho^2 ee^(-rho) dif rho = (2!) / (24 a_0^2) = 1 / (12 a_0^2) $
  です。公式では$1 slash (n^2 a_0) = 1 slash (4 a_0)$、$1 slash (n^3 (l + 1 slash 2) a_0^2) = 1 slash (8 times 3 slash 2 times a_0^2) = 1 slash (12 a_0^2)$で、一致します。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$j = l - 1 slash 2$では$E_"SO" = -n E_n^2 slash (m_e c^2 l (l + 1 slash 2))$なので
  $ E_"rel" + E_"SO" = -(E_n^2) / (2 m_e c^2) ((4 n) / (l + 1 slash 2) + (2 n) / (l (l + 1 slash 2)) - 3) $
  です。$4 n l + 2 n = 4 n (l + 1 slash 2)$なので、はじめの2~つの項の和は$4 n slash l$です。$l = j + 1 slash 2$なので
  $ E_"rel" + E_"SO" = -(E_n^2) / (2 m_e c^2) ((4 n) / (j + 1 slash 2) - 3) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$E_3 = -13.6 slash 9$~eV#h(3pt)$approx -1.511$~eVで、$E_3 alpha^2 slash 9 approx -8.94 times 10^(-6)$~eVです。これに$3 slash (j + 1 slash 2) - 3 slash 4$をかけて
  $ j = 1 / 2 : -20.1 "μeV", quad j = 3 / 2 : -6.7 "μeV", quad j = 5 / 2 : -2.2 "μeV" $
  です。3s#sub[1/2]と3p#sub[1/2]が$-20.1$~μeV、3p#sub[3/2]と3d#sub[3/2]が$-6.7$~μeV、3d#sub[5/2]が$-2.2$~μeVです。
  ]
]

#answer("s1.3", [1.3], aim: [選択則で許される遷移を数え、微細構造の分かれ方が光のエネルギーの$alpha^2$ほどであることを確かめられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$Delta l = plus.minus 1$と$Delta j = 0, plus.minus 1$を満たすのは、3s#sub[1/2]→2p#sub[1/2]、3s#sub[1/2]→2p#sub[3/2]、3p#sub[1/2]→2s#sub[1/2]、3p#sub[3/2]→2s#sub[1/2]、3d#sub[3/2]→2p#sub[1/2]、3d#sub[3/2]→2p#sub[3/2]、3d#sub[5/2]→2p#sub[3/2]の7~つです（3d#sub[5/2]→2p#sub[1/2]は$Delta j = -2$なので許されません）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$n = 2$のずれは、$j = 1 slash 2$が$-56.6$~μeV、$j = 3 slash 2$が$-11.3$~μeVです。光のエネルギーの、ボーアの値からのずれ（上の準位のずれから、下の準位のずれを引いたもの）は
  $ +36.5, quad +49.9, quad -8.8, quad +4.6, quad +9.1 quad ("μeV") $
  の5~通りです（3s#sub[1/2]→2p#sub[1/2]と3p#sub[1/2]→2s#sub[1/2]は$+36.5$、3p#sub[3/2]→2s#sub[1/2]と3d#sub[3/2]→2p#sub[1/2]は$+49.9$で、同じです）。

  いちばん高いものと低いものの差は$49.9 - (-8.8) = 58.7$~μeVで、振動数では
  $ (58.7 times 10^(-6) times 1.602 times 10^(-19)) / (6.626 times 10^(-34)) "Hz" med approx 1.42 times 10^10 "Hz" $
  で、約14~GHzです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$58.7 times 10^(-6) slash 1.89 approx 3.1 times 10^(-5)$~倍で、$alpha^2 approx 5.3 times 10^(-5)$と同じ程度です。
  ]
]
