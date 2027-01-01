#import "/template/physics.typ": *

#ans-chapter([第5節　単振動])

#answer("s5.1", [5.1], aim: [$A cos omega t + B sin omega t$ を振幅と $phi$ の形にまとめること。周期・振動数を角振動数から求め、速さと加速度のいちばん大きな値を振幅と角振動数で表すこと。], back: [(1) 第2巻第3節（$arctan$ の定義）、第7節（$cos phi$ と $sin phi$ から角を求める例）])[
  #strong[(1)]　振幅は
  $ a = sqrt(0.30^2 + 0.40^2) = sqrt(0.25) = 0.50 "m" $
  です。$phi$ は
  $ cos phi = 0.30 / 0.50 = 0.6, quad sin phi = 0.40 / 0.50 = 0.8 $
  を満たします。$cos phi$ と $sin phi$ がどちらも正なので、$phi$ は $0$ から $pi \/ 2$ までのあいだの角で、$phi = arctan (4 \/ 3)$ です。

  数値にすると $phi approx 0.93$~rad なので
  $ x(t) = 0.50 cos (2 t - 0.93) $
  です。

  #strong[(2)]　$omega = 2$~rad/s なので、周期は $T = 2 pi \/ 2 = pi approx 3.1$~s、振動数は $f = 1 \/ T approx 0.32$~Hz です。

  #strong[(3)]　速さのいちばん大きな値は $a omega = 0.50 times 2 = 1.0$~m/s、加速度の大きさのいちばん大きな値は $a omega^2 = 0.50 times 4 = 2.0$~m/s² です。
]

#answer("s5.2", [5.2], aim: [初期条件から振幅と $phi$ を決めること。単振動のエネルギー $k a^2 \/ 2$ が、どの時刻の位置と速度から計算しても同じになることを確かめること。運動エネルギーとポテンシャルエネルギーが入れかわる位置を読むこと。], back: [(1) 第2巻第3・7節（$arctan$）。$cos phi$ と $sin phi$ の符号を確かめます。])[
  #strong[(1)]　角振動数は $omega = sqrt(5.0 \/ 0.20) = 5.0$~rad/s です。第1節の定理から
  $ A = 0.040 "m", quad B = v_0 / omega = (-0.15) / 5.0 = -0.030 "m" $
  なので、振幅は $a = sqrt(0.040^2 + 0.030^2) = 0.050$~m です。$phi$ は
  $ cos phi = 0.040 / 0.050 = 0.8, quad sin phi = (-0.030) / 0.050 = -0.6 $
  から、$cos phi > 0$、$sin phi < 0$ なので $-pi \/ 2 < phi < 0$ で、$phi = -arctan (3 \/ 4) approx -0.64$~rad です。$phi < 0$ は、いちばん大きく振れる時刻が $t = 0$ より前だったことを表します。

  #strong[(2)]　振幅から、$E = (1 \/ 2) k a^2 = (1 \/ 2) times 5.0 times 0.050^2 = 6.25 times 10^(-3)$~J です。$t = 0$ の位置と速度からは
  $ E = 1 / 2 times 0.20 times 0.15^2 + 1 / 2 times 5.0 times 0.040^2 = 2.25 times 10^(-3) + 4.0 times 10^(-3) = 6.25 times 10^(-3) "J" $
  で、一致します。

  #strong[(3)]　2つが等しいとき、どちらも $E$ の半分なので、$(1 \/ 2) k x^2 = (1 \/ 4) k a^2$ です。$x^2 = a^2 \/ 2$ から、$x = plus.minus a \/ sqrt(2) = plus.minus 0.050 \/ 1.41 approx plus.minus 0.035$~m です。
]

#answer("s5.3", [5.3], aim: [ばねにつるした物体を、つり合いの位置からのずれで単振動として扱うこと。重力が周期を変えないことを使うこと。])[
  #strong[(1)]　つり合いの位置では $k x_e = m g$ なので、$x_e = 0.50 times 9.8 \/ 20 approx 0.25$~m 伸びています。

  #strong[(2)]　$omega = sqrt(20 \/ 0.50) = sqrt(40) approx 6.3$~rad/s で、周期は $T = 2 pi \/ omega approx 0.99$~s です。下向きを正として、$xi(0) = 0.10$~m、$xi'(0) = 0$ なので
  $ xi(t) = 0.10 cos sqrt(40) t approx 0.10 cos 6.3 t $
  です（$xi$ は m、$t$ は s）。

  #strong[(3)]　いちばん高い位置は $xi = -0.10$~m、つまり自然の長さから $0.245 - 0.10 approx 0.15$~m 下です。ばねはまだ伸びています。
]

#pagebreak(weak:true)
#answer("s5.4", [5.4], aim: [振り子の周期を求め、振れ角の式から速さを求めること。エネルギーの式と小角近似からも同じ値になることを確かめること。])[
  #strong[(1)]　$omega = sqrt(9.8 \/ 2.45) = sqrt(4.0) = 2.0$~rad/s なので、周期は $T = 2 pi \/ 2.0 = pi approx 3.1$~s です。静かに離したので
  $ theta(t) = 0.10 cos 2.0 t $
  です。

  #strong[(2)]　おもりの速さは、円に沿った位置 $s = ell theta$ の変わる速さなので
  $ abs(ell theta') = ell times 0.10 times 2.0 thin abs(sin 2.0 t) $
  です。いちばん大きな値は $2.45 times 0.10 times 2.0 = 0.49$~m/s です。

  エネルギーからは、次のように求めます。いちばん低い点は、離した点より $ell (1 - cos theta_0)$ だけ低いので、$(1 \/ 2) m v^2 = m g ell (1 - cos theta_0) approx m g ell theta_0^2 \/ 2$ です。したがって
  $ v = theta_0 sqrt(g ell) = 0.10 times sqrt(9.8 times 2.45) = 0.10 times 4.9 = 0.49 "m/s" $
  で、一致します。
]
