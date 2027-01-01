#import "/template/physics.typ": *

#ans-chapter([第5節　相対論的な運動方程式])

#block(breakable:false)[
#answer("s5.1", [5.1], aim: [運動方程式から加速度の式を導き、力と加速度の向きのずれを示せること。], back: [#sec-link(3,[第3節ステップ2・3])の仕事率と速度])[
  #strong[(1)]　$bold(p) = E bold(u) \/ c^2$を時間で微分すると
  $ (dif bold(p)) / (dif t) = 1 / c^2 (dif E) / (dif t) bold(u) + E / c^2 bold(a) = ((bold(F) dot bold(u)) bold(u)) / c^2 + gamma_u m bold(a) $
  です。これが$bold(F)$に等しいので、$bold(a) = (bold(F) - (bold(F) dot bold(u)) bold(u) \/ c^2) \/ (gamma_u m)$です。

  #strong[(2)]　同じ向きのときは、$bold(F) - (bold(F) dot bold(u)) bold(u) \/ c^2 = bold(F) (1 - u^2 \/ c^2) = bold(F) \/ gamma_u^2$なので、$bold(F) = gamma_u^3 m bold(a)$です。垂直なときは$bold(F) dot bold(u) = 0$なので、$bold(F) = gamma_u m bold(a)$です。

  #strong[(3)]　比は$gamma_u^3 \/ gamma_u = gamma_u^2 = 1 \/ (1 - 0.64) approx 2.8$倍です。
]
]

#block(breakable:false)[
#answer("s5.2", [5.2], aim: [双曲線運動の式を数で使い、追いつけない光の信号があることを読みとれること。], back: [第29巻第5節の光の世界線])[
  #strong[(1)]　$g tau \/ c = 2.0 \/ 0.97 approx 2.062$なので
  $ u = c tanh 2.062 approx 0.97 c, quad t = 0.97 med "年" times sinh 2.062 approx 3.75 med "年" $
  $ x = 0.97 med "光年" times (cosh 2.062 - 1) approx 2.9 med "光年" $
  です。ロケットの2年のあいだに、地球では約3.8年がたちます。

  #strong[(2)]　時刻$t_e$に地球を出た光の世界線$x = c (t - t_e)$は、ロケットが近づいていく直線$x = c t - c^2 \/ g$と平行です。$c t_e < c^2 \/ g$なら光はこの直線の右にあり、やがてロケットに追いつきます。$c t_e >= c^2 \/ g$なら、光はこの直線の上か左にあり、直線の右にいるロケットには追いつけません。条件は$t_e < c \/ g approx 0.97$~年です。
]
]

#block(breakable:false)[
#answer("s5.3", [5.3], aim: [相対論の運動量で、磁場の中の円運動の半径と角振動数を求められること。], back: [#sec-link(3,[第3節ステップ2])の全エネルギーとローレンツ因子])[
  #strong[(1)]　$p = 1.42 times 10^6 times 1.60 times 10^(-19) \/ (3.0 times 10^8)$~kg·m/s $approx 7.57 times 10^(-22)$~kg·m/sで
  $ r = p / (e B) = (7.57 times 10^(-22)) / (1.60 times 10^(-19) times 0.010) "m" approx 0.47 "m" $
  です。

  #strong[(2)]　$gamma_u = (1.0 + 0.511) \/ 0.511 approx 2.96$です。
  $ omega = (e B) / (gamma_u m) = (1.60 times 10^(-19) times 0.010) / (2.96 times 9.1 times 10^(-31)) "rad/s" approx 5.9 times 10^8 "rad/s" $
  で、ニュートン力学の$e B \/ m approx 1.8 times 10^9$~rad/sの$1 \/ 2.96$倍です。
]
]
