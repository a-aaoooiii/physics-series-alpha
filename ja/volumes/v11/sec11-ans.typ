#import "/template/physics.typ": *

#ans-chapter([第11節　干渉])

#block(breakable:false)[
#answer("s11.1", [11.1], aim: [遠くで強め合う向きと弱め合う向きを、$d sin theta$ と波長の関係から数えること。])[
  #strong[(1)]　強め合う向きは $d sin theta = m lambda$ から $sin theta = m lambda \/ d = m \/ 4$ です。$-1 < sin theta < 1$ なので、$m = 0, plus.minus 1, plus.minus 2, plus.minus 3$ の7つです（$m = plus.minus 4$ は $theta = plus.minus 90 degree$ で、範囲に入りません）。

  #strong[(2)]　弱め合う向きは、$d sin theta = (m + 1 \/ 2) lambda$ を満たす向きです。正面にいちばん近いのは $m = 0$ のときで
  $ sin theta = lambda / (2 d) = 0.50 / 4.0 = 0.125, quad theta approx 7.2 degree $
  です。
]
]

#block(breakable:false)[
#answer("s11.2", [11.2], aim: [強さの違う2つの波の干渉で、強さの最大と最小を求め、平均がそれぞれの強さの和になることを確かめること。])[
  #strong[(1)]　最大は $(sqrt(I_0) + sqrt(4 I_0))^2 = (1 + 2)^2 I_0 = 9 I_0$、最小は $(sqrt(4 I_0) - sqrt(I_0))^2 = I_0$ です。強さの違う波では、完全には打ち消し合いません。

  #strong[(2)]　$I = I_0 + 4 I_0 + 2 sqrt(I_0 times 4 I_0) cos Delta phi = 5 I_0 + 4 I_0 cos Delta phi$ で、$cos Delta phi$ の平均は0なので、平均は $5 I_0$ です。それぞれだけのときの強さの和 $I_0 + 4 I_0$ と等しく、エネルギーは並べかえられているだけです。
]
]

#block(breakable:false)[
#answer("s11.3", [11.3], aim: [交わる2つの平面波の縞の間隔の式を、数値で使うこと。])[
  $lambda \/ (2 sin(alpha \/ 2))$ に $lambda = 0.68$~m、$alpha = 90 degree$ を入れると
  $ 0.68 / (2 sin 45 degree) "m" = 0.68 / sqrt(2) "m" approx 0.48 "m" $
  です。
]
]

#block(breakable:false)[
#answer("s11.4", [11.4], aim: [波源の位相のずれが、強め合う条件をずらすことを見ること。振動数の違う波の重ね合わせが、うなりになり、平均では干渉しないことを確かめること。])[
  #strong[(1)]　正面では道のりの差が0なので、位相の差は、波源の位相のずれ $pi$ だけです。$Delta phi = pi$ なので、弱め合います。強め合う向きと弱め合う向きが、入れかわります。

  #strong[(2)]　干渉の項は、$|omega_1 - omega_2| = 2 pi times 1$~rad/s で振動するので、音は1秒ごとに大きくなったり小さくなったりします（うなり）。長い時間で平均すると、干渉の項は0になり、強さは $I_1 + I_2$ です。
]
]
