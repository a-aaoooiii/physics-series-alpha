#import "/template/physics.typ": *

#ans-chapter([第3節　ディラック方程式])

#answer("s3.1", [3.1], aim: [ディラック方程式の係数の条件を導き、トレースとパウリ行列の性質から、4#sym.wj;行4#sym.wj;列が必要なことを確かめられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$p_i$は数のように交換し、行列は順番を変えられないので
  $ hat(H)^2 = (sum_i alpha_i p_i + beta m)(sum_j alpha_j p_j + beta m) = sum_(i, j) alpha_i alpha_j p_i p_j + m sum_i (alpha_i beta + beta alpha_i) p_i + beta^2 m^2 $
  です。$i = j$の項は$alpha_i^2 p_i^2$、$i != j$の項は2~つずつ組にして$(alpha_i alpha_j + alpha_j alpha_i) p_i p_j$です。どんな$bold(p)$でも$p^2 + m^2$に等しいためには、$alpha_i^2 = I$、$i != j$で${alpha_i, alpha_j} = 0$、${alpha_i, beta} = 0$、$beta^2 = I$が必要です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　${alpha_x, beta} = 0$に右から$alpha_x$をかけると、$alpha_x beta alpha_x + beta alpha_x^2 = 0$で、$beta = -alpha_x beta alpha_x$です。トレースをとると
  $ op("tr") beta = -op("tr")(alpha_x beta alpha_x) = -op("tr")(beta alpha_x alpha_x) = -op("tr") beta $
  なので、$op("tr") beta = 0$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$(bold(a) dot bold(sigma))(bold(b) dot bold(sigma)) = sum_(i, j) a_i b_j sigma_i sigma_j$で、$i$と$j$を入れかえたものを足すと
  $ {bold(a) dot bold(sigma), bold(b) dot bold(sigma)} = sum_(i, j) a_i b_j {sigma_i, sigma_j} = sum_(i, j) a_i b_j 2 delta_(i j) I = 2 (bold(a) dot bold(b)) I $
  です。2#sym.wj;行2#sym.wj;列の行列で、2#sym.wj;乗が$I$でほかと反交換するものは、エルミートでトレースが0なので（(2)と同じ）、$bold(a) dot bold(sigma)$の形です（#h(1.2pt)$|bold(a)| = 1$）。

  反交換するのは$bold(a) dot bold(b) = 0$、つまり3~次元のベクトルが直交するときなので、たがいに直交する3~次元のベクトルが4~つはないことから、4~つの行列はとれません。
  ]
]

#answer("s3.2", [3.2], aim: [ディラック表示の行列を成分で書いて反交換関係を確かめ、方程式をガンマ行列の形に直し、ほかの表示も条件を満たすことを確かめられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　ブロックを成分に開くと
  $ alpha_x = mat(0, 0, 0, 1; 0, 0, 1, 0; 0, 1, 0, 0; 1, 0, 0, 0), quad beta = mat(1, 0, 0, 0; 0, 1, 0, 0; 0, 0, -1, 0; 0, 0, 0, -1) $
  です。$alpha_x beta$は$alpha_x$の第3・4#sym.wj;列に、$beta alpha_x$は第3・4#sym.wj;行に$-1$をかけたものです。
  $ alpha_x beta = mat(0, 0, 0, -1; 0, 0, -1, 0; 0, 1, 0, 0; 1, 0, 0, 0), quad beta alpha_x = mat(0, 0, 0, 1; 0, 0, 1, 0; 0, -1, 0, 0; -1, 0, 0, 0) $
  で、和は0です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$ii partial_t psi = -ii alpha_k partial_k psi + beta m psi$に左から$beta$をかけ、$beta^2 = I$と$gamma^0 = beta$、$gamma^k = beta alpha_k$を使うと
  $ ii beta partial_t psi + ii beta alpha_k partial_k psi - m psi = (ii gamma^mu partial_mu - m) psi = 0 $
  です。(1)の$beta alpha_x$が$gamma^1$で、ブロックで書くと
  $ gamma^1 = mat(0, sigma_x; -sigma_x, 0), quad (gamma^1)^2 = mat(-sigma_x^2, 0; 0, -sigma_x^2) = -I, quad (gamma^1)^dagger = mat(0, -sigma_x; sigma_x, 0) = -gamma^1 $
  です（$sigma_x^dagger = sigma_x$）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　ブロックのかけ算で
  $ alpha'_i^2 = mat(sigma_i^2, 0; 0, sigma_i^2) = I, quad {alpha'_i, alpha'_j} = mat({sigma_i, sigma_j}, 0; 0, {sigma_i, sigma_j}) = 2 delta_(i j) I, quad beta'^2 = mat(I, 0; 0, I) = I, \ alpha'_i beta' = mat(0, -sigma_i; sigma_i, 0), quad beta' alpha'_i = mat(0, sigma_i; -sigma_i, 0) $
  で、下の段の2~つの和は0です。どれもエルミートなので、条件をすべて満たします。
  ]
]

#answer("s3.3", [3.3], aim: [ディラック方程式の連続の式を導き、解の密度と流れを計算して、流れと密度の比が粒子の速さになることを確かめられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　本文ステップ6のとおりです。方程式とそのエルミート共役に、それぞれ左から$psi^dagger$、右から$psi$をかけて引くと、$beta m$の項は消え、$ii partial_t (psi^dagger psi) = -ii partial_k (psi^dagger alpha_k psi)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$bold(p) psi = -ii nabla psi = 0$なので$hat(H) psi = beta m psi$で、$beta (1, 0, 0, 0)^upright(T) = (1, 0, 0, 0)^upright(T)$から$hat(H) psi = m psi$です。左辺は$ii partial_t psi = m psi$なので、解です。$rho = psi^dagger psi = 1$です。$alpha_i$は上の2~つの成分と下の2~つの成分をつなぐだけなので、$psi^dagger alpha_i psi = 0$で、$bold(j) = 0$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　上の2~成分を$phi = (1, 0)^upright(T)$、下の2~成分を$chi = (p slash (E + m), 0)^upright(T)$とします。
  $ rho = 1 + p^2 / (E + m)^2 = ((E + m)^2 + p^2) / (E + m)^2 = (2 E (E + m)) / (E + m)^2 = (2 E) / (E + m) $
  です（$p^2 = E^2 - m^2$）。$alpha_z$は上の2~成分と下の2~成分を$sigma_z$でつなぐので
  $ j_z = phi^dagger sigma_z chi + chi^dagger sigma_z phi = (2 p) / (E + m) $
  です。比は
  $ j_z / rho = (2 p) / (E + m) dot (E + m) / (2 E) = p / E $
  で、相対論の粒子の速さです。
  ]
]
