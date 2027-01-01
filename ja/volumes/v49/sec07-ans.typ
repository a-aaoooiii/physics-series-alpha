#import "/template/physics.typ": *

#ans-chapter([第7節　重力波の放射と検出])

#answer("s7.1", [7.1], aim: [保存の式と部分積分から4~重極公式の要の式を導き、重力では双極子の放射がない理由を説明できること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　1~つめの保存の式を時間で微分すると$partial_0^2 T^(0 0) = -partial_k partial_0 T^(k 0)$です（微分の順番は入れかえられます）。$T$は対称なので$T^(k 0) = T^(0 k)$で、2~つめの保存の式から$partial_0 T^(0 k) = -partial_l T^(l k)$です。入れると
  $ partial_0^2 T^(0 0) = partial_k partial_l T^(l k) = partial_k partial_l T^(k l) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　（1）に$x^i x^j$をかけて積分します。部分積分を1~回すると
  $ integral (partial_k partial_l T^(k l)) x^i x^j dif V = -integral (partial_l T^(k l)) partial_k (x^i x^j) dif V $
  で、もう1~回すると$integral T^(k l) partial_l partial_k (x^i x^j) dif V$です（物質の外では$T = 0$なので、端の項は0）。#h(1.2pt)$partial_l partial_k (x^i x^j) = delta^i_k delta^j_l + delta^j_k delta^i_l$なので、この積分は$integral (T^(i j) + T^(j i)) dif V = 2 integral T^(i j) dif V$です。

  左辺は、時間の微分を積分の外に出すと$(upright(d)^2 slash upright(d) t^2) integral T^(0 0) x^i x^j dif V$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　1~回微分すると、1~つめの保存の式と部分積分から
  $ dif / (dif t) integral T^(0 0) x^i dif V = -integral (partial_k T^(k 0)) x^i dif V = integral T^(i 0) dif V $
  で、全体の運動量です。もう1~回微分すると、2~つめの保存の式から
  $ integral partial_0 T^(i 0) dif V = -integral partial_k T^(k i) dif V = 0 $
  です（発散の積分なので0）。質量の中心は等速で動くだけで、2~階微分が0なので、双極子の項は重力波を出しません。電磁気では、電荷の中心と質量の中心がずれて動けるので、双極子の放射があります。
  ]
]

#answer("s7.2", [7.2], aim: [4~重極公式を連星にあてはめ、重力波の振幅・振動数と放射の電力を数で見積もれること。], back: [#box[第6巻]#sym.wj;#box[第3・7節]の換算質量とケプラーの法則])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$I_(x x) = (mu a^2 slash 2)(1 + cos 2 Omega t)$を2~回微分すると$dot.double(I)_(x x) = -2 mu a^2 Omega^2 cos 2 Omega t$で、同じように$dot.double(I)_(y y) = 2 mu a^2 Omega^2 cos 2 Omega t$、$dot.double(I)_(x y) = -2 mu a^2 Omega^2 sin 2 Omega t$です。4~重極公式から
  $ h_+ = G / r (dot.double(I)_(x x) - dot.double(I)_(y y)) = -(4 G mu a^2 Omega^2) / r cos 2 Omega t, quad h_times = (2 G) / r dot.double(I)_(x y) = -(4 G mu a^2 Omega^2) / r sin 2 Omega t $
  です（$t$は$t - r$と読みます）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$G m_1 slash c^2 = G m_2 slash c^2 = 1.4 times 1.48 approx 2.07$~km、$G M slash c^2 approx 4.14$~kmです。振幅は
  $ h_0 = (4 times (2.07 times 10^3)^2) / (1.0 times 10^5 times 1.2 times 10^24) approx 1.4 times 10^(-22) $
  です。角速度は、SIで
  $ Omega^2 = (G M) / a^3 = (4.14 times 10^3 times (3.0 times 10^8)^2) / (1.0 times 10^5)^3 approx 3.7 times 10^5 space "s"^(-2) $
  から$Omega approx 610$~#box[rad/s]で、重力波の振動数は$2 Omega slash (2 pi) approx 190$~Hzです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　SIの式を、長さで表した質量$G m slash c^2$を使って書きなおすと
  $ P = 32 / 5 c^5 / G ((G m_1 slash c^2)^2 (G m_2 slash c^2)^2 (G M slash c^2)) / a^5 $
  です。数を入れると
  $ P = 32 / 5 times 3.6 times 10^52 times ((2.07 times 10^3)^4 times 4.14 times 10^3) / (1.0 times 10^5)^5 approx 1.8 times 10^45 "W" $
  で、太陽の光の電力の約$5 times 10^18$~倍です。
  ]
]

#answer("s7.3", [7.3], aim: [合体までの時間を求め、干渉計が測る位相の差と、測れる偏りを説明できること。], back: [#box[第6節]ステップ5の腕の向きと距離の変化])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$K = (64 slash 5) G^3 m_1 m_2 M$とおくと$a^3 dif a = -K dif t$です。$a_0$から0まで積分すると
  $ integral_(a_0)^0 a^3 dif a = -a_0^4 / 4 = -K t_"合体" , quad t_"合体" = a_0^4 / (4 K) = 5 / 256 a_0^4 / (G^3 m_1 m_2 M) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　長さで表すと、$G^3 m_1 m_2 M slash c^6 = (2.07 times 10^3)^2 times 4.14 times 10^3 approx 1.78 times 10^10 space "m"^3$です。
  $ c t_"合体" = 5 / 256 times (2.0 times 10^9)^4 / (1.78 times 10^10) approx 1.76 times 10^25 "m" $
  なので、$t_"合体" approx 5.9 times 10^16$~s、つまり約$1.9 times 10^9$~年です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$Delta = 2 L h = 2 times 3.0 times 10^3 times 1.0 times 10^(-21) = 6.0 times 10^(-18)$~mなので
  $ Delta phi = (2 pi Delta) / lambda = (2 pi times 6.0 times 10^(-18)) / (1.064 times 10^(-6)) approx 3.5 times 10^(-11) "rad" $
  です（$h = h_+$）。$h_times$だけなら、#box[第6節]の定理で$x$と$y$の腕（$theta = 0$、$90 degree$）は$sin 2 theta = 0$なので長さが変わらず、位相の差は0です（腕を$45 degree$~回せば測れます）。
  ]
]
