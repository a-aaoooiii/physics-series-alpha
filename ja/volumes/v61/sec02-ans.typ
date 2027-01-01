#import "/template/physics.typ": *

#ans-chapter([第2節　固定点の分類])

#answer("s2.1", [2.1], aim: [トレースと行列式から固定点の型を決め、固有ベクトルから近づく向き・入ってくる向きを、$J_(21)$の符号から回る向きを読めること。], back: [#box[第2節]ステップ2〜5のトレースと行列式])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　(i) $tau = 1 + 2 = 3$、$Delta = 1 dot 2 - 2 dot 3 = -4 < 0$で、鞍点（不安定）です。

  (ii) $tau = -4$、$Delta = (-2)(-2) - 1 dot (-1) = 5$、$tau^2 - 4 Delta = 16 - 20 = -4 < 0$で、$tau < 0$なので安定な渦状点です。

  (iii) $tau = -6$、$Delta = 9 - 1 = 8$、$tau^2 - 4 Delta = 36 - 32 = 4 > 0$で、$tau < 0$なので安定な結節点です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　固有値は$(3 plus.minus sqrt(9 + 16)) slash 2 = 4, -1$です。$lambda = -1$の固有ベクトルは、$(A + I) bold(v) = bold(0)$の1#sym.wj;行目$2 v_1 + 2 v_2 = 0$から$(1, -1)$です。原点に近づくのは、直線$y = -x$の上の状態です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$J_(21) = -1 < 0$なので、$(1, 0)$では下へ動き、時計回りです。固有値は$-2 plus.minus ii$なので、角振動数は$beta = sqrt(5 - 4) = 1$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　固有値は$(-6 plus.minus 2) slash 2 = -2, -4$です。絶対値の小さい$lambda = -2$の固有ベクトルは、$(A + 2 I) bold(v) = bold(0)$の1#sym.wj;行目$-v_1 + v_2 = 0$から$(1, 1)$で、ほとんどの軌道は直線$y = x$の向きに沿って入ってきます。
  ]
]

#answer("s2.2", [2.2], aim: [非線形の系の固定点でヤコビ行列を求めて型を決め、渦心点の場合は保存量で閉じた軌道を確かめられること。], back: [#box[第2節]ステップ1・8の線形化と保存量])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$x (1 - y) = 0$と$y (x - 1) = 0$から、固定点は$(0, 0)$と$(1, 1)$です。ヤコビ行列は
  $ J = mat(1 - y, -x; y, x - 1) $
  です。$(0, 0)$では対角の成分が$1$と$-1$で、$Delta = -1 < 0$の鞍点です。$(1, 1)$では1#sym.wj;行目が$(0, -1)$、2#sym.wj;行目が$(1, 0)$で、$tau = 0$、$Delta = 1$の渦心点です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$dot(x) = x (1 - y)$、$dot(y) = y (x - 1)$を使うと
  $ (dif V) / (dif t) = (1 - 1 / x) dot(x) + (1 - 1 / y) dot(y) = (x - 1)(1 - y) + (y - 1)(x - 1) = 0 $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$(1, 1)$は1#sym.wj;次の近似では渦心点ですが、それだけでは閉じた軌道とは言えません（ステップ8）。$V$の偏導関数$1 - 1 slash x$と$1 - 1 slash y$は$(1, 1)$で0になり、2#sym.wj;階の偏導関数は$1 slash x^2 = 1 > 0$、$1 slash y^2 = 1 > 0$（まぜた偏導関数は0）なので、$V$は$(1, 1)$で極小です。軌道は$V$の閉じた等高線で、$(1, 1)$のまわりを回り続けます（2~つの数がずれて増え減りをくり返します）。$J_(21) = 1 > 0$なので、反時計回りです。
  ]
]

#answer("s2.3", [2.3], aim: [摩擦のある振り子の固定点を分類し、鞍点に入ってくる向きと出ていく向きを固有ベクトルから求め、エネルギーが減ることから、行き先を説明できること。], back: [#box[第2節]ステップ6と#study-ref("read-2")[解説例「減衰振動を、相空間で見る」]])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　固定点$(theta^*, 0)$でのヤコビ行列は
  $ J = mat(0, 1; -cos theta^*, -b) $
  です。$(0, 0)$では
  $ tau = -0.5, quad Delta = 1, quad tau^2 - 4 Delta = 0.25 - 4 < 0 $
  で、安定な渦状点です。ずれは$ee^(tau t slash 2) = ee^(-0.25 t)$のように小さくなるので、小さくなる割合は$b slash 2 = 0.25$です。回る角振動数は
  $ beta = sqrt(Delta - tau^2 / 4) = sqrt(1 - 0.0625) = sqrt(0.9375) approx 0.97 $
  です。$(pi, 0)$では$Delta = -1 < 0$で鞍点です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$(pi, 0)$では$-cos theta^* = 1$なので、ヤコビ行列の1#sym.wj;行目は$(0, 1)$、2#sym.wj;行目は$(1, -0.5)$です。固有方程式$lambda^2 + 0.5 lambda - 1 = 0$から、固有値は$lambda = (-0.5 plus.minus sqrt(4.25)) slash 2$、つまり$0.78$と$-1.28$です。1#sym.wj;行目$-lambda v_1 + v_2 = 0$から、固有ベクトルは$(1, lambda)$です。入ってくる向きは$(1, -1.28)$、出ていく向きは$(1, 0.78)$で、摩擦のない振り子の$(1, minus.plus 1)$にくらべて、入ってくる向きは急に、出ていく向きはゆるやかになります（図2.3の赤と橙の傾きも同じです）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$dif E slash upright(d) t = omega dot(omega) + sin theta thin dot(theta) = omega (-sin theta - b omega) + omega sin theta = -b omega^2 <= 0$です。$E$は増えず、$omega != 0$のあいだは減り続けます。$E >= -1$なので、$E$はある値に近づき、最後には$omega$が0のまま動かない状態、つまり固定点に近づきます。鞍点$(pi, 0)$には、赤の曲線の上の特別な状態しか近づかないので、ほとんどの状態は、どこかの真下（$theta = 0$、#h(1.2pt)$plus.minus 2 pi$、…）に落ち着きます。
  ]
]
