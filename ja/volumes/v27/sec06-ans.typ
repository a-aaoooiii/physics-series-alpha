#import "/template/physics.typ": *

#ans-chapter([第6節　ポアソン方程式のグリーン関数])

#block(breakable:false)[
#answer("s6.1", [6.1], aim: [点の源のグリーン関数を、デルタ関数の「湧き出し」とガウスの定理から求める方法を、平面でも使えるようにし、線電荷のポテンシャルと結びつけること。])[
  #strong[(1)]　$G$ が $s$ だけの関数なら、$nabla G$ は半径の向きで、円の上では大きさが一定です。平面のガウスの定理（第25巻第7節）によると、円内の発散の積分は円周を外へ出る流束に等しくなります。$op("div") nabla G = nabla^2 G = -delta^2$ なので
  $ integral.cont nabla G dot hat(bold(n)) dif ell = integral nabla^2 G dif S = -integral delta^2 (bold(r) - bold(r)') dif S = -1 $
  です。

  #strong[(2)]　円の上では、$nabla G dot hat(bold(n))$ は $G$ の $s$ での微分で、一定です。(1) の左辺は、それと円周 $2 pi s$ の積なので
  $ 2 pi s (upright(d) G) / (upright(d) s) = -1, quad (upright(d) G) / (upright(d) s) = -1 / (2 pi s) $
  です。積分すると
  $ G = -1 / (2 pi) ln s + med "定数" $
  です。線電荷 $lambda$ のポテンシャル（第17巻第8節）は $-(lambda \/ (2 pi epsilon_0)) ln s + med "定数"$ なので、$G$ は、線密度を $epsilon_0$ としたときのポテンシャルに対応します。

  平面のグリーン関数は、3次元で見ると、$z$ の向きにのびた線電荷のポテンシャルです。
]
]

#block(breakable:false)[
#answer("s6.2", [6.2], aim: [平面の上の値から空間のポテンシャルを求める積分を、具体的な境界の値で計算し、境目の真上で平均の値になることを確かめること。])[
  #strong[(1)]　$A^2 = (x - x')^2 + z^2$ とおくと、$y'$ の積分は $2 \/ A^2$ です。平面の上の値は $x' > 0$ だけで $V_0$ なので
  $ phi(x, z) = z / (2 pi) V_0 integral_0^infinity 2 / ((x - x')^2 + z^2) dif x' = (z V_0) / pi integral_0^infinity (dif x') / ((x' - x)^2 + z^2) $
  です。

  #strong[(2)]　$integral dif u \/ (u^2 + z^2) = (1 \/ z) arctan(u \/ z)$ で、$u = x' - x$ は $-x$ から $infinity$ まで動くので
  $ phi(x, z) = V_0 / pi (pi / 2 - arctan(-x / z)) = V_0 / pi (pi / 2 + arctan x / z) $
  です。境目の真上（$x = 0$）では $V_0 \/ 2$ で、2つの値の平均です。$z -> 0$ では、$x > 0$ なら $arctan(x \/ z) -> pi \/ 2$ で $V_0$、$x < 0$ なら $-pi \/ 2$ で0になり、平面の上の値に戻ります。

  $arctan(x \/ z)$ が一定の線は、境目の線を通る半平面なので、等ポテンシャル面は、境目の線のまわりに扇のように開いた半平面です。
]
]

#pagebreak(weak:true)
#answer("s6.3", [6.3], aim: [球の中のグリーン関数の法線の微分を計算して、球の内部のポテンシャルを球面の上の値の積分で表し、平均値の性質がそこから出ることを確かめること。])[
  #strong[(1)]　源を $bold(r)$（$0<r<R$）に置くと、像は $(R^2 \/ r^2) bold(r)$ にあり、$G_"D" (bold(r)', bold(r)) = (1 \/ (4 pi)) (1 \/ ell - (R \/ r) \/ ell_"i")$ です（$ell_"i" = abs(bold(r)' - (R^2 \/ r^2) bold(r))$）。$bold(r)$ と $bold(r)'$ のなす角を $gamma$ とすると
  $ ell^2 = r'^2 + r^2 - 2 r' r cos gamma, quad ell_"i"^2 = r'^2 + R^4 / r^2 - 2 r' R^2 / r cos gamma $
  です。$r'$ で微分すると
  $ (partial) / (partial r') 1 / ell = -(r' - r cos gamma) / ell^3, quad (partial) / (partial r') 1 / ell_"i" = -(r' - (R^2 \/ r) cos gamma) / ell_"i"^3 $
  です。$r' = R$ では、本文ステップ6と同じ計算で $ell_"i" = (R \/ r) ell$ なので、$ell_"i"^3 = (R^3 \/ r^3) ell^3$ です。
  $ (partial G_"D") / (partial r') = 1 / (4 pi ell^3) (-(R - r cos gamma) + R / r (R - R^2 / r cos gamma) r^3 / R^3) = 1 / (4 pi ell^3) (-R + r cos gamma + r^2 / R - r cos gamma) $
  で、$cos gamma$ の項が打ち消し合い、$-(R^2 - r^2) \/ (4 pi R ell^3)$ です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(2)]　球の中に電荷はないので、ステップ3の式で体積の積分は0です。外向きの法線は $r'$ の向きなので、$partial \/ partial n' = partial \/ partial r'$ です。面積要素は $dif S' = R^2 dif Omega'$ なので
  $ phi(bold(r)) = -integral.surf phi (partial G_"D") / (partial r') R^2 dif Omega' = (R (R^2 - r^2)) / (4 pi) integral.surf thin (phi(bold(r)')) / ell^3 dif Omega' $
  です。中心 $r = 0$ では $ell = R$ なので、$phi(bold(0)) = (R^3 \/ (4 pi R^3)) integral.surf phi dif Omega'$ で、球面の上の平均です。第18巻第6節の平均値の性質が、ここから出てきます。
  ]
]
