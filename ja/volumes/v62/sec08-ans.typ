#import "/template/physics.typ": *
#import "qcirc.typ": *

#ans-chapter([第8節　量子アルゴリズム])

#answer("s8.1", [8.1], aim: [位相のオラクルを行列で書いてドイチュの回路をすべての場合でたどり、位相のキックバックと、ふつうの計算との差を説明できること。], back: [#box[第8節]ステップ2・3])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$O_f$は対角に$(-1)^(f(0))$、$(-1)^(f(1))$が並ぶ行列なので、4~つの関数でそれぞれ$I$、$Z$、#h(1.2pt)$-Z$、#h(1.2pt)$-I$です。$H I H ket(0) = ket(0)$、$H Z H ket(0) = X ket(0) = ket(1)$で、#h(1.2pt)$-Z$と$-I$ではそれぞれに$-1$がかかるだけなので
  $ (0, 0): ket(0), quad (0, 1): ket(1), quad (1, 0): -ket(1), quad (1, 1): -ket(0) $
  です。測った結果は、定数の$(0, 0)$、$(1, 1)$で0、つり合いの$(0, 1)$、$(1, 0)$で1で、正しく見分けています。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$f(x) = 0$なら$U_f ket(x) ket(y) = ket(x) ket(y)$なので、$ket(-)$はそのままです。$f(x) = 1$なら$ket(y)$が反転し、$ket(-) = (ket(0) - ket(1)) slash sqrt(2)$は$(ket(1) - ket(0)) slash sqrt(2) = -ket(-)$になります。どちらも$(-1)^(f(x)) ket(x) ket(-)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　1~回呼ぶと、$f(0)$か$f(1)$のどちらか1~つの値しか分かりません。たとえば$f(0) = 0$とわかっても、$f(1) = 0$（定数）とも$f(1) = 1$（つり合い）とも矛盾しないので、決められません。
  ]
]

#answer("s8.2", [8.2], aim: [グローバーの1~回を、面の中の折り返しと行列の計算の両方でたどり、1~回ごとに角$2 theta$~回ることと、くり返しすぎると確率が下がることを確かめられること。], back: [#box[第8節]ステップ5・6])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　目印でない3~つを同じ係数で足した状態を使うと
  $ ket(s') = 1 / sqrt(3) (ket(00) + ket(01) + ket(11)), quad ket(s) = 1 / 2 ket(w) + sqrt(3) / 2 ket(s') $
  です。$sin 30 degree = 1 slash 2$なので、$ket(s)$の角は$30 degree$です。$O_w$は$ket(w)$の成分の符号を変えるので
  $ O_w ket(s) = -1 / 2 ket(w) + sqrt(3) / 2 ket(s') $
  で（係数では順に$(1 slash 2, 1 slash 2, -1 slash 2, 1 slash 2)$）、角は$-30 degree$です。$mel(s, O_w, s) = -1 slash 4 + 3 slash 4 = 1 slash 2$なので
  $ D O_w ket(s) = 2 ket(s) mel(s, O_w, s) - O_w ket(s) = ket(s) - O_w ket(s) = ket(w) $
  で、角は$90 degree$です。$ket(s)$の向き（$30 degree$）について$-30 degree$を折り返すと$90 degree$になり、1~回で角$2 theta = 60 degree$だけ回りました。

  係数で書くと$(0, 0, 1, 0)$、つまり$ket(10)$で、#study-ref("read-6")[解説例「4~つの中から探す」]と同じ結果です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$ketbra(s, s)$はすべての成分が$1 slash 4$の行列なので、$D$は対角が$2 slash 4 - 1 = -1 slash 2$、ほかが$1 slash 2$の行列です。
  $ D = 1 / 2 mat(-1, 1, 1, 1; 1, -1, 1, 1; 1, 1, -1, 1; 1, 1, 1, -1) $
  $(1 slash 2, 1 slash 2, -1 slash 2, 1 slash 2)$にかけると、1つ目の成分は$(-1 slash 2 + 1 slash 2 - 1 slash 2 + 1 slash 2) slash 2 = 0$、3つ目は$(1 slash 2 + 1 slash 2 + 1 slash 2 + 1 slash 2) slash 2 = 1$で、ほかも0になり、（1）と同じです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$O_w$で$ket(10)$は$-ket(10)$になり、係数の平均は$-1 slash 4$です。折り返すと、目印は$-1 slash 2 + 1 = 1 slash 2$、ほかは$-1 slash 2$なので、目印の確率は$1 slash 4$です。角で見ても$5 theta = 150 degree$で、$sin^2 150 degree = 1 slash 4$と合います。
  ]
]

#answer("s8.3", [8.3], aim: [グローバーのアルゴリズムの回数と確率を数値で求め、目印が複数あるときの式を使い、ふつうの探し方の平均の回数と比べられること。], back: [#box[第8節]ステップ6・7])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$sin theta = 1 slash 1024$なので、$theta approx 9.77 times 10^(-4)$です。$pi slash (4 theta) - 1 slash 2 approx 804.2 - 0.5 = 803.7$なので、いちばんよいのは$k = 804$です。そのとき
  $ (2 k + 1) theta = 1609 theta approx 1.5713 $
  で、$pi slash 2 approx 1.5708$とのずれは約$4.9 times 10^(-4)$です。確率は
  $ cos^2 (4.9 times 10^(-4)) approx 1 - 2.4 times 10^(-7) $
  で、ほぼ1です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$sin theta = sqrt(4 slash 2^20) = 1 slash 512$なので、$k approx (pi slash 4) times 512 - 1 slash 2 approx 401.6$、つまり約402~回です。目印が4~倍になると、回数は$sqrt(4) = 2$~分の1になります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　目印は、でたらめな順の1#sym.wj;番目から$N$番目のどこにも同じ確率でいるので、平均は$(1 + 2 + dots.c + N) slash N = (N + 1) slash 2 approx 5.2 times 10^5$~回です。（1）の804~回の約650~倍です。
  ]
]
