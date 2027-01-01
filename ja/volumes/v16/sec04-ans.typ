#import "/template/physics.typ": *

#ans-chapter([第4節　渦なしの場と湧き出しなしの場])

#answer("s4.1", [4.1], aim: [回転を計算して渦なしであることを確かめ、座標軸にそった道の線積分でポテンシャルを作ること。ポテンシャルの差で線積分を求めること。極座標の角の勾配が渦の場になることを確かめ、循環が残る理由を、角が1周で元に戻らないことで説明すること。])[
  #strong[(1)]　回転の $x$ 成分は
  $ (partial (x y)) / (partial y) - (partial (x z + 2 y)) / (partial z) = x - x = 0 $
  です。同じように、$y$ 成分は $y - y = 0$、$z$ 成分は $z - z = 0$ で、空間全体（単連結）で渦なしです。本文の#study-ref("read-7")[解説例「ポテンシャルを、座標軸にそった道で求める」]と同じ、座標軸に平行な3本の線分の道で線積分すると、1本目は $E_x (s, 0, 0) = 0$ で0、2本目は $integral_0^y E_y (x, s, 0) dif s = integral_0^y 2 s dif s = y^2$、3本目は $integral_0^z x y dif s = x y z$ です。したがって
  $ phi = -(x y z + y^2) $
  で、$-nabla phi = (y z, x z + 2 y, x y) = bold(E)$ と確かめられます。

  #strong[(2)]　線積分は道によらず、$phi$ の差で
  $ integral_((0, 0, 0))^((1, 1, 1)) bold(E) dot dif bold(r) = phi(0, 0, 0) - phi(1, 1, 1) = 0 - (-2) = 2 $
  です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$(arctan u)' = 1 \/ (1 + u^2)$ と合成関数の微分から
  $ (partial alpha) / (partial x) = 1 / (1 + y^2 \/ x^2) dot (-y / x^2) = -y / (x^2 + y^2), quad (partial alpha) / (partial y) = 1 / (1 + y^2 \/ x^2) dot 1 / x = x / (x^2 + y^2) $
  で、$alpha$ は $z$ を含まないので $partial alpha \/ partial z = 0$ です。$nabla alpha = (-y, x, 0) \/ (x^2 + y^2)$ です。$bold(E) = nabla alpha$ の循環は、1周したときの $alpha$ の増えた分です。

  $z$ 軸を囲む円を1周すると、$alpha$ は $2 pi$ 増えて元の値に戻らないので、循環は $2 pi$ です（本文ステップ5）。
  ]
]

#block(breakable:false)[
#answer("s4.2", [4.2], aim: [回転の発散と、勾配の回転を、具体的な場で計算して0になることを確かめること。])[
  #strong[(1)]　$op("rot") bold(A) = (0 - 2 z, thin 0 - 2 x, thin 0 - 2 y) = (-2 z, -2 x, -2 y)$ です。発散は
  $ (partial (-2 z)) / (partial x) + (partial (-2 x)) / (partial y) + (partial (-2 y)) / (partial z) = 0 + 0 + 0 = 0 $
  です。

  #strong[(2)]　$nabla phi = (2 x y, x^2, cos z)$ です。回転は
  $ ((partial cos z) / (partial y) - (partial x^2) / (partial z), thin (partial (2 x y)) / (partial z) - (partial cos z) / (partial x), thin (partial x^2) / (partial x) - (partial (2 x y)) / (partial y)) = (0, 0, 2 x - 2 x) = bold(0) $
  です。
]
]

#block(breakable:false)[
#answer("s4.3", [4.3], aim: [一様な場の2つのベクトルポテンシャルを確かめ、その差が勾配であることを見つけること。ストークスの定理で、ベクトルポテンシャルの循環が面を貫く場の流束になることを確かめること。])[
  #strong[(1)]　$bold(A) = (-B y \/ 2, B x \/ 2, 0)$ では、$x$ 成分と $y$ 成分は0（$A_z = 0$ で、$A_x$、$A_y$ は $z$ を含まない）、$z$ 成分は $partial (B x \/ 2) \/ partial x - partial (-B y \/ 2) \/ partial y = B \/ 2 + B \/ 2 = B$ です。$bold(A)' = (0, B x, 0)$ では、$z$ 成分が $partial (B x) \/ partial x = B$ で、ほかは0です。どちらも $op("rot") = (0, 0, B) = bold(B)$ です。

  #strong[(2)]　$bold(A) - bold(A)' = (-B y \/ 2, -B x \/ 2, 0)$ です。$chi = -B x y \/ 2$ とすると、$nabla chi = (-B y \/ 2, -B x \/ 2, 0)$ で一致します。

  #strong[(3)]　円板の法線は $bold(e)_z$ で、$(op("rot") bold(A)) dot bold(e)_z = B$ は一定なので
  $ integral.cont_C bold(A) dot dif bold(r) = B times pi R^2 = pi B R^2 $
  です。円を貫く $bold(B)$ の流束です。$bold(A)'$ も回転が同じ $bold(B)$ なので、循環は同じ $pi B R^2$ です。勾配 $nabla chi$ の循環は0なので（第1節ステップ4）、差が出ないとも言えます。
]
]
