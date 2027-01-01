#import "/template/physics.typ": *

#ans-chapter([第7節　ハミルトン-ヤコビ方程式])

#block(breakable:false)[
#answer("s7.1", [7.1], aim: [ハミルトン-ヤコビ方程式を時刻を含まない形に分け、積分記号下の微分で $partial W \/ partial E$ を計算して、運動を求めること。])[
  #strong[(1)]　$(W')^2 \/ (2 m) + m g q = E$ なので、$W' = sqrt(2 m (E - m g q))$ です。

  #strong[(2)]　積分記号下の微分から
  $ (partial W) / (partial E) = integral m / sqrt(2 m (E - m g q)) dif q $
  です。$u = E - m g q$ とおくと $dif q = -upright(d) u \/ (m g)$、$m \/ sqrt(2 m u) = sqrt(m \/ 2) \/ sqrt(u)$ なので
  $ (partial W) / (partial E) = -sqrt(m / 2) 1 / (m g) integral (dif u) / sqrt(u) = -sqrt(m / 2) (2 sqrt(u)) / (m g) = -1 / g sqrt((2 (E - m g q)) / m) $
  です（積分の定数は $beta$ に含めます）。

  #strong[(3)]　$-(1 \/ g) sqrt(2 (E - m g q) \/ m) = t + beta$ です。左辺は0以下なので $t + beta <= 0$ で、両辺を2乗すると
  $ (2 (E - m g q)) / m = g^2 (t + beta)^2, quad q = E / (m g) - g / 2 (t + beta)^2 $
  です。加速度 $-g$ の、鉛直に投げ上げた運動で、時刻 $t = -beta$ に、最高点 $q = E \/ (m g)$ に達します。
]
]

#block(breakable:false)[
#answer("s7.2", [7.2], aim: [主関数 $S$ の実際の運動にそった増え方が、ラグランジアンの積分（作用）に等しいことを、計算で確かめること。ハミルトン-ヤコビ方程式を書き、運動量 $nabla W$ が $W$ 一定の線に垂直であることを確かめること。])[
  #strong[(1)]　自由な物体では $L = (1 \/ 2) m v^2 = E$ で一定なので、$integral_0^t L dif t = E t$ です。一方、$S$ の増えた量は
  $ S(q_0 + v t, t) - S(q_0, 0) = sqrt(2 m E) thin v t - E t $
  です。$E = (1 \/ 2) m v^2$ から $sqrt(2 m E) = m v$ なので、$sqrt(2 m E) thin v t = m v^2 t = 2 E t$ で、増えた量は $2 E t - E t = E t$ です。2つは等しくなります。

  #strong[(2)]　$p_x = partial S \/ partial x$、$p_y = partial S \/ partial y$ を $H$ に入れると、ハミルトン-ヤコビ方程式は
  $ 1 / (2 m) ((partial S) / (partial x))^2 + 1 / (2 m) ((partial S) / (partial y))^2 + (partial S) / (partial t) = 0 $
  です。$S = c_x x + c_y y - E t$ を入れると
  $ (c_x^2 + c_y^2) \/ (2 m) - E = 0, quad "つまり" quad c_x^2 + c_y^2 = 2 m E $
  が条件です。運動量は $bold(p) = nabla W = (c_x, c_y)$ で一定なので、物体は $(c_x, c_y)$ の向きにまっすぐ進みます。$W = c_x x + c_y y$ が一定の線は、$(c_x, c_y)$ に垂直な、平行な直線です。

  したがって、軌道は $W$ 一定の線と垂直に交わります。平面波の波面と、波の進む向きの関係と同じです。
]
]

#block(breakable:false)[
#answer("s7.3", [7.3], aim: [変数分離で、自由度2のハミルトン-ヤコビ方程式を、自由度1の問題2つに分けること。])[
  #strong[(1)]　$partial W \/ partial x = W'_x$、$partial W \/ partial y = W'_y$ なので
  $ ((W'_x)^2 / (2 m) + 1 / 2 m omega^2 x^2) + ((W'_y)^2 / (2 m) + 1 / 2 m omega^2 y^2) = E $
  です。1つめのかっこは $x$ だけ、2つめは $y$ だけの関数です。$x$ だけを変えても和が変わらないので、1つめのかっこは一定で、2つめも一定です。

  それぞれを $E_x$、$E_y$（$E_x + E_y = E$）とすると、2つの単振動の式に分かれます。

  #strong[(2)]　新しい運動量に $E_x$、$E_y$ を選ぶと、$S = W_x + W_y - (E_x + E_y) t$ なので
  $ (partial S) / (partial E_x) = (partial W_x) / (partial E_x) - t = beta_x, quad (partial S) / (partial E_y) = (partial W_y) / (partial E_y) - t = beta_y $
  で、どちらもステップ3の式と同じ形です。ステップ4の結果を、それぞれに使って
  $ x = sqrt((2 E_x) / (m omega^2)) sin(omega (t + beta_x)), quad y = sqrt((2 E_y) / (m omega^2)) sin(omega (t + beta_y)) $
  です。$E_x$、$E_y$ は、$x$ の向きと $y$ の向きの振動のエネルギーで、どちらも別々に一定です。
]
]
