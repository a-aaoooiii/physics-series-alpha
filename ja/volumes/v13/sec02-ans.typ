#import "/template/physics.typ": *

#ans-chapter([第2節　ネーターの定理])

#block(breakable:false)[
#answer("s2.1", [2.1], aim: [1つの座標をずらすだけではない対称性に、ネーターの定理を使うこと。保存されるのが、2つの一般化運動量の組み合わせであることを確かめること。])[
  #strong[(1)]　$phi - z \/ b$ は $phi + epsilon - (z + epsilon b) \/ b = phi - z \/ b$ で変わりません。$s$ も変わらず、$epsilon$ は一定なので速度も変わりません。したがって $L$ は変わらず、$delta L = 0$ です。

  計算でも確かめます。$U$ を2つめの変数で微分したものを $U_2$ とすると、連鎖律で $partial U \/ partial phi = U_2$、$partial U \/ partial z = -U_2 \/ b$ です。

  $xi_phi = 1$、$xi_z = b$ で、速度は変わらないので
  $ delta L = epsilon ((partial L) / (partial phi) dot 1 + (partial L) / (partial z) dot b) = epsilon (-U_2 + b dot U_2 / b) = 0 $
  です。

  #strong[(2)]　ネーターの定理から、保存量は
  $ Q = p_phi xi_phi + p_z xi_z = m s^2 dot(phi) + b m dot(z) $
  です。$z$ 軸のまわりの角運動量と、$b$ 倍した $z$ の向きの運動量の和です。

  #strong[(3)]　ラグランジュ方程式から、$dot(p)_phi = partial L \/ partial phi = -U_2$、$dot(p)_z = partial L \/ partial z = U_2 \/ b$ です。$U_2$ はふつう0ではないので、どちらも一定とは限りません。けれども $dot(p)_phi + b dot(p)_z = -U_2 + U_2 = 0$ で、組み合わせ $p_phi + b p_z$ は一定です。
]
]

#block(breakable:false)[
#answer("s2.2", [2.2], aim: [微小な回転でのラグランジアンの1次の変わり方を計算し、それが角運動量の時間微分と一致すること（ステップ3の関係）を確かめること。])[
  #strong[(1)]　$xi_x = -y$、$xi_y = x$ で、速度は $dot(xi)_x = -dot(y)$、$dot(xi)_y = dot(x)$ だけ変わります。$partial L \/ partial x = -k_1 x$、$partial L \/ partial y = -k_2 y$、$partial L \/ partial dot(x) = m dot(x)$、$partial L \/ partial dot(y) = m dot(y)$ なので
  $ delta L = epsilon ((-k_1 x)(-y) + (-k_2 y) x + m dot(x)(-dot(y)) + m dot(y) dot(x)) = epsilon (k_1 - k_2) x y $
  です。

  #strong[(2)]　どんな $x$、$y$ でも $delta L = 0$ になるのは、$k_1 = k_2$ のときです。保存量は
  $ Q = p_x xi_x + p_y xi_y = m dot(x)(-y) + m dot(y) x = m (x dot(y) - y dot(x)) $
  で、原点のまわりの角運動量です。

  #strong[(3)]　運動方程式は $m dot.double(x) = -k_1 x$、$m dot.double(y) = -k_2 y$ です。
  $ upright(d) / (upright(d) t) m (x dot(y) - y dot(x)) = m (x dot.double(y) - y dot.double(x)) = -k_2 x y + k_1 x y = (k_1 - k_2) x y $
  で、(1) の $delta L$ から $epsilon$ を除いたものと一致します。本文ステップ3の $delta L = epsilon upright(d) Q \/ upright(d) t$ の例です。
]
]

#block(breakable:false)[
#answer("s2.3", [2.3], aim: [時刻とともにずらす変換で、ラグランジアンが時間微分の形だけ変わることを確かめ、時刻を含む保存量を作ること。その保存量から、一定の速度の運動を導くこと（本文ステップ6と同じ考え方）。])[
  #strong[(1)]　$xi = t$、$dot(xi) = 1$ です。$partial L \/ partial z = -m g$、$partial L \/ partial dot(z) = m dot(z)$ なので
  $ delta L = epsilon (-m g t + m dot(z)) = epsilon upright(d) / (upright(d) t) (m z - 1 / 2 m g t^2) $
  で、$Lambda = m z - (1 \/ 2) m g t^2$ です。

  #strong[(2)]　$Q = p_z xi - Lambda = m dot(z) t - m z + (1 \/ 2) m g t^2$ です。

  #strong[(3)]　$z = z_0 + v_0 t - (1 \/ 2) g t^2$、$dot(z) = v_0 - g t$ を入れると
  $ Q = m (v_0 - g t) t - m (z_0 + v_0 t - 1 / 2 g t^2) + 1 / 2 m g t^2 = -m z_0 $
  で、$t$ を含む項はすべて打ち消し合います。$Q$ の値は $-m z_0$ で、はじめの位置を表しています。

  #strong[(4)]　$g = 0$ では $L = (1 \/ 2) m dot(z)^2$ で、$z$ は循環座標なので、$p_z = m dot(z)$ が一定です。(1)(2) で $g = 0$ とすると $Lambda = m z$ で、$Q = m dot(z) t - m z = p_z t - m z$ も一定です。したがって
  $ z = (p_z t - Q) / m $
  で、$p_z$ と $Q$ が一定なので、物体は一定の速度 $p_z \/ m$ で動きます。本文ステップ6の重心の $X = (P_x t - Q) \/ M$ と同じ形です。
]
]
