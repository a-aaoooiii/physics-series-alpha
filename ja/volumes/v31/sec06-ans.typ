#import "/template/physics.typ": *

#ans-chapter([第6節　動く点電荷の場])

#block(breakable:false)[
#answer("s6.1", [6.1], aim: [動く点電荷の電場の大きさを向きごとに求め、磁場を$bold(V) times bold(E) \/ c^2$から求められること。])[
  #strong[(1)]　$t = 0$では電荷は原点にあり、$R = 1.0$~mです。$beta^2 = 0.36$、$gamma = 1.25$です。点$(1.0 "m", 0, 0)$は運動の向き（$theta = 0$）なので
  $ E = 9.0 times (1 - 0.36) "V/m" approx 5.8 "V/m" $
  です。点$(0, 1.0 "m", 0)$は真横（$theta = 90 degree$）なので
  $ E = 9.0 times (1 - 0.36) / (1 - 0.36)^(3\/2) "V/m" = 9.0 times 1.25 "V/m" approx 11 "V/m" $
  です。前では$1 \/ gamma^2 = 0.64$倍、横では$gamma = 1.25$倍になっています。

  #strong[(2)]　電場は$+y$の向きで、$bold(B) = bold(V) times bold(E) \/ c^2$です。$bold(V) times bold(E)$は$bold(e)_x times bold(e)_y = bold(e)_z$の向きなので、磁場は$+z$の向きで、大きさは
  $ B = (V E) / c^2 = (beta E) / c = (0.60 times 11.25) / (3.0 times 10^8) "T" approx 2.3 times 10^(-8) "T" $
  です。
]
]

#block(breakable:false)[
#answer("s6.2", [6.2], aim: [運動の向きで強さが変わる電場でも、閉じた面から出る流束が$q \/ epsilon_0$のままであることを、積分で確かめること。], back: [第17巻第4節のガウスの法則と流束])[
  #strong[(1)]　球面の上では、電場は外向きの法線の向き$hat(bold(R))$を向くので、流束は、大きさ$E$に帯の面積$2 pi R^2 sin theta dif theta$（方位角の向きに1周）をかけた積分で、$R^2$が打ち消しあうので
  $ q / (4 pi epsilon_0) times 2 pi integral_0^pi (1 - beta^2) / (1 - beta^2 sin^2 theta)^(3\/2) sin theta dif theta $
  です。$u = cos theta$とおくと、$dif u = -sin theta dif theta$、$sin^2 theta = 1 - u^2$で、$theta$が$0$から$pi$のとき$u$は$1$から$-1$です。符号の$-$で積分の向きを入れかえると
  $ q / (2 epsilon_0) integral_(-1)^1 (1 - beta^2) / (1 - beta^2 + beta^2 u^2)^(3\/2) dif u $
  です（$1 - beta^2 (1 - u^2) = 1 - beta^2 + beta^2 u^2$）。

  #strong[(2)]　$w = 1 - beta^2 + beta^2 u^2$とおくと、積の微分から
  $ (dif) / (dif u) u / sqrt(w) = 1 / sqrt(w) - (u (beta^2 u)) / w^(3\/2) = (w - beta^2 u^2) / w^(3\/2) = (1 - beta^2) / w^(3\/2) $
  です。したがって、積分は$[u \/ sqrt(w)]_(-1)^1 = 1 - (-1) = 2$です（$u = plus.minus 1$で$w = 1$）。流束は$(q \/ (2 epsilon_0)) times 2 = q \/ epsilon_0$で、$beta$によらず、ガウスの法則のとおりです。
]
]

#block(breakable:false)[
#answer("s6.3", [6.3], aim: [動く点電荷のポテンシャルを微分して、変換で求めた電場と同じになることを確かめること。], back: [#sec-link(2,[第2節])ステップ3、第4巻第7節の連鎖律])[
  $X = x - V t$とおくと、$r'^2 = gamma^2 X^2 + y^2 + z^2$なので
  $ (partial r') / (partial x) = (gamma^2 X) / r', quad (partial r') / (partial y) = y / r', quad (partial r') / (partial t) = -(gamma^2 X V) / r' $
  です。$phi = gamma q \/ (4 pi epsilon_0 r')$を微分すると
  $ (partial phi) / (partial x) = -(gamma^3 q X) / (4 pi epsilon_0 r'^3), quad (partial phi) / (partial y) = -(gamma q y) / (4 pi epsilon_0 r'^3), quad (partial phi) / (partial t) = (gamma^3 q X V) / (4 pi epsilon_0 r'^3) $
  です。$A_x = V phi \/ c^2$、$A_y = 0$なので
  $ E_x = -(partial phi) / (partial x) - V / c^2 (partial phi) / (partial t) = (gamma^3 q X) / (4 pi epsilon_0 r'^3) (1 - beta^2) = (gamma q X) / (4 pi epsilon_0 r'^3) $
  $ E_y = -(partial phi) / (partial y) = (gamma q y) / (4 pi epsilon_0 r'^3) $
  で、ステップ1の結果と同じです。$gamma^3 (1 - beta^2) = gamma$を使いました。
]
]

#block(breakable:false)[
#answer("s6.4", [6.4], aim: [遅れた位置で計算した分母が、第2節の$r' \/ gamma$と同じになることを、数で確かめること。])[
  光が$R$進むあいだに電荷は$0.60 R$進むので、mを単位として
  $ R^2 = (0.60 + 0.60 R)^2 + 1.0^2, quad "つまり" quad 0.64 R^2 - 0.72 R - 1.36 = 0 $
  です。根号の中が4.0なので、正の解は$R = 2.72 \/ 1.28 = 2.125$で、$bold(R) = (1.875, 1.0, 0)$です。$bold(R) dot bold(V) \/ c = 0.60 times 1.875 = 1.125$なので、分母は$2.125 - 1.125 = 1.0$~mです。

  第2節の$r' = sqrt(1.25^2 times 0.60^2 + 1.0^2) = 1.25$~mからも、$r' \/ gamma = 1.0$~mです。
]
]
