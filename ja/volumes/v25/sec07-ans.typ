#import "/template/physics.typ": *

#ans-chapter([第7節　コーシーの積分定理])

#answer("s7.1", [7.1], aim: [定理の条件（内側全体で正則）を確かめて使うこと。正則でない関数では、関係式の破れた分だけ、グリーンの定理の面積分が残ること。])[
  #strong[(1)]　$upright(e)^z$ は平面全体で正則（第3節）なので、単位円とその内側でも正則です。コーシーの積分定理から、積分は0です。

  #strong[(2)]　$f = y$ は実数の値をとるので、$u = y$、$v = 0$ です。ステップ1・2のように分けると
  $ integral.cont_C f dif z = integral.cont_C (u dif x - v dif y) + upright(i) integral.cont_C (v dif x + u dif y) = integral.cont_C y dif x + upright(i) integral.cont_C y dif y $
  です。実部はステップ1と同じく $P = u = y$、$Q = -v = 0$ として、グリーンの定理から
  $ integral.cont_C y dif x = integral.double_D (0 - 1) dif x dif y = -pi $
  です（$D$ は単位円の内側で、面積は $pi$）。虚部はステップ2と同じく $P = v = 0$、$Q = u = y$ として、かっこの中は $0 - 0 = 0$ なので、0です。

  だから $integral.cont_C y dif z = -pi$ です。

  0にならないのは、ステップ1のかっこ $-partial v \/ partial x - partial u \/ partial y = -1$ です。関係式の2つ目 $partial u \/ partial y = -partial v \/ partial x$ が、$1 != 0$ で成り立たないからです（1つ目は $0 = 0$ で成り立ちます）。

  パラメータ表示で確かめます。$z = upright(e)^(upright(i) theta)$（$0 <= theta <= 2 pi$）とすると、$y = sin theta$、$dif z = upright(i) upright(e)^(upright(i) theta) dif theta$ なので
  $ integral.cont_C y dif z = upright(i) integral_0^(2 pi) sin theta (cos theta + upright(i) sin theta) dif theta = upright(i) integral_0^(2 pi) sin theta cos theta dif theta - integral_0^(2 pi) sin^2 theta dif theta $
  で、1つ目の積分は0、2つ目は $pi$ なので、$-pi$ です。一致します。
]

#block(breakable:false)[
#answer("s7.2", [7.2], aim: [曲線の形ではなく、正則でない点（原点）を囲んでいるかどうかで答えが決まること。])[
  #strong[(1)]　円 $|z - 1| = 3$ は、中心1、半径3の円です。原点と中心の距離は1で、半径3より小さいので、原点は円の内側にあります。積分路を原点のまわりの小さな円に変形して、答えは $2 pi upright(i)$ です。

  #strong[(2)]　円 $|z - 3| = 1$ は、中心3、半径1の円です。原点と中心の距離は3で、半径1より大きいので、原点は円の外にあります。$1 \/ z$ は円とその内側で正則なので、コーシーの積分定理から、答えは0です。

  #strong[(3)]　円 $|z| = 1 \/ 2$ の上の点は、点1からの距離が $3 \/ 2$ 以下なので、円 $|z - 1| = 3$ の内側にあります。2つの円のあいだの輪に、外の円から内の円まで、細い切り込みを入れます（本文の図7.1と同じ形）。図には、境界を内側を左に見る向きの矢印を書きます。外の円は反時計回り、切り込みの一方の岸は内へ、内の円は時計回り、もう一方の岸は外へ向かいます。境界の内側に原点は入らないので、コーシーの積分定理から、境界全体の積分は0です。切り込みの幅を0に近づけると、2つの岸の積分は打ち消し合い、外の円（反時計回り）と内の円（時計回り）の積分の和が0になります。だから、外の円の積分は、内の円を反時計回りにたどる積分に等しくなります。
]
]

#pagebreak(weak:true)
#answer("s7.3", [7.3], aim: [正則関数から作った場の循環と流束を、積分の実部と虚部として読むこと。])[
  #strong[(1)]　$1 \/ z = (x - upright(i) y) \/ r^2$ なので
  $ f = ((a + upright(i) b)(x - upright(i) y))/r^2 = (a x + b y + upright(i) (b x - a y))/r^2 $
  です。$u = (a x + b y) \/ r^2$、$v = (b x - a y) \/ r^2$ なので、成分で書くと
  $ bold(F) = (u, -v) = ((a x + b y)/r^2, (a y - b x)/r^2) = a/r^2 (x, y) + b/r^2 (y, -x) $
  です。1つ目の項は、原点から放射状の大きさ $|a| \/ r$ の場で、$a > 0$ なら外向き（湧き出し）、$a < 0$ なら原点向き（吸い込み）です。

  2つ目の項は、$(y, -x)$ が位置の矢印を $90 degree$ 右へ回した向きなので、原点のまわりを回る大きさ $|b| \/ r$ の場で、$b > 0$ なら時計回り、$b < 0$ なら反時計回りです。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(2)]　$integral.cont dif z \/ z = 2 pi upright(i)$ なので
  $ integral.cont f dif z = (a + upright(i) b) 2 pi upright(i) = -2 pi b + upright(i) 2 pi a $
  です。実部から循環は $-2 pi b$、虚部から流束は $2 pi a$ です。

  (1) の場から直接求めます。半径 $r$ の円の上で、外向きの単位法線は $(x, y) \/ r$、反時計回りの単位接線は $(-y, x) \/ r$ です。1つ目の項の外向きの成分と、2つ目の項の接線の成分は
  $ a/r^2 (x, y) dot 1/r (x, y) = a/r, quad b/r^2 (y, -x) dot 1/r (-y, x) = -b/r $
  です（符号つき）。1つ目の項の接線の成分と、2つ目の項の外向きの成分は0です。だから流束は $(a \/ r) times 2 pi r = 2 pi a$、循環は $(-b \/ r) times 2 pi r = -2 pi b$ で、積分から読んだ値と一致します。
  ]
]
