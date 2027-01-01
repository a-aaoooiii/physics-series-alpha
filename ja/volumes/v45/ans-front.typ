#import "/template/physics.typ": *

#ans-chapter([入口テストの解答])

#answer("in1", [1], kind: [入口テスト], aim: [2~つの状態の系の分配関数とエネルギーの平均、等比級数の和、大分配関数から粒子の数の平均を出す式を使えること。], back: [#box[第2巻]#box[第5節]（等比級数）、#box[第36巻]#box[第1・2・9節]（カノニカル分布、分配関数、大分配関数）。この巻では#box[第1・2・5・7・9・10・12節]で使います。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$Z = 1 + ee^(-beta epsilon)$です。エネルギーの平均は
  $ chevron.l E chevron.r = (0 times 1 + epsilon ee^(-beta epsilon)) / Z = (epsilon ee^(-beta epsilon)) / (1 + ee^(-beta epsilon)) = epsilon / (ee^(beta epsilon) + 1) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$sum_(n = 0)^infinity x^n = 1 slash (1 - x)$です。両辺を$x$で微分すると$sum n x^(n - 1) = 1 slash (1 - x)^2$なので、$x$をかけて$sum n x^n = x slash (1 - x)^2$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　粒子の数が$N$となる確率は$ee^(beta mu N) Z_N slash Xi$なので、$chevron.l N chevron.r = sum_N N ee^(beta mu N) Z_N slash Xi$です。一方、#h(1.2pt)$partial Xi slash partial mu = sum_N beta N ee^(beta mu N) Z_N$なので
  $ k_"B" T (partial ln Xi) / (partial mu) = 1 / (beta Xi) (partial Xi) / (partial mu) = (sum_N N ee^(beta mu N) Z_N) / Xi = chevron.l N chevron.r $
  です。
  ]
]

#answer("in2", [2], kind: [入口テスト], aim: [量子調和振動子の分配関数とエネルギーの平均を求め、高温で等分配則に戻ることと、理想気体のエネルギーの平均と$N!$で割る理由を確かめられること。], back: [#box[第39巻]#box[第5節]（量子調和振動子）、#box[第36巻]#box[第5節]（調和振動子の分配関数、等分配則）、#box[第36巻]#box[第3節]（理想気体の分配関数）、#box[第35巻]#box[第7節]（$N!$で割る理由）。この巻では#box[第1・8・10〜12節]で使います。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　等比級数の和で
  $ Z = sum_(n = 0)^infinity ee^(-beta (n + 1 slash 2) ℏ omega) = ee^(-beta ℏ omega slash 2) sum_(n = 0)^infinity (ee^(-beta ℏ omega))^n = (ee^(-beta ℏ omega slash 2)) / (1 - ee^(-beta ℏ omega)) $
  です（$beta = 1 slash (k_"B" T)$）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$ln Z = -beta ℏ omega slash 2 - ln(1 - ee^(-beta ℏ omega))$なので
  $ chevron.l E chevron.r = -(partial ln Z) / (partial beta) = (ℏ omega) / 2 + (ℏ omega) / (ee^(beta ℏ omega) - 1) $
  です。高温では$y = beta ℏ omega$が小さいので、$ee^y - 1$は$y (1 + y slash 2)$で近似できます。第2~項は
  $ (ℏ omega) / y (1 - y / 2) = k_"B" T - (ℏ omega) / 2 $
  になり、第1~項と合わせて$chevron.l E chevron.r approx k_"B" T$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$ln z$は、$(3 slash 2) ln T$に$T$によらない項を足したものなので
  $ chevron.l E chevron.r = k_"B" T^2 times 3 / (2 T) = 3 / 2 k_"B" T $
  です。粒子がまばらな古典極限では、番号をつけて数えた$z^N$は、粒子を入れかえただけの同じ状態を$N!$~回ずつ数えているので、$N!$で割ります（割らないと、エントロピーが示量性をもちません）。
  ]
]

#answer("in3", [3], kind: [入口テスト], aim: [ガンマ関数、部分積分、球座標を使って、この巻に出てくる形の積分を計算できること。], back: [#box[第10巻]#box[第7節]（ガンマ関数）、#box[第1巻]#box[第6節]（部分積分）、#box[第5巻]#box[第7節]（球座標）。この巻では#box[第3・5・7〜9・12節]で使います。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$integral_0^infinity x^(1 slash 2) ee^(-x) dif x = Gamma(3 slash 2) = (1 slash 2) Gamma(1 slash 2) = sqrt(pi) slash 2 approx 0.886$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$I_j=integral_0^infinity x^j ee^(-x) dif x$とおきます。$j>0$なら、下端では$x^j$が0になり、上端では指数関数の減少がべきの増加を上回るので、境界の項は両端で0です。部分積分で
  $ integral_0^infinity x^3 ee^(-x) dif x = [-x^3 ee^(-x)]_0^infinity + 3 integral_0^infinity x^2 ee^(-x) dif x = 3 integral_0^infinity x^2 ee^(-x) dif x $
  です。一般に$I_j=j I_(j-1)$で、$I_0=1$から$I_1=1$、$I_2=2$、$I_3=6$と順に求まります。途中の積分を書くと、#h(1.2pt)$integral_0^infinity x^2 ee^(-x) dif x = 2 integral_0^infinity x ee^(-x) dif x = 2$なので、全体は$3 times 2 = 6$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　半径$k$を固定すると、角度を変えても$f(k)$は変わりません。角度の範囲は
  $ 0 <= theta <= pi, quad 0 <= phi < 2 pi $
  です。極角については$integral_0^pi sin theta dif theta = [-cos theta]_0^pi = 2$です。球座標の体積要素は$dif^3 k = k^2 sin theta dif k dif theta dif phi$です。$f$は$k$だけで決まるので、角度の積分$integral_0^(2 pi) dif phi integral_0^pi sin theta dif theta = 2 pi times 2 = 4 pi$を先にすると、$4 pi integral_0^infinity f(k) k^2 dif k$です。
  ]
]

#answer("in4", [4], kind: [入口テスト], aim: [3~次元の箱の準位と縮退、同種粒子の入れかえの対称性、ド・ブロイ波長を使えること。], back: [#box[第41巻]#box[第1節]（3~次元の箱）、#box[第44巻]#box[第4・5節]（同種粒子、パウリの排他原理）、#box[第38巻]#box[第1節]（ド・ブロイ波長）。この巻では#box[第1・3・12節]で使います。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$n_x$、$n_y$、$n_z$を正の整数として
  $ E = (pi^2 ℏ^2) / (2 m L^2) (n_x^2 + n_y^2 + n_z^2) $
  です。いちばん低い準位は$(1, 1, 1)$だけで、縮退の数は1です。2~番めは$n_x^2 + n_y^2 + n_z^2 = 6$の$(2, 1, 1)$、$(1, 2, 1)$、$(1, 1, 2)$で、縮退の数は3です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　フェルミ粒子の状態は、入れかえで符号が変わります。2~つが同じ状態$phi$に入ると、$phi(x_1) phi(x_2) - phi(x_2) phi(x_1) = 0$になって状態がないので、入れません（パウリの排他原理）。ボース粒子の状態は入れかえで変わらないので、$phi(x_1) phi(x_2)$でよく、いくつでも入れます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　運動量と波長は
  $ p = sqrt(2 m E) approx 5.40 times 10^(-25) "kg·m/s", quad lambda = h / p = (6.63 times 10^(-34)) / (5.40 times 10^(-25)) "m" approx 1.23 times 10^(-9) "m" $
  です（$2 m E = 2 times 9.11 times 10^(-31) times 1.60 times 10^(-19)$）。
  ]
]

#answer("in5", [5], kind: [入口テスト], aim: [熱力学の基本関係式から圧力を読み、球殻の定理と、相対論的なエネルギーの近似を使えること。], back: [#box[第32巻]#box[第10節]（熱力学の基本関係式）、#box[第6巻]#box[第1・2節]（球殻の定理、重力ポテンシャルエネルギー）、#box[第30巻]#box[第3節]（エネルギー運動量関係）。この巻では#box[第6節]で使います。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$S$と$N$を変えないとき$dif U = -P dif V$なので、$P = -(partial U slash partial V)_(S, N)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　球殻の定理から、球の外（表面も含む）では、質量$M$が中心に集まっているとみなせるので、$U = -G M m slash R$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$E = sqrt((p c)^2 + (m c^2)^2)$です。$p >> m c$では$E approx p c$です。$p << m c$では
  $ E = m c^2 sqrt(1 + (p / (m c))^2) approx m c^2 + p^2 / (2 m) $
  です。
  ]
]
