#import "/template/physics.typ": *

#ans-chapter([第9節　たくさんの質点の振動])

#answer("s9.1", [9.1], aim: [両端を固定した列の条件 $theta_j = j pi \/ (N + 1)$ と分散関係から、基準振動の角振動数を求めること。])[
  $N + 1 = 5$ なので、$theta_j = j pi \/ 5$ は $36 degree$、$72 degree$、$108 degree$、$144 degree$ です。$omega_j = 2 sqrt(k \/ m) sin(theta_j \/ 2)$ で、$theta_j \/ 2$ は $18 degree$、$36 degree$、$54 degree$、$72 degree$ なので
  $ omega_j / sqrt(k \/ m) = 2 times 0.309, space 2 times 0.588, space 2 times 0.809, space 2 times 0.951 = 0.618, space 1.176, space 1.618, space 1.902 $
  です。どれも、最大値の2より小さくなっています。
]

#answer("s9.2", [9.2], aim: [$cos n theta$ も同じ関係を満たすことを加法定理で確かめ、端の条件で $sin$ だけが残ることを説明すること。])[
  加法定理から $cos(n theta + theta) + cos(n theta - theta) = 2 cos n theta cos theta$ なので
  $ x_(n + 1) - 2 x_n + x_(n - 1) = 2 cos n theta cos theta - 2 cos n theta = -2 (1 - cos theta) cos n theta = -4 sin^2 theta / 2 dot x_n $
  で、$sin n theta$ と同じ関係が成り立ちます。

  しかし、両端を固定した列では、左の壁の条件 $x_0 = 0$ が必要です。$cos n theta$ では、$n = 0$ とすると $cos 0 = 1$ になり、この条件を満たしません。2つを組み合わせた
  $ x_n = A cos n theta + B sin n theta $
  でも、$x_0 = A = 0$ から $cos$ の部分は消えます。そのため、$sin n theta$ だけが残ります。
]

#answer("s9.3", [9.3], aim: [輪の列の条件 $theta_j = 2 pi j \/ N$ から角振動数を求め、縮退した組を実数の $cos$ と $sin$ の形に直すこと。直交を、実数の形はふつうの内積、複素数の形はエルミート内積の成分の計算で確かめること。])[
  #strong[(1)]　$theta_j = 2 pi j \/ 4$ は、$j = 0$、1、2、3 で $0$、$90 degree$、$180 degree$、$270 degree$ です。角振動数は、$sqrt(k \/ m)$ の何倍かで書くと $2 sin(theta_j \/ 2)$ で
  $ 2 sin 0 = 0, quad 2 sin 45 degree = sqrt(2), quad 2 sin 90 degree = 2, quad 2 sin 135 degree = sqrt(2) $
  です。$j = 1$ と $j = 3$ が、同じ角振動数 $sqrt(2) sqrt(k \/ m)$ で縮退しています。

  #strong[(2)]　$n = 1$〜$4$ の値を並べると、次の4つです。
  $ bold(w)_0 = (1, 1, 1, 1), quad bold(w)_c = (0, -1, 0, 1), quad bold(w)_s = (1, 0, -1, 0), quad bold(w)_2 = (-1, 1, -1, 1) $
  $bold(w)_0$ は $j = 0$（$omega = 0$）、$bold(w)_c$ と $bold(w)_s$ は、縮退した $j = 1$、3 の組から作った $cos(n dot 90 degree)$ と $sin(n dot 90 degree)$（$omega = sqrt(2) sqrt(k \/ m)$）、$bold(w)_2$ は $j = 2$ の $cos(n dot 180 degree)$（$omega = 2 sqrt(k \/ m)$）です。ふつうの内積は
  $ bold(w)_0 dot bold(w)_c = 0 - 1 + 0 + 1 = 0, quad bold(w)_0 dot bold(w)_s = 1 + 0 - 1 + 0 = 0 $
  $ bold(w)_0 dot bold(w)_2 = -1 + 1 - 1 + 1 = 0, quad bold(w)_c dot bold(w)_s = 0 + 0 + 0 + 0 = 0 $
  $ bold(w)_c dot bold(w)_2 = 0 - 1 + 0 + 1 = 0, quad bold(w)_s dot bold(w)_2 = -1 + 0 + 1 + 0 = 0 $
  で、どの2つも直交しています。

  #strong[(3)]　$upright(e)^(ii n theta_j)$ を $n = 1$〜$4$ で並べると、$j = 1$ は $(ii, -1, -ii, 1)$、$j = 3$ は $(-ii, -1, ii, 1)$ です。エルミート内積は、左のベクトルの成分の共役をとって
  $ overline(ii) (-ii) + overline((-1)) (-1) + overline((-ii)) ii + overline(1) dot 1 = -1 + 1 - 1 + 1 = 0 $
  です。共役をとらずに成分の積を足すと $1 + 1 + 1 + 1 = 4$ になり、0になりません。
]

#answer("s9.4", [9.4], aim: [分散関係から、波長が長いときの $lambda \/ T$ と、角振動数の最大値を、実際の原子の大きさの数値で見積もること。])[
  #strong[(1)]　$lambda \/ T approx a sqrt(k \/ m) = 3.0 times 10^(-10) "m" times 1.0 times 10^(13) space "s"^(-1) = 3.0 times 10^3 "m/s"$ です。固体の中を音が伝わる速さと同じくらいの大きさです。

  #strong[(2)]　最大値は $theta = pi$ のときで、$omega_"max" = 2 sqrt(k \/ m) = 2.0 times 10^(13) space "s"^(-1)$ です。そのときの波長は $lambda = 2 a = 6.0 times 10^(-10) "m"$ です。
]
