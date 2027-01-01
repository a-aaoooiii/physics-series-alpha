#import "/template/physics.typ": *

#ans-chapter([第10節　保存力とポテンシャル])

#block(breakable:false)[
#answer("s10.1", [10.1], aim: [偏微分を計算して、保存力であるための必要条件を確かめること。1つでも破れれば保存力でないと判定すること。])[
  #strong[(1)]　$partial F_x \/ partial y = z = partial F_y \/ partial x$、$partial F_y \/ partial z = x = partial F_z \/ partial y$、$partial F_z \/ partial x = y = partial F_x \/ partial z$ で、3つとも成り立ちます。

  #strong[(2)]　$partial F_x \/ partial y = 0$、$partial F_y \/ partial x = 1$ で、等しくありません。保存力ではありません。

  #strong[(3)]　$partial F_x \/ partial y = 2 x = partial F_y \/ partial x$、$partial F_y \/ partial z = 0 = partial F_z \/ partial y$、$partial F_z \/ partial x = 1 = partial F_x \/ partial z$ で、3つとも成り立ちます。
]
]

#block(breakable:false)[
#answer("s10.2", [10.2], aim: [保存力の線積分で、ポテンシャルエネルギーを作ること（ステップ2）。1つの変数ずつ積分して、ポテンシャルエネルギーを見つけること。仕事を、ポテンシャルエネルギーの差で求めること。])[
  #strong[(1)]　線分の上では $bold(F)(bold(r)(t)) = (t^2 y z, t^2 x z, t^2 x y)$、$dif bold(r) \/ upright(d) t = (x, y, z)$ です（$x$、$y$、$z$ は終点の座標で、積分のあいだは定数です）。内積は $3 t^2 x y z$ なので
  $ U(x, y, z) = -integral_0^1 3 t^2 x y z dif t = -x y z $
  です。

  #strong[(2)]　$-partial U \/ partial x = 2 x y + z$ を $x$ で積分して
  $ U = -x^2 y - x z + g(y, z) $
  です。$y$ での偏微分を $F_y$ と比べると、$x^2 - partial g \/ partial y = x^2$ から $partial g \/ partial y = 0$ です。$z$ での偏微分を $F_z$ と比べると、$x - partial g \/ partial z = x$ から $partial g \/ partial z = 0$ です。

  $g$ は定数で、原点で $U = 0$ なので、$U = -x^2 y - x z$ です。

  #strong[(3)]　$-nabla (-x y z) = (y z, x z, x y)$、$-nabla (-x^2 y - x z) = (2 x y + z, x^2, x)$ で、どちらももとの力に戻ります。原点から $(1, 2, 3)$ への仕事は $U(0, 0, 0) - U(1, 2, 3)$ で、それぞれ
  $ 0 - (-6) = 6, quad 0 - (-2 - 3) = 5 $
  です。
]
]

#block(breakable:false)[
#answer("s10.3", [10.3], aim: [保存力の仕事を、ポテンシャルエネルギーの差で求めること。仕事の符号を、力と動く向きの関係で読むこと。])[
  #strong[(1)]　始点 A では $r = 2 R$、終点 B では $r = R$ なので、仕事は
  $ U(upright(A)) - U(upright(B)) = -k / (2 R) - (-k / R) = k / (2 R) $
  です。この力は $-nabla U$ と書ける保存力なので、仕事は始点と終点だけで決まり、道の形によりません。

  #strong[(2)]　力は原点に向かう向きで、物体は原点に近づく向き（距離が $2 R$ から $R$ に減る向き）に動きます。動く向きが、全体として力と同じ側なので、仕事は正です。$U = -k \/ r$ は原点に近いほど小さく、減った分 $k \/ (2 R)$ が仕事になっています。
]
]

#block(breakable:false)[
#answer("s10.4", [10.4], aim: [閉じた道を辺ごとに分けて線積分を計算し、保存力では1周の仕事が0、そうでない力では0にならないことを確かめること。1周の仕事が0でないことから、保存力でないと言える理由を説明すること。])[
  4つの辺を、下（$y = 0$、$x$ が0から1）、右（$x = 1$、$y$ が0から1）、上（$y = 1$、$x$ が1から0）、左（$x = 0$、$y$ が1から0）とします。

  横の辺では $dif bold(r) = (dif x, 0, 0)$、縦の辺では $dif bold(r) = (0, dif y, 0)$ です。

  #strong[(1)]　下の辺では $F_x = 2 x times 0 = 0$ で0、右の辺では $F_y = 1$ で $integral_0^1 dif y = 1$、上の辺では $F_x = 2 x$ で $integral_1^0 2 x dif x = -1$、左の辺では $F_y = 0$ で0です。1周の仕事は $0 + 1 - 1 + 0 = 0$ です。

  #strong[(2)]　下の辺では $F_x = -y = 0$ で0、右の辺では $F_y = x = 1$ で1、上の辺では $F_x = -1$ で $integral_1^0 (-1) dif x = 1$、左の辺では $F_y = x = 0$ で0です。1周の仕事は2で、0になりません。ステップ1から、この閉じた道の上の2点を結ぶ2つの道で、仕事が違うことになります。たとえば $(0, 0)$ から $(1, 1)$ へ、下と右の辺を通ると $0 + 1 = 1$、左と上の辺を通ると $0 + (-1) = -1$ です。仕事が道によるので、この力は保存力ではありません。
]
]
