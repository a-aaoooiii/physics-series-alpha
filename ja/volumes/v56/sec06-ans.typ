#import "/template/physics.typ": *

#ans-chapter([第6節　放射能と崩壊の法則])

#answer("s6.1", [6.1], aim: [崩壊の確率が年齢によらないことを条件付き確率で確かめ、半減期から寿命と残る割合を求め、数えた数のゆらぎから誤差を見積もれること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　時刻$t_0$まで残る確率は$ee^(-lambda t_0)$です。時刻$t_0 + t$まで残る確率は$ee^(-lambda (t_0 + t))$です。$t_0$まで残ったという条件のもとで$t_0 + t$まで残る確率は
  $ (ee^(-lambda (t_0 + t))) / (ee^(-lambda t_0)) = ee^(-lambda t) $
  で、$t_0$によりません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　寿命は$tau = T_(1 slash 2) slash (ln 2) approx 8.02 slash 0.693 approx 11.6$~日です。$2^(-30 slash 8.02) = 2^(-3.74) approx 0.075$なので、約7.5%が残ります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　1~秒あたりの数は$(400 plus.minus 20) slash (100 "s") = (4.0 plus.minus 0.2) space "s"^(-1)$です。#h(1.2pt)$plus.minus 20$は、数えた数の標準偏差$sqrt(400) = 20$~個です。
  ]
]

#answer("s6.2", [6.2], aim: [原子核の数と半減期から放射能を求め、身近な放射能の大きさと、放射能から年数を出す計算ができること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　原子核の数と崩壊定数は
  $ N = (6.022 times 10^(23)) / 238 approx 2.53 times 10^(21), quad lambda = 0.693 / (4.47 times 10^9 times 3.156 times 10^7 "s") approx 4.91 times 10^(-18) space "s"^(-1) $
  なので、$A = lambda N approx 1.24 times 10^4$~Bqです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　カリウム40の原子の数は
  $ N = 140 / 39.1 times 6.022 times 10^(23) times 1.17 times 10^(-4) approx 2.52 times 10^(20) $
  で、崩壊定数は
  $ lambda = 0.693 / (1.25 times 10^9 times 3.156 times 10^7 "s") approx 1.76 times 10^(-17) space "s"^(-1) $
  なので、$A approx 4.4 times 10^3$~Bqです。体の中では、1~秒に4000~回以上の崩壊が起きています。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　炭素1~gの中の炭素14の数は$(1 slash 12.0) times 6.022 times 10^(23) times 1.2 times 10^(-12) approx 6.0 times 10^(10)$、$lambda = 0.693 slash (5730 times 3.156 times 10^7 "s") approx 3.83 times 10^(-12) space "s"^(-1)$なので、$A approx 0.23$~Bqです。木の年数は
  $ t = (5730 med "年") / (ln 2) ln 0.23 / 0.10 approx 8267 med "年" med times 0.833 approx 6.9 times 10^3 med "年" $
  です。
  ]
]

#answer("s6.3", [6.3], aim: [つながった崩壊の式を積分因子で解き、放射平衡で放射能の比がどう決まるかを確かめ、平衡に近づく時間を見積もれること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$dif N_2 slash upright(d) t + lambda_2 N_2 = lambda_1 N_1 (0) ee^(-lambda_1 t)$の両辺に$ee^(lambda_2 t)$をかけると、左辺は積の微分になり
  $ dif / (dif t) (ee^(lambda_2 t) N_2) = lambda_1 N_1 (0) ee^((lambda_2 - lambda_1) t) $
  です。$0$から$t$まで積分し、$N_2 (0) = 0$を使うと、$ee^(lambda_2 t) N_2 = lambda_1 N_1 (0) (ee^((lambda_2 - lambda_1) t) - 1) slash (lambda_2 - lambda_1)$です。両辺に$ee^(-lambda_2 t)$をかけると、ステップ6の式になります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$A_1 = lambda_1 N_1 (0) ee^(-lambda_1 t)$でわると
  $ A_2 / A_1 = lambda_2 / (lambda_2 - lambda_1) (1 - ee^(-(lambda_2 - lambda_1) t)) $
  で、$lambda_2 > lambda_1$なら$t -> infinity$で$lambda_2 slash (lambda_2 - lambda_1)$に近づきます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$lambda_1 -> 0$とすると$A_2 slash A_1 = 1 - ee^(-lambda_2 t)$です。これが0.9になるのは$ee^(-lambda_2 t) = 0.1$、つまり$t = (ln 10) slash lambda_2 = 3.82 med "日" med times (ln 10) slash (ln 2) approx 12.7$~日後です。
  ]
]
