#import "/template/physics.typ": *

#ans-chapter([第4節　ブラックホール])

#answer("s4.1", [4.1], aim: [動径方向の光の世界線を積分した形で確かめ、地平線のそばから出る光の遅れを計算し、別の時間の座標で地平線の成分が有限になることを示せること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$r^* = r + r_"s" ln(r slash r_"s" - 1)$を微分すると
  $ (dif r^*) / (dif r) = 1 + r_"s" (1 slash r_"s") / (r slash r_"s" - 1) = 1 + r_"s" / (r - r_"s") = r / (r - r_"s") = 1 / (1 - r_"s" slash r) $
  なので、$t = plus.minus r^* + med "定数"$の微分は$plus.minus 1 slash (1 - r_"s" slash r)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　外へ進む光では$Delta t = Delta r^*$です。$r_"s"$を単位にすると
  $ Delta t = (10 - 1.1) r_"s" + r_"s" (ln 9 - ln 0.1) = (8.9 + ln 90) r_"s" approx (8.9 + 4.50) r_"s" approx 13.4 r_"s" $
  です。$r_"s" slash c$をSIで求めると
  $ r_"s" / c = (2.95 times 10^4) / (3.0 times 10^8) approx 9.8 times 10^(-5) "s", quad Delta t approx 13.4 times 9.8 times 10^(-5) "s" approx 1.3 times 10^(-3) "s" $
  です。地平線がない平らな時空なら$8.9 r_"s"$で、$ln 90$の分だけ遅れます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$v$を微分すると$upright(d) v = upright(d) t + upright(d) r slash (1 - r_"s" slash r)$なので、$upright(d) t = upright(d) v - upright(d) r slash (1 - r_"s" slash r)$です。$f = 1 - r_"s" slash r$とおいて入れると
  $ -f dif t^2 + (dif r^2) / f = -f (dif v^2 - (2 dif v dif r) / f + (dif r^2) / f^2) + (dif r^2) / f = -f dif v^2 + 2 dif v dif r $
  です（$dif r^2 slash f$の項が打ち消します）。成分は$g_(v v) = -f$、$g_(v r) = g_(r v) = 1$で、$r = r_"s"$でも$g_(v v) = 0$、$g_(v r) = 1$と有限です。計量の行列式（動径の部分）は$-1$で、0にもなりません。
  ]
]

#answer("s4.2", [4.2], aim: [落ちる物体の固有時を計算し、遠くの時計では地平線のそばで時間が対数的にのびることを説明できること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$Delta tau = (2 slash 3) r_"s" slash c$です。$10 M_dot.o$では
  $ Delta tau = 2 / 3 times (2.95 times 10^4) / (3.0 times 10^8) approx 6.6 times 10^(-5) "s" $
  です。いて座A\* では、$(2 slash 3) times 1.27 times 10^10 slash (3.0 times 10^8) approx 28$~sです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　ステップ4の式で$r_1 = 10 r_"s"$、$r_2 = r_"s"$とすると
  $ Delta tau = 2 / (3 sqrt(r_"s")) ((10 r_"s")^(3 slash 2) - r_"s"^(3 slash 2)) = 2 / 3 r_"s" (10^(3 slash 2) - 1) approx 2 / 3 times 30.6 r_"s" approx 20.4 r_"s" $
  です。$c$で割ると、$20.4 times 2.95 times 10^4 slash (3.0 times 10^8) approx 2.0 times 10^(-3)$~sです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$1 - r_"s" slash r = (r - r_"s") slash r$なので
  $ (dif t) / (dif r) = -r / ((r - r_"s") sqrt(r_"s" slash r)) $
  です。$r$が$r_"s"$に近いときは、分子の$r$と根号の中の$r$を$r_"s"$に置きかえて、#h(1.2pt)$-r_"s" slash (r - r_"s")$です。

  積分すると$t approx -r_"s" ln(r - r_"s") + med "定数"$なので、$r - r_"s"$が$1 slash 10$になるたびに、$t$は$r_"s" ln 10 approx 2.3 r_"s"$ずつふえます。何回くり返しても$r_"s"$には着かないので、$t$は限りなくふえます。
  ]
]

#answer("s4.3", [4.3], aim: [$r_"s" = 2 G M slash c^2$の大きさを、身近な天体から銀河の中心のブラックホールまで見積もり、地平線での潮汐力と、地平線の内から光が出られないことを説明できること。], back: [#box[第48巻]#sym.wj;#box[第8節]の光子球と衝突径数])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$r_"s" = 2 times 1.48 "km" times 3.0 times 10^(-6) approx 8.9 times 10^(-6)$~km、つまり約9~mmです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$r_"s" = 2 times 1.48 = 2.96$~kmなので
  $ rho = M / (4 pi r_"s"^3 slash 3) = (2.0 times 10^30) / (4 pi (2.96 times 10^3)^3 slash 3) approx (2.0 times 10^30) / (1.09 times 10^11) approx 1.8 times 10^19 space "kg/m"^3 $
  です。中性子星の平均の密度（約$4 times 10^17 space "kg/m"^3$）の約50~倍です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$G M slash c^2 = 6.5 times 10^9 times 1.48 "km" approx 9.6 times 10^12$~mなので、輪の直径は
  $ 2 times 3 sqrt(3) times 9.6 times 10^12 approx 1.0 times 10^14 "m" $
  です。距離で割って角にすると
  $ (1.0 times 10^14) / (5.2 times 10^23) approx 1.9 times 10^(-10) "rad" = 1.9 times 10^(-10) times 2.06 times 10^5 med "秒角" med approx 4.0 times 10^(-5) med "秒角" $
  です。2017~年の観測で得られた輪の直径（約$4.2 times 10^(-5)$#sym.wj;秒角）と同じ程度です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　地平線では$2 G M slash r_"s"^3 = c^2 slash r_"s"^2$なので、縦に2~m離れた2#sym.wj;点の加速度の差は$2 c^2 slash r_"s"^2$です。これが$9.8 space "m/s"^2$になるのは
  $ r_"s"^2 = (2 c^2) / 9.8 = (2 times (3.0 times 10^8)^2) / 9.8 approx 1.84 times 10^16, quad r_"s" approx 1.36 times 10^8 "m" $
  のときで、質量は太陽の$1.36 times 10^8 slash (2.96 times 10^3) approx 4.6 times 10^4$~倍です（SIで計算しました）。地平線を越えると$r < r_"s"$で、ステップ3のとおり、物体も光も$r$が減る向きにしか進めません。

  外へ向けて出した光も$r$が減り続けるので、$r_"s"$の外へは届きません。
  ]
]
