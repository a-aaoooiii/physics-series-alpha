#import "/template/physics.typ": *

#ans-chapter([第11節　光の量子性])

#answer("s11.1", [11.1], aim: [共振器のモードを振動子の座標と運動量で書き直し、光子が0~個の状態にも残る電場のゆらぎと、熱の光の光子の数を見積もれること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　ステップ1の$dot(B) = -omega E slash c$、$dot(E) = omega c B$から
  $ dot(q) &= sqrt((epsilon_0 V) / 2) c / omega dot(B) = -sqrt((epsilon_0 V) / 2) thin E = p \
    dot(p) &= -sqrt((epsilon_0 V) / 2) dot(E) = -sqrt((epsilon_0 V) / 2) thin omega c B = -omega^2 q $
  です。また
  $ 1 / 2 (p^2 + omega^2 q^2) = 1 / 2 (epsilon_0 V) / 2 (E^2 + c^2 B^2) = (epsilon_0 V) / 4 (E^2 + c^2 B^2) = U $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$chevron.l 0|hat(E)_x^2|0 chevron.r = (2 slash (epsilon_0 V)) chevron.l 0|hat(p)^2|0 chevron.r sin^2 k z = (ℏ omega slash (epsilon_0 V)) sin^2 k z$で、$sin^2$の平均$1 slash 2$から$ℏ omega slash (2 epsilon_0 V)$です。589~nmでは$ℏ omega approx 3.37 times 10^(-19)$~Jなので
  $ (ℏ omega) / (2 epsilon_0 V) = (3.37 times 10^(-19)) / (2 times 8.854 times 10^(-12) times 1.0 times 10^(-6)) space "V"^2"/m"^2 med approx 1.9 times 10^(-2) space "V"^2"/m"^2 $
  で、電場の大きさにすると約0.14~#box[V/m]です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　300~Kでは、$h f = 6.626 times 10^(-34) times 1.0 times 10^(10)$~Jと$k_"B" T = 1.381 times 10^(-23) times 300$~Jから$x = h f slash (k_"B" T) approx 1.6 times 10^(-3)$です。$x << 1$なので$ee^x - 1 approx x$で、$chevron.l n chevron.r approx 1 slash x approx 6.3 times 10^2$です。20~mKでは、$x$は300~Kのときの1万5000~倍の約24です。$x >> 1$なので$chevron.l n chevron.r approx ee^(-x) approx 4 times 10^(-11)$です。ほとんど光子のない状態です。マイクロ波の光子を1~つずつ扱う実験は、このように冷やして行います。
  ]
]

#set text(size:11.3pt)
#set par(leading:1.26em)
#answer("s11.2", [11.2], aim: [同じ平均でのポアソン分布と幾何分布の確率をくらべ、熱の光のゆらぎを和の公式から導き、区切りの長さと割合としてのゆらぎの関係を確かめられること。], back: [#box[第2巻第5節]の等比級数])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　コヒーレント状態では$P(0) = ee^(-4) approx 0.018$、$P(4) = ee^(-4) 4^4 slash 4! approx 0.20$です。熱の光では$P(0) = 1 slash 5 = 0.20$、$P(4) = 4^4 slash 5^5 approx 0.082$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$r = ee^(-x)$とおくと$P(n) = (1 - r) r^n$、$chevron.l n chevron.r = r slash (1 - r)$です。等比級数$sum_(n=0)^infinity r^n = 1 slash (1-r)$を$r$で2回微分し、両辺に$r^2 (1-r)$を掛けると、左辺に$n(n-1)$の平均が現れます。
  $ chevron.l n (n - 1) chevron.r = (1 - r) (2 r^2) / (1 - r)^3 = (2 r^2) / (1 - r)^2 = 2 chevron.l n chevron.r^2 $
  なので、$(Delta n)^2 = chevron.l n (n - 1) chevron.r + chevron.l n chevron.r - chevron.l n chevron.r^2 = chevron.l n chevron.r + chevron.l n chevron.r^2$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　平均と、割合としてのゆらぎは
  $ 2.7 times 10^(15) times 1 times 10^(-12) approx 2.7 times 10^3, quad 1 / sqrt(2.7 times 10^3) approx 0.019 $
  で、約2%です。区切りを短くすると、割合としてのゆらぎは大きくなります。
  ]
]

#set text(size:10.5pt)
#set par(leading:1.05em)
#answer("s11.3", [11.3], aim: [光子の数が決まった状態の$g^((2))$から光子の来かたを見分け、一般の状態で$g^((2))$とゆらぎの関係を導き、弱めたレーザーの光が1~つずつの光源の代わりにどこまでなるかを見積もれること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$hat(N) |N chevron.r = N |N chevron.r$なので
  $ g^((2)) = (chevron.l hat(N) (hat(N) - 1) chevron.r) / (chevron.l hat(N) chevron.r^2) = (N (N - 1)) / N^2 = 1 - 1 / N $
  です。$N >= 1$で$g^((2)) < 1$なので、光子が間をあけて来る光で、古典的な波では説明できません（$N$が大きいほど1に近づきます）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$(Delta n)^2 = chevron.l n^2 chevron.r - chevron.l n chevron.r^2 = chevron.l n (n - 1) chevron.r + chevron.l n chevron.r - chevron.l n chevron.r^2$で、$chevron.l n (n - 1) chevron.r = g^((2)) chevron.l n chevron.r^2$を入れると$chevron.l n chevron.r + (g^((2)) - 1) chevron.l n chevron.r^2$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　ポアソン分布で
  $ P(0) = ee^(-0.10) approx 0.905, quad P(1) = 0.10 ee^(-0.10) approx 0.090 $
  なので、$P(n >= 2) = 1 - P(0) - P(1) approx 0.0047$です。1~個以上のパルス（$1 - P(0) approx 0.095$）のうち、2~個以上は
  $ 0.0047 / 0.095 approx 0.049 $
  で、約5%です（$chevron.l n chevron.r slash 2$にほぼ等しい）。光を弱めるほどこの割合は小さくなりますが、光子のないパルスがふえます。
  ]
]
