#import "/template/physics.typ": *

#ans-chapter([第10節　共鳴の鋭さ])

#answer("s10.1", [10.1], aim: [振動を複素振幅で表し、積の時間平均を $(1 \/ 2) op("Re") [A overline(B)]$ で求めること。])[
  #strong[(1)]　$cos omega t$ の複素振幅は1なので、$chevron.l cos^2 omega t chevron.r = (1 \/ 2) op("Re") [1 times 1] = 1 \/ 2$ です。

  #strong[(2)]　$sin omega t = op("Re") [ii upright(e)^(-ii omega t)]$ なので（$ii (cos omega t - ii sin omega t)$ の実部は $sin omega t$）、複素振幅は $ii$ です。$overline(ii) = -ii$ なので
  $ chevron.l cos omega t sin omega t chevron.r = 1 / 2 op("Re") [1 times (-ii)] = 0 $
  です。

  #strong[(3)]　$cos (omega t - phi)$ の複素振幅は $upright(e)^(ii phi)$ なので
  $ chevron.l cos omega t cos (omega t - phi) chevron.r = 1 / 2 op("Re") [upright(e)^(-ii phi)] = 1 / 2 cos phi $
  です。位相が $pi \/ 2$ ずれると0になります。
]

#answer("s10.2", [10.2], aim: [仕事率の平均の最大値 $F_0^2 \/ (2 m gamma)$ と Q値を求めること。半分の高さの角振動数を2次方程式から求め、幅が $gamma$ になることを確かめること。])[
  #strong[(1)]　仕事率の平均の最大値は
  $ P_"max" = F_0^2 / (2 m gamma) = 0.10^2 / (2 times 0.20 times 2.0) = 1.25 times 10^(-2) "W" $
  です。Q値は $Q = omega_0 \/ gamma = 10 \/ 2.0 = 5$ です。

  #strong[(2)]　仕事率の平均が $P_"max" \/ 2$ になるのは、$(100 - omega^2) \/ (2.0 omega)$ が1か $-1$ のときなので
  $ omega^2 + 2.0 omega - 100 = 0, quad omega^2 - 2.0 omega - 100 = 0 $
  です。解の公式で正の解を求めると
  $ omega = -1.0 + sqrt(101) approx 9.05 "rad/s", quad omega = 1.0 + sqrt(101) approx 11.05 "rad/s" $
  です。差は $11.05 - 9.05 = 2.0$~rad/s で、$gamma$ と一致します。
]

#answer("s10.3", [10.3], aim: [減衰振動の振れ幅が $upright(e)^(-gamma t \/ 2)$ で減ることから $gamma$ を求め、Q値に直すこと。減衰の遅さから求めた Q値が、共鳴の鋭さも表すことを確かめること。])[
  #strong[(1)]　振れ幅は $upright(e)^(-gamma t \/ 2)$ で減るので、20 周期のあいだに半分になったことから
  $ upright(e)^(-gamma times 20 T \/ 2) = 1 / 2, quad gamma = (ln 2) / (10 T) $
  です。$omega_0 = 2 pi \/ T$ なので
  $ Q = omega_0 / gamma = (2 pi) / T times (10 T) / (ln 2) = (20 pi) / (ln 2) approx 91 $
  です。

  #strong[(2)]　共鳴の幅は $gamma = omega_0 \/ Q$ なので、$omega_0$ の約 $1 \/ 91$ です。ちょうど $omega = omega_0$ で押したときの振幅は、ゆっくり押したときの $omega_0 \/ gamma = Q$ 倍なので、約 91 倍です。振れ幅の減り方から求めた Q値が、そのまま共鳴の鋭さを表しています。
]

#answer("s10.4", [10.4], aim: [半分の高さの条件と、遅れの角の式を結びつけること。], back: [第9節のステップ2のあとの場合分けと図9.1（遅れの角 $phi$ の範囲）])[
  仕事率の平均が $P_"max" \/ 2$ になるのは、ステップ3から $(omega_0^2 - omega^2) \/ (gamma omega) = plus.minus 1$ のときです。このとき
  $ tan phi = (gamma omega) / (omega_0^2 - omega^2) = plus.minus 1 $
  です。$phi$ は0と $pi$ のあいだにあるので、$omega < omega_0$（$tan phi = 1$）なら $phi = pi \/ 4$、$omega > omega_0$（$tan phi = -1$）なら $phi = 3 pi \/ 4$ です。
]
