#import "/template/physics.typ": *

#ans-chapter([第9節　ベクトルポテンシャル])

#block(breakable:false)[
#answer("s9.1", [9.1], aim: [静電ポテンシャルとベクトルポテンシャルの対応（$rho \/ epsilon_0$ と $mu_0 bold(J)$）を使って $bold(A)$ を書き、回転で磁場に戻ることを確かめること。])[
  #strong[(1)]　無限に長い電流では、限られた範囲の電流に対する積分は発散します。そこで線電荷との対応を使い、$s>0$ で $bold(A)$ に $z$ 成分だけをもたせます。$A_z$ は、線電荷のポテンシャルの $lambda \/ epsilon_0$ を $mu_0 I$ に置きかえたもので
  $ A_z = -(mu_0 I) / (2 pi) ln(s / s_0) $
  です（$s_0$ は基準の距離。$s_0$ を変えると定数がずれるだけで、回転は変わりません）。

  #strong[(2)]　$bold(A) = A_z (s) bold(e)_z$ の回転は、回転の公式で $f = A_z$、定数のベクトル $bold(e)_z$ とすると $nabla A_z times bold(e)_z$ です。$nabla A_z = (upright(d) A_z \/ upright(d) s) bold(e)_s$、$bold(e)_s times bold(e)_z = -bold(e)_phi$ なので
  $ op("rot") bold(A) = -(dif A_z) / (dif s) bold(e)_phi = (mu_0 I) / (2 pi s) bold(e)_phi $
  で、第4節の直線電流の磁場です。
]
]

#pagebreak(weak:true)
#answer("s9.2", [9.2], aim: [ソレノイドのベクトルポテンシャルの回転と発散を成分で計算し、中では一様な磁場、外では0になることと、ポアソン方程式と合うことを確かめること。])[
  #strong[(1)]　中：$A_x = -(mu_0 n I \/ 2) y$、$A_y = (mu_0 n I \/ 2) x$、$A_z = 0$ で、$z$ によらないので
  $ op("rot") bold(A) = (0, thin 0, thin (partial A_y) / (partial x) - (partial A_x) / (partial y)) = (0, 0, mu_0 n I), quad op("div") bold(A) = 0 + 0 + 0 = 0 $
  です。中の磁場 $mu_0 n I bold(e)_z$ になっています。

  外：$k = mu_0 n I R^2 \/ 2$ として、$A_x = -k y \/ (x^2 + y^2)$、$A_y = k x \/ (x^2 + y^2)$ です。
  $ (partial A_y) / (partial x) = k (y^2 - x^2) / (x^2 + y^2)^2, quad (partial A_x) / (partial y) = k (y^2 - x^2) / (x^2 + y^2)^2 $
  なので、回転の $z$ 成分は0で、ほかの成分も $z$ によらないので0です。発散は
  $ (partial A_x) / (partial x) + (partial A_y) / (partial y) = k (2 x y) / (x^2 + y^2)^2 + k (-2 x y) / (x^2 + y^2)^2 = 0 $
  です。外の磁場 $bold(0)$ になっています。

  #strong[(2)]　$s = R$ では $x^2 + y^2 = R^2$ なので、外の式は
  $ (mu_0 n I R^2) / (2 R^2) (-y, x, 0) = (mu_0 n I) / 2 (-y, x, 0) $
  で、中の式と同じです。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　中：$A_x$、$A_y$ は $x$、$y$ の1次式なので、2階微分はすべて0で、$nabla^2 bold(A) = bold(0)$ です。中に電流はない（$bold(J) = bold(0)$）ので、ポアソン方程式と合います。外：$y \/ (x^2 + y^2)$ を $x$ で2回微分すると $(6 x^2 y - 2 y^3) \/ (x^2 + y^2)^3$、$y$ で2回微分すると $(-6 x^2 y + 2 y^3) \/ (x^2 + y^2)^3$ で、足すと0です。$x \/ (x^2 + y^2)$ も、$x$ と $y$ を入れかえた同じ計算で0です。外にも電流はないので合います。なお、$A_phi = mu_0 n I R^2 \/ (2 s)$ を1つの関数とみて円筒座標のラプラシアンをとると $mu_0 n I R^2 \/ (2 s^3)$ で0になりませんが、$nabla^2 bold(A)$ は直交座標の成分ごとのラプラシアンなので、食い違いはありません。
  ]
]

#block(breakable:false)[
#answer("s9.3", [9.3], aim: [回転が0の場を、1周すると値が変わる関数の勾配として書くと、1周で増える量が循環になることを確かめ、勾配を足しても消せない量（循環）があることを理解すること。])[
  #strong[(1)]　$nabla chi = (mu_0 n I R^2 \/ 2) nabla alpha = (mu_0 n I R^2 \/ 2) bold(e)_phi \/ s$ で、外の $bold(A)$ と同じです。

  #strong[(2)]　方位角 $alpha$ は1周で $2 pi$ 増えるので、$chi$ は
  $ (mu_0 n I R^2) / 2 times 2 pi = mu_0 n I pi R^2 $
  だけ増えます。これはソレノイドの中の磁束 $Phi$ です。

  位置だけで決まる関数 $chi'$ では、閉じた道を1周すると $chi'$ はもとの値に戻るので、$nabla chi'$ の循環は0です。

  したがって、ソレノイドを囲む円の $bold(A) + nabla chi'$ の循環は、$bold(A)$ の循環と同じ $Phi$ で、0ではありません。

  循環が0でない場は、その円の上のどこかで0ではないので、外のいたるところで $bold(A) + nabla chi' = bold(0)$ にはできません。
]
]
