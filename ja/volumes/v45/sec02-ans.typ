#import "/template/physics.typ": *

#ans-chapter([第2節　フェルミ分布とボース分布])

#answer("s2.1", [2.1], aim: [2~つの分布を確率の重みから直接計算し、フェルミ分布の段の幅を見積もれること。], back: [#study-ref("qin1")[入口テスト1]の等比級数、#box[第1節]ステップ3])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$y = ee^(-beta (epsilon - mu))$とおくと、$n = 0$の重みは1、$n = 1$の重みは$y$なので
  $ chevron.l n chevron.r = (0 + y) / (1 + y) = 1 / (1 slash y + 1) = 1 / (ee^(beta (epsilon - mu)) + 1) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$xi = 1 slash (1 - r)$なので
  $ chevron.l n chevron.r = (1 - r) sum_(n = 0)^infinity n r^n = (1 - r) r / (1 - r)^2 = r / (1 - r) = 1 / (1 slash r - 1) = 1 / (ee^(beta (epsilon - mu)) - 1) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$u = ee^(beta (epsilon - mu))$とすると、$upright(d) f_"F" slash upright(d) epsilon = -beta u slash (u + 1)^2$で、$epsilon = mu$（$u = 1$）では$-1 slash (4 k_"B" T)$です。この傾きの直線で1から0まで下がる幅は$4 k_"B" T$です。段の幅は$k_"B" T$の数倍で、大きさの程度（桁）は$k_"B" T$です。
  ]
]

#answer("s2.2", [2.2], aim: [2~つの分布とボルツマン因子を数でくらべ、古典的な近似が使える範囲を見積もれること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$x = (epsilon - mu) slash (k_"B" T)$とすると
  $ x = 1 : quad f_"F" approx 0.269, quad f_"B" approx 0.582, quad ee^(-x) approx 0.368 $
  $ x = 3 : quad f_"F" approx 0.0474, quad f_"B" approx 0.0524, quad ee^(-x) approx 0.0498 $
  です。$x = 3$では、3~つがかなり近くなります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$f_"B" = 1 slash (ee^(0.10) - 1) approx 9.51$、$ee^(-0.10) approx 0.905$なので、約10.5~倍です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　ボルツマン因子を基準にすると、ずれの割合はフェルミ分布で$1 slash (ee^x+1)$、ボース分布で$1 slash (ee^x-1)$です。後者のほうが大きいので、両方が1%以内になる条件は$ee^x-1>=100$、つまり$x>=ln 101 approx 4.62$です。
  ]
]

#answer("s2.3", [2.3], aim: [占有数のゆらぎの式を導き、フェルミ粒子とボース粒子のゆらぎを、ポアソン分布とくらべられること。], back: [#box[第36巻]#box[第9節]の粒子数のゆらぎ])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$n$は0か1なので$n^2 = n$で、$chevron.l n^2 chevron.r = chevron.l n chevron.r$です。$sigma_n^2 = chevron.l n^2 chevron.r - chevron.l n chevron.r^2 = chevron.l n chevron.r (1 - chevron.l n chevron.r)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$chevron.l n chevron.r = 1 slash (u - 1)$、#h(1.2pt)$partial u slash partial mu = -beta u$なので
  $ sigma_n^2 = k_"B" T (partial chevron.l n chevron.r) / (partial mu) = k_"B" T (beta u) / (u - 1)^2 = 1 / (u - 1) u / (u - 1) = chevron.l n chevron.r (1 + chevron.l n chevron.r) $
  です（$u slash (u - 1) = 1 + 1 slash (u - 1)$）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　フェルミ粒子では$sigma_n = sqrt(0.90 times 0.10) = 0.30$で、$sigma_n slash chevron.l n chevron.r approx 0.33$です。ポアソン分布なら$1 slash sqrt(0.90) approx 1.05$です。ボース粒子では$sigma_n = sqrt(10 times 11) approx 10.5$で、$sigma_n slash chevron.l n chevron.r approx 1.05$です。ポアソン分布なら$1 slash sqrt(10) approx 0.32$です。相対的なゆらぎはポアソン分布に比べて、フェルミ粒子では小さく、ボース粒子では大きいと分かります。
  ]
]
