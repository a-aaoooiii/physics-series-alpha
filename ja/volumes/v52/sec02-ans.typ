#import "/template/physics.typ": *

#ans-chapter([第2節　逆格子])

#answer("s2.1", [2.1], aim: [外積で逆格子の基本ベクトルを作り、立方体の格子の逆格子を求められること。], back: [#box[第1節]ステップ5の体心立方格子の基本並進ベクトル])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$V = bold(a)_1 dot (bold(a)_2 times bold(a)_3)$とおくと、$bold(a)_1 dot bold(b)_1 = 2 pi V slash V = 2 pi$です。$bold(a)_2 times bold(a)_3$は$bold(a)_2$にも$bold(a)_3$にも垂直なので、$bold(a)_2 dot bold(b)_1 = bold(a)_3 dot bold(b)_1 = 0$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$bold(a)_2 times bold(a)_3 = a^2 (1, 0, 0)$、$V = a^3$なので
  $ bold(b)_1 = (2 pi) / a (1, 0, 0), quad bold(b)_2 = (2 pi) / a (0, 1, 0), quad bold(b)_3 = (2 pi) / a (0, 0, 1) $
  で、1辺$2 pi slash a$の単純立方格子です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　#box[第1節]の確認問題1.1(1)から$bold(a)_2 times bold(a)_3 = (a^2 slash 4)(0, 2, 2)$、$V = a^3 slash 2$なので
  $ bold(b)_1 = 2 pi dot ((a^2 slash 4)(0, 2, 2)) / (a^3 slash 2) = (2 pi) / a (0, 1, 1) $
  です。同じく$bold(b)_2 = (2 pi slash a)(1, 0, 1)$、$bold(b)_3 = (2 pi slash a)(1, 1, 0)$です。これは、#box[第1節]の面心立方格子の基本並進ベクトル$(a slash 2)(0, 1, 1)$などで、$a slash 2$を$2 pi slash a$にかえたものなので、1辺$4 pi slash a$の立方体の面心立方格子です。
  ]
]

#answer("s2.2", [2.2], aim: [格子の座標で直交性を示し、周期的な数密度の係数を単位胞の積分で計算し、実数の関数の係数の性質を導けること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　差を$bold(G) - bold(G)' = Delta h thin bold(b)_1 + Delta k thin bold(b)_2 + Delta l thin bold(b)_3$（$Delta h$などは整数）とおくと
  $ (bold(G) - bold(G)') dot bold(r) = 2 pi (Delta h thin x_1 + Delta k thin x_2 + Delta l thin x_3), quad dif^3 r = V_"c" dif x_1 dif x_2 dif x_3 $
  なので
  $ 1 / V_"c" integral_"単位胞" ee^(ii (bold(G) - bold(G)') dot bold(r)) dif^3 r = integral_0^1 ee^(2 pi ii Delta h thin x_1) dif x_1 integral_0^1 ee^(2 pi ii Delta k thin x_2) dif x_2 integral_0^1 ee^(2 pi ii Delta l thin x_3) dif x_3 $
  です。各積分は、整数が0なら1、0でなければ0なので、全体は$delta_(bold(G) bold(G)')$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　オイラーの公式で$cos^2 (pi x slash a) = 1 slash 2 + (ee^(2 pi ii x slash a) + ee^(-2 pi ii x slash a)) slash 4$と書き、$G = 2 pi h slash a$とすると
  $ n_G = 2 / a^2 integral_0^a (1 / 2 + 1 / 4 ee^(2 pi ii x slash a) + 1 / 4 ee^(-2 pi ii x slash a)) ee^(-2 pi ii h x slash a) dif x $
  です。3~つの項の$integral_0^a ee^(2 pi ii (j - h) x slash a) dif x$（$j = 0, 1, -1$）は、$j = h$なら$a$、ちがえば0なので、$n_0 = 1 slash a$（平均の数密度）、$h = plus.minus 1$で$n_G = 1 slash (2 a)$、ほかの$n_G$はすべて0です。

  なめらかな分布なので、#h(1.2pt)$abs(h) >= 2$の成分はありません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$n_(-bold(G)) = (1 slash V_"c") integral n ee^(ii bold(G) dot bold(r)) dif^3 r$です。$n$が実数なので、これは$n_(bold(G)) = (1 slash V_"c") integral n ee^(-ii bold(G) dot bold(r)) dif^3 r$の複素共役です。
  ]
]

#answer("s2.3", [2.3], aim: [面が逆格子ベクトルに垂直で、間隔が$2 pi slash abs(bold(G))$になることを説明し、格子面の間隔と、面が軸を切る点を求められること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$d = a slash sqrt(h^2 + k^2 + l^2)$から、$(1 0 0)$は$a$、$(1 1 0)$は$a slash sqrt(2) approx 0.707 a$、$(1 1 1)$は$a slash sqrt(3) approx 0.577 a$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$bold(G) dot (bold(a)_1 slash h) = (h bold(b)_1 + k bold(b)_2 + l bold(b)_3) dot bold(a)_1 slash h = 2 pi h slash h = 2 pi$です。$bold(a)_2 slash k$、$bold(a)_3 slash l$も同じです。面の上の点$bold(r)$の$bold(G)$の向きの成分は、どの点でも$bold(G) dot bold(r) slash abs(bold(G)) = 2 pi slash abs(bold(G))$です。面$bold(G) dot bold(r) = 0$の上の点では0なので、2~つの面は$bold(G)$に垂直で、$2 pi slash abs(bold(G))$離れています。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$d = 2 pi slash abs(bold(G))$から、2~つの面の組の間隔は
  $ (2 pi) / a (1, 1, 1) : quad a / sqrt(3) approx 0.208 "nm", quad (2 pi) / a (2, 0, 0) : quad a / 2 approx 0.181 "nm" $
  です。
  ]
]
