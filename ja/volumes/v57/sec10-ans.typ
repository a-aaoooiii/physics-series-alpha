#import "/template/physics.typ": *

#ans-chapter([第10節　弱い相互作用])

#answer("s10.1", [10.1], aim: [点の相互作用の崩壊幅の式の単位を確かめ、寿命からフェルミ定数を求め、Wの伝搬関数が点の相互作用に近づくことを数で確かめられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　自然単位系では$Gamma=1 slash tau$の単位はGeVです。右辺では#box[$G_"F"^2$の単位がGeV#super[−4]]、#box[$m_mu^5$の単位がGeV#super[5]]なので、積の単位は#box[GeV#super[−4+5] = GeV]となり、左辺とそろいます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　寿命から$Gamma = ℏ slash tau = 6.582 times 10^(-25) slash (2.197 times 10^(-6))$~GeV $approx 2.996 times 10^(-19)$~GeVです。式を$G_"F"$について解くと
  $ G_"F" = sqrt((192 pi^3 Gamma) / m_mu^5) = sqrt((5953 times 2.996 times 10^(-19)) / (1.317 times 10^(-5))) space "GeV"^(-2) med approx 1.164 times 10^(-5) space "GeV"^(-2) $
  です（$192 pi^3 approx 5953$、$0.10566^5 approx 1.317 times 10^(-5)$）。ステップ1の$1.166 times 10^(-5)$~GeV#super[−2]と0.2%で合います（残りは、光を出す過程などの補正です）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　比は
  $ (1 slash (q^2 + M_"W"^2)) / (1 slash M_"W"^2) = 1 / (1 + q^2 slash M_"W"^2) approx 1 - q^2 / M_"W"^2 = 1 - 1 / 6464 $
  なので、ずれは約0.015%です。β崩壊やミュー粒子の崩壊（$q <= 0.1$~GeV）では、さらに100#sym.wj;分の1以下で、点の相互作用はとてもよい近似です。
  ]
]

#answer("s10.2", [10.2], aim: [ディラック表示で$gamma^5$を計算し、左巻きの成分のヘリシティの割合と π#super[+]の崩壊の$1 - v$を求め、破れる対称性を説明できること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$gamma^i = beta alpha_i$は、$beta = "diag"(I, -I)$が$alpha_i$の下のブロックの符号を変えるので
  $ gamma^i = mat(0, sigma_i; -sigma_i, 0) $
  です。ブロックごとにかけます。$sigma_1 sigma_2 = ii sigma_3$と$sigma_3^2 = I$から
  $ gamma^1 gamma^2 = mat(-sigma_1 sigma_2, 0; 0, -sigma_1 sigma_2) = mat(-ii sigma_3, 0; 0, -ii sigma_3), quad gamma^1 gamma^2 gamma^3 = mat(0, -ii I; ii I, 0) $
  です。左から$gamma^0 = "diag"(I, -I)$をかけると下のブロックの符号が変わり、$ii$をかけると
  $ gamma^5 = ii mat(0, -ii I; -ii I, 0) = mat(0, I; I, 0) $
  です。2#sym.wj;乗すると非対角の$I$どうしがかかり、$(gamma^5)^2 = I$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$E = 1.0 + 0.511 = 1.511$~MeV、$p = sqrt(1.511^2 - 0.511^2)$~MeV $approx 1.422$~MeVなので、$v = p slash E approx 0.941$です。定理から、ヘリシティ$-1 slash 2$は$(1 + 0.941) slash 2 approx 0.971$（97.1%）、#h(1.2pt)$+1 slash 2$は$(1 - 0.941) slash 2 approx 0.029$（2.9%）です。β崩壊の電子は、ほとんど左巻きです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$m_nu = 0$の2体の崩壊では、$E = (m_pi^2 + m_mu^2) slash (2 m_pi)$、$p = (m_pi^2 - m_mu^2) slash (2 m_pi)$なので
  $ v = (m_pi^2 - m_mu^2) / (m_pi^2 + m_mu^2) = (19479.8 - 11164.0) / (19479.8 + 11164.0) approx 0.271, quad 1 - v approx 0.729 $
  です。電子では$1 - v = 2 m_e^2 slash (m_pi^2 + m_e^2) = 2 times 0.2611 slash 19480 approx 2.7 times 10^(-5)$で、ミュー粒子の約$2.7 times 10^4$~分の1です。ミュー粒子はゆっくり出るので、左巻きの$mu^+$が十分つくられます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$hat(P)$では左巻きの反ニュートリノ、$hat(C)$では右巻きのニュートリノ、$hat(C) hat(P)$では左巻きのニュートリノになります（図10.3）。前の2~つは見つかっていないので、パリティと荷電共役は破れます。左巻きのニュートリノはあるので、CPはほぼ保たれます。
  ]
]

#answer("s10.3", [10.3], aim: [電弱の関係からWの質量を見積もり、弱混合角を結合定数から求め、中性カレントでしか起こらない反応を、頂点での電荷の変わり方から説明できること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$alpha = 1 slash 137.0$では
  $ M_"W" = sqrt((pi slash 137.0) / (sqrt(2) times 1.166 times 10^(-5))) "GeV" / sqrt(0.231) approx (37.29 "GeV") / 0.4806 approx 77.6 "GeV" $
  で、測った値より約3.5%小さくなります。$alpha$はエネルギーとともに変わり（#box[第9節]ステップ3）、Wの質量にかかわる過程の結合は、そのエネルギーでの値で決まるので、$1 slash 128$を使うべきです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$e^2 = 4 pi alpha = 4 pi slash 128 approx 0.0982$、$g^2 = 0.4225$なので
  $ sin^2 theta_"W" = e^2 / g^2 approx 0.0982 / 0.4225 approx 0.23 $
  です。ステップ8の0.231と合います。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　Wのやりとりでは、頂点ごとにレプトンの電荷が1~つ変わり、$nu_mu$は$mu^-$に、$e^-$は$nu_e$に変わるので、$nu_mu + e^- -> mu^- + nu_e$になります。電荷の変わらないZのやりとりなら、$nu_mu$も$e^-$もそのままはね返るので、この散乱が起こります（中性カレント）。1973~年のガルガメルで見つかったのも、ミュー粒子を出さない反応でした。
  ]
]
