#import "/template/physics.typ": *

#ans-chapter([第4節　リー群とリー代数])

#answer("s4.1", [4.1], aim: [生成子の行列の指数関数を級数で計算して回転行列を作り、交換する生成子では指数関数の積が和の指数関数になることを使えること。], back: [#study-ref("qin2")[入口テスト2]の行列の指数関数])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$cos pi = -1$、$sin pi = 0$、$cos 2 pi = 1$、$sin 2 pi = 0$なので
  $ ee^(pi G) = I cos pi + G sin pi = -I, quad ee^(2 pi G) = I cos 2 pi + G sin 2 pi = I $
  です。#h(1.2pt)$-I$はどのベクトルも逆向きにする$180 degree$の回転で、図4.1では単位元$e$と反対側（円の左端）の点です。

  $I$は円を1周して$e$に戻った点です。$180 degree$の回転を2~回続けると1周なので、(3)の$ee^(pi G) ee^(pi G) = (-I)(-I) = I = ee^(2 pi G)$とも合います。

  $G$の固有値は$plus.minus ii$なので、$ee^(theta G)$の固有値は$ee^(plus.minus ii theta)$で、$theta = 2 pi$でどちらも1に戻ります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$J_z^2$は対角に$-1$、#h(1.2pt)$-1$、$0$が並ぶ行列で、$J_z^3 = J_z^2 J_z = -J_z$です。$J_z^4 = -J_z^2$なので、級数を分けると
  $ ee^(alpha J_z) = I + J_z (alpha - alpha^3 / 3! + dots.c) + J_z^2 (alpha^2 / 2! - alpha^4 / 4! + dots.c) = I + J_z sin alpha + J_z^2 (1 - cos alpha) $
  です。$x y$の部分では$I - I (1 - cos alpha) + G sin alpha = I cos alpha + G sin alpha$、$z$の部分では1なので、$R_z (alpha)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$theta_1 G$と$theta_2 G$は交換するので
  $ ee^(theta_1 G) ee^(theta_2 G) = ee^((theta_1 + theta_2) G) $
  です。(1)から、これは$R(theta_1) R(theta_2) = R(theta_1 + theta_2)$を表します。平面の回転が可換なのは、生成子が1~つで、それ自身と交換するからです。
  ]
]

#answer("s4.2", [4.2], aim: [回転の生成子の交換子を、行列の積と外積の2~通りで計算し、構造定数の性質を確かめられること。], back: [#box[第4巻]#sym.wj;#box[第3節]の外積の公式])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$J_x J_y$は2~行1~列だけが1の行列、$J_y J_x$は1~行2~列だけが1の行列なので、$[J_x, J_y]$は2~行1~列が1、1~行2~列が$-1$で、$J_z$です。例えば第1列は、$bold(e)_x$を右から順に動かして確かめられます。
  $ J_x J_y bold(e)_x = J_x (-bold(e)_z)=bold(e)_y, quad J_y J_x bold(e)_x=bold(0) $
  同じように、$J_y J_z$は3~行2~列だけが1、$J_z J_y$は2~行3~列だけが1なので、$[J_y, J_z]$は3~行2~列が1、2~行3~列が$-1$で、$J_x$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　ステップ4と同じように、$bold(a) times (bold(b) times bold(v)) = bold(b) (bold(a) dot bold(v)) - bold(v) (bold(a) dot bold(b))$を使うと
  $ [bold(m) dot bold(J), bold(n) dot bold(J)] bold(v) = bold(m) times (bold(n) times bold(v)) - bold(n) times (bold(m) times bold(v)) = bold(n) (bold(m) dot bold(v)) - bold(m) (bold(n) dot bold(v)) $
  です（$bold(v) (bold(m) dot bold(n))$の項は打ち消し合います）。右辺は同じ公式で$(bold(m) times bold(n)) times bold(v) = ((bold(m) times bold(n)) dot bold(J)) bold(v)$なので、$[bold(m) dot bold(J), bold(n) dot bold(J)] = (bold(m) times bold(n)) dot bold(J)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$[J_y, J_z] = J_x$なので$[J_x, [J_y, J_z]] = [J_x, J_x] = 0$です。同じように、残りの2~つの項も$[J_y, J_y] = 0$、$[J_z, J_z] = 0$で、和は0です。交換子は、どんな3~つの行列でもこの恒等式を満たします（左辺を展開すると、12~個の積が2~つずつ打ち消し合います）。
  ]
]

#answer("s4.3", [4.3], aim: [小さな回転の組み合わせで残る回転を数で見積もり、量子力学の回転演算子と平行移動の演算子で、交換子の役割を確かめられること。], back: [#study-ref("qin3")[入口テスト3]の回転演算子、#study-ref("read-4")[解説例「平行移動は可換」]])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$epsilon = 5 degree$は0.0873 radなので、残る角は約0.00762 radです。度に直すと
  $ 0.00762 times 180 / pi approx 0.44 degree $
  です（4~つの回転行列の積から求めた正確な値は$0.436 degree$）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$A = -ii hat(L)_x slash ℏ$、$B = -ii hat(L)_y slash ℏ$とすると、$hat(R)_x (epsilon) = ee^(epsilon A)$、$hat(R)_y (epsilon) = ee^(epsilon B)$です。ステップ5の展開は行列でも演算子でも同じなので
  $ hat(R)_x (epsilon) hat(R)_y (epsilon) hat(R)_x (-epsilon) hat(R)_y (-epsilon) approx 1 + epsilon^2 [A, B] = 1 - epsilon^2 / ℏ^2 [hat(L)_x, hat(L)_y] = 1 - (ii epsilon^2 hat(L)_z) / ℏ $
  です。右辺は$hat(R)_z (epsilon^2) = ee^(-ii epsilon^2 hat(L)_z slash ℏ)$の1~次までと同じです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$hat(p)_x$と$hat(p)_y$は交換するので、4~つの指数関数を1~つにまとめられ、指数は
  $ -ii / ℏ (a hat(p)_x + b hat(p)_y - a hat(p)_x - b hat(p)_y) = 0 $
  です。したがって、近似なしで1です。回転では生成子が交換しないので、ずれが残ります。
  ]
]
