#import "/template/physics.typ": *

#ans-chapter([第4節　微小振動の一般論])

#answer("s4.1", [4.1], aim: [つり合いのまわりでポテンシャルエネルギーを、2階の偏微分（多変数のテイラー展開）で2次まで近似し、行列 $K$ を作ること。質量行列が単位行列の $m$ 倍のとき、基準振動を $K$ の固有値と固有ベクトルから求めること。])[
  #strong[(1)]　$u = (5 x^2 - 4 x y + 8 y^2) \/ b^2$ とおくと、$U = -U_0 upright(e)^(-u)$ です。$x$ で2回偏微分すると
  $ (partial^2 U) / (partial x^2) = U_0 upright(e)^(-u) ((partial^2 u) / (partial x^2) - ((partial u) / (partial x))^2) $
  で、原点では $partial u \/ partial x = 0$、$upright(e)^0 = 1$ なので、$U_0 partial^2 u \/ partial x^2 = 10 U_0 \/ b^2$ です。ほかの2階の偏微分も、原点では $u$ の偏微分の $U_0$ 倍で、$-4 U_0 \/ b^2$、$16 U_0 \/ b^2$ です。したがって
  $ K = (2 U_0) / b^2 mat(5, -2; -2, 8), quad U approx -U_0 + 1 / 2 bold(eta)^upright(T) K bold(eta) = -U_0 + U_0 / b^2 (5 x^2 - 4 x y + 8 y^2) $
  です。$exp(-u) approx 1 - u$ を使っても、同じ式になります。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　質量行列は $m$ を対角に並べた行列なので、$det(K - omega^2 M) = 0$ は、$K \/ m$ の固有値を求めることと同じです。$K$ の中の行列（1行目 $(5, -2)$、2行目 $(-2, 8)$）の固有方程式は $lambda^2 - 13 lambda + 36 = (lambda - 4)(lambda - 9) = 0$ で、$lambda = 4$、$9$ です。したがって
  $ omega_1^2 = (8 U_0) / (m b^2), quad omega_2^2 = (18 U_0) / (m b^2) $
  です。正の平方根をとると $omega_1=sqrt(8 U_0 \/ (m b^2))$、$omega_2=sqrt(18 U_0 \/ (m b^2))$ です。$lambda = 4$ では、行列から $4$ を対角に引いた行列の1行目 $(1, -2)$ から $x - 2 y = 0$ で、固有ベクトルは $(2, 1)$ の向きです。

  $lambda = 9$ では、1行目 $(-4, -2)$ から $2 x + y = 0$ で、$(-1, 2)$ の向きです。角振動数の比は $omega_2 \/ omega_1 = 3 \/ 2$ です。
  ]
]

#pagebreak(weak:true)
#answer("s4.2", [4.2], aim: [質量のばらばらな系で、質量行列と $K$ を書き、$det(K - omega^2 M) = 0$ から基準振動を求めること。形が $M$ をはさんだ内積で直交することを使って、はじめの条件から運動を求めること。])[
  #strong[(1)]　運動エネルギーは $(1 \/ 2) m dot(x)_1^2 + (1 \/ 2)(2 m) dot(x)_2^2$、ポテンシャルエネルギーは
  $ U = 1 / 2 k x_1^2 + 1 / 2 (2 k)(x_2 - x_1)^2 + 1 / 2 (2 k) x_2^2 $
  です。したがって
  $ M = mat(m, 0; 0, 2 m), quad K = k mat(3, -2; -2, 4) $
  です。

  #strong[(2)]　$det(K - omega^2 M) = (3 k - m omega^2)(4 k - 2 m omega^2) - 4 k^2$ を展開すると
  $ 2 m^2 omega^4 - 10 k m omega^2 + 8 k^2 = 2 (m omega^2 - k)(m omega^2 - 4 k) = 0 $
  で、$omega_1^2 = k \/ m$、$omega_2^2 = 4 k \/ m$ です。正の平方根をとると $omega_1=sqrt(k \/ m)$、$omega_2=2 sqrt(k \/ m)$ です。$omega_1$ のときは、$K - omega_1^2 M$ の1行目が $(2 k, -2 k)$ なので、$bold(a)_1 = (1, 1)$ です。$omega_2$ のときは、1行目が $(-k, -2 k)$ なので、$bold(a)_2 = (2, -1)$ です。
  $ bold(a)_1^upright(T) M bold(a)_2 = m dot 1 dot 2 + 2 m dot 1 dot (-1) = 0 $
  で、$M$ をはさんだ内積で直交します。ふつうの内積は $1 dot 2 + 1 dot (-1) = 1$ で、0になりません。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　はじめのずれは $bold(eta)(0) = (x_0, 0)$、速度は0なので、各基準座標は $Q_i (t) = Q_i (0) cos omega_i t$ です。$mu_1 = bold(a)_1^upright(T) M bold(a)_1 = 3 m$、$mu_2 = bold(a)_2^upright(T) M bold(a)_2 = 6 m$ で
  $ Q_1 (0) = (bold(a)_1^upright(T) M bold(eta)(0)) / mu_1 = (m x_0) / (3 m) = x_0 / 3, quad Q_2 (0) = (bold(a)_2^upright(T) M bold(eta)(0)) / mu_2 = (2 m x_0) / (6 m) = x_0 / 3 $
  です。$bold(eta) = Q_1 bold(a)_1 + Q_2 bold(a)_2$ から
  $ x_1 = x_0 / 3 (cos omega_1 t + 2 cos omega_2 t), quad x_2 = x_0 / 3 (cos omega_1 t - cos omega_2 t) $
  です。$t = 0$ で $x_1 = x_0$、$x_2 = 0$ に戻ります。
  ]
]
