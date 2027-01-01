#import "/template/physics.typ": *

#ans-chapter([到達テストの解答])

#answer("out1", [1], kind: [到達テスト], aim: [ちりの数の流れとエネルギー運動量テンソルを作って成分の意味を言い、完全流体のテンソルを使い、保存の式から流体の基本の式を導けること。], back: [#box[第1節]ステップ1〜4の流れと圧力、ステップ5・6の保存則])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　4#sym.wj;元速度は$u^mu = gamma (1, v, 0, 0)$（$gamma = 1 slash sqrt(1 - v^2)$）です。
  $ N^mu = n_0 u^mu = (gamma n_0, gamma n_0 v, 0, 0) $
  で、$N^0 = gamma n_0$はこの系での数の密度（長さの縮みで$gamma$~倍）、$N^x$は$x$の向きの数の流れです。$T^(mu nu) = rho_0 u^mu u^nu$から
  $ T^(0 0) = gamma^2 rho_0, quad T^(0 x) = gamma^2 rho_0 v, quad T^(x x) = gamma^2 rho_0 v^2 $
  です。$T^(0 0)$はエネルギーの密度（1~つの粒子のエネルギー$gamma m$ $times$数の密度$gamma n_0$）、$T^(0 x)$は$x$の向きの運動量の密度（$gamma m v times gamma n_0$。$x$の向きのエネルギーの流れと同じ）、$T^(x x)$は$x$の向きの運動量が$x$の向きに流れる量（運動量の密度$times v$）です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　静止系では$u^mu = (1, 0, 0, 0)$なので、$T^(0 0) = (rho + p) - p = rho$、$T^(0 i) = 0$、$T^(i j) = p delta^(i j)$で、$"diag"(rho, p, p, p)$になります。テンソルの式なので、どの系でもこの形で書けます。$v = 0.80$では$gamma^2 = 1 slash (1 - 0.64) = 25 slash 9$で
  $ T^(0 0) = (rho + p) gamma^2 - p = 4 / 3 rho times 25 / 9 - rho / 3 = 91 / 27 rho approx 3.4 rho $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　ゆっくりで圧力が小さいとき、$T^(0 0) approx rho$、$T^(0 i) approx rho v^i$、$T^(i j) approx rho v^i v^j + p delta^(i j)$です。$nu = 0$の式は$partial_t rho + partial_j (rho v^j) = 0$で、連続の式です。$nu = i$の式は$partial_t (rho v^i) + partial_j (rho v^j v^i) + partial_i p = 0$で、積の微分でばらすと
  $ v^i (partial_t rho + partial_j (rho v^j)) + rho (partial_t v^i + v^j partial_j v^i) = -partial_i p $
  です。前半は連続の式から0なので、$rho (partial_t bold(v) + (bold(v) dot nabla) bold(v)) = -nabla p$です。
  ]
]

#pagebreak(weak:true)
#answer("out2", [2], kind: [到達テスト], aim: [保存の式と縮約したビアンキの恒等式から方程式の形を決め、ニュートン極限で比例定数を決め、真空の式と圧力の効果を示せること。], back: [#box[第2節]ステップ2〜5の縮約とニュートン極限、#study-ref("read-3")[解説例「圧力も重力の源になる」]])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　両辺の共変発散をとると、右辺は$nabla_mu T^(mu nu) = 0$なので、$a nabla_mu R^(mu nu) + b nabla^nu R = 0$です。ビアンキの恒等式から$(a slash 2 + b) nabla^nu R = 0$です。もし$a slash 2 + b != 0$なら、$R$はどこでも同じ値になります。方程式のトレースは$(a + 4 b) R = kappa T$なので、$T$もどこでも同じ値になり、密度が場所によって違う物質（星と真空など）を扱えません。したがって$b = -a slash 2$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$R_(mu nu) - (1 slash 2) g_(mu nu) R = kappa T_(mu nu)$のトレースをとると、$g^(mu nu) g_(mu nu) = 4$から$R - 2 R = kappa T$、つまり$R = -kappa T$です。もとの式に戻すと$R_(mu nu) = kappa (T_(mu nu) - (1 slash 2) g_(mu nu) T)$です。$(0 0)$#sym.wj;成分は、$g_(0 0) approx -1$として
  $ R_(0 0) = kappa (rho - 1 / 2 (-1)(-rho)) = kappa / 2 rho $
  です。$R_(0 0) approx nabla^2 Phi$がニュートンの$nabla^2 Phi = 4 pi G rho$と一致するのは、$kappa slash 2 = 4 pi G$、つまり$kappa = 8 pi G$のときです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　真空では$T_(mu nu) = 0$で$T = 0$なので、トレースを逆にした形から$R_(mu nu) = 0$です。止まった流体では$T_(0 0) = rho$、$T = -rho + 3 p$から$R_(0 0) = 8 pi G (rho + (-rho + 3 p) slash 2) = 4 pi G (rho + 3 p)$で、重力の源は$rho + 3 p$です。ちりは$rho$、光の気体は$rho + 3 times rho slash 3 = 2 rho$なので、光の気体のほうが2~倍強く引きつけます。
  ]
]

#pagebreak(weak:true)
#answer("out3", [3], kind: [到達テスト], aim: [静的で球対称な計量のクリストッフェル記号を求め、真空の方程式からシュヴァルツシルト解を導き、バーコフの定理の意味を説明できること。], back: [#box[第3節]ステップ2〜5の曲率、ステップ6〜9の真空解])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　対角の計量の式$Gamma^mu_(mu nu) = partial_nu g_(mu mu) slash (2 g_(mu mu))$、$Gamma^lambda_(mu mu) = -partial_lambda g_(mu mu) slash (2 g_(lambda lambda))$（和をとらない）から
  $ Gamma^t_(t r) = A' / (2 A), quad Gamma^r_(t t) = A' / (2 B), quad Gamma^r_(r r) = B' / (2 B), quad Gamma^r_(theta theta) = -r / B $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　真空では$R_(t t) = R_(r r) = 0$なので$(A B)' = 0$で、$A B$は一定です。遠くでは平らな時空に近づき$A$、$B -> 1$なので、$A B = 1$、$B = 1 slash A$です。$B' slash B = -A' slash A$を$R_(theta theta) = 0$に入れると
  $ 1 - A + (r A) / 2 (-(2 A') / A) = 1 - A - r A' = 1 - (r A)' = 0 $
  で、$r A = r - r_"s"$（$r_"s"$は積分定数）、つまり$A = 1 - r_"s" slash r$です。遠くの$g_(t t) = -(1 - r_"s" slash r)$を$-(1 + 2 Phi) = -(1 - 2 G M slash r)$とくらべて、$r_"s" = 2 G M$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　バーコフの定理：球対称な時空の真空の部分では、天体が時間とともに変わっていても、計量はシュヴァルツシルト解になります。球対称に膨らんだり縮んだりする星の外は、質量$M$が同じシュヴァルツシルト解のままで、時間とともに変わりません。遠くへ伝わる時空のゆがみ（重力波）は出ません。重力波を出すには、球からずれた形の変化（4~重極）が必要です。
  ]
]

#pagebreak(weak:true)
#answer("out4", [4], kind: [到達テスト], aim: [動径方向の光の世界線から光円錐の形を読み、落ちる物体の固有時と、ブラックホールの大きさや潮汐力を見積もれること。], back: [#box[第4節]ステップ1〜5の光と落下、#study-ref("read-6")[解説例「ブラックホールの大きさと潮汐力」]])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　動径方向の光では$dif theta = upright(d) phi = 0$、$upright(d) s^2 = 0$なので、#h(1.2pt)$-(1 - r_"s" slash r) dif t^2 + dif r^2 slash (1 - r_"s" slash r) = 0$から$upright(d) t slash upright(d) r = plus.minus 1 slash (1 - r_"s" slash r)$です。$r -> r_"s"$で$abs(upright(d) t slash upright(d) r) -> infinity$なので、$(r, t)$の図で、外向きの光も内向きの光も傾きが急になり、光円錐は細く閉じていきます。$r < r_"s"$では$1 - r_"s" slash r < 0$で、$dif t^2$の項は正、$dif r^2$の項は負になります。$upright(d) s^2 < 0$の世界線では$dif r$を0にできないので、$r$は止まれず、1~方向に変わり続けます。外から落ちてきた物体や光とつながる未来の向きは$r$が減る向きなので、物体の$r$は必ず減っていきます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$upright(d) tau = -sqrt(r slash r_"s") dif r$を積分して
  $ Delta tau = 1 / sqrt(r_"s") integral_(r_"s")^(4 r_"s") sqrt(r) dif r = 2 / (3 sqrt(r_"s")) ((4 r_"s")^(3 slash 2) - r_"s"^(3 slash 2)) = 2 / 3 (8 - 1) r_"s" = 14 / 3 r_"s" $
  です。SIでは$(14 slash 3) r_"s" slash c = (14 slash 3) times 3.0 times 10^4 slash (3.0 times 10^8) approx 4.7 times 10^(-4)$~sです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$r_"s" = 2 times 1.48 "km" times 2.0 times 10^9 = 5.9 times 10^9$~km $= 5.9 times 10^12$~mです。$2 G M = c^2 r_"s"$なので、$r = r_"s"$での潮汐の加速度は
  $ (2 G M Delta r) / r_"s"^3 = (c^2 Delta r) / r_"s"^2 = (9.0 times 10^16 times 2.0) / (5.9 times 10^12)^2 space "m/s"^2 approx 5 times 10^(-9) space "m/s"^2 $
  です。とても小さく、事象の地平線を越えても、潮汐力ではほとんど何も感じません。
  ]
]

#pagebreak(weak:true)
#answer("out5", [5], kind: [到達テスト], aim: [$h$の1~次のクリストッフェル記号からニュートンの重力に戻り、座標の取りかえとゲージ変換を対応させ、止まった質量のまわりの計量を求められること。], back: [#box[第5節]ステップ2〜4の座標変換、ステップ5・6の線形化した方程式])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$h$の1~次では、逆行列の$h$の項は微分の項にかかって2~次になるので
  $ Gamma^lambda_(mu nu) = 1 / 2 eta^(lambda sigma) (partial_mu h_(sigma nu) + partial_nu h_(sigma mu) - partial_sigma h_(mu nu)) $
  です。$h_(0 0)$だけが時間によらずにあるとき
  $ Gamma^i_(0 0) = 1 / 2 eta^(i j) (2 partial_0 h_(j 0) - partial_j h_(0 0)) = -1 / 2 partial_i h_(0 0) $
  です。$h_(0 0) = -2 Phi$なら$Gamma^i_(0 0) = partial_i Phi$です。ゆっくり動く物体の測地線方程式は
  $ (dif^2 x^i) / (dif t^2) approx -Gamma^i_(0 0) = -partial_i Phi $
  で、ニュートンの重力の加速度です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$x^alpha = x'^alpha - xi^alpha$なので、$xi$の1~次で$partial x^alpha slash partial x'^mu = delta^alpha_mu - partial_mu xi^alpha$です。計量の変換
  $ g'_(mu nu) = (partial x^alpha) / (partial x'^mu) (partial x^beta) / (partial x'^nu) g_(alpha beta) $
  を、$h$と$xi$の1~次まで計算すると
  $ g'_(mu nu) = eta_(mu nu) + h_(mu nu) - partial_mu xi_nu - partial_nu xi_mu $
  です（$xi_mu = eta_(mu alpha) xi^alpha$。$h$の場所のずれによる変化は、2~次の小ささです）。したがって
  $ h'_(mu nu) = h_(mu nu) - partial_mu xi_nu - partial_nu xi_mu $
  です。電磁気の$A_mu -> A_mu + partial_mu chi$にあたり、4~つの関数$xi_mu$の分だけ$h$を取りかえても、曲率（電磁気の電場・磁場にあたる）は変わりません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　時間によらない場では$square = nabla^2$なので、#h(1.2pt)$nabla^2 overline(h)_(0 0) = -16 pi G rho$を$nabla^2 Phi = 4 pi G rho$とくらべて$overline(h)_(0 0) = -4 Phi$、ほかの成分は源がないので0です。$overline(h) = eta^(mu nu) overline(h)_(mu nu) = (-1)(-4 Phi) = 4 Phi$です。$h_(mu nu) = overline(h)_(mu nu) - (1 slash 2) eta_(mu nu) overline(h)$から
  $ h_(0 0) = -4 Phi - 1 / 2 (-1)(4 Phi) = -2 Phi, quad h_(i j) = 0 - 1 / 2 delta_(i j) times 4 Phi = -2 Phi delta_(i j) $
  です。
  ]
]

#pagebreak(weak:true)
#answer("out6", [6], kind: [到達テスト], aim: [重力波の平面波の条件を書き、TTゲージで2~つの偏りが残る理由を数え、距離の変化を計算できること。], back: [#box[第6節]ステップ1〜3の偏り、ステップ4〜6の距離の変化])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　平面波の余弦を座標で微分するたびに、位相の係数が1つずつ出ます。波動方程式の左辺は
  $ square cos(k_lambda x^lambda)=-k_lambda k^lambda cos(k_lambda x^lambda) $
  です。波が消えずにすべての点で方程式を満たすには
  $ k_lambda k^lambda=-omega^2+abs(bold(k))^2=0 $
  が必要です。正の角振動数を選ぶと$omega=abs(bold(k))$で、波は光速で進みます。ローレンツゲージの条件$partial^mu overline(h)_(mu nu)=0$では1回だけ微分するので、振幅には$k^mu A_(mu nu)=0$という条件がつきます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　対称なテンソルの独立な成分は10~個です。ローレンツゲージの4つの条件で6~個に減ります。さらに、$square xi^mu=0$を満たす4つの関数で座標を変えてもゲージ条件を保てます。この自由を使うと独立な成分があと4~個減り、2~個残ります。

  $z$方向の波で時間成分と縦成分を消し、トレースを0にすると、残る横方向の成分は
  $ h_(x x)=-h_(y y)=h_+, quad h_(x y)=h_(y x)=h_times $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　2~つの物体の距離の変化の割合は$(h_+ cos 2 theta + h_times sin 2 theta) slash 2$で、$theta = 30 degree$では
  $ (Delta L) / L = (1.0 times 10^(-21) times cos 60 degree) / 2 = 2.5 times 10^(-22) $
  です。$Delta L = 3.0 times 10^3 times 2.5 times 10^(-22) = 7.5 times 10^(-19)$~mです。
  ]
]

#pagebreak(weak:true)
#answer("out7", [7], kind: [到達テスト], aim: [4~重極公式を導いて双極子の放射がない理由を言い、連星の重力波の振動数・振幅・電力と、干渉計の位相の差を見積もれること。], back: [#box[第7節]ステップ1〜4の4~重極放射、#study-ref("read-10")[解説例「干渉計で測る量」]])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　保存の式を2~回使うと$partial_0^2 T^(0 0) = partial_k partial_l T^(k l)$です。$x^i x^j$をかけて積分し、部分積分を2~回すると$(upright(d)^2 slash upright(d) t^2) integral T^(0 0) x^i x^j dif V = 2 integral T^(i j) dif V$です。ゆっくり動く物質では$T^(0 0) approx rho$なので$integral T^(i j) dif V = (1 slash 2) dot.double(I)^(i j)$で、$overline(h)_(i j) = (2 G slash r) dot.double(I)_(i j) (t - r)$です。質量の中心$integral T^(0 0) x^i dif V$の時間の1~階微分は全体の運動量$integral T^(i 0) dif V$で、運動量は保存するので2~階微分は0です。双極子の項は重力波を出しません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$G m_1 slash c^2 = G m_2 slash c^2 = 14.8$~km、$G M slash c^2 = 29.6$~kmです。
  $ Omega^2 = (G M) / a^3 = (2.96 times 10^4 times (3.0 times 10^8)^2) / (6.0 times 10^5)^3 approx 1.23 times 10^4 space "s"^(-2) $
  で$Omega approx 111 "rad/s"$、重力波の振動数は$2 Omega slash (2 pi) approx 35$~Hzです。振幅は
  $ h_0 = (4 times 1.48 times 10^4 times 1.48 times 10^4) / (6.0 times 10^5 times 3.0 times 10^24) approx 4.9 times 10^(-22) $
  です。電力は
  $ P = 32 / 5 times 3.6 times 10^52 times ((1.48 times 10^4)^4 times 2.96 times 10^4) / (6.0 times 10^5)^5 "W" approx 4.2 times 10^45 "W" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$4 pi L h slash lambda = 4 pi times 4.0 times 10^3 times 4.9 times 10^(-22) slash (1.064 times 10^(-6)) approx 2.3 times 10^(-11)$~radです。
  ]
]

#pagebreak(weak:true)
#answer("out8", [8], kind: [到達テスト], aim: [一様・等方の仮定からFLRW計量の形を説明し、共動座標で遠ざかる速さを求め、赤方偏移から光が出たときの宇宙の大きさと波長を求められること。], back: [#box[第8節]ステップ2〜4の空間計量、ステップ6〜8の膨張率と赤方偏移])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$g_(0 i)$は空間の中の1~つの向きを決めてしまうので、等方なら0です（時刻$t$は、物質と一緒に動く観測者の固有時なので$g_(0 0) = -1$）。となりあう2~人の観測者の距離の、2~つの時刻での比が向きによって違えば等方でなく、場所によって違えば一様でなくなります。比は時刻だけで決まるので、空間の部分は$a(t)^2 gamma_(i j) (bold(x))$の形です。$gamma_(i j)$の空間は、どこでも、どの向きでも同じ曲がり方でなければならず、1#sym.wj;点からの距離$chi$で$dif chi^2 + S(chi)^2 dif Omega^2$と書くと、曲がりは$-S'' slash S$です。これがどこでも同じで、近くで平らな空間と同じになるのは、$S = sin chi$、$chi$、$sinh chi$（$k = 1$、$0$、#h(1.2pt)$-1$）の3~つです（曲がりがほかの値でも、距離の単位を取りかえればこのどれかになります）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　同じ向きの共動座標$chi_"B"$、$chi_"C"$にある2~つの銀河の、時刻をそろえて測った距離は
  $ D = integral_(chi_"B")^(chi_"C") a dif chi = a (chi_"C" - chi_"B") $
  です。共動座標は変わらないので
  $ dot(D) = dot(a) (chi_"C" - chi_"B") = dot(a) / a D = H D $
  です。遠ざかる速さは$2.2 times 10^(-18) times 3.0 times 10^24 = 6.6 times 10^6$~#box[m/s]で、光の速さの2.2%です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$1 + z = 5.0$なので、スケール因子は今の$1 slash 5.0 = 0.20$~倍でした。波長は5.0~倍になるので、$121.6 times 5.0 = 608$~nmで届きます（紫外線が、目に見える橙色の光になっています）。
  ]
]

#pagebreak(weak:true)
#answer("out9", [9], kind: [到達テスト], aim: [FLRW計量の$R_(t t)$から膨張の加速度の式を導いて減速の理由を言い、密度の変わり方と平らな宇宙の解を求め、臨界密度で空間の曲がりを判断できること。], back: [#box[第9節]ステップ2〜5の曲率と加速度、ステップ6〜8の密度と膨張率])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　リッチテンソルの式$R_(t t) = partial_mu Gamma^mu_(t t) - partial_t Gamma^mu_(mu t) + Gamma^mu_(mu lambda) Gamma^lambda_(t t) - Gamma^mu_(t lambda) Gamma^lambda_(mu t)$で、$Gamma^mu_(t t) = 0$なので第1・3~項は0です。$Gamma^mu_(mu t) = sum_i Gamma^i_(i t) = 3 dot(a) slash a$なので、第2~項は$-3 dot.double(a) slash a + 3 dot(a)^2 slash a^2$です。第4~項は、$mu$、$lambda$が空間の添字のときだけ残り、#h(1.2pt)$sum_(i, j) Gamma^i_(t j) Gamma^j_(i t) = 3 (dot(a) slash a)^2$です。合わせて$R_(t t) = -3 dot.double(a) slash a$です。$R_(t t) = 4 pi G (rho + 3 p)$と等しいので
  $ dot.double(a) / a = -(4 pi G) / 3 (rho + 3 p) $
  です。ふつうの物質や光は$rho > 0$、$p >= 0$なので$dot.double(a) < 0$で、膨張は減速します。物質の重力（圧力もふくむ）が、遠ざかる銀河を引きもどす向きにはたらくからです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$p = 0$では$dot(rho) = -3 (dot(a) slash a) rho$で、$dif (rho a^3) slash upright(d) t = 0$なので$rho$は$a^(-3)$に比例します。$p = rho slash 3$では$dot(rho) = -4 (dot(a) slash a) rho$で、$rho a^4$が一定なので$a^(-4)$に比例します。物質だけの平らな宇宙では、$rho = rho_1 (a_1 slash a)^3$をフリードマン方程式に入れて$dot(a)^2 = C^2 slash a$（$C^2 = 8 pi G rho_1 a_1^3 slash 3$）、つまり$sqrt(a) dot(a) = C$です。$a = 0$を$t = 0$にとって積分すると、$(2 slash 3) a^(3 slash 2) = C t$で、$a$は$t^(2 slash 3)$に比例します。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　臨界密度は
  $ rho_"c" = (3 H^2) / (8 pi G) = (3 times (2.2 times 10^(-18))^2) / (8 pi times 6.67 times 10^(-11)) space "kg/m"^3 approx 8.7 times 10^(-27) space "kg/m"^3 $
  です。密度$1.0 times 10^(-26) space "kg/m"^3$はこれより大きいので、$k = 1$です。
  ]
]
