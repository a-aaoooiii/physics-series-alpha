#import "/template/physics.typ": *

#ans-chapter([第3節　相空間])

#block(breakable:false)[
#answer("s3.1", [3.1], aim: [単振動の相空間の軌道が楕円で、面積が $2 pi E \/ omega$ になることを、数で確かめること。点の回る向きと周期を読むこと。])[
  #strong[(1)]　$omega = sqrt(k \/ m) = sqrt(2.0 \/ 0.50) = 2.0$~rad/s です。$q$ の向きの半径は、$p = 0$ のときの $q$ で
  $ q_"max" = sqrt((2 E) / k) = sqrt((2 times 0.25) / 2.0) = 0.50 "m" $
  です（$m omega^2 = k$）。$p$ の向きの半径は、$q = 0$ のときの $p$ で
  $ p_"max" = sqrt(2 m E) = sqrt(2 times 0.50 times 0.25) = 0.50 "kg" dot "m/s" $
  です。

  #strong[(2)]　楕円の面積と $2 pi E \/ omega$ は、それぞれ
  $ pi q_"max" p_"max" = pi times 0.50 times 0.50 approx 0.785 "J" dot "s", quad (2 pi E) / omega = (2 pi times 0.25) / 2.0 approx 0.785 "J" dot "s" $
  で、一致します。

  #strong[(3)]　上半分（$p > 0$）では $dot(q) = p \/ m > 0$ で右に進むので、時計回りです。1周する時間は周期 $2 pi \/ omega = pi approx 3.1$~s です。
]
]

#block(breakable:false)[
#answer("s3.2", [3.2], aim: [振り子のセパラトリクスの式を使い、往復と回転の境目の値を求めること。状態から運動の種類を判定すること。])[
  #strong[(1)]　セパラトリクスは $p = plus.minus 2 m ell sqrt(g ell) cos(theta \/ 2)$ なので、最下点では
  $ |p| = 2 m ell sqrt(g ell) = 2 times 0.20 times 1.0 times sqrt(9.8) approx 1.25 "kg" dot "m"^2"/s" $
  です。$p = m ell^2 dot(theta)$ で、おもりの速さは $ell|dot(theta)| = |p|\/(m ell) approx 1.25 \/ 0.20 approx 6.3$~m/s です（$2 sqrt(g ell)$ と同じ）。

  #strong[(2)]　最下点での $p = 1.5$~kg·m²/s は、(1) のセパラトリクスの値 1.25 kg·m²/s より大きいので、セパラトリクスの外側の軌道で、回転です。$H$ の値で確かめると
  $ H = 1.5^2 / (2 times 0.20 times 1.0^2) - 0.20 times 9.8 times 1.0 approx 5.63 - 1.96 = 3.67 "J" $
  で、セパラトリクスの値 $m g ell = 1.96$~J より大きくなっています。
]
]

#block(breakable:false)[
#answer("s3.3", [3.3], aim: [つり合いの点を $U' = 0$ から求め、$U''$ の符号で安定性を判定すること。不安定な点と同じエネルギーをもつ曲線（セパラトリクス）と、小さな振動の角振動数を求めること。])[
  #strong[(1)]　つり合いの点は $p = 0$ で、$U'(q) = -a q + b q^3 = q (b q^2 - a) = 0$ を満たす点です。$q = 0$ と $q = plus.minus sqrt(a \/ b)$ の3つです。2階微分は $U''(q) = -a + 3 b q^2$ なので
  $ U''(0) = -a < 0, quad U''(plus.minus sqrt(a / b)) = -a + 3 a = 2 a > 0 $
  です。$(0, 0)$ は不安定、$(plus.minus sqrt(a \/ b), 0)$ は安定です。

  #strong[(2)]　不安定な点 $(0, 0)$ では $H = U(0) = 0$ です。この値をもつ点のうち $p = 0$ となるのは $U(q) = 0$ の点で
  $ -1 / 2 a q^2 + 1 / 4 b q^4 = 1 / 4 q^2 (b q^2 - 2 a) = 0 $
  から、$q = 0$ と $q = plus.minus sqrt(2 a \/ b)$ です。$H = 0$ の曲線は、原点で交差する8の字の形になり、2つの安定な点をそれぞれ囲みます。

  原点はつり合いの点（動かない状態）で、8の字の輪の上の状態は、原点に限りなく近づくだけでたどり着かないので、違う軌道が交わっているわけではありません。

  #strong[(3)]　$U''(plus.minus sqrt(a \/ b)) = 2 a$ なので、角振動数は $sqrt(2 a \/ m)$ です。
]
]
