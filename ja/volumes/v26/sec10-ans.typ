#import "/template/physics.typ": *

#ans-chapter([第10節　多重極展開の一般形])

#block(breakable:false)[
#answer("s10.1", [10.1], aim: [$z$ 軸の上の電荷の多重極モーメント $Q_l$ を計算し、最初の項が双極子の項になることと、次の項の大きさの割合を確かめること。])[
  #strong[(1)]　$Q_l = q d^l + (-q)(-d)^l = q d^l (1 - (-1)^l)$ です。$l$ が偶数なら0、奇数なら $2 q d^l$ です。
  $ phi = q / (2 pi epsilon_0) (d / r^2 P_1 (cos theta) + d^3 / r^4 P_3 (cos theta) + d^5 / r^6 P_5 (cos theta) + dots) $

  #strong[(2)]　最初の項は
  $ q / (2 pi epsilon_0) (d cos theta) / r^2 = (2 q d) / (4 pi epsilon_0) (cos theta) / r^2 = (p cos theta) / (4 pi epsilon_0 r^2) $
  で、双極子モーメント $p = 2 q d$ の双極子の項です。

  #strong[(3)]　正の $z$ 軸上では $P_l (1) = 1$ なので、2つの項の比は $(d^3 \/ r^4) \/ (d \/ r^2) = (d \/ r)^2$ です。$r = 10 d$ では $1 \/ 100$、つまり1%です。
]
]

#pagebreak(weak:true)
#answer("s10.2", [10.2], aim: [軸の上のポテンシャルを $1 \/ z$ のべきで展開し、各項に $P_l (cos theta)$ をかけて軸の外のポテンシャルを作ること。最初の項が全電荷の項に、$P_2$ の項が4重極の項になることを確かめること。])[
  #strong[(1)]　半径 $s$、幅 $dif s$ の円輪の電荷は $sigma 2 pi s dif s$ で、軸の上の点までの距離はどの部分からも $sqrt(z^2 + s^2)$ です。足し合わせて
  $ phi(z) = integral_0^a (sigma 2 pi s dif s) / (4 pi epsilon_0 sqrt(z^2 + s^2)) = sigma / (2 epsilon_0) [sqrt(z^2 + s^2)]_0^a = sigma / (2 epsilon_0) (sqrt(z^2 + a^2) - z) $
  です。$z>0$ なので $sqrt(z^2)=z$ です。積分では $sqrt(z^2+s^2)$ を $s$ で微分すると $s \/ sqrt(z^2+s^2)$ になることを使いました。

  #strong[(2)]　$f(u) = (1 + u)^(1 \/ 2)$ は、$f'(0) = 1 \/ 2$、$f''(0) = -1 \/ 4$ から $f approx 1 + u \/ 2 - u^2 \/ 8$ です。$u = a^2 \/ z^2$ として
  $ sqrt(z^2 + a^2) - z = z (1 + a^2 / (2 z^2) - a^4 / (8 z^4) + dots) - z = a^2 / (2 z) - a^4 / (8 z^3) + dots $
  なので、軸の上では $phi(z) = (sigma \/ (2 epsilon_0))(a^2 \/ (2 z) - a^4 \/ (8 z^3) + dots)$ です。各項に $P_l (cos theta)$ をかけ、$z$ を $r$ にかえて
  $ phi = sigma / (2 epsilon_0) (a^2 / (2 r) - a^4 / (8 r^3) P_2 (cos theta) + dots) $
  です。最初の項は $sigma a^2 \/ (4 epsilon_0 r) = (pi a^2 sigma) \/ (4 pi epsilon_0 r) = Q \/ (4 pi epsilon_0 r)$ です。円板は $z$ を $-z$ にしても同じ形なので、奇数の $l$ の項はありません。

  $P_2$ の項は、$sigma = Q \/ (pi a^2)$ を入れると $(Q \/ (4 pi epsilon_0)) (-a^2 \/ (4 r^3)) P_2 (cos theta)$ です。第18巻第7節の4重極の項では、$z$ 軸のまわりの対称性から $Q_(x x) = Q_(y y)$ で、対角の和が0なので $Q_(x x) = Q_(y y) = -Q_(z z) \/ 2 = Q a^2 \/ 4$ です。

  $hat(r)_x^2 + hat(r)_y^2 = sin^2 theta$、$hat(r)_z^2 = cos^2 theta$ から
  $ 1 / (2 r^3) sum_(j, k) Q_(j k) hat(r)_j hat(r)_k = 1 / (2 r^3) (-(Q a^2) / 2 cos^2 theta + (Q a^2) / 4 sin^2 theta) = -(Q a^2) / (4 r^3) P_2 (cos theta) $
  で、$1 \/ (4 pi epsilon_0)$ をかけると一致します。
]

#block(breakable:false)[
#answer("s10.3", [10.3], aim: [電荷より内側の点では $r^l \/ r'^(l + 1)$ の形を使うこと。対称性から消える項を見分け、原点のまわりのポテンシャルの形から、試し電荷の安定と不安定を読むこと。])[
  #strong[(1)]　原点の近く（$r < b$）では、どちらの電荷についても $r < r' = b$ です。そこで、母関数に $t=r \/ b$、$x=cos gamma$ を入れます。$z = b$ の電荷では $cos gamma = cos theta$、$z = -b$ の電荷では $cos gamma = -cos theta$ なので
  $ phi = q / (4 pi epsilon_0) sum_l r^l / b^(l + 1) (P_l (cos theta) + P_l (-cos theta)) = (2 q) / (4 pi epsilon_0 b) (1 + r^2 / b^2 P_2 (cos theta) + dots) $
  です。奇数の $l$ では $P_l (-x) = -P_l (x)$ で、2つの項が打ち消し合います。電荷の配置が $z$ を $-z$ にしても同じだからです。

  #strong[(2)]　$z$ 軸方向には原点に戻され、$x y$ 平面内では原点から離れます。$r^2 P_2 (cos theta) = z^2 - (x^2 + y^2) \/ 2$（第6節の#study-ref("read-12")[解説例「$l = 2$ の解を直交座標で見る」]）なので
  $ phi approx (2 q) / (4 pi epsilon_0 b) (1 + (z^2 - (x^2 + y^2) \/ 2) / b^2) $
  です。正の試し電荷のポテンシャルエネルギーは、$z$ の向きにずれると大きくなるので、$z$ の向きには原点へ戻されます。

  $x$ や $y$ の向きにずれると小さくなるので、平面の向きには原点から離れていきます。原点は、ある向きには安定で、別の向きには不安定な点で、静電場だけでは電荷を閉じこめられない（アーンショーの定理、第18巻第6節）ことの一例です。
]
]
