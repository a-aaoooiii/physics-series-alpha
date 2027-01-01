#import "/template/physics.typ": *

#ans-chapter([到達テストの解答])

#answer("out1", [1], kind: [到達テスト], aim: [1~次の遷移確率を計算し、正確な2~準位の結果と比べて、近似が使える範囲を確かめられること。], back: [#box[第1節]（ステップ3・4、#study-ref("read-1")[解説例「電場のパルスを受けた調和振動子」]）])[
  #strong[(1)]　1~次の近似では
  $ c_2 (t) = 1 / (ii ℏ) integral_0^t v ee^(ii omega_0 t') dif t' = v / (ii ℏ) (ee^(ii omega_0 t) - 1) / (ii omega_0) $
  です。#h(1.2pt)$abs(ee^(ii omega_0 t) - 1) = 2 abs(sin(omega_0 t slash 2))$なので
  $ P = v^2 / ℏ^2 (sin^2 (omega_0 t slash 2)) / (omega_0 slash 2)^2 $
  です。

  #strong[(2)]　$v -> 0$では$Omega -> omega_0$で、$4 v^2 + ℏ^2 omega_0^2 approx ℏ^2 omega_0^2$なので、$P approx (4 v^2 slash (ℏ^2 omega_0^2)) sin^2 (omega_0 t slash 2)$です。これは(1)と同じ式です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$sin^2$が1のときが最大で、(1)では$4 v^2 slash (ℏ omega_0)^2 = 4 slash 100 = 0.040$です。(2)では$4 v^2 slash (4 v^2 + (ℏ omega_0)^2) = 4 slash 104 approx 0.038$です。$v$が$ℏ omega_0$の10~分の1でも、1~次の近似はよく合います。
  ]
]

#pagebreak(weak:true)
#answer("out2", [2], kind: [到達テスト], aim: [黄金律で遷移の速さと寿命を求め、線の幅と、黄金律が使える時間の範囲を説明できること。], back: [#box[第2節]（ステップ2〜4、#study-ref("read-2")[解説例「一様に並んだ状態への崩壊」]）])[
  #strong[(1)]　黄金律から
  $ ℏ Gamma = 2 pi v^2 rho = 2 pi times (2.0 "meV")^2 times 0.50 space "meV"^(-1) approx 12.6 "meV" $
  です。単位時間あたりの確率は、これを$ℏ$で割って
  $ Gamma = (12.6 times 10^(-3)) / (6.58 times 10^(-16)) space "s"^(-1) approx 1.9 times 10^13 space "s"^(-1) $
  で、寿命は$tau = 1 slash Gamma approx 5.2 times 10^(-14)$~sです。

  #strong[(2)]　線の形は幅$ℏ slash tau = ℏ Gamma approx 12.6$~meVのローレンツ型で、半分の高さでの幅は約13~meVです。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$t$が$ℏ slash ("帯の幅")$よりずっと長いと、$sin^2$の山の幅（エネルギーでは$2 pi ℏ slash t$）が帯の幅よりずっと狭くなり、山を帯の中の状態の和とみて、デルタ関数に置きかえられます。$t$が寿命よりずっと短いと、#h(1.2pt)$|i chevron.r$がまだほとんど残っていて、1~次の近似（はじめの状態の係数をほぼ1とすること）が使えます。
  ]
]

#pagebreak(weak:true)
#answer("out3", [3], kind: [到達テスト], aim: [空間の反転と$phi$の積分から、電気双極子遷移で移れる状態を選び、自然放出の速さの、原子核の電荷による変わり方と、寿命で決まる線の幅を求められること。], back: [#box[第3節]（ステップ3・4、#study-ref("read-3")[解説例「水素の2pの寿命」]）、#box[第2節]（寿命）])[
  #strong[(1)]　空間を反転すると$psi_(n l m)$は$(-1)^l$~倍、$bold(r)$は$-1$~倍になるので、行列要素が0でないのは$l + l'$が奇数のときだけです。3d（$l = 2$）から1s・2s（$l' = 0$）へは$l + l' = 2$で、移れません。2p（$l' = 1$）へは偶奇が合います。$phi$の積分は
  $ integral_0^(2 pi) ee^(-ii m' phi) ee^(ii q phi) ee^(ii m phi) dif phi = 2 pi delta_(m', m + q) quad (q = 0, plus.minus 1) $
  なので、$m = 2$から移れるのは$m' = 1$（$x - ii y$の成分）だけです。移れる先は、2pの$m = 1$の状態だけです。

  #strong[(2)]　自然放出の速さは$omega^3 abs(d)^2$に比例するので、$(Z^2)^3 (1 slash Z)^2 = Z^4$に比例します。$"He"^+$（$Z = 2$）では$16 times 6.27 times 10^8 space "s"^(-1) approx 1.0 times 10^10 space "s"^(-1)$で、寿命は約$1.0 times 10^(-10)$~s（0.10~ns）です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　寿命で決まる幅と、線の振動数は
  $ 1 / (2 pi tau) approx (1.0 times 10^10) / (2 pi) "Hz" approx 1.6 times 10^9 "Hz", quad 40.8 / (4.14 times 10^(-15)) "Hz" approx 9.9 times 10^15 "Hz" $
  なので、比は約$1.6 times 10^(-7)$で、とても鋭い線です。
  ]
]

#pagebreak(weak:true)
#answer("out4", [4], kind: [到達テスト], aim: [同種粒子の対称・反対称な波動関数を作り、近づいたときの反発が、対称性によって違うことからスピンの状態のエネルギーの順を説明できること。], back: [#box[第4節]（#study-ref("read-4")[解説例「井戸の中の2~つの粒子」]）、#box[第6節]（交換相互作用、フントの規則）])[
  #strong[(1)]　$psi_plus.minus = (phi_1 (x_1) phi_2 (x_2) plus.minus phi_2 (x_1) phi_1 (x_2)) slash sqrt(2)$です（$phi_1$と$phi_2$は直交するので、この形で規格化されています）。

  #strong[(2)]　$x_1 = x_2 = x$では$psi_+ = sqrt(2) phi_1 (x) phi_2 (x)$、$psi_- = 0$です。1~次の補正は
  $ g integral_0^L abs(psi_plus.minus (x, x))^2 dif x = cases(2 g integral_0^L phi_1^2 phi_2^2 dif x = (2 g) / L quad & (psi_+), 0 & (psi_-)) $
  です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　電子では全体が反対称なので、3~重項（スピンが対称）は場所の$psi_-$、1~重項は$psi_+$と組みます。3~重項は反発の補正が0で、1~重項より$2 g slash L$だけ低くなります。場所の波動関数が反対称だと、2~つの電子が同じ場所に来ず、反発が小さくなるからで、フントの規則の1~つめ（全体のスピンができるだけ大きい状態がいちばん低い）と同じしくみです。
  ]
]

#pagebreak(weak:true)
#answer("out5", [5], kind: [到達テスト], aim: [電子配置を書き、フントの規則でd殻のいちばん低い状態を求め、有効核電荷から内側へのしみこみを説明できること。], back: [#box[第5節]（パウリの排他原理、電子配置、核電荷の遮蔽）、#box[第6節]（#study-ref("read-7")[解説例「炭素・窒素・酸素」]）])[
  #strong[(1)]　$1 upright(s)^2 2 upright(s)^2 2 upright(p)^6 3 upright(s)^2 3 upright(p)^6 3 upright(d)^2 4 upright(s)^2$です。3dの2~つの電子は、スピンをそろえて$S = 1$、$m_l = 2, 1$に入って$L = 3$（F）です。殻（10~個）の半分以下なので$J = abs(L - S) = 2$で、$""^3 upright(F)_2$です。

  #strong[(2)]　3dに8~つは、満ちた殻から2~つ欠けた形です。欠けた2~つについて(1)と同じく$S = 1$、$L = 3$で、半分より多いので$J = L + S = 4$、$""^3 upright(F)_4$です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$Z_"eff" = n sqrt(E slash E_"R") = 4 sqrt(4.34 slash 13.6) approx 2.26$です。内側の18~個の電子が原子核の電荷をすっかり打ち消すなら1ですが、4sの電子は原子核の近くまでしみこみ、そこでは打ち消されていない電荷を感じるので、1を超えます。
  ]
]

#pagebreak(weak:true)
#answer("out6", [6], kind: [到達テスト], aim: [微分断面積が散乱振幅の大きさの2~乗になる理由を説明し、中心力のボルン近似で散乱振幅を計算して、角度による分布と、近似が使える条件を見積もれること。], back: [#box[第8節]（ボルン近似、式を読む「使える条件」）、#box[第7節]（ステップ3、定理「散乱振幅と微分断面積」）])[
  #strong[(1)]　中心力のボルン近似$f = -(2 m slash (ℏ^2 q)) integral_0^infinity r V sin q r dif r$に入れると
  $ f = (2 m V_0) / (ℏ^2 q) (2 q a^3) / (1 + q^2 a^2)^2 = (4 m V_0 a^3) / (ℏ^2 (1 + q^2 a^2)^2) $
  です。

  #strong[(2)]　散乱された波$f ee^(ii k r) slash r$の外向きの確率流は、遠くで
  $ j_r = ℏ / m op("Im")(psi^* (partial psi) / (partial r)) approx (v abs(f)^2) / r^2 quad (v = (ℏ k) / m) $
  です。立体角$dif Omega$の面積は$r^2 dif Omega$なので、そこを単位時間に通る数は$v abs(f)^2 dif Omega$で、入ってくる平面波の流れ$v$で割ると$dif sigma slash upright(d) Omega = abs(f)^2$です。

  遅い粒子では$q -> 0$で向きによらず、$sigma = 4 pi f(0)^2 = 64 pi m^2 V_0^2 a^6 slash ℏ^4$です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$90 degree$では$q^2 a^2 = 4 k^2 a^2 sin^2 45 degree = 2$なので、比は$(1 slash (1 + 2)^2)^2 = 1 slash 81$です。使える条件は、原点での散乱された波$(2 m slash ℏ^2) integral_0^infinity r V_0 ee^(-r slash a) dif r = 2 m V_0 a^2 slash ℏ^2$が1よりずっと小さいことです。
  ]
]

#pagebreak(weak:true)
#answer("out7", [7], kind: [到達テスト], aim: [位相のずれから断面積と角度による分布を計算し、光学定理を確かめられること。], back: [#box[第9節]（ステップ5、#study-ref("read-10")[解説例「剛体球」]）、#box[第10節]（光学定理）])[
  #strong[(1)]　$3 sin^2 10 degree approx 0.0905$なので
  $ sigma = (4 pi) / k^2 (sin^2 30 degree + 3 sin^2 10 degree) = 4 pi (0.250 + 0.0905) space "fm"^2 approx 4.28 space "fm"^2 $
  で、42.8~mbです。

  #strong[(2)]　$op("Im") f(0) = (1 slash k) (sin^2 delta_0 + 3 sin^2 delta_1) approx 0.3405$~fmで、$(4 pi slash k) op("Im") f(0) approx 4.28$~fm²となり、(1)と一致します。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$ee^(ii delta_0) sin delta_0 approx 0.433 + 0.250 ii$、$3 ee^(ii delta_1) sin delta_1 approx 0.513 + 0.090 ii$です（fmの単位、$k = 1$）。$P_1 (cos theta)$は真正面で$+1$、真うしろで$-1$なので
  $ f(0) approx 0.946 + 0.340 ii, quad f(pi) approx -0.080 + 0.160 ii $
  で、#h(1.2pt)$abs(f(0))^2 approx 1.01$~fm²（10~mb/sr）、#h(1.2pt)$abs(f(pi))^2 approx 0.032$~fm²（0.32~mb/sr）です。$l = 0$と$l = 1$の波が、前では強め合い、うしろでは打ち消し合うので、散乱は前に多くなります。
  ]
]

#pagebreak(weak:true)
#answer("out8", [8], kind: [到達テスト], aim: [共鳴の幅から寿命を求め、1~つの部分波の断面積の上限を計算し、共鳴のあいだ粒子がとどまる時間の意味を説明できること。], back: [#box[第10節]（ステップ3・4、#study-ref("read-11")[解説例「球殻に閉じこめられた粒子」]）、#box[第9節]（位相のずれと散乱振幅の定理）])[
  #strong[(1)]　$tau = ℏ slash Gamma = 6.58 times 10^(-16)$~eV·s $slash 2.0$~eV $approx 3.3 times 10^(-16)$~sです。

  #strong[(2)]　$E = 1.0$~keV $= 1.602 times 10^(-16)$~Jなので
  $ k = sqrt(2 m E) / ℏ = sqrt(2 times 1.675 times 10^(-27) times 1.602 times 10^(-16)) / (1.055 times 10^(-34)) space "m"^(-1) approx 6.95 times 10^12 space "m"^(-1) $
  です。共鳴では$sin^2 delta_0 = 1$なので、$sigma = 4 pi slash k^2 approx 2.6 times 10^(-25) space "m"^2$で、約$2.6 times 10^3$~bです。原子核を正面から見た面積$pi R^2 approx 0.79$~bの3000~倍ほどです。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$v = sqrt(2 E slash m) approx 4.4 times 10^5$~m/sなので、$2 R slash v approx 2.3 times 10^(-20)$~sです。寿命はその約$1.4 times 10^4$~倍で、中性子は通りぬけるのではなく、原子核の中にとらえられて、1万回以上も行き来するほどの時間とどまってから出ていきます。
  ]
]
