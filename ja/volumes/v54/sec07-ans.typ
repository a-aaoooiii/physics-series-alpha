#import "/template/physics.typ": *

#ans-chapter([第7節　クーパー対と磁束の量子化])

#answer("s7.1", [7.1], aim: [クーパー対を作る引力のしくみを説明し、束縛のエネルギーを積分から導いて、引力の強さにとても敏感であることをつかめること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$integral_0^(ℏ omega_"D") dif x slash (2 x + Delta_"b") = (1 slash 2)[ln(2 x + Delta_"b")]_0^(ℏ omega_"D")$なので
  $ 1 = (N_0 V) / 2 ln(1 + (2 ℏ omega_"D") / Delta_"b") $
  です。両辺を$N_0 V slash 2$で割って指数関数をとると
  $ 1 + (2 ℏ omega_"D") / Delta_"b" = ee^(2 slash (N_0 V)), quad Delta_"b" = (2 ℏ omega_"D") / (ee^(2 slash (N_0 V)) - 1) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$N_0 V = 0.2$では$ee^(10) - 1 approx 22025$で、$Delta_"b" = 40 slash 22025$~meV $approx 1.8 times 10^(-3)$~meVです。$N_0 V = 0.3$では$ee^(20 slash 3) - 1 approx 785$で、$Delta_"b" approx 0.051$~meVです。$V$を1.5~倍にすると、$Delta_"b"$は約28~倍になります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　電子が通ると正のイオンが寄り、正の電荷の多いところができます。イオンは重く、動く時間（$1 slash omega_"D"$ほど）が、電子の通り過ぎる時間（$ℏ slash epsilon_"F"$ほど）よりずっと長いので、そこは電子が去ったあとも残り、別の電子を引き寄せます。
  ]
]

#answer("s7.2", [7.2], aim: [クーパー対の大きさを見積もり、対どうしが重なり合っていることを数で確かめて、ボース-アインシュタイン凝縮のたとえの限界を説明できること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　
  $ ℏ v_"F" &= 1.055 times 10^(-34) times 2.0 times 10^6 "J·m" med = 2.11 times 10^(-28) "J·m" \
  pi Delta(0) &= pi times 0.18 times 10^(-3) times 1.602 times 10^(-19) "J" med approx 9.06 times 10^(-23) "J" $
  なので
  $ xi_0 = (2.11 times 10^(-28)) / (9.06 times 10^(-23)) "m" med approx 2.3 times 10^(-6) "m" $
  で、約2.3~μmです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$ (4 pi) / 3 xi_0^3 n = 4.19 times (2.33 times 10^(-6))^3 times 1.81 times 10^29 approx 1 times 10^13 $
  で、1~つの対の広がりの中に、約$10^13$~個の電子があります。対どうしは、とても深く重なり合っています。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$k_"B" T_"c" approx 2 Delta(0) slash 3.53 = 0.36 slash 3.53$~meV $approx 0.102$~meVで、$T_"c" approx 0.102 slash 0.0862$~K $approx 1.2$~Kです。測った値と合います。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　ボース-アインシュタイン凝縮では、離れた小さなボース粒子が低温でそろいます。クーパー対は、1~つの対の広がりに約$10^13$~個の電子があり、対どうしが深く重なり合い、独立な粒子ではありません。対ができることとそろうことも、$T_"c"$で同時に起こります。
  ]
]

#answer("s7.3", [7.3], aim: [位相の1周から磁束量子化を導き、磁束量子の大きさと渦糸の間隔をつかみ、実験の$h slash (2 e)$が対の電荷を示すことを説明できること。], back: [#box[第6節]ステップ8の混合状態と渦糸])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$Phi_0 = 6.626 times 10^(-34) slash (2 times 1.602 times 10^(-19))$~Wb $approx 2.07 times 10^(-15)$~Wbです。半径10~μmの輪では
  $ B = Phi_0 / (pi r^2) = (2.07 times 10^(-15)) / (pi times (1.0 times 10^(-5))^2) "T" med approx 6.6 times 10^(-6) "T" $
  で、地球の磁場（約$5 times 10^(-5)$~T）より小さい値です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　渦糸1~本が$Phi_0$を運ぶので、面積あたりの数は
  $ B / Phi_0 = 1 / (2.07 times 10^(-15)) space "m"^(-2) med approx 4.8 times 10^14 space "m"^(-2) $
  です。正三角形の格子では、1~本あたりの面積が$(sqrt(3) slash 2) a^2$なので
  $ a = sqrt(2 / (sqrt(3) times 4.8 times 10^14)) "m" med approx 4.9 times 10^(-8) "m" $
  で、約49~nmです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$psi$は場所ごとにただ1~つの値をもつので、輪の中の閉じた道$C$を1周すると$integral.cont_C nabla theta dot dif bold(r) = 2 pi n$です。侵入長より奥を通る$C$の上では$bold(J)_"s" = bold(0)$なので、#box[第6節]の電流の式から$ℏ nabla theta = q^* bold(A)$で、1周積分してストークスの定理を使うと$2 pi ℏ n = q^* Phi$、つまり$abs(Phi) = abs(n) h slash abs(q^*)$です。$q^* = -e$なら磁束量子は$h slash e approx 4.14 times 10^(-15)$~Wbで、1961~年の実験の$h slash (2 e)$の2~倍です。実験は$abs(q^*) = 2 e$を示しています。
  ]
]
