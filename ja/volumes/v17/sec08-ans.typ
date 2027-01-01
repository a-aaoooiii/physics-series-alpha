#import "/template/physics.typ": *

#ans-chapter([第8節　ポテンシャルの計算])

#answer("s8.1", [8.1], aim: [いくつかの点電荷のポテンシャルを、距離だけを使って数として足すこと。ポテンシャルが0の点でも電場は0とは限らないことと、ポテンシャルの差から仕事を求めることを確かめること。])[
  正方形の中心を原点にとり、上の2つの電荷を $(plus.minus a \/ 2, a \/ 2)$、下の2つを $(plus.minus a \/ 2, -a \/ 2)$ に置きます。

  #strong[(1)]　中心から4つの頂点までの距離は、どれも $a \/ sqrt(2)$ です。ポテンシャルは
  $ phi = 1 / (4 pi epsilon_0) (q + q - q - q) / (a \/ sqrt(2)) = 0 $
  です。けれども、電場は0ではありません。上の電荷は中心を下へ押し、下の電荷は中心を下へ引くので、4つの電場の $y$ 成分はどれも下向きで、$x$ 成分は左右で打ち消します。

  1つの電荷の電場の大きさは $q \/ (4 pi epsilon_0 (a^2 \/ 2)) = q \/ (2 pi epsilon_0 a^2)$ で、その下向きの成分は $1 \/ sqrt(2)$ 倍なので、合わせて
  $ E = 4 times q / (2 pi epsilon_0 a^2) times 1 / sqrt(2) = (sqrt(2) q) / (pi epsilon_0 a^2) $
  の大きさで、下向き（正の電荷の側から負の電荷の側へ）です。

  #colbreak()
  #strong[確認問題 8.1　解答の続き]

  #strong[(2)]　点 M は $(0, a \/ 2)$ です。M から上の2つの電荷までの距離は $a \/ 2$ で、下の2つまでの距離は
  $ sqrt(a^2 + (a / 2)^2) = sqrt(5) / 2 a $
  です。したがって
  $ phi_upright(M) = q / (4 pi epsilon_0) (2 / (a \/ 2) - 2 / (sqrt(5) a \/ 2)) = q / (4 pi epsilon_0 a) (4 - 4 / sqrt(5)) = q / (pi epsilon_0 a) (1 - 1 / sqrt(5)) $
  です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　ゆっくり運ぶとき、運ぶ人がする仕事は、電荷 $Q$ のポテンシャルエネルギーの増えた分です。
  $ W = Q (phi_upright(M) - 0) = (Q q) / (pi epsilon_0 a) (1 - 1 / sqrt(5)) approx 0.55 (Q q) / (pi epsilon_0 a) $
  です。
  ]
]

#pagebreak(weak:true)
#block(breakable:false)[
#answer("s8.2", [8.2], aim: [線電荷のポテンシャルを積分で求め、それを微分して電場に戻ること。電場を直接積分した結果と比べること。])[
  #strong[(1)]　点 $x'$ の小さな部分（電荷 $lambda dif x'$）から点 $x = L + d$ までの距離は $L + d - x'$ なので
  $ phi = lambda / (4 pi epsilon_0) integral_0^L (dif x') / (L + d - x') = lambda / (4 pi epsilon_0) [-ln (L + d - x')]_0^L = lambda / (4 pi epsilon_0) ln (L + d) / d $
  です（$-ln (L + d - x')$ を $x'$ で微分すると $1 \/ (L + d - x')$ です）。

  #strong[(2)]　線の延長の上では、対称性から電場は $x$ 軸の向きです。$x = L + d$ なので、$x$ で微分することは $d$ で微分することと同じで
  $ E_x = -(dif phi) / (dif x) = -lambda / (4 pi epsilon_0) (1 / (L + d) - 1 / d) = lambda / (4 pi epsilon_0) (1 / d - 1 / (L + d)) = (lambda L) / (4 pi epsilon_0 d (L + d)) $
  で、確認問題3.2の結果と一致します。電場を積分したときと違い、向きを考える必要がありませんでした。
]
]

#block(breakable:false)[
#answer("s8.3", [8.3], aim: [球を薄い球殻に分け、球殻の中ではポテンシャルが一定（球殻の半径の点電荷の値）であることを使って、中心のポテンシャルを足し合わせること。])[
  #strong[(1)]　半径 $r'$、厚さ $dif r'$ の球殻の電荷は $dif Q = rho 4 pi r'^2 dif r'$ です（$rho = Q \/ (4 pi R^3 \/ 3)$）。中心は球殻の中にあるので、この球殻がつくる中心のポテンシャルは、#study-ref("read-19")[解説例「球殻のポテンシャルを、積分で直接求める」]から $dif Q \/ (4 pi epsilon_0 r')$ です。足し合わせると
  $ phi(0) = integral_0^R (rho 4 pi r'^2) / (4 pi epsilon_0 r') dif r' = rho / epsilon_0 R^2 / 2 = (rho R^2) / (2 epsilon_0) $
  です。$rho = 3 Q \/ (4 pi R^3)$ を入れると
  $ phi(0) = (3 Q) / (8 pi epsilon_0 R) $
  です。第7節の#study-ref("read-17")[解説例「一様に帯電した球のポテンシャル」]のように、表面の値に球内の電場を積分して足すと
  $ phi(0)=Q/(4pi epsilon_0 R)+integral_0^R (Q r)/(4pi epsilon_0 R^3) dif r= (3 Q)/(8pi epsilon_0 R). $
  同じ値です。

  #strong[(2)]　同じように
  $ phi(0) = integral_0^R ((rho_0 r' \/ R) 4 pi r'^2) / (4 pi epsilon_0 r') dif r' = rho_0 / (epsilon_0 R) integral_0^R r'^2 dif r' = (rho_0 R^2) / (3 epsilon_0) $
  です。
]
]
