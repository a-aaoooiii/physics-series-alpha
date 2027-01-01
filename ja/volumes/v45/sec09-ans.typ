#import "/template/physics.typ": *

#ans-chapter([第9節　放射の法則])

#answer("s9.1", [9.1], aim: [ステファン-ボルツマン定数を数で確かめ、エネルギーと同じ方法で光子の数密度を導いて、宇宙の背景の光の光子の数を見積もれること。], back: [#box[第8節]ステップ4のプランク分布、#box[第9節]ステップ2の級数])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　分子と分母はそれぞれ
  $ pi^2 times (1.381 times 10^(-23))^4 approx 3.59 times 10^(-91) $
  $ 60 times (1.055 times 10^(-34))^3 times (3.00 times 10^8)^2 approx 6.34 times 10^(-84) $
  なので
  $ sigma approx (3.59 times 10^(-91)) / (6.34 times 10^(-84)) approx 5.66 times 10^(-8) $
  （単位は#box[W/(m²·K⁴)]）で、約$5.7 times 10^(-8)$です。定数をもっと細かくとると$5.670 times 10^(-8)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　等比級数で展開し、#h(1.2pt)$integral_0^infinity x^2 ee^(-j x) dif x = Gamma(3) slash j^3 = 2 slash j^3$なので、積分は$2 sum 1 slash j^3 = 2 zeta(3)$です。$x = ℏ omega slash (k_"B" T)$とおくと
  $ n = 1 / (pi^2 c^3) ((k_"B" T) / ℏ)^3 2 zeta(3) = (2 zeta(3)) / pi^2 ((k_"B" T) / (ℏ c))^3 $
  で、数密度は$T^3$に比例します。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$T = 2.725$~Kでは
  $ (k_"B" T) / (ℏ c) = (1.381 times 10^(-23) times 2.725) / (1.055 times 10^(-34) times 3.00 times 10^8) space "m"^(-1) approx 1.19 times 10^3 space "m"^(-1) $
  なので
  $ n approx (2 times 1.202) / 9.87 times (1.19 times 10^3)^3 space "m"^(-3) approx 4.1 times 10^8 space "m"^(-3) $
  で、1~cm³あたり約410~個です。
  ]
]

#answer("s9.2", [9.2], aim: [ウィーンの変位則で、温度と山の波長を行き来し、山の条件の式を自分で解けること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$lambda_"max" = 2.898 times 10^(-3) slash 310 "m" approx 9.3 times 10^(-6)$~m、つまり約9.3~μmの赤外線です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$T = 2.898 times 10^(-3) slash (2.90 times 10^(-7)) "K" approx 1.0 times 10^4$~Kです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$y = 5$から$5 (1 - ee^(-5)) approx 4.966$、$5 (1 - ee^(-4.966)) approx 4.965$と変わらなくなるので、$y approx 4.97$です。
  ]
]

#answer("s9.3", [9.3], aim: [光の圧力と、吸うエネルギーと出すエネルギーのつり合いから、星の中や惑星の温度を見積もり、振動数で見た山と波長で見た山がちがう理由を説明できること。], back: [#box[第8節]ステップ6の放射の強さ、#study-ref("read-10")[解説例「太陽の表面の温度」]])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$u = (4 sigma slash c) T^4$なので
  $ P = u / 3 = (7.57 times 10^(-16) times (1.0 times 10^7)^4) / 3 "Pa" approx 2.5 times 10^12 "Pa" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　地球の半径を$R$とすると、吸うエネルギーは太陽から見た円の面積$pi R^2$に$0.70 times 1361$~#box[W/m²]をかけたもの、出すエネルギーは表面全体$4 pi R^2$に$sigma T^4$をかけたものです。等しいとおくと
  $ T = ((0.70 times 1361) / (4 sigma))^(1 slash 4) = (953 / (2.27 times 10^(-7)))^(1 slash 4) "K" approx 255 "K" $
  です。
  ]

  #colbreak()
  #strong[確認問題9.3　解答の続き]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　波長あたりの山は
  $ lambda_"max" = (2.898 times 10^(-3)) / 255 "m" approx 1.1 times 10^(-5) "m" $
  で、約11~μmです。振動数あたりの山の光の波長は
  $ (2 pi c) / omega_"max" = (h c) / (2.82 k_"B" T) = 4.965 / 2.82 lambda_"max" approx 1.76 lambda_"max" $
  で、約20~μmです。$u_lambda$は$u(omega)$に$abs(dif omega) slash upright(d) lambda = 2 pi c slash lambda^2$をかけた量で、短い波長ほど重みが大きいので、波長あたりの山は短い波長の側にずれます。
  ]
]
