#import "/template/physics.typ": *

#ans-chapter([第6節　星の進化])

#answer("s6.1", [6.1], aim: [光度と表面の温度から星の半径を求め、巨星と白色矮星の大きさと密度を実感できること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$R slash R_dot.o = sqrt(L slash L_dot.o) (T_dot.o slash T)^2 = sqrt(100) times (5772 slash 4000)^2 approx 10 times 2.08 approx 21$~倍です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$R slash R_dot.o = sqrt(10^(-3)) times (5772 slash 10000)^2 approx 0.0316 times 0.333 approx 0.0105$で
  $ R approx 0.0105 times 6.957 times 10^8 "m" med approx 7.3 times 10^6 "m" $
  です。地球の半径の約1.15~倍で、地球ほどの大きさです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　半径は
  $ R / R_dot.o = sqrt(0.025) times (5772 / 25000)^2 approx 0.158 times 0.0533 approx 0.0084 $
  なので、#box[$R approx 5.86 times 10^6$~m]です。平均の密度は
  $ rho = M / (4 pi R^3 slash 3) = (1.989 times 10^(30)) / (4.19 times (5.86 times 10^6)^3) space "kg/m"^3 med approx 2.4 times 10^9 space "kg/m"^3 $
  で、水の240#sym.wj;万倍ほどです。
  ]
]

#answer("s6.2", [6.2], aim: [質量と光度・半径の関係から主系列の傾きを求め、主系列の上の端の星の寿命から星団の年齢を見積もれること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$T^4 prop L slash R^2 prop M^(3.5 - 1.6) = M^(1.9)$なので$T prop M^(0.475)$です。ここで$M prop T^(1 slash 0.475)$を光度の式に入れると、$L prop T^(3.5 slash 0.475) approx T^(7.4)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$L = 10^(3.5) L_dot.o approx 3.2 times 10^3 L_dot.o$、#box[$T = 5772 "K" med times 10^(0.475) approx 1.7 times 10^4$~K]です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$L prop M^(3.5)$から、この星の質量は$M slash M_dot.o = 280^(1 slash 3.5) approx 5.0$です。星団の年齢は、この星の寿命の$t approx 10^(10) med "年" med times 5^(-2.5) approx 10^(10) times 0.0179 med "年" med approx 1.8 times 10^8 med "年"$です。
  ]
]

#answer("s6.3", [6.3], aim: [トリプルアルファ反応のエネルギーを求め、ヘリウムの核融合に1#sym.wj;億Kほどが必要なことをガモフの窓で示し、主系列のあとの芯の変わり方を、ビリアル定理と縮退圧で説明できること。], back: [#box[第5節]ステップ3のガモフの窓、#box[第3節]ステップ4の負の比熱])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$(3 times 4.002603 - 12.000000) slash (3 times 4.002603) = 0.007809 slash 12.0078 approx 0.00065$で、0.065%です。水素がヘリウムになるときの約11#sym.wj;分の1で、同じ質量からとり出せるエネルギーがずっと少ないので、ヘリウムを燃やす段階は主系列より短くなります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]
  $ E_"G" = 2 times 1864 "MeV" med times ((4 pi times 1.440) / 197.3)^2 approx 3728 times 0.00841 "MeV" med approx 31 "MeV" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　#box[$T = 1.57 times 10^7$~K]では#box[$k_"B" T = 1.353$~keV]で
  $ E_0 = (31400 times 1.353^2 / 4)^(1 slash 3) "keV" med approx 24.3 "keV", quad tau approx (3 times 24.3) / 1.353 approx 53.9 $
  です。同じように、#box[$10^8$~K]では#box[$k_"B" T = 8.617$~keV]で、#box[$E_0 approx 83.5$~keV]、$tau approx 29.1$です。$ee^(-tau)$は#box[$ee^(53.9 - 29.1) = ee^(24.8) approx 6 times 10^(10)$~倍]ちがいます。さらにベリリウム8がヘリウム4を取り込む段では$Z_1 Z_2=8$、$E_"G" approx 167$~MeVで、$tau$は太陽中心で約94、$10^8$~Kで約51です。

  #box[$10^8$~K]での2段の$tau$は約29と約51で、どちらも、太陽の中心でCNOサイクルが進むときの$tau approx 61$（#box[第5節]ステップ5）より小さいので、この温度ならヘリウムも燃えます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　芯で核融合が止まると、芯はまわりへエネルギーを失い、全エネルギー$E$が減ります。ビリアル定理$U = -E$から内部エネルギー$U$は増えるので、芯は縮みながら熱くなります。一方、縮退した芯の圧力は密度だけで決まり、温度によりません。ヘリウムが燃えて温度が上がっても圧力は増えず、芯は膨らまないので、膨らんで冷える温度調節（#box[第5節]ステップ6）がはたらきません。温度が上がるほど反応が速くなり、さらに温度が上がるので、反応は暴走します。
  ]
]
