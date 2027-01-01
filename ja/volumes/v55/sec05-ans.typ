#import "/template/physics.typ": *

#ans-chapter([第5節　分子のスペクトル])

#answer("s5.1", [5.1], aim: [回転の線の位置から慣性モーメントと結合の長さを求め、温度で分子のいちばん多い準位がどう変わるかを見積もれること。], back: [#box[第36巻第1節]のボルツマン因子])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　線は$2 B (J + 1)$なので、$J = 2$から$1$は$4 B$、$J = 3$から$2$は$6 B$です。$J = 1$から$0$の$2 B$が115.27~GHzなので、$2 times 115.27 approx 230.5$~GHz、$3 times 115.27 approx 345.8$~GHzです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$B = h c tilde(B) = ℏ^2 slash (2 I)$から$I = ℏ slash (4 pi c tilde(B))$です。$tilde(B) = 1059$~m#super[−1]なので
  $ I = (1.055 times 10^(-34)) / (4 pi times 2.998 times 10^8 times 1059) space "kg·m"^2 med approx 2.64 times 10^(-47) space "kg·m"^2 $
  です。換算質量は$0.980 times 1.66 times 10^(-27)$~kg#h(3pt)$approx 1.63 times 10^(-27)$~kgなので
  $ R_0 = sqrt(I / mu) approx 1.27 times 10^(-10) "m" $
  で、0.127~nmです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$(2 J + 1) ee^(-B J (J + 1) slash (k_"B" T))$を$J$で微分して0とおくと、$(2 J + 1)^2 = 2 k_"B" T slash B$、つまり$J = sqrt(k_"B" T slash (2 B)) - 1 slash 2$です。$B approx 2.38 times 10^(-4)$~eVなので、300~K（$k_"B" T approx 0.0259$~eV）では$sqrt(54.2) - 0.5 approx 6.9$で$J = 7$、30~Kでは$sqrt(5.42) - 0.5 approx 1.8$で$J = 2$です（整数の$J$で値をくらべても同じです）。冷たい分子雲では、低い$J$の線が強く出ます。
  ]
]

#set text(size:11pt)
#set par(leading:1.26em)
#answer("s5.2", [5.2], aim: [振動の吸収の選択則を説明し、同位体で換算質量が変わると振動数がどう変わるかを予想し、ふつうの温度での振動の準位の占め方と、振動回転スペクトルの強い線の位置を求められること。], back: [#box[第36巻第1節]のボルツマン因子と確認問題5.1の回転準位の分布])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$d(R_0)$の項は定数なので、ちがう振動の状態のあいだでは0です。$d'(R_0)(R - R_0)$の項は、$(R - R_0) |0 chevron.r = (ell slash sqrt(2)) |1 chevron.r$なので、移れるのは$v = 1$だけです。N#sub[2]は左右が同じで$d = 0$のまま（$d'(R_0) = 0$）なので、赤外線を吸いません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$omega = sqrt(k slash mu)$で$k$は同じなので、波数は$sqrt(mu)$に反比例します。
  $ tilde(nu)_"D" = 2886 times sqrt(0.980 / 1.904) space "cm"^(-1) med approx 2070 space "cm"^(-1) $
  です（測った値は2091~cm#super[−1]で、近い値です）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$ℏ omega = h c tilde(nu) approx 0.358$~eV、$k_"B" T approx 0.0259$~eVなので、$ee^(-0.358 slash 0.0259) approx ee^(-13.8) approx 1 times 10^(-6)$~倍です。ほとんどすべての分子が$v = 0$にあります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$(2 J + 1) ee^(-0.0508 J (J + 1))$は、$J = 2, 3, 4$で$3.69$、$3.80$、$3.26$なので、$J = 3$で最大です。いちばん高い線は、下の準位が$J = 3$のR枝の線（$2886 + 21.2 times 4 approx 2971$~cm#super[−1]）とP枝の線（$2886 - 21.2 times 3 approx 2822$~cm#super[−1]）です。
  ]
]

#set text(size:10.5pt)
#set par(leading:1.05em)
#answer("s5.3", [5.3], aim: [ベクトルの表現の指標を求めて既約表現に分け、ばねの模型の振動数の比と、アンモニアの振動の分類と赤外線を吸う振動を求められること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$e$では単位行列でトレースは2、$120 degree$の回転では$2 cos 120 degree = -1$、折り返しでは固有値が$1$と$-1$なのでトレースは0です。指標$(2, -1, 0)$に含まれる数は
  $ m_1 = (2 - 2 + 0) / 6 = 0, quad m_2 = (2 - 2 + 0) / 6 = 0, quad m_3 = (2 times 2 + 2 times (-1) times (-1) + 0) / 6 = 1 $
  で、$Gamma_3$そのものです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$sqrt(3 k slash (2 m)) slash sqrt(3 k slash m) = 1 slash sqrt(2) approx 0.71$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　平行移動$Gamma_1 + Gamma_3$の指標は$(1 + 2, 1 - 1, 1 + 0) = (3, 0, 1)$、回転$Gamma_2 + Gamma_3$は$(3, 0, -1)$です。振動の指標は
  $ (12, 0, 2) - (3, 0, 1) - (3, 0, -1) = (6, 0, 2) $
  で
  $ m_1 = (6 + 0 + 3 times 2) / 6 = 2, quad m_2 = (6 + 0 - 3 times 2) / 6 = 0, quad m_3 = (6 times 2 + 0 + 0) / 6 = 2 $
  なので、振動は$2 Gamma_1 + 2 Gamma_3$（$2 + 2 times 2 = 6 = 3 times 4 - 6$~個）です。$(x, y, z)$は$Gamma_1 + Gamma_3$なので、$Gamma_1$も$Gamma_3$も赤外線を吸えます。6~つの振動すべてが赤外線を吸い、振動数は4~種類です。
  ]
]
