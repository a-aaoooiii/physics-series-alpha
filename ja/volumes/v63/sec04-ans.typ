#import "/template/physics.typ": *

#ans-chapter([第4節　データの当てはめ])

#answer("s4.1", [4.1], aim: [重みつき平均と不確かさを求め、カイ2#sym.wj;乗と自由度から測定どうしの矛盾を判断し、重みをつける意味を説明できること。], back: [#box[第4節]ステップ2・3・6])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　重みは$1 slash 0.1^2 = 100$、$1 slash 0.2^2 = 25$、$1 slash 0.3^2 approx 11.1$で、和は約136.1です。
  $ hat(mu) = (100 times 10.2 + 25 times 10.5 + 11.1 times 10.0) / 136.1 approx 10.24, quad sigma_mu = 1 / sqrt(136.1) approx 0.09 $
  なので、結果は$10.24 plus.minus 0.09$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　カイ2#sym.wj;乗は
  $ chi^2 & = 100 times (10.2 - 10.24)^2 + 25 times (10.5 - 10.24)^2 + 11.1 times (10.0 - 10.24)^2 \
    & approx 0.16 + 1.69 + 0.64 approx 2.5 $
  です。点は3~つ、当てはめた定数は$mu$の1~つなので、自由度は$nu = 2$です。$chi^2 slash nu approx 1.2$は1に近く、3~つの測定はたがいに矛盾しないといえます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　ふつうの平均は$(10.2 + 10.5 + 10.0) slash 3 approx 10.23$で、その不確かさは誤差の伝播から$sqrt(0.1^2 + 0.2^2 + 0.3^2) slash 3 approx 0.12$です。重みつき平均の0.09より大きいのは、不確かさの大きい測定を精密な測定と同じに数えたからです。結果には、重みつき平均を使います。
  ]
]

#answer("s4.2", [4.2], aim: [尤度から出発して、最尤法を定数の模型と指数分布に使い、カイ2#sym.wj;乗の放物線の幅が平均の不確かさになることを確かめられること。], back: [#box[第4節]ステップ1〜3])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　尤度$L(mu)$は、平均$mu$、標準偏差$sigma$のガウス分布の確率密度を$N$~個かけたものなので、対数をとって$-2$をかけると
  $ -2 ln L = sum_(i = 1)^N (y_i - mu)^2 / sigma^2 + N ln (2 pi sigma^2) $
  です。2~つめの項は$mu$によらないので、$L$を最大にすることは、1~つめの項（$chi^2$）を最小にすることと同じです。$mu$で微分して0とおくと
  $ -2 / sigma^2 sum_(i = 1)^N (y_i - mu) = 0 $
  なので、$hat(mu) = sum y_i slash N = overline(y)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$sum (y_i - mu)^2 = sum (y_i - overline(y))^2 + N (overline(y) - mu)^2$（$sum (y_i - overline(y)) = 0$を使う）なので
  $ chi^2(mu) = chi^2_"最小" + N (mu - overline(y))^2 / sigma^2 $
  です。1だけ大きくなるのは$|mu - overline(y)| = sigma slash sqrt(N)$のときで、平均の不確かさと一致します。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　尤度は$L(tau) = product ee^(-t_i slash tau) slash tau$なので、$ln L = -N ln tau - sum t_i slash tau$です。$tau$で微分して0とおくと、#h(1.2pt)$-N slash tau + sum t_i slash tau^2 = 0$から$hat(tau) = sum t_i slash N$、つまり測った時間の平均です。ガウス分布でなくても、最尤法は使えます。
  ]
]

#answer("s4.3", [4.3], aim: [重みつき最小2乗法で傾きと切片、その不確かさと共分散を求め、カイ2乗で当てはまりを判断し、共分散が予測値の不確かさをどう変えるか説明できること。], back: [#box[第4節]ステップ4〜6])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　重みは$100, 100, 25$で、$S = 225$、$S_x = 150$、$S_(x x) = 200$、$S_y = 520$、$S_(x y) = 550$、$Delta = 225 times 200 - 150^2 = 22500$です。
  $ a = (225 times 550 - 150 times 520) / 22500 approx 2.033, quad b = (200 times 520 - 150 times 550) / 22500 approx 0.956 $
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　定理の式から
  $ sigma_a = sqrt(225 slash 22500) = 0.100, quad sigma_b = sqrt(200 slash 22500) approx 0.094, quad sigma_(a b) approx -0.0067 $
  です。直線の値は$0.956$、$2.989$、$5.022$なので
  $ chi^2 = (0.044 / 0.1)^2 + (-0.089 / 0.1)^2 + (0.178 / 0.2)^2 approx 0.19 + 0.79 + 0.79 approx 1.8 $
  です。自由度は$nu = 3 - 2 = 1$で、$chi^2 slash nu approx 1.8$は、ばらつき$sqrt(2 nu) approx 1.4$を考えると偶然でも起こりうる大きさです。直線の模型と不確かさの見積もりは、どちらも妥当と考えられます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$y = 3 a + b approx 7.06$です。不確かさは
  $ u(y) = sqrt(9 sigma_a^2 + sigma_b^2 + 6 sigma_(a b)) approx sqrt(0.090 + 0.0089 - 0.040) approx 0.24 $
  です。共分散の項を落とすと$sqrt(0.090 + 0.0089) approx 0.31$になり、不確かさを大きく見積もりすぎます。
  ]
]
