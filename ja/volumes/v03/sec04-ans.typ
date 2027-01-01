#import "/template/physics.typ": *

#ans-chapter([第4節　1階線形微分方程式])

#answer("s4.1", [4.1], aim: [方程式を $y' + p y = q$ の形に直して $p$ と $q$ を読みとること。積分因子 $upright(e)^(integral p dif t)$ を作り、左辺を積の微分にまとめて積分すること。初期条件で定数を決めること。])[
  #strong[(1)]　$p = 2$、$q = 4$ で、積分因子は $upright(e)^(2 t)$ です。$(upright(e)^(2 t) y)' = 4 upright(e)^(2 t)$ を積分して、$upright(e)^(2 t) y = 2 upright(e)^(2 t) + C$、つまり $y = 2 + C upright(e)^(-2 t)$ です。$y(0) = 2 + C = 0$ から $C = -2$ で
  $ y = 2 (1 - upright(e)^(-2 t)) $
  です。

  #strong[(2)]　$p = 1$、$q = t$ なので、積分因子は $upright(e)^t$ で、$(upright(e)^t y)' = t upright(e)^t$ です。右辺を部分積分すると
  $ integral t upright(e)^t dif t = t upright(e)^t - integral upright(e)^t dif t = (t - 1) upright(e)^t + C $
  なので、$y = t - 1 + C upright(e)^(-t)$ です。$y(0) = -1 + C = 0$ から $C = 1$ で
  $ y = t - 1 + upright(e)^(-t) $
  です。

  #strong[(3)]　両辺を $t$ で割ると $y' + y \/ t = t$ なので、$p = 1 \/ t$、$q = t$ です。$p = 1 \/ t$ の原始関数は $ln t$（$t > 0$）なので、積分因子は $upright(e)^(ln t) = t$ です。$(t y)' = t dot t = t^2$ を積分して、$t y = t^3 \/ 3 + C$ です。$y(1) = 1$ から $1 = 1 \/ 3 + C$、$C = 2 \/ 3$ で
  $ y = t^2 / 3 + 2 / (3 t) $
  です。
]

#answer("s4.2", [4.2], aim: [線形の方程式では、解どうしの差が右辺を0にした方程式の解になることを確かめ、一般解を組み立てること。])[
  #strong[(1)]　$y_1 = upright(e)^t \/ 4$ では
  $ y'_1 + 3 y_1 = (upright(e)^t) / 4 + (3 upright(e)^t) / 4 = upright(e)^t $
  です。$y_2$ は $y_1$ に $5 upright(e)^(-3 t)$ を足したもので、$(5 upright(e)^(-3 t))' + 3 dot 5 upright(e)^(-3 t) = -15 upright(e)^(-3 t) + 15 upright(e)^(-3 t) = 0$ なので、$y'_2 + 3 y_2 = upright(e)^t + 0 = upright(e)^t$ です。どちらも解です。

  #strong[(2)]　差は $y_2 - y_1 = 5 upright(e)^(-3 t)$ で、(1) の計算から $y' + 3 y = 0$ を満たします。$y' + 3 y = 0$ の解は $C upright(e)^(-3 t)$ に限られるので、一般解は
  $ y = upright(e)^t / 4 + C upright(e)^(-3 t) $
  です。
]

#answer("s4.3", [4.3], aim: [#study-ref("read-6")[解説例「だんだん強くなる力で押す」]の式に数値を入れること。十分に時間がたつと、つり合いの速度に対する遅れが $tau$ に近づくことを示すこと。])[
  #strong[(1)]　$a tau = 0.50$~m/s² なので
  $ v(30) = 0.50 times (30 - 10 + 10 upright(e)^(-3)) approx 10.249 approx 10.2 "m/s" $
  です。

  #strong[(2)]　つり合いの速度は $a tau t = 0.50 times 30 = 15$~m/s です。差は、(1)の式を丸めずに使うと
  $ Delta v = a tau t - v(t) = a tau^2 (1-upright(e)^(-t\/tau)) = 5.0 (1-upright(e)^(-3)) "m/s" approx 4.75 "m/s" $
  です。つり合いの速度の増加率は $a tau = 0.50 space "m/s"^2$ なので、遅れは
  $ (Delta v)/(a tau) = tau (1-upright(e)^(-t\/tau)) approx 9.5 "s" $
  です。これは図4.1で同じ速度に達する時刻の差です。時間がたつと指数の項が小さくなり、遅れは $tau = 10$~s に近づきます。
]

#answer("s4.4", [4.4], aim: [周期的な力で押したときの振幅 $a_0 tau \/ sqrt(1 + omega^2 tau^2)$ と遅れ $arctan omega tau$ を、数値で読むこと。])[
  $omega tau = 1$ のとき、振幅は $a_0 tau \/ sqrt(2) approx 0.71 a_0 tau$、遅れの角は $arctan 1 = 45 degree$ です。$arctan$ の定義は第2巻第3節、振動を足す例は第2巻第7節にあります。

  ゆっくり押したときの振幅は $a_0 tau$ です。$omega tau = 10$ のときは $a_0 tau \/ sqrt(101) approx 0.10 a_0 tau$ なので、約 0.1 倍です。速く押すと、物体は力の変化についていけません。
]
