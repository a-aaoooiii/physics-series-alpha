#import "/template/physics.typ": *

#ans-chapter([第10節　核分裂と核融合])

#answer("s10.1", [10.1], aim: [原子の質量から核分裂のエネルギーと励起のエネルギーを求め、分裂のしやすさを障壁で説明し、エネルギーの大きさを身近な量とくらべられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　中性子は入射が1~個、放出が3~個なので、差し引き2~個分の質量を引きます。質量の差は
  $ (235.043930 - 140.914403 - 91.926173 - 2 times 1.008665) "u" med = 0.186024 "u" $
  なので、$Q approx 0.186024 times 931.494 "MeV" med approx 173$~MeVです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　原子核の数は$6.022 times 10^(23) slash 235 approx 2.56 times 10^(21)$なので、エネルギーは
  $ 2.56 times 10^(21) times 200 times 1.602 times 10^(-13) "J" med approx 8.2 times 10^(10) "J" $
  です。石炭では$8.2 times 10^(10) slash (3 times 10^7) "kg" med approx 2.7 times 10^3$~kg、約2.7トン分です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　ウラン235では$(235.043930 + 1.008665 - 236.045568) "u" med = 0.007027$~uで約6.5~MeV、ウラン238では$(238.050788 + 1.008665 - 239.054293) "u" med = 0.005160$~uで約4.8~MeVです。ステップ2の障壁（約6~MeV）をこえるのは、ウラン235の場合だけです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$E_C slash E_S = a_C Z^2 slash (a_S A)$が大きいほど、変形で減るクーロンの項の分が大きく、$Delta E$が小さく（障壁が低く）なるからです。
  ]
]

#set text(size:11.3pt)
#set par(leading:1.27em)
#answer("s10.2", [10.2], aim: [増倍率と世代の時間から核分裂の数の増え方を見積もり、遅れて出る中性子の役割と、原子炉の燃料の使い方の大きさを確かめられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　1~sは、1世代が0.1~sなら10世代で、$1.001^(10) approx 1.01$~倍（1%増える）です。1世代が$10^(-4)$~sなら$10^4$世代で、$1.001^(10^4) approx ee^(10) approx 2.2 times 10^4$~倍になります。遅れて出る中性子がなければ、制御が間に合いません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　1回の核分裂で出るエネルギーは
  $ 200 times 1.602 times 10^(-13) "J" med approx 3.20 times 10^(-11) "J" $
  です。熱出力をこの値で割ると、1~秒あたりの核分裂の回数は
  $ (3 times 10^9 "J/s") / (200 times 1.602 times 10^(-13) "J") approx 9.4 times 10^(19) space "s"^(-1) $
  です。1#sym.wj;日では$9.4 times 10^(19) times 86400 approx 8.1 times 10^(24)$~回なので、使うウラン235は
  $ (8.1 times 10^(24)) / (2.56 times 10^(21)) "g" med approx 3.2 times 10^3 "g" $
  で、約3.2~kgです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　臨界には、2.43~個のうち1~個が次の核分裂を起こせばよいので、$1.43 slash 2.43 approx 0.59$、約6#sym.wj;割までを失ってかまいません。
  ]
]

#set text(size:10.5pt)
#set par(leading:1.05em)
#answer("s10.3", [10.3], aim: [運動量の保存でエネルギーの分け方を決め、ガモフの窓の位置を数と微分で求め、熱運動のエネルギーが障壁より低くても核融合が進むわけを説明できること。], back: [#box[第7節]ステップ1の反跳と運動エネルギーの分け方])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　ヘリウム4と中性子の運動量の大きさは等しいので、運動エネルギー$p^2 slash (2 m)$は質量に反比例し、中性子はヘリウム4の4~倍です。合わせて$Q$なので、中性子は$(4 slash 5) Q$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　ガモフのエネルギーと窓の山は
  $ E_"G" &= 2 times 866 "MeV" med times ((6 pi) / 137)^2 approx 32.8 "MeV" \
  E_0 &= (32800 times 1.29^2 / 4)^(1 slash 3) "keV" med approx 13600^(1 slash 3) "keV" med approx 24 "keV" $
  です。陽子どうし（$E_"G" approx 493$~keV、$E_0 approx 5.9$~keV）より電荷の積が大きいので、窓は約4~倍高いエネルギーに移ります。

  $k_"B" T$が障壁よりずっと小さくても、トンネル効果で抜ける確率は0ではありません。熱運動の分布のすその、$k_"B" T$の数倍のエネルギーをもつ組が、この狭い窓で反応するので、核融合が進みます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　微分して0とおくと
  $ f'(E) = 1 / (k_"B" T) - 1 / 2 sqrt(E_"G") E^(-3 slash 2) = 0, quad E^(3 slash 2) = (sqrt(E_"G") k_"B" T) / 2 $
  で、両辺を$2 slash 3$~乗すると$E_0 = (E_"G" (k_"B" T)^2 slash 4)^(1 slash 3)$です。この条件から$sqrt(E_"G" slash E_0) = 2 E_0 slash (k_"B" T)$なので
  $ f(E_0) = E_0 / (k_"B" T) + (2 E_0) / (k_"B" T) = (3 E_0) / (k_"B" T) $
  です。
  ]
]
