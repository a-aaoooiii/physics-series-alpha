#import "/template/physics.typ": *

#ans-chapter([第6節　不変間隔])

#block(breakable:false)[
#answer("s6.1", [6.1], aim: [不変間隔を計算し、ローレンツ変換しても変わらないことと、固有時との関係を数で確かめること。])[
  #strong[(1)]　$Delta s^2 = -(5.0)^2 + (3.0)^2 = -16 space "m"^2$で、負なので時間的な間隔です。

  #strong[(2)]　$gamma = 1.25$で
  $ c t' = 1.25 (5.0 - 0.60 times 3.0) "m" = 4.0 "m", quad x' = 1.25 (3.0 - 0.60 times 5.0) "m" = 0 $
  です。$Delta bold(X)'^upright(T) eta Delta bold(X)' = -(4.0)^2 + 0^2 = -16 space "m"^2$で、同じです。$x' = 0$なので、S′ではPは原点O′で起きています。

  #strong[(3)]　OからPまで一定の速度で動く時計は、S′のO′に止まっています。固有時は
  $ c Delta tau = sqrt(-Delta s^2) = sqrt(16) "m" = 4.0 "m", quad Delta tau = (4.0 "m") / (3.0 times 10^8 "m/s") approx 1.3 times 10^(-8) "s" $
  です。
]
]

#block(breakable:false)[
#answer("s6.2", [6.2], aim: [空間的な間隔の2つのできごとが同時になる慣性系を見つけ、その系での距離を不変間隔から求められること。])[
  #strong[(1)]　$c Delta t' = gamma (c Delta t - beta Delta x) = 0$から、$beta = c Delta t \/ Delta x = 2.0 \/ 5.0 = 0.40$です。

  #strong[(2)]　その系では$c Delta t' = 0$なので、$Delta s^2 = Delta x'^2$です。$Delta s^2 = -(2.0)^2 + (5.0)^2 = 21 space "m"^2$から、距離は$sqrt(21) "m" approx 4.6$~mです。
]
]

#block(breakable:false)[
#answer("s6.3", [6.3], aim: [世界線ごとに固有時を足し合わせ、双子の旅の年数を求められること。])[
  #strong[(1)]　地球の系では、行きと帰りに$3 \/ 0.60 = 5$年ずつかかるので、Aは10年です。Bは$sqrt(1 - 0.36) = 0.80$倍で8年です。

  #strong[(2)]　Aは$5 + 1 + 5 = 11$年です。Bは、動いているあいだの$10 times 0.60 = 6$年に、星に止まっていた1年（地球の系に止まっているので、時計は地球と同じに進む）を足して7年です。
]
]
