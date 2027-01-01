#import "/template/physics.typ": *

#ans-chapter([第8節　SU(3)と多重項])

#answer("s8.1", [8.1], aim: [ゲルマン行列の性質と生成子の数を確かめ、ウェイトから電荷を求められること。], back: [#box[第5節]ステップ3・4のユニタリ行列と生成子])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$lambda_8^2 = (1 slash 3) op("diag")(1, 1, 4)$なので、$op("tr")(lambda_8^2) = (1 + 1 + 4) slash 3 = 2$です。$lambda_1$、$lambda_2$、$lambda_3$は、左上の$2 times 2$がパウリ行列で、残りは0です。積も左上だけで計算でき、$[sigma_x, sigma_y] = 2 ii sigma_z$から$[lambda_1, lambda_2] = 2 ii lambda_3$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$N times N$のエルミート行列は、実数の対角成分$N$~個と、対角より上の複素数の成分$N (N - 1) slash 2$~個（実数で$N (N - 1)$~個）で決まり、合わせて$N^2$~個の実数です。行列式が1の条件から対角和が0になり、1~つ減って$N^2 - 1$~個です。$N = 2$では3~つ（パウリ行列）、$N = 3$では8~つ（ゲルマン行列）です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$Q = I_3 + Y slash 2$に、それぞれのウェイトを入れます。
  $ overline(u): -1 / 2 - 1 / 6 = -2 / 3, quad overline(d): 1 / 2 - 1 / 6 = 1 / 3, quad overline(s): 0 + 1 / 3 = 1 / 3 $
  どれもクォークの電荷と符号が逆です。
  ]
]

#answer("s8.2", [8.2], aim: [積の状態のウェイトを足し算で求め、昇降の演算子のはたらきを行列で確かめられること。], back: [#study-ref("fig-8.1")[図8.1]の反クォークのウェイト])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　クォークのウェイトと反クォークのウェイトを足します。
  #align(center, table(columns: 4, align: center, stroke: 0.4pt,
    [], [$overline(u)$ $(-1 slash 2, -1 slash 3)$], [$overline(d)$ $(1 slash 2, -1 slash 3)$], [$overline(s)$ $(0, 2 slash 3)$],
    [$u$ $(1 slash 2, 1 slash 3)$], [$(0, 0)$], [$(1, 0)$], [$(1 slash 2, 1)$],
    [$d$ $(-1 slash 2, 1 slash 3)$], [$(-1, 0)$], [$(0, 0)$], [$(-1 slash 2, 1)$],
    [$s$ $(0, -2 slash 3)$], [$(-1 slash 2, -1)$], [$(1 slash 2, -1)$], [$(0, 0)$],
  ))
  $(plus.minus 1, 0)$と$(plus.minus 1 slash 2, plus.minus 1)$の6~つが六角形の頂点に、$u overline(u)$、$d overline(d)$、$s overline(s)$の3~つが中心$(0, 0)$に並びます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$K^- = s overline(u)$のウェイトは、$s$と$overline(u)$を足して
  $ (0 - 1 / 2, -2 / 3 - 1 / 3) = (-1 / 2, -1) $
  で、$Q = -1 slash 2 - 1 slash 2 = -1$です。$overline(K)^0 = s overline(d)$は$(1 slash 2, -1)$で、$Q = 1 slash 2 - 1 slash 2 = 0$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$lambda_4 + ii lambda_5$は、1~行3~列が$1 + ii (-ii) = 2$、3~行1~列が$1 + ii dot ii = 0$で、ほかは0です。したがって$V_+$は、1~行3~列だけが1の行列です。$s = (0, 0, 1)$にかけると$(1, 0, 0) = u$になり、$u = (1, 0, 0)$にかけると、1~列めが0なので0です。ウェイトは$(0, -2 slash 3)$から$(1 slash 2, 1 slash 3)$に、$(1 slash 2, 1)$だけ動きます。
  ]
]

#answer("s8.3", [8.3], aim: [10~重項のウェイトと電荷を求め、等間隔の規則から$Omega^-$の質量を見積もり、状態の数と色の1~重項を確かめられること。], back: [#box[第8節]ステップ5・6の直積の分解])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$Delta^(++) = u u u$は$(3 slash 2, 1)$で$Q = 3 slash 2 + 1 slash 2 = 2$（$3 times 2 slash 3$と同じ）です。$Omega^- = s s s$は$(0, -2)$で$Q = 0 - 1 = -1$（$3 times (-1 slash 3)$と同じ）です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　差の平均は$(1533 - 1232) slash 2 = 150.5$~MeVです。$Omega^-$は$Xi^*$より1~段下なので
  $ M_Omega approx 1533 + 150.5 approx 1684 "MeV" $
  です。1672~MeVより12~MeV（約0.7%）大きいだけで、よく合います。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$bold(3) times.o bold(3) = bold(6) plus.o overline(bold(3))$に$bold(3)$をかけると、$bold(6) times.o bold(3)$が$6 times 3 = 18$~個、$overline(bold(3)) times.o bold(3)$が$3 times 3 = 9$~個です。前者は$bold(10) plus.o bold(8)$（$18 = 10 + 8$）、後者は$bold(8) plus.o bold(1)$（$9 = 8 + 1$）で、合わせて$27 = 10 + 8 + 8 + 1$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　ステップ5の$bold(3) times.o overline(bold(3)) = bold(8) plus.o bold(1)$から、$(bold(8) plus.o bold(1)) times.o (bold(8) plus.o bold(1))$を考えます。この中の$bold(1) times.o bold(1)$は、どの$U$でも変わらない状態どうしの積なので、やはり変わらず、1~重項です。したがってクォーク2つと反クォーク2つの組は、単独で現れるための色の条件を満たせます（クォーク2~つだけの$bold(3) times.o bold(3) = bold(6) plus.o overline(bold(3))$には、1~重項はありません）。
  ]
]
