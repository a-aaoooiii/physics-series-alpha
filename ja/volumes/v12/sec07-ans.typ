#import "/template/physics.typ": *

#ans-chapter([第7節　一般化運動量])

#block(breakable:false)[
#answer("s7.1", [7.1], aim: [一般化運動量を計算し、循環座標を見つけること。循環座標でない座標の一般化運動量が、ラグランジュ方程式に従って変わることを確かめること。])[
  #strong[(1)]　$p_x = partial L \/ partial dot(x) = m dot(x)$、$p_z = partial L \/ partial dot(z) = m dot(z)$ です。$L$ は $x$ を含まないので、$x$ が循環座標です。$z$ は $m g z$ の項に含まれるので、循環座標ではありません。

  #strong[(2)]　$x$ のラグランジュ方程式は $dot(p)_x = partial L \/ partial x = 0$ なので、$p_x$ は一定です。$z$ のラグランジュ方程式は $dot(p)_z = partial L \/ partial z = -m g$ なので、$p_z$ は1秒あたり $m g$ ずつ減り、$p_z (t) = p_z (0) - m g t$ です。水平な運動量は保存され、鉛直な運動量は重力で変わります。
]
]

#block(breakable:false)[
#answer("s7.2", [7.2], aim: [角の座標の一般化運動量が角運動量になり、循環座標なので一定になることを確かめること。有効ポテンシャルの最も小さい点から円軌道を求めること。])[
  #strong[(1)]　ラグランジアンは
  $ L = 1 / 2 m (dot(r)^2 + r^2 dot(phi)^2) - 1 / 2 k r^2 $
  です。$p_r = partial L \/ partial dot(r) = m dot(r)$、$p_phi = partial L \/ partial dot(phi) = m r^2 dot(phi)$ です。$L$ は $phi$ を含まないので $phi$ が循環座標で、$p_phi$ は原点のまわりの角運動量で、一定です。

  $p_phi$ は質量×速度ではなく、単位も $"kg" dot "m"^2"/s"$ です。

  #strong[(2)]　ステップ4の式に $U = (1 \/ 2) k r^2$ を入れて
  $ U_"eff" (r) = 1 / 2 k r^2 + p_phi^2 / (2 m r^2) $
  です。

  #strong[(3)]　円軌道は $U_"eff"$ の最も小さい点で、$upright(d) U_"eff" \/ upright(d) r = k r - p_phi^2 \/ (m r^3) = 0$ から
  $ r_0^4 = p_phi^2 / (m k), quad r_0 = (p_phi^2 / (m k))^(1 \/ 4) $
  です。角速度は $sqrt(p_phi^2)=|p_phi|$ に注意して
  $ dot(phi) = p_phi / (m r_0^2) = p_phi / (m sqrt(p_phi^2 \/ (m k))) = p_phi / abs(p_phi) sqrt(k / m) $
  です。回る向きは $p_phi$ の符号で決まります。角速度の大きさは半径によらず、ばねの単振動の角振動数 $sqrt(k \/ m)$ に等しくなります。
]
]

#block(breakable:false)[
#answer("s7.3", [7.3], aim: [保存量を先にラグランジアンに入れると、まちがった方程式が出ることを確かめること。])[
  #strong[(1)]　$dot(phi) = p_phi \/ (m r^2)$ を入れると、$r^2 dot(phi)^2 = p_phi^2 \/ (m^2 r^2)$ なので
  $ L' = 1 / 2 m dot(r)^2 + p_phi^2 / (2 m r^2) - U(r) $
  です。$partial L' \/ partial r = -p_phi^2 \/ (m r^3) - upright(d) U \/ upright(d) r$ なので、この式から出る方程式は
  $ m dot.double(r) = -p_phi^2 / (m r^3) - (dif U) / (dif r) $
  で、$p_phi^2 \/ (m r^3)$ の項の符号が負（中心向き）になります。正しい式では正（外向き）です。

  #strong[(2)]　$U = -alpha \/ r$ では $upright(d) U \/ upright(d) r = alpha \/ r^2$ です。正しい式では、円軌道の条件は $p_phi^2 \/ (m r^3) = alpha \/ r^2$ で、半径 $r_0 = p_phi^2 \/ (m alpha)$ の円軌道があります。まちがった式では、$-p_phi^2 \/ (m r^3) - alpha \/ r^2 = 0$ となり、左辺はいつも負なので、円軌道が1つもないことになります。惑星がほぼ円軌道を回ることと合いません。
]
]
