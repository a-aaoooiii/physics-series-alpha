#import "/template/physics.typ": *

#ans-chapter([第4節　共変形のマクスウェル方程式])

#block(breakable:false)[
#answer("s4.1", [4.1], aim: [完全反対称記号の値と不変性を確かめ、双対テンソルの成分を計算できること。])[
  #strong[(1)]　「大きい数が前にある組」を数えます。$1 0 3 2$は$(1, 0)$、$(3, 2)$の2組で$epsilon^(1 0 3 2) = +1$、$3 0 1 2$は$(3, 0)$、$(3, 1)$、$(3, 2)$の3組で$epsilon^(3 0 1 2) = -1$、$2 1 3 0$は$(2, 1)$、$(2, 0)$、$(1, 0)$、$(3, 0)$の4組で$epsilon^(2 1 3 0) = +1$です。

  #strong[(2)]　このブーストは添字1と3を残すので、$epsilon$の1つ目と3つ目の添字が0と2の項だけが残ります。$Lambda^0""_0 Lambda^2""_2 = gamma^2$、$Lambda^0""_2 Lambda^2""_0 = (gamma beta)^2$で、$epsilon^(2 1 0 3) = -1$（組が3つ）なので、$T^(0 1 2 3) = gamma^2 - (gamma beta)^2 = 1$です。

  #strong[(3)]　$mu nu = 2 3$では、$rho sigma$が$0 1$と$1 0$の項だけが残ります。$epsilon^(2 3 0 1)$は「大きい数が前にある組」が4組で$+1$、$epsilon^(2 3 1 0)$は5組で$-1$です。$F_(0 1) = -E_x \/ c$、$F_(1 0) = E_x \/ c$なので
  $ tilde(F)^(2 3) = 1 / 2 (epsilon^(2 3 0 1) F_(0 1) + epsilon^(2 3 1 0) F_(1 0)) = 1 / 2 (-E_x / c - E_x / c) = -E_x / c $
  です。
]
]

#block(breakable:false)[
#answer("s4.2", [4.2], aim: [残りの2本の式を、双対テンソルを使わない3つの添字の形でも書けることを確かめること。])[
  #strong[(1)]　代入すると
  $ G_(lambda mu nu) = partial_lambda (partial_mu A_nu - partial_nu A_mu) + partial_mu (partial_nu A_lambda - partial_lambda A_nu) + partial_nu (partial_lambda A_mu - partial_mu A_lambda) $
  です。偏微分の順序交換から$partial_lambda partial_mu A_nu = partial_mu partial_lambda A_nu$などが成り立つので、6つの項は2つずつ打ち消しあい、$G_(lambda mu nu) = 0$です。

  #strong[(2)]　$F_(i j) = F^(i j)$なので、$F_(2 3) = B_x$、$F_(3 1) = B_y$、$F_(1 2) = B_z$です。$(1, 2, 3)$では
  $ G_(1 2 3) = (partial B_x) / (partial x) + (partial B_y) / (partial y) + (partial B_z) / (partial z) = op("div") bold(B) $
  です。$(0, 1, 2)$では、$F_(2 0) = E_y \/ c$、$F_(0 1) = -E_x \/ c$から
  $ G_(0 1 2) = 1 / c (partial B_z) / (partial t) + 1 / c (partial E_y) / (partial x) - 1 / c (partial E_x) / (partial y) = 1 / c ((partial B_z) / (partial t) + (op("rot") bold(E))_z) $
  で、$G_(0 1 2) = 0$はファラデーの法則の$z$成分です。
]
]

#block(breakable:false)[
#answer("s4.3", [4.3], aim: [共変形の2本の式の成分から、平面電磁波の条件を導けること。])[
  #strong[(1)]　$F^(2 0) = -E_y \/ c$、$F^(2 3) = B_x$で、$F^(2 1) = -B_z = 0$です。
  $ partial_nu F^(2 nu) = 1 / c (partial) / (partial t) (-E_y / c) + (partial B_x) / (partial z) = -((E_0 omega) / c^2 + B_0 k) sin(k z - omega t) = 0 $
  から$B_0 = -E_0 omega \/ (c^2 k)$です。また、$tilde(F)^(0 1) = B_x$、$tilde(F)^(3 1) = -E_y \/ c$で、$tilde(F)^(2 1) = E_z \/ c = 0$です。
  $ partial_mu tilde(F)^(mu 1) = 1 / c (partial B_x) / (partial t) + (partial) / (partial z) (-E_y / c) = 1 / c (B_0 omega + E_0 k) sin(k z - omega t) = 0 $
  から$B_0 = -E_0 k \/ omega$です。2つの$B_0$が等しいので$omega^2 = c^2 k^2$、$omega > 0$、$k > 0$から$omega = c k$で、$B_0 = -E_0 \/ c$です。

  #strong[(2)]　$B_0 = -(30 \/ (3.0 times 10^8))$~T $= -1.0 times 10^(-7)$~Tです。$bold(E)$が$bold(e)_y$、$bold(B)$が$-bold(e)_x$の向きのとき、$bold(E) times bold(B)$は$bold(e)_y times (-bold(e)_x) = bold(e)_z$の向きなので、$+z$の向きに進みます（位相$k z - omega t$からも同じです）。
]
]
