#import "/template/physics.typ": *

#ans-chapter([第3節　スカラー場の量子化])

#answer("s3.1", [3.1], aim: [1~つの振動子で、生成消滅演算子の交換関係、エネルギーを上げるはたらき、時間発展と負の振動数の意味を確かめられること。], back: [#box[第40巻]#sym.wj;#box[第8・9節]のハイゼンベルク描像と生成消滅演算子])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$hat(a)^dagger = (omega hat(q) - ii hat(p)) slash sqrt(2 omega)$なので
  $ [hat(a), hat(a)^dagger] = 1 / (2 omega) [omega hat(q) + ii hat(p), omega hat(q) - ii hat(p)] = 1 / (2 omega) (-ii omega [hat(q), hat(p)] + ii omega [hat(p), hat(q)]) = 1 / (2 omega) (omega + omega) = 1 $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$[hat(a)^dagger hat(a), hat(a)^dagger] = hat(a)^dagger [hat(a), hat(a)^dagger] = hat(a)^dagger$なので、$[hat(H), hat(a)^dagger] = omega hat(a)^dagger$です。固有状態$hat(H) |E chevron.r = E |E chevron.r$に$hat(a)^dagger$をかけると、$hat(H) hat(a)^dagger |E chevron.r = hat(a)^dagger hat(H) |E chevron.r + omega hat(a)^dagger |E chevron.r = (E + omega) hat(a)^dagger |E chevron.r$で、エネルギーは$E + omega$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$[hat(H), hat(a)] = -omega hat(a)$なので、$dif hat(a) slash upright(d) t = ii [hat(H), hat(a)] = -ii omega hat(a)$で、解は$hat(a)(t) = hat(a)(0) ee^(-ii omega t)$です。共役の$hat(a)^dagger (t) = hat(a)^dagger (0) ee^(ii omega t)$は負の振動数で変わり、(2)からエネルギーを$omega$上げます。
  ]
]

#answer("s3.2", [3.2], aim: [生成消滅演算子の交換関係から場の交換関係を導き、逆に場から消滅演算子を取り出せること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　2~つめの和の番号を$bold(l)$と書くと
  $ [hat(phi)(bold(x)), hat(pi)(bold(y))] = sum_(bold(k), bold(l)) (-ii) / (2 V) sqrt(omega_(bold(l)) / omega_(bold(k))) (-[hat(a)_(bold(k)), hat(a)_(bold(l))^dagger] ee^(ii bold(k) dot bold(x) - ii bold(l) dot bold(y)) + [hat(a)_(bold(k))^dagger, hat(a)_(bold(l))] ee^(-ii bold(k) dot bold(x) + ii bold(l) dot bold(y))) $
  で、交換子は$delta_(bold(k) bold(l))$と$-delta_(bold(k) bold(l))$なので、$bold(l) = bold(k)$の項だけが残り
  $ [hat(phi)(bold(x)), hat(pi)(bold(y))] = ii / (2 V) sum_(bold(k)) (ee^(ii bold(k) dot (bold(x) - bold(y))) + ee^(-ii bold(k) dot (bold(x) - bold(y)))) = ii / V sum_(bold(k)) ee^(ii bold(k) dot (bold(x) - bold(y))) = ii delta^3 (bold(x) - bold(y)) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　同じように、0でないのは$hat(a)_(bold(k))$と$hat(a)_(bold(k))^dagger$の組で
  $ [hat(phi)(bold(x)), hat(phi)(bold(y))] = sum_(bold(k)) 1 / (2 omega_(bold(k)) V) (ee^(ii bold(k) dot (bold(x) - bold(y))) - ee^(-ii bold(k) dot (bold(x) - bold(y)))) $
  です。2~つめの項は、$bold(k)$を$-bold(k)$と付けかえると1~つめと同じになるので、和は0です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　直交性から
  $ 1 / sqrt(V) integral ee^(-ii bold(k) dot bold(x)) hat(phi) dif^3 x = (hat(a)_(bold(k)) + hat(a)_(-bold(k))^dagger) / sqrt(2 omega_(bold(k))), quad 1 / sqrt(V) integral ee^(-ii bold(k) dot bold(x)) hat(pi) dif^3 x = -ii sqrt(omega_(bold(k)) / 2) (hat(a)_(bold(k)) - hat(a)_(-bold(k))^dagger) $
  です。それぞれに$sqrt(omega_(bold(k)) slash 2)$と$ii slash sqrt(2 omega_(bold(k)))$をかけて足すと
  $ 1 / 2 (hat(a)_(bold(k)) + hat(a)_(-bold(k))^dagger) + 1 / 2 (hat(a)_(bold(k)) - hat(a)_(-bold(k))^dagger) = hat(a)_(bold(k)) $
  です。
  ]
]

#answer("s3.3", [3.3], aim: [場で書いたハミルトニアンが生成消滅演算子の形になることを確かめ、零点エネルギーの大きさを見積もれること。], back: [#box[第2節]ステップ3の直交性と#study-ref("read-2")[解説例「箱の中の基準振動の数」]])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$hat(pi)^2$の積分は、直交性で$bold(k)' = -bold(k)$と$bold(k)' = bold(k)$の組だけが残り
  $ integral hat(pi)^2 dif^3 x = sum_(bold(k)) (-omega_(bold(k)) / 2) (hat(a)_(bold(k)) hat(a)_(-bold(k)) + hat(a)_(bold(k))^dagger hat(a)_(-bold(k))^dagger - hat(a)_(bold(k)) hat(a)_(bold(k))^dagger - hat(a)_(bold(k))^dagger hat(a)_(bold(k))) $
  です。#h(1.2pt)$nabla$は$ee^(ii bold(k) dot bold(x))$に$ii bold(k)$、$ee^(-ii bold(k) dot bold(x))$に$-ii bold(k)$をかけるので、$(nabla hat(phi))^2$の積分では、$bold(k)' = -bold(k)$の組でも$bold(k)' = bold(k)$の組でも、係数の積は$k^2$です。

  $(nabla hat(phi))^2$と$m^2 hat(phi)^2$の積分は、合わせて
  $ sum_(bold(k)) (k^2 + m^2) / (2 omega_(bold(k))) (hat(a)_(bold(k)) hat(a)_(-bold(k)) + hat(a)_(bold(k))^dagger hat(a)_(-bold(k))^dagger + hat(a)_(bold(k)) hat(a)_(bold(k))^dagger + hat(a)_(bold(k))^dagger hat(a)_(bold(k))) $
  です。$k^2 + m^2 = omega_(bold(k))^2$なので、この係数は$omega_(bold(k)) slash 2$です。それぞれに$1 slash 2$をかけて足すと、$hat(a) hat(a)$の項と$hat(a)^dagger hat(a)^dagger$の項は打ち消し合い、次の形が残ります。
  $ hat(H) = sum_(bold(k)) omega_(bold(k)) / 2 (hat(a)_(bold(k))^dagger hat(a)_(bold(k)) + hat(a)_(bold(k)) hat(a)_(bold(k))^dagger) $
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$ℏ c k_"max"$を1~eVから1~MeVに$10^6$~倍すると、$10^24$~倍になるので
  $ E_0 / V approx 8.2 times 10^17 times 10^24 space "eV/m"^3 = 8.2 times 10^41 space "eV/m"^3 $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$8.2 times 10^17 space "eV/m"^3 times 1.0 times 10^(-6) space "m"^3 approx 8.2 times 10^11$~eVです。基準振動の数から見積もると、$2.2 times 10^12 times (3 slash 4) times 1.0 "eV" slash 2 approx 8.3 times 10^11$~eVで、有効数字の範囲で一致します。どちらも同じ積分$integral k^3 dif k$から出てくるので、丸めずに計算すれば、ぴったり同じ値になります。
  ]
]
