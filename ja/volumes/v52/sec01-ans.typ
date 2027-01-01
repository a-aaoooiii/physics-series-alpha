#import "/template/physics.typ": *

#ans-chapter([第1節　結晶と格子])

#answer("s1.1", [1.1], aim: [基本並進ベクトルから単位胞の体積を求め、立方体の格子のいちばん近い格子点を数え、格子点かどうかを整数の係数で判断して、原子の組を決められること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　体心立方では、$bold(a)_2 times bold(a)_3 = (a^2 slash 4)(0, 2, 2)$なので
  $ bold(a)_1 dot (bold(a)_2 times bold(a)_3) = a / 2 dot a^2 / 4 (0 + 2 + 2) = a^3 / 2 $
  です。面心立方では、$bold(a)_2 times bold(a)_3 = (a^2 slash 4)(-1, 1, 1)$なので
  $ bold(a)_1 dot (bold(a)_2 times bold(a)_3) = a / 2 dot a^2 / 4 (0 + 1 + 1) = a^3 / 4 $
  です。どちらも、立方体の体積$a^3$を、立方体1~つあたりの格子点の数（2と4）で割ったものです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　単純立方では、となりの頂点まで$a$で、6~個です。体心立方では、中心から8~つの頂点まで$sqrt(3) a slash 2$で、8~個です。面心立方では、頂点から、それを共有する面の中心まで$a slash sqrt(2)$で、1~つの頂点は12の面の頂点になっているので、12~個です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$-bold(a)_1 + bold(a)_2 + bold(a)_3 = (a slash 2)(-(0, 1, 1) + (1, 0, 1) + (1, 1, 0)) = (a slash 2)(2, 0, 0) = a (1, 0, 0)$です。$(a slash 2)(1, 0, 0) = n_1 bold(a)_1 + n_2 bold(a)_2 + n_3 bold(a)_3$とおくと、成分ごとに
  $ n_2 + n_3 = 1, quad n_1 + n_3 = 0, quad n_1 + n_2 = 0 $
  で、2~つめと3~つめから$n_3 = n_2$、1~つめから$n_2 = 1 slash 2$となり、整数にならないので、格子点ではありません。

  ClはNaと種類がちがい、格子点にもないので、食塩は、各格子点にNaとClの2~つの原子の組を置いたもの（ステップ2）です。
  ]
]

#answer("s1.2", [1.2], aim: [格子点に置いた球の詰まり具合と、結晶の密度を求め、基本並進ベクトルの取り替えが整数の行列で行われることを確かめられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　球の半径は、いちばん近い格子点までの距離の半分です。立方体1~つの中の球の体積を$a^3$で割ると
  $ "単純立方" : (4 pi slash 3)(a slash 2)^3 / a^3 = pi / 6 approx 0.524, quad "体心立方" : 2 (4 pi slash 3)(sqrt(3) a slash 4)^3 / a^3 = (sqrt(3) pi) / 8 approx 0.680 $
  $ "面心立方" : 4 (4 pi slash 3)(a slash (2 sqrt(2)))^3 / a^3 = pi / (3 sqrt(2)) approx 0.740 $
  です。面心立方がいちばん詰まっています。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　原子1~つの質量は$26.98 times 10^(-3) "kg" slash (6.022 times 10^23) = 4.480 times 10^(-26)$~kgです。立方体1~つに原子が4~つあるので
  $ rho = (4 times 4.480 times 10^(-26) "kg") / (0.405 times 10^(-9) "m")^3 approx 2.70 times 10^3 space "kg/m"^3 $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$bold(a)'_1 = bold(a)_1$、$bold(a)'_2 = bold(a)_1 + bold(a)_2$なので、係数の行列とその逆行列は
  $ M = mat(1, 0; 1, 1), quad M^(-1) = mat(1, 0; -1, 1) $
  で、どちらも成分が整数です（$det M = 1$）。$bold(a)'_1$、$bold(a)'_2$の整数の係数の1#sym.wj;次結合で、もとの格子点がすべて書けるので、同じ格子の基本並進ベクトルです。
  ]
]

#answer("s1.3", [1.3], aim: [格子を重ねる回転を、基本並進ベクトルを基底にした整数の行列で書き、トレースの条件から5~回の回転がないことを示せること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$90 degree$の回転で、$bold(a)_1 = (1, 0)$は$(0, 1) = bold(a)_2$に、$bold(a)_2 = (0, 1)$は$(-1, 0) = -bold(a)_1$に移ります。行き先の係数を列に並べると
  $ mat(0, -1; 1, 0) $
  で、成分は整数です（トレース0は$2 cos 90 degree$です）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$60 degree$の回転で、2~つの基本並進ベクトルは次のように移ります。
  $ bold(a)_1 -> (1 / 2, sqrt(3) / 2) = bold(a)_2, quad bold(a)_2 -> (cos 120 degree, sin 120 degree) = (-1 / 2, sqrt(3) / 2) = bold(a)_2 - bold(a)_1 $
  行列は
  $ mat(0, -1; 1, 1) $
  で、トレースは$0 + 1 = 1 = 2 cos 60 degree$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　5~回の回転なら$theta = 72 degree$で、$2 cos 72 degree approx 0.618$です。基底$bold(a)_1$、$bold(a)_2$で書いた行列のトレースは整数でなければならないので、5~回の回転で重なる平面の格子はありません。
  ]
]
