#import "/template/physics.typ": *

#ans-chapter([到達テストの解答])

#answer("out1", [1], kind: [到達テスト], aim: [熱浴の状態数からカノニカル分布を導き、微視状態1~つの確率とエネルギーの値の確率を区別して求められること。分配関数からエネルギーの平均、自由エネルギー、エントロピーを求められること。], back: [第1節ステップ1・2・6、定義、確認問題1.1・1.3、第2節の定義、ステップ1・4、定理、#study-ref("read-2")[解説例「2~準位系の自由エネルギーとエントロピー」]、確認問題2.1・2.3])[
  #strong[(1)]　系と熱浴を合わせた全体は孤立していて、エネルギー$E_"全"$は一定です。系が微視状態$i$にいるような全体の微視状態の数は、熱浴の状態数$W_"浴" (E_"全" - E_i)$です。等重率の原理から、$P_i$はこの数に比例します。熱浴は大きいので、$ln W_"浴" = S_"浴" slash k_"B"$を1次まで展開して
  $ ln W_"浴" (E_"全" - E_i) approx (S_"浴" (E_"全")) / k_"B" - E_i / (k_"B" T) $
  です（$partial S_"浴" slash partial E = 1 slash T$）。第1項は$i$によらないので、$P_i prop ee^(-E_i slash (k_"B" T))$です。

  #strong[(2)]　$z = 1 + 3 ee^(-beta epsilon)$です。50~Kでは$beta epsilon = 2$で、$z = 1 + 3 ee^(-2) approx 1.406$なので、決まった1~つの状態にいる確率は$ee^(-2) slash 1.406 approx 0.096$、エネルギーが$epsilon$である確率は、その3~倍の$0.29$です。100~Kでは$beta epsilon = 1$、$z approx 2.104$で、それぞれ$0.17$、$0.52$です。

  #strong[(3)]　$ln z = ln (1 + 3 ee^(-beta epsilon))$を$beta$で微分して
  $ chevron.l E chevron.r = -(partial ln z) / (partial beta) = (3 epsilon ee^(-beta epsilon)) / (1 + 3 ee^(-beta epsilon)) $
  です。$T -> infinity$では$beta -> 0$で、4~つの状態が同じ確率になり、$chevron.l E chevron.r -> 3 epsilon slash 4$です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[到達テスト 1　解答の続き]

  #strong[(4)]　ここまでは要素1つの平均を求めました。1.0~molでは要素の数は$N=N_"A" times 1.0 "mol"$です。各要素は区別でき、互いに影響しないので、$Z = z^N$です。対数を取ると$ln Z=N ln z$なので、1~molあたりの自由エネルギーは$-R T ln z$です。
  $ F = -8.314 times 50 times ln 1.406 "J" approx -1.4 times 10^2 "J" $
  です。$S=-partial F slash partial T$では、$T$と$ln z$の両方を微分します。(3)より$partial ln z slash partial T = chevron.l E chevron.r slash (k_"B" T^2)$なので
  $ S=R (ln z+T frac(partial ln z,partial T))=R (ln z+beta chevron.l E chevron.r) $
  です。$beta chevron.l E chevron.r = 2 times 3 ee^(-2) slash 1.406 approx 0.578$を代入すると
  $ S = 8.314 times (0.341 + 0.578) "J/K" approx 7.6 "J/K" $
  です。
  ]
]

#pagebreak(weak:true)
#answer("out2", [2], kind: [到達テスト], aim: [和の頂上の項だけを残して$F = -k_"B" T ln Z$を導けること。2~次元の理想気体の分配関数を相空間の積分で求め、圧力・エネルギー・エントロピー・化学ポテンシャルを導いて3~次元とくらべられること。], back: [第2節ステップ2・3、定理、第3節ステップ1〜5、定理、#study-ref("read-3")[解説例「アルゴンの化学ポテンシャル」]、確認問題3.1・3.2])[
  #strong[(1)]　$W(E) = ee^(S(E) slash k_"B")$と書くと、和の各項は$exp(S(E) slash k_"B" - beta E)$です。大きな系では、項はいちばん大きな項のまわりに鋭く集まり、そこでは指数の肩の$E$での微分が0なので$partial S slash partial E = 1 slash T$、つまり系の温度が熱浴の温度と等しくなります。その$E^*$の項だけを残すと（山の幅の対数は$N$にくらべて無視できます）
  $ ln Z approx (S(E^*)) / k_"B" - beta E^*, quad -k_"B" T ln Z approx E^* - T S(E^*) $
  です。右辺は自由エネルギー$F = U - T S$です。

  #strong[(2)]　位置の積分は面積$A$です。運動量の成分$p_x,p_y$は独立に積分でき、どちらも
  $ integral_(-infinity)^infinity ee^(-beta p_x^2 slash (2 m)) dif p_x=sqrt(2 pi m k_"B" T) $
  となります。相空間の1区画の体積$h^2$で割ると
  $ z = 1 / h^2 integral dif x dif y integral dif p_x dif p_y ee^(-beta (p_x^2 + p_y^2) slash (2 m)) = (2 pi m k_"B" T A) / h^2 $
  です。

  #strong[(3)]　スターリングの公式で$ln N! approx N ln N - N$なので、$F = -N k_"B" T [ln (z slash N) + 1]$です。$z$は$A$に比例するので
  $ Pi = N k_"B" T (partial ln z) / (partial A) = (N k_"B" T) / A $
  です。$ln z = ln (2 pi m A slash (h^2 beta))$なので、$chevron.l E chevron.r = -N partial ln z slash partial beta = N k_"B" T$です（2乗の項が2~つ）。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[到達テスト 2　解答の続き]

  #strong[(4)]　$z$は$T$に比例するので
  $ S = -(partial F) / (partial T) = N k_"B" [ln (z / N) + 2], quad mu = (partial F) / (partial N) = -k_"B" T ln (z / N) $
  です。3~次元では$z$が$T^(3 slash 2)$に比例し、定数が$5 slash 2$になります（サッカー-テトロードの式）。

  空間の次元を$d$とすれば、$T$で微分するときに加わるのは$d slash 2$で、定数は$1+d slash 2$です。一方、$N$で微分するときは$z$が$N$によらないため、化学ポテンシャルの式はどちらの次元でも同じ形です。

  アルゴンでは$A slash N = 1.0 space "nm"^2 = 1.0 times 10^(-18) space "m"^2$、$m=40 times 1.661 times 10^(-27)$~kgなので
  $ z / N = (1.0 times 10^(-18) times 2 pi times 6.644 times 10^(-26) times 1.243 times 10^(-21)) / (6.626 times 10^(-34))^2 approx 1.2 times 10^3 $
  で、1よりずっと大きいので、古典的に扱ってかまいません。
  ]
]

#pagebreak(weak:true)
#answer("out3", [3], kind: [到達テスト], aim: [エネルギーの分散を$ln Z$の2階微分と熱容量で表し、熱容量が負にならない理由と、大きな系でゆらぎが小さいことを説明できること。調和振動子の分配関数からデュロン-プティの法則を導けること。], back: [第4節ステップ1〜3・5、定義、式を読む（符号）、#study-ref("read-4")[解説例「小さな箱の中のアルゴン」]、確認問題4.1〜4.3、第5節ステップ3、定義（調和振動子の分配関数）、第6節ステップ1、法則、#study-ref("read-6")[解説例「銅1~kgの熱容量」]])[
  #strong[(1)]　$chevron.l E chevron.r = -(1 slash Z) partial Z slash partial beta$、$chevron.l E^2 chevron.r = (1 slash Z) partial^2 Z slash partial beta^2$です。
  $ (partial^2 ln Z) / (partial beta^2) = (partial) / (partial beta) (1 / Z (partial Z) / (partial beta)) = 1 / Z (partial^2 Z) / (partial beta^2) - (1 / Z (partial Z) / (partial beta))^2 = chevron.l E^2 chevron.r - chevron.l E chevron.r^2 $

  #strong[(2)]　(1)は$-partial chevron.l E chevron.r slash partial beta$です。$dif T slash upright(d) beta = -k_"B" T^2$なので、$-partial chevron.l E chevron.r slash partial beta = k_"B" T^2 C_V$です。分散は2乗の平均なので負にならず、したがって$C_V >= 0$です。

  #strong[(3)]　$H = p^2 slash (2 m) + m omega^2 q^2 slash 2$で、2~つのガウス積分から
  $ z = 1 / h sqrt((2 pi m) / beta) sqrt((2 pi) / (beta m omega^2)) = (2 pi k_"B" T) / (h omega) $
  です。$chevron.l E chevron.r = -partial ln z slash partial beta = k_"B" T$です。原子1~つに3~つの振動子があるので、1~molで$U = 3 N_"A" k_"B" T = 3 R T$、モル熱容量は$3 R approx 24.9$~#box[J/(mol·K)]です。

  便覧の値24.3~#box[J/(mol·K)]より2.6%大きいだけで、よく合います。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　原子の数は$N = (1.0 times 10^(-9) slash 0.184) times 6.022 times 10^23 approx 3.3 times 10^15$です。振動子は$3 N$~個で、$C_V = 3 N k_"B"$、$chevron.l E chevron.r = 3 N k_"B" T$なので
  $ sigma_E / (chevron.l E chevron.r) = sqrt(k_"B" T^2 times 3 N k_"B") / (3 N k_"B" T) = 1 / sqrt(3 N) approx 1.0 times 10^(-8) $
  です。エネルギーは、温度を決めてもほとんど1~つの値に決まるので、エネルギーを決めた扱いと同じ結果になります。
  ]
]

#pagebreak(weak:true)
#answer("out4", [4], kind: [到達テスト], aim: [2乗の項1~つの平均が$k_"B" T slash 2$であることを示し、2乗の項を数えて比熱を予言できること。振動の準位間隔から振動の分の熱容量を見積もり、実測とくらべて等分配則が破れる理由を説明できること。], back: [第5節ステップ1・2、定理、ステップ4、図5.1、第6節ステップ2〜4、定義（等分配則の破れ）、図6.3、確認問題6.2・6.3、第2節確認問題2.2])[
  #strong[(1)]　$I(beta) = integral ee^(-beta a x^2 slash 2) dif x = sqrt(2 pi slash (beta a))$です。
  $ chevron.l (a x^2) / 2 chevron.r = (integral (a x^2 slash 2) ee^(-beta a x^2 slash 2) dif x) / I = -(dif ln I) / (dif beta) = 1 / (2 beta) = (k_"B" T) / 2 $

  #strong[(2)]　並進の運動量が3~項、回転が3~項（一直線でない分子は、3~つの軸のどのまわりにも慣性モーメントが0でない）、振動は3~つあり、それぞれ運動と位置の2~項で6~項、合わせて12~項です。等分配則の予言は$c_V = 6 R approx 49.9$~#box[J/(mol·K)]、振動が最低準位にとどまれば6~項で$3 R approx 24.9$~#box[J/(mol·K)]です。

  #strong[(3)]　400~Kでは$x = 5.74$、$13.2$、$13.5$で
  $ (x^2 ee^x) / (ee^x - 1)^2 approx 0.107, quad 3.4 times 10^(-4), quad 2.5 times 10^(-4) $
  です。合わせて$0.107$なので、$3 R$に$0.107 R$を足して$c_V approx 3.11 R approx 25.8$~#box[J/(mol·K)]です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　マイヤーの関係式で$c_V = 34.26 - 8.31 = 25.95$~#box[J/(mol·K)]、つまり$3.12 R$です。(3)の予言と0.5%ほどで合い、等分配則の$6 R$とは大きく違います。振動の準位の間隔が$k_"B" T$よりずっと大きく、振動はほとんどいちばん下の準位にとどまるので、エネルギーを受けとれません。エネルギーが連続な値をとるとした古典的な統計力学では、このことを説明できません。
  ]
]

#pagebreak(weak:true)
#answer("out5", [5], kind: [到達テスト], aim: [カノニカル分布から速度と速さの分布を導き、代表的な速さとその大小を説明できること。衝突を数えて圧力と、穴から出ていく分子の数を求められること。], back: [第7節ステップ1〜5、定義、#study-ref("read-7")[解説例「室温の窒素の分子の速さ」]、確認問題7.1・7.2])[
  #strong[(1)]　エネルギーは$m (v_x^2 + v_y^2) slash 2$なので、規格化して
  $ f(v_x, v_y) = m / (2 pi k_"B" T) exp(-(m (v_x^2 + v_y^2)) / (2 k_"B" T)) $
  です。速さが$v$から$v + dif v$の部分は、速度の平面の上で面積$2 pi v dif v$の輪なので
  $ F(v) = 2 pi v f = (m v) / (k_"B" T) ee^(-m v^2 slash (2 k_"B" T)) $
  です。

  #strong[(2)]　$v ee^(-m v^2 slash (2 k_"B" T))$が最大になるのは、$v_"p" = sqrt(k_"B" T slash m)$のときです。$a = m slash (2 k_"B" T)$として
  $ chevron.l v chevron.r = m / (k_"B" T) integral_0^infinity v^2 ee^(-a v^2) dif v = m / (k_"B" T) sqrt(pi) / (4 a^(3 slash 2)) = sqrt((pi k_"B" T) / (2 m)) approx 1.25 sqrt((k_"B" T) / m) $
  です。$chevron.l v^2 chevron.r = chevron.l v_x^2 chevron.r + chevron.l v_y^2 chevron.r = 2 k_"B" T slash m$なので、$v_"rms" approx 1.41 sqrt(k_"B" T slash m)$です。分布は速いほうに長くすそを引くので、平均はすその分だけ山の位置より大きく、2乗の平均はすそをさらに重く数えます。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$v_x > 0$の分子は、時間$Delta t$に面積$A$の壁に$n f dif^3 v times A v_x Delta t$~個ぶつかり、1~個が$2 m v_x$の運動量を渡します。単位時間・単位面積あたりに足すと
  $ P = 2 m n integral_(v_x > 0) v_x^2 f dif^3 v = n m chevron.l v_x^2 chevron.r = n k_"B" T $
  です。穴からは$dif N slash upright(d) t = -(n chevron.l v chevron.r slash 4) A_"穴" = -(chevron.l v chevron.r A_"穴" slash (4 V)) N$の割合で出ていくので、$N$は指数関数的に減り、初めの$1 slash ee$になるまでの時間は$4 V slash (chevron.l v chevron.r A_"穴")$です。窒素では$chevron.l v chevron.r approx 476$~m/sなので
  $ (4 V) / (chevron.l v chevron.r A_"穴") = (4 times 1.0 times 10^(-3)) / (476 times 1.0 times 10^(-10)) "s" approx 8.4 times 10^4 "s" $
  で、約23~時間です。
  ]
]

#pagebreak(weak:true)
#answer("out6", [6], kind: [到達テスト], aim: [平均自由行程とぶつかる回数を求め、輸送係数を見積もって実測とくらべられること。粘性率が圧力によらない理由と、その限界を説明できること。], back: [第8節ステップ1・2、定義（平均自由行程、輸送係数）と次の式を読む、#study-ref("read-8")[解説例「室温の空気の平均自由行程」]、よくある誤解、確認問題8.1・8.2、第7節ステップ3])[
  #strong[(1)]　$n = P slash (k_"B" T) approx 2.41 times 10^25 space "m"^(-3)$、$sigma = pi d^2 approx 1.52 times 10^(-19) space "m"^2$なので、平均自由行程は$ell = 1 slash (sqrt(2) n sigma) approx 1.9 times 10^(-7)$~mです。平均の速さは
  $ chevron.l v chevron.r = sqrt((8 k_"B" T) / (pi m)) = sqrt((8 times 4.14 times 10^(-21)) / (pi times 6.646 times 10^(-27))) "m/s" approx 1.26 times 10^3 "m/s" $
  なので、1~秒にぶつかる回数は$chevron.l v chevron.r slash ell approx 6.5 times 10^9$~回です。

  #strong[(2)]　粘性率は
  $ eta approx (m chevron.l v chevron.r) / (3 sqrt(2) sigma) = (6.646 times 10^(-27) times 1.26 times 10^3) / (3 sqrt(2) times 1.52 times 10^(-19)) "Pa·s" approx 1.3 times 10^(-5) "Pa·s" $
  で、実測の約65%です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　気体を薄くすると運ぶ分子は減りますが、平均自由行程が同じ割合でのびて、1~つの分子が遠くから運ぶので、打ち消し合います。平均自由行程が容器の大きさを超えると、分子はおもに壁にぶつかるので、この説明は使えません。$ell = 1.0$~cmになる圧力は
  $ P = (k_"B" T) / (sqrt(2) sigma ell) = (4.14 times 10^(-21)) / (sqrt(2) times 1.52 times 10^(-19) times 1.0 times 10^(-2)) "Pa" approx 1.9 "Pa" $
  で、およそ2~Paより低い圧力です。
  ]
]

#pagebreak(weak:true)
#answer("out7", [7], kind: [到達テスト], aim: [ボルツマン因子で沈む粒の数密度を求め、流れのつり合いからアインシュタインの関係式を導けること。ブラウン運動の広がりを見積もり、測った広がりからボルツマン定数とアボガドロ定数を求められること。], back: [第8節ステップ3、定義（アインシュタインの関係式）、#study-ref("read-9")[解説例「顕微鏡で見る粒の動き」]、確認問題8.3、第1節の#study-ref("read-1")[解説例「高さによる大気の密度」]])[
  #strong[(1)]　浮力を引いた重さは$m' g$、$m' = (4 slash 3) pi a^3 Delta rho = (4 slash 3) pi (2.0 times 10^(-7))^3 times 2.0 times 10^2$~kg $approx 6.70 times 10^(-18)$~kgです。ボルツマン因子から$n(z) prop ee^(-z slash z_0)$、
  $ z_0 = (k_"B" T) / (m' g) = (1.381 times 10^(-23) times 293) / (6.70 times 10^(-18) times 9.8) "m" approx 6.2 times 10^(-5) "m" $
  です。半分になる高さの差は$z_0 ln 2 approx 43$~μmです。

  #strong[(2)]　粒は抵抗とつり合う速さ$v_"d" = m' g slash b$で沈むので、下向きの流れは$n v_"d"$です。拡散の流れ$-D dif n slash upright(d) z$と打ち消し合う平衡では$-n v_"d" - D dif n slash upright(d) z = 0$で、$n prop ee^(-v_"d" z slash D)$です。(1)の$ee^(-m' g z slash (k_"B" T))$と指数を等しいとおくと、$v_"d" slash D = m' g slash (k_"B" T)$なので、$D = k_"B" T slash b$です。

  #strong[(3)]　$b = 6 pi times 1.0 times 10^(-3) times 2.0 times 10^(-7)$~N·s/m $approx 3.77 times 10^(-9)$~N·s/mなので
  $ D = (k_"B" T) / b = (4.05 times 10^(-21)) / (3.77 times 10^(-9)) space "m"^2slash"s" approx 1.07 times 10^(-12) space "m"^2slash"s" $
  です。$sqrt(2 D t) = sqrt(2 times 1.07 times 10^(-12) times 60)$~m $approx 1.1 times 10^(-5)$~mで、約11~μmです。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$D = 1.3 times 10^(-10) slash (2 times 60) space "m"^2slash"s" approx 1.08 times 10^(-12) space "m"^2slash"s"$です。$k_"B" = b D slash T$なので
  $ k_"B" = (3.77 times 10^(-9) times 1.08 times 10^(-12)) / 293 "J/K" approx 1.4 times 10^(-23) "J/K", quad N_"A" = R / k_"B" approx 6.0 times 10^23 "/mol" $
  です。
  ]
]

#pagebreak(weak:true)
#answer("out8", [8], kind: [到達テスト], aim: [浴のエントロピーを2~つの変数で展開してグランドカノニカル分布を導けること。大分配関数から粒子の数の平均・ゆらぎ・圧力を求め、表面の席と小さな体積の粒子の数に使えること。], back: [第9節ステップ1〜6、定義、定理、図9.2・9.3、#study-ref("read-10")[解説例「表面の席が埋まる割合」]、確認問題9.2・9.3、第3節の「手が止まりやすいところ」、確認問題3.3])[
  #strong[(1)]　系と浴を合わせた全体では、エネルギーも粒子の数も一定です。系が微視状態$i$にいる確率は、浴の状態数$W_"浴" (E_"全" - E_i, N_"全" - N_i)$に比例します。この対数を1次まで展開します。$dif U = T dif S - P dif V + mu dif N$を解いた
  $ dif S = 1 / T dif U + P / T dif V - mu / T dif N $
  から、$partial S_"浴" slash partial E = 1 slash T$、$partial S_"浴" slash partial N = -mu slash T$なので、$P_i prop ee^(-beta (E_i - mu N_i))$です。

  #strong[(2)]　$Z_N = (z_"並" z_"内")^N slash N!$なので、$Xi = exp(ee^(beta mu) z_"並" z_"内")$です。
  $ chevron.l N chevron.r = k_"B" T (partial ln Xi) / (partial mu) = ee^(beta mu) z_"並" z_"内", quad sigma_N^2 = k_"B" T (partial chevron.l N chevron.r) / (partial mu) = chevron.l N chevron.r $
  なので、相対的なゆらぎは$1 slash sqrt(chevron.l N chevron.r)$です。$P V = k_"B" T ln Xi = chevron.l N chevron.r k_"B" T$で、$z_"内"$が$V$によらないので、状態方程式は変わりません。化学ポテンシャルは
  $ mu = -k_"B" T ln (z_"並" / (chevron.l N chevron.r)) - k_"B" T ln z_"内" $
  で、内部のいちばん下の状態のエネルギーを0とすると$z_"内" > 1$なので、その分だけ低くなります。

  #strong[(3)]　$theta = 1.0 slash (1.0 + 5.0) approx 0.17$です。$theta = P slash (P + P_0) = 0.90$から、$P = 9 P_0 = 45$~kPaです。席は互いに独立なので、分散は席1~つの分$theta (1 - theta)$の和です。
  $ sigma_N^2 = 1.0 times 10^4 times 0.90 times 0.10 = 900, quad sigma_N / (chevron.l N chevron.r) = 30 / (9.0 times 10^3) approx 3.3 times 10^(-3) $

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$chevron.l N chevron.r = 2.45 times 10^25 times (5.0 times 10^(-9))^3 approx 3.06$です。ポアソン分布から
  $ P(3) = (3.06^3 ee^(-3.06)) / 6 approx 0.22, quad P(0) = ee^(-3.06) approx 0.047 $
  です。
  ]
]
