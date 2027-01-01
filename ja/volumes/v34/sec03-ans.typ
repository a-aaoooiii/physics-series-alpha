#import "/template/physics.typ": *

#ans-chapter([第3節　期待値と分散])

#block(breakable:false)[
#answer("s3.1", [3.1], aim: [一様分布の期待値と分散を積分で求め、計器の読みの丸めのばらつきに使えること。], back: [第2節ステップ2の確率密度、第1巻第5節の定積分])[
  #strong[(1)]　積分すると
  $ chevron.l X chevron.r = integral_0^L x / L dif x = L / 2, quad chevron.l X^2 chevron.r = integral_0^L x^2 / L dif x = L^2 / 3 $
  です。分散は$sigma^2 = L^2 slash 3 - L^2 slash 4 = L^2 slash 12$、標準偏差は$sigma = L slash sqrt(12) approx 0.29 L$です。

  #strong[(2)]　差は幅$L = 0.01$~Vの区間で一様に分布します。区間をずらしても分散は変わらないので
  $ sigma = (0.01 "V") / sqrt(12) approx 2.9 times 10^(-3) "V" $
  です。表示の刻みの約0.29~倍です。
]
]

#block(breakable:false)[
#answer("s3.2", [3.2], aim: [独立な確率変数の和の期待値と分散を定理で求め、分布から直接求めた値と一致することを確かめること。], back: [第1節ステップ2の確率の割り当て方])[
  #strong[(1)]　サイコロ1つの平均は3.5、分散は$35 slash 12$です。期待値は線形性から、分散は2つが独立なので定理から、足し算で
  $ chevron.l S chevron.r = 3.5 + 3.5 = 7, quad sigma_S^2 = 35 / 12 + 35 / 12 = 35 / 6 approx 5.83 $
  です。

  #strong[(2)]　$S = 2, 3, dots, 12$の確率は、36分の$1, 2, 3, 4, 5, 6, 5, 4, 3, 2, 1$です。
  $ chevron.l S chevron.r = (2 times 1 + 3 times 2 + dots.c + 12 times 1) / 36 = 252 / 36 = 7 $
  $ chevron.l S^2 chevron.r = (4 times 1 + 9 times 2 + dots.c + 144 times 1) / 36 = 1974 / 36 $
  なので、分散は$1974 slash 36 - 49 = 210 slash 36 = 35 slash 6$で、(1)と一致します。
]
]

#block(breakable:false)[
#answer("s3.3", [3.3], aim: [分散の定義の和を一部に制限して、大きくずれる確率の上限を導けること。], back: [第2節ステップ3の指数分布])[
  #strong[(1)]　飛び飛びの値の場合で示します（連続な値では和を積分に置き換えます）。値を$x_i$、その確率を$p_i$と書きます（$k$は問題の正の数なので、和の番号には$i$を使います）。すべての項は0以上なので、$abs(x_i - mu) >= k sigma$となる項だけを残すと、和は小さくなるか、等しいままです。残した項では$(x_i - mu)^2 >= k^2 sigma^2$なので
  $ sigma^2 = sum_i (x_i - mu)^2 p_i >= sum_(abs(x_i - mu) >= k sigma) (x_i - mu)^2 p_i >= k^2 sigma^2 sum_(abs(x_i - mu) >= k sigma) p_i = k^2 sigma^2 P(abs(X - mu) >= k sigma) $
  です。$sigma > 0$なので、両辺を$k^2 sigma^2$で割ると、$P(abs(X - mu) >= k sigma) <= 1 slash k^2$です。

  #strong[(2)]　指数分布では$mu = sigma = tau$です。$T >= 0$なので$T - tau <= -2 tau$にはならず、$abs(T - tau) >= 2 tau$は$T >= 3 tau$と同じです。確率は$upright(e)^(-3) approx 0.050$で、上限$1 slash 4$よりずっと小さくなります。この不等式は、どんな分布でも成り立つ代わりに、ゆるい上限です。
]
]
