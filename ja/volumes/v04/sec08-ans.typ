#import "/template/physics.typ": *

#ans-chapter([第8節　勾配])

#block(breakable:false)[
#answer("s8.1", [8.1], aim: [勾配を成分ごとの偏微分で求めること。方向微分では、向きのベクトルを単位ベクトルに直してから内積をとること。])[
  #strong[(1)]　$partial f \/ partial x = 2 x y$、$partial f \/ partial y = x^2 + z^3$、$partial f \/ partial z = 3 y z^2$ なので
  $ nabla f = (2 x y, x^2 + z^3, 3 y z^2) $
  です。点 $(1, 2, 1)$ では $nabla f = (4, 2, 6)$ です。

  #strong[(2)]　$(2, 1, -2)$ の大きさは $sqrt(4 + 1 + 4) = 3$ なので、単位ベクトルは $hat(bold(u)) = (2 \/ 3, 1 \/ 3, -2 \/ 3)$ です。方向微分は
  $ nabla f dot hat(bold(u)) = (4 times 2 + 2 times 1 + 6 times (-2)) / 3 = -2 / 3 $
  で、この向きに進むと $f$ は減ります。

  #strong[(3)]　いちばん急に増えるのは $nabla f$ の向きです。大きさは
  $ |nabla f| = sqrt(16 + 4 + 36) = sqrt(56) = 2 sqrt(14) approx 7.48 $
  なので、単位ベクトルは $(4, 2, 6) \/ (2 sqrt(14)) = (2, 1, 3) \/ sqrt(14)$ です。その向きの方向微分は、$|nabla f| approx 7.48$ です。
]
]

#block(breakable:false)[
#answer("s8.2", [8.2], aim: [勾配から、いちばん急に登る向きと坂の傾きを読み、登る速さを勾配と速度の内積で求めること。勾配と直交する向きが、等高線の向きであることを使うこと。])[
  #strong[(1)]　$nabla h = (-0.002 x, -0.004 y)$ なので、点 $(-50, 50)$ では $nabla h = (0.1, -0.2)$ です。いちばん急な登り坂の傾きは
  $ |nabla h| = sqrt(0.01 + 0.04) = sqrt(0.05) approx 0.22 $
  で、1 m 進むと約 0.22 m 登ります。

  #strong[(2)]　いちばん急に登れる向きは、$nabla h$ を大きさで割った
  $ (0.1, -0.2) \/ sqrt(0.05) = (1, -2) \/ sqrt(5) approx (0.45, -0.89) $
  です。高さが変わらない向きは、これと直交する $(2, 1) \/ sqrt(5) approx (0.89, 0.45)$ と、その反対の $(-2, -1) \/ sqrt(5)$ です（$(2, 1) dot (1, -2) = 0$）。

  #strong[(3)]　連鎖律を勾配で書くと、登る速さは $nabla h dot bold(v) = 0.1 times 0.3 + (-0.2) times (-0.4) = 0.11$~m/s です。
]
]

#block(breakable:false)[
#answer("s8.3", [8.3], aim: [原点からの距離だけで決まる関数の勾配を、成分の計算と合成関数の微分の両方で求めること。勾配の向きと大きさを読むこと。])[
  #strong[(1)]　$r^2 = x^2 + y^2 + z^2$ なので、$nabla (r^2) = (2 x, 2 y, 2 z) = 2 bold(r)$ です。

  #strong[(2)]　合成関数の微分を使います。$partial r \/ partial x=x \/ r$ なので
  $ (partial (1\/r))/(partial x)=-1/r^2 (partial r)/(partial x)=-1/r^2 x/r=-x/r^3 $
  です。$y$、$z$ も同じ形なので
  $ nabla (1 / r) = (-x / r^3, -y / r^3, -z / r^3) = -bold(r) / r^3 $
  です。大きさは $r \/ r^3 = 1 \/ r^2$ で、向きは $-bold(r)$ の向き、つまり原点へ向かう向きです。原点に近づくほど $1 \/ r$ は大きくなるので、いちばん急に増える向きが原点向きなのは自然です。

  #strong[(3)]　合成関数の微分から $partial f \/ partial x = g'(r) (partial r \/ partial x) = g'(r) x \/ r$ で、$y$、$z$ も同じ形です。したがって
  $ nabla f = g'(r) (x / r, y / r, z / r) = g'(r) nabla r = g'(r) hat(bold(r)) $
  です。$g = r^2$ なら $g' = 2 r$ で $2 r hat(bold(r)) = 2 bold(r)$、$g = 1 \/ r$ なら $g' = -1 \/ r^2$ で $-hat(bold(r)) \/ r^2 = -bold(r) \/ r^3$ となり、(1)・(2) と一致します。
]
]

#block(breakable:false)[
#answer("s8.4", [8.4], aim: [勾配が、関数が一定の値をとる面に垂直であることを使って、面に接する平面を求めること。])[
  #strong[(1)]　$nabla f = (2 x, 2 y, 2 z)$ なので、点 $(1, 2, 2)$ では $nabla f = (2, 4, 4) = 2 times (1, 2, 2)$ で、位置ベクトル $(1, 2, 2)$ の2倍です。同じ向きを向いています。球面は $f = 9$ の面なので、球面の上をどう動いても $f$ は変わらず、連鎖律から $nabla f dot bold(v) = 0$ です。球面に接するどの向きの速度とも直交するので、$nabla f$ は球面に垂直です。

  #strong[(2)]　$(x - 1, y - 2, z - 2)$ と $(2, 4, 4)$ の内積が0なので
  $ 2 (x - 1) + 4 (y - 2) + 4 (z - 2) = 0 $
  です。展開して2で割ると、$x + 2 y + 2 z = 9$ です（点 $(1, 2, 2)$ を入れると $1 + 4 + 4 = 9$ で、たしかに満たします）。(1) から $nabla f$ は球面に垂直なので、この平面は、点 $(1, 2, 2)$ で球面に接する平面です。
]
]
