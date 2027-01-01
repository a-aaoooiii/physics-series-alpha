#import "/template/physics.typ": *

#ans-chapter([第3節　スピン波])

#answer("s3.1", [3.1], aim: [そろった状態が基底状態であることを1~つの組の値から示し、マグノンのエネルギーを具体的な格子で計算して、2#sym.wj;次の近似が使える範囲と、交換の大きさの見積もりの確からしさを確かめられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　1~つの組の合計の大きさは1か0（合成の規則）なので、$hat(bold(S))_i dot hat(bold(S))_j$は$ℏ^2 slash 4$か$-3 ℏ^2 slash 4$です。4~つの組のどれも$ℏ^2 slash 4$をこえないので、エネルギーは$-(2 J slash ℏ^2) times 4 times ℏ^2 slash 4 = -2 J$より低くなれません。#h(1.2pt)$|0 chevron.r$ではどの組も$ℏ^2 slash 4$なので、$E_0 = -2 J$がいちばん低い値です。マグノン1~つの状態は、$k = 2 pi m slash (4 a)$（$m = 0, 1, 2, 3$）なので$k a = 0$、$pi slash 2$、$pi$、$3 pi slash 2$で、$4 J S = 2 J$から
  $ epsilon_k = 2 J (1 - cos k a) = 0, quad 2 J, quad 4 J, quad 2 J $
  です。和は$8 J$です。一方、ステップ2の式で$|j chevron.r$の係数は$E_0 + 4 J S$で、$chevron.l j | j plus.minus 1 chevron.r = 0$なので、$chevron.l j|hat(H)|j chevron.r - E_0 = 4 J S = 2 J$です。4~つの和は$8 J$で、等しくなります。

  4~つの$|k chevron.r$は、4~つの$|j chevron.r$と同じ空間の、別の正規直交基底です。対角成分の和（トレース）は、基底をかえても変わりません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$bold(delta) = (a slash 2)(s_1, s_2, s_3)$（$s_i = plus.minus 1$）とすると
  $ (bold(k) dot bold(delta))^2 = a^2 / 4 (k_x^2 + k_y^2 + k_z^2 + 2 s_1 s_2 k_x k_y + 2 s_2 s_3 k_y k_z + 2 s_1 s_3 k_x k_z) $
  です。8~つの組み合わせで和をとると、$s_1 s_2$などは$+1$と$-1$が4~つずつで打ち消し、#h(1.2pt)$sum_(bold(delta)) (bold(k) dot bold(delta))^2 = 8 times (a^2 slash 4) k^2 = 2 a^2 k^2$です。

  よって$epsilon_(bold(k)) approx J S times 2 a^2 k^2 = 2 J S a^2 k^2$です。鉄では
  $ D = 2 J S a^2 = 2 times 8.4 "meV" med times 1 times (0.287 "nm")^2 approx 1.4 space "meV·nm"^2 $
  で、測った値の約半分です。平均場近似は、スピン波のようなずれを入れていないので、キュリー温度を高めに出します。

  測ったキュリー温度から逆算した$J$は、そのぶん小さめです。鉄の3dの電子が結晶の中を動き回ることも、この模型には入っていません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$epsilon_k = 4 J S [(k a)^2 slash 2 - (k a)^4 slash 24] = 2 J S a^2 k^2 [1 - (k a)^2 slash 12]$です。$(k a)^2 slash 12 = 0.01$から$(k a)^2 = 0.12$、$k a approx 0.35$です。波長は$2 pi slash k = 2 pi a slash 0.35 approx 18 a$で、格子の間隔の約18~倍より長い波なら、ずれは1%以下です。
  ]
]

#set text(size:9.9pt)
#set par(leading:0.83em)
#answer("s3.2", [3.2], aim: [マグノンが磁化を$g mu_"B"$減らす準粒子であることを説明し、その数をボース分布で数えて、磁化とエネルギーの温度による変化を求め、格子振動と比べられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　マグノンは、スピンが結びついた系の集団のずれを量子化して現れ、エネルギー$epsilon_(bold(k))$と、運動量のようにふるまう$ℏ bold(k)$をもって粒子のようにふるまうので、準粒子です。マグノン1~つでスピンの合計の$z$#sym.wj;成分が$ℏ$減り、$hat(bold(mu)) = -g mu_"B" hat(bold(S)) slash ℏ$なので、結晶全体の磁気モーメントの大きさは$g mu_"B"$減ります。$(M(0) - M(T)) slash M(0)$は$T^(3 slash 2)$に比例するので、$0.017 times (T slash 300 "K")^(3 slash 2) = 0.01$から
  $ T = 300 "K" med times (0.01 / 0.017)^(2 slash 3) approx 210 "K" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　ステップ7と同じ置きかえで、$epsilon_(bold(k)) = D k^2 = k_"B" T x$も入れると
  $ u = 1 / (2 pi^2) integral_0^infinity (D k^2 dot k^2 dif k) / (ee^(D k^2 slash (k_"B" T)) - 1) = 1 / (4 pi^2) ((k_"B" T) / D)^(3 slash 2) k_"B" T integral_0^infinity x^(3 slash 2) / (ee^x - 1) dif x $
  です。積分は$(3 sqrt(pi) slash 4) zeta(5 slash 2)$で、$(1 slash (4 pi^2))(3 sqrt(pi) slash 4) = (3 slash 2) times sqrt(pi) slash (8 pi^2) = (3 slash 2)(4 pi)^(-3 slash 2)$なので
  $ u = 3 / 2 zeta(5 / 2) k_"B" T ((k_"B" T) / (4 pi D))^(3 slash 2) $
  です。$u$は$T^(5 slash 2)$に比例するので、熱容量は$c = upright(d) u slash upright(d) T = (5 slash 2) u slash T$で
  $ c = 15 / 4 zeta(5 / 2) k_"B" ((k_"B" T) / (4 pi D))^(3 slash 2) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　1~Kでは$k_"B" T slash (4 pi D) = 1.381 times 10^(-23) slash (4 pi times 4.5 times 10^(-40)) space "m"^(-2) med = 2.44 times 10^15 space "m"^(-2)$で、その$3 slash 2$~乗は$1.21 times 10^23 space "m"^(-3)$です。
  $ c_"mag" = 15 / 4 times 1.341 times 1.381 times 10^(-23) times 1.21 times 10^23 "J/(m³·K)" med approx 8.4 "J/(m³·K)" $
  $ c_"格子" = (12 pi^4) / 5 times 8.5 times 10^28 times 1.381 times 10^(-23) times (1 / 470)^3 "J/(m³·K)" med approx 2.6 "J/(m³·K)" $
  で、マグノンが約3~倍大きいです。比は$T^(3 slash 2) slash T^3 = T^(-3 slash 2)$に比例するので、温度を下げるほどマグノンの方が大きくなります。

  ただし、金属の鉄では、伝導電子の熱容量（温度に比例）がこれらよりずっと大きいので、マグノンの熱容量は、絶縁体の強磁性体で調べます。
  ]
]

#answer("s3.3", [3.3], aim: [マグノンの数の積分の、波数の小さいところのふるまいが次元で変わることを示し、異方性によるすき間がそれを止めることを計算できること。], back: [#box[第5巻第6節]の極座標での面積積分])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　2~次元では$dif^2 k = 2 pi k dif k$なので、数は$(1 slash (2 pi)) integral_0^infinity k dif k slash (ee^(D k^2 slash (k_"B" T)) - 1)$です。$k -> 0$では$ee^(D k^2 slash (k_"B" T)) - 1 approx D k^2 slash (k_"B" T)$なので、積分される関数は
  $ 1 / (2 pi) k dot (k_"B" T) / (D k^2) = (k_"B" T) / (2 pi D) 1 / k $
  に近づき、#h(1.2pt)$integral dif k slash k$は$k -> 0$で発散します（対数で大きくなります）。マグノンがいくらでも出てくるので、「マグノンが少ない」という前提がくずれ、どんなに低い温度でもそろいが保てません。

  3~次元では$k^2 dif k slash k^2$となって、発散しません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$x = D k^2 slash (k_"B" T)$、$b = Delta slash (k_"B" T)$とおくと$k dif k = (k_"B" T slash (2 D)) dif x$で
  $ 1 / (2 pi) integral_0^infinity (k dif k) / (ee^(b + D k^2 slash (k_"B" T)) - 1) = (k_"B" T) / (4 pi D) integral_0^infinity (dif x) / (ee^(x + b) - 1) $
  です。$1 slash (ee^(x + b) - 1) = sum_(j = 1)^infinity ee^(-j (x + b))$なので、項ごとに積分して
  $ integral_0^infinity (dif x) / (ee^(x + b) - 1) = sum_(j = 1)^infinity ee^(-j b) / j = -ln(1 - ee^(-b)) $
  です（最後は$-ln(1 - y) = sum_j y^j slash j$に$y = ee^(-b)$を入れました）。よって、面積あたりの数は
  $ -(k_"B" T) / (4 pi D) ln(1 - ee^(-Delta slash (k_"B" T))) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$b = 10^(-2)$では$1 - ee^(-b) = 0.00995$で、#h(1.2pt)$-ln 0.00995 approx 4.61$~倍です。$b = 10^(-4)$では$1 - ee^(-b) approx 10^(-4)$で、#h(1.2pt)$-ln 10^(-4) approx 9.21$~倍です。$Delta -> 0$では$-ln b$のように限りなく大きくなりますが、その増え方は対数でゆっくりです。$Delta > 0$なら有限なので、小さな異方性があれば、2~次元でもそろいが保てます。
  ]
]
