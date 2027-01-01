#import "/template/physics.typ": *

#ans-chapter([到達テストの解答])

#answer("out1", [1], kind: [到達テスト], aim: [自由電子模型でフェルミ面の大きさを、ドルーデ模型で緩和時間と平均自由行程を求め、$omega_"p"$から金属が光を通しはじめる波長を見積もれること。], back: [#box[第1節]ステップ1〜3・5、#study-ref("read-2")[解説例「ナトリウムが紫外線を通す」]])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　フェルミ波数は
  $ k_"F" = (3 pi^2 n)^(1 slash 3) = (3 pi^2 times 2.53 times 10^28 space "m"^(-3))^(1 slash 3) approx 9.08 times 10^9 space "m"^(-1) $
  です。フェルミエネルギーとフェルミ速度は
  $ (ℏ^2 k_"F"^2) / (2 m_e) = 0.0381 space "eV·nm"^2 med times (9.08 space "nm"^(-1))^2 approx 3.1 "eV" $
  $ v_"F" = (ℏ k_"F") / m_e = (1.055 times 10^(-34) times 9.08 times 10^9) / (9.109 times 10^(-31)) "m/s" med approx 1.05 times 10^6 "m/s" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$sigma = n e^2 tau slash m_e$から
  $ tau = (m_e sigma) / (n e^2) = (9.109 times 10^(-31) times 2.1 times 10^7) / (2.53 times 10^28 times (1.602 times 10^(-19))^2) "s" med approx 2.9 times 10^(-14) "s" $
  です。平均自由行程は$ell = v_"F" tau approx 1.05 times 10^6 times 2.9 times 10^(-14)$~m $approx 3.1 times 10^(-8)$~mで、31~nm（原子の間隔の約80~倍）です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$omega_"p"$は
  $ omega_"p" = sqrt((n e^2) / (epsilon_0 m_e)) = sqrt((2.53 times 10^28 times (1.602 times 10^(-19))^2) / (8.854 times 10^(-12) times 9.109 times 10^(-31))) space "s"^(-1) med approx 9.0 times 10^15 space "s"^(-1) $
  です（$omega_"p" tau approx 260 >> 1$）。$omega > omega_"p"$では比誘電率が正になり、光が中へ入れます。その境の波長は$lambda_"p" = 2 pi c slash omega_"p" approx 2.1 times 10^(-7)$~mで、約210~nmより短い紫外線を通します。
  ]
]

#pagebreak(weak:true)
#answer("out2", [2], kind: [到達テスト], aim: [ブロッホ関数が並進の固有関数であることと、波数が逆格子ベクトルだけの任意さをもつことを示し、輪の上の波数の数と空の格子の準位を数えられること。], back: [#box[第2節]ステップ2〜5の並進と#study-ref("read-3")[解説例「空の格子」]])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$hat(T)_a psi(x) = ee^(ii k (x + a)) u(x + a) = ee^(ii k a) ee^(ii k x) u(x) = ee^(ii k a) psi(x)$なので、固有値は$ee^(ii k a)$です。$k' = k + 2 pi slash a$とおくと
  $ psi(x) = ee^(ii k' x) (ee^(-2 pi ii x slash a) u(x)) $
  で、かっこの中も周期$a$の関数なので、同じ形です。固有値も$ee^(ii k' a) = ee^(ii k a)$で同じです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　波動関数は零関数ではないので、1周で掛かる位相因子が1でなければなりません。
  $ ee^(ii k dot 8a)=1, quad 8k a=2pi m, quad k=frac(pi m,4a) $
  $m$は整数です。ゾーンを$-pi slash a<k<=pi slash a$に取ると$-4<m<=4$です。したがって
  $ k=frac(pi,4a) j, quad j=-3,-2,-1,0,1,2,3,4 $
  です。$j=-4$と$j=4$では波数の差が$2pi slash a$なので、一方だけを残します。波数は全部で8つあり、単位胞の数と一致します。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　空の格子の$k = 0$の状態は平面波$ee^(ii G x)$（$G = 2 pi n slash a$）で、エネルギーは$ℏ^2 G^2 slash (2 m)$です。低いほうから、$G = 0$の$0$、$G = plus.minus 2 pi slash a$の$4 E_1$と$4 E_1$です。

  一般の整数$n$に対して比を取れば
  $ frac(E,E_1)=frac((2pi n slash a)^2,(pi slash a)^2)=4n^2 $
  です。2番目と3番目の状態は逆向きに進む別の平面波です。
  ]
]

#pagebreak(weak:true)
#answer("out3", [3], kind: [到達テスト], aim: [ポテンシャルのフーリエ係数からすき間を求め、境目の定在波の高さの順をポテンシャルの形で説明し、2~つの平面波の行列から境目の近くの有効質量を導けること。], back: [#box[第3節]ステップ3〜5の定在波と#box[第7節]ステップ4の有効質量])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$V_(plus.minus 2 pi slash a) = -U$なので、$E_g = 2 abs(V_G) = 2 U = 0.80$~eVです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$cos^2(pi x slash a) = (1 + cos(2 pi x slash a)) slash 2$は、ポテンシャルが最も低い$x = 0, a, dots$（$V = -2 U$）で大きく、$sin^2(pi x slash a)$は最も高い$x = a slash 2, dots$（$V = +2 U$）で大きくなります。電子がポテンシャルの低いところに集まる$cos(pi x slash a)$のほうが低く、ポテンシャルの平均は$-U$と$+U$で、差がすき間の$2 U$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$ee^(ii k x)$と$ee^(ii (k - 2 pi slash a) x)$の2~つの平面波のエネルギーは、$E_1 = ℏ^2 (pi slash a)^2 slash (2 m_e)$として
  $ (ℏ^2 (pi slash a plus.minus q)^2) / (2 m_e) = E_1 + (ℏ^2 q^2) / (2 m_e) plus.minus (ℏ^2 pi q) / (m_e a) $
  で、そのあいだの行列要素は$V_G = -U$です。固有値は
  $ E = E_1 + (ℏ^2 q^2) / (2 m_e) plus.minus sqrt(U^2 + ((ℏ^2 pi q) / (m_e a))^2) $
  です。上の帯で$q$が小さいとき、根号を展開し、$E_1$の式を使って
  $ sqrt(U^2 + ((ℏ^2 pi q) / (m_e a))^2) approx U + 1 / (2 U) ((ℏ^2 pi q) / (m_e a))^2 = U + (ℏ^2 q^2) / (2 m_e) (2 E_1) / U $
  と書くと
  $ E approx E_1 + U + (ℏ^2 q^2) / (2 m_e) (1 + (2 E_1) / U) $
  なので、$m^* = m_e slash (1 + 2 E_1 slash U)$です。$E_1 = 0.0381 space "eV·nm"^2 med times (pi slash (0.30 "nm"))^2 approx 4.18$~eVなので、$m^* approx m_e slash 21.9 approx 0.046 m_e$です（$U << E_1$の近似$U slash (2 E_1) approx 0.048$とほぼ同じ）。
  ]
]

#pagebreak(weak:true)
#answer("out4", [4], kind: [到達テスト], aim: [2~次元の強束縛近似の帯を導いて幅と有効質量を求め、半分まで埋まった帯のフェルミ面を、帯の対称性から求められること。], back: [#box[第4節]ステップ3・4のブロッホ和、#box[第5節]ステップ1・2の電子数、#box[第7節]ステップ3の有効質量])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　ブロッホ和$psi_(bold(k)) = (1 slash sqrt(N)) sum_(bold(R)) ee^(ii bold(k) dot bold(R)) phi(bold(r) - bold(R))$のエネルギーは、同じ原子の$epsilon_0$と、4~つのとなり$bold(delta) = (plus.minus a, 0)$、$(0, plus.minus a)$からの$-t ee^(ii bold(k) dot bold(delta))$の和です。
  $ E(bold(k)) = epsilon_0 - t (ee^(ii k_x a) + ee^(-ii k_x a) + ee^(ii k_y a) + ee^(-ii k_y a)) = epsilon_0 - 2 t (cos k_x a + cos k_y a) $
  です。最小は Γ の$epsilon_0 - 4 t$、最大はMの$epsilon_0 + 4 t$で、幅は$8 t$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$cos k a approx 1 - (k a)^2 slash 2$から、$E approx epsilon_0 - 4 t + t a^2 (k_x^2 + k_y^2)$です。$ℏ^2 k^2 slash (2 m^*)$とくらべて、$m^* = ℏ^2 slash (2 t a^2)$で、向きによりません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$N$~個の原子の帯には、スピンの2~つの向きをこめて$2 N$~個の状態があり、$N$~個の電子は半分を埋めます。$bold(Q) = (pi slash a, pi slash a)$だけずらすと$cos(k_x a + pi) = -cos k_x a$なので、$E(bold(k) + bold(Q)) - epsilon_0 = -(E(bold(k)) - epsilon_0)$です。$epsilon_0$より低い状態と高い状態は1~つずつ対になり、ちょうど半分が$epsilon_0$より低いので、フェルミエネルギーは$epsilon_0$です。$E = epsilon_0$は$cos k_x a = -cos k_y a = cos(pi - abs(k_y) a)$で、ゾーンの中では$abs(k_x) = pi slash a - abs(k_y)$#h(1.2pt)、つまり$abs(k_x) + abs(k_y) = pi slash a$の正方形（頂点はX点）です。この正方形の面積$2 (pi slash a)^2$はゾーンの面積$(2 pi slash a)^2$の半分で、数え合わせと合います。
  ]
]

#pagebreak(weak:true)
#answer("out5", [5], kind: [到達テスト], aim: [単位胞あたりの電子の数から帯の埋まり方を判断し、ちょうど埋まった帯が電流を運ばない理由と、帯が重なると金属になることを説明できること。], back: [#box[第5節]ステップ1〜5の帯の埋まり方と確認問題4.3の2~種類の原子の鎖])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　ナトリウムは1~つ、マグネシウムは4~つ、ダイヤモンドは8~つです。1~本の帯には単位胞あたり2~つ（スピンの2~つの向き）の電子が入るので、奇数のナトリウムは帯がとちゅうまで埋まり、金属です。マグネシウムの4~つは2~本の帯をちょうど埋める数ですが、波数の向きによって、下の帯の上の端が上の帯の下の端より高く、帯がエネルギーで重なっています。電子は2~本の帯にまたがってとちゅうまで入るので、金属になります。ダイヤモンドの8~つは4~本の帯をちょうど埋め、上の帯とのあいだに5.5~eVのすき間があるので、絶縁体です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$E(-bold(k)) = E(bold(k))$から、$bold(v) = (1 slash ℏ) nabla_(bold(k)) E$は$bold(v)(-bold(k)) = -bold(v)(bold(k))$で、ちょうど埋まった帯では$bold(k)$と$-bold(k)$の電子の速さが打ち消し合い、電流は0です。電場をかけても、すき間をこえてほかの帯へ移らないかぎり、どの電子の波数も同じだけずれ、ゾーンの片側から出た状態は反対側から入るだけなので、埋まった状態の組は変わらず、電流は0のままです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　原子2~つの単位胞の鎖には、2~本の帯があり、そのあいだには$abs(epsilon_A - epsilon_B)$のすき間があります（#box[第4節]確認問題4.3(2)）。1~本の帯には単位胞あたり2~つの電子が入るので、1~つなら下の帯が半分まで埋まって金属、2~つなら下の帯がちょうど埋まり、すき間の上は空なので絶縁体です。
  ]
]

#pagebreak(weak:true)
#answer("out6", [6], kind: [到達テスト], aim: [帯の傾きから速さを、曲がり方から有効質量を求め、ブロッホ振動の周期を緩和時間とくらべ、空いた状態を正孔として表せること。], back: [#box[第6節]ステップ2・4・5の速度と周期、#box[第7節]ステップ3・5・6の有効質量と正孔])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$v = (1 slash ℏ) upright(d) E slash upright(d) k = (2 t a slash ℏ) sin k a$なので、最大は$k = plus.minus pi slash (2 a)$で
  $ v_"max" = (2 t a) / ℏ = (2 times 1.602 times 10^(-19) times 0.30 times 10^(-9)) / (1.055 times 10^(-34)) "m/s" med approx 9.1 times 10^5 "m/s" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$1 slash m^* = (1 slash ℏ^2) upright(d)^2 E slash upright(d) k^2 = (2 t a^2 slash ℏ^2) cos k a$です。底（$k = 0$）では
  $ m^* = ℏ^2 / (2 t a^2) = (ℏ^2 slash (2 m_e)) / (t a^2) m_e = (0.0381 space "eV·nm"^2) / (1.0 "eV" med times (0.30 "nm")^2) m_e approx 0.42 m_e $
  で、上の端（$k = pi slash a$）では$cos k a = -1$なので$-0.42 m_e$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$ℏ upright(d) k slash upright(d) t = -e E$で、波数がゾーンの幅$2 pi slash a$を横切る時間が周期です。
  $ T_"B" = (2 pi ℏ) / (e E a) = (2 pi times 1.055 times 10^(-34)) / (1.602 times 10^(-19) times 1.0 times 10^7 times 0.30 times 10^(-9)) "s" med approx 1.4 times 10^(-12) "s" $
  で、緩和時間の約140~倍です。1周する前に何度も散乱されるので、ふつうの結晶ではブロッホ振動は見えません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　正孔の結晶運動量は$-ℏ k_e$、電荷は$+e$、有効質量は$m_h = -m^* = +0.42 m_e$です。
  ]
]

#pagebreak(weak:true)
#answer("out7", [7], kind: [到達テスト], aim: [有効状態密度から真性キャリア密度を、水素原子の模型でドナーの準位を求め、pn接合の拡散電位と空乏層の幅、逆向きの電流の大きさを見積もれること。], back: [#box[第8節]ステップ2〜4の真性キャリアとドナー、#box[第9節]ステップ2・3・6の接合])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　有効状態密度は
  $ N_c = 2.51 times 10^25 times 0.067^(3 slash 2) space "m"^(-3) med approx 4.35 times 10^23 space "m"^(-3) $
  $ N_v = 2.51 times 10^25 times 0.50^(3 slash 2) space "m"^(-3) med approx 8.87 times 10^24 space "m"^(-3) $
  です。$E_g slash (2 k_"B" T) = 1.42 slash 0.0518 approx 27.41$、$ee^(-27.41) approx 1.25 times 10^(-12)$なので
  $ n_i = sqrt(N_c N_v) ee^(-E_g slash (2 k_"B" T)) approx 1.96 times 10^24 times 1.25 times 10^(-12) space "m"^(-3) med approx 2.44 times 10^12 space "m"^(-3) $
  で、ケイ素の約4000分の1です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$E_d = 13.6 "eV" med times 0.067 slash 12.9^2 approx 0.0055$~eV、$a^* = 0.0529 "nm" med times 12.9 slash 0.067 approx 10$~nmです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$n_i^2 approx 5.96 times 10^24 space "m"^(-6)$なので
  $ e V_"bi" = 0.0259 "eV" med times ln (1.0 times 10^46) / (5.96 times 10^24) = 0.0259 "eV" med times 48.9 approx 1.27 "eV" $
  です。$epsilon = 12.9 times 8.854 times 10^(-12)$~#box[F/m]から
  $ W = sqrt((2 epsilon V_"bi") / e (N_a + N_d) / (N_a N_d)) = sqrt((2 times 1.142 times 10^(-10) times 1.27) / (1.602 times 10^(-19)) times (2.0 times 10^23) / (1.0 times 10^46)) "m" med approx 1.9 times 10^(-7) "m" $
  で、0.19~μmです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$J_s$は$n_i^2$に比例するので、$(2.4 times 10^12 slash (9 times 10^15))^2 approx 7 times 10^(-8)$~倍で、およそ#box[1000万分の1]です（拡散係数と拡散長のちがいは無視しました）。
  ]
]

#pagebreak(weak:true)
#answer("out8", [8], kind: [到達テスト], aim: [ホール電圧から運び手の符号と数密度を、抵抗率とあわせて移動度を求め、2~種類の運び手でホール係数の符号が変わる条件と、弱い磁場の近似の範囲を見積もれること。], back: [#box[第10節]ステップ1・3〜5のホール係数と移動度])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　板の厚さを$t$とすると、$V_"H" = R_"H" I B slash t$から
  $ R_"H" = (V_"H" t) / (I B) = (5.0 times 10^(-3) times 0.20 times 10^(-3)) / (2.0 times 10^(-3) times 0.40) space "m"^3"/C" med = 1.25 times 10^(-3) space "m"^3"/C" $
  です。正なので運び手は正孔で、数密度は
  $ p = 1 / (e R_"H") = 1 / (1.602 times 10^(-19) times 1.25 times 10^(-3)) space "m"^(-3) med approx 5.0 times 10^21 space "m"^(-3) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　電気伝導度は$sigma = 1 slash 0.026$~#box[S/m]、つまり約38.5~#box[S/m]なので
  $ mu_h = R_"H" sigma = 1.25 times 10^(-3) times 38.5 space "m"^2"/(V·s)" med approx 0.048 space "m"^2"/(V·s)" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　温度が上がると$n_i$が増え、動きやすい電子が加わります。ホール係数は$p mu_h^2 - n mu_e^2$に比例するので、$p = b^2 n$（$b = mu_e slash mu_h$）で0になり、それより高温では負になります。$n p = n_i^2$から$p = b n_i$、$n = n_i slash b$で、$p - n = N_a = 5.0 times 10^21 space "m"^(-3)$に入れると
  $ n_i = (b N_a) / (b^2 - 1) = (2.8 times 5.0 times 10^21) / (2.8^2 - 1) space "m"^(-3) med approx 2.0 times 10^21 space "m"^(-3) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　弱い磁場の近似は$mu B << 1$なので、$B << 1 slash (7.7 space "m"^2"/(V·s)") approx 0.13$~Tです。1~Tでは、アンチモン化インジウムの電子は$mu B approx 7.7$で、サイクロトロン運動の円を1周以上回ってから散乱されるので、#box[第10節]の式は使えません。
  ]
]
