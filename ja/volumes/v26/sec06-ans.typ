#import "/template/physics.typ": *

#ans-chapter([第6節　球座標の変数分離])

#block(breakable:false)[
#answer("s6.1", [6.1], aim: [微分の順序を入れかえて、$1 \/ r$ から新しい解を作れることと、それが $l = 1$ の $r^(-(l + 1))$ の形の解であることを確かめること。])[
  #strong[(1)]　まず $r = sqrt(x^2 + y^2 + z^2)$ から $partial r \/ partial z = z \/ r$ なので
  $ (partial) / (partial z) (1 / r) = -1 / r^2 (partial r) / (partial z) = -z / r^3 $
  です。$x$、$y$、$z$ での偏微分は順序を入れかえてよいので（第4巻第6節）、$r != 0$ で
  $ nabla^2 (z / r^3) = -nabla^2 ((partial) / (partial z) (1 / r)) = -(partial) / (partial z) (nabla^2 (1 / r)) = 0 $
  です。

  #strong[(2)]　$z = r cos theta$ なので、$z \/ r^3 = cos theta \/ r^2$ です。$l = 1$、$m = 0$ で、$R = r^(-2) = r^(-(l + 1))$、$Theta = cos theta$ の解で、双極子の形です。
]
]

#block(breakable:false)[
#answer("s6.2", [6.2], aim: [$theta$ の式を、多項式の形を仮定して解くこと。得られた解を直交座標で書き直し、ラプラス方程式を満たすことを別の道で確かめること。])[
  #strong[(1)]　$l(l + 1) = 12$ です。$Theta = x^3 + c x$ から $Theta' = 3 x^2 + c$、$Theta'' = 6 x$ なので
  $ (1 - x^2) 6 x - 2 x (3 x^2 + c) + 12 (x^3 + c x) = 6 x - 6 x^3 - 6 x^3 - 2 c x + 12 x^3 + 12 c x $
  です。$x^3$ の項は $-6 - 6 + 12 = 0$ で消え、残りは $(6 + 10 c) x$ です。どの $x$ でも0になるのは $c = -3 \/ 5$ のときで、$Theta = x^3 - (3 \/ 5) x$ です。

  $(5 x^3 - 3 x) \/ 2$ に比例します。

  #strong[(2)]　$r cos theta = z$ なので
  $ r^3 Theta = z^3 - 3 / 5 z r^2 = z^3 - 3 / 5 z (x^2 + y^2 + z^2) = 2 / 5 z^3 - 3 / 5 z (x^2 + y^2) $
  です。2回微分すると、$z$ では $(2 \/ 5) times 6 z = (12 \/ 5) z$（後の項は $z$ について1次なので0）、$x$ と $y$ ではそれぞれ $-(3 \/ 5) times 2 z = -(6 \/ 5) z$ です。

  和は $(12 \/ 5 - 6 \/ 5 - 6 \/ 5) z = 0$ です。
]
]

#answer("s6.3", [6.3], aim: [球面の上の値が1つの角の形のとき、中では $r^l$、外では $r^(-(l + 1))$ を選んで解を作ること。選ぶ理由を、中心と無限遠での振る舞いから説明すること。方位角による解で、2つの分離定数 $l(l + 1)$ と $m^2$ を読みとり、$theta$ の式を確かめること。])[
  #strong[(1)]　中では $r^2$、外では $r^(-3)$ を選びます。球面の上の値は、$l = 2$ の角の形 $(3 cos^2 theta - 1) \/ 2$ です。中では $r^2$、外では $r^(-3)$ をかけ、$r = a$ で与えられた値になるように係数を選んで
  $ u_"中" = V_0 (r / a)^2 (3 cos^2 theta - 1) / 2, quad u_"外" = V_0 (a / r)^3 (3 cos^2 theta - 1) / 2 $
  です。どちらも $l = 2$ の積の形の解なので、ラプラス方程式を満たします。$r = a$ では、どちらも与えられた値になります。

  #strong[(2)]　中に電荷がないので、$u$ は中心 $r = 0$ でも有限でなければならず、そこで限りなく大きくなる $r^(-3)$ は使えません。外では、遠くで $u -> 0$ でなければならず、遠くほど大きくなる $r^2$ は使えません。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　方位角の部分は $Phi = cos 2 phi$ なので $m = 2$、$r$ の部分は $r^2 = r^l$ なので $l = 2$ で、2つの分離定数は $l(l + 1) = 6$ と $m^2 = 4$ です。定義の $theta$ の式は
  $ 1 / (sin theta) (dif) / (dif theta) (sin theta (dif Theta) / (dif theta)) + (6 - 4 / (sin^2 theta)) Theta = 0 $
  です。$Theta = sin^2 theta$ なら $sin theta thin dif Theta \/ upright(d) theta = 2 sin^2 theta cos theta$ で
  $ 1 / (sin theta) (dif) / (dif theta) (2 sin^2 theta cos theta) = 4 cos^2 theta - 2 sin^2 theta = 4 - 6 sin^2 theta $
  です。$(6 - 4 \/ sin^2 theta) sin^2 theta = 6 sin^2 theta - 4$ を足すと0なので、式を満たします。直交座標では $r^2 sin^2 theta cos 2 phi = x^2 - y^2$ で、確認問題5.1 の解に出てきた形です。
  ]
]
