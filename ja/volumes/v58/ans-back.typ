#import "/template/physics.typ": *

#ans-chapter([到達テストの解答])

#answer("out1", [1], kind: [到達テスト], aim: [年周視差から距離を、見かけの等級から絶対等級と明るさの比を、ウィーンの変位則とステファン-ボルツマンの法則から温度と半径を求められること。], back: [#box[第1節]ステップ1〜5と確認問題1.2・1.3])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　#box[$d = 1 slash 0.130$~pc] #box[$approx 7.69$~pc]です。1~pcは#box[3.26光年]なので、約25光年です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$m - M = 5 log_(10) (d slash 10 "pc")$から
  $ M = 0.03 - 5 log_(10) 0.769 approx 0.03 + 0.57 = 0.60 $
  です。太陽との差は$4.83 - 0.60 = 4.23$等なので、明るさの比は#box[$10^(0.4 times 4.23) = 10^(1.69) approx 49$~倍]です（目に見える光で比べた値）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　#box[$T = 2.898 times 10^(-3) slash (3.00 times 10^(-7))$~K] #box[$approx 9.66 times 10^3$~K]です。$L = 4 pi R^2 sigma T^4$から
  $ R / R_dot.o = sqrt(L / L_dot.o) (T_dot.o / T)^2 = sqrt(49) times (5772 / 9660)^2 approx 7.0 times 0.357 approx 2.5 $
  で、半径は太陽の約2.5~倍です。
  ]
]

#pagebreak(weak:true)
#answer("out2", [2], kind: [到達テスト], aim: [一様な密度の星で中心の圧力を導き、ビリアル定理で平均の温度を見積もり、重力のエネルギーだけでは星が長く光れないことを確かめられること。], back: [#box[第2節]ステップ3と#box[第3節]ステップ3・5、確認問題3.3])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$M(r) = M (r slash R)^3$、$rho = 3 M slash (4 pi R^3)$を静水圧平衡の式に入れると
  $ (dif P) / (dif r) = -(G M(r) rho) / r^2 = -(3 G M^2) / (4 pi R^6) r $
  です。$P(R) = 0$として積分すると$P(r) = (3 G M^2 slash (8 pi R^4))(1 - r^2 slash R^2)$で、中心の圧力は$P_"c" = 3 G M^2 slash (8 pi R^4)$で、一様な太陽（約#box[$1.3 times 10^14$~Pa]）の#box[$2.1^2 slash 2.5^4 approx 0.113$~倍]なので
  $ P_"c" = (3 times 6.674 times 10^(-11) times (2.1 times 1.989 times 10^30)^2) / (8 pi (2.5 times 6.957 times 10^8)^4) "Pa" med approx 1.5 times 10^13 "Pa" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$2 U + Omega = 0$に$U = (3 slash 2) N k_"B" overline(T)$、$N = M slash (0.6 m_p)$、$Omega = -(3 slash 5) G M^2 slash R$を入れると
  $ overline(T) = 1 / 5 (0.6 m_p G M) / (k_"B" R) $
  です。#box[$M = 2.1 M_dot.o approx 4.18 times 10^30$~kg]、#box[$R = 2.5 R_dot.o approx 1.74 times 10^9$~m]を入れると
  $ overline(T) = (0.2 times 0.6 times 1.673 times 10^(-27) times 6.674 times 10^(-11) times 4.18 times 10^30) / (1.381 times 10^(-23) times 1.74 times 10^9) "K" med approx 2.3 times 10^6 "K" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　全エネルギーの大きさは
  $ (3 / 10) (G M^2) / R = 0.3 times (6.674 times 10^(-11) times (4.18 times 10^30)^2) / (1.74 times 10^9) "J" med approx 2.0 times 10^41 "J" $
  です。光度は#box[$49 times 3.828 times 10^26$~W] #box[$approx 1.88 times 10^28$~W]なので、光れる時間は約#box[$1.1 times 10^13$~s]、つまり約34#sym.wj;万年です。問題4（2）の核融合の時間よりずっと短いので、重力だけでは星の光度を長く保てません。
  ]
]

#pagebreak(weak:true)
#answer("out3", [3], kind: [到達テスト], aim: [不透明度から光子の平均自由行程と、表面まで出る時間を見積もり、対流が起こる条件を不透明度と結びつけて説明できること。], back: [#box[第4節]ステップ1〜3・6と確認問題4.1・4.3])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　平均の密度は
  $ overline(rho) = (3 M) / (4 pi R^3) = (3 times 4.18 times 10^30) / (4 pi (1.74 times 10^9)^3) space "kg/m"^3 med approx 190 space "kg/m"^3 $
  なので、$ell = 1 slash (kappa overline(rho)) = 1 slash (0.040 times 190)$~m #box[$approx 0.13$~m]です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$N$歩で$sqrt(N) ell$だけ進むので、$R$だけ進むには$N = (R slash ell)^2$~歩、道のり$N ell = R^2 slash ell$が必要です。かかる時間は
  $ t approx R^2 / (ell c) = (1.74 times 10^9)^2 / (0.13 times 2.998 times 10^8) "s" med approx 7.8 times 10^10 "s" $
  で、約2500~年です。太陽（約3000~年、平均の密度で見積もった値）とほぼ同じ桁です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　放射で運ぶのに必要な温度の勾配は$dif T slash upright(d) r = -3 kappa rho L(r) slash (16 pi a_"rad" c r^2 T^3)$で、不透明度$kappa$に比例します。太陽の外側の層では温度が下がり、電子をもつ原子やイオンが増えて光をよく吸収するので、$kappa$が急に大きくなります。必要な勾配が、断熱変化の勾配（$dif ln T slash upright(d) ln P = 2 slash 5$）より急になると、上に動いたガスのかたまりはまわりより熱く軽いままで、浮力で上がり続けます。そのため、ガスがかき混ぜられ、ガスそのものがエネルギーを運ぶ対流が起こります。
  ]
]

#pagebreak(weak:true)
#answer("out4", [4], kind: [到達テスト], aim: [核融合で出るエネルギーと星の寿命を見積もり、反応の速さの温度への敏感さと、ビリアル定理による温度の調節を説明できること。], back: [#box[第5節]ステップ1・3・5・6と#box[第3節]ステップ4の負の比熱])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　原子の質量で計算すると、電子の質量は両辺で（陽電子と電子の対消滅の分も含めて）そろうので
  $ Delta m = (4 times 1.007825 - 4.002603) "u" med = 0.028697 "u" $
  $ Q = 0.028697 times 931.494 "MeV" med approx 26.7 "MeV" $
  です。割合は$0.028697 slash 4.0313 approx 0.0071$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　出るエネルギーは
  $ 0.1 times 0.0071 times M c^2 = 7.1 times 10^(-4) times 4.18 times 10^30 times (2.998 times 10^8)^2 "J" med approx 2.7 times 10^44 "J" $
  です。#box[$1.88 times 10^28$~W]で割ると約#box[$1.4 times 10^16$~s]、つまり約$4.5 times 10^8$~年です。質量は太陽の2.1~倍でも、光度が49~倍なので、寿命は太陽の約20#sym.wj;分の1です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　pp連鎖は$1.01^4 approx 1.04$で約4%、CNOサイクルは$1.01^20 approx 1.22$で約22%増えます。中心の温度が上がって反応が速くなると、出るエネルギーが光で出ていく分より多くなり、星の全エネルギー$E$が増えます。ビリアル定理では$E = -U$なので、内部エネルギー$U$が減り、星は膨らんで温度が下がります。すると反応は遅くなります。逆に温度が下がると、星は縮んで熱くなります。こうして、反応の速さが光度とつり合う温度に保たれます。
  ]
]

#pagebreak(weak:true)
#answer("out5", [5], kind: [到達テスト], aim: [主系列の寿命から星団の年齢を、白色矮星の電子のフェルミ運動量から縮退圧の性質を、中性子星の密度と重力赤方偏移を見積もれること。], back: [#box[第6節]ステップ3と#box[第7節]ステップ1・2・4、確認問題7.2])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$t approx 10^10 med "年" med times 3^(-2.5) approx 10^10 med "年" med times 0.064 approx 6.4 times 10^8$~年です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　平均の密度と電子の数の密度は
  $ overline(rho) = (3 times 0.6 times 1.989 times 10^30) / (4 pi (9.0 times 10^6)^3) space "kg/m"^3 med approx 3.9 times 10^8 space "kg/m"^3 $
  $ n_e = overline(rho) / (2 times 1.661 times 10^(-27) "kg") approx 1.2 times 10^35 space "m"^(-3) $
  です。$(3 pi^2 n_e)^(1 slash 3) approx 1.52 times 10^12 space "m"^(-1)$なので、$p_"F" = ℏ (3 pi^2 n_e)^(1 slash 3) approx 1.6 times 10^(-22)$~#box[kg·m/s]で、$m_e c approx 2.7 times 10^(-22)$~#box[kg·m/s]の約0.6~倍です。質量を足すと、縮退圧で支えるために白色矮星は小さく、密度は高くなり（白色矮星は重いほど小さい）、電子の運動は相対論的になります。

  相対論的な縮退圧$P prop rho^(4 slash 3)$では、半径によらない質量の上限（チャンドラセカール限界、約$1.4 M_dot.o$）があり、それをこえると支えきれずにつぶれます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　平均の密度は
  $ overline(rho) = (3 times 1.4 times 1.989 times 10^30) / (4 pi (1.2 times 10^4)^3) space "kg/m"^3 med approx 3.8 times 10^17 space "kg/m"^3 $
  で、原子核の密度の約1.7~倍です。また
  $ (G M) / (R c^2) = (6.674 times 10^(-11) times 2.78 times 10^30) / (1.2 times 10^4 times (2.998 times 10^8)^2) approx 0.17 $
  です。重力赤方偏移で、遠くで受けとる振動数は#box[$sqrt(1 - 2 G M slash (R c^2)) = sqrt(1 - 0.34) approx 0.81$~倍]になります。
  ]
]

#pagebreak(weak:true)
#answer("out6", [6], kind: [到達テスト], aim: [シュヴァルツシルト半径と降着で出るエネルギーの割合を求め、エディントン光度から落ち込む質量と円盤の温度を見積もれること。], back: [#box[第8節]ステップ1〜4と#box[第45巻第9節]の放射の法則])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　#box[$r_"s" = 2 G M slash c^2 = 2.95 "km" med times 10 = 29.5$~km]です。半径$r$の円軌道の全エネルギーは$-G M m slash (2 r)$なので、$r = 3 r_"s" = 6 G M slash c^2$まで落ちたガスが出すエネルギーは
  $ (G M m) / (2 r) = (G M m) / (12 G M slash c^2) = (m c^2) / 12 approx 0.083 m c^2 $
  で、約8%です。水素の核融合の0.0071の約12~倍です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$L_"Edd" = 1.26 times 10^31 "W" med times 10^8 = 1.26 times 10^39$~Wです。$L = 0.1 dot(M) c^2$から
  $ dot(M) = L / (0.1 c^2) = (1.26 times 10^39) / (0.1 times (2.998 times 10^8)^2) "kg/s" med approx 1.4 times 10^23 "kg/s" $
  です。1~年では#box[$1.4 times 10^23 times 3.156 times 10^7$~kg] #box[$approx 4.4 times 10^30$~kg]で、約$2.2 M_dot.o$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　光度は#box[$0.1 times 1.26 times 10^37$~W] #box[$= 1.26 times 10^36$~W]、内側の端は、#box[$r_"s" = 2.95 times 10^9$~m]の3~倍の約#box[$8.86 times 10^9$~m]です。両面の面積$2 pi r_"in"^2$から出るとして
  $ T approx (L / (2 pi r_"in"^2 sigma))^(1 slash 4) = ((1.26 times 10^36) / (2 pi (8.86 times 10^9)^2 times 5.670 times 10^(-8)))^(1 slash 4) "K" med approx 4.6 times 10^5 "K" $
  です。紫外線から弱いX線で光ります。
  ]
]

#pagebreak(weak:true)
#answer("out7", [7], kind: [到達テスト], aim: [ハッブルの法則で速さと赤方偏移を求め、背景放射の温度と光子の密度の変わり方と再結合を説明し、中性子の崩壊からヘリウムの割合を求められること。], back: [#box[第9節]ステップ1、#box[第10節]ステップ2〜4、#box[第11節]ステップ3・5])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　ハッブルの法則と、近くの銀河の$v = c z$から
  $ v = H_0 D = 70 times 200 "km/s" med = 1.4 times 10^4 "km/s", quad z approx v / c = (1.4 times 10^4) / (3.0 times 10^5) approx 0.047 $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　温度は$1 + z$に比例するので#box[$T = 2.725 times 1101$~K] #box[$approx 3.0 times 10^3$~K]です。光子の数の密度は$a^(-3)$、つまり$(1 + z)^3$に比例するので
  $ n_gamma = 4.1 times 10^8 times 1101^3 space "m"^(-3) med approx 5.5 times 10^17 space "m"^(-3) $
  です。これより熱いころは、水素が電離していて、自由な電子が光をトムソン散乱でくり返し曲げるので、宇宙は光に対して不透明でした。

  約3000~Kまで冷えると、陽子と電子が結びついて中性の水素原子になり（再結合）、散乱する自由な電子がほとんどなくなるので、光はまっすぐ進めるようになりました。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　凍りついたときの中性子の割合は$X_n = (1 slash 5) slash (1 + 1 slash 5) = 1 slash 6$です。200~sの間に#box[$ee^(-200 slash 880) approx 0.797$~倍]に減るので、$X_n approx 0.133$です。中性子はすべてヘリウム4に入るので、$Y = 2 X_n approx 0.27$です。
  ]
]

#pagebreak(weak:true)
#answer("out8", [8], kind: [到達テスト], aim: [回転曲線から銀河の質量と見えない質量の割合を求め、加速に負の圧力が必要なことを示し、暗黒エネルギーを含む宇宙の年齢を求められること。], back: [#box[第12節]ステップ1・2・4〜6と#box[第9節]ステップ4のハッブル時間])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$M = v^2 r slash G$なので
  $ M = ((2.2 times 10^5)^2 times 15 times 3.086 times 10^19) / (6.674 times 10^(-11)) "kg" med approx 3.4 times 10^41 "kg" med approx 1.7 times 10^11 M_dot.o $
  です。見えない質量は$1.7 times 10^11 - 0.5 times 10^11 = 1.2 times 10^11 M_dot.o$で、約7#sym.wj;割です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$dot.double(a) slash a = -(4 pi G slash 3)(rho + 3 p slash c^2)$なので、$dot.double(a) > 0$には$rho + 3 p slash c^2 < 0$、つまり$p < -rho c^2 slash 3$が必要です。密度の変わり方の式$dot(rho) + 3 (dot(a) slash a)(rho + p slash c^2) = 0$で$dot(rho) = 0$とおくと、膨張している（$dot(a) eq.not 0$）ので$p = -rho c^2$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$sqrt(0.7) approx 0.837$、#h(1.2pt)$sqrt(0.7 slash 0.3) approx 1.528$なので
  $ op("arsinh") 1.528 = ln (1.528 + sqrt(1 + 2.333)) approx ln 3.354 approx 1.210 $
  です。よって
  $ H_0 t_0 = 2 / (3 times 0.837) times 1.210 approx 0.964 $
  です。1~Mpc #box[$= 3.086 times 10^19$~km]なので
  $ 1 / H_0 = (3.086 times 10^19) / 70 "s" med approx 4.41 times 10^17 "s" med approx 1.40 times 10^10 med "年" $
  です。したがって、宇宙の年齢は$t_0 approx 0.964 times 1.40 times 10^10$~年$approx 1.35 times 10^10$~年です（#box[第12節]の約138#sym.wj;億年は、宇宙背景放射から求めた$H_0 approx 67.7$~#box[km/s/Mpc]と$Omega_"m" = 0.31$を使った値です）。

  物質だけの平らな宇宙の$2 slash (3 H_0) approx 9.3 times 10^9$~年より長くなります。同じ$H_0$でくらべると、暗黒エネルギーがある宇宙の昔の膨張は、どの大きさのときも物質だけの宇宙より遅く、今の大きさまで広がるのに長い時間がかかったからです。
  ]
]
