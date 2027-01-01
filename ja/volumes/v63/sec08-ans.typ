#import "/template/physics.typ": *

#ans-chapter([第8節　偏微分方程式の数値解法])

#answer("s8.1", [8.1], aim: [差分法を手で進め、$r$が大きいと値が符号を変えながら育つことと、その理由を重みの平均で説明できること。], back: [#box[第8節]ステップ1〜4])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　1#sym.wj;段目は
  $ u_1 = 0 + 1 / 4 (1 - 0 + 0) = 0.25, quad u_2 = 1 + 1 / 4 (0 - 2 + 0) = 0.5, quad u_3 = 0.25 $
  です。2#sym.wj;段目は
  $ u_1 & = 0.25 + 1 / 4 (0.5 - 0.5 + 0) = 0.25 \
    u_2 & = 0.5 + 1 / 4 (0.25 - 1 + 0.25) = 0.375, quad u_3 = 0.25 $
  で、$(0.25, 0.375, 0.25)$です。山がなめらかに低く広がっています。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　1#sym.wj;段目と2#sym.wj;段目は
  $ u_1 & = 0 + (1 - 0 + 0) = 1, quad u_2 = 1 + (0 - 2 + 0) = -1, quad u_3 = 1 \
    u_1 & = 1 + (-1 - 2 + 0) = -2, quad u_2 = -1 + (1 + 2 + 1) = 3, quad u_3 = -2 $
  で、$(1, -1, 1)$、$(-2, 3, -2)$です。値が符号を変えながら大きくなり、計算が爆発していきます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　新しい値は$r u_(j - 1) + (1 - 2 r) u_j + r u_(j + 1)$です。$r = 1 slash 4$では重みが$(1 slash 4, 1 slash 2, 1 slash 4)$とどれも正なので、新しい値は前の値の最大と最小のあいだにおさまります。$r = 1$では重みが$(1, -1, 1)$で、まん中が負なので、前の値の範囲をこえて振れてしまいます。
  ]
]

#set text(size:11.2pt)
#set par(leading:1.3em)
#answer("s8.2", [8.2], aim: [陰的な方法の増幅率を求めて、どんなきざみ幅でも安定なことを示し、ステップ1の差分法との計算の量のちがいを見積もれること。], back: [#box[第8節]ステップ3・4])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$u_j^n = G^n ee^(ii k j Delta x)$を入れて$G^n ee^(ii k j Delta x)$で割ると
  $ G - 1 = r G (ee^(ii k Delta x) - 2 + ee^(-ii k Delta x)) = -4 r G sin^2 (k Delta x) / 2 $
  なので、$G = 1 slash (1 + 4 r sin^2 (k Delta x slash 2))$です。分母は1以上なので、どんな$r > 0$でも$0 < G <= 1$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$sin^2 (pi slash 2) = 1$なので、陰的な方法では$G = 1 slash (1 + 4) = 0.2$~倍になって消えていきます。ステップ1の差分法では$G = 1 - 4 = -3$で、1#sym.wj;段ごとに符号を変えて3~倍に育ちます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$Delta t <= Delta x^2 slash (2 D) = 10^(-4) slash 2 = 5 times 10^(-5)$なので、$t = 1$まで$1 slash (5 times 10^(-5)) = 2 times 10^4$~段が要ります。陰的な方法なら$Delta t = 0.01$（$r = 100$）でも安定で、100#sym.wj;段ですみます。1#sym.wj;段ごとに99~個の未知数の連立1#sym.wj;次方程式を解きますが、となりどうしだけがつながった形なので、手間は少なくてすみます。
  ]
]

#set text(size:10.5pt)
#set par(leading:1.05em)
#answer("s8.3", [8.3], aim: [緩和法を手で進め、ずれが1~回ごとに一定の割合で小さくなることを確かめて、格子を細かくしたときの回数を見積もれること。], back: [#box[第8節]ステップ5・6])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　1~回目から順に
  $ (0, 0, 0.5), quad (0, 0.25, 0.5), quad (0.125, 0.25, 0.625), quad (0.125, 0.375, 0.625) $
  です。たとえば2~回目の$u_2$は、1~回目の$u_1 = 0$と$u_3 = 0.5$の平均で0.25です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　正しい格子の解は、両はしを結ぶ直線の$(0.25, 0.5, 0.75)$です。ずれは、1~回目が$(-0.25, -0.5, -0.25)$、2~回目が$(-0.25, -0.25, -0.25)$、3~回目が$(-0.125, -0.25, -0.125)$、4~回目が$(-0.125, -0.125, -0.125)$で、1~回目から3~回目、2~回目から4~回目と、2~回ごとにちょうど半分になります。1~回あたりでは$sqrt(1 slash 2) approx 0.707$~倍で、$cos (pi slash 4) approx 0.707$と一致します。はじめのずれ$(-0.25, -0.5, -0.75)$には、増幅率が0で1~回で消える成分も入っているので、1~回目からくらべます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$m approx 2.8 N^2$から、$N = 4$で約45~回、$N = 50$で約7000~回です。$N = 4$について、$cos (pi slash 4)$の$m$#sym.wj;乗が$10^(-6)$になる$m$を正確に求めると約40~回で、$N$が小さいと近似が少しずれます。$N = 50$では、正確に求めても約7000~回です。
  ]
]
