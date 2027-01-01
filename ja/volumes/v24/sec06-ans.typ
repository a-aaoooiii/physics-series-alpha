#import "/template/physics.typ": *

#ans-chapter([第6節　回折格子])

#block(breakable:false)[
#answer("s6.1", [6.1], aim: [$abs(sin theta) <= 1$ から現れる次数を決め、$d sin theta = m lambda$ で向きを求めること。])[
  $d = 1 \/ 500$~mm $= 2.0$~μm です。$abs(sin theta) = abs(m) lambda \/ d <= 1$ から $abs(m) <= d \/ lambda = 2.0 \/ 0.60 approx 3.3$ なので、現れる次数は $m = 0, plus.minus 1, plus.minus 2, plus.minus 3$ です。向きは
  $ sin theta = m lambda / d = 0.30 times m $
  から、$m = 1$ で $sin theta = 0.30$、$theta approx 17.5 degree$、$m = 2$ で $sin theta = 0.60$、$theta approx 36.9 degree$、$m = 3$ で $sin theta = 0.90$、$theta approx 64.2 degree$ です。負の次数は、反対側の同じ角に現れます。
]
]

#block(breakable:false)[
#answer("s6.2", [6.2], aim: [$N$ 本のスリットの強度の式から、0の位置と、主な明るい線のあいだの弱い山の高さを求めること。])[
  #strong[(1)]　$abs(S)^2 = sin^2 (3 phi \/ 2) \/ sin^2 (phi \/ 2)$ が0になるのは、$3 phi \/ 2$ が $pi$ の整数倍で、$phi \/ 2$ は $pi$ の整数倍でないときです。$0 < phi < 2 pi$ では $phi = 2 pi \/ 3$ と $4 pi \/ 3$ です。$phi = 2 pi d sin theta \/ lambda$ なので
  $ (d sin theta) / lambda = 1 / 3, quad 2 / 3 $
  の向きです。0が $N - 1 = 2$ 個あります。

  #strong[(2)]　$phi = pi$ では
  $ abs(S)^2 = (sin^2 (3 pi \/ 2)) / (sin^2 (pi \/ 2)) = 1 / 1 = 1 $
  です。主な明るい線では $abs(S)^2 = N^2 = 9$ なので、9分の1です（スリットの幅による $(sin beta \/ beta)^2$ の違いは、細いスリットなので考えません）。
]
]

#block(breakable:false)[
#answer("s6.3", [6.3], aim: [レイリーの条件の角から見分けられる距離を求め、分解能 $m N$ から必要な本数と幅を求めること。])[
  #strong[(1)]　見分けられる最も小さい角は
  $ alpha_"min" = (1.22 times 5.5 times 10^(-7)) / (4 times 10^(-3)) approx 1.7 times 10^(-4) "rad" $
  です。距離 $L$ のところで2つのライトが見こむ角は $1.2 \/ L$ なので、$1.2 \/ L >= alpha_"min"$ から
  $ L <= 1.2 / (1.7 times 10^(-4)) approx 7 times 10^3 "m" $
  で、約 7 km まで見分けられます（実際には、目の網膜のつくりや空気のゆらぎで、これより近くなります）。

  #strong[(2)]　1次で必要な本数は $N>=589.0 \/ (589.6-589.0) approx 981.67$ です。整数に切り上げて982本です。1~mmあたり300本なので、照らす幅は $982 \/ 300 approx 3.27$~mmです。約3.3~mm照らせば足ります。
]
]
