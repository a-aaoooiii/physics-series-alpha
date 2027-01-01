#import "/template/physics.typ": *

#ans-chapter([第2節　4元速度と4元運動量])

#block(breakable:false)[
#answer("s2.1", [2.1], aim: [4元速度をローレンツ変換すると、1次式の変換から速度の合成の式が出てくることを確かめること。], back: [#sec-link(1,[第1節ステップ1])の変換行列、第29巻第7節の速度の合成])[
  #strong[(1)]　Sで$U^mu = (gamma_u c, gamma_u u, 0, 0)$です。$beta = V \/ c$、$gamma = 1 \/ sqrt(1 - beta^2)$として
  $ U'^0 = gamma (U^0 - beta U^1) = gamma gamma_u (c - beta u), quad U'^1 = gamma (U^1 - beta U^0) = gamma gamma_u (u - V) $
  で、$U'^2 = U'^3 = 0$です。

  #strong[(2)]　$c - beta u = c (1 - u V \/ c^2)$なので
  $ u' = (c U'^1) / (U'^0) = (u - V) / (1 - u V \/ c^2) $
  です。これは、第29巻第7節の、SからS′へ直す速度の合成（$V$を$-V$にした式）と同じです。
]
]

#block(breakable:false)[
#answer("s2.2", [2.2], aim: [4元速度と相対論の運動量を数で求め、ニュートン力学とのずれの大きさをつかむこと。])[
  #strong[(1)]　$gamma_u = 1 \/ sqrt(1 - 0.64) = 5 \/ 3 approx 1.67$です。
  $ U^mu = 5 / 3 (c, 0.80 c, 0, 0) approx (1.67 c, 1.33 c, 0, 0), quad U_mu U^mu = (5 / 3)^2 (-1 + 0.64) c^2 = -c^2 $
  です。

  #strong[(2)]　$p = gamma_u m u = (5 \/ 3) times 9.1 times 10^(-31) times 0.80 times 3.0 times 10^8$~kg·m/s $approx 3.6 times 10^(-22)$~kg·m/sです。$m u approx 2.2 times 10^(-22)$~kg·m/sの$5 \/ 3$倍です。

  #strong[(3)]　$gamma_u m u = m c$から$u^2 \/ (1 - u^2 \/ c^2) = c^2$で、$u^2 = c^2 \/ 2$、$u = c \/ sqrt(2) approx 0.71 c$です。
]
]

#answer("s2.3", [2.3], aim: [4元運動量の4つの成分の保存を仮定すると、くっついた物体の質量が$2 m$より大きくなり、別の慣性系でも保存則が保たれること、その質量でも$m bold(u)$の和は保存しないことを確かめること。])[
  #strong[(1)]　Sでは、前の時間成分の和は$gamma_u m c + gamma_u m c = 2 gamma_u m c$、後は止まった物体の$M c$です。等しいので$M = 2 gamma_u m$です。

  #strong[(2)]　$beta = u \/ c$とします。S′で、前はAが$gamma_w m (c, w)$、Bが$m (c, 0)$、後は$gamma_u M (c, u)$です。時間成分は
  $ gamma_w m c + m c = ((1 + beta^2) / (1 - beta^2) + 1) m c = (2 m c) / (1 - beta^2) = 2 gamma_u^2 m c, quad gamma_u M c = 2 gamma_u^2 m c $
  で等しくなります。$x$成分は、$w = 2 u \/ (1 + beta^2)$から
  $ gamma_w m w = (1 + beta^2) / (1 - beta^2) times (2 m u) / (1 + beta^2) = 2 gamma_u^2 m u, quad gamma_u M u = 2 gamma_u^2 m u $
  で、これも等しくなります。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　$gamma_u = 1 \/ sqrt(1 - 0.36) = 1.25$なので、$M = 2.5 m$です。2つの球の質量の和$2 m$より大きくなります（わけは第3節）。S′での$m bold(u)$の和は、前と後で
  $ m w approx 0.882 m c, quad M u = 2.5 m times 0.60 c = 1.50 m c $
  で、質量を$2.5 m$にしても等しくなりません。保存するのは$gamma_u m bold(u)$の和で
  $ gamma_w m w = 1.36 / 0.64 times 1.20 / 1.36 m c = 1.875 m c, quad gamma_u M u = 1.25 times 2.5 m times 0.60 c = 1.875 m c $
  です。
  ]
]
