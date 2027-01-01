#import "/template/physics.typ": *

#ans-chapter([第1節　連続体の記述と質量保存])

#answer("s1.1", [1.1], aim: [速度の場から、発散・粒子の道すじ・物質微分による加速度と温度の変化を求め、2~つの見方が同じ答えを出すことを確かめられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$nabla dot bold(v) = partial (-k x) slash partial x + partial (k y) slash partial y = -k + k = 0$です。粒子の位置は$dif x slash upright(d) t = -k x$、$dif y slash upright(d) t = k y$を満たすので
  $ x = x_0 ee^(-k t), quad y = y_0 ee^(k t) $
  です。かけると$x y = x_0 y_0$で、時刻によらないので、粒子は$x y = x_0 y_0$の曲線の上を動きます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　ステップ4のとおり$bold(a) = (k^2 x, k^2 y)$なので、$k^2 = 4.0 space "s"^(-2)$を入れて
  $ bold(a) = (4.0 times 1.0, 4.0 times 0.50) "m/s²" med = (4.0, 2.0) "m/s²" $
  です。（1）の位置を2~回微分すると$dot.double(x) = k^2 x_0 ee^(-k t) = k^2 x$、$dot.double(y) = k^2 y_0 ee^(k t) = k^2 y$で、同じになります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$partial T slash partial t = 0$、#h(1.2pt)$partial T slash partial x = 0$、#h(1.2pt)$partial T slash partial y = beta$なので
  $ (upright(D) T) / (upright(D) t) = v_y beta = k y beta = 2.0 times 0.50 times 3.0 "K/s" med = 3.0 "K/s" $
  です。温度の分布は変わらないのに、粒子は温度の高い向き（$y$の大きい向き）へ動くので、粒子の温度は上がっていきます。
  ]
]

#set text(size:11.7pt)
#set par(leading:1.5em)
#answer("s1.2", [1.2], aim: [質量の出入りとガウスの定理から流体の連続の式を導き、物質微分の形に直し、一様に縮む流れで体積と密度の変わる割合を求められること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$V$の中の質量は$M = integral_V rho dif V$です。表面$S$から外へ出ていく質量は、単位時間に$integral.surf_S rho bold(v) dot hat(bold(n)) dif S$なので
  $ integral_V (partial rho) / (partial t) dif V = -integral.surf_S rho bold(v) dot hat(bold(n)) dif S = -integral_V nabla dot (rho bold(v)) dif V $
  です（2~つめの等号はガウスの定理）。どんな$V$でも成り立つので、被積分関数は0で、#h(1.2pt)$partial rho slash partial t + nabla dot (rho bold(v)) = 0$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　積の微分で$partial (rho v_x) slash partial x = v_x partial rho slash partial x + rho partial v_x slash partial x$です。$y$、$z$も同じなので、3~つを足すと$nabla dot (rho bold(v)) = bold(v) dot nabla rho + rho nabla dot bold(v)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$bold(v) = -(x, y, z) slash tau$なので$nabla dot bold(v) = -3 slash tau = -0.30 space "s"^(-1)$です。密度の変化を求めるには、連続の式を物質微分で表します。$upright(D) rho slash upright(D) t = -rho nabla dot bold(v)$から
  $ 1 / rho (upright(D) rho) / (upright(D) t) = 3 / tau = 0.30 space "s"^(-1) $
  で、流体の粒子の密度は、1~秒に30%の割合でふえていきます（体積は同じ割合で減ります）。
  ]
]

#set text(size:10.5pt)
#set par(leading:1.05em)
#answer("s1.3", [1.3], aim: [流量の一定から、落ちながら速くなる水の流れが細くなることを、数と言葉で説明できること。また、水を連続体として扱える理由を、分子の数と流れの太さをくらべて説明できること。], back: [#box[第1巻第10節]の力学的エネルギー保存則])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$Q = pi r^2 v = pi times (5.0 times 10^(-3))^2 times 1.0 "m³/s" med approx 7.9 times 10^(-5) "m³/s"$で、1~秒に約79~mLです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　自由落下なので$v^2 = v_0^2 + 2 g h$です。
  $ v = sqrt(1.0^2 + 2 times 9.81 times 0.10) "m/s" med approx 1.72 "m/s" $
  流量$pi r^2 v$は同じなので
  $ r = r_0 sqrt(v_0 / v) = 5.0 "mm" med times sqrt(1.0 / 1.72) approx 3.8 "mm" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　流れは定常で、水は縮まないので、流体の連続の式から$nabla dot bold(v) = 0$です。2~つの水平な断面ではさんだ水の柱にガウスの定理を使うと、側面（水の表面）からは水が出入りしないので、上の断面から入る体積と下の断面から出る体積は等しく、どの水平な断面にも、1~秒に同じ体積の水が通ります。下へ行くほど水の粒子は速くなるので、同じ体積が通るには、断面積が小さくならなければなりません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　1辺1~μmには、分子が$(1 "μm") slash (0.3 "nm") approx 3.3 times 10^3$~個ずつ並ぶので、立方体の中の分子は約$(3.3 times 10^3)^3 approx 4 times 10^10$~個です。分子の数がこれほど多いので、立方体の中の平均の密度や速度は、ゆらぎの小さい、はっきりした値になります。一方、流れの太さ（半径4〜5~mm）は1~μmの数千倍なので、この立方体は流れから見れば点です。分子の間隔よりは十分大きく、流れの変わる長さよりは十分小さい体積で平均できるので、この水の流れは連続体として扱えます。
  ]
]
