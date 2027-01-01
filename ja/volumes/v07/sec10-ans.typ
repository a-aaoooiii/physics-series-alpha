#import "/template/physics.typ": *

#ans-chapter([第10節　ラザフォード散乱])

#block(breakable:false)[
#answer("s10.1", [10.1], aim: [帯の立体角 $2 pi sin theta space upright(d) theta$ を積分すること。小さな面の立体角を、面積を距離の2乗で割って見積もること。])[
  #strong[(1)]　$(-cos theta)' = sin theta$ なので
  $ integral_0^pi 2 pi sin theta dif theta = 2 pi [-cos theta]_0^pi = 2 pi (1 + 1) = 4 pi $
  です。

  #strong[(2)]　$theta$ を0から $30 degree$ まで積分して
  $ integral_0^(pi \/ 6) 2 pi sin theta dif theta = 2 pi (1 - cos 30 degree) approx 2 pi times 0.134 approx 0.84 "sr" $
  です。

  #strong[(3)]　検出器は小さく、向きに垂直なので、それが球面から切り取る面積は、検出器の面積とほぼ同じです。立体角は
  $ (1.0 times 10^(-4)) / 0.10^2 = 1.0 times 10^(-2) "sr" $
  ほどです。
]
]

#block(breakable:false)[
#answer("s10.2", [10.2], aim: [ラザフォードの散乱公式の角とエネルギーへのよりかたを、比で読むこと。衝突径数と散乱角の関係から、ステップ5の式で微分断面積を求めること。])[
  #strong[(1)]　検出器の立体角が同じなので、数の比は、微分断面積の比です。微分断面積は $1 \/ sin^4(theta \/ 2)$ に比例し、$theta = 60 degree$ では $sin(theta \/ 2) = 1 \/ 2$、$theta = 120 degree$ では $sin(theta \/ 2) = sqrt(3) \/ 2$ なので
  $ (1 \/ sin^4 30 degree) / (1 \/ sin^4 60 degree) = (sin^4 60 degree) / (sin^4 30 degree) = ((sqrt(3) \/ 2) / (1 \/ 2))^4 = (sqrt(3))^4 = 9 $
  で、9倍です。

  #strong[(2)]　微分断面積は $(kappa \/ (4 E))^2$ に比例するので、$E$ を2倍にすると $1 \/ 4$ 倍になります。

  #strong[(3)]　$b = kappa \/ (E theta)$ を $theta$ で微分すると、$upright(d) b \/ upright(d) theta = -kappa \/ (E theta^2)$ です。小さな角では $sin theta approx theta$ なので、ステップ5の式から
  $ (dif sigma) / (dif Omega) = b / (sin theta) abs((dif b) / (dif theta)) approx kappa / (E theta^2) dot kappa / (E theta^2) = (kappa / E)^2 1 / theta^4 $
  です。一方、ラザフォードの散乱公式で $sin(theta \/ 2) approx theta \/ 2$ とすると
  $ (kappa / (4 E))^2 1 / (theta \/ 2)^4 = (kappa / (4 E))^2 16 / theta^4 = (kappa / E)^2 1 / theta^4 $
  で、2つは一致します。
]
]

#block(breakable:false)[
#answer("s10.3", [10.3], aim: [衝突径数と散乱角の関係に数を入れること。ある角より大きく散乱される断面積を、衝突径数の円の面積として求め、薄い膜で散乱される割合を計算すること。])[
  #study-ref("read-29")[解説例「金の原子核による α 粒子の散乱」]から、$kappa \/ (2 E) = (3.65 times 10^(-26)) \/ (2 times 8.0 times 10^(-13)) approx 2.28 times 10^(-14)$~m です。

  #strong[(1)]　$theta = 150 degree$ では $cot 75 degree approx 0.268$ なので
  $ b = kappa / (2 E) cot 75 degree approx 2.28 times 10^(-14) times 0.268 approx 6.1 times 10^(-15) "m" $
  です。

  #strong[(2)]　散乱角が $90 degree$ より大きいのは、衝突径数が $b(90 degree) = 2.28 times 10^(-14)$~m より小さい粒子なので
  $ sigma(theta > 90 degree) = pi (2.28 times 10^(-14))^2 approx 1.63 times 10^(-27) space "m"^2 $
  です。散乱される割合は
  $ n sigma d = 5.9 times 10^28 times 1.63 times 10^(-27) times 1.0 times 10^(-6) approx 9.6 times 10^(-5) $
  で、およそ1万個に1個です。
]
]

#answer("s10.4", [10.4], aim: [微分断面積を立体角で積分し、置換積分で計算すること。結果が、衝突径数の円の面積と一致することを確かめること。散乱断面積の全体が無限大になる理由を説明すること。])[
  求める断面積は
  $ sigma(theta > theta_0) = integral_(theta_0)^pi (kappa / (4 E))^2 1 / (sin^4(theta \/ 2)) 2 pi sin theta dif theta $
  です。$s = sin(theta \/ 2)$ とおくと、$upright(d) s = (1 \/ 2) cos(theta \/ 2) dif theta$ です。$sin theta = 2 sin(theta \/ 2) cos(theta \/ 2)$ なので
  $ sin theta dif theta = 2 s cos theta / 2 dif theta = 4 s dif s $
  です。$theta$ が $theta_0$ から $pi$ まで変わるとき、$s$ は $s_0 = sin(theta_0 \/ 2)$ から1まで変わります。したがって
  $ sigma(theta > theta_0) &= 2 pi (kappa / (4 E))^2 integral_(s_0)^1 (4 s) / s^4 dif s = 8 pi (kappa / (4 E))^2 [-1 / (2 s^2)]_(s_0)^1 \
  &= 4 pi (kappa / (4 E))^2 (1 / s_0^2 - 1) $
  です。ここで
  $ 1 / s_0^2 - 1 = (1 - s_0^2) / s_0^2 = (cos^2(theta_0 \/ 2)) / (sin^2(theta_0 \/ 2)) = cot^2 theta_0 / 2 $
  です。また、$(kappa \/ (4 E))^2 = (kappa \/ (2 E))^2 \/ 4$ なので、$4 pi (kappa \/ (4 E))^2 = pi (kappa \/ (2 E))^2$ です。したがって
  $ sigma(theta > theta_0) = pi (kappa / (2 E))^2 cot^2 theta_0 / 2 $
  で、ステップ7の式と一致します。

  $theta_0 -> 0$ では $cot(theta_0 \/ 2) -> infinity$ なので、この断面積は限りなく大きくなります。クーロン力はどれだけ離れてもはたらくので、どんなに大きな衝突径数で通る粒子も、わずかに曲げられて散乱されるからです。
]
