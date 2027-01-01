#import "/template/physics.typ": *

#ans-chapter([到達テストの解答])

#answer("out1", [1], kind: [到達テスト], aim: [区別できない粒子を占有数で数えて分配関数を作り、$N!$で割る数え方が、粒子がまばらなときに使える近似であることを説明できること。], back: [#box[第1節]（#study-ref("read-1")[解説例「2~つの粒子と、2~つのエネルギー」]）、#box[第12節]（ステップ4）])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　占有数を（エネルギー0の状態の粒子の数、エネルギー$epsilon$の状態の粒子の数）で書きます。フェルミ粒子は$(1, 1)$の1~つだけです。ボース粒子は$(2, 0)$、$(1, 1)$、$(0, 2)$の3~つです。区別できる粒子は、（粒子1のエネルギー、粒子2のエネルギー）が$(0, 0)$、$(0, epsilon)$、$(epsilon, 0)$、$(epsilon, epsilon)$の4~つです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　エネルギーが0、$epsilon$、$2 epsilon$の状態は、それぞれ$1$、$x$、$x^2$の重みなので
  $ Z_"F" = x, quad Z_"B" = 1 + x + x^2, quad Z_"D" = 1 + 2 x + x^2 = (1 + x)^2 $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$Z_"D" slash 2 = (1 + 2 x + x^2) slash 2$、$(Z_"B" + Z_"F") slash 2 = (1 + 2 x + x^2) slash 2$で、等しくなります。2~つの粒子が別々の状態にいる項$x$は、$Z_"D" slash 2!$でも重み1で、ボース粒子とフェルミ粒子と同じです。ところが、2~つが同じ状態にいる項（$1$と$x^2$）は、$Z_"D" slash 2!$では重み$1 slash 2$です。ボース粒子では1、フェルミ粒子では0なので、どちらとも合いません。$N!$で割る数え方は、同じ状態に2~つ以上が入る状態を正しく数えられず、そのような状態がほとんどない、まばらな極限でだけ正しくなります。
  ]
]

#pagebreak(weak:true)
#answer("out2", [2], kind: [到達テスト], aim: [1~つの状態の大分配関数から2~つの分布を導き、フェルミ分布の対称性と、3~つの分布が占有数の小さいところで重なることを確かめ、2~次元のフェルミ気体を状態密度で計算できること。], back: [#box[第2節]（ステップ1・2・4、定義）、#box[第12節]（ステップ2）、#box[第3節]（自由粒子の状態密度）、#box[第4節]（フェルミエネルギー）])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$beta = 1 slash (k_"B" T)$とします。1~つの状態にフェルミ粒子は0~個か1~個、ボース粒子は何個でも入れるので、大分配関数は、それぞれ
  $ xi = 1 + ee^(-beta (epsilon - mu)), quad xi = sum_(n = 0)^infinity ee^(-beta n (epsilon - mu)) = 1 / (1 - ee^(-beta (epsilon - mu))) $
  です（ボース粒子の等比級数が収束するには$epsilon > mu$が要ります）。$chevron.l n chevron.r = k_"B" T thin partial ln xi slash partial mu$を計算すると
  $ f_"F" = 1 / (ee^(beta (epsilon - mu)) + 1), quad f_"B" = 1 / (ee^(beta (epsilon - mu)) - 1) $
  となり、#box[第2節]の2~つの分布が出ます。$epsilon = mu + Delta$が占められている確率は$1 slash (ee^(beta Delta) + 1)$です。$epsilon = mu - Delta$が空いている確率は
  $ 1 - 1 / (ee^(-beta Delta) + 1) = (ee^(-beta Delta)) / (ee^(-beta Delta) + 1) = 1 / (1 + ee^(beta Delta)) $
  で（分母と分子に$ee^(beta Delta)$をかけました）、等しくなります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$epsilon - mu = k_"B" T$では、フェルミ分布$1 slash (ee + 1) approx 0.269$、ボース分布$1 slash (ee - 1) approx 0.582$、ボルツマン分布$ee^(-1) approx 0.368$で、3つの値には差があります。$epsilon - mu = 5 k_"B" T$では$ee^5 approx 148.4$なので、それぞれ約0.00669、0.00678、0.00674で、ちがいは1%ほどしかありません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　状態密度$g$が一定なので、温度0では$N = g epsilon_"F"$です。したがって
  $ epsilon_"F" = N / g = (2 pi ℏ^2 n_2) / (g_s m) $
  です。エネルギーの合計は$E_0 = integral_0^(epsilon_"F") epsilon g dif epsilon = g epsilon_"F"^2 slash 2 = N epsilon_"F" slash 2$なので、1~粒子あたりの平均は$epsilon_"F" slash 2$です。
  ]
]

#pagebreak(weak:true)
#answer("out3", [3], kind: [到達テスト], aim: [金属の電子のフェルミエネルギーを見積もり、電子比熱が$T$に比例する理由を説明して、格子の熱容量とくらべられること。], back: [#box[第4節]（フェルミエネルギー、フェルミ温度）、#box[第5節]（#study-ref("read-5")[解説例「銅の電子比熱」]）、#box[第11節]（定理「デバイの$T^3$法則」）])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$k_"F" = (3 pi^2 n)^(1 slash 3) = (3 pi^2 times 1.40 times 10^28)^(1 slash 3) space "m"^(-1) approx 7.46 times 10^9 space "m"^(-1)$なので
  $ epsilon_"F" = (ℏ^2 k_"F"^2) / (2 m_e) = ((1.055 times 10^(-34) times 7.46 times 10^9)^2) / (2 times 9.11 times 10^(-31)) "J" approx 3.40 times 10^(-19) "J" approx 2.12 "eV" $
  です。フェルミ温度は$T_"F" = epsilon_"F" slash k_"B" approx 2.46 times 10^4$~Kです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　熱を受け取れるのは、フェルミエネルギーから$k_"B" T$ほどの範囲にいる電子だけで、その数は全体の$T slash T_"F"$ほどです。1~個が受け取るエネルギーは$k_"B" T$ほどなので、エネルギーの増え方は$N (T slash T_"F") k_"B" T prop T^2$で、熱容量は$T$に比例します。式では
  $ C = pi^2 / 3 (3 N) / (2 epsilon_"F") k_"B"^2 T = pi^2 / 2 N k_"B" T / T_"F" $
  で、1~mol（$N k_"B" = R$）では
  $ gamma = pi^2 / 2 R / T_"F" = (4.93 times 8.31) / (2.46 times 10^4) "J" slash ("mol" dot "K"^2) approx 1.67 times 10^(-3) "J" slash ("mol" dot "K"^2) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$gamma T > A T^3$となるのは$T^2 < gamma slash A$のときで、$sqrt(1.67 times 10^(-3) slash (2.6 times 10^(-3)))$~K#h(2.8pt)$approx 0.80$~Kです。約0.8~Kより低い温度では、電子の熱容量が格子の熱容量を上回ります。
  ]
]

#pagebreak(weak:true)
#answer("out4", [4], kind: [到達テスト], aim: [縮退圧をエネルギーの体積による微分から導き、白色矮星の電子が相対論的になることと、質量に上限がある理由を説明できること。], back: [#box[第6節]（縮退圧、チャンドラセカール限界）、#box[第4節]（温度0のエネルギー）])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$epsilon_"F"$は$n^(2 slash 3) = (N slash V)^(2 slash 3)$に比例します。$N$を変えなければ、$E_0$は$V^(-2 slash 3)$に比例するので
  $ (partial E_0) / (partial V) = -2 / 3 E_0 / V $
  です。温度0ではエントロピーが0のままなので、エントロピーを変えない微分で
  $ P = -(partial E_0) / (partial V) = 2 / 3 E_0 / V = 2 / 3 times 3 / 5 N / V epsilon_"F" = 2 / 5 n epsilon_"F" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$(3 pi^2 n)^(1 slash 3)$は約$3.09 times 10^12 space "m"^(-1)$なので
  $ p_"F" approx 1.055 times 10^(-34) times 3.09 times 10^12 "kg·m/s" approx 3.26 times 10^(-22) "kg·m/s" $
  です。
  $ p_"F" c approx 3.26 times 10^(-22) times 3.00 times 10^8 "J" approx 9.8 times 10^(-14) "J" approx 0.61 "MeV" $
  で、$m_e c^2 = 0.511$~MeVより大きいので、相対論の効果が無視できません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　電子の数$N$は質量$M$に比例します。$N$を変えずに半径$R$を変えると、$n prop N slash R^3$なので、1~個の平均のエネルギー$(3 slash 4) p_"F" c$は$N^(1 slash 3) slash R$に比例し、縮退のエネルギーは$(3 slash 4) N p_"F" c prop N^(4 slash 3) slash R$で、重力のエネルギーは$-G M^2 slash R$の程度です。どちらも$1 slash R$に比例するので、全体は$(a N^(4 slash 3) - b M^2) slash R$（$a$、$b$は正の定数）の形です。$M prop N$なので、$M$が大きいと$M^2$の項が勝ち、$R$を小さくするほどエネルギーが下がって、星はつぶれ続けます。$M$が小さければ、星は広がって電子が相対論的でなくなり、そこでつり合います。この境目が質量の上限（チャンドラセカール限界）で、密度を一様とした#box[第6節]の見積もりでは約$1.75 M_dot.o$、星の中の密度の変化まで入れると約$1.4 M_dot.o$です。
  ]
]

#pagebreak(weak:true)
#answer("out5", [5], kind: [到達テスト], aim: [凝縮の温度と凝縮した粒子の割合を求め、凝縮した気体の圧力が温度だけで決まる理由を説明できること。], back: [#box[第7節]（#study-ref("read-8")[解説例「ルビジウム原子の気体」]、ステップ4・5）])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　凝縮が始まるのは、励起状態に入れる粒子数の上限が全粒子数と等しくなったときです。スピンは1つの向きにそろえてあるので
  $ n=zeta(3 slash 2) (frac(m k_"B" T_c,2pi ℏ^2))^(3 slash 2), quad T_c=frac(2pi ℏ^2,m k_"B") (frac(n,zeta(3 slash 2)))^(2 slash 3) $
  です。質量をキログラムに直すと$m = 1.008 times 1.66 times 10^(-27)$~kg#h(2.8pt)$approx 1.67 times 10^(-27)$~kgです。
  $ (2 pi ℏ^2) / (m k_"B") = (2 pi times (1.055 times 10^(-34))^2) / (1.67 times 10^(-27) times 1.38 times 10^(-23)) space "K·m"^2 approx 3.03 times 10^(-18) space "K·m"^2 $
  で、$(n slash 2.612)^(2 slash 3) = (6.89 times 10^19)^(2 slash 3) space "m"^(-2) approx 1.68 times 10^13 space "m"^(-2)$なので、$T_c approx 5.1 times 10^(-5)$~K（約51~μK）です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$N_0 slash N = 1 - (T slash T_c)^(3 slash 2) = 1 - (1 slash 2)^(3 slash 2) approx 1 - 0.354 approx 0.65$で、約65%です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$T < T_c$では$mu = 0$で、いちばん低い状態の外にいる粒子の数は$(V slash lambda^3) zeta(3 slash 2)$です（$lambda = h slash sqrt(2 pi m k_"B" T)$）。その数密度は温度だけで決まります。基底状態の粒子は運動量が0です。圧力は励起状態の粒子だけで決まるので、温度だけの関数です（$P prop T^(5 slash 2)$）。数密度をふやしても、ふえた粒子は凝縮に入るだけなので、圧力は変わりません。
  ]
]

#pagebreak(weak:true)
#answer("out6", [6], kind: [到達テスト], aim: [プランク分布が低い振動数で古典論に戻ることを確かめ、ウィーンの変位則とステファン-ボルツマンの法則で、温度と光を結びつけられること。], back: [#box[第8節]（ステップ4〜6）、#box[第9節]（ステファン-ボルツマンの法則、ウィーンの変位則）])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$y = ℏ omega slash (k_"B" T) << 1$では$ee^y - 1 approx y$なので
  $ u(omega) approx (ℏ omega^3) / (pi^2 c^3) (k_"B" T) / (ℏ omega) = omega^2 / (pi^2 c^3) k_"B" T $
  です。$omega^2 slash (pi^2 c^3)$は、体積あたり・角振動数の幅あたりの光の状態の数なので、これは状態1~つが等分配則のエネルギー$k_"B" T$をもつという古典論の式です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$lambda_"max" = b slash T = 2.898 times 10^(-3) slash 2.725$~m#h(2.8pt)$approx 1.06 times 10^(-3)$~m（約1.1~mm）です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　太陽が出すエネルギーの流れの全体は$4 pi R_dot.o^2 sigma T_dot.o^4$なので、距離$d$では面積あたり$R_dot.o^2 sigma T_dot.o^4 slash d^2$です。半径$r$の球は、断面$pi r^2$で受けて、表面$4 pi r^2$から$sigma T^4$で出します。等しいとおくと
  $ T = T_dot.o sqrt(R_dot.o / (2 d)) = 5772 times sqrt((6.96 times 10^8) / (3.00 times 10^11)) "K" approx 5772 times 0.0482 "K" approx 278 "K" $
  です。
  ]
]

#pagebreak(weak:true)
#answer("out7", [7], kind: [到達テスト], aim: [回転と振動の特性温度から気体の熱容量を見積もり、振動の熱容量の式と、デバイの$T^3$法則を使い、低温でデバイ模型とアインシュタイン模型の熱容量がちがう理由と、エントロピーが温度0で0に近づくことを説明できること。], back: [#box[第10節]（#study-ref("read-11")[解説例「室温の窒素」]）、#box[第11節]（ステップ2〜5、定理「デバイの$T^3$法則」、式を読む、手が止まりやすいところ）])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　回転と振動の特性温度は
  $ theta_"r" = ℏ^2 / (2 I k_"B") = (1.055 times 10^(-34))^2 / (2 times 1.45 times 10^(-46) times 1.38 times 10^(-23)) "K" approx 2.78 "K", quad theta_"v" = (ℏ omega) / k_"B" approx 3.09 times 10^3 "K" $
  です。300~Kは$theta_"r"$よりずっと高く、$theta_"v"$よりずっと低いので、振動は凍り、並進の$(3 slash 2) R$と回転の$R$が残ります。

  定積モル熱容量は約$(5 slash 2) R approx 20.8$~#box[J/(mol·K)]です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　振動の定積モル熱容量は、$x = theta_"v" slash T$として
  $ R (x^2 ee^x) / (ee^x - 1)^2 $
  です。$x = 1$では$ee slash (ee - 1)^2 = 2.718 slash 1.718^2 approx 0.92$なので、約$0.92 R$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　デバイの$T^3$法則から
  $ C = (12 pi^4) / 5 R (T / theta_"D")^3 approx 1944 times (4.0 / 105)^3 "J" slash ("mol" dot "K") approx 0.107 "J" slash ("mol" dot "K") $
  です。$3 R approx 24.9$~#box[J/(mol·K)]の約$4.3 times 10^(-3)$~倍です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　低温で熱を受け取れるのは、$ℏ omega$が$k_"B" T$ほどより小さい振動だけです。デバイ模型では、それは波長の長い音の波で、その数が$T^3$に比例し、1~つが受け取るエネルギーは$k_"B" T$ほどなので、$E prop T^4$、$C prop T^3$です。アインシュタイン模型では、すべての振動が同じ$omega_"E"$なので、$k_"B" T << ℏ omega_"E"$ではすべてが凍り、熱容量は$ee^(-theta_"E" slash T)$をふくんで、ずっと速く0に近づきます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(5)]　$C = a T^3$なので、$S = integral_0^T a T'^2 dif T' = a T^3 slash 3 = C slash 3$です。4.0~Kでは$S approx 0.036$~#box[J/(mol·K)]で、$S$は$T^3$に比例して温度0で0に近づき、第三法則と合います。
  ]
]

#pagebreak(weak:true)
#answer("out8", [8], kind: [到達テスト], aim: [熱的ド・ブロイ波長で縮退の程度を判断し、最初の量子補正と、質量による違いを見積もれること。], back: [#box[第12節]（熱的ド・ブロイ波長、統計力学の古典極限、最初の量子補正）])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　分母は$sqrt(2 pi times 9.11 times 10^(-31) times 1.38 times 10^(-23) times 1.5 times 10^7) approx 3.44 times 10^(-23)$なので、$lambda approx 6.63 times 10^(-34) slash (3.44 times 10^(-23))$~m#h(2.8pt)$approx 1.93 times 10^(-11)$~mです。$lambda^3 approx 7.15 times 10^(-33)$~m³なので
  $ (n lambda^3) / g_s approx (6 times 10^31 times 7.15 times 10^(-33)) / 2 approx 0.21 $
  です。1より小さいので、ボルツマン分布でおおよそよい近似ですが、小さな補正が残ります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　電子はフェルミ粒子なので、古典論より圧力が高くなります。補正の割合は
  $ 0.21 / 2^(5 slash 2) approx 0.21 / 5.66 approx 0.037 $
  で、約$+4$%です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$lambda$は質量の平方根に反比例するので、$lambda^3$は電子の
  $ 1836^(-3 slash 2) approx 1.3 times 10^(-5) med "倍" $
  です。$n lambda^3 slash g_s$は約$2.7 times 10^(-6)$で、1よりずっと小さいので、陽子は古典的にあつかえます。
  ]
]
