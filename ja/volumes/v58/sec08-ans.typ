#import "/template/physics.typ": *

#ans-chapter([第8節　ブラックホールと降着])

#answer("s8.1", [8.1], aim: [白色矮星と中性子星の表面に落ちるエネルギーを比べ、落ち込む深さ$G M slash (R c^2)$が光に変わる割合を決めることを確かめ、円盤で出るエネルギーの式を円運動から導けること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　1~kgあたりに出るエネルギーは
  $ (G M) / R = (6.674 times 10^(-11) times 1.989 times 10^(30)) / (5.9 times 10^6) "J/kg" med approx 2.2 times 10^13 "J/kg" $
  で、$c^2 = 8.99 times 10^16$~#box[J/kg]の約0.025%です。水素の核融合の0.7%の約30#sym.wj;分の1です。白色矮星は大きいので、落ち込む深さ$G M slash (R c^2)$が小さく、降着は核融合より効率がよくありません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　1~kgあたりに出るエネルギーは
  $ (G M) / R = (1.858 times 10^(20)) / (1.1 times 10^4) "J/kg" med approx 1.7 times 10^16 "J/kg" $
  です。$c^2 = 8.99 times 10^16$~#box[J/kg]なので、静止エネルギーの約19%です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　円軌道の速さは$v = sqrt(G M slash r)$なので、運動エネルギーは$m v^2 slash 2 = G M m slash (2 r)$、重力のエネルギーは$-G M m slash r$で、全エネルギーは$-G M m slash (2 r)$です。遠くで止まっていたとき（0）からの減り$G M m slash (2 r)$が、光として出たエネルギーです。
  ]
]

#answer("s8.2", [8.2], aim: [エディントン光度を力のつり合いから導き、最大の降着の速さと、星の質量の上限の目安を求められること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$sigma_"T" L slash (4 pi r^2 c) = G M m_p slash r^2$の両辺に$4 pi r^2 c slash sigma_"T"$をかけると、$L = 4 pi G M m_p c slash sigma_"T"$です。$M = M_dot.o$では
  $ L_"Edd" = (4 pi times 6.674 times 10^(-11) times 1.989 times 10^(30) times 1.673 times 10^(-27) times 2.998 times 10^8) / (6.65 times 10^(-29)) "W" $
  $ approx 1.26 times 10^31 "W" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　#box[$L_"Edd" = 1.26 times 10^32$~W]なので
  $ dot(M) = L / (eta c^2) = (1.26 times 10^32) / (0.1 times 8.99 times 10^16) "kg/s" med approx 1.4 times 10^16 "kg/s" $
  です。1~年では
  $ 1.4 times 10^16 "kg/s" med times 3.156 times 10^7 "s" med approx 4.4 times 10^23 "kg" $
  で、太陽の質量の約#box[$2 times 10^(-7)$~倍]です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$L_dot.o (M slash M_dot.o)^3 = 3.3 times 10^4 L_dot.o (M slash M_dot.o)$から$(M slash M_dot.o)^2 = 3.3 times 10^4$、$M approx 180 M_dot.o$です。これより重い星は、自分の光でガスを吹き飛ばしてしまうので、星の質量には数百$M_dot.o$ほどの上限があると見積もれます。
  ]
]

#answer("s8.3", [8.3], aim: [降着円盤の温度と光る波長を見積もって質量による温度のちがいを説明し、光度から中心の質量の下限を、明るさの変わる時間から光る部分の大きさの上限を見積もれること。], back: [#box[第1節]ステップ5のウィーンの変位則])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　#box[$r_"in" = 3 times 29.5$~km] #box[$= 8.86 times 10^4$~m]なので
  $ T approx ((1 times 10^31) / (2 pi times (8.86 times 10^4)^2 times 5.670 times 10^(-8)))^(1 slash 4) "K" med approx 7.7 times 10^6 "K" $
  です。波長は#box[$2.898 times 10^(-3) slash (7.7 times 10^6)$~m] $approx 0.38$~nmで、X線です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　#box[$r_"in" = 8.86 times 10^11$~m]で、同じように#box[$T approx 1.4 times 10^5$~K]、波長は約21~nmで、紫外線（波長の短い紫外線）です。どちらもエディントン光度の約0.08~倍で光るので、$L$も$r_"in"$も$M$に比例し、$T prop (L slash r_"in"^2)^(1 slash 4) prop M^(-1 slash 4)$です。質量が#box[$10^7$~倍]なので、温度は#box[$10^(-7 slash 4) approx 1 slash 56$~倍]になり、重いブラックホールの円盤ほど冷たくなります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$L <= L_"Edd"$から
  $ M >= (2 times 10^40) / (1.26 times 10^31) M_dot.o approx 1.6 times 10^9 M_dot.o $
  です。光が1#sym.wj;日に進む距離は#box[$2.998 times 10^8 times 86400$~m] #box[$approx 2.6 times 10^13$~m]です。大きさがこれより大きいと、場所によって光が届く時間がずれて、明るさは1#sym.wj;日では変われません。

  $1.6 times 10^9 M_dot.o$のシュヴァルツシルト半径は#box[$2.95 "km" med times 1.6 times 10^9 approx 4.7 times 10^12$~m]で、光る部分はその5~倍ほどより小さいことになります。
  ]
]
