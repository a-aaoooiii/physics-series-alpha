#import "/template/physics.typ": *

#ans-chapter([第1節　占有数で数える])

#answer("s1.1", [1.1], aim: [3~つの数え方で数え、状態が多いと$N!$で割る数え方と合うことを確かめること。], back: [#study-ref("qin4")[入口テスト4]の入れかえの対称性])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　区別できる粒子は$4^3 = 64$~通りです。同種粒子には番号がなく、入れかえで移り合う入れ方は同じ状態なので、占有数の組1~つが状態1~つです。ボース粒子は占有数の組の数で、$(3, 0, 0, 0)$の形が4~通り、$(2, 1, 0, 0)$の形が$4 times 3 = 12$~通り、$(1, 1, 1, 0)$の形が4~通りで、合わせて20~通りです。フェルミ粒子は$(1, 1, 1, 0)$の形の4~通りです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$binom(2 + 3 - 1, 2) = binom(4, 2) = 6$、$binom(3, 2) = 3$です。2つを別々に入れる組は$(1,1,0)$の並べかえで3~通りです。ボース粒子には$(2,0,0)$の並べかえがさらに3~通りあります。(1)でも$binom(6, 3) = 20$、$binom(4, 3) = 4$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$N = 2$では、ボース粒子は$binom(g + 1, 2) = (g + 1) g slash 2$、フェルミ粒子は$binom(g, 2) = g (g - 1) slash 2$です。$g$が大きいと、どちらも$g^2 slash 2 = g^N slash N!$に近づきます。
  ]
]

#answer("s1.2", [1.2], aim: [ボース粒子が同じ状態に集まりやすいことを、確率とエネルギーで確かめること。], back: [#study-ref("read-1")[解説例「2~つの粒子と、2~つのエネルギー」]])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$(2, 0)$の重みは1なので、確率は$1 slash Z_"B" = 1 slash (1 + x + x^2)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　区別できる粒子でも、2~つとも下にいる入れ方は1~通りで、確率は$1 slash Z_"D" = 1 slash (1 + x)^2$です。$x = 0.5$では、ボース粒子は$1 slash 1.75 approx 0.57$、区別できる粒子は$1 slash 2.25 approx 0.44$で、ボース粒子のほうが同じ状態に集まりやすくなっています。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$x = ee^(-1) approx 0.368$なので
  $ chevron.l E chevron.r_"B" = (x + 2 x^2) / (1 + x + x^2) Delta approx 0.639 / 1.503 Delta approx 0.42 Delta, quad chevron.l E chevron.r_"D" = (2 x) / (1 + x) Delta approx 0.54 Delta $
  です。
  ]
]

#answer("s1.3", [1.3], aim: [占有数の組を書き出して、大分配関数の分解と占有数の平均の和を確かめること。], back: [#study-ref("qin1")[入口テスト1]の大分配関数])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$y_j = ee^(-beta (epsilon_j - mu))$とおくと、組$(0, 0)$、$(1, 0)$、$(0, 1)$、$(1, 1)$の重みは$1$、$y_1$、$y_2$、$y_1 y_2$です。和は$1 + y_1 + y_2 + y_1 y_2 = (1 + y_1)(1 + y_2) = xi_1 xi_2$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$partial ln (1 + y_j) slash partial mu = beta y_j slash (1 + y_j)$なので
  $ chevron.l N chevron.r = y_1 / (1 + y_1) + y_2 / (1 + y_2) = 1 / (ee^(beta (epsilon_1 - mu)) + 1) + 1 / (ee^(beta (epsilon_2 - mu)) + 1) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$ee^(beta (epsilon_1 - mu)) = 1$、$ee^(beta (epsilon_2 - mu)) = 3$なので、$chevron.l N chevron.r = 1 slash 2 + 1 slash 4 = 0.75$です。
  ]
]
