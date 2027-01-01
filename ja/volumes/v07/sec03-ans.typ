#import "/template/physics.typ": *

#ans-chapter([第3節　角速度ベクトル])

#block(breakable:false)[
#answer("s3.1", [3.1], aim: [角速度ベクトルと位置ベクトルの外積で速度を求め、その大きさと向きを確かめること。])[
  #strong[(1)]　外積の成分の式から
  $ bold(v) = bold(omega) times bold(r) &= (0 times 5.0 - 2.0 times 4.0, quad 2.0 times 3.0 - 0 times 5.0, quad 0 times 4.0 - 0 times 3.0) \
  &= (-8.0, 6.0, 0) "m/s" $
  です。大きさは $sqrt(64 + 36) = 10$~m/s です。軸（$z$ 軸）からの距離は $sqrt(3.0^2 + 4.0^2) = 5.0$~m で、$5.0 times 2.0 = 10$ なので、等しくなります。

  #strong[(2)]　$bold(v) dot bold(omega) = 0 + 0 + 0 = 0$、$bold(v) dot bold(r) = -24 + 24 + 0 = 0$ なので、どちらにも垂直です。
]
]

#block(breakable:false)[
#answer("s3.2", [3.2], aim: [地表の点の自転による速さを求めること。外積の計算で、速度の向きが東向きであることを確かめること。])[
  #strong[(1)]　軸からの距離は $R cos 60 degree$ なので
  $ v = omega R cos 60 degree = 7.29 times 10^(-5) times 6.37 times 10^6 times 0.500 approx 232 "m/s" $
  です。

  #strong[(2)]　$bold(omega) = (0, 0, omega)$ なので
  $ bold(omega) times bold(r) &= (0 times R sin lambda - omega times 0, quad omega R cos lambda - 0 times R sin lambda, quad 0 times 0 - 0 times R cos lambda) \
  &= (0, omega R cos lambda, 0) $
  です。速度は $y$ の正の向き（東向き）で、大きさは $omega R cos lambda$ です。
]
]

#block(breakable:false)[
#answer("s3.3", [3.3], aim: [回る物体に固定されたベクトルの大きさと、角速度の向きの成分が変わらないことを、内積の微分で示すこと。])[
  #strong[(1)]　内積の微分から
  $ (dif) / (dif t) (bold(A) dot bold(A)) = 2 bold(A) dot (dif bold(A)) / (dif t) = 2 bold(A) dot (bold(omega) times bold(A)) = 0 $
  です。$bold(omega) times bold(A)$ は $bold(A)$ に垂直なので、内積は0です。したがって $|bold(A)|$ は変わりません。

  #strong[(2)]　$bold(omega)$ は一定なので、$upright(d) (bold(A) dot bold(omega)) \/ upright(d) t = (bold(omega) times bold(A)) dot bold(omega) = 0$ です（$bold(omega) times bold(A)$ は $bold(omega)$ に垂直）。$bold(A)$ の $bold(omega)$ の向きの成分は一定なので、$bold(A)$ の先は、$bold(omega)$ に垂直な1つの平面の上にあります。さらに (1) から $|bold(A)|$ も一定なので、$bold(omega)$ に垂直な成分の大きさも一定です。$bold(A)$ の先は、その平面の上で、軸から一定の距離を保って動くので、円を描きます。
]
]

#block(breakable:false)[
#answer("s3.4", [3.4], aim: [回転台の角速度と、回転台に対する角速度を、ベクトルとして足すこと。足した角速度ベクトルで速度を求めること。])[
  #strong[(1)]　回転台の角速度は $(0, 0, 2.0)$~rad/s、円板の回転台に対する角速度は $(10, 0, 0)$~rad/s なので、ステップ4から
  $ bold(omega) = (10, 0, 2.0) "rad/s" $
  です。大きさは $sqrt(100 + 4.0) approx 10.2$~rad/s です。

  #strong[(2)]　円板の中心は回転台の軸の上にあり、動かないので、速度は $bold(omega) times bold(r)$ です。
  $ bold(v) &= (10, 0, 2.0) times (0, 0.10, 0) \
  &= (0 times 0 - 2.0 times 0.10, quad 2.0 times 0 - 10 times 0, quad 10 times 0.10 - 0 times 0) = (-0.20, 0, 1.0) "m/s" $
  です。円板の回転による上向きの $1.0$~m/s と、回転台の回転による $-x$ の向きの $0.20$~m/s を足したものになっています。
]
]
