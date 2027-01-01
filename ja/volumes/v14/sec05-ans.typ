#import "/template/physics.typ": *

#ans-chapter([第5節　正準変換])

#block(breakable:false)[
#answer("s5.1", [5.1], aim: [${Q, P} = 1$ で正準変換を確かめ、母関数 $F_2$ からその変換を作り、新しい変数のハミルトニアンを書くこと。])[
  #strong[(1)]　$partial Q \/ partial q = 1$、$partial Q \/ partial p = 0$、$partial P \/ partial p = 1$ なので
  $ {Q, P} = 1 dot 1 - 0 dot (partial P) / (partial q) = 1 $
  です。

  #strong[(2)]　$p = partial F_2 \/ partial q = P - q^2$ から $P = p + q^2$、$Q = partial F_2 \/ partial P = q$ で、問題の変換です。

  #strong[(3)]　$F_2$ は時刻を含まないので $K = H$ です。$p = P - q^2 = P - Q^2$ を入れて
  $ K = (P - Q^2)^2 / (2 m) $
  です。
]
]

#block(breakable:false)[
#answer("s5.2", [5.2], aim: [ポアソン括弧 ${Q, P}$ を計算して、変換が正準かどうかを判定すること。])[
  #strong[(1)]　$P = p \/ (2 q)$ の偏微分は $partial P \/ partial p = 1 \/ (2 q)$ で、$Q = q^2$ は $p$ によらないので
  $ {Q, P} = 2 q dot 1 / (2 q) - 0 = 1 $
  で、正準変換です。

  #strong[(2)]　${Q, P} = 2 q dot (1 \/ q) - 0 = 2$ で、正準変換ではありません。よくある誤解の例と同じく、$K = 2 H$ とすれば形はそろいますが、作用の中身が2倍になります。

  #strong[(3)]　${Q, P} = (partial p \/ partial q)(partial (-q) \/ partial p) - (partial p \/ partial p)(partial (-q) \/ partial q) = 0 - 1 dot (-1) = 1$ で、正準変換です（ステップ4の#study-ref("read-7")[解説例「座標と運動量の入れかえ」]の入れかえと同じ）。
]
]

#block(breakable:false)[
#answer("s5.3", [5.3], aim: [時刻を含む母関数で、動く人から見た変数への取りかえが正準変換になることを確かめ、$K = H + partial F_2 \/ partial t$ を計算すること。])[
  #strong[(1)]　ステップ5の式から
  $ p = (partial F_2) / (partial q) = P + m v, quad Q = (partial F_2) / (partial P) = q - v t $
  で、$P = p - m v$ です。

  #strong[(2)]　$partial F_2 \/ partial t = -v (P + m v)$ です。$H = p^2 \/ (2 m) = (P + m v)^2 \/ (2 m)$ なので
  $ K = (P + m v)^2 / (2 m) - v (P + m v) = P^2 / (2 m) + v P + 1 / 2 m v^2 - v P - m v^2 = P^2 / (2 m) - 1 / 2 m v^2 $
  です。

  #strong[(3)]　正準方程式は $dot(Q) = partial K \/ partial P = P \/ m$、$dot(P) = -partial K \/ partial Q = 0$ です。$Q = q - v t$ は動く人から見た位置、$P = p - m v$ は動く人から見た運動量で、動く人から見ても、物体は一定の速度 $P \/ m$ で進みます。$K$ の定数 $-(1 \/ 2) m v^2$ は、運動に影響しません。
]
]

#block(breakable:false)[
#answer("s5.4", [5.4], aim: [相空間の作用で $q$ と $p$ を別々にずらして、正準方程式を導くこと。$p$ のずれに両端の条件が要らない理由を説明すること。])[
  $q -> q + epsilon eta$、$p -> p + epsilon zeta$（$eta$ は両端で0）とずらすと、作用の $epsilon$ の1次の変わり方は
  $ delta S = epsilon integral_(t_1)^(t_2) (zeta dot(q) + p dot(eta) - k q eta - p / m zeta) dif t $
  です。$p dot(eta)$ を部分積分すると、$eta$ が両端で0なので $-dot(p) eta$ になり
  $ delta S = epsilon integral_(t_1)^(t_2) (zeta (dot(q) - p / m) - eta (dot(p) + k q)) dif t $
  です。どんな $eta$、$zeta$ でも0になるのは、$dot(q) = p \/ m$、$dot(p) = -k q$ のときで、これが正準方程式です。$zeta$ には時間微分がつかないので、部分積分をせず、両端の項が出てきません。

  そのため、$p$ のずれは両端で0でなくてもかまいません。
]
]
