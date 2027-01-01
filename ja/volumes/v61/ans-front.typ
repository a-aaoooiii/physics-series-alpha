#import "/template/physics.typ": *

#ans-chapter([入口テストの解答])

#answer("in1", [1], kind: [入口テスト], aim: [固有値と固有ベクトルを求め、和と積をトレースと行列式で確かめられること。], back: [#box[第9巻第1・2節]の固有値と行列式])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　固有方程式は
  $ det mat(1 - lambda, 2; 2, 1 - lambda) = (1 - lambda)^2 - 4 = lambda^2 - 2 lambda - 3 = (lambda - 3)(lambda + 1) = 0 $
  で、固有値は$3$と$-1$です。$lambda = 3$では1#sym.wj;行目$-2 u_1 + 2 u_2 = 0$から固有ベクトル$(1, 1)$、$lambda = -1$では$2 u_1 + 2 u_2 = 0$から$(1, -1)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　和は$3 + (-1) = 2$で、トレース$1 + 1 = 2$に等しく、積は$3 times (-1) = -3$で、行列式$1 times 1 - 2 times 2 = -3$に等しくなります。
  ]
]

#answer("in2", [2], kind: [入口テスト], aim: [2#sym.wj;階の線形微分方程式を連立方程式にして、固有値から解の形を読めること。], back: [#box[第9巻第6節]の連立線形微分方程式])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$dot(x) = v$、$dot(v) = -2 x - 3 v$なので、$M$は1#sym.wj;行目$(0, 1)$、2#sym.wj;行目$(-2, -3)$です。固有方程式は$lambda^2 + 3 lambda + 2 = 0$で、固有値は$-1$と$-2$です。それぞれの固有ベクトルの向きの成分が$ee^(-t)$、$ee^(-2 t)$~倍になるので、一般解は$x = C_1 ee^(-t) + C_2 ee^(-2 t)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$M$は1#sym.wj;行目$(0, 1)$、2#sym.wj;行目$(-4, 0)$で、固有方程式は$lambda^2 + 4 = 0$、固有値は$plus.minus 2 ii$です。実部が0なので、ふえも減りもせず、虚部の角振動数2で振動します。$x = A cos (2 t - phi)$の単振動です。
  ]
]

#answer("in3", [3], kind: [入口テスト], aim: [減衰振動の型を見分け、つり合いの安定性と小さな振動を調べられること。], back: [#box[第3巻第8・11節]の減衰振動と平衡点])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$gamma = 1$、$omega_0 = 2$で、$gamma < 2 omega_0$なので減衰振動です。振れ幅は$ee^(-t slash 2)$で小さくなり、角振動数は$omega_1 = sqrt(omega_0^2 - gamma^2 slash 4) = sqrt(4 - 0.25) approx 1.94$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$U'(x) = x^3 - x = x (x - 1)(x + 1)$なので、つり合いの位置は$x = 0$、#h(1.2pt)$plus.minus 1$です。$U''(x) = 3 x^2 - 1$から、$U''(0) = -1 < 0$で$x = 0$は不安定、$U''(plus.minus 1) = 2 > 0$で$x = plus.minus 1$は安定です。安定なつり合いのまわりの小さな振動の角振動数は、#h(1.2pt)$sqrt(U'' slash m) = sqrt(2)$です。
  ]
]

#answer("in4", [4], kind: [入口テスト], aim: [相空間の軌道をエネルギーで分類し、作用変数を面積から求められること。], back: [#box[第14巻第3・8節]の相空間と作用変数])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$E < m g ell$では、振り子は真下のまわりを往復し、軌道は閉じた曲線です。$E > m g ell$では、同じ向きに回り続け（回転）、$theta$がどこでも$p != 0$です。そのあいだの$E = m g ell$の曲線は、真上のつり合い$(plus.minus pi, 0)$を結ぶセパラトリクスです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　エネルギー$E$の軌道は、半径$sqrt(2 E slash (m omega^2))$（$q$の向き）と$sqrt(2 m E)$（$p$の向き）の楕円で、#h(1.2pt)$integral.cont p dif q$はその面積なので、$J = (1 slash (2 pi)) times pi sqrt(2 E slash (m omega^2)) sqrt(2 m E) = E slash omega$です。
  ]
]

#answer("in5", [5], kind: [入口テスト], aim: [相空間の面積が保たれることと、抵抗で縮む割合を確かめられること。], back: [#box[第14巻第2・6節]の正準方程式とリウヴィルの定理])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$dot(q) = partial H slash partial p = p$、$dot(p) = -partial H slash partial q = -q^3$で、#h(1.2pt)$partial dot(q) slash partial q = 0$、#h(1.2pt)$partial dot(p) slash partial p = 0$なので和は0です。右辺の偏導関数を並べた行列のトレース（この和）が0なので、相空間の点の集まりの面積が変わらないこと（リウヴィルの定理）を表しています。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$partial dot(q) slash partial q + partial dot(p) slash partial p = 0 + (-0.5) = -0.5$なので、面積は$ee^(-0.5 t)$~倍になります。時間2では$ee^(-1) approx 0.37$~倍です。
  ]
]
