#import "/template/physics.typ": *

#ans-chapter([第3節　X線回折])

#answer("s3.1", [3.1], aim: [格子点の和の強め合いの形を計算し、ラウエ条件からブラッグ条件を導いて、回折の角を求められること。], back: [#box[第2巻]#sym.wj;#box[第5節]の等比級数と#box[第7節]のオイラーの公式])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$z = ee^(-ii q a)$とおくと、等比級数の和の公式から
  $ sum_(n = 0)^(N - 1) z^n = (1 - z^N) / (1 - z) $
  です。#h(1.2pt)$abs(1 - ee^(-ii x)) = 2 abs(sin(x slash 2))$から
  $ abs(sum_(n = 0)^(N - 1) ee^(-ii q n a))^2 = (sin^2 (N q a slash 2)) / (sin^2 (q a slash 2)) $
  です。$q = 2 pi m slash a$では、すべての項が1なので、和は$N$で、2#sym.wj;乗は$N^2$です（上の式でも、分母と分子が0になる極限が$N^2$）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$abs(bold(k)') = abs(bold(k))$なので、$bold(k)$と$bold(k)'$はひし形の2#sym.wj;辺で、$bold(G) = bold(k)' - bold(k)$はその対角線の1~つです。ひし形の2~本の対角線は垂直なので、$bold(G)$は、もう1~本の対角線$bold(k) + bold(k)'$に垂直です。$bold(k) + bold(k)'$は$bold(k)$と$bold(k)'$の作る角を2等分する向きなので、$bold(G)$はその向きに垂直です。$bold(G)$は$bold(k)$と$bold(k)'$の作る平面の中にあるので、$bold(G)$に垂直な面は、2等分の向きを含み、その平面に垂直な面（$bold(k)$を$bold(k)'$に映す鏡の面）です。

  後半：$abs(bold(k) + bold(G))^2 = k^2$から$2 bold(k) dot bold(G) + G^2 = 0$で、$bold(k) dot bold(G) < 0$なので、$bold(k)$と$bold(G)$のなす角は$90 degree + theta$、$bold(k) dot bold(G) = -k G sin theta$です。よって$2 k sin theta = G$です。

  間隔$d$の格子面の組の逆格子ベクトルは$G = 2 pi n slash d$（#box[第2節]）で、$k = 2 pi slash lambda$を入れると$2 d sin theta = n lambda$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$sin theta = 0.154 slash (2 times 0.282) = 0.273$なので、$theta = 15.8 degree$、$2 theta = 31.7 degree$です。
  ]
]

#answer("s3.2", [3.2], aim: [単位胞の中の原子の位置から構造因子を計算し、どの反射が消えるか、強さがどう変わるかを判断できること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$S = f (1 + ee^(-ii pi (h + k + l)))$で、$h + k + l$が奇数なら0、偶数なら$2 f$です。$(1 0 0)$は0、$(1 1 0)$は$2 f$、$(1 1 1)$は0、$(2 0 0)$は$2 f$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$S = f (1 + ee^(-ii pi (k + l)) + ee^(-ii pi (h + l)) + ee^(-ii pi (h + k)))$です。$(1 0 0)$では$f (1 + 1 - 1 - 1) = 0$、$(1 1 0)$では$f (1 - 1 - 1 + 1) = 0$、$(1 1 1)$では$f (1 + 1 + 1 + 1) = 4 f$、$(2 0 0)$と$(2 2 0)$では$4 f$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　NaとClの組を面心立方の4~つの格子点に置くので、構造因子は面心立方の因子と、組の因子の積です。
  $ S = (1 + ee^(-ii pi (k + l)) + ee^(-ii pi (h + l)) + ee^(-ii pi (h + k))) (f_"Na" + f_"Cl" ee^(-ii pi h)) $
  $(1 1 1)$では$4 (f_"Na" - f_"Cl")$、$(2 0 0)$では$4 (f_"Na" + f_"Cl")$です。$(1 1 1)$の反射は、2~つの原子の散乱が打ち消し合うので、弱くなります。
  ]
]

#answer("s3.3", [3.3], aim: [ブラッグ条件で、面の間隔から回折の角を、回折の角から面の間隔を求め、反射が起きるための波長と面の間隔の条件を使えること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　面の間隔は$d = a slash sqrt(8) approx 0.1276$~nmなので
  $ sin theta = 0.154 / (2 times 0.1276) = 0.603, quad theta = 37.1 degree, quad 2 theta = 74.2 degree $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　面心立方でいちばん角の小さい反射は$(1 1 1)$です（定理）。$theta = 19.25 degree$なので
  $ d = lambda / (2 sin theta) = 0.154 / (2 times 0.3297) = 0.234 "nm", quad a = sqrt(3) d = 0.405 "nm" $
  です（#box[第1節]の確認問題1.2(2)の値）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$n = 1$でも$sin theta = 500 "nm" slash (2 times 0.2 "nm") = 1250$となり、1を超えます。ブラッグ条件を満たす角がないので、反射は起きません。
  ]
]
