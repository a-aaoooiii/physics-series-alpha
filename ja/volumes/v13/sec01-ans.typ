#import "/template/physics.typ": *

#ans-chapter([第1節　対称性と保存則])

#block(breakable:false)[
#answer("s1.1", [1.1], aim: [円筒座標で、ずらす変換と回す変換が対称性であることを確かめ、そこから保存量を読むこと。対称性でない変換を、ポテンシャルエネルギーの変わり方で見分けること。])[
  #strong[(1)]　$z$ 軸の向きに $a$ ずらす変換は、円筒座標では $z -> z + a$ で、$s$ と $phi$ は変わりません。$a$ は一定なので、速度 $dot(s)$、$dot(phi)$、$dot(z)$ も変わりません。$L$ は $s$、$dot(s)$、$dot(phi)$、$dot(z)$ だけで書かれているので、値は変わりません。$z$ 軸のまわりに角 $alpha$ 回す変換は $phi -> phi + alpha$ で、同じように $s$、$z$ と速度は変わらず、$L$ も変わりません。どちらも対称性です。

  #strong[(2)]　どちらの変換も1つの座標をずらすだけなので、$z$ と $phi$ は循環座標です。保存される量は
  $ p_z = (partial L) / (partial dot(z)) = m dot(z), quad p_phi = (partial L) / (partial dot(phi)) = m s^2 dot(phi) $
  で、棒の向きの運動量と、棒のまわりの角運動量です。

  #strong[(3)]　$x$ の向きに $a$ ずらすと、棒からの距離の2乗は $x^2 + y^2$ から $(x + a)^2 + y^2$ に変わり、$2 a x + a^2$ だけ変わります。$s$ が変わるので $U(s)$ も変わり（$U$ が一定でない限り）、ラグランジアンが変わります。棒は物体を、棒に近づける向きか遠ざける向きに押したり引いたりするので、$x$ の向きの運動量は保存されません。
]
]

#block(breakable:false)[
#answer("s1.2", [1.2], aim: [重心と相対位置の座標でラグランジアンを書き、循環座標から保存量を見つけること。相対運動を、換算質量の1つの物体の振動として解くこと。])[
  #strong[(1)]　全質量は $M = 3 m$、換算質量は $mu = m dot 2 m \/ (3 m) = 2 m \/ 3$ です。本文ステップ2の式で $m_1 = m$、$m_2 = 2 m$ とすると、$x_1 = X - (2 \/ 3) x$、$x_2 = X + (1 \/ 3) x$ です。本文ステップ3の結果から
  $ L = 3 / 2 m dot(X)^2 + 1 / 3 m dot(x)^2 - 1 / 2 k (x - ell_0)^2 $
  です（$(1 \/ 2) mu = m \/ 3$）。

  #strong[(2)]　$L$ は $X$ を含まないので、$X$ は循環座標で、$p_X = 3 m dot(X)$ が一定です。もとの座標では $3 m dot(X) = m dot(x)_1 + 2 m dot(x)_2$ なので、2つの物体の運動量の和です。

  #strong[(3)]　$x$ のラグランジュ方程式は、$(2 m \/ 3) dot.double(x) = -k (x - ell_0)$ です。$x - ell_0$ は単振動で、角振動数は
  $ omega = sqrt(k / mu) = sqrt((3 k) / (2 m)) $
  です。
]
]

#block(breakable:false)[
#answer("s1.3", [1.3], aim: [対称性があるときは角運動量の時間微分が0になり、対称性がないときは0にならないことを、運動方程式から直接確かめること。])[
  #strong[(1)]　$r = sqrt(x^2 + y^2)$ を $x$ で偏微分すると $x \/ r$ なので、$partial U \/ partial x = U'(r) x \/ r$ です（$U'$ は $U$ を $r$ で微分したもの）。運動方程式は
  $ m dot.double(x) = -U'(r) x / r, quad m dot.double(y) = -U'(r) y / r $
  です。$m (x dot(y) - y dot(x))$ を時刻で微分すると、$dot(x) dot(y)$ の項は打ち消し合って
  $ upright(d) / (upright(d) t) m (x dot(y) - y dot(x)) = m (x dot.double(y) - y dot.double(x)) = -U'(r) (x y) / r + U'(r) (y x) / r = 0 $
  です。

  #strong[(2)]　運動方程式は $m dot.double(x) = 0$、$m dot.double(z) = -m g$ です。同じように微分すると
  $ upright(d) / (upright(d) t) m (z dot(x) - x dot(z)) = m (z dot.double(x) - x dot.double(z)) = m g x $
  で、$x != 0$ なら0ではありません。$y$ 軸は水平な軸なので、ステップ7の「水平な軸のまわりに回すと高さ $z$ が変わり、対称性ではない」に対応しています。
]
]
