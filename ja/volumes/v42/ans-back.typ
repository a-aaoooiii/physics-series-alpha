#import "/template/physics.typ": *

#ans-chapter([到達テストの解答])

#answer("out1", [1], kind: [到達テスト], aim: [ボーア磁子の値を単位に気をつけて求め、スピンの準位の差と、それに当たる電磁波の振動数を出せること。ビームの本数から角運動量の量子数を読めること。], back: [第1節（ボーア磁子、シュテルン-ゲルラッハの実験、スピン、g因子、ステップ6）])[
  #strong[(1)]　値を入れると
  $ mu_"B" = (1.60 times 10^(-19) times 1.055 times 10^(-34)) / (2 times 9.11 times 10^(-31)) "J/T" approx 9.26 times 10^(-24) "J/T" $
  で、$1.60 times 10^(-19)$~Jで割ると$5.79 times 10^(-5)$~eV/Tです。

  #strong[(2)]　エネルギーは$g mu_"B" B m_s$で、$m_s = plus.minus 1 slash 2$の差は
  $ g mu_"B" B = 2.00 times 5.79 times 10^(-5) times 0.40 "eV" approx 4.63 times 10^(-5) "eV" $
  です。振動数は
  $ f = (g mu_"B" B) / h = (2.00 times 9.26 times 10^(-24) times 0.40) / (6.63 times 10^(-34)) "Hz" approx 1.1 times 10^10 "Hz" $
  で、約11~GHzです。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　ビームは、磁気モーメントの$z$成分の値ごと、つまり$m$の値ごとに分かれるので、本数は$2 j + 1$です。2~本なら$j = 1 slash 2$です。軌道角運動量の量子数$l$は整数なので、本数$2 l + 1$はかならず奇数で、2~本にはなりません。したがって、軌道とは別の、半整数の角運動量があります。
  ]
]

#pagebreak(weak:true)
#answer("out2", [2], kind: [到達テスト], aim: [パウリ行列の積と反交換子を計算し、$bold(n) dot bold(sigma)$の固有値を導き、スピン状態の向きと、別の向きで測ったときの確率を求められること。], back: [第2節（パウリ行列、反交換子、スピン状態と向きの定理、別の向きで測る確率）])[
  #strong[(1)]　行列のかけ算で
  $ sigma_x sigma_y = mat(0, 1; 1, 0) mat(0, -ii; ii, 0) = mat(ii, 0; 0, -ii) = ii sigma_z, quad sigma_y sigma_x = mat(-ii, 0; 0, ii) = -ii sigma_z $
  なので、${sigma_x, sigma_y} = ii sigma_z - ii sigma_z = 0$です。

  #strong[(2)]　第2節の積の公式$(bold(a) dot bold(sigma))(bold(b) dot bold(sigma)) = (bold(a) dot bold(b)) I + ii (bold(a) times bold(b)) dot bold(sigma)$で$bold(a) = bold(b) = bold(n)$とおくと
  $ (bold(n) dot bold(sigma))^2 = (bold(n) dot bold(n)) I + ii (bold(n) times bold(n)) dot bold(sigma) = I $
  です（$bold(n) times bold(n) = 0$）。固有ベクトル$v$では$(bold(n) dot bold(sigma))^2 v = lambda^2 v = v$なので$lambda = plus.minus 1$で、トレース（固有値の和）が$n_z - n_z = 0$なので、$+1$と$-1$が1~つずつです。

  #strong[(3)]　$a = 1 slash sqrt(2)$、$b = ii slash sqrt(2)$で、$a^* b = ii slash 2$です。
  $ chevron.l sigma_x chevron.r = 2 op("Re") (a^* b) = 0, quad chevron.l sigma_y chevron.r = 2 op("Im") (a^* b) = 1, quad chevron.l sigma_z chevron.r = |a|^2 - |b|^2 = 0 $
  なので、$+y$の向きのスピンです。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$bold(n) = (sin 60 degree, 0, cos 60 degree)$、測る向きは$bold(m) = (1, 0, 0)$なので
  $ P_+ = 1 / 2 (1 + bold(m) dot bold(n)) = 1 / 2 (1 + sqrt(3) / 2) approx 0.93 $
  です。
  ]
]

#pagebreak(weak:true)
#answer("out3", [3], kind: [到達テスト], aim: [ハイゼンベルク描像で歳差を導き、陽子と電子の歳差の振動数を見積もり、回る座標系とステップ5の式から反転の時刻と確率の最大値を求められること。], back: [第3節（スピンの歳差、磁気共鳴、ステップ3〜5、#study-ref("read-3")[解説例「MRIと陽子の磁気共鳴」]）])[
  #strong[(1)]　ハイゼンベルク描像では、第3節ステップ2の式の期待値を、はじめの値$chevron.l S_x chevron.r = ℏ slash 2$、$chevron.l S_y chevron.r = 0$でとれば、下の式になります。状態で確かめると、$lr(|arrow.t chevron.r)$には$ee^(-ii omega_0 t slash 2)$、$lr(|arrow.b chevron.r)$には$ee^(ii omega_0 t slash 2)$がかかるので、$a = ee^(-ii omega_0 t slash 2) slash sqrt(2)$、$b = ee^(ii omega_0 t slash 2) slash sqrt(2)$で、$a^* b = ee^(ii omega_0 t) slash 2$です。
  $ chevron.l S_x chevron.r = ℏ / 2 cos omega_0 t, quad chevron.l S_y chevron.r = ℏ / 2 sin omega_0 t $
  で、スピンは$x y$面の中を、$+x$から$+y$の向きへ角振動数$omega_0$で回ります。

  #strong[(2)]　陽子は$42.58 times 7.0$~MHz $approx 298$~MHzです。電子は、問題1の$mu_"B"$と$h$を使って
  $ f = (g mu_"B" B) / h = (2.00 times 9.26 times 10^(-24) times 0.35) / (6.63 times 10^(-34)) "Hz" approx 9.8 times 10^9 "Hz" $
  です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　回る座標系では
  $ hat(H)' = Delta hat(S)_z + omega_1 hat(S)_x quad (Delta = omega_0 - omega) $
  で時刻によらず、$P_arrow.b = (omega_1^2 slash Omega^2) sin^2 (Omega t slash 2)$（$Omega = sqrt(Delta^2 + omega_1^2)$）です。共鳴（$Delta = 0$）では$P_arrow.b = sin^2 (omega_1 t slash 2)$で、初めて1になるのは$omega_1 t = pi$のときです。
  $ t = pi / omega_1 = 1 / (2 times 500) "s" = 1.0 "ms" $
  $Delta = sqrt(3) omega_1$では$Omega = sqrt(Delta^2 + omega_1^2) = 2 omega_1$です。いちばん大きな値は$omega_1^2 slash Omega^2 = 1 slash 4$で、初めてそうなるのは$Omega t = pi$、つまり$t = pi slash (2 omega_1) = 0.50$~msのときです。
  ]
]

#pagebreak(weak:true)
#answer("out4", [4], kind: [到達テスト], aim: [2~つのスピンの状態の規格化と、積の形かどうかを確かめ、片方を測ったあとの状態と、2~つの結果の相関を求められること。], back: [第4節（テンソル積、積の形に書ける条件、片方の測定）、第2節（$x$の向きの状態）])[
  #strong[(1)]　係数の絶対値の2乗の和は$4 times 1 slash 4 = 1$です。係数の行列式は
  $ c_(arrow.t arrow.t) c_(arrow.b arrow.b) - c_(arrow.t arrow.b) c_(arrow.b arrow.t) = 1 / 2 times (-1 / 2) - 1 / 2 times 1 / 2 = -1 / 2 != 0 $
  なので、積の形に書けません。積の形なら、係数の2つの行は比例します。ここでは第1列の符号が同じで、第2列の符号は逆です。

  #strong[(2)]　$arrow.t$の確率は$1 slash 4 + 1 slash 4 = 1 slash 2$で、出たあとの状態は
  $ 1 / sqrt(2) (lr(|arrow.t arrow.t chevron.r) + lr(|arrow.t arrow.b chevron.r)) = lr(|arrow.t chevron.r) times.o 1 / sqrt(2) (lr(|arrow.t chevron.r) + lr(|arrow.b chevron.r)) $
  なので、粒子2は$+x$の向きの状態$lr(|+ chevron.r)$です。$arrow.b$も確率$1 slash 2$で、出たあとの粒子2は$(lr(|arrow.t chevron.r) - lr(|arrow.b chevron.r)) slash sqrt(2) = lr(|- chevron.r)$です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　(2)から、結果は$(arrow.t, +)$か$(arrow.b, -)$しか出ないので、積はいつも$+1$で、平均も$+1$です。

  確率で書くと$P(+,+)=P(-,-)=1 slash 2$で、符号の違う2通りの確率は0です。片方だけを見れば正負が半々でも、組にすると結果が一致します。
  ]
]

#pagebreak(weak:true)
#answer("out5", [5], kind: [到達テスト], aim: [$hat(bold(S))_1 dot hat(bold(S))_2$の値を使って準位を求め、和の交換関係を示し、合成の規則で状態を数え、入れかえに対する対称性を、下げる演算子と状態の数から決められること。], back: [第5節（ステップ1、3重項と1重項、$hat(bold(S))_1 dot hat(bold(S))_2$の値、角運動量の合成の規則、入れかえたときの符号）])[
  #strong[(1)]　$|S, M chevron.r$は$hat(bold(S))_1 dot hat(bold(S))_2$と$hat(S)_(1 z) + hat(S)_(2 z)$の両方の固有状態なので、そのまま$hat(H)$の固有状態です。エネルギーは、3重項が$A ℏ^2 slash 4 + M ℏ omega_0$（$M = 1, 0, -1$）、1重項が$-3 A ℏ^2 slash 4$です。$A ℏ^2 slash 4 - ℏ omega_0 = -3 A ℏ^2 slash 4$から、$omega_0 = A ℏ$です。

  #strong[(2)]　違う粒子（違う自由度）の演算子は交換するので、粒子1どうしと粒子2どうしの項だけが残り
  $ [hat(J)_x, hat(J)_y] = [hat(J)_(1 x), hat(J)_(1 y)] + [hat(J)_(2 x), hat(J)_(2 y)] = ii ℏ (hat(J)_(1 z) + hat(J)_(2 z)) = ii ℏ hat(J)_z $
  です（ほかの組も同じ）。$J$は$5 slash 2$、$3 slash 2$、$1 slash 2$で、状態の数は$6 + 4 + 2 = 12 = 4 times 3$です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　入れかえると、$|1 chevron.r |1 chevron.r$は変わらず、$|1, 1 chevron.r$は$(|0 chevron.r |1 chevron.r - |1 chevron.r |0 chevron.r) slash sqrt(2) = -|1, 1 chevron.r$になります。$hat(J)_- = hat(J)_(1 -) + hat(J)_(2 -)$は入れかえで変わらないので、下げてできる状態は、いちばん上の状態と同じ性質をもちます。$J = 2$の5~つの状態は入れかえで変わらず、$J = 1$の3~つは$-1$~倍になります。$-1$~倍になる状態は3~つしかないので$J = 1$で尽きていて、入れかえで変わらない6~つのうち、残りの1~つが$J = 0$の状態です。
  ]
]

#pagebreak(weak:true)
#answer("out6", [6], kind: [到達テスト], aim: [下げる演算子でクレブシュ-ゴルダン係数を求め、0になる係数の理由を言い、2乗を確率として読み、合成した状態での磁気モーメントの期待値を計算できること。], back: [第6節（最初の「式を読む」、係数の求め方、図6.1の表、確率）、第1節（g因子）])[
  #strong[(1)]　$sqrt(2) |1, 1 chevron.r = |1 chevron.r |0 chevron.r - |0 chevron.r |1 chevron.r$に$hat(J)_- = hat(J)_(1 -) + hat(J)_(2 -)$をほどこすと
  $ hat(J)_- (|1 chevron.r |0 chevron.r - |0 chevron.r |1 chevron.r) = sqrt(2) ℏ (|0 chevron.r |0 chevron.r + |1 chevron.r lr(|-1 chevron.r) - lr(|-1 chevron.r) |1 chevron.r - |0 chevron.r |0 chevron.r) $
  で、$|0 chevron.r |0 chevron.r$は打ち消し合います。左辺は係数の式から$sqrt(2) times sqrt(2) ℏ |1, 0 chevron.r = 2 ℏ |1, 0 chevron.r$なので、$|1, 0 chevron.r = (|1 chevron.r lr(|-1 chevron.r) - lr(|-1 chevron.r) |1 chevron.r) slash sqrt(2)$です。

  #strong[(2)]　$|3 slash 2, -1 slash 2 chevron.r = sqrt(1 slash 3) lr(|-1 chevron.r) lr(|arrow.t chevron.r) + sqrt(2 slash 3) |0 chevron.r lr(|arrow.b chevron.r)$なので、$+ℏ slash 2$の確率は$1 slash 3$です。$|1 chevron.r lr(|arrow.b chevron.r)$は$hat(J)_z$が$ℏ slash 2$の固有状態なので、$-ℏ slash 2$の固有状態とは直交し、係数は0です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$hat(L)_z + 2 hat(S)_z$は積の基底では対角（値は$(m_l + 2 m_s) ℏ$）なので、係数の2乗で重みをつけて足します（$ℏ$を単位に）。
  $ |3 slash 2, 3 slash 2 chevron.r & : quad 1 + 2 times 1 / 2 = 2 \
    |3 slash 2, 1 slash 2 chevron.r & : quad 2 / 3 (0 + 1) + 1 / 3 (1 - 1) = 2 / 3 \
    |1 slash 2, 1 slash 2 chevron.r & : quad 2 / 3 (1 - 1) + 1 / 3 (0 + 1) = 1 / 3 $
  で、$chevron.l mu_z chevron.r$は$-2 mu_"B"$、$-2 mu_"B" slash 3$、$-mu_"B" slash 3$です。$M$で割ると、$J = 3 slash 2$の2~つはどちらも$-4 mu_"B" slash 3$、$J = 1 slash 2$は$-2 mu_"B" slash 3$です。同じ$J$の中では$M$に比例し、その比は$J$によって違います。
  ]
]

#pagebreak(weak:true)
#answer("out7", [7], kind: [到達テスト], aim: [もつれた状態の相関を向きごとに求め、前もって決まった値と局所性からベルの不等式を導いて、1重項が破ることを示し、片方だけの確率が変わらないことから信号を送れない理由を説明できること。], back: [第7節（1重項の相関、ステップ3・4、ベルの不等式、手が止まりやすいところ）、第5節（3重項の$|1, 0 chevron.r$）])[
  #strong[(1)]　$z$では$arrow.t arrow.b$か$arrow.b arrow.t$しか出ないので、相関は$-1$です。$x$の向きの状態で書き直すと
  $ 1 / sqrt(2) (lr(|arrow.t arrow.b chevron.r) + lr(|arrow.b arrow.t chevron.r)) = 1 / sqrt(2) (lr(|+ + chevron.r) - lr(|- - chevron.r)) $
  で、$+ +$か$- -$しか出ないので、相関は$+1$です。

  #strong[(2)]　$E(bold(a), bold(b)) = E(bold(b), bold(c)) = -cos 30 degree approx -0.866$、$E(bold(a), bold(c)) = -cos 60 degree = -0.5$です。左辺は$abs(-0.866 + 0.5) approx 0.37$、右辺は$1 - 0.866 approx 0.13$で、左辺のほうが大きく、不等式は破れています。

  #strong[(3)]　指示書$lambda$（割合$p_lambda$）で、粒子1の結果$A(bold(a), lambda) = plus.minus 1$が遠くの向きによらず決まり、同じ向きでかならず逆なので$B(bold(b), lambda) = -A(bold(b), lambda)$です。$A(bold(a), lambda)$を$A_a$と書くと$A_b^2 = 1$から
  $ E(bold(a), bold(b)) - E(bold(a), bold(c)) = -sum_lambda p_lambda (A_a A_b - A_a A_c) = -sum_lambda p_lambda A_a A_b (1 - A_b A_c) $
  で、$abs(A_a A_b) = 1$、$1 - A_b A_c >= 0$です。両辺の絶対値をとると\ $abs(E(bold(a), bold(b)) - E(bold(a), bold(c))) <= sum_lambda p_lambda (1 - A_b A_c) = 1 + E(bold(b), bold(c))$です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$bold(a)$と$bold(b)$のなす角を$theta$とすると、粒子2で$+1$が出る確率は
  $ P(+, +) + P(-, +) = 1 / 2 sin^2 theta / 2 + 1 / 2 cos^2 theta / 2 = 1 / 2 $
  で、$bold(a)$によりません。粒子1を測らないときも、1重項の粒子2は$+1$と$-1$が同じ確率で出ます。

  粒子2の側の人には、粒子1の測定方向をどう変えても同じ確率しか見えないので、信号を受け取れません。
  ]
]
