#import "/template/physics.typ": *

#ans-chapter([第11節　ビッグバン元素合成])

#answer("s11.1", [11.1], aim: [放射が主の宇宙の温度と時刻の関係をフリードマン方程式の結果から導いて数で確かめ、凍りつきと元素合成の時刻を見積もれること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　光子の質量の密度$a_"rad" T^4 slash c^2$を、放射だけの宇宙の密度$3 slash (32 pi G t^2)$と等しくおくと、$T^4 = 3 c^2 slash (32 pi G a_"rad" t^2)$です。4#sym.wj;乗根をとると、ステップ1の式になります。$3 c^2 slash (32 pi G a_"rad") = 3 times (2.998 times 10^8)^2 slash (32 pi times 6.674 times 10^(-11) times 7.57 times 10^(-16))$で、SIの単位で約$5.3 times 10^40$です。4#sym.wj;乗根をとると
  $ T(1 "s") = (5.3 times 10^40)^(1 slash 4) "K" med approx 1.5 times 10^10 "K" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　エネルギー密度が5.4~倍なら、$T^4$を5.4#sym.wj;分の1にして同じ密度になるので、温度は$5.4^(1 slash 4) approx 1.52$~分の1で、#box[$T approx 1.0 times 10^10$~K]です。これに$k_"B" = 8.617 times 10^(-5)$~#box[eV/K]をかけて、#box[$k_"B" T approx 0.86$~MeV]です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　#box[$t = (0.86 slash 0.8)^2$~s] #box[$approx 1.2$~s]と、#box[$t = (1.15 slash 0.07)^2$~s] #box[$approx 270$~s]（約4.5分）です。
  ]
]

#set text(size:11.4pt)
#set par(leading:1.55em)
#answer("s11.2", [11.2], aim: [凍りついた中性子と陽子の比と、その後の崩壊から、ヘリウムの質量の割合を求め、中性子の寿命への敏感さと、ヘリウム4で止まる理由を確かめられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$n slash p = ee^(-1.293 slash 0.8) approx 0.199$、$X_n = 0.199 slash 1.199 approx 0.166$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$X_n = 0.166 ee^(-t slash 880 "s")$です。180~s後は$X_n approx 0.166 times 0.815 approx 0.135$、$n slash p approx 0.156$、$Y = 2 X_n approx 0.27$です。250~s後は$X_n approx 0.166 times 0.753 approx 0.125$、$n slash p approx 0.143 approx 1 slash 7$、$Y approx 0.25$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$X_n = 0.166 ee^(-250 slash 88) approx 0.166 times 0.058 approx 0.0097$で、$Y approx 0.02$です。中性子の寿命が短いと、元素合成までにほとんど崩壊して、ヘリウムがほとんどできません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　ヘリウム4は核子1~個あたりの結合エネルギーが7.07~MeVと、核子の数が近い原子核にくらべて飛びぬけて大きい（図11.2）ので、中性子はほぼすべてヘリウム4に入ります。その先は、核子の数5と8に安定な原子核がなく、温度も密度も下がって、クーロン力の障壁を抜ける反応がほとんど進みません。
  ]
]

#set text(size:10.5pt)
#set par(leading:1.05em)
#answer("s11.3", [11.3], aim: [重陽子が残りはじめる温度を2~つの方法で見積もり、星が作るヘリウムがわずかなことを確かめられること。], back: [#box[第5節]ステップ1の核融合で出るエネルギー])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$ln (1 slash (6.1 times 10^(-10))) approx 21.2$なので、#box[$k_"B" T approx 2.224 slash 21.2$~MeV] #box[$approx 0.10$~MeV]です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　#box[$k_"B" T = 0.07$~MeV]では
  $ 3.2 times 10^(-10) times ((2 pi times 0.07) / 939)^(3 slash 2) ee^(2.224 slash 0.07) $
  $ approx 3.2 times 10^(-10) times 1.0 times 10^(-5) times 6.3 times 10^13 approx 0.20 $
  で、0.06~MeVでは同じように約32です。1をこえるのは、そのあいだの約0.067~MeV（約#box[$7.7 times 10^8$~K]）です。

  $ee^(B_"d" slash (k_"B" T))$が温度にとても敏感なので、少し冷えるだけで、重陽子は壊されずに残るようになります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　100#sym.wj;億年に出すエネルギーは
  $ 3 times 10^10 times 3.828 times 10^(26) "W" med times 3.156 times 10^17 "s" med approx 3.6 times 10^54 "J" $
  です。これは$0.0071 c^2 approx 6.4 times 10^14$~#box[J/kg]で割ると、約#box[$5.7 times 10^39$~kg]（約$2.9 times 10^9 M_dot.o$）の水素がヘリウムになった量です。

  銀河の物質の約5%で、宇宙のヘリウムの約25%には遠くおよびません。
  ]
]
