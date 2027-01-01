#import "/template/physics.typ": *

#ans-chapter([第1節　一般化座標])

#block(breakable:false)[
#answer("s1.1", [1.1], aim: [拘束の条件を式で書き、座標の数から独立な拘束の条件の数を引いて、自由度を数えること。自由度と同じ数の一般化座標を選ぶこと。])[
  #strong[(1)]　平面の上の2つのおもりの座標 $(x_1, y_1)$、$(x_2, y_2)$ は4つです。拘束の条件は
  $ (x_1 - x_2)^2 + (y_1 - y_2)^2 = d^2 $
  の1本なので、自由度は $4 - 1 = 3$ です。一般化座標には、棒の中点の座標 $(X, Y)$ と、棒が $x$ 軸となす角 $phi$ を選べます。
  $ x_1 = X + d / 2 cos phi, quad y_1 = Y + d / 2 sin phi, quad x_2 = X - d / 2 cos phi, quad y_2 = Y - d / 2 sin phi $
  で、$X$、$Y$、$phi$ がどんな値でも、拘束の条件は自動的に満たされます。

  #strong[(2)]　空間の点の座標は3つで、拘束の条件 $x^2 + y^2 + z^2 = R^2$ が1本なので、自由度は $3 - 1 = 2$ です。地球の上の場所を、緯度と経度の2つで表せることと同じです。

  #strong[(3)]　3つのおもりの座標は $3 times 3 = 9$ つです。3本の棒の長さを $d_(12)$、$d_(23)$、$d_(31)$ とすると、拘束の条件は $|bold(r)_1 - bold(r)_2| = d_(12)$、$|bold(r)_2 - bold(r)_3| = d_(23)$、$|bold(r)_3 - bold(r)_1| = d_(31)$ の3本で、自由度は $9 - 3 = 6$ です。三角形の1つの頂点の位置（3つ）と、三角形の向き（3つの角）で決まります。形の変わらない物体（剛体）の自由度は6です。
]
]

#block(breakable:false)[
#answer("s1.2", [1.2], aim: [支点が動く振り子で、位置が一般化座標と時刻の両方による場合を書くこと。速度を連鎖律で求め、運動エネルギーを $theta$、$dot(theta)$、$t$ で表すこと。])[
  #strong[(1)]　おもりは、支点 $(A cos omega t, 0)$ から、鉛直下向きと角 $theta$ をなす向きに $ell$ だけ離れているので
  $ x = A cos omega t + ell sin theta, quad y = -ell cos theta $
  です。

  #strong[(2)]　$theta$ も時刻の関数なので、それぞれを $t$ で微分すると
  $ dot(x) = -A omega sin omega t + ell dot(theta) cos theta, quad dot(y) = ell dot(theta) sin theta $
  です。2乗して足すと、$ell^2 dot(theta)^2 (cos^2 theta + sin^2 theta) = ell^2 dot(theta)^2$ なので
  $ T = 1 / 2 m (A^2 omega^2 sin^2 omega t - 2 A omega ell dot(theta) sin omega t cos theta + ell^2 dot(theta)^2) $
  です。$A = 0$（支点が止まっている）とすると、$T = (1 \/ 2) m ell^2 dot(theta)^2$ で、本文の振り子の式に戻ります。
]
]

#pagebreak(weak:true)
#answer("s1.3", [1.3], aim: [3次元で、2つの角を一般化座標に選び、速さの2乗を計算すること。])[
  #strong[(1)]　空間の点の座標3つに、拘束の条件（支点からの距離が $ell$）が1本なので、自由度は2です。糸を水平な面に映した長さは $ell sin theta$ で、その向きが $x$ 軸と角 $phi$ をなすので
  $ x = ell sin theta cos phi, quad y = ell sin theta sin phi, quad z = -ell cos theta $
  です。$x^2 + y^2 + z^2 = ell^2 sin^2 theta + ell^2 cos^2 theta = ell^2$ で、拘束の条件は自動的に満たされます。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$theta$ と $phi$ がどちらも時刻の関数なので、積の微分と合成関数の微分から
  $ dot(x) = ell (dot(theta) cos theta cos phi - dot(phi) sin theta sin phi), quad dot(y) = ell (dot(theta) cos theta sin phi + dot(phi) sin theta cos phi) $
  $ dot(z) = ell dot(theta) sin theta $
  です。$dot(x)^2 + dot(y)^2$ を展開すると、$dot(theta) dot(phi)$ を含む項は、次の2つが打ち消し合います。
  $ -2 ell^2 dot(theta) dot(phi) cos theta sin theta cos phi sin phi, quad +2 ell^2 dot(theta) dot(phi) cos theta sin theta sin phi cos phi $
  残りは $cos^2 phi + sin^2 phi = 1$ でまとまって
  $ dot(x)^2 + dot(y)^2 = ell^2 (dot(theta)^2 cos^2 theta + dot(phi)^2 sin^2 theta) $
  です。$dot(z)^2 = ell^2 dot(theta)^2 sin^2 theta$ を足すと、$cos^2 theta + sin^2 theta = 1$ から
  $ dot(x)^2 + dot(y)^2 + dot(z)^2 = ell^2 (dot(theta)^2 + dot(phi)^2 sin^2 theta) $
  です。$theta$ を一定（$dot(theta) = 0$）にすると、おもりは半径 $ell sin theta$ の水平な円の上を回り、速さは $ell |dot(phi)| sin theta$ で、これと合います。
  ]
]
