#import "/template/physics.typ": *

#ans-chapter([第5節　作用とラグランジアン])

#block(breakable:false)[
#answer("s5.1", [5.1], aim: [ポテンシャルエネルギーの和からラグランジアンを作り、オイラー-ラグランジュ方程式で運動方程式を出すこと。つり合いの位置からのずれで、重力の項が消えることを確かめること。])[
  #strong[(1)]　ばねの伸び縮みは $|x|$ なので、ばねのポテンシャルエネルギーは $(1 \/ 2) k x^2$、重力のポテンシャルエネルギーは $m g x$ です。ラグランジアンは
  $ L = 1 / 2 m dot(x)^2 - 1 / 2 k x^2 - m g x $
  です。$partial L \/ partial dot(x) = m dot(x)$、$partial L \/ partial x = -k x - m g$ なので、オイラー-ラグランジュ方程式から
  $ m dot.double(x) = -k x - m g $
  です。

  #strong[(2)]　つり合いの位置では $dot.double(x) = 0$ なので、$x_0 = -m g \/ k$（自然の長さより $m g \/ k$ だけ下）です。ずれを $xi = x - x_0$ とすると、$dot.double(xi) = dot.double(x)$ で、$-k x_0 = m g$ なので
  $ m dot.double(xi) = -k (xi + x_0) - m g = -k xi $
  です。ずれ $xi$ は、角振動数 $sqrt(k \/ m)$ の単振動をします。
]
]

#block(breakable:false)[
#answer("s5.2", [5.2], aim: [物体が2つあるラグランジアンで、物体ごとに運動方程式を出すこと。ばねの力が、作用反作用の形で出てくることを確かめること。])[
  #strong[(1)]　ばねの伸びは $x_2 - x_1 - ell_0$ なので
  $ L = 1 / 2 m_1 dot(x)_1^2 + 1 / 2 m_2 dot(x)_2^2 - 1 / 2 k (x_2 - x_1 - ell_0)^2 $
  です。$x_1$ で偏微分すると、合成関数の微分で $(x_2 - x_1 - ell_0)$ を $x_1$ で微分した $-1$ がかかるので、$partial L \/ partial x_1 = k (x_2 - x_1 - ell_0)$ です。

  同じく $partial L \/ partial x_2 = -k (x_2 - x_1 - ell_0)$ です。運動方程式は
  $ m_1 dot.double(x)_1 = k (x_2 - x_1 - ell_0), quad m_2 dot.double(x)_2 = -k (x_2 - x_1 - ell_0) $
  です。ばねが伸びていれば、物体1は右へ、物体2は左へ、同じ大きさの力で引かれます。

  #strong[(2)]　2つの式を足すと、右辺は打ち消し合うので
  $ m_1 dot.double(x)_1 + m_2 dot.double(x)_2 = upright(d) / (upright(d) t) (m_1 dot(x)_1 + m_2 dot(x)_2) = 0 $
  です。運動量の和は一定です。
]
]

#block(breakable:false)[
#answer("s5.3", [5.3], aim: [作用の2次の変わり方の符号が、時間の長さで変わることを数で確かめること。])[
  #strong[(1)]　ステップ4から、$C = (m \/ 2)(t_2 \/ 2)((pi \/ t_2)^2 - omega^2)$ です。$omega^2 = 4.0 space "1/s"^2$ です。$eta$ は単位のない数で、$epsilon$ は長さなので、$C$ の単位は $"J" dot "s"\/"m"^2 = "kg/s"$ です。

  - $t_2 = 1.0$~s：$C = 0.50 times 0.50 times (9.87 - 4.0)$~kg/s $approx 1.5$~kg/s です。
  - $t_2 = 2.0$~s：$C = 0.50 times 1.0 times (9.87 \/ 4 - 4.0)$~kg/s $approx 0.50 times (-1.53)$~kg/s $approx -0.77$~kg/s です。

  #strong[(2)]　$t_2 = 2.0$~s では $C < 0$ なので、$epsilon$ をどちらへ変えても作用は減ります。止まった動き $x = 0$ は作用を最小にしていません。半周期は $pi \/ omega approx 1.57$~s で、$t_2 = 2.0$~s はそれより長く、$t_2 = 1.0$~s は短いからです。どちらの場合も、$epsilon$ の1次の項はなく、作用は停留しています。
]
]
