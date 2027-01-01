#import "/template/physics.typ": *

#ans-chapter([第3節　多電子原子])

#answer("s3.1", [3.1], aim: [量子欠損で準位を計算し、測ったイオン化エネルギーから量子欠損を求め、量子欠損が$l$とともに小さくなる理由と、簡単な模型の当たる点と限界を確かめられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]
  $ E_(4 upright(s)) = -(13.61 "eV") / (4 - 1.357)^2 approx -1.95 "eV", quad E_(3 upright(d)) = -(13.61 "eV") / (3 - 0.010)^2 approx -1.52 "eV" $
  で、4sのほうが低い準位です。$n$が小さい3dより、しみこみの大きい4sが下にくることが、カリウムで4sが先に詰まることにもつながります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$13.61 slash (n^*)^2 = 4.34$から$n^* = sqrt(13.61 slash 4.34) approx 1.77$で、$delta_"s" = 4 - 1.77 approx 2.23$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$delta_l = l + 1 slash 2 - sqrt((l + 1 slash 2)^2 - 0.24)$から
  $ delta_"s" = 0.5 - sqrt(0.01) = 0.40, quad delta_"p" = 1.5 - sqrt(2.01) approx 0.08, quad delta_"d" = 2.5 - sqrt(6.01) approx 0.05 $
  です。$delta_"s"$は合わせたので一致し、$l$とともに小さくなる点も合いますが、pとdは測った値より大きめです。

  原子核の近くの引力を$-A slash r^2$の形にしたのが、おおまかすぎるからです。$delta_l$が$l$とともに小さくなるのは、$l$が大きいほど遠心力ポテンシャル$ℏ^2 l (l + 1) slash (2 m_e r^2)$が電子を原子核から遠ざけ、閉じた殻の中へのしみこみが小さくなるからです。

  模型でも、同じ$gamma$で$delta_l approx gamma slash (2 l + 1)$と、$l$とともに小さくなります。
  ]
]

#answer("s3.2", [3.2], aim: [K#sub[α]線のエネルギーを遮蔽の考えから導き、X線のエネルギーと原子番号を行き来して、原子番号が原子核の電荷であることと、近似の精度が$Z$とともにどう変わるかを確かめられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　ステップ5と同じく、1sと2pの電子はほかの電子の雲の内側にいて、残った1~つの1sの電子だけが原子核の電荷を1打ち消すと考えます。2~つの準位は電荷$(Z - 1) e$の水素型の準位なので
  $ E_(upright(K) alpha) approx (Z - 1)^2 E_"R" (1 / 1^2 - 1 / 2^2) = 3 / 4 (Z - 1)^2 E_"R" $
  で、$(Z - 1)^2$に比例します。鉄では
  $ E_(upright(K) alpha) approx 3 / 4 times 25^2 times 13.6 "eV" med approx 6.38 times 10^3 "eV", quad lambda = (1240 "eV·nm") / (6.38 times 10^3 "eV") approx 0.194 "nm" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$(Z - 1)^2 = 17.4 times 10^3 slash (0.75 times 13.6) approx 1.71 times 10^3$から$Z - 1 approx 41.3$で、$Z = 42$（モリブデン）です。X線のエネルギーで決まる$Z$は、1sと2pの電子を引く原子核の電荷（陽子の数）です。原子番号は原子核の電荷を表し、周期表はその順に並んでいます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　鉄は$6.40 slash 6.375 approx 1.004$、(2)の元素は定理の値$(3 slash 4) times 41^2 times 13.6$~eV#h(3pt)$approx 17.15$~keVとくらべて$17.4 slash 17.15 approx 1.015$です。$Z$が大きいほど、測った値が定理の値より大きくなり、定理の値は小さめになります。
  ]
]

#answer("s3.3", [3.3], aim: [排他原理のもとで2~つの電子の入り方を数え、許される項を見つけ、空いた席を粒子とみる考えを使えること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$M_S = 1$では2~つとも上向きで、違う$m_l$に入るので、$(1, 0)$、$(1, -1)$、$(0, -1)$の3~通り（$M_L = 1, 0, -1$）です。$M_S = 0$では、上向きと下向きが1~つずつで、同じ$m_l$に入ってもよいので9~通りです。$M_L >= 0$、$M_S >= 0$の部分は
  $ M_L = 2 : (M_S = 0) thick 1, (M_S = 1) thick 0 ; quad M_L = 1 : 2, 1 ; quad M_L = 0 : 3, 1 $
  です（それぞれ$M_S = 0$の数、$M_S = 1$の数）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$""^1 upright(D)$（$L = 2$、$S = 0$）は、$M_L = 2, 1, 0$の$M_S = 0$から1~つずつを使います。残りは、$M_L = 1$で$(1, 1)$、$M_L = 0$で$(2, 1)$です。次に大きい$M_L = 1$には$M_S = 1$があるので、$""^3 upright(P)$（$L = 1$、$S = 1$）があり、$M_L = 1, 0$の$M_S = 1, 0$から1~つずつを使います。最後に$M_L = 0$、$M_S = 0$の1~つが残り、これが$""^1 upright(S)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　6~つの席のうち4~つが埋まると、空いた席は2~つです。空いた2~つの席の選び方は、2~つの電子の入り方と同じ15~通りで、$M_L$と$M_S$は符号が逆になるだけなので、同じ$""^1 upright(D)$、$""^3 upright(P)$、$""^1 upright(S)$が出ます。フントの規則で$S = 1$、$L = 1$の$""^3 upright(P)$がいちばん低く、殻の半分より多く埋まっているので$J = L + S = 2$で、基底状態は$""^3 upright(P)_2$です。
  ]
]
