#import "/template/physics.typ": *

#ans-chapter([第3節　外積])

#block(breakable:false)[
#answer("s3.1", [3.1], aim: [外積を成分の式で計算し、入れかえると符号が変わること、両方に直交すること、大きさが平行四辺形の面積であることを確かめること。])[
  #strong[(1)]　成分の式から
  $ bold(A) times bold(B) = (2 times 3 - 0 times 1, quad 0 times 0 - 1 times 3, quad 1 times 1 - 2 times 0) = (6, -3, 1) $
  です。$bold(B) times bold(A) = -bold(A) times bold(B) = (-6, 3, -1)$ です。

  #strong[(2)]　$(6, -3, 1) dot (1, 2, 0) = 6 - 6 + 0 = 0$、$(6, -3, 1) dot (0, 1, 3) = 0 - 3 + 3 = 0$ なので、両方に直交しています。

  #strong[(3)]　平行四辺形の面積は
  $ |bold(A) times bold(B)| = sqrt(36 + 9 + 1) = sqrt(46) approx 6.8 $
  です。面に垂直な単位ベクトルは、$bold(A) times bold(B)$ をその大きさで割った $(6, -3, 1) \/ sqrt(46)$ と、その逆向きの $(-6, 3, -1) \/ sqrt(46)$ です。
]
]

#answer("s3.2", [3.2], aim: [基本ベクトルの外積の式と分配の決まりで、成分の式を使わずに外積を計算すること。外積の向きを、右ねじを回す向きから読みとり、成分の式と比べること。])[
  #strong[(1)]　分配の決まりで展開すると
  $ (2 bold(e)_x + bold(e)_y) times (bold(e)_x - 3 bold(e)_z) = 2 bold(e)_x times bold(e)_x - 6 bold(e)_x times bold(e)_z + bold(e)_y times bold(e)_x - 3 bold(e)_y times bold(e)_z $
  です。$bold(e)_x times bold(e)_x = bold(0)$、$bold(e)_x times bold(e)_z = -bold(e)_y$、$bold(e)_y times bold(e)_x = -bold(e)_z$、$bold(e)_y times bold(e)_z = bold(e)_x$ を入れると、結果は
  $ 6 bold(e)_y - bold(e)_z - 3 bold(e)_x = (-3, 6, -1) $
  です。成分の式で計算しても
  $ (2, 1, 0) times (1, 0, -3) = (1 times (-3) - 0 times 0, quad 0 times 1 - 2 times (-3), quad 2 times 0 - 1 times 1) = (-3, 6, -1) $
  で、一致します。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(2)]　$z$ 軸の正の側から見下ろすと、$x$ 軸は右、$y$ 軸は上を向き、$x$ から $y$ へ回す向きは反時計回りに見えます。右手系なので、反時計回りに回す右ねじは、見ている側、つまり $z$ 軸の正の向きに進みます（図3.1）。$bold(A) = (1, 3, 0)$ は $bold(B) = (2, 1, 0)$ よりも $y$ 軸に近いので、$bold(A)$ を $bold(B)$ のほうへ回す向きは時計回りです。したがって、ねじは $z$ 軸の負の向きに進みます。成分の式では
  $ bold(A) times bold(B) = (3 times 0 - 0 times 1, quad 0 times 2 - 1 times 0, quad 1 times 1 - 3 times 2) = (0, 0, -5) $
  で、$z$ 軸の負の向きを向いていて、一致します。
  ]
]

#block(breakable:false)[
#answer("s3.3", [3.3], aim: [スカラー三重積で平行六面体の体積を求め、四面体の体積との関係を説明すること。])[
  #strong[(1)]　O から B、C への矢印の外積は
  $ (1, 3, 0) times (1, 1, 2) = (3 times 2 - 0 times 1, quad 0 times 1 - 1 times 2, quad 1 times 1 - 3 times 1) = (6, -2, -2) $
  で、O から A への矢印 $(2, 0, 0)$ との内積は12です。体積は12です。

  #strong[(2)]　四面体 OABC を、三角形 OBC を底面とする三角すいと見ます。底面の三角形は、O から B、C への矢印が作る平行四辺形の半分で、高さは平行六面体と同じです。三角すいの体積は（底面積）$times$（高さ）$div 3$ なので、平行六面体の体積の $(1 \/ 2) times (1 \/ 3) = 1 \/ 6$ で、$12 \/ 6 = 2$ です。
]
]

#block(breakable:false)[
#answer("s3.4", [3.4], aim: [ベクトル三重積の公式を具体的なベクトルで確かめ、外積ではかっこの位置が結果を変えることを見ること。])[
  #strong[(1)]　$bold(B) times bold(C) = bold(e)_y times bold(e)_x = -bold(e)_z$ なので、$bold(A) times (bold(B) times bold(C)) = -bold(e)_x times bold(e)_z = bold(e)_z times bold(e)_x = bold(e)_y$ です。公式の右辺は $bold(e)_y (bold(e)_x dot bold(e)_x) - bold(e)_x (bold(e)_x dot bold(e)_y) = bold(e)_y times 1 - bold(e)_x times 0 = bold(e)_y$ で、一致します。

  #strong[(2)]　$bold(e)_x times bold(e)_x = bold(0)$ なので、$(bold(e)_x times bold(e)_x) times bold(e)_y = bold(0)$ です。いっぽう
  $ bold(e)_x times (bold(e)_x times bold(e)_y) = bold(e)_x times bold(e)_z = -bold(e)_y $
  です。かっこの位置で結果が変わります。
]
]
