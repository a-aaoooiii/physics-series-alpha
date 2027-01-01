#import "/template/physics.typ": *

#ans-chapter([第6節　ラプラス方程式の解の性質])

#answer("s6.1", [6.1], aim: [球面の上の平均を、立体角の積分として実際に計算すること。電荷が球の外にあるときだけ、平均が中心の値に等しくなることを確かめること。])[
  球面の中心を原点、$q$ の位置を $(0, 0, a)$ とします。球面の上で、$z$ 軸からの角が $theta$ の点から $q$ までの距離は $sqrt(R^2 + a^2 - 2 a R cos theta)$ です。

  中身は方位角によらないので、$z$ 軸からの角が $theta$ から $theta + dif theta$ の帯（立体角 $2 pi sin theta dif theta$）ごとに足します。平均は
  $ macron(phi) = 1 / (4 pi) integral q / (4 pi epsilon_0 sqrt(R^2 + a^2 - 2 a R cos theta)) dif Omega = q / (4 pi epsilon_0) 1 / 2 integral_0^pi (sin theta dif theta) / sqrt(R^2 + a^2 - 2 a R cos theta) $
  です。$u = cos theta$ とおくと $dif u = -sin theta dif theta$ で、$theta$ が0から $pi$ まで動くと $u$ は1から $-1$ まで動くので
  $ integral_0^pi (sin theta dif theta) / sqrt(R^2 + a^2 - 2 a R cos theta) = integral_(-1)^1 (dif u) / sqrt(R^2 + a^2 - 2 a R u) = [-1 / (a R) sqrt(R^2 + a^2 - 2 a R u)]_(-1)^1 $
  です。根号の中身は、$u = 1$ で $(a - R)^2$、$u = -1$ で $(a + R)^2$ です。したがって積分は $((a + R) - abs(a - R)) \/ (a R)$（$sqrt((a - R)^2) = abs(a - R)$）で、平均は
  $ macron(phi) = q / (4 pi epsilon_0) ((a + R) - abs(a - R)) / (2 a R) $
  です。

  #strong[(1)]　$a > R$ では $abs(a - R) = a - R$ なので、$macron(phi) = q \/ (4 pi epsilon_0) times 2 R \/ (2 a R) = q \/ (4 pi epsilon_0 a)$ です。これは、中心（原点）での $q$ のポテンシャルに等しくなります。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$a < R$ では $abs(a - R) = R - a$ なので、$macron(phi) = q \/ (4 pi epsilon_0 R)$ です。中心の値 $q \/ (4 pi epsilon_0 a)$ とは等しくありません（$q > 0$ なら、平均のほうが小さい）。球の中に電荷があるので、球の中では $nabla^2 phi = 0$ が成り立たず、ステップ2の流束が0になりません。ここからは球面の半径を $r$ と書いて、$r>a$ の範囲で変えてみます。$bold(E)=-nabla phi$ とガウスの法則から、球面を通る $nabla phi$ の流束は $-q \/ epsilon_0$ で、$dif macron(phi) \/ upright(d) r = -q \/ (4 pi epsilon_0 r^2)$ です。実際、$macron(phi) = q \/ (4 pi epsilon_0 r)$ はこれを満たしています。
  ]
]

#block(breakable:false)[
#answer("s6.2", [6.2], aim: [ラプラス方程式が、3つの向きの曲がり方の和を0にすることを使い、すべての向きで戻される（どの向きにも下に凸）ことがありえないことを示すこと。])[
  #strong[(1)]　$nabla^2 phi = 2 alpha + 2 beta + 2 gamma$ なので、ラプラス方程式から $alpha + beta + gamma = 0$ です。

  #strong[(2)]　正の電荷 $q$ のポテンシャルエネルギーは $U = q phi approx q phi_0 + q (alpha x^2 + beta y^2 + gamma z^2)$ です。2次の項だけで、どの向きでも $U$ が増える条件を考えます。$x$ 軸の向きにずらすと $U$ は $q alpha x^2$ だけ変わるので $alpha > 0$、同じように $beta > 0$、$gamma > 0$ でなければなりません。すると $alpha + beta + gamma > 0$ で、(1) と両立しません。係数に1つでも0でないものがあれば、和が0なので負のものもあり、その軸に沿って $U$ が減ります。

  すべて0なら、2次までの計算では判定できません。ここで平均値の性質を使います。O を中心とする小さな球面で、すべての点の $phi$ が O より高いなら、平均も O より高くなるはずです。これは平均が O の値に等しいことに反します。一定なら戻す力がありません。
]
]

#pagebreak(weak:true)
#answer("s6.3", [6.3], aim: [重ね合わせと、格子の問題の解がただ1つであることと、正方形の対称性を組み合わせること。緩和法を手で動かし、行き先がその解であることを確かめること。])[
  上の辺が 100 V でほかが 0 V の問題の解を $phi_upright(T)$、右・下・左の辺が 100 V の問題の解を $phi_upright(R)$、$phi_upright(B)$、$phi_upright(L)$ とします。

  #strong[(1)]　和 $Phi = phi_upright(T) + phi_upright(R) + phi_upright(B) + phi_upright(L)$ を考えます。どの解も内部の点で「となりの平均に等しい」を満たすので、和も満たします（平均の和は、和の平均）。境界の格子点は、4つの問題のちょうど1つで 100 V、残りで 0 V なので、$Phi$ は境界のどこでも 100 V です。どこでも 100 V という値の組も、同じ格子の問題の解です。格子の問題の解はただ1つなので、$Phi$ は内部のどこでも 100 V です。

  4つの問題は、正方形を $90 degree$ ずつ回したものです。回した問題の解は、もとの解を回したものなので（解がただ1つだから）、回しても動かない中央の点では、4つの解の値が等しくなります。

  したがって、中央の値は $100 \/ 4 = 25$~V です。

  #strong[(2)]　$phi_upright(T)$ での、内部の左上の点の値を $A$、左下の点の値を $C$ とします。左上の点 P について、4つの問題の値を調べます。
  - $phi_upright(L)(upright(P))$：正方形を、左上と右下の角を結ぶ対角線で折り返すと、上の辺と左の辺が入れかわり、P は動きません。したがって $phi_upright(L)(upright(P)) = A$ です。
  - $phi_upright(B)(upright(P))$：上下に折り返すと、上の辺と下の辺が入れかわり、P は左下の点に移ります。したがって $phi_upright(B)(upright(P)) = C$ です。
  - $phi_upright(R)(upright(P))$：左下と右上の角を結ぶ対角線で折り返すと、右の辺が上の辺に移り、P は右下の点に移ります。$phi_upright(T)$ は左右対称なので、右下の点の値も $C$ です。したがって $phi_upright(R)(upright(P)) = C$ です。

  (1) から4つの和は 100 V なので、$A + A + C + C = 100$、つまり $A + C = 50$~V です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　1回目は、上の辺のとなりの3点が $(100 + 0 + 0 + 0) \/ 4 = 25$~V になり、ほかの点は 0 V のままです。2回目の中央の点は、4つのとなりのうち上の点だけが 25 V なので、$25 \/ 4 = 6.25$~V です。くり返しを続けると、値は格子の問題のただ1つの解に近づくので、中央の点は (1) の 25 V に近づきます。

  参考：内部の値は、上の行から 42.86、52.68、42.86／18.75、25.00、18.75／7.14、9.82、7.14 V で、$A + C = 50$~V です。
  ]
]
