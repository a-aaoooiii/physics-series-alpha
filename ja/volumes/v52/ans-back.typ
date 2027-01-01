#import "/template/physics.typ": *

#ans-chapter([到達テストの解答])

#answer("out1", [1], kind: [到達テスト], aim: [基本並進ベクトルで格子点を書き、単位胞の原子の数から密度を求め、回転行列のトレースで許されない回転の対称性を示せること。], back: [#box[第1節]ステップ5・6の立方格子と回転、#study-ref("read-1")[解説例「銅の密度」]])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$bold(a)_2 + bold(a)_3 = (a slash 2)(2, 0, 0) = a (1, 0, 0)$、$bold(a)_1 + bold(a)_2 + bold(a)_3 = (a slash 2)(1, 1, 1)$です。どちらも整数（1）の係数で書けるので、格子点です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　体心立方の立方体1~つには、原子が2~つあります。密度は
  $ rho = (2 times 0.18384 "kg/mol") / (6.022 times 10^23 space "mol"^(-1) med times (0.3165 times 10^(-9) "m")^3) approx 1.93 times 10^4 space "kg/m"^3 $
  で、$19.3$~#box[g/cm³]です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　回転は格子点を格子点に移すので、基本並進ベクトルを基底にした回転の行列は、成分が整数で、トレースも整数です。トレースは基底によらないので、直交座標で書いた$1 + 2 cos theta$と同じです。$theta = 45 degree$では$1 + 2 cos 45 degree = 1 + sqrt(2) approx 2.414$で整数ではないので、$45 degree$の回転で重なる格子はありません。
  ]
]

#pagebreak(weak:true)
#answer("out2", [2], kind: [到達テスト], aim: [2~次元の逆格子を作り、逆格子ベクトルの大きさから格子面の間隔を求め、周期的な点の列のフーリエ係数から反射の強さを考えられること。], back: [#box[第2節]ステップ2〜4、#study-ref("read-2")[解説例「ぼやけた原子の1~次元の列」]])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$bold(b)_1 = (p, q)$とおくと、2~つの条件
  $ bold(a)_1 dot bold(b)_1 = a p = 2 pi, quad bold(a)_2 dot bold(b)_1 = a (p / 2 + (sqrt(3) q) / 2) = 0 $
  から、$p = 2 pi slash a$、$q = -2 pi slash (sqrt(3) a)$です。同じように
  $ bold(b)_1 = (2 pi) / a (1, -1 / sqrt(3)), quad bold(b)_2 = (2 pi) / a (0, 2 / sqrt(3)) $
  です。大きさはどちらも$(2 pi slash a) sqrt(4 slash 3) = 4 pi slash (sqrt(3) a)$です。$bold(b)_1 dot bold(b)_2 = -(2 pi slash a)^2 times 2 slash 3$なので、$cos phi = (-2 slash 3) slash (4 slash 3) = -1 slash 2$で、なす角は$120 degree$です。逆格子も三角格子です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　間隔$d = 2 pi slash abs(bold(G))$がいちばん広いのは、いちばん短い逆格子ベクトル（大きさ$4 pi slash (sqrt(3) a)$）の組で、$d = sqrt(3) a slash 2$です。原子の列（線）どうしの間隔です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　単位胞$-a slash 2 < x < a slash 2$には$delta(x)$だけがあるので
  $ n_G = 1 / a integral_(-a slash 2)^(a slash 2) delta(x) ee^(-ii G x) dif x = 1 / a $
  で、すべての$G$で同じです。散乱の振幅は$n_G$に比例するので、点で散乱するX線のすべての反射は同じ強さです。

  実際の原子は電子が広がっているので、#h(1.2pt)$abs(G)$の大きな反射ほど弱くなります（#box[第2節]の#study-ref("read-2")[解説例「ぼやけた原子の1~次元の列」]）。
  ]
]

#pagebreak(weak:true)
#answer("out3", [3], kind: [到達テスト], aim: [体心立方格子で現れる反射を選んでブラッグ条件で角を求め、構造因子で反射の強さを判断し、エヴァルトの作図で反射の起こりにくさを説明できること。], back: [#box[第3節]ステップ2〜5の回折条件と構造因子、#study-ref("read-3")[解説例「銅の回折の角」]])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　立方体の中心の原子には頂点の原子に対して$(-1)^(h+k+l)$の位相因子が付きます。和が奇数なら打ち消し合うので、最初の候補$(1 0 0)$は消えます。

  反射角は$sin theta=lambda sqrt(h^2+k^2+l^2) slash (2a)$で決まります。平方和が2の$(1 1 0)$は残り、3の$(1 1 1)$は消え、4の$(2 0 0)$は残ります。$(1 1 0)$では$d=a slash sqrt(2) approx 0.203$~nmなので
  $ sin theta = 0.154 / (2 times 0.203) = 0.379, quad theta = 22.3 degree, quad 2 theta = 44.6 degree $
  です。$(2 0 0)$では$d = a slash 2 = 0.1435$~nm、$sin theta = 0.537$、$theta = 32.5 degree$、$2 theta = 64.9 degree$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$S = f_"Cs" + f_"Cl" ee^(-ii pi (h + k + l))$なので、$(1 0 0)$では$f_"Cs" - f_"Cl"$、$(1 1 0)$では$f_"Cs" + f_"Cl"$です。CsとClは電子の数がちがい、原子散乱因子が等しくないので、$(1 0 0)$は打ち消し合っても0にはならず、弱い反射として残ります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　エヴァルトの作図では、入射の波数の始点を中心とする半径$k$の球の上に、原点以外の逆格子点が乗ったときだけ反射が起きます。逆格子点はとびとびなので、向きと波長を決めると、ふつうはどの点も球の上に乗りません。反射を見るには、結晶を回すか、いろいろな波長のX線を使うか、いろいろな向きの小さな結晶の集まり（粉末）を使います。
  ]
]

#pagebreak(weak:true)
#answer("out4", [4], kind: [到達テスト], aim: [2~次元のブリルアンゾーンをブラッグ面から作って面積を確かめ、ゾーンの中の波数の数を数え、ゾーンの境目とブラッグ反射を結びつけられること。], back: [#box[第4節]ステップ2〜5のブラッグ面と波数の数え方])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　原点にいちばん近い逆格子点は、#h(1.2pt)$plus.minus bold(b)_1$、#h(1.2pt)$plus.minus bold(b)_2$、#h(1.2pt)$plus.minus (bold(b)_1 + bold(b)_2)$の6~つで、なす角が$120 degree$なので$abs(bold(b)_1 + bold(b)_2) = abs(bold(b)_1)$です。6~つの垂直二等分線は、原点から同じ距離$r = abs(bold(b)) slash 2 = 2 pi slash (sqrt(3) a)$にあり、$60 degree$ずつ回った向きなので、正六角形を作ります。次に近い点（大きさ$sqrt(3) abs(bold(b))$）の二等分線は距離$2 pi slash a$で、六角形の頂点（距離$4 pi slash (3 a)$）より遠いので、六角形を切りません。面積は、底辺$2 r slash sqrt(3)$、高さ$r$の正三角形6~つ分で
  $ 2 sqrt(3) r^2 = 2 sqrt(3) times (4 pi^2) / (3 a^2) = (8 pi^2) / (sqrt(3) a^2) $
  です。$V_"c" = abs(bold(a)_1 times bold(a)_2) = sqrt(3) a^2 slash 2$なので$(2 pi)^2 slash V_"c" = 8 pi^2 slash (sqrt(3) a^2)$で、一致します。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　周期境界条件では、ゾーンの体積$(2 pi)^3 slash V_"c"$を1つの波数が占める体積$(2 pi)^3 slash V$で割ります。結果は$V slash V_"c"$で、基本の単位胞の数です。銅では各胞に原子が1つあるので、原子数を求めれば十分です。
  $ 1.0 space "mm"^3 med =1.0 times 10^(-9) space "m"^3 $
  ですから、波数の数は$8.50 times 10^28 times 1.0 times 10^(-9)=8.50 times 10^19$~個です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$2 pi slash a$を引いて、$0.4 pi slash a$です。境目の$k = pi slash a$と、逆格子ベクトル$G = -2 pi slash a$では、次のとおりで、ブラッグ反射の条件$2 k G + G^2 = 0$を満たします。
  $ abs(k + G) = abs(-pi / a) = abs(k) $
  ]
]

#pagebreak(weak:true)
#answer("out5", [5], kind: [到達テスト], aim: [音速と原子の間隔から振動の最大の振動数を見積もり、2~種類の原子の列の枝とすき間を求め、単位胞の原子の数から枝の数を数えられること。], back: [#box[第5節]ステップ2・5・6の音速と振動の枝])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　原子の質量を$M$、ばね定数を$C$とします。長波長での傾きは$v=a sqrt(C slash M)$、境目では正弦の絶対値が1になるので$omega_"max"=2 sqrt(C slash M)$です。共通の因子を消すと
  $ omega_"max"=frac(2v,a)=frac(2 times 5.0 times 10^3,0.25 times 10^(-9)) "rad/s" med =4.0 times 10^13 "rad/s" $
  です。1~周期で位相が$2pi$進むので、振動数は$omega_"max" slash (2pi) approx 6.4 times 10^12$~Hzです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　#box[第5節]ステップ5の値に$M_1 = 3 m$、$M_2 = m$を入れます。$k = 0$では、音響モードが0、光学モードが
  $ sqrt(2 C (1 / (3 m) + 1 / m)) = sqrt(8 / 3) sqrt(C / m) approx 1.63 sqrt(C / m) $
  です。$k = pi slash a$では、音響モードが$sqrt(2 C slash (3 m))$、光学モードが$sqrt(2 C slash m)$で、すき間は
  $ 0.82 sqrt(C / m) < omega < 1.41 sqrt(C / m) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　基本の単位胞に原子が$p$~個あれば、変位の成分は合計$3p$~個です。全体の並進に対応する音響モードが3~本、残る$3p-3$~本が光学モードです。

  ヒ化ガリウムは$p = 2$で、音響モード3~本、光学モード3~本です。チタン酸ストロンチウムは$p = 5$で、枝は15~本、音響モード3~本、光学モード12~本です。
  ]
]

#pagebreak(weak:true)
#answer("out6", [6], kind: [到達テスト], aim: [フォノンの数の状態を生成演算子で書いて規格化し、温度によるフォノンの数の変化を計算し、中性子の散乱からフォノンのエネルギーと波数を読みとれること。], back: [#box[第6節]ステップ4〜6の生成演算子と散乱、#study-ref("read-6")[解説例「中性子でフォノンを見る」]])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$(hat(a)_k^dagger)^2 |0 chevron.r = sqrt(2) |2 chevron.r$なので、規格化した状態は
  $ 1 / sqrt(2) (hat(a)_k^dagger)^2 hat(a)_(k')^dagger |0 chevron.r $
  です。エネルギーは、零点エネルギーより$2 ℏ omega_k + ℏ omega_(k')$だけ高くなります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　77~Kでは$k_"B" T = 6.64$~meVです。$x = 31 slash 6.64 = 4.67$なので
  $ chevron.l n chevron.r = 1 / (ee^(4.67) - 1) approx 0.0095 $
  で、300~Kの約45分の1です。ほとんどの振動子に、フォノンがありません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　散乱の前のエネルギーは
  $ E_"i" = h^2 / (2 m_"n" lambda^2) = (6.626 times 10^(-34))^2 / (2 times 1.675 times 10^(-27) times (1.5 times 10^(-10))^2) "J" med approx 5.82 times 10^(-21) "J" med = 36.4 "meV" $
  で、後は16.4~meVです。$E prop 1 slash lambda^2$なので、後の波長は次のとおりです。
  $ lambda_"f" = 0.15 "nm" med times sqrt(36.4 / 16.4) approx 0.22 "nm" $
  フォノンの波数は$q = G - Delta k = G + 1.6 pi slash a$で、$G = -2 pi slash a$とすると$q = -0.4 pi slash a$です。
  ]
]

#pagebreak(weak:true)
#answer("out7", [7], kind: [到達テスト], aim: [音速から低温の格子比熱の係数を求めて熱容量の測定と比べ、熱伝導率から平均自由行程を見積もり、熱伝導率の温度による変化を説明できること。], back: [#box[第7節]ステップ3〜6の低温の比熱と平均自由行程])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　単位を#box[s³/m³]として$1 slash v_"L"^3 + 2 slash v_"T"^3 approx 9.27 times 10^(-12) + 1.581 times 10^(-10) = 1.674 times 10^(-10)$です。$(k_"B" slash ℏ)^3 = (1.309 times 10^11)^3 approx 2.243 times 10^33$なので、定理から
  $ C / T^3 = (2 pi^2) / 15 times 1.381 times 10^(-23) times 2.243 times 10^33 times 1.674 times 10^(-10) approx 6.82 "J/(m³·K⁴)" $
  です。1~molあたりは$A = 6.82 times 7.09 times 10^(-6) approx 4.8 times 10^(-5)$~#box[J/(mol·K⁴)]で、熱容量の測定とよく合います。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　次のとおりです。
  $ ell approx (3 kappa) / (C v) = (3 times 60) / (1.7 times 10^6 times 3.9 times 10^3) "m" med approx 2.7 times 10^(-8) "m" med = 27 "nm" $
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　高温では熱容量がほぼ一定で、フォノンの数は$T$に比例します。衝突が増えて平均自由行程が$1 slash T$に比例するため、熱伝導率も$1 slash T$に比例します。

  熱の流れを妨げるウムクラップ過程では、衝突前の波数の和がゾーンを越えます。そのためには波数の大きいフォノンが必要です。温度を下げると、その数が指数関数的に減り、平均自由行程が延びて熱伝導率は急に大きくなります。

  さらに冷やすと、結晶の表面での散乱で平均自由行程がほぼ一定になります。熱伝導率は熱容量と同じく$T^3$に比例して小さくなります。
  ]
]

#pagebreak(weak:true)
#answer("out8", [8], kind: [到達テスト], aim: [マーデルング定数と反発の項から格子エネルギーを求め、レナード-ジョーンズの結晶の式をネオンに当てはめて零点振動の効果を考え、反発の形の影響の小ささを説明できること。], back: [#box[第8節]ステップ3・4・6の結晶のエネルギー、#study-ref("read-9")[解説例「アルゴンの結晶」]])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$alpha = 2 ln 2 approx 1.386$なので、$A slash r_0 = 1.386 times 1.440 slash 0.25$~eV $approx 7.98$~eVです。$n = 9$で
  $ u(r_0) = -A / r_0 (1 - 1 / 9) approx -7.1 "eV" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$R_0 = 1.090 times 0.274$~nm $approx 0.299$~nm、$U_0 slash N = -8.61 times 0.0031$~eV $approx -0.027$~eVです。実測より距離は5%ほど短く、結合は3#sym.wj;割ほど強く見積もっています。ネオンはアルゴンより軽く、井戸も浅い（$epsilon$が3分の1ほど）ので、零点振動のエネルギーが、結合のエネルギーにくらべて大きくなります。その分だけ結合が弱まり、間隔が広がるので、零点振動を入れない見積もりとのずれが、アルゴンより大きくなります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　格子エネルギーは$(A slash r_0)(1 - 1 slash n)$なので、比は次のとおりで、3%ほど大きくなるだけです。
   $ (1 - 1 slash 10) / (1 - 1 slash 7.8) approx 0.900 / 0.872 approx 1.03 $
  つり合いでは反発のエネルギーが$A slash (n r_0)$です。静電エネルギーの大きさの$1 slash n$にすぎないので、指数を変えても格子エネルギーは少ししか変わりません。
  ]
]
