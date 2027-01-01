#import "/template/physics.typ": *

#ans-chapter([第7節　静電ポテンシャル])

#answer("s7.1", [7.1], aim: [与えられた電場の回転を成分で計算して渦なしであることを確かめ、座標軸に平行な道で線積分してポテンシャルを作ること。勾配をとって電場に戻ることを確かめること。])[
  #strong[(1)]　$E_z = 0$ で、$E_x$、$E_y$ は $z$ を含まないので、回転の $x$ 成分 $partial E_z \/ partial y - partial E_y \/ partial z$ と $y$ 成分 $partial E_x \/ partial z - partial E_z \/ partial x$ は0です。$z$ 成分は
  $ (partial E_y) / (partial x) - (partial E_x) / (partial y) = E_0 / a^2 (2 x - 2 x) = 0 $
  です。$op("rot") bold(E) = bold(0)$ です。

  #strong[(2)]　3つの区間に分けて、$-integral bold(E) dot dif bold(r)$ を足します。
  - 原点から $(x, 0, 0)$ まで：$y = 0$ の上では $E_x = 0$ なので、0です。
  - $(x, 0, 0)$ から $(x, y, 0)$ まで：進む向きは $y$ の向きで、$E_y = (E_0 \/ a^2) (x^2 - y'^2)$ です。
  $ -integral_0^y E_0 / a^2 (x^2 - y'^2) dif y' = -E_0 / a^2 (x^2 y - y^3 / 3) $
  - $(x, y, 0)$ から $(x, y, z)$ まで：$E_z = 0$ なので、0です。

  したがって
  $ phi = -E_0 / a^2 (x^2 y - y^3 / 3) $
  です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　偏微分すると
  $ -(partial phi) / (partial x) = E_0 / a^2 2 x y, quad -(partial phi) / (partial y) = E_0 / a^2 (x^2 - y^2), quad -(partial phi) / (partial z) = 0 $
  で、$bold(E)$ に戻ります。発散は $(E_0 \/ a^2) (2 y - 2 y + 0) = 0$ なので、ガウスの法則の微分形から $rho = 0$ で、この領域に電荷はありません。
  ]
]

#block(breakable:false)[
#answer("s7.2", [7.2], aim: [電場を無限遠（または基準の点）から線積分してポテンシャルを求めること。電場が0の領域ではポテンシャルが一定になることと、無限に長い直線の電荷では無限遠を基準にできないことを確かめること。])[
  #strong[(1)]　殻の外（$r >= R$）の電場は点電荷と同じなので、ポテンシャルも点電荷と同じで、$phi(r) = Q \/ (4 pi epsilon_0 r)$ です。殻の中では電場が0なので、表面から中へ進んでもポテンシャルは変わらず
  $ phi(r) = Q / (4 pi epsilon_0 R) quad (r <= R) $
  で一定です。電場は0でも、ポテンシャルは0ではありません。

  #strong[(2)]　電場の大きさは $lambda \/ (2 pi epsilon_0 s)$ で、距離に反比例してゆっくりしか弱まりません。無限遠から距離 $s$ まで線積分すると
  $ -integral_infinity^s lambda / (2 pi epsilon_0 s') dif s' = lambda / (2 pi epsilon_0) [ln s']_s^infinity $
  となり、$ln s'$ が限りなく大きくなるので、値が決まりません。電荷が無限に遠くまで広がっているためです。基準を距離 $s_0$ の点にすると
  $ phi(s) = -integral_(s_0)^s lambda / (2 pi epsilon_0 s') dif s' = -lambda / (2 pi epsilon_0) ln s / s_0 $
  です。$s = a$ と $s = b$ の点の差は
  $ phi(a) - phi(b) = lambda / (2 pi epsilon_0) (ln b / s_0 - ln a / s_0) = lambda / (2 pi epsilon_0) ln b / a $
  で、基準の $s_0$ によりません。
]
]

#block(breakable:false)[
#answer("s7.3", [7.3], aim: [エネルギー保存則 $(1 \/ 2) m v^2 + q' phi = thick "一定"$ を使い、運動エネルギーがすべて静電ポテンシャルエネルギーに変わる点として、いちばん近づく距離を求めること。])[
  原子核から距離 $r$ のところで、$alpha$ 粒子のポテンシャルエネルギーは
  $ U(r) = (2 e) times (79 e) / (4 pi epsilon_0 r) = (158 e^2) / (4 pi epsilon_0 r) $
  です。遠くでは $U = 0$ で、運動エネルギーは $K = 7.7 "MeV"$ です。正面から近づくと、いちばん近づいた点 $d$ で一瞬止まるので、エネルギー保存則から $K = U(d)$ です。

  $K = 7.7 times 10^6 times 1.60 times 10^(-19) "J" = 1.23 times 10^(-12) "J"$ なので
  $ d = (158 e^2 \/ (4 pi epsilon_0)) / K = (158 times 2.31 times 10^(-28)) / (1.23 times 10^(-12)) approx 3.0 times 10^(-14) "m" $
  です。金の原子核の半径（約 $7 times 10^(-15)$~m）よりずっと遠くで止まり、はね返されます。
]
]
