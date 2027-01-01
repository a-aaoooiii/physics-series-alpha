#import "/template/physics.typ": *

#ans-chapter([第7節　対称性と選択則])

#answer("s7.1", [7.1], aim: [ベクトル演算子の交換関係から球成分の規則を確かめ、ステップ4の筋で$k = 0$の場合の定理を導き、縮退を表すことを説明できること。], back: [#study-ref("qin3")[入口テスト3]の昇降演算子])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　交換子は和に分けられるので
  $ [hat(L)_z, hat(x) plus.minus ii hat(y)] = [hat(L)_z, hat(x)] plus.minus ii [hat(L)_z, hat(y)] = ii ℏ hat(y) plus.minus ii (-ii ℏ hat(x)) = ii ℏ hat(y) plus.minus ℏ hat(x) $
  です。複号が$+$なら$ℏ (hat(x) + ii hat(y))$、#h(1.2pt)$-$なら$-ℏ (hat(x) - ii hat(y))$で、まとめて$plus.minus ℏ (hat(x) plus.minus ii hat(y))$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$hat(J)_- = hat(J)_x - ii hat(J)_y$と、$[hat(J)_x, hat(V)_z] = -ii ℏ hat(V)_y$、$[hat(J)_y, hat(V)_z] = ii ℏ hat(V)_x$から
  $ [hat(J)_-, hat(V)_z] = -ii ℏ hat(V)_y - ii (ii ℏ hat(V)_x) = ℏ (hat(V)_x - ii hat(V)_y) = sqrt(2) ℏ hat(V)_(-1) $
  です。定義の式で$k = 1$、$q = 0$とした$ℏ sqrt((1 + 0)(1 - 0 + 1)) = sqrt(2) ℏ$と一致します。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$k = 0$の定義の式から、$hat(T)_0^0$は$hat(J)_z$、$hat(J)_plus.minus$と、したがって$hat(J)^2$とも交換します。$hat(T)_0^0 |j, m chevron.r$は固有値が$j (j + 1) ℏ^2$、$m ℏ$の状態か0なので、固有値の違う$|j', m' chevron.r$とは直交し、0でないのは$j' = j$、$m' = m$のときだけです。$hat(J)_+ hat(T)_0^0 = hat(T)_0^0 hat(J)_+$の$chevron.l j, m + 1|dots.c|j, m chevron.r$を、$hat(J)_+$を左と右の状態にはたらかせて書くと
  $ ℏ sqrt((j - m)(j + m + 1)) thin chevron.l j, m|hat(T)_0^0|j, m chevron.r = ℏ sqrt((j - m)(j + m + 1)) thin chevron.l j, m + 1|hat(T)_0^0|j, m + 1 chevron.r $
  なので、値は$m$によりません。回転対称なハミルトニアンなら、$2 j + 1$~個の状態のエネルギーが等しい（縮退する）ことを表します。
  ]
]

#answer("s7.2", [7.2], aim: [クレブシュ-ゴルダン係数が0にならない条件と偶奇から、遷移できる準位を読みとれること。], back: [#study-ref("qin5")[入口テスト5]のパリティと選択則])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　まず角運動量の合成で許される範囲を調べます。
  $ abs(j-k) <= j' <= j+k $
  下限から1ずつ増やします。$k = 1$なので、$j' = j - 1, j, j + 1$のうち0以上のもので、$j = j' = 0$は除きます。$j = 0$からは$j' = 1$だけ、$j = 1 slash 2$からは$j' = 1 slash 2, 3 slash 2$、$j = 2$からは$j' = 1, 2, 3$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$l'$は$abs(l - 2)$から$l + 2$の範囲で、演算子が反転で符号を変えないので、$(-1)^(l') = (-1)^l$です。例えば$l=1$では範囲と偶奇の条件を順に使うと
  $ 1 <= l' <= 3, quad (-1)^(l')=-1 $
  となります。$l = 0$からは$l' = 2$だけです。$l = 1$からは$l' = 1, 2, 3$のうち奇数の$l' = 1, 3$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　2sも1sも$l = 0$です。一般に$l=l'=0$を三角条件に入れると$abs(0-k) <= 0$となり、$k=0$しか残りません。電気双極子遷移には$Delta l = plus.minus 1$が必要で、電気4~重極遷移では$l = 0$から$l' = 2$にしか行けません。どちらでも$l' = 0$には行けないので、この2~つの遷移では移れません（2sは、おもに光を2~つ同時に出して、ゆっくり1sに移ります）。
  ]
]

#answer("s7.3", [7.3], aim: [射影定理とクレブシュ-ゴルダン係数から、行列要素の比とランデのg因子を求められること。], back: [#box[第42巻]#sym.wj;#box[第5節]の角運動量の合成、#study-ref("read-7")[解説例「遷移の強さの比」]])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　同じ$j$の中では$chevron.l j, m|hat(V)_z|j, m chevron.r = c thin m ℏ$です。$m = 1$で$c ℏ = a$なので、#h(1.2pt)$chevron.l 1, 0|hat(V)_z|1, 0 chevron.r = 0$、#h(1.2pt)$chevron.l 1, -1|hat(V)_z|1, -1 chevron.r = -a$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$L (L + 1) = 2$、$S (S + 1) = 2$です。$J = 2$では$J (J + 1) = 6$で
  $ g_J = 1 + (6 + 2 - 2) / (2 times 6) = 3 / 2 $
  です。$J = 1$では$J (J + 1) = 2$で、$g_J = 1 + (2 + 2 - 2) slash (2 times 2) = 3 slash 2$です。どちらの準位も、$m$ごとに$(3 slash 2) mu_"B" B$の間隔で分かれます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$m = -1 slash 2$からは、$q = -1$、$0$、#h(1.2pt)$+1$で、それぞれ$m' = -3 slash 2$、#h(1.2pt)$-1 slash 2$、$1 slash 2$に移ります。$M = -3 slash 2$になる積の状態は1~つだけなので
  $ |3 slash 2, -3 slash 2 chevron.r = lr(|-1 slash 2 chevron.r) |1, -1 chevron.r $
  です。これと、#study-ref("read-7")[解説例「遷移の強さの比」]の2~つの式で$lr(|-1 slash 2 chevron.r)$を含む項の係数から、強さは
  $ 1 : 2 / 3 : 1 / 3 = 3 : 2 : 1 $
  です。合計は$1 + 2 slash 3 + 1 slash 3 = 2$で、$m = 1 slash 2$のときの$1 + 2 slash 3 + 1 slash 3 = 2$と同じです。どの向きからも同じだけ光が来るとき、下の準位の状態がどちらを向いていても、同じ速さで光を吸うことを表しています。
  ]
]
