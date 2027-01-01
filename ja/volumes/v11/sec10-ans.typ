#import "/template/physics.typ": *

#ans-chapter([第10節　3次元の波])

#block(breakable:false)[
#answer("s10.1", [10.1], aim: [平面波の式から波数ベクトルを読み、波長・角振動数・進む向きを求めること。])[
  #strong[(1)]　位相の $x$、$y$、$z$ の係数を並べて、波数ベクトルは $bold(k) = (2.0, -2.0, 1.0)$~rad/m です。大きさは
  $ |bold(k)| = sqrt(2.0^2 + 2.0^2 + 1.0^2) "rad/m" = 3.0 "rad/m" $
  です。波長は $lambda = 2 pi \/ 3.0 approx 2.1$~m、角振動数は $omega = v |bold(k)| = 3.0 times 3.0 = 9.0$~rad/s です。

  #strong[(2)]　$bold(k) \/ abs(bold(k)) = (2, -2, 1) \/ 3 approx (0.67, -0.67, 0.33)$ の向きに進みます。
]
]

#block(breakable:false)[
#answer("s10.2", [10.2], aim: [平面波が3次元の波動方程式を満たす条件を、偏微分で確かめること。膜の運動方程式の立て方をくり返し、2階微分が同じ係数で並ぶのは、どの向きにも同じ性質のときだと確かめること。])[
  #strong[(1)]　$x$ で2回偏微分すると $-k_x^2 u$、$y$、$z$ では $-k_y^2 u$、$-k_z^2 u$、$t$ では $-omega^2 u$ です。波動方程式に入れると
  $ -omega^2 u = -v^2 (k_x^2 + k_y^2 + k_z^2) u $
  で、すべての場所と時刻で成り立つには $omega^2 = v^2 |bold(k)|^2$、$omega > 0$ なので $omega = v |bold(k)|$ です。

  #strong[(2)]　ステップ1と同じく、$y$ の向きの2辺（長さ $Delta y$）は大きさ $S_1 Delta y$ の力で、$x$ の向きの2辺は $S_2 Delta x$ の力で引かれます。縦の成分の差を足して、両辺を $Delta x Delta y$ で割ると、運動方程式は
  $ rho (partial^2 u) / (partial t^2) = S_1 (partial^2 u) / (partial x^2) + S_2 (partial^2 u) / (partial y^2) $
  です。$x$ の向きに進む平面波 $a cos(k x - omega t)$ を入れると、$rho omega^2 = S_1 k^2$ なので、速さ $omega \/ k$ は $sqrt(S_1 \/ rho)$ です。$y$ の向きに進む平面波では $sqrt(S_2 \/ rho)$ で、向きによって速さが違います。

  2つの項の係数がそろい、速さが向きによらなくなるのは、どの向きにも同じ力で引いたとき（$S_1 = S_2$）だけです。
]
]

#block(breakable:false)[
#answer("s10.3", [10.3], aim: [球面波の強さが $1 \/ r^2$ に比例することを使い、全体の仕事率を求めること。])[
  #strong[(1)]　強さは $1 \/ r^2$ に比例するので、$(2.0 \/ 10)^2 times 1.0 times 10^(-3)$~W/m² $= 4.0 times 10^(-5)$~W/m² です。

  #strong[(2)]　半径 2.0~m の球面全体を1秒に通るエネルギーは、強さと面積の積で
  $ 4 pi times 2.0^2 times 1.0 times 10^(-3) "W" approx 5.0 times 10^(-2) "W" $
  です。どの半径の球面で計算しても同じ値になります。
]
]

#block(breakable:false)[
#answer("s10.4", [10.4], aim: [球面波が波動方程式を満たす条件を、$r u$ の1次元の波動方程式として確かめること。])[
  $r u = sin(k r - omega t)$ なので、$partial^2 (r u) \/ partial r^2 = -k^2 sin(k r - omega t)$、$partial^2 (r u) \/ partial t^2 = -omega^2 sin(k r - omega t)$ です。ステップ3から、波動方程式は $partial^2 (r u) \/ partial t^2 = v^2 partial^2 (r u) \/ partial r^2$ と同じなので
  $ -omega^2 = -v^2 k^2 $
  で、$omega = v k$（$k > 0$、$omega > 0$ とすると）が条件です。平面波と同じ関係です。
]
]
