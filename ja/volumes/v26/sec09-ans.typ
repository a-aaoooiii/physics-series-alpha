#import "/template/physics.typ": *

#ans-chapter([第9節　軸対称な静電場])

#block(breakable:false)[
#answer("s9.1", [9.1], aim: [球面の上の値を $P_l$ の有限の和に直し、中と外の解をそれぞれ作ること。全電荷が $l = 0$ の項だけで決まることと、中心の値が球面の上の平均になることを確かめること。])[
  #strong[(1)]　$P_2 = (3 cos^2 theta - 1) \/ 2$ から、$cos^2 theta = (1 + 2 P_2) \/ 3 = (P_0 + 2 P_2) \/ 3$ です。$c_0 = V_0 \/ 3$、$c_2 = 2 V_0 \/ 3$ なので、本文のステップ1から
  $ phi_"中" = V_0 / 3 + (2 V_0) / 3 (r / R)^2 P_2 (cos theta), quad phi_"外" = V_0 / 3 R / r + (2 V_0) / 3 (R / r)^3 P_2 (cos theta) $
  です。

  #strong[(2)]　遠くでは、外のポテンシャルの $1 \/ r$ の項 $V_0 R \/ (3 r)$ だけが残ります。これを、全電荷 $Q$ の点電荷のポテンシャル $Q \/ (4 pi epsilon_0 r)$ と比べて
  $ Q = (4 pi epsilon_0 V_0 R) / 3 $
  です。$l>=1$ の項を球面で積分すると、$P_0$ との直交性から0になります。

  #strong[(3)]　中心の値は $phi_"中" (0) = V_0 \/ 3$ です。球面の上の平均は、方位角で積分して
  $ 1 / (4 pi) integral_0^pi V_0 cos^2 theta dot 2 pi sin theta dif theta = V_0 / 2 integral_(-1)^1 x^2 dif x = V_0 / 3 $
  で（$x = cos theta$ とおきました）、等しくなっています。
]
]

#block(breakable:false)[
#answer("s9.2", [9.2], aim: [$l = 0$ と $l = 1$ の項を重ね合わせて、遠くの条件と球面の条件を同時に満たすこと。表面の電荷の符号の条件を求めること。])[
  #strong[(1)]　$V_0 R \/ r$ は $l = 0$ の $B_0 \/ r$ の形、$-E_0 (r - R^3 \/ r^2) cos theta$ は $l = 1$ の形なので、どちらもラプラス方程式を満たし、和も満たします。$r = R$ では、第2項が0になり、すべての $theta$ で $phi = V_0$ です。遠くでは、第1項が0に近づき、$phi -> -E_0 r cos theta = -E_0 z$ です。解の一意性から、これが求める解です。

  #strong[(2)]　$r$ で微分して符号を変えると
  $ E_r = -(partial phi) / (partial r) = (V_0 R) / r^2 + E_0 (1 + (2 R^3) / r^3) cos theta $
  で、$r = R$ では $V_0 \/ R + 3 E_0 cos theta$ です。したがって
  $ sigma = epsilon_0 (V_0 / R + 3 E_0 cos theta) $
  です。いちばん小さいのは $cos theta = -1$（電場と逆の向きの極）で、そこでも正であるための条件は $V_0 \/ R > 3 E_0$、つまり $V_0 > 3 E_0 R$ です。
]
]

#block(breakable:false)[
#answer("s9.3", [9.3], aim: [面電荷を $P_l$ に展開して、本文のステップ3の式で中と外を求めること。全電荷も双極子モーメントも0のとき、遠くの場がどう弱まるかを読むこと。])[
  #strong[(1)]　$P_2=(3 cos^2 theta-1) \/ 2$ と書きます。球面の値を $C P_2$ とおくと、中と外でそれぞれ $(r \/ R)^2$ と $(R \/ r)^3$ をかけます。$r=R$ で電場の差は $(3+2)C P_2 \/ R=sigma_0 P_2 \/ epsilon_0$ です。したがって
  $ phi_"中" = (sigma_0 R) / (5 epsilon_0) (r / R)^2 P_2 (cos theta), quad phi_"外" = (sigma_0 R) / (5 epsilon_0) (R / r)^3 P_2 (cos theta) $
  です。

  #strong[(2)]　外のポテンシャルには $l = 0$（$1 \/ r$）と $l = 1$（$1 \/ r^2$）の項がなく、$l = 2$ の項だけです。遠くのポテンシャルは $1 \/ r^3$ に比例して小さくなります（4重極の場）。
]
]
