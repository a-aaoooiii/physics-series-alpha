#import "/template/physics.typ": *

#ans-chapter([第2節　重力と時間])

#answer("s2.1", [2.1], aim: [加速する系の中で、光を上下に送ったときの振動数のずれを、ドップラー効果で求められること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　ステップ1の式から
  $ (Delta f) / f = -(a h) / c^2 = -(9.8 times 10) / (3.0 times 10^8)^2 approx -1.1 times 10^(-15) $
  で、振動数は下がります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　天井から光を出した瞬間に、ロケットが止まって見える慣性系を選びます。光が床に届くまでの時間はほぼ$h slash c$で、そのあいだに床は上向き、つまり光に向かって速さ$a h slash c$まで速くなります。受ける床が光源に近づくので、振動数は$f_0 (1 + a h slash c^2)$に上がります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　鏡は受けた振動数のまま反射するので、床に戻ると
  $ f_0 (1 - (a h) / c^2)(1 + (a h) / c^2) = f_0 (1 - ((a h) / c^2)^2) $
  で、もとの$f_0$に戻ります。2~次の項は1~次までの式どうしをかけて出た見かけのもので、同じ床の時計で出して受けるので、本当のずれは残りません。
  ]
]

#answer("s2.2", [2.2], aim: [重力赤方偏移$g h slash c^2$を、振動数、たまる時間のずれ、見分けられる高さの差として計算できること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　高さの差による振動数のずれを、まず割合で求めます。
  $ frac(g h,c^2)=frac(9.8 times 450,9.0 times 10^16) approx 4.9 times 10^(-14) $
  この割合にもとの振動数をかけると、ずれの大きさは
  $ abs(Delta f) = 4.29 times 10^(14) times 4.9 times 10^(-14) approx 21 "Hz" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　ずれの割合は
  $ (g h) / c^2 = (9.8 times 3776) / (9.0 times 10^(16)) approx 4.1 times 10^(-13) $
  です。1~年間に積み重なる差を求めるには、この割合に1~年の秒数をかけます。
  $ 4.1 times 10^(-13) times 3.16 times 10^7 "s" approx 1.3 times 10^(-5) "s" $
  山頂の時計が海面の時計より約13~μs進みます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$g h slash c^2 = 10^(-18)$となる高さは
  $ h = (10^(-18) c^2) / g = (10^(-18) times 9.0 times 10^(16)) / 9.8 approx 9 times 10^(-3) "m" $
  で、約1~cmの高さの差を見分けられます。
  ]
]

#answer("s2.3", [2.3], aim: [星の表面からの重力赤方偏移を見積もり、観測と比べ、1~次の式が使える範囲を判断できること。], back: [#box[第6巻]#sym.wj;#box[第2節]の重力ポテンシャル、#box[第29巻]#sym.wj;#box[第7節]のドップラー効果])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　太陽では
  $ (G M) / (R c^2) = (1.33 times 10^(20)) / (6.96 times 10^8 times 9.0 times 10^(16)) approx 2.12 times 10^(-6) $
  で、同じずれのドップラー効果の速さは$3.0 times 10^8 times 2.12 times 10^(-6) approx 640$~#box[m/s]です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$G M = 1.02 times 1.33 times 10^(20) approx 1.36 times 10^(20) space "m"^3"/s"^2$なので
  $ (G M) / (R c^2) = (1.36 times 10^(20)) / (5.6 times 10^6 times 9.0 times 10^(16)) approx 2.7 times 10^(-4) $
  で、速さは約81~#box[km/s]です。観測された約80~#box[km/s]とよく合います。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$G M = 1.4 times 1.33 times 10^(20) approx 1.86 times 10^(20) space "m"^3"/s"^2$、$R = 1.2 times 10^4$~mなので
  $ (G M) / (R c^2) = (1.86 times 10^(20)) / (1.2 times 10^4 times 9.0 times 10^(16)) approx 0.17 $
  です。1よりずっと小さいとは言えないので、1~次までの式では正確な値は出ません。重力が強いときの式は、#box[第6節]で扱います。
  ]
]
