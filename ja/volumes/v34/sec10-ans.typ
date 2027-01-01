#import "/template/physics.typ": *

#ans-chapter([第10節　最小2乗法])

#block(breakable:false)[
#answer("s10.1", [10.1], aim: [原点を通る直線の最小2乗法の式で、傾きとそのばらつきを求められること。])[
  #strong[(1)]　$sum x_i^2 = 1 + 4 + 9 = 14$、$sum x_i y_i = 1 times 2.0 + 2 times 4.1 + 3 times 5.9 = 27.9$なので、傾きは$a = 27.9 slash 14 approx 1.99$です。

  #strong[(2)]　$sigma_a = 0.1 slash sqrt(14) approx 0.027$です。
]
]

#block(breakable:false)[
#answer("s10.2", [10.2], aim: [和を計算して、最小2乗法の傾きと切片、そのばらつきを求められること。])[
  #strong[(1)]　$N = 4$、$S_x = 6$、$S_(x x) = 14$、$S_y = 16.0$、$S_(x y) = 0 + 2.9 + 10.2 + 21.0 = 34.1$で、$Delta = 4 times 14 - 6^2 = 20$です。
  $ a = (4 times 34.1 - 6 times 16.0) / 20 = 40.4 / 20 = 2.02, quad b = (14 times 16.0 - 6 times 34.1) / 20 = 19.4 / 20 = 0.97 $
  です。

  #strong[(2)]　$sigma_a = 0.1 sqrt(4 slash 20) approx 0.045$、$sigma_b = 0.1 sqrt(14 slash 20) approx 0.084$です。
]
]

#block(breakable:false)[
#answer("s10.3", [10.3], aim: [最小2乗法の式の性質を示し、変数を取り替えた当てはめで物理量を見積もれること。], back: [第9節ステップ2の誤差の伝播、第2節ステップ3の指数関数])[
  #strong[(1)]　$sum_i x_i = N overline(x)$を使うと
  $ sum_i (x_i - overline(x))^2 = sum_i x_i^2 - 2 overline(x) sum_i x_i + N overline(x)^2 = S_(x x) - N overline(x)^2 $
  です。$N$を掛けると$N S_(x x) - (N overline(x))^2 = N S_(x x) - S_x^2 = Delta$です。2乗の和なので0以上で、0になるのは、すべての$x_i$が$overline(x)$に等しいときだけです。

  #strong[(2)]　$sum_i c_i = 0$、$sum_i c_i^2 = 1 slash Q$（$Q = sum_i (x_i - overline(x))^2$）なので
  $ sum_i (1 / N - overline(x) c_i)^2 = 1 / N - (2 overline(x)) / N sum_i c_i + overline(x)^2 sum_i c_i^2 = 1 / N + overline(x)^2 / Q = (Q + N overline(x)^2) / (N Q) $
  です。(1)から$Q + N overline(x)^2 = S_(x x)$、$N Q = Delta$なので、$sigma_b^2 = sigma^2 S_(x x) slash Delta$です。

  #strong[(3)]　$y = ln n$は、$6.908$、$6.397$、$5.914$、$5.394$です。$t$を$x$として、$N = 4$~点、$S_x = 60$、$S_(x x) = 1400$、$S_y approx 24.612$、$S_(x y) approx 344.05$、$Delta = 4 times 1400 - 60^2 = 2000$なので
  $ a = (4 times 344.05 - 60 times 24.612) / 2000 space "s"^(-1) approx -0.0503 space "s"^(-1) $
  です。$a = -1 slash tau$なので、$tau approx 20$~sです。
]
]
