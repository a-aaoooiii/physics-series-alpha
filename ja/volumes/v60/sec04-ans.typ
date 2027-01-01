#import "/template/physics.typ": *

#ans-chapter([第4節　荷電粒子のドリフト])

#answer("s4.1", [4.1], aim: [E×Bドリフトの道すじが運動方程式を満たすことを確かめ、粒子の質量によって回る大きさが大きくちがうことを見積もれること。], back: [#box[第4節]ステップ1・2の円運動とドリフト])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$omega = omega_"c"$と書くと、$dot(x) = v_"E" (1 - cos omega t)$、$dot(y) = v_"E" sin omega t$、$dot.double(x) = v_"E" omega sin omega t$、$dot.double(y) = v_"E" omega cos omega t$です。運動方程式は、$bold(v) times bold(B) = (dot(y) B, -dot(x) B, 0)$から
  $ m dot.double(x) = q dot(y) B, quad m dot.double(y) = q (E - dot(x) B) $
  です。1~つめは、$q B = m omega$から右辺が$m omega v_"E" sin omega t$で、左辺と一致します。2~つめは、$B v_"E" = E$から右辺が$q (E - E + E cos omega t) = q E cos omega t = m omega v_"E" cos omega t$で、左辺と一致します。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$2 pi v_"E" slash omega_"c" = 2 pi m v_"E" slash (abs(q) B)$で、#study-ref("read-4")[解説例「E×Bドリフトの大きさ」]で求めた陽子の半径（丸める前は1.044~mm）の$2 pi$~倍です。陽子は
  $ (2 pi times 1.673 times 10^(-27) times 1.0 times 10^4) / (1.602 times 10^(-19) times 0.10) "m" med approx 6.6 times 10^(-3) "m" $
  で、電子は質量の比だけ小さい$3.6 times 10^(-6)$~mです。進む速さは同じで、電子は小さく速く回ります。
  ]
]

#set text(size:11.7pt)
#set par(leading:1.35em)
#answer("s4.2", [4.2], aim: [電荷によらない力によるドリフトの速さと向きを求め、イオンと電子が逆向きに流れて電流が生まれることを説明できること。], back: [#box[第4節]ステップ3の力によるドリフト])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$v = m g slash (abs(q) B)$なので、陽子は
  $ v = (1.673 times 10^(-27) times 9.8) / (1.602 times 10^(-19) times 3.0 times 10^(-5)) "m/s" med approx 3.4 times 10^(-3) "m/s" $
  で、電子は質量の比だけ小さい$1.9 times 10^(-6)$~#box[m/s]です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　東を$x$、北を$y$、上を$z$とすると、重力は$-z$、磁場は$+y$の向きです。重力によるドリフトの速度は
  $ bold(v) = (m g)/(q B) ((-bold(e)_z) times bold(e)_y) = (m g)/(q B) bold(e)_x $
  です。陽子は$q>0$なので東へ、電子は$q<0$なので西へ流れます。負の電荷が西へ動くと電流は東に流れるので、どちらの粒子も東向きの電流をつくります。
  ]
]

#set text(size:10.5pt)
#set par(leading:1.05em)
#answer("s4.3", [4.3], aim: [時間によらない磁気ミラーでも磁気モーメントが変わらないことを、力とエネルギーの保存から示し、はね返る点の磁場と、ロスコーンから逃げる割合を求められること。], back: [#box[第4節]ステップ5〜7の磁気モーメントとロスコーン])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　はね返るのは$sin^2 theta = B_0 slash B$となるところで、$45 degree$では$sin^2 theta = 0.50$なので、磁場が中央の2~倍の$1.0$~Tのところです。$B_"max" = 2.5$~Tより小さいので、粒子ははね返されます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　両辺に$v_parallel = upright(d) z slash upright(d) t$をかけると
  $ (dif) / (dif t) ((m v_parallel^2) / 2) = -mu (dif B) / (dif z) (dif z) / (dif t) = -mu (dif B) / (dif t) $
  です（$B$は粒子のいる点の磁場）。磁場の力は仕事をしないので$W_perp + W_parallel$は一定で、$dif W_perp slash upright(d) t = mu thin dif B slash upright(d) t$です。$mu = W_perp slash B$を入れると
  $ (dif) / (dif t) (W_perp / B) = 1 / B (dif W_perp) / (dif t) - W_perp / B^2 (dif B) / (dif t) = (mu - W_perp / B) 1 / B (dif B) / (dif t) = 0 $
  で、$W_perp slash B$は変わりません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　ロスコーンのふちでは、$sin^2 theta = B_0 slash B_"max" = 0.20$です。$cos theta = sqrt(0.80) approx 0.894$なので、逃げる割合は$1 - 0.894 approx 0.11$、約11%です。
  ]
]
