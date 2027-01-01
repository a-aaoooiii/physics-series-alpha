#import "/template/physics.typ": *

#ans-chapter([第6節　ガウスの法則の微分形])

#block(breakable:false)[
#answer("s6.1", [6.1], aim: [軸対称な電場の発散の式で、電場から電荷密度を求めること。求めた電荷密度を積分した結果を、積分形のガウスの法則でも確かめること。])[
  #strong[(1)]　軸対称な場の発散は $(1 \/ s) dif (s E) \/ upright(d) s$ です。$s E = E_0 s^4 \/ a^3$ なので
  $ rho = epsilon_0 op("div") bold(E) = epsilon_0 / s (4 E_0 s^3) / a^3 = (4 epsilon_0 E_0 s^2) / a^3 $
  です。軸上では $s$ で割れないので $bold(E)=(E_0\/a^3)(x^2+y^2)(x,y,0)$ に戻します。原点を通る軸では $x=y=0$ で、発散も0です。

  #strong[(2)]　円柱を、半径 $s$、厚さ $dif s$ の薄い円筒に分けます。長さあたりの体積は $2 pi s dif s$ なので、長さあたりの電荷は
  $ lambda = integral_0^a (4 epsilon_0 E_0 s^2) / a^3 2 pi s dif s = (8 pi epsilon_0 E_0) / a^3 times a^4 / 4 = 2 pi epsilon_0 E_0 a $
  です。積分形でも確かめます。半径 $a$、長さ $ell$ の円柱の流束は、側面だけから $E_0 times 2 pi a ell$ です（$s = a$ で $E = E_0$）。

  これが $lambda ell \/ epsilon_0$ に等しいので、$lambda = 2 pi epsilon_0 E_0 a$ で、一致します。
]
]

#pagebreak(weak:true)
#answer("s6.2", [6.2], aim: [直交座標の成分で発散を計算して、電荷密度を求めること。一様な電荷密度の球について、体積積分と流束の2つの方法で全電荷を求め、ガウスの定理が成り立っていることを確かめること。点電荷の電荷密度をデルタ関数で書くこと。どんな球でも成り立つ流束の式から、ステップ1・2の考え方で各点の式を導くこと。])[
  #strong[(1)]　はじめの項の発散は
  $ alpha + alpha - 2 alpha = 0 $
  です。うしろの項は原点の点電荷 $q$ の電場なので、ステップ4から、発散は $q delta^3 (bold(r)) \/ epsilon_0$ です。したがって $rho = q delta^3 (bold(r))$ で、電荷は原点の点電荷だけです。

  原点の外では、電場は0ではありませんが、電荷はありません。

  #strong[(2)]　発散は $alpha + alpha + alpha = 3 alpha$ なので、$rho = 3 epsilon_0 alpha$ で、一様です。半径 $a$ の球の中の電荷は、電荷密度に体積をかけて
  $ Q = 3 epsilon_0 alpha times 4 / 3 pi a^3 = 4 pi epsilon_0 alpha a^3 $
  です。流束でも求めます。$bold(E) = alpha (x, y, z) = alpha r hat(bold(r))$ なので、半径 $a$ の球面の上では $bold(E) dot hat(bold(n)) = alpha a$ で一定です。流束は $alpha a times 4 pi a^2 = 4 pi alpha a^3$ で、これが $Q \/ epsilon_0$ に等しいので、$Q = 4 pi epsilon_0 alpha a^3$ です。2つの方法が一致しました。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　球の中を $V$（体積も $V$ と書きます）、表面を $S$ とすると、どんな球でも
  $ integral.surf_S (bold(E) dot hat(bold(n))) dif S = 3 alpha V $
  です。ガウスの定理から、左辺は $integral_V op("div") bold(E) dif V$ で、右辺は $integral_V 3 alpha dif V$ と書けるので、どんな球でも
  $ integral_V (op("div") bold(E) - 3 alpha) dif V = 0 $
  です。$op("div") bold(E) - 3 alpha$ が連続なら、ステップ2と同じく、0でない点があると、その点を中心とする小さな球で積分が0になりません。

  したがって各点で $op("div") bold(E) = 3 alpha$ で、微分形から $rho = 3 epsilon_0 alpha$ です。(2) の電場が、その例です。
  ]
]

#block(breakable:false)[
#answer("s6.3", [6.3], aim: [面に垂直な成分の跳びから面電荷密度を求めること。面の上下の電場を、面の電荷の電場とほかの電荷の電場に分けて、重ね合わせで確かめること。])[
  #strong[(1)]　法線 $hat(bold(n))$ を下から上への向き（$z$ の正の向き）にとると、跳びの式から
  $ sigma = epsilon_0 (3 E_0 - E_0) = 2 epsilon_0 E_0 $
  です。

  #strong[(2)]　平面の電荷がつくる電場は、第3節から、上側で $+sigma \/ (2 epsilon_0) = +E_0$、下側で $-E_0$（どちらも $z$ 成分）です。ほかの電荷がつくる一様な電場の $z$ 成分を $E'$ とすると、上側では $E' + E_0 = 3 E_0$ なので $E' = 2 E_0$ です。下側を確かめると $E' - E_0 = 2 E_0 - E_0 = E_0$ で、与えられた値と合います。ほかの電荷がつくる電場は $(0, 0, 2 E_0)$ で、上下の電場の平均と同じです。
]
]
