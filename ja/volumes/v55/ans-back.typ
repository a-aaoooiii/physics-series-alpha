#import "/template/physics.typ": *

#ans-chapter([到達テストの解答])

#answer("out1", [1], kind: [到達テスト], aim: [電子の速さから微細構造の大きさを見積もり、相対論の補正を1#sym.wj;次の摂動で計算し、準位が$n$と$j$で決まることを使えること。], back: [#box[第1節]ステップ1・4・9と確認問題1.3])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$m_e v^2 slash 2 = 13.6$~eVから
  $ v / c = sqrt((2 times 13.6) / (511 times 10^3)) approx 7.3 times 10^(-3) approx alpha $
  です。相対論の補正は$(v slash c)^2 approx alpha^2 approx 5 times 10^(-5)$ほどの割合で、スピン軌道相互作用も同じ大きさです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　固有状態$psi$に$hat(p)^2$を1回作用させ、その結果のノルムの2乗を取ります。$chevron.l hat(p)^4 chevron.r = 4 m_e^2 chevron.l (E-V)^2 chevron.r$なので、1次の補正は
  $ -(4 m_e^2) / (8 m_e^3 c^2) chevron.l (E - V)^2 chevron.r = -(chevron.l (E - V)^2 chevron.r) / (2 m_e c^2) $
  です。$E = -E_"R"$、$chevron.l V chevron.r = -2 E_"R"$、$chevron.l V^2 chevron.r = 4 E_"R"^2 a_0^2 chevron.l 1 slash r^2 chevron.r = 8 E_"R"^2$から
  $ chevron.l (E - V)^2 chevron.r = E^2 - 2 E chevron.l V chevron.r + chevron.l V^2 chevron.r = (1 - 4 + 8) E_"R"^2 = 5 E_"R"^2 $
  なので、1#sym.wj;次の値は$-5 E_"R"^2 slash (2 m_e c^2) = -5 times 13.6^2 slash (2 times 511 times 10^3) "eV" med approx -9.0 times 10^(-4)$~eVです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$E_2 = -3.40$~eVで、$j = 3 slash 2$では$n slash (j + 1 slash 2) = 1$、$j = 1 slash 2$では2なので
  $ E_(2, 3 slash 2) - E_(2, 1 slash 2) = E_2 alpha^2 / 4 (1 - 2) = (3.40 times (7.297 times 10^(-3))^2) / 4 "eV" med approx 4.53 times 10^(-5) "eV" $
  で、約45~μeV、振動数で$Delta E slash h approx 10.9$~GHzです。補正後の式には$n$と$j$だけが残るので、$2"s"_(1 slash 2)$と$2"p"_(1 slash 2)$は同じエネルギーです。$l >= 1$では2つの補正の$l$に依存する部分が打ち消し合います。2sではスピン軌道相互作用が消え、#box[第1節]の深追い注意で扱ったダーウィン項が加わります。
  ]
]

#pagebreak(weak:true)
#answer("out2", [2], kind: [到達テスト], aim: [原子核の磁気モーメントの小ささを質量の比で説明し、接触相互作用がs状態だけにある理由を述べ、$F$の準位から21~cmの線を求められること。], back: [#box[第2節]ステップ4〜7と確認問題2.2])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$mu_"N" slash mu_"B" = m_e slash m_p approx 1 slash 1836 approx 5.4 times 10^(-4)$です。原子核の磁気モーメントは、電子の1000分の1ほど（陽子の約$2.79 mu_"N"$でも約660分の1）なので、それとの相互作用も、電子のスピンと軌道の相互作用（微細構造）よりずっと小さくなります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　原子核の外の双極子の磁場は、向きについて平均すると0なので、球対称なs状態のエネルギーは変わりません（#box[第2節]ステップ3）。原子核を半径$R$の一様に磁化した球とみると、磁化は$bold(M) = bold(mu)_I slash (4 pi R^3 slash 3)$、中の磁場は$(2 slash 3) mu_0 bold(M)$です。電子が中にいる確率$abs(psi(0))^2 times 4 pi R^3 slash 3$をかけると、電子が感じる平均の磁場は$(2 mu_0 slash 3) abs(psi(0))^2 bold(mu)_I$で、$R$によらず$abs(psi(0))^2$に比例します。p状態などの$l >= 1$の波動関数は原子核の位置で0なので、この項は出ません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$hat(bold(I)) dot hat(bold(S)) = (ℏ^2 slash 2)(F (F + 1) - 3 slash 4 - 3 slash 4)$なので、$F = 1$で$A ℏ^2 slash 4$、$F = 0$で$-3 A ℏ^2 slash 4$で、差は$A ℏ^2$です。振動数と波長は
  $ nu = (5.88 times 10^(-6) times 1.602 times 10^(-19)) / (6.626 times 10^(-34)) "Hz" med approx 1.42 times 10^9 "Hz", quad lambda = c / nu approx 0.211 "m" $
  で、21~cmの電波です。
  ]
]

#pagebreak(weak:true)
#set text(size:11pt)
#set par(leading:1.26em)
#answer("out3", [3], kind: [到達テスト], aim: [量子欠損を求めて中心力場の入りこみで説明し、K#sub[α]線を見積もって遮蔽を説明し、排他原理で項の状態を数えられること。], back: [#box[第3節]ステップ3・5・6と確認問題3.3])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$4.34 = 13.6 slash (4 - delta_"s")^2$から$4 - delta_"s" = sqrt(13.6 slash 4.34) approx 1.77$で、$delta_"s" approx 2.23$です。$l$の小さい軌道ほど遠心力ポテンシャルが小さく、内側の閉じた殻の中まで入りこみます。そこでは遮蔽が弱く、原子核の大きな電荷を感じるので、エネルギーが水素の式より下がり、量子欠損が大きくなります。$l$が大きいと内側に入りこまず、量子欠損は小さくなります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$E approx (3 slash 4)(Z - 1)^2 E_"R" = 0.75 times 25^2 times 13.6 "eV" med approx 6.4$~keVです。K#sub[α]はL殻の電子がK殻の空いた席へ落ちる遷移で、そのときK殻には電子が1~つ残っています。L殻の電子から見ると、その電子が原子核の電荷を1~つ分さえぎるので、$Z - 1$が入ります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　2pの軌道は$m_l$が3~つでスピンが2~つなので、1~つの電子がとれる状態は6~つです。2~つの電子が同じ状態に入らない組み合わせは$binom(6, 2) = 15$~通りです。$""^1"D"$は$(2 L + 1)(2 S + 1) = 5$、$""^3"P"$は$3 times 3 = 9$、$""^1"S"$は1で、和は15です。
  ]
]

#pagebreak(weak:true)
#set text(size:10.5pt)
#set par(leading:1.05em)
#answer("out4", [4], kind: [到達テスト], aim: [質量の比からエネルギーの階層を説明してボルン-オッペンハイマー近似を使い、分子軌道のエネルギーを計算し、共有結合を1~重項と交換で説明できること。], back: [#box[第4節]ステップ3〜7と確認問題4.2])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　電子のエネルギーは$ℏ^2 slash (m_e a_0^2)$ほどです。原子核の振動は、同じ大きさのばねの強さ$k approx (ℏ^2 slash (m_e a_0^2)) slash a_0^2$で質量$M$がゆれるので、$ℏ sqrt(k slash M)$が$sqrt(m_e slash M)$~倍になります。回転は$ℏ^2 slash (M a_0^2)$で$m_e slash M$~倍です。原子核はゆっくり動くので、電子は原子核の位置ごとにいちばん低い状態に追いつき、原子核を止めて電子の問題を解けます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$R = 2.5$では$ee^(-2.5) approx 0.0821$、$ee^(-5) approx 0.00674$で
  $ S approx 0.458, quad J approx -0.391, quad K approx -0.287 $
  です。$1 slash R = 0.4$なので
  $ U_+ = 0.4 + (-0.678) / 1.458 approx -0.065, quad U_- = 0.4 + (-0.103) / 0.542 approx 0.209 $
  で、$U_+ approx -1.76$~eV、$U_- approx +5.70$~eVです。$U_+$は離れた水素原子と陽子より低いので結合性で、$U_-$は高いので反結合性です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　同じ軌道に2~つの電子が入るので、排他原理から、スピンは反平行の1~重項（反対称）です。空間の波動関数が対称な状態では、2~つの電子が原子核のあいだに集まれて、エネルギーが下がります。スピンが平行（3~重項）だと空間の波動関数は反対称で、電子は原子核のあいだにいにくくなります。この空間の対称性のちがいによるエネルギーの差が交換の効果で、1~重項のほうが低いので共有結合ができます。
  ]
]

#pagebreak(weak:true)
#answer("out5", [5], kind: [到達テスト], aim: [回転スペクトルから結合の長さを求め、振動回転スペクトルの線の並びを選択則で説明し、指標で振動を分類して赤外線を吸う振動を見分けられること。], back: [#box[第5節]ステップ1・3・5〜7と確認問題5.3])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$tilde(B) = 10.59$~cm#super[−1]#h(3pt)$= 1059$~m#super[−1]なので
  $ I = ℏ / (4 pi c tilde(B)) = (1.055 times 10^(-34)) / (4 pi times 2.998 times 10^8 times 1059) space "kg·m"^2 med approx 2.64 times 10^(-47) space "kg·m"^2 $
  です。換算質量と結合の長さは
  $ mu = 0.9796 times 1.6605 times 10^(-27) "kg" med approx 1.627 times 10^(-27) "kg", quad R = sqrt(I / mu) approx 0.128 "nm" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　振動の量子数が1変わるとき、回転の量子数も$Delta J = plus.minus 1$だけ変わらなければなりません（電子が分子の軸のまわりの角運動量をもたない、ふつうの2~原子分子では、$Delta J = 0$は許されません）。$Delta J = +1$の線（R枝）は振動の波数より高く、$Delta J = -1$の線（P枝）は低い側に並ぶので、振動の波数のところには線がありません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$m_1 = (8 - 2 + 0) slash 6 = 1$、$m_2 = (8 - 2 - 0) slash 6 = 1$、$m_3 = (16 + 2 + 0) slash 6 = 3$となるので、$Gamma_1 + Gamma_2 + 3 Gamma_3$です。並進の$Gamma_3$と回転の$Gamma_2$を除くと、振動は$Gamma_1 + 2 Gamma_3$です。赤外線を吸うのは、双極子$(x, y)$と同じ$Gamma_3$の2~つ（それぞれ2重に縮退）で、$Gamma_1$は吸いません。
  ]
]

#pagebreak(weak:true)
#answer("out6", [6], kind: [到達テスト], aim: [回転波近似の意味を説明し、離調のあるラビ振動を計算し、アインシュタインの関係を導いて、寿命と行き先の割合、放出の強さの比を求められること。], back: [#box[第6節]ステップ4〜6のラビ振動と#box[第7節]ステップ2・3・6の放出の速さ])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　係数の方程式に出る$ee^(plus.minus ii (omega_0 - omega) t)$と$ee^(plus.minus ii (omega_0 + omega) t)$のうち、角振動数$omega_0 + omega approx 2 omega_0$で速く振動する項を落とします。係数が変わる速さ（$Omega$と離調）が$omega_0$よりずっと小さいとき、速い項は平均して0になるので、よい近似です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$Omega = pi slash (50 "ns")$です。$delta = Omega$では、いちばん大きな値は$Omega^2 slash (Omega^2 + delta^2) = 1 slash 2$です。最初に最大になるのは$sqrt(2) Omega t slash 2 = pi slash 2$のときで
  $ t = pi / (sqrt(2) Omega) = (50 "ns") / sqrt(2) approx 35 "ns" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$x = ℏ omega slash (k_"B" T)$とします。$g_1 = g_2$なので、熱平衡で$N_2 slash N_1 = ee^(-x)$です。つり合いの式$B_(12) u N_1 = (A_(21) + B_(21) u) N_2$から
  $ u = (A_(21) slash B_(21)) / ((B_(12) slash B_(21)) ee^x - 1) $
  です。これがプランク分布
  $ u = (ℏ omega^3) / (pi^2 c^3) 1 / (ee^x - 1) $
  とすべての温度で一致するには、$x -> 0$で限りなく大きくなるために$B_(12) = B_(21)$が必要で、そのとき分子をくらべて$A_(21) slash B_(21) = ℏ omega^3 slash (pi^2 c^3)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　寿命は$1 slash (6.0 times 10^7 + 2.0 times 10^7) "s" med = 12.5$~ns、aへ移る割合は$6.0 slash 8.0 = 0.75$です。10~GHz、300~Kでは$x = h nu slash (k_"B" T) approx 1.6 times 10^(-3)$で、誘導放出と自然放出の比は$chevron.l n chevron.r = 1 slash (ee^x - 1) approx 6 times 10^2$なので、誘導放出のほうがずっと強くなります。
  ]
]

#pagebreak(weak:true)
#answer("out7", [7], kind: [到達テスト], aim: [断面積と反転分布から利得を求め、発振のしきいと4~準位の利点を説明し、ドップラー幅と自然幅を求めて広がりの種類を区別できること。], back: [#box[第8節]ステップ3〜6の発振条件と#box[第9節]ステップ1・4の線幅])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$gamma = sigma Delta N = 2.8 times 10^(-23) times 1.0 times 10^(23) space "m"^(-1) med = 2.8 space "m"^(-1)$で、$ee^(2.8 times 0.10) = ee^(0.28) approx 1.32$~倍です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　しきいの利得と、必要な反転分布は
  $ gamma_"th" = 1 / (2 times 0.10) ln 1 / (1.0 times 0.90) space "m"^(-1) med approx 0.53 space "m"^(-1), quad gamma_"th" / sigma approx 1.9 times 10^(22) space "m"^(-3) $
  です。4~準位では、レーザーの遷移の下の準位がすぐ空になるので、上の準位に少し原子をためるだけで反転分布になり、しきいが低くなります。3~準位では、原子の半分以上をくみ上げなければなりません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$nu_0 = c slash lambda approx 2.83 times 10^(13)$~Hzです。また、\
  $m c^2 = 44 times 1.6605 times 10^(-27) times (2.998 times 10^8)^2$~J#h(3pt)$approx 6.567 times 10^(-9)$~J、\
  $k_"B" T = 1.381 times 10^(-23) times 400$~J#h(3pt)$approx 5.524 times 10^(-21)$~Jなので、\
  $k_"B" T slash (m c^2) approx 8.41 times 10^(-13)$で
  $ (Delta nu)_"D" = 2.83 times 10^(13) "Hz" med times sqrt(8 ln 2 times 8.41 times 10^(-13)) approx 6.1 times 10^7 "Hz" $
  です。モードの間隔は$c slash (2 L) approx 150$~MHzで、61~MHzの幅には多くても1~つしか入らないので、発振できる縦モードは多くても1~つです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$Gamma = 1 slash (10 "ns") + 1 slash (5.0 "ns") = 3.0 times 10^8$~s#super[−1]で、$Gamma slash (2 pi) approx 48$~MHzです。均一な広がりは自然幅です。どの原子も同じ幅のローレンツ型の線で光を吸ったり出したりするので、線の中の1~つの振動数の光が、すべての原子にはたらきます。ドップラー幅は、速さのちがう原子がちがう振動数で吸う不均一な広がりです。
  ]
]

#pagebreak(weak:true)
#answer("out8", [8], kind: [到達テスト], aim: [光の運動量から原子を止める距離を見積もり、ドップラー冷却の摩擦力の理由とドップラー限界を求め、光のモードの量子化と光子統計を説明できること。], back: [#box[第10節]ステップ3〜6の冷却と#box[第11節]ステップ3〜5の光子統計])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$m = 87 times 1.6605 times 10^(-27) "kg" med approx 1.445 times 10^(-25)$~kg、$h slash lambda approx 8.49 times 10^(-28)$~#box[kg·m/s]なので、はね返りの速さは$h slash (m lambda) approx 5.9$~mm/sです。いちばん大きな減速は
  $ a_"max" = (ℏ k Gamma) / (2 m) = (8.49 times 10^(-28) times 3.81 times 10^7) / (2 times 1.445 times 10^(-25)) space "m/s"^2 med approx 1.12 times 10^5 space "m/s"^2 $
  で、止まるまでの距離は$300^2 slash (2 times 1.12 times 10^5) "m" med approx 0.40$~mです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　動いている原子には、向かってくる光の振動数が高く（共鳴に近く）見え、同じ向きに進む光の振動数は低く（共鳴から遠く）見えます。共鳴より低い振動数の光では、向かってくる光をよく吸うので、動きと逆向きの力を受けます。その差は、速さが小さいとき速さに比例します。高い振動数では、同じ向きに進む光をよく吸うので、力が動きと同じ向きになり、原子は速くなります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$y = abs(delta) slash Gamma$とすると$1 slash y + 4 y$は$y = 1 slash 2$で最小の4なので、最小の値は$k_"B" T = ℏ Gamma slash 2$です。ルビジウムでは
  $ T_"D" = (ℏ Gamma) / (2 k_"B") = (1.055 times 10^(-34) times 3.81 times 10^7) / (2 times 1.381 times 10^(-23)) "K" med approx 1.5 times 10^(-4) "K" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　共振器の1~つのモードの電場と磁場は、マクスウェル方程式から単振動し、エネルギーは$(p^2 + omega^2 q^2) slash 2$の形の、質量1の調和振動子と同じになります。これを量子化すると、エネルギーは$(n + 1 slash 2) ℏ omega$で、$n$が光子の数です。コヒーレント状態（ポアソン分布）では$P(0) = ee^(-3) approx 0.050$、分散は3です。熱の光では$P(0) = 1 slash (1 + 3) = 0.25$、分散は$3 + 3^2 = 12$です。$g^((2))$は、コヒーレント状態で1（光子はでたらめに来る）、熱の光で2（かたまって来る）です。
  ]
]
