#import "/template/physics.typ": *

#ans-chapter([入口テストの解答])

#answer("in1", [1], kind: [入口テスト], aim: [速い電子の運動量と、一様な球の静電エネルギーを、MeVとfmの単位で計算できること。], back: [#box[第30巻第3節]のエネルギー運動量関係と#box[第18巻第3節]の静電エネルギー])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　全エネルギーは$E = 500 + 0.511 = 500.511$~MeVで、$E^2 = (p c)^2 + (m_e c^2)^2$から
  $ p c = sqrt(E^2 - (m_e c^2)^2) approx E - (m_e c^2)^2 / (2 E) approx 500.511 "MeV" - 0.00026 "MeV" $
  です。差は0.26~keVほどで、$E approx p c$は$10^(-6)$ほどの精度で成り立ちます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　一様に帯電した球の静電エネルギーは
  $ U = 3 / 5 Q^2 / (4 pi epsilon_0 R) = 3 / 5 times (8^2 times 1.440) / 3.0 "MeV" med approx 18.4 "MeV" $
  です。
  ]
]

#answer("in2", [2], kind: [入口テスト], aim: [3~次元のフーリエ変換と、ボルン近似による遮蔽されたクーロン力の散乱を計算できること。], back: [#box[第27巻第7節]のフーリエ変換と#box[第44巻第8節]のボルン近似])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$r g(r) = ee^(-r slash a)$なので
  $ tilde(g)(q) = (4 pi) / q integral_0^infinity ee^(-r slash a) sin q r dif r = (4 pi) / q q / (q^2 + 1 slash a^2) = (4 pi) / (q^2 + 1 slash a^2) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$tilde(V) = 4 pi kappa slash (q^2 + 1 slash a^2)$なので、$f = -(2 m kappa slash ℏ^2) slash (q^2 + 1 slash a^2)$で
  $ (dif sigma) / (dif Omega) = abs(f)^2 = ((2 m kappa) / ℏ^2)^2 1 / (q^2 + 1 slash a^2)^2 $
  です。$a -> infinity$では$q^(-4)$に比例し、$q = 2 k sin(theta slash 2)$なので$1 slash sin^4 (theta slash 2)$に比例する、ラザフォードの式と同じ形になります。
  ]
]

#answer("in3", [3], kind: [入口テスト], aim: [有限井戸で束縛状態ができる条件を読み、スピンの合成と排他原理から、同じ粒子2~個のスピンの状態を決められること。], back: [#box[第39巻第3節]の有限井戸、#box[第42巻第5節]のスピンの合成、#box[第44巻第5節]の排他原理])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　中の波数を$k = sqrt(2 m E) slash ℏ$、外で減る速さを$kappa = sqrt(2 m (V_0 - E)) slash ℏ$とすると、条件は$-k cot k a = kappa$です。$xi = k a$、$eta = kappa a$とおくと$xi^2 + eta^2 = R^2$で、$eta = -xi cot xi > 0$には$xi > pi slash 2$が必要ですが、$xi < R$なので、$R < pi slash 2$では解がありません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　2~つのスピンを合わせると、$S = 1$（3~つの状態、入れかえて対称）と$S = 0$（1~つの状態、入れかえて反対称）ができます。同じフェルミ粒子2~個の波動関数は、全体で入れかえて反対称でなければならず、空間が対称なら、スピンは反対称の$S = 0$です。
  ]
]

#answer("in4", [4], kind: [入口テスト], aim: [3~次元調和振動子の準位に現れる$l$と縮退の数を数え、$hat(bold(L)) dot hat(bold(S))$の値を$j$で表せること。], back: [#box[第41巻第8節]の調和振動子と#box[第43巻第5節]のスピン軌道相互作用])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$N = 2$では$l = 2, 0$で、状態の数は$5 + 1 = 6$です（$(N + 1)(N + 2) slash 2 = 6$）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$j = 5 slash 2$と$3 slash 2$です。$hat(bold(L)) dot hat(bold(S)) slash ℏ^2 = [j(j + 1) - l(l + 1) - s(s + 1)] slash 2$なので
  $ j = 5 / 2 : quad (35 slash 4 - 6 - 3 slash 4) / 2 = 1, quad j = 3 / 2 : quad (15 slash 4 - 6 - 3 slash 4) / 2 = -3 / 2 $
  です。
  ]
]

#answer("in5", [5], kind: [入口テスト], aim: [寿命と幅、崩壊の時間の分布、トンネル効果、ボルツマン因子を数で見積もれること。], back: [#box[第44巻第2節]の寿命、#box[第34巻第2節]の指数分布、#box[第43巻第10節]の透過率、#box[第36巻第1節]のボルツマン因子])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　寿命を秒に直して幅を求めます。
  $ ℏ / tau = (6.58 times 10^(-16) "eV·s")/(1.0 times 10^(-12) "s") approx 6.6 times 10^(-4) "eV" $
  崩壊までの時間は確率密度$(1 slash tau) ee^(-t slash tau)$の指数分布に従い、平均は寿命$tau$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$G = sqrt(2 times 938 times 10) times 3.0 slash 197.3 approx 2.08$なので、$ee^(-2 G) approx 0.016$です。指数が$2 G approx 4.2$と大きい厚い障壁なので、この式でおよその大きさが見積もれます（指数が大きくない薄い障壁には使えません。#box[第43巻第10節]）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$ee^(-6.0 slash 1.3) = ee^(-4.6) approx 0.010$です。
  ]
]
