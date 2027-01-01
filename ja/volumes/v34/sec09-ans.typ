#import "/template/physics.typ": *

#ans-chapter([第9節　誤差の伝播])

#block(breakable:false)[
#answer("s9.1", [9.1], aim: [共分散を含めて、和と差の分散を求められること。])[
  #strong[(1)]　$sigma_(X plus.minus Y)^2 = sigma_X^2 + sigma_Y^2 plus.minus 2 sigma_(X Y)$で、独立なら$sigma_(X Y) = 0$なので、どちらも$sqrt(9 + 16) = 5$です。

  #strong[(2)]　$sigma_(X Y) = rho sigma_X sigma_Y = 0.5 times 3 times 4 = 6$なので
  $ sigma_(X + Y) = sqrt(9 + 16 + 12) = sqrt(37) approx 6.1, quad sigma_(X - Y) = sqrt(9 + 16 - 12) = sqrt(13) approx 3.6 $
  です。正の相関があると、和ではずれがそろって大きくなり、差では打ち消し合って小さくなります。
]
]

#block(breakable:false)[
#answer("s9.2", [9.2], aim: [積とべきの形の量に、誤差の伝播の割合の式を使い、どの量のばらつきが大きく伝わるかを判断できること。])[
  #strong[(1)]　$K = 2.00 times 3.00^2 slash 2 = 9.00$~Jです。$K = (1 slash 2) m^1 v^2$なので、割合の式で
  $ sigma_K / K approx sqrt((0.02 / 2.00)^2 + (2 times 0.06 / 3.00)^2) = sqrt(1.0 times 10^(-4) + 1.6 times 10^(-3)) approx 0.041 $
  です。$sigma_K approx 0.37$~Jで、$K = 9.0 plus.minus 0.4$~Jです。

  #strong[(2)]　平方根の中の項は、$m$が$1.0 times 10^(-4)$、$v$が$1.6 times 10^(-3)$で、$v$のほうが16~倍大きくなっています。$v$は2乗で入り、相対的なばらつきも大きいからです。
]
]

#block(breakable:false)[
#answer("s9.3", [9.3], aim: [測った値の平均からのずれの2乗の和の期待値が、$N - 1$~倍の分散になることを示せること。], back: [第3節ステップ2の期待値の線形性])[
  #strong[(1)]　$x_i - overline(x) = (x_i - mu) - (overline(x) - mu)$を2乗して足すと
  $ sum_i (x_i - overline(x))^2 = sum_i (x_i - mu)^2 - 2 (overline(x) - mu) sum_i (x_i - mu) + N (overline(x) - mu)^2 $
  です。$sum_i (x_i - mu) = N (overline(x) - mu)$なので、真ん中の項は$-2 N (overline(x) - mu)^2$で、合わせると求める式になります。

  #strong[(2)]　$chevron.l (x_i - mu)^2 chevron.r = sigma^2$で、ステップ3から$chevron.l (overline(x) - mu)^2 chevron.r = sigma^2 slash N$です。よって
  $ chevron.l sum_i (x_i - overline(x))^2 chevron.r = N sigma^2 - N times sigma^2 / N = (N - 1) sigma^2 $
  です。$overline(x)$は測った値に近づくように決まるので、$mu$からのずれより少し小さく出ます。その分を補うために、$N$ではなく$N - 1$で割って$sigma^2$を見積もります。
]
]
