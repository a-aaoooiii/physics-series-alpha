#import "/template/physics.typ": *

#ans-chapter([第12節　標準模型とその先])

#answer("s12.1", [12.1], aim: [電荷の式とハイパーチャージから1#sym.wj;世代の粒子の電荷を求め、ハイパーチャージの和が0になることと、右巻きのニュートリノがゲージ粒子と結合しないことを確かめられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$Q = T^3 + Y slash 2$から、$d_"L"$は$-1 slash 2 + 1 slash 6 = -1 slash 3$、$u_"R"$は$0 + 2 slash 3 = 2 slash 3$、$nu_"L"$は$1 slash 2 - 1 slash 2 = 0$、$e_"L"$は$-1 slash 2 - 1 slash 2 = -1$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　クォークの2~重項は、色3~つとSU（2）の成分2~つで6~つの成分があり、どれも$Y = 1 slash 3$なので$6 times 1 slash 3 = 2$です。レプトンの2~重項は2~つの成分で$2 times (-1) = -2$です。合わせて0になります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$Q = 0$、$T^3 = 0$なので$Y = 2 (Q - T^3) = 0$です。色をもたず、SU（2）で変わらず、$Y = 0$なのでU（1）の$B$とも結合しません。グルーオンともW・Z・光子とも結合しない、ゲージの力を感じない粒子です（ヒッグス場との結合で質量をもつことはできます）。
  ]
]

#answer("s12.2", [12.2], aim: [質量の小さい粒子のエネルギーの差を近似し、ニュートリノ振動の式で、入れかわりきる距離を求められること。], back: [#box[第2巻第4節]のテイラー展開で平方根を近似する方法])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$sqrt(p^2 + m^2) = p sqrt(1 + m^2 slash p^2) approx p (1 + m^2 slash (2 p^2)) = p + m^2 slash (2 p)$なので
  $ sqrt(p^2 + m_2^2) - sqrt(p^2 + m_1^2) approx (m_2^2 - m_1^2) / (2 p) = (Delta m^2) / (2 p) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　混合角を45度とすると、振動の式の振幅は1です。正弦の2乗が初めて1になる条件は$1.27 Delta m^2 L slash E=pi slash 2$なので
  $ L = (pi slash 2) / (1.27 times 2.5 times 10^(-3)) times 10 "km" med approx 4.9 times 10^3 "km" $
  です。エネルギーが10~倍なら、距離も10~倍になります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　確率が最大になるのも$1.27 Delta m^2 L slash E = pi slash 2$のときで、$E = 4$~MeV $= 0.004$~GeVなので
  $ L = (pi slash 2) times 0.004 / (1.27 times 7.5 times 10^(-5)) "km" med approx 66 "km" $
  です。太陽ニュートリノの混合角は45度より小さく、最大でも入れ替わる確率は1に届きません。次の極大は位相が$3 pi slash 2$のときで、距離は最初の極大の3倍、約200~kmです。KamLANDの測定距離は約180~kmで、この極大の近くにあたります。
  ]
]

#answer("s12.3", [12.3], aim: [1#sym.wj;ループの式で結合定数が等しくなるエネルギーを求め、標準模型の中の大きな開きを数で確かめ、ニュートリノの質量が標準模型をこえる手がかりになるわけを説明できること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$x = ln(Q slash M_"Z")$とすると、$1 slash alpha_1 = 1 slash alpha_2$は
  $ 59.0 - 4.1 / (2 pi) x = 29.6 + (19 slash 6) / (2 pi) x, quad x = (29.4 times 2 pi) / (4.1 + 3.167) approx 25.4 $
  で、$Q = 91.19 times ee^(25.4)$~GeV $approx 1 times 10^(13)$~GeVです。$1 slash alpha_2 = 1 slash alpha_3$は
  $ 29.6 + (19 slash 6) / (2 pi) x = 8.5 + 7 / (2 pi) x, quad x = (21.1 times 2 pi) / (7 - 3.167) approx 34.6 $
  で、$Q approx 91.19 times ee^(34.6)$~GeV $approx 1 times 10^(17)$~GeVです。2~つの点は4~けたほど離れていて、3~本は1#sym.wj;点で交わりません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$1.22 times 10^(19) slash 246 approx 5.0 times 10^(16)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　電子（$5.11 times 10^5$~eV）の$0.05 slash (5.11 times 10^5) approx 1 times 10^(-7)$~倍、つまり約1000#sym.wj;万分の1で、トップクォーク（$1.726 times 10^(11)$~eV）の約$3 times 10^(-13)$~倍です。最小限の標準模型にはニュートリノの右巻きの成分がなく、ニュートリノの質量は0のはずです。質量があること自体が標準模型の外を指していて、ほかのフェルミ粒子より何けたも小さい理由も、標準模型では説明できません。
  ]
]
