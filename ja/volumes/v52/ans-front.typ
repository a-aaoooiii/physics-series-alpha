#import "/template/physics.typ": *

#ans-chapter([入口テストの解答])

#answer("in1", [1], kind: [入口テスト], aim: [スカラー三重積で平行六面体の体積を求め、外積が2~つのベクトルに垂直であることと、トレースが基底の取り替えで変わらないことを確かめられること。], back: [#box[第4巻]#sym.wj;#box[第3節]の外積、#box[第8巻]#sym.wj;#box[第2・8節]の行列、#box[第9巻]#sym.wj;#box[第2節]のトレース])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　外積は
  $ bold(a)_2 times bold(a)_3 = (1 dot 2 - 0 dot 1, thin 0 dot 0 - 1 dot 2, thin 1 dot 1 - 1 dot 0) = (2, -2, 1) $
  なので、体積は$abs(bold(a)_1 dot (bold(a)_2 times bold(a)_3)) = abs(1 dot 2 + 0 + 0) = 2$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$bold(a)_2 dot (2, -2, 1) = 2 - 2 + 0 = 0$、$bold(a)_3 dot (2, -2, 1) = 0 - 2 + 2 = 0$で、どちらにも垂直です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　回転行列とトレースは
  $ R = mat(cos theta, -sin theta, 0; sin theta, cos theta, 0; 0, 0, 1), quad "tr" R = 1 + 2 cos theta $
  です。トレースは$"tr"(A B) = "tr"(B A)$を満たすので、$"tr"(P^(-1) R P) = "tr"(R P P^(-1)) = "tr" R$です。
  ]
]

#answer("in2", [2], kind: [入口テスト], aim: [複素フーリエ級数の係数を積分で書いて計算し、回折格子の強め合いの条件を使い、平面波の直交性を言えること。], back: [#box[第10巻]#sym.wj;#box[第3節]のフーリエ級数と直交性、#box[第24巻]#sym.wj;#box[第6節]の回折格子])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　係数は
  $ c_n = 1 / a integral_0^a f(x) ee^(-2 pi ii n x slash a) dif x $
  です。$f(x) = delta(x - a slash 2)$では、デルタ関数の性質から$c_n = (1 slash a) ee^(-ii pi n) = (-1)^n slash a$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$d sin theta = lambda$から$sin theta = 0.50 slash 2.0 = 0.25$で、$theta approx 14.5 degree$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$x$、$y$、$z$の積分に分かれ、#h(1.2pt)$integral_0^L ee^(2 pi ii (n - n') x slash L) dif x$は$n = n'$なら$L$、そうでなければ0です。したがって、$bold(k) = bold(k)'$なら$L^3 = V$、そうでなければ0、つまり$V delta_(bold(k) bold(k)')$です。
  ]
]

#answer("in3", [3], kind: [入口テスト], aim: [質量行列とばねの行列から基準振動を求め、分散関係から群速度を計算し、輪の列の基準振動を数えられること。], back: [#box[第13巻]#sym.wj;#box[第4節]の微小振動、#box[第11巻]#sym.wj;#box[第9節]の群速度、#box[第9巻]#sym.wj;#box[第9節]の輪の振動])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$M = m I$で、次のとおりです。
  $ K = mat(2 k, -k; -k, 2 k), quad det(K - omega^2 M) = (2 k - m omega^2)^2 - k^2 = 0 $
  から$2 k - m omega^2 = plus.minus k$で、$omega = sqrt(k slash m)$（同じ向きに動く）と$omega = sqrt(3 k slash m)$（逆向きに動く）です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　群速度は次のとおりで、$k -> 0$で0、$k -> oo$で$v$に近づきます。
  $ v_"g" = (dif omega) / (dif k) = (v^2 k) / sqrt(v^2 k^2 + omega_"c"^2) $
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$theta_j = 2 pi j slash 4 = 0, pi slash 2, pi, 3 pi slash 2$で、$omega = 2 sqrt(k slash m) sin(theta slash 2)$から、角振動数は$0$、#h(1.2pt)$sqrt(2) sqrt(k slash m)$、$2 sqrt(k slash m)$、#h(1.2pt)$sqrt(2) sqrt(k slash m)$です（2~つめと4~つめは縮退）。
  ]
]

#answer("in4", [4], kind: [入口テスト], aim: [生成演算子がエネルギーを$ℏ omega$上げることを示し、量子調和振動子の平均のエネルギーと、箱の中の波数の数え方、同種粒子の占有数を言えること。], back: [#box[第40巻]#sym.wj;#box[第9節]の生成演算子、#box[第36巻]#sym.wj;#box[第5節]の分配関数、#box[第45巻]#sym.wj;#box[第3節]の状態密度、#box[第44巻]#sym.wj;#box[第4・5節]の同種粒子])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$[hat(H), hat(a)^dagger] = ℏ omega [hat(a)^dagger hat(a), hat(a)^dagger] = ℏ omega hat(a)^dagger [hat(a), hat(a)^dagger] = ℏ omega hat(a)^dagger$です。$hat(H) |n chevron.r = ℏ omega (n + 1 slash 2) |n chevron.r$なので
  $ hat(H) hat(a)^dagger |n chevron.r = hat(a)^dagger (hat(H) + ℏ omega) |n chevron.r = ℏ omega (n + 3 / 2) hat(a)^dagger |n chevron.r $
  で、固有値は$ℏ omega (n + 3 slash 2)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$x=ℏ omega slash (k_"B" T)$とおきます。隣り合う準位の確率の比は$ee^(-x)$なので、等比級数を足すと分配関数は$Z=ee^(-x slash 2) slash (1-ee^(-x))$です。$-ℏ omega$に$ln Z$の$x$微分を掛けると
  $ chevron.l E chevron.r = (ℏ omega) / 2 + (ℏ omega) / (ee^x - 1) $
  です。$x << 1$では$ee^x - 1 approx x$なので、2~つめの項は$k_"B" T$に近づき、1~つめの項$ℏ omega slash 2$はそれよりずっと小さいので、$chevron.l E chevron.r$は$k_"B" T$に近づきます（等分配則）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　周期境界条件から各成分の間隔は$2 pi slash L$です。半径$K$の球がこの間隔より十分大きいので、球の体積を格子点あたりの体積で割って見積もれます。$V=L^3$とすると
  $ frac(4 pi K^3 slash 3,(2 pi slash L)^3)=frac(V K^3,6 pi^2) $
  です。球面付近の格子点を数えるときの誤差は無視しています。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　ボース粒子はいくつでも（0, 1, 2, …）、フェルミ粒子は0か1~個です。
  ]
]

#answer("in5", [5], kind: [入口テスト], aim: [点電荷の静電エネルギーを組ごとに足し、双極子の電場と分子間のポテンシャルの形を使い、圧縮率を計算できること。], back: [#box[第18巻]#sym.wj;#box[第3節]の静電エネルギー、#box[第17巻]#sym.wj;#box[第10節]の双極子、#box[第37巻]#sym.wj;#box[第1節]の分子間力、#box[第33巻]#sym.wj;#box[第4節]の圧縮率])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　組は3~つで、隣どうし（距離$r$）の2~組は$-e^2$、両端（距離$2 r$）の1~組は$+e^2$なので
  $ U = e^2 / (4 pi epsilon_0 r) (-1 - 1 + 1 / 2) = -3 / 2 e^2 / (4 pi epsilon_0 r) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　軸の上（$theta = 0$）では$E = 2 p slash (4 pi epsilon_0 r^3)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$u'(r) = 4 epsilon (-12 sigma^12 slash r^13 + 6 sigma^6 slash r^7) = 0$から$(sigma slash r)^6 = 1 slash 2$、つまり$r = 2^(1 slash 6) sigma$です。最小値は$4 epsilon (1 slash 4 - 1 slash 2) = -epsilon$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$V = N k_"B" T slash P$から$(partial V slash partial P)_T = -V slash P$なので、$kappa_T = 1 slash P$です。$1.013 times 10^5$~Paでは$9.87 times 10^(-6) space "Pa"^(-1)$です。
  ]
]
