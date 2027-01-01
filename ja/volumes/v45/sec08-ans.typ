#import "/template/physics.typ": *

#ans-chapter([第8節　黒体放射])

#answer("s8.1", [8.1], aim: [プランク分布の低振動数での形と山の位置を求め、振動子の平均エネルギーを光子1つのエネルギーで割ると平均光子数になることを確かめること。], back: [#study-ref("qin2")[入口テスト2]の調和振動子])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$x << 1$では$ee^x - 1 approx x = ℏ omega slash (k_"B" T)$なので
  $ u(omega) approx ℏ / (pi^2 c^3) omega^3 (k_"B" T) / (ℏ omega) = (k_"B" T omega^2) / (pi^2 c^3) $
  です。#h(1.2pt)$integral_0^Omega omega^2 dif omega = Omega^3 slash 3$は、上端$Omega$を無限大にすると発散します。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　微分すると
  $ dif / (dif x) x^3 / (ee^x - 1) = (3 x^2 (ee^x - 1) - x^3 ee^x) / (ee^x - 1)^2 $
  で、分子が0になる条件は$3 (ee^x - 1) = x ee^x$、両辺を$ee^x$で割って$3 (1 - ee^(-x)) = x$です。$x = 3$から順に$2.851$、$2.827$、$2.822$、$2.8216$となり、$x approx 2.82$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$beta = 1 slash (k_"B" T)$として、分配関数は等比級数で
  $ Z = sum_(n = 0)^infinity ee^(-n beta ℏ omega) = 1 / (1 - ee^(-beta ℏ omega)) $
  です。平均のエネルギーは
  $ chevron.l E chevron.r = -(partial ln Z) / (partial beta) = (ℏ omega ee^(-beta ℏ omega)) / (1 - ee^(-beta ℏ omega)) = (ℏ omega) / (ee^(beta ℏ omega) - 1) $
  で、$ℏ omega chevron.l n chevron.r$と同じです。
  ]
]

#answer("s8.2", [8.2], aim: [光子の数の平均を数で求め、$ℏ omega >> k_"B" T$の状態で平均光子数が温度の逆数に対して指数関数的に減ると分かること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$k_"B" T = 8.62 times 10^(-5) times 1000 "eV" = 0.0862$~eVなので、$x = 2.0 slash 0.0862 approx 23.2$で、$chevron.l n chevron.r approx ee^(-23.2) approx 8 times 10^(-11)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$1 slash (ee^x - 1) = 0.010$から$ee^x = 101$、$x = ln 101 approx 4.62$です。
  $ T = (2.0 "eV") / (4.62 times 8.62 times 10^(-5) "eV/K") approx 5.0 times 10^3 "K" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$x >> 1$では$chevron.l n chevron.r approx ee^(-x)$です。温度を2~倍にすると$x$が半分になるので、$ee^(-x slash 2) = sqrt(ee^(-x))$で、もとの値の平方根です。300~Kの$2.9 times 10^(-34)$から、600~Kでは約$1.7 times 10^(-17)$です。
  ]
]

#answer("s8.3", [8.3], aim: [穴から出る光の強さの因子$1 slash 4$を角度の積分で確かめ、宇宙の背景の光の山の振動数と光子の数の大きさを見積もれること。], back: [#study-ref("qin3")[入口テスト3]の球座標、#study-ref("qs8.1")[確認問題8.1]の分布の山])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$integral_0^(theta_0) cos theta sin theta dif theta = sin^2 theta_0 slash 2$なので、法線から$theta_0$以内の向きに出るエネルギーの流れは
  $ u integral_0^(2 pi) integral_0^(theta_0) c cos theta (sin theta) / (4 pi) dif theta dif phi = c / 4 u sin^2 theta_0 $
  です。$theta_0 = pi slash 2$で全体の$(c slash 4) u$になるので、割合は$sin^2 theta_0$で、30° では$1 slash 4$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$k_"B" T = 8.62 times 10^(-5) times 2.725 "eV" approx 2.35 times 10^(-4)$~eVなので、山の光子のエネルギーは$2.82 k_"B" T approx 6.6 times 10^(-4)$~eVです。振動数は
  $ f = (6.6 times 10^(-4) "eV") / (4.14 times 10^(-15) "eV·s") approx 1.6 times 10^11 "Hz" $
  で、約160~GHz（波長1.9~mmほどのマイクロ波）です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$chevron.l n chevron.r = 1 slash (ee^2.82 - 1) approx 1 slash 15.8 approx 0.063$です。
  ]
]
