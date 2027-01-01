#import "/template/physics.typ": *

#ans-chapter([第5節　光子])

#answer("s5.1", [5.1], aim: [クーロンゲージの条件が横波を意味することを確かめ、電場と磁場のエネルギーが等しいことと、1~つの基準振動のエネルギーが$omega abs(alpha)^2$であることを示し、光子のエネルギーと運動量の大きさを求められること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$nabla dot (bold(epsilon) A_0 ee^(ii bold(k) dot bold(x))) = sum_j epsilon_j A_0 partial_j ee^(ii bold(k) dot bold(x)) = sum_j epsilon_j A_0 ii k_j ee^(ii bold(k) dot bold(x)) = ii (bold(k) dot bold(epsilon)) A_0 ee^(ii bold(k) dot bold(x))$です。これがすべての$bold(x)$で0になるには、$bold(k) dot bold(epsilon) = 0$でなければなりません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$theta = bold(k) dot bold(x) - omega t$とおくと
  $ bold(E) = -(partial bold(A)) / (partial t) = -bold(epsilon) A_0 omega sin theta, quad bold(B) = nabla times bold(A) = -(bold(k) times bold(epsilon)) A_0 sin theta $
  です。#h(1.2pt)$abs(bold(k) times bold(epsilon)) = k = omega$（$bold(epsilon) perp bold(k)$、#h(1.2pt)$abs(bold(epsilon)) = 1$）なので、$bold(E)^2 = bold(B)^2 = A_0^2 omega^2 sin^2 theta$で、電場と磁場のエネルギーは等しくなります。$sin^2 theta$の時間平均は$1 slash 2$なので
  $ chevron.l 1 / 2 (bold(E)^2 + bold(B)^2) chevron.r = 1 / 2 (A_0^2 omega^2 / 2 + A_0^2 omega^2 / 2) = (A_0^2 omega^2) / 2 $
  です。ステップ1の式で、複素振幅を実数の$alpha$にし、ほかの基準振動を0にすると、$A_0 = 2 alpha slash sqrt(2 omega V)$、つまり$alpha = A_0 sqrt(omega V slash 2)$です。

  周期的な境界条件から$integral sin^2 theta dif^3 x = V slash 2$なので、箱の中のエネルギーは$A_0^2 omega^2 V slash 2 = omega abs(alpha)^2$で、振動子のエネルギーと同じです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$ℏ omega = 2 pi ℏ c slash lambda = 2 pi times 197.3 "eV·nm" slash 500 "nm" approx 2.48$~eVです。$omega = c k$なので、運動量の大きさも$ℏ k c approx 2.48$~eVです（$p approx 2.48 "eV" slash c$）。
  ]
]

#answer("s5.2", [5.2], aim: [光子を1~つ加える行列要素を求め、光子の数が決まった状態では電場の期待値が0であることと、真空の電場のゆらぎが0でないことを示せること。], back: [#box[第40巻]#sym.wj;#box[第9節]の生成演算子と数の固有状態])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　規格化した状態に生成演算子を作用させると、分子だけが変わります。
  $ hat(a)^dagger |n chevron.r=frac((hat(a)^dagger)^(n+1),sqrt(n!))|0 chevron.r $
  $|n+1 chevron.r$の分母は$sqrt((n+1)!)$です。分母をそろえると
  $ hat(a)^dagger |n chevron.r=sqrt(n+1)|n+1 chevron.r $
  です。左から$chevron.l n+1|$を掛ければ、行列要素は$sqrt(n+1)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$hat(bold(E))$の各項は、$hat(a)$か$hat(a)^dagger$を1~つだけ含みます。$hat(a) |n chevron.r$は$|n - 1 chevron.r$、$hat(a)^dagger |n chevron.r$は$|n + 1 chevron.r$に比例し、どちらも$|n chevron.r$と直交するので、$chevron.l n|hat(bold(E))|n chevron.r = bold(0)$です。ほかの基準振動の演算子も、真空$|0 chevron.r$を真空と直交する状態に移すので、同じく0です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$hat(bold(E)) |0 chevron.r = -ii sum_(bold(k), lambda) sqrt(omega_(bold(k)) slash (2 V)) bold(epsilon)_(bold(k) lambda) ee^(-ii bold(k) dot bold(x)) hat(a)_(bold(k) lambda)^dagger |0 chevron.r$で、$hat(bold(E))$はエルミートなので、$chevron.l 0|hat(bold(E))^2|0 chevron.r$はこの状態の大きさの2#sym.wj;乗です。ちがう$(bold(k), lambda)$の1~光子の状態は直交し、#h(1.2pt)$abs(bold(epsilon)_(bold(k) lambda))^2 = 1$なので
  $ chevron.l 0|hat(bold(E))(bold(x))^2|0 chevron.r = sum_(bold(k), lambda) omega_(bold(k)) / (2 V) $
  です。
  ]
]

#answer("s5.3", [5.3], aim: [黄金律から自然放出の速さを導き、単位の戻し方を確かめ、水素の3pの自然放出の速さと寿命を求められること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$integral_0^(2 pi) dif phi integral_0^pi sin^2 theta sin theta dif theta = 2 pi integral_(-1)^1 (1 - u^2) dif u = 2 pi times 4 / 3 = (8 pi) / 3$です（$u = cos theta$）。黄金律$Gamma = 2 pi abs(V_(f i))^2 rho$に、ステップ5の$abs(V_(f i))^2$と$rho$を入れ、2~つの偏りについて足して（#h(1.2pt)$sum_lambda abs(bold(epsilon)_(bold(k) lambda) dot bold(d)_(f i))^2 = abs(bold(d)_(f i))^2 sin^2 theta$）、向きについて積分すると
  $ A = integral 2 pi dot omega / (2 V) abs(bold(d)_(f i))^2 sin^2 theta dot (V omega^2) / (2 pi)^3 dif Omega = (omega^3 abs(bold(d)_(f i))^2) / (8 pi^2) dot (8 pi) / 3 = (omega^3 abs(bold(d)_(f i))^2) / (3 pi) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　自然単位系の$e^2 = 4 pi alpha$はSIの$e^2 slash (epsilon_0 ℏ c) = 4 pi alpha$にあたるので、#h(1.2pt)$abs(bold(d))^2$を$abs(bold(d))^2 slash (epsilon_0 ℏ c)$（単位は長さの2#sym.wj;乗）にし、全体が$"s"^(-1)$になるように$c^2$で割ると、$A = omega^3 abs(bold(d))^2 slash (3 pi epsilon_0 ℏ c^3)$です。#h(1.2pt)$abs(bold(d))^2$は$"C"^2 space "m"^2$、$epsilon_0$は$"C"^2 slash ("J m")$、$ℏ$は#box[J·s]なので
  $ ("s"^(-3) dot "C"^2 space "m"^2) / ("C"^2 space "J"^(-1) space "m"^(-1) dot "J s" dot "m"^3 space "s"^(-3)) = "s"^(-3) / "s"^(-2) = "s"^(-1) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　#study-ref("read-5")[解説例「水素の2pの寿命」]と同じ式で
  $ A = 4 / 3 times 1 / 137.0 times (12.1 "eV")^3 times (0.298 times 2.68 times 10^(-4) space "eV"^(-1))^2 approx 1.10 times 10^(-7) "eV" $
  です。$ℏ = 6.58 times 10^(-16)$~#box[eV·s]で割って、$A approx 1.67 times 10^8 space "s"^(-1)$です。3pから下へ移る速さの合計と、寿命は
  $ 1.67 times 10^8 + 0.22 times 10^8 approx 1.89 times 10^8 space "s"^(-1), quad tau approx 1 / (1.89 times 10^8 space "s"^(-1)) approx 5.3 "ns" $
  です。
  ]
]
