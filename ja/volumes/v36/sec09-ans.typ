#import "/template/physics.typ": *

#ans-chapter([第9節　グランドカノニカル分布])

#block(breakable:false)[
#answer("s9.1", [9.1], aim: [1~つの状態に入る粒子の数を大分配関数で求め、粒子数の制限がどの条件で平均を変えるかを見分けられること。], back: [第2巻第5節の等比級数（入口テスト5）])[
  粒子が$N$~個入った微視状態の$ee^(-beta (E - mu N))$は$ee^(-beta N (epsilon - mu)) = x^(-N)$です。

  #strong[(1)]　$N = 0$、1の2~項なので、$Xi = 1 + 1 slash x$です。平均は、確率で重みをつけて
  $ chevron.l N chevron.r = (0 times 1 + 1 times 1 slash x) / (1 + 1 slash x) = 1 / (x + 1) $
  です。

  #strong[(2)]　$mu < epsilon$なので$1 slash x < 1$で、等比級数の和は
  $ Xi = sum_(N = 0)^infinity x^(-N) = 1 / (1 - 1 slash x) = x / (x - 1) $
  です。$ln Xi = -ln (1 - ee^(-beta (epsilon - mu)))$を$mu$で微分すると
  $ chevron.l N chevron.r = k_"B" T (partial ln Xi) / (partial mu) = ee^(-beta (epsilon - mu)) / (1 - ee^(-beta (epsilon - mu))) = 1 / (x - 1) $
  です。

  #strong[(3)]　$x = 2$では、(1)が$1 slash 3 approx 0.33$、(2)が$1$、$1 slash x = 0.50$で、大きく違います。$x = 20$では、(1)が$1 slash 21 approx 0.048$、(2)が$1 slash 19 approx 0.053$、$1 slash x = 0.050$で、ほぼ一致します。$chevron.l N chevron.r$が1よりずっと小さいときは、2~個以上入る確率が小さいので、粒子数に制限があっても平均はほとんど変わらず、どれもボルツマン因子$1 slash x$に近づきます。
]
]

#block(breakable:false)[
#answer("s9.2", [9.2], aim: [理想気体の小さな部分の分子の数がポアソン分布にしたがうことを使って、ゆらぎと確率を数で求め、$P V = k_"B" T ln Xi$から圧力を求められること。], back: [第34巻第5節のポアソン分布（入口テスト1）])[
  #strong[(1)]　ポアソン分布の標準偏差は$sqrt(chevron.l N chevron.r)$なので、$1 slash sqrt(chevron.l N chevron.r) = 0.01$から$chevron.l N chevron.r = 1.0 times 10^4$です。体積は
  $ V = (1.0 times 10^4) / (2.45 times 10^25) space "m"^3 approx 4.1 times 10^(-22) space "m"^3 $
  で、1~辺は$(4.1 times 10^(-22))^(1 slash 3)$~m $approx 7.4 times 10^(-8)$~m、つまり約74~nmです。

  #strong[(2)]　体積は$(3.0 times 10^(-9))^3 space "m"^3 = 2.7 times 10^(-26) space "m"^3$なので
  $ chevron.l N chevron.r = 2.45 times 10^25 times 2.7 times 10^(-26) approx 0.66 $
  です。ポアソン分布から
  $ P(0) = ee^(-0.66) approx 0.52, quad P(1) = 0.66 times ee^(-0.66) approx 0.34 $
  で、2~つ以上ある確率は$1 - 0.52 - 0.34 = 0.14$です。

  #strong[(3)]　理想気体では$Xi = exp(chevron.l N chevron.r)$です。対数を取れば(1)から$ln Xi=1.0 times 10^4$です。体積も(1)の値を使うと
  $ P=frac(k_"B" T ln Xi,V) approx frac(4.14 times 10^(-21) times 1.0 times 10^4,4.1 times 10^(-22)) "Pa" approx 1.0 times 10^5 "Pa" $
  です。立方体の内外で数密度と温度が等しいため、もとの空気の圧力と一致します。
]
]

#pagebreak(weak:true)
#answer("s9.3", [9.3], aim: [席についた分子の数のゆらぎを大分配関数から確かめ、温度による$P_0$の変化を見積もれること。席1~つの重みを浴の展開から導けること。])[
  #strong[(1)]　席1~つについては$chevron.l N chevron.r = theta = 1 slash (y + 1)$、$y = ee^(-beta (epsilon_0 + mu))$です。$partial y slash partial mu = -beta y$なので
  $ k_"B" T (partial theta) / (partial mu) = k_"B" T (beta y) / (y + 1)^2 = 1 / (y + 1) times y / (y + 1) = theta (1 - theta) $
  です。$N$は0か1なので$N^2 = N$で、$chevron.l N^2 chevron.r - chevron.l N chevron.r^2 = theta - theta^2$と直接計算しても同じです。

  #strong[(2)]　$P_0$は$T^(5 slash 2) ee^(-epsilon_0 slash (k_"B" T))$に比例します。指数の中の$epsilon_0 slash k_"B"$は
  $ epsilon_0 / k_"B" = (0.50 times 1.602 times 10^(-19)) / (1.381 times 10^(-23)) "K" approx 5.80 times 10^3 "K" $
  なので
  $ (P_0 (400 "K")) / (P_0 (300 "K")) = (400 / 300)^(5 slash 2) exp(5.80 times 10^3 (1 / 300 - 1 / 400)) approx 2.05 times ee^(4.83) approx 2.6 times 10^2 $
  です。$P_0 approx 2.4 times 10^3 times 2.6 times 10^2$~Pa $approx 6.2 times 10^5$~Paなので
  $ theta = (1.0 times 10^3) / (1.0 times 10^3 + 6.2 times 10^5) approx 1.6 times 10^(-3) $
  です。席が埋まる割合は300~Kでの0.29から約0.0016まで下がります。真空の装置を使う前に全体を温め、壁についた分子を追い出すのは、このためです。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　分子が席につくと、浴の分子は1~つ減り、ついた分子のエネルギーは$-epsilon_0$なので、浴のエネルギーは$epsilon_0$だけ増えます（全体は一定）。ステップ2と同じく、浴の状態数の対数を1次まで展開すると、エネルギーが$epsilon_0$増える分で$epsilon_0 slash (k_"B" T)$、粒子が1~つ減る分で$mu slash (k_"B" T)$だけ大きくなるので、比は$ee^(beta (epsilon_0 + mu))$です。ステップ6の$xi$の第2項は、この比です。
  ]
]
