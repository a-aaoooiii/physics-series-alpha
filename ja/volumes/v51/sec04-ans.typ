#import "/template/physics.typ": *

#ans-chapter([第4節　フォック空間])

#answer("s4.1", [4.1], aim: [場の運動量が生成消滅演算子で$sum bold(k) hat(a)^dagger hat(a)$と書けることを示し、1~つの粒子の状態を場で見ると平面波になることを確かめられること。], back: [#box[第3節]ステップ2・4の場の展開と波数の付け替え])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$nabla hat(phi) = sum_(bold(l)) (ii bold(l)) slash sqrt(2 omega_(bold(l)) V) dot (hat(a)_(bold(l)) ee^(ii bold(l) dot bold(x)) - hat(a)_(bold(l))^dagger ee^(-ii bold(l) dot bold(x)))$と$hat(pi)$の展開の積を積分すると、直交性で$bold(l) = bold(k)$と$bold(l) = -bold(k)$の組だけが残り
  $ -integral hat(pi) nabla hat(phi) dif^3 x = sum_(bold(k)) bold(k) / 2 (hat(a)_(bold(k)) hat(a)_(-bold(k)) + hat(a)_(bold(k)) hat(a)_(bold(k))^dagger + hat(a)_(bold(k))^dagger hat(a)_(bold(k)) + hat(a)_(bold(k))^dagger hat(a)_(-bold(k))^dagger) $
  です（$omega_(-bold(k)) = omega_(bold(k))$なので、#h(1.2pt)$sqrt(omega_(bold(k)) slash omega_(bold(l)))$は1）。1~つめの項で$bold(k)$を$-bold(k)$と付けかえると、$hat(a)_(bold(k))$と$hat(a)_(-bold(k))$は交換するので
  $ sum_(bold(k)) bold(k) hat(a)_(bold(k)) hat(a)_(-bold(k)) = sum_(bold(k)) (-bold(k)) hat(a)_(-bold(k)) hat(a)_(bold(k)) = -sum_(bold(k)) bold(k) hat(a)_(bold(k)) hat(a)_(-bold(k)) $
  で、0です。4~つめの項も同じです。残りは$hat(a)_(bold(k)) hat(a)_(bold(k))^dagger = hat(a)_(bold(k))^dagger hat(a)_(bold(k)) + 1$から$sum bold(k) (hat(a)_(bold(k))^dagger hat(a)_(bold(k)) + 1 slash 2)$で、#h(1.2pt)$sum_(bold(k)) bold(k) slash 2$も$bold(k)$と$-bold(k)$が打ち消して0なので、$hat(bold(P)) = sum_(bold(k)) bold(k) hat(a)_(bold(k))^dagger hat(a)_(bold(k))$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$[hat(a)_(bold(q))^dagger hat(a)_(bold(q)), hat(a)_(bold(k))^dagger] = delta_(bold(q) bold(k)) hat(a)_(bold(k))^dagger$から$[hat(bold(P)), hat(a)_(bold(k))^dagger] = bold(k) hat(a)_(bold(k))^dagger$です。$hat(bold(P)) |0 chevron.r = 0$なので
  $ hat(bold(P)) hat(a)_(bold(k))^dagger hat(a)_(bold(l))^dagger |0 chevron.r = (bold(k) hat(a)_(bold(k))^dagger + hat(a)_(bold(k))^dagger hat(bold(P))) hat(a)_(bold(l))^dagger |0 chevron.r = bold(k) hat(a)_(bold(k))^dagger hat(a)_(bold(l))^dagger |0 chevron.r + hat(a)_(bold(k))^dagger bold(l) hat(a)_(bold(l))^dagger |0 chevron.r = (bold(k) + bold(l)) hat(a)_(bold(k))^dagger hat(a)_(bold(l))^dagger |0 chevron.r $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$chevron.l 0|hat(a)_(bold(l))^dagger = 0$と$chevron.l 0|hat(a)_(bold(l)) hat(a)_(bold(k))^dagger|0 chevron.r = delta_(bold(l) bold(k))$から
  $ chevron.l 0|hat(phi)(bold(x), t)|bold(k) chevron.r = sum_(bold(l)) ee^(ii (bold(l) dot bold(x) - omega_(bold(l)) t)) / sqrt(2 omega_(bold(l)) V) chevron.l 0|hat(a)_(bold(l)) hat(a)_(bold(k))^dagger|0 chevron.r = ee^(ii (bold(k) dot bold(x) - omega_(bold(k)) t)) / sqrt(2 omega_(bold(k)) V) $
  です。#h(1.2pt)$partial^2 slash partial t^2$は$-omega_(bold(k))^2$、#h(1.2pt)$nabla^2$は$-bold(k)^2$をかけるので、クライン-ゴルドン方程式の左辺は$(omega_(bold(k))^2 - bold(k)^2 - m^2) times (dots) = 0$です。
  ]
]

#answer("s4.2", [4.2], aim: [同じ基準振動に粒子が2~つある状態の規格化と、占有数の状態の固有値を求め、真空のゆらぎが0でないことを確かめられること。], back: [#box[第3節]ステップ2・3の場の展開と交換関係])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$hat(a) (hat(a)^dagger)^2 = (hat(a)^dagger hat(a) + 1) hat(a)^dagger = hat(a)^dagger (hat(a)^dagger hat(a) + 1) + hat(a)^dagger$なので、$hat(a) (hat(a)^dagger)^2 |0 chevron.r = 2 hat(a)^dagger |0 chevron.r$です（添字$bold(k)$は省きました）。したがって
  $ chevron.l 0|hat(a)^2 (hat(a)^dagger)^2|0 chevron.r = 2 chevron.l 0|hat(a) hat(a)^dagger|0 chevron.r = 2 $
  です。規格化した状態は$(hat(a)^dagger)^2 |0 chevron.r slash sqrt(2)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　粒子の数$2 + 1 = 3$、エネルギー$2 omega_(bold(k)_1) + omega_(bold(k)_2)$、運動量$2 bold(k)_1 + bold(k)_2$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$hat(a)_(bold(k)) |0 chevron.r = 0$から、$hat(phi)$を真空にかけると生成演算子の項だけが残ります。$hat(phi)$はエルミートなので、そのブラも書けて
  $ hat(phi)(bold(x)) |0 chevron.r = sum_(bold(k)) ee^(-ii bold(k) dot bold(x)) / sqrt(2 omega_(bold(k)) V) hat(a)_(bold(k))^dagger |0 chevron.r, quad chevron.l 0|hat(phi)(bold(x)) = sum_(bold(l)) ee^(ii bold(l) dot bold(x)) / sqrt(2 omega_(bold(l)) V) chevron.l 0|hat(a)_(bold(l)) $
  です。内積をとると、$chevron.l 0|hat(a)_(bold(l)) hat(a)_(bold(k))^dagger|0 chevron.r = delta_(bold(l) bold(k))$から
  $ chevron.l 0|hat(phi)(bold(x))^2|0 chevron.r = sum_(bold(k)) 1 / (2 omega_(bold(k)) V) $
  です。
  ]
]

#answer("s4.3", [4.3], aim: [2~つの実数の場の演算子から、粒子と反粒子の演算子を作り、交換関係とエネルギーを確かめ、対の状態のエネルギーと電荷を求められること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$hat(a)_(bold(k))^dagger = (hat(a)_(1 bold(k))^dagger - ii hat(a)_(2 bold(k))^dagger) slash sqrt(2)$、$hat(b)_(bold(k))^dagger = (hat(a)_(1 bold(k))^dagger + ii hat(a)_(2 bold(k))^dagger) slash sqrt(2)$です。$hat(a)_1$と$hat(a)_2$の交換子は0なので（添字$bold(k)$は省きます）
  $ [hat(a), hat(a)^dagger] = 1 / 2 ([hat(a)_1, hat(a)_1^dagger] + [hat(a)_2, hat(a)_2^dagger]) = 1, quad [hat(a), hat(b)^dagger] = 1 / 2 ([hat(a)_1, hat(a)_1^dagger] - [hat(a)_2, hat(a)_2^dagger]) = 0 $
  です。$[hat(a), hat(b)]$は消滅演算子どうしの交換子だけでできているので、0です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　展開すると
  $ hat(a)^dagger hat(a) + hat(b)^dagger hat(b) = 1 / 2 (hat(a)_1^dagger - ii hat(a)_2^dagger)(hat(a)_1 + ii hat(a)_2) + 1 / 2 (hat(a)_1^dagger + ii hat(a)_2^dagger)(hat(a)_1 - ii hat(a)_2) = hat(a)_1^dagger hat(a)_1 + hat(a)_2^dagger hat(a)_2 $
  です。$ii hat(a)_1^dagger hat(a)_2$と$-ii hat(a)_2^dagger hat(a)_1$の項は、2~つのかっこで符号が逆になり、打ち消し合います。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$E = 2 sqrt((300 "MeV")^2 + (139.57 "MeV")^2) = 2 times 330.9 "MeV" approx 661.8$~MeVです。$pi^+$が2~つの状態の電荷は、$hat(Q)$の$hat(a)^dagger hat(a)$の項から$1 + 1 = +2$です。
  ]
]
