#import "/template/physics.typ": *

#ans-chapter([第7節　α崩壊])

#answer("s7.1", [7.1], aim: [原子の質量から$Q$を求め、運動量の保存でα粒子と娘の原子核への分け方を決め、α崩壊が起こるわけを結合エネルギーで確かめられること。], back: [#box[第2節]ステップ1の原子の質量と結合エネルギー])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　質量の差は$(226.025410 - 222.017578 - 4.002603) "u" med = 0.005229$~uなので
  $ Q approx 0.005229 times 931.494 "MeV" med approx 4.871 "MeV" $
  です。α粒子の運動エネルギーは$Q times 222 slash 226 approx 4.785$~MeVです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　2~つの運動量の大きさは等しいので、運動エネルギーは質量に反比例します。娘の原子核は$Q times 4 slash 226 approx 0.086$~MeV、つまり約86~keVです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　結合エネルギーの差は、陽子2~個と中性子2~個の分だけを残して
  $ [2 M(""^1"H") + 2 m_n - M(""^238"U") + M(""^234"Th")] c^2 = 0.025793 "u" med times c^2 approx 24.0 "MeV" $
  です（$4.032980 - 238.050788 + 234.043601 = 0.025793$）。
  ]
]

#answer("s7.2", [7.2], aim: [WKB近似の積分を置換で計算し、障壁が厚いときの近似から、透過率の指数が$Z' slash sqrt(Q)$の1#sym.wj;次式になることを導けること。], back: [#box[第1巻第6節]の置換積分と#box[第2巻第4節]のテイラー展開])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$r = b cos^2 theta$とおくと
  $ dif r = -2 b cos theta sin theta dif theta, quad sqrt(b / r - 1) = tan theta $
  です。$r = R$は$theta_0 = arccos sqrt(R slash b)$、$r = b$は$theta = 0$なので
  $ integral_R^b sqrt(b / r - 1) dif r = 2 b integral_0^(theta_0) sin^2 theta dif theta = b (theta_0 - sin theta_0 cos theta_0) $
  です。$cos theta_0 = sqrt(R slash b)$、$sin theta_0 = sqrt(1 - R slash b)$を入れると、問題の式になります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$x = R slash b$とすると、$arccos sqrt(x) = pi slash 2 - arcsin sqrt(x) approx pi slash 2 - sqrt(x)$、#h(1.2pt)$sqrt(x (1 - x)) approx sqrt(x)$なので、かっこの中は$pi slash 2 - 2 sqrt(x)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　（2）から$G approx (pi slash 2) sqrt(2 m Q) b slash ℏ - 2 sqrt(2 m Q R b) slash ℏ$です。1~つめに$b = 2 Z' e^2 slash (4 pi epsilon_0 Q)$を入れると
  $ pi / 2 sqrt(2 m Q) / ℏ (2 Z' e^2) / (4 pi epsilon_0 Q) = pi Z' e^2 / (4 pi epsilon_0 ℏ c) sqrt((2 m c^2) / Q) $
  です（#h(1.2pt)$sqrt(2 m Q) slash (ℏ Q) = sqrt(2 m c^2) slash (ℏ c sqrt(Q))$を使いました）。2~つめは$Q b = 2 Z' e^2 slash (4 pi epsilon_0)$から$2 sqrt(2 m R dot 2 Z' e^2 slash (4 pi epsilon_0)) slash ℏ$となり、$Q$によりません。
  ]
]

#answer("s7.3", [7.3], aim: [障壁の大きさと透過率の指数を数で求め、半減期をけたで見積もって実際の値とくらべ、$Q$のちがいが何十けたものちがいを生むわけを説明できること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$2 times 82 times 1.440 "MeV·fm" med = 236.2 "MeV·fm"$なので
  $ V(R) = 236.2 / 9.0 "MeV" med approx 26.2 "MeV", quad b = 236.2 / 8.95 "fm" med approx 26.4 "fm" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$sqrt(2 m Q) slash ℏ = sqrt(2 times 3657 times 8.95) slash 197.3 space "fm"^(-1) med approx 1.297$~fm#super[−1]です。$R slash b approx 0.341$なので、$arccos sqrt(0.341) approx 0.947$、#h(1.2pt)$sqrt(0.341 times 0.659) approx 0.474$で、かっこの中は約0.473です。$G approx 1.297 times 26.4 times 0.473 approx 16.2$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$ee^(-2 G) approx ee^(-32.4) approx 8.5 times 10^(-15)$なので、$lambda approx 8.5 times 10^6$~s#super[−1]、$T_(1 slash 2) = (ln 2) slash lambda approx 8 times 10^(-8)$~sです。実際の$3.0 times 10^(-7)$~sと、けたまでほぼ合います。ウラン238の$1.1 times 10^(17)$~sより約$10^(24)$~倍、24~けた短くなります。$f$は同じ$10^(21)$~s#super[−1]としたので、ちがいはすべて透過率から来ます。$2 G$は88.0から32.4に減り、$ee^(88.0 - 32.4) = ee^(55.6) approx 1.4 times 10^(24)$です。$Q$が約2~倍で$Z' slash sqrt(Q)$が43.6から27.4に下がり、障壁が低く薄くなるためです。
  ]
]
