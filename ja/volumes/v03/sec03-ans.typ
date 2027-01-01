#import "/template/physics.typ": *

#ans-chapter([第3節　抵抗のある運動])

#answer("s3.1", [3.1], aim: [速さに比例する抵抗力の終端速度 $m g \/ b$ と時間の目安 $m \/ b$ を求めること。指数関数の式から、終端速度の何割かに達する時間を求めること。])[
  #strong[(1)]　終端速度は
  $ v_t = (m g) / b = (4.2 times 10^(-12) times 9.8) / (3.4 times 10^(-9)) approx 1.2 times 10^(-2) "m/s" $
  で、1秒に約 1.2 cm です。時間の目安は
  $ tau = m / b = (4.2 times 10^(-12)) / (3.4 times 10^(-9)) approx 1.2 times 10^(-3) "s" $
  です。

  #strong[(2)]　$v = v_t (1 - upright(e)^(-t \/ tau)) = 0.9 v_t$ から $upright(e)^(-t \/ tau) = 0.1$、つまり
  $ t = tau ln 10 approx 1.2 times 10^(-3) times 2.30 approx 2.8 times 10^(-3) "s" $
  です。

  #strong[(3)]　(2) のとおり、つぶは数ミリ秒で終端速度にほぼ達するので、1.0 m のほとんどを終端速度で落ちます。かかる時間は、およそ $1.0 \/ (1.2 times 10^(-2)) approx 83$~s です。霧のつぶがなかなか地面に落ちず、空中に浮かんで見えるのは、このためです。
]

#answer("s3.2", [3.2], aim: [速さの2乗に比例する抵抗力の終端速度 $sqrt(m g \/ c)$ を求め、$tanh$ の式で途中の速さを求めること。])[
  #strong[(1)]　$v_t = sqrt(m g \/ c) = sqrt(70 times 9.8 \/ 0.25) = sqrt(2744) approx 52$~m/s です。1 m/s は 3.6 km/h なので、約 190 km/h です。

  #strong[(2)]　時間の目安は $v_t \/ g approx 52.4 \/ 9.8 approx 5.35$~s なので、10 s 後は $g t \/ v_t approx 1.87$ です。
  $ v = v_t tanh 1.87 = v_t (1 - upright(e)^(-3.74)) / (1 + upright(e)^(-3.74)) approx 52.4 times (1 - 0.024) / (1 + 0.024) approx 50 "m/s" $
  です。

  #strong[(3)]　$v_t = sqrt(70 times 9.8 \/ 30) = sqrt(22.9) approx 4.8$~m/s です。高さ約 1.2 m から飛び降りたときの速さと同じくらいで、安全に着地できます。
]

#answer("s3.3", [3.3], aim: [速さの2乗に比例する抵抗力の運動方程式を変数分離で解くこと。速さを積分して進む距離を求め、限りがあるかを見ること。])[
  #strong[(1)]　$m (dif v \/ upright(d) t) = -c v^2$ で、$v > 0$ として両辺を $v^2$ で割り、$t$ で積分すると
  $ integral_(v_0)^v (dif v') / v'^2 = - c / m t, quad 1 / v - 1 / v_0 = (c t) / m $
  です。$1 \/ v = (1 + c v_0 t \/ m) \/ v_0$ なので、$v = v_0 \/ (1 + c v_0 t \/ m)$ です。

  #strong[(2)]　$u = 1 + c v_0 t' \/ m$ と置換すると、$dif u = (c v_0 \/ m) dif t'$ なので
  $ x(t) = integral_0^t v_0 / (1 + c v_0 t' \/ m) dif t' = m / c integral_1^(1 + c v_0 t \/ m) (dif u) / u = m / c ln (1 + (c v_0 t) / m) $
  です。$t -> infinity$ で $ln$ はゆっくりですが限りなく大きくなるので、進む距離にも限りがありません。速さに比例する抵抗力では、距離は $v_0 tau$ を超えませんでした（本文のステップ3）。
]

#answer("s3.4", [3.4], aim: [上向きに動くときと落ちるときの抵抗力の向きに注意して運動方程式を立て、最高点に達する時間を求めること。小さい量の近似で、抵抗がない場合に戻ることを確かめること。])[
  #strong[(1)]　上向きに動くあいだ（$v > 0$）、重力は下向き、抵抗力 $-b v$ も下向きなので
  $ m (dif v) / (dif t) = -m g - b v $
  です。$m$ で割り、$g = v_t \/ tau$、$b \/ m = 1 \/ tau$ を使うと、$dif v \/ upright(d) t = -(v + v_t) \/ tau$ です。変数分離で
  $ ln (v + v_t) / (v_0 + v_t) = - t / tau, quad v + v_t = (v_0 + v_t) upright(e)^(-t \/ tau) $
  です。最高点では $v = 0$ なので、$upright(e)^(-t \/ tau) = v_t \/ (v_0 + v_t)$ から
  $ t = tau ln (v_0 + v_t) / v_t = tau ln (1 + v_0 / v_t) $
  です。

  #strong[(2)]　$x = v_0 \/ v_t$ が小さいとき $ln (1 + x) approx x$ なので、$t approx tau v_0 \/ v_t$ です。$v_t = g tau$ なので、$t approx v_0 \/ g$ で、抵抗がないときの値に一致します。

  #strong[(3)]　上がっているあいだ（$v > 0$）は $|v| = v$、落ちてくるあいだ（$v < 0$）は $|v| = -v$ なので、運動方程式はそれぞれ
  $ m (dif v) / (dif t) = -m g - c v^2 quad (v > 0), quad m (dif v) / (dif t) = -m g + c v^2 quad (v < 0) $
  です。落ちてくるあいだの抵抗力 $c v^2$ は上向きで、どちらも速度と逆向きです。
]
