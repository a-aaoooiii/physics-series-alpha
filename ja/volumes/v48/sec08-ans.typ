#import "/template/physics.typ": *

#ans-chapter([第8節　光の曲がり])

#answer("s8.1", [8.1], aim: [規格化の式と保存量から光の軌道の方程式を導き、直線、光が落ちこむ条件、星の表面をかすめる光を調べられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　規格化の式$g_(mu nu) dot(x)^mu dot(x)^nu = 0$に、保存量の式から出る$dot(t) = E slash (1 - 2 M slash r)$と$dot(phi) = L slash r^2$を入れて$1 - 2 M slash r$をかけると、ステップ2の$dot(r)^2 = E^2 - (1 - 2 M slash r) L^2 slash r^2$になります。$dot(r) = -L u'$を入れて$L^2$で割ると$u'^2 = 1 slash b^2 - u^2 + 2 M u^3$（$b = L slash E$）で、これを$phi$で微分して$2 u'$で割ると、光の軌道の方程式$u'' + u = 3 M u^2$です。$M = 0$では、$u = sin(phi - phi_0) slash b$を2~回微分すると$-u$に戻るので、$u'' + u = 0$です。また
  $ u'^2 + u^2 = (cos^2 (phi - phi_0) + sin^2 (phi - phi_0)) / b^2 = 1 / b^2 $
  です。$r sin(phi - phi_0) = b$は、$phi = phi_0$の向きを横の軸とした座標で「縦の座標が$b$」という式なので、中心から距離$b$の直線です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$W'(u) = 2 u - 6 M u^2 = 2 u (1 - 3 M u)$は、$u > 0$では$u = 1 slash (3 M)$だけで0になり、そこで$W'' = 2 - 12 M u = -2 < 0$なので最大です。最大値は
  $ W(1 / (3 M)) = 1 / (9 M^2) (1 - 2 / 3) = 1 / (27 M^2) $
  です。遠くから来た光は$u = 0$から$u$がふえていき、$u'^2 = 1 slash b^2 - W(u) = 0$になったところで折り返します。$1 slash b^2 > 1 slash (27 M^2)$なら$u'^2$はいつも正で折り返せないので、$b < 3 sqrt(3) M approx 5.2 M$の光は中心へ落ちこみます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　いちばん近づく点$r = R$では$u' = 0$なので、$1 slash b^2 = W(1 slash R) = (1 - 2 M slash R) slash R^2$です。
  $ b = R / sqrt(1 - 2 M slash R) = 12 / sqrt(1 - 4.14 slash 12) approx 12 / 0.809 approx 14.8 "km" $
  です。遠くから見ると、星は半径14.8~kmの円に見えます。光が曲がって届くので、本当の半径より大きく見え、星の裏側の一部まで見えます。
  ]
]

#answer("s8.2", [8.2], aim: [光の曲がり$4 M slash b$を導き直して天体にあてはめ、ニュートンの重力で光を曲げたときの値が半分になることを確かめられること。], back: [#box[第2巻]の入口テスト2の置換積分、#box[第7巻]#sym.wj;#box[第9節]の衝突径数])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$Delta phi = 4 times 1.41 slash (6.99 times 10^7) approx 8.1 times 10^(-8)$~radで、$8.1 times 10^(-8) times 2.06 times 10^5 approx 0.017$~秒角です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　時刻$t$に光は$(t, b)$にいて、中心までの距離は$sqrt(b^2 + t^2)$です。引力の$y$#sym.wj;成分は$-M b slash (b^2 + t^2)^(3 slash 2)$で、$t$で積分すると
  $ integral_(-infinity)^infinity (M b) / (b^2 + t^2)^(3 slash 2) dif t = M b [t / (b^2 sqrt(b^2 + t^2))]_(-infinity)^infinity = M b times 2 / b^2 = (2 M) / b $
  なので、横向きに$2 M slash b$の速度を受けます。速さは1なので、向きの変わる角は$2 M slash b$で、一般相対論の値の半分です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　シリウスBのふちをかすめる光では
  $ Delta phi = (4 times 1.51 times 10^3) / (5.6 times 10^6) approx 1.08 times 10^(-3) "rad" approx 222 med "秒角" $
  です（$1 "rad" = 2.06 times 10^5$~秒角）。60で割ると、約3.7~分角です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$u_0 = cos phi slash b$では、$u_1$の満たす式の右辺は$3 M cos^2 phi slash b^2 = (3 M slash (2 b^2))(1 + cos 2 phi)$になり、ステップ4とくらべて$cos 2 phi$の項の符号だけが変わります。そのため$u_1$でも$cos 2 phi$の項の符号が変わり、$u = cos phi slash b + (M slash (2 b^2))(3 - cos 2 phi)$です。$u = 0$になる角を$phi = plus.minus (pi slash 2 + delta)$とおくと、$cos phi approx -delta$、$cos 2 phi approx -1$なので$delta slash b = 2 M slash b^2$、つまり$delta = 2 M slash b$です。光が回る角は$pi + 2 delta = pi + 4 M slash b$なので、曲がる角は$4 M slash b$です。
  ]
]

#answer("s8.3", [8.3], aim: [アインシュタインリングの角の式で、星や銀河による重力レンズの大きさを見積もれること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$M = 0.5 times 1.48 = 0.74$~km、$D_"LS" = 6$~kpcです。$1 "kpc" = 3.09 times 10^19$~mなので
  $ D_"LS" / (D_"L" D_"S") = 6 / (2 times 8 "kpc") = 0.375 / (3.09 times 10^19 "m") approx 1.21 times 10^(-20) space "m"^(-1) $
  で、$theta_"E" = sqrt(4 times 740 times 1.21 times 10^(-20)) approx 6.0 times 10^(-9)$~rad、つまり約$1.2 times 10^(-3)$#sym.wj;秒角です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$b = theta_"E" D_"L" = sqrt(4 M D_"L" (D_"S" - D_"L") slash D_"S")$です。$D_"L" (D_"S" - D_"L")$を$D_"L"$で微分すると$D_"S" - 2 D_"L"$で、$D_"L" = D_"S" slash 2$で0になり、そこで最大です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$D_"LS" slash (D_"L" D_"S") = 1 slash (2 "Gpc") = 1 slash (6.18 times 10^25 "m")$なので
  $ theta_"E" = sqrt((4 times 1.48 times 10^15) / (6.18 times 10^25)) approx 9.8 times 10^(-6) "rad" approx 2 med "秒角" $
  です。銀河による重力レンズの像は、望遠鏡で分けて見える大きさです。
  ]
]
