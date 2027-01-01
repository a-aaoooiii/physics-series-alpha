#import "/template/physics.typ": *

#ans-chapter([第6節　曲線座標の回転とラプラシアン])

#answer("s6.1", [6.1], aim: [円筒座標の回転の式を、$hat(bold(phi))$ の向きの場と $bold(e)_z$ の向きの場に使うこと。回転の向きから、羽根車の回る向きを読むこと。球座標の回転の式で、剛体の速度の場の回転が $2 omega bold(e)_z$ になることを確かめること。])[
  #strong[(1)]　$E_s = E_z = 0$、$E_phi = s^n$ は $phi$ と $z$ によらないので、0でない可能性があるのは $bold(e)_z$ 成分だけです。
  $ (op("rot") bold(E))_z = 1 / s (partial (s^(n + 1))) / (partial s) = (n + 1) s^(n - 1) $
  です。$n = -1$（渦の場）のとき、$s != 0$ で回転が0になります。

  #strong[(2)]　$E_s = E_phi = 0$、$E_z = a^2 - s^2$ です。$hat(bold(s))$ 成分は $(1 \/ s) partial E_z \/ partial phi = 0$、$bold(e)_z$ 成分も0で
  $ (op("rot") bold(E))_phi = (partial E_s) / (partial z) - (partial E_z) / (partial s) = 0 - (-2 s) = 2 s $
  なので、$op("rot") bold(E) = 2 s hat(bold(phi))$ です。

  #strong[(3)]　第2節のとおり、羽根車の角速度は、羽根車の軸の向きの $(1 \/ 2) op("rot") bold(E) = s hat(bold(phi))$ の成分です。だから、羽根車の軸を $hat(bold(phi))$ の向き（管の軸を囲む円の接線の向き）に向けるといちばん速く回り、$bold(e)_z$ や $hat(bold(s))$ の向きに向けると回りません。回る向きは、$hat(bold(phi))$ の向きに右ねじを進める向きです。たとえば $x$ 軸の上の点では $hat(bold(phi)) = bold(e)_y$ で、管の軸（$z$ 軸）に近い側の羽根は速い流れで $z$ の正の向きに強く押され、遠い側の羽根は弱く押されるので、管の軸に近い側の羽根が $z$ の正の向きへ進む向きに回ります。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$E_r = E_theta = 0$、$E_phi = omega r sin theta$ は $phi$ によらないので、球座標の回転の式から
  $ (op("rot") bold(E))_r = 1 / (r sin theta) (partial (omega r sin^2 theta)) / (partial theta) = 2 omega cos theta, quad (op("rot") bold(E))_theta = -1 / r (partial (omega r^2 sin theta)) / (partial r) = -2 omega sin theta $
  で、$(op("rot") bold(E))_phi = 0$ です。確認問題5.1(3) の $cos theta hat(bold(r)) - sin theta hat(bold(theta)) = bold(e)_z$ から、$op("rot") bold(E) = 2 omega bold(e)_z$ です。$bold(E) = omega r sin theta hat(bold(phi))$ はステップ2の $omega s hat(bold(phi))$ と同じ場なので、ステップ2の円筒座標の結果 $2 omega$（$bold(e)_z$ 成分）と一致します。
  ]
]

#block(breakable:false)[
#answer("s6.2", [6.2], aim: [球座標のラプラシアンの式を、$r$ だけの関数に使うこと。直交座標の計算と比べて確かめ、ラプラシアンが0になる $n$ を求めること。])[
  #strong[(1)]　角によらないので、1つめの項だけが残ります。$r^2 partial (r^n) \/ partial r = n r^(n + 1)$ なので
  $ nabla^2 r^n = 1 / r^2 (dif (n r^(n + 1))) / (dif r) = n (n + 1) r^(n - 2) $
  です。

  #strong[(2)]　$n = 2$ では $2 times 3 times r^0 = 6$ です。直交座標では $r^2 = x^2 + y^2 + z^2$ なので
  $ nabla^2 r^2 = 2 + 2 + 2 = 6 $
  で、一致します。

  #strong[(3)]　$n (n + 1) = 0$ から、$n = 0$（定数）と $n = -1$（$1 \/ r$）です。
]
]

#block(breakable:false)[
#answer("s6.3", [6.3], aim: [円筒座標のラプラシアンの式を使い、$s$ と $phi$ の両方による関数のラプラシアンを計算すること。直交座標に直して確かめること。])[
  #strong[(1)]　$s partial (ln s) \/ partial s = s times (1 \/ s) = 1$ は定数なので
  $ nabla^2 ln s = 1 / s (partial 1) / (partial s) = 0 $
  です（$s != 0$）。

  #strong[(2)]　$f = s^n cos n phi$ では、1つめの項が
  $ 1 / s (partial) / (partial s) (s dot n s^(n - 1)) cos n phi = n^2 s^(n - 2) cos n phi $
  で、2つめの項が $(1 \/ s^2) times (-n^2 s^n cos n phi) = -n^2 s^(n - 2) cos n phi$ です。$z$ の項は0なので、合わせて0です。

  #strong[(3)]　$s^2 cos 2 phi = s^2 (cos^2 phi - sin^2 phi) = x^2 - y^2$ です。$nabla^2 (x^2 - y^2) = 2 - 2 = 0$ で、一致します。
]
]
