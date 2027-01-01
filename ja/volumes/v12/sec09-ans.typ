#import "/template/physics.typ": *

#ans-chapter([第9節　回転座標系のラグランジアン])

#answer("s9.1", [9.1], aim: [慣性系で止まった物体を回る座標系で書き、回転系の運動方程式を満たすことを確かめること。2つの慣性力の和が、見かけの円運動の中心向きの力になることを読むこと。ステップ2の $T$ が、慣性系での速さで計算した運動エネルギーであることを確かめること。])[
  #strong[(1)]　ステップ1の式を $X$、$Y$ について解くと（両辺に $cos Omega t$、$sin Omega t$ をかけて足し引きすると）
  $ X = x cos Omega t + y sin Omega t, quad Y = -x sin Omega t + y cos Omega t $
  です。$(x, y) = (r_0, 0)$ を入れて、$X = r_0 cos Omega t$、$Y = -r_0 sin Omega t$ です。回る座標系からは、物体は半径 $r_0$ の円の上を、時計回りに角速度 $Omega$ で回って見えます。

  #strong[(2)]　微分すると
  $ dot(X) = -r_0 Omega sin Omega t, quad dot(Y) = -r_0 Omega cos Omega t, quad dot.double(X) = -r_0 Omega^2 cos Omega t, quad dot.double(Y) = r_0 Omega^2 sin Omega t $
  です。2本の方程式を $m$ で割った右辺は、それぞれ
  $ Omega^2 X + 2 Omega dot(Y) = r_0 Omega^2 cos Omega t - 2 r_0 Omega^2 cos Omega t = -r_0 Omega^2 cos Omega t $
  $ Omega^2 Y - 2 Omega dot(X) = -r_0 Omega^2 sin Omega t + 2 r_0 Omega^2 sin Omega t = r_0 Omega^2 sin Omega t $
  で、それぞれ $dot.double(X)$、$dot.double(Y)$ に等しくなります。

  遠心力は外向きに $m Omega^2 r_0$ です。コリオリ力は $2 m Omega (dot(Y), -dot(X)) = -2 m Omega^2 (X, Y)$ で、中心向きに $2 m Omega^2 r_0$ です。和は中心向きに $m Omega^2 r_0$ で、速さ $r_0 Omega$ の円運動に必要な中心向きの力 $m (r_0 Omega)^2 \/ r_0$ に等しくなります。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　(2) の $dot(X)$、$dot(Y)$ を使うと
  $ dot(X) - Omega Y = -r_0 Omega sin Omega t + r_0 Omega sin Omega t = 0, quad dot(Y) + Omega X = -r_0 Omega cos Omega t + r_0 Omega cos Omega t = 0 $
  なので、ステップ2の $(dot(X) - Omega Y)^2 + (dot(Y) + Omega X)^2$ が0で、$T = 0$ です。$T$ は慣性系での速さで計算した運動エネルギーで、物体は慣性系では止まっているからです。

  回る座標系から見て円の上を動いていても、$T$ は0です。
  ]
]

#pagebreak(weak:true)
#answer("s9.2", [9.2], aim: [回る輪のビーズで、つり合いの位置と小さな振動の角振動数を数で求めること。$theta_0$ のまわりで方程式を1次の近似で展開すること。])[
  #strong[(1)]　$sqrt(g \/ R) = sqrt(9.8 \/ 0.20)$~rad/s $= sqrt(49)$~rad/s $= 7.0$~rad/s です。

  #strong[(2)]　$Omega = 5.0$~rad/s は 7.0 rad/s より小さいので、最下点は安定です。角振動数は
  $ sqrt(g \/ R - Omega^2) = sqrt(49 - 25) "rad/s" = sqrt(24) "rad/s" approx 4.9 "rad/s" $
  です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$cos theta_0 = g \/ (R Omega^2) = 9.8 \/ (0.20 times 100) = 0.49$ なので、$theta_0 approx 61 degree$ です（$cos 60 degree = 0.50$ より 0.01 小さいので、1次の近似で $60 degree$ より $0.01 \/ (sin 60 degree) approx 0.012$~rad $approx 0.7 degree$ 大きい角です）。方程式の右辺を $f(theta) = Omega^2 sin theta cos theta - (g \/ R) sin theta$ と書くと、$f(theta_0) = 0$ です。$theta = theta_0 + xi$ として、$xi$ について1次の近似をすると、$dot.double(xi) approx f'(theta_0) xi$ です（この「′」は $theta$ での微分で、第9節の回転系での加速度 $bold(a)'$ を表す「′」とは意味が違います）。
  $ f'(theta) = Omega^2 (cos^2 theta - sin^2 theta) - g / R cos theta $
  です。つり合いの条件 $g \/ R = Omega^2 cos theta_0$ を入れると
  $ f'(theta_0) = Omega^2 cos^2 theta_0 - Omega^2 sin^2 theta_0 - Omega^2 cos^2 theta_0 = -Omega^2 sin^2 theta_0 $
  です。したがって、ずれは $dot.double(xi) approx -Omega^2 sin^2 theta_0 dot xi$ に従い、角振動数 $Omega sin theta_0$ の単振動をします。$sin theta_0 = sqrt(1 - 0.49^2) approx 0.87$ なので、$10 times 0.87$~rad/s $approx 8.7$~rad/s です。
  ]
]

#block(breakable:false)[
#answer("s9.3", [9.3], aim: [回転系のラグランジアンから、もう1本の運動方程式を自分で導くこと。コリオリ力の向きを、式から読むこと。])[
  偏微分は
  $ (partial L) / (partial dot(Y)) = m dot(Y) + m Omega X, quad (partial L) / (partial Y) = -m Omega dot(X) + m Omega^2 Y - (partial U) / (partial Y) $
  です。1つ目を時刻で微分すると $m dot.double(Y) + m Omega dot(X)$ なので、ラグランジュ方程式は
  $ m dot.double(Y) + m Omega dot(X) + m Omega dot(X) - m Omega^2 Y + (partial U) / (partial Y) = 0 $
  で、$m dot.double(Y) = -partial U \/ partial Y + m Omega^2 Y - 2 m Omega dot(X)$ です。

  $dot(X) > 0$、$dot(Y) = 0$ のとき、コリオリ力は $2 m Omega (dot(Y), -dot(X)) = (0, -2 m Omega dot(X))$ で、$-Y$ の向きです。$z$ 軸の上から見て、$+X$ の向きに進む物体の右手側が $-Y$ の向きなので、反時計回りに回る座標系では、コリオリ力は物体を進む向きの右へ曲げます。
]
]
