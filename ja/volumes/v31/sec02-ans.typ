#import "/template/physics.typ": *

#ans-chapter([第2節　4元ポテンシャル])

#block(breakable:false)[
#answer("s2.1", [2.1], aim: [ゲージ変換を4元ベクトルの形で書き、ローレンツゲージを保つ条件を求められること。], back: [第21巻第7節のゲージ変換])[
  #strong[(1)]　$partial^0 = -(1 \/ c) partial \/ partial t$、$partial^i = partial \/ partial x^i$なので
  $ A'^0 = phi / c - 1 / c (partial chi) / (partial t), quad bold(A)' = bold(A) + nabla chi $
  です。時間成分に$c$をかけると$phi' = phi - partial chi \/ partial t$で、第21巻のゲージ変換と同じです。

  #strong[(2)]　$partial_mu A'^mu = partial_mu A^mu + partial_mu partial^mu chi = partial_mu A^mu + square chi$です。$partial_mu A^mu = 0$のとき、$partial_mu A'^mu = 0$となるのは$square chi = 0$、つまり$chi$が波動方程式を満たすときです。
]
]

#block(breakable:false)[
#answer("s2.2", [2.2], aim: [4元ポテンシャルから平面電磁波を作り、電場と磁場の向きを読みとれること。], back: [第21巻第6節のポテンシャルと電磁場])[
  #strong[(1)]　$A^mu$は$y$成分だけで、$y$によらないので、$partial_mu A^mu = partial A_y \/ partial y = 0$で、ローレンツゲージの条件はいつも満たされます。$square A_y = (-k^2 + omega^2 \/ c^2) A_y = 0$から、$omega = c k$です。

  #strong[(2)]　$phi = 0$なので
  $ bold(E) = -(partial bold(A)) / (partial t) = -A_0 omega sin(k z - omega t) bold(e)_y, quad bold(B) = op("rot") bold(A) = -(partial A_y) / (partial z) bold(e)_x = A_0 k sin(k z - omega t) bold(e)_x $
  です。$bold(E) times bold(B)$は$(-bold(e)_y) times bold(e)_x = bold(e)_z$の向きなので、$+z$の向きに進み、電場が$y$の向きに振動する直線偏光の平面電磁波です。

  $abs(bold(B)) = abs(bold(E)) \/ c$も成り立ちます。
]
]

#block(breakable:false)[
#answer("s2.3", [2.3], aim: [動く点電荷の4元ポテンシャルの空間成分を求め、遅いときにクーロンポテンシャルへ戻ることを確かめること。])[
  #strong[(1)]　#study-ref("read-3")[解説例「動く電荷のまわりのポテンシャル」]の式から$phi(0, 1.0 "m", 0) = 1.25 times 9.0$~V $= 11.25$~Vです。$V \/ c^2 = beta \/ c$なので
  $ A_x = V / c^2 phi = (0.60 times 11.25) / (3.0 times 10^8) "T" dot "m" = 2.25 times 10^(-8) "T" dot "m" $
  で、2桁に丸めると$2.3 times 10^(-8)$~T·mです。$A_y = A_z = 0$です。#study-ref("read-3")[解説例「動く電荷のまわりのポテンシャル」]の丸めた値11~Vを使うと$2.2 times 10^(-8)$~T·mになりますが、違いは丸め方だけです。

  #strong[(2)]　$beta -> 0$では$gamma -> 1$なので
  $ phi -> q / (4 pi epsilon_0 sqrt((x - V t)^2 + y^2 + z^2)) $
  で、そのときの電荷の位置$(V t, 0, 0)$を中心とする、クーロンポテンシャルに戻ります。
]
]
