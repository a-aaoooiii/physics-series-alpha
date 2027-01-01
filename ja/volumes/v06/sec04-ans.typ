#import "/template/physics.typ": *

#ans-chapter([第4節　極座標の運動方程式])

#block(breakable:false)[
#answer("s4.1", [4.1], aim: [極座標の単位ベクトルを成分で書き、直交すること、$phi$ で微分すると互いに移り合うことを確かめること。])[
  #strong[(1)]　$cos (pi \/ 3) = 1 \/ 2$、$sin (pi \/ 3) = sqrt(3) \/ 2$ なので
  $ bold(e)_r = (1 / 2, sqrt(3) / 2), quad bold(e)_phi = (-sqrt(3) / 2, 1 / 2) $
  です。大きさはどちらも $sqrt(1 \/ 4 + 3 \/ 4) = 1$ で、内積は $-sqrt(3) \/ 4 + sqrt(3) \/ 4 = 0$ なので直交します。

  #strong[(2)]　$phi$ で微分すると、$cos phi$ は $-sin phi$ に、$sin phi$ は $cos phi$ になるので、$bold(e)_r$ を $phi$ で微分すると $(-sin phi, cos phi) = bold(e)_phi$ です。$bold(e)_phi$ を微分すると $(-cos phi, -sin phi) = -bold(e)_r$ です。
]
]

#block(breakable:false)[
#answer("s4.2", [4.2], aim: [極座標の速度と加速度の式に、具体的な $r(t)$、$phi(t)$ を入れて計算すること。速さの変わる円運動の加速度を、極座標の式で求めること。])[
  #strong[(1)]　$r' = b$、$phi' = omega$ なので、速度の $bold(e)_r$ 成分は $r' = b$、$bold(e)_phi$ 成分は $r phi' = b omega t$ です。2つは直交する向きの成分なので、速さは
  $ sqrt(b^2 + b^2 omega^2 t^2) = b sqrt(1 + omega^2 t^2) $
  です。時刻とともに速くなります。加速度は、$r'' = 0$、$phi'' = 0$ なので
  $ r'' - r phi'^2 = -b omega^2 t, quad 2 r' phi' + r phi'' = 2 b omega $
  です。$bold(e)_r$ 成分は中心向きで、だんだん大きくなります。$bold(e)_phi$ 成分は一定です。

  #strong[(2)]　$r = R$ なので $r' = r'' = 0$、$phi' = alpha t$、$phi'' = alpha$ です。
  $ r'' - r phi'^2 = -R alpha^2 t^2, quad 2 r' phi' + r phi'' = R alpha $
  です。大きさは $sqrt(R^2 alpha^4 t^4 + R^2 alpha^2) = R alpha sqrt(1 + alpha^2 t^4)$ です。$t = 0$ では $bold(e)_r$ 成分が0で、接線の向き（$bold(e)_phi$）の $R alpha$ だけです。$t$ が大きくなると、中心向きの成分 $R alpha^2 t^2$ が大きくなり、加速度はだんだん中心を向くようになります。
]
]

#block(breakable:false)[
#answer("s4.3", [4.3], aim: [極座標の速度の成分から速さを求めること。同じ結果を直交座標の成分から確かめること。])[
  #strong[(1)]　$bold(v) = r' bold(e)_r + r phi' bold(e)_phi$ で、$bold(e)_r dot bold(e)_r = bold(e)_phi dot bold(e)_phi = 1$、$bold(e)_r dot bold(e)_phi = 0$ なので
  $ |bold(v)|^2 = bold(v) dot bold(v) = r'^2 + r^2 phi'^2 $
  です。

  #strong[(2)]　積の微分と合成関数の微分から
  $ x' = r' cos phi - r phi' sin phi, quad y' = r' sin phi + r phi' cos phi $
  です。2乗して足すと、$2 r' r phi' cos phi sin phi$ の項は打ち消し合い
  $ x'^2 + y'^2 = r'^2 (cos^2 phi + sin^2 phi) + r^2 phi'^2 (sin^2 phi + cos^2 phi) = r'^2 + r^2 phi'^2 $
  です。
]
]

#block(breakable:false)[
#answer("s4.4", [4.4], aim: [中心力の運動方程式の2つの成分から、角運動量保存と、円軌道の条件を導くこと。])[
  #strong[(1)]　中心力は $bold(e)_phi$ 成分をもたないので、運動方程式の $bold(e)_phi$ 成分は
  $ m / r (dif (r^2 phi')) / (dif t) = 0 $
  です。したがって $r^2 phi'$ は一定で、$m r^2 phi'$ も一定です。

  #strong[(2)]　$r = R$ が一定なので、$R^2 phi'$ が一定から $phi'$ も一定です。$r'' = 0$ なので、$bold(e)_r$ 成分の式 $m (r'' - r phi'^2) = f(r)$ は $f(R) = -m R phi'^2$ になります。中心力は中心向き（$f < 0$）でなければなりません。

  #strong[(3)]　$-G M m \/ R^2 = -m R phi'^2$ から $phi'^2 = G M \/ R^3$ です。反時計回りに回るとき（$phi' > 0$）は
  $ phi' = sqrt((G M) / R^3) $
  で、時計回りなら $phi' = -sqrt(G M \/ R^3)$ です。どちらの向きでも、半径が大きいほどゆっくり回ります。
]
]
