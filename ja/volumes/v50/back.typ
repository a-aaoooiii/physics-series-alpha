#import "/template/physics.typ": *

#chapter(kind: "back", title: [到達テスト])

#test-note()[
  値の計算には関数電卓を使ってかまいません。とくに書いていなければ$ℏ = c = 1$です。
]

#exercise("out1", [1], kind: [到達テスト])[
  自然単位系とクライン-ゴルドン方程式を調べます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　陽子の質量938.3~MeVについて、長さ$1 slash m_p$をfmで、時間$1 slash m_p$を秒で求めなさい（$ℏ c = 197.3$~#box[MeV·fm]、$ℏ = 6.582 times 10^(-16)$~#box[eV·s]）。],
    [(2)　$E^2 = p^2 + m^2$に$E -> ii partial_t$、$bold(p) -> -ii nabla$を入れて、クライン-ゴルドン方程式を導きなさい。平面波$ee^(ii (bold(p) dot bold(x) - E t))$が解になる条件も求めなさい。],
    [(3)　クライン-ゴルドン方程式が、どの慣性系でも同じ形である理由を説明しなさい。],
    [(4)　$phi = ee^(-ii m t) psi$とおき、$psi$が時間とともにゆっくり変わるとして、シュレディンガー方程式を導きなさい。落とす項と、落としてよい理由も答えなさい。],
  )
]

#exercise("out2", [2], kind: [到達テスト])[
  クライン-ゴルドン方程式の問題を調べます（自由な粒子）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　運動量$bold(p)$の成分を$A ee^(ii (bold(p) dot bold(x) - E_p t)) + B ee^(ii (bold(p) dot bold(x) + E_p t))$と書きます。$t = 0$で$phi$と$partial_t phi$を自由に与えると、一般には$B != 0$になることを示しなさい。],
    [(2)　$rho = (ii slash (2 m))(phi^* partial_t phi - phi partial_t phi^*)$と$bold(j) = (phi^* nabla phi - phi nabla phi^*) slash (2 m ii)$が、連続の式を満たすことを示しなさい。],
    [(3)　$phi = a ee^(ii (bold(p) dot bold(x) - E_p t)) + b ee^(ii (bold(p) dot bold(x) + E_p t))$の$rho$を求め、時間によらないことと、負になりうることを示しなさい。],
    [(4)　(1)と(3)の2~つの問題が、どちらも方程式が時間について2#sym.wj;階であることから来る理由を説明しなさい。],
  )
]

#exercise("out3", [3], kind: [到達テスト])[
  ディラック方程式を調べます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$ii partial_t psi = (bold(alpha) dot bold(p) + beta m) psi$の両辺にもう1~回$ii partial_t$をかけて、各成分がクライン-ゴルドン方程式を満たすための、$alpha_i$と$beta$の条件を導きなさい。],
    [(2)　(1)の条件を満たすエルミート行列は、固有値が$plus.minus 1$でトレースが0であることを示し、2#sym.wj;行2#sym.wj;列の行列では足りない理由を説明しなさい。],
    [(3)　$gamma^0 = beta$、$gamma^i = beta alpha_i$として、ディラック方程式を$(ii gamma^mu partial_mu - m) psi = 0$の形に直しなさい。],
    [(4)　$alpha_i$、$beta$がエルミートであることを使って、$rho = psi^dagger psi$、$bold(j) = psi^dagger bold(alpha) psi$が連続の式を満たすことを示しなさい。],
  )
]

#exercise("out4", [4], kind: [到達テスト])[
  ディラック方程式の解を調べます（ディラック表示）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　止まった粒子の4~つの解を求め、それぞれのエネルギーと$Sigma_z$の固有値を答えなさい。],
    [(2)　運動エネルギー1.00~MeVの電子のディラックスピノルで、下の2~成分と上の2~成分の大きさの比を求めなさい（$m = 0.511$~MeV）。],
    [(3)　$[hat(H), hat(L)_z] = -ii (bold(alpha) times bold(p))_z$を導き、$[hat(H), Sigma_z slash 2] = ii (bold(alpha) times bold(p))_z$と合わせて、保存するのは$hat(L)_z$ではなく$hat(L)_z + Sigma_z slash 2$であることを示しなさい。ディラック方程式がスピン$1 slash 2$の粒子を表すといえる理由も説明しなさい。],
  )
]

#exercise("out5", [5], kind: [到達テスト])[
  電磁場の中のディラック方程式を調べます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　電荷$q$の粒子のディラック方程式に、最小結合で電磁場を入れた式を書きなさい。],
    [(2)　磁場だけがあるとき、エネルギー$E$の解の上の2~成分が$(E^2 - m^2) phi = (bold(sigma) dot bold(pi))^2 phi$を満たすことを示し、$(bold(sigma) dot bold(pi))^2 = pi^2 - q bold(sigma) dot bold(B)$を導きなさい（$[pi_i, pi_j] = ii q (partial_i A_j - partial_j A_i)$は使ってよい）。],
    [(3)　非相対論の極限からg = 2を示しなさい。磁場0.50~Tの中の電子で、スピンの向きによるエネルギーの差と、それにあたる電磁波の振動数を求めなさい（$mu_"B" = 5.79 times 10^(-5)$~#box[eV/T]、$h = 4.14 times 10^(-15)$~#box[eV·s]）。],
    [(4)　陽子のg因子は5.59で、ディラック方程式の予言の2から大きくはずれます。その理由を説明しなさい。],
  )
]

#exercise("out6", [6], kind: [到達テスト])[
  非相対論極限を調べます（磁場はない）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$psi$の上と下の2~成分を$ee^(-ii m t) phi$、$ee^(-ii m t) chi$とおいて、遅い粒子では$chi approx bold(sigma) dot bold(p) thin phi slash (2 m)$となることを示しなさい。速さの2#sym.wj;乗の次の補正を考えるとき、$phi$ではなく$Phi = (1 + p^2 slash (8 m^2)) phi$を波動関数にする理由も説明しなさい。],
    [(2)　補正の1~つ$-p^4 slash (8 m^3)$の意味を、エネルギー運動量関係から説明しなさい。また、中心力$V(r)$では、$bold(sigma) dot (nabla V times bold(p)) slash (4 m^2)$が$(1 slash (2 m^2)) (1 slash r) (dif V slash upright(d) r) hat(bold(L)) dot hat(bold(S))$になることを示しなさい。],
    [(3)　水素原子の2pで、$j = 3 slash 2$と$j = 1 slash 2$のスピン軌道相互作用のエネルギーの差を求めなさい（$chevron.l 1 slash r^3 chevron.r = 1 slash (24 a^3)$、$a = 1 slash (m alpha)$、$m alpha^4 = 1.45 times 10^(-3)$~eV）。],
    [(4)　ダーウィン項がs状態のエネルギーだけを変える理由を説明し、水素原子の2sでのずれを求めなさい（#h(1.2pt)$abs(psi(bold(0)))^2 = 1 slash (8 pi a^3)$#h(1.2pt)）。],
  )
]

#exercise("out7", [7], kind: [到達テスト])[
  反粒子を調べます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　負のエネルギーの状態がすべて埋まっていると考えるとき、エネルギー$-E_p$、運動量$bold(p)$、電荷$-e$の電子が1~つ欠けた状態が、どんな粒子としてふるまうかを説明しなさい。],
    [(2)　止まった電子に光子が当たって、電子・電子・陽電子の3~つができる反応のしきいのエネルギーを、不変質量から求めなさい（$m = 0.511$~MeV）。],
    [(3)　$C = ii gamma^2$について$C beta = -beta C$を示しなさい。負のエネルギーでスピンが下向きの止まった解$psi = (0, 0, 0, 1)^upright(T) ee^(ii m t)$に荷電共役を当てると、正のエネルギーでスピンが上向きの解になることを確かめなさい。],
    [(4)　負のエネルギーの状態が埋まっているという考えの限界を、2~つ挙げなさい。],
  )
]

#chapter(kind: "back", title: [SIに戻す], lead: [この巻の$ℏ = c = 1$の式を、SIの式に直す方法です。])

自然単位系の式をSIに戻すには、各項の単位がそろうように$ℏ$と$c$を補います。目安は次のとおりです。補ったあと、両辺の単位がそろっているかを確かめると安心です。

#vol-table(
  ([エネルギー、質量、運動量], [$E$、$m c^2$、$p c$（どれもエネルギーの単位にそろえる）]),
  ([時間、長さ], [$t slash ℏ$、$x slash (ℏ c)$がエネルギーの逆数になる（例：$ee^(-ii E t)$は$ee^(-ii E t slash ℏ)$、$1 slash m$の長さは$ℏ slash (m c)$）]),
  ([演算子], [$ii partial_t -> ii ℏ partial_t$、#h(1.2pt)$-ii nabla -> -ii ℏ nabla$]),
  ([電荷とポテンシャル], [$alpha = e^2 slash (4 pi epsilon_0 ℏ c)$。水素原子の$V = -alpha slash r$は$-e^2 slash (4 pi epsilon_0 r)$。$q A^0$はスカラーポテンシャル$phi_"e"$で$q phi_"e"$]),
)

この巻の主な式を、SIで書くと次のようになります（スカラーポテンシャルを$phi_"e"$と書きます）。

#vol-table(
  ([クライン-ゴルドン方程式], [$(nabla^2 - (1 slash c^2) partial_t^2 - m^2 c^2 slash ℏ^2) phi = 0$（#box[第1節]）]),
  ([ディラック方程式], [$ii ℏ partial_t psi = (c bold(alpha) dot bold(p) + beta m c^2) psi$（#box[第3節]）]),
  ([電磁場との結合], [$ii ℏ partial_t psi = (c bold(alpha) dot (bold(p) - q bold(A)) + beta m c^2 + q phi_"e") psi$（#box[第5節]）]),
  ([パウリ方程式], [$ii ℏ partial_t phi = (pi^2 slash (2 m) - (q ℏ slash (2 m)) bold(sigma) dot bold(B) + q phi_"e") phi$（#box[第6節]）]),
  ([非相対論極限の補正], [$-p^4 slash (8 m^3 c^2)$、$(ℏ slash (4 m^2 c^2)) bold(sigma) dot (nabla V times bold(p))$、$(ℏ^2 slash (8 m^2 c^2)) nabla^2 V$（#box[第6節]）]),
)

#chapter(kind: "back", title: [記号と言葉])

#glossary(
  ([自然単位系], [$ℏ = c = 1$とする単位。エネルギー・運動量・質量をeVで、長さと時間を$"eV"^(-1)$で測る。$ℏ c = 197.3$~#box[MeV·fm]], [#box[第1節]]),
  ([微細構造定数$alpha$], [$e^2 slash (4 pi epsilon_0 ℏ c) = 1 slash 137.0$。電磁気の力の強さを表す、単位のない数], [#box[第1節]]),
  ([クライン-ゴルドン#box[方程式]], [$(square - m^2) phi = 0$、$square = nabla^2 - partial_t^2$。$E^2 = p^2 + m^2$を波の方程式にしたもの], [#box[第1節]]),
  ([負エネルギー解の問題], [クライン-ゴルドン方程式のように、相対論的な波動方程式に捨てられない$E <= -m$の解があると、エネルギーに下限がなく、1~つの粒子の方程式として読むと安定な状態がないこと], [#box[第2節]]),
  ([$E_p$], [$sqrt(p^2 + m^2)$。運動量$bold(p)$の自由な粒子の、正のエネルギー], [#box[第2節]]),
  ([ディラック方程式], [$ii partial_t psi = (bold(alpha) dot bold(p) + beta m) psi$。$alpha_i$、$beta$は、たがいに反交換し、2#sym.wj;乗が$I$の4#sym.wj;行4#sym.wj;列のエルミート行列], [#box[第3節]]),
  ([ディラック表示], [$beta = "diag"(I, -I)$、$alpha_i$は非対角のブロックに$sigma_i$を置いた行列], [#box[第3節]]),
  ([ガンマ行列$gamma^mu$], [$gamma^0 = beta$、$gamma^i = beta alpha_i$。${gamma^mu, gamma^nu} = -2 eta^(mu nu)$で、ディラック方程式は$(ii gamma^mu partial_mu - m) psi = 0$], [#box[第3節]]),
  ([ディラックスピノル], [自由な粒子の正のエネルギーの解の成分。$u = sqrt(E + m) (phi_s, bold(sigma) dot bold(p) thin phi_s slash (E + m))$、$u^dagger u = 2 E$], [#box[第4節]]),
  ([スピンの演算子$bold(Sigma) slash 2$], [$Sigma_k = "diag"(sigma_k, sigma_k)$。力を受けない粒子や中心力の中で保存するのは$hat(bold(L)) + bold(Sigma) slash 2$], [#box[第4節]]),
  ([ディラック方程式のg=2], [最小結合で電磁場を入れたディラック方程式は、非相対論の極限で$-(q slash (2 m)) bold(sigma) dot bold(B)$の項を含み、スピンのg因子を2と予言する（電子の実験の値は2.0023）], [#box[第5節]]),
  ([パウリ方程式], [$ii partial_t phi = (pi^2 slash (2 m) - (q slash (2 m)) bold(sigma) dot bold(B) + q A^0) phi$。電磁場の中のスピン$1 slash 2$の粒子の、非相対論の方程式], [#box[第6節]]),
  ([2~成分の波動関数$Phi$], [$(1 + p^2 slash (8 m^2)) phi$。速さの2#sym.wj;乗の次まで、確率の規格化を正しくした非相対論の波動関数], [#box[第6節]]),
  ([ダーウィン項], [非相対論極限の補正$(1 slash (8 m^2)) nabla^2 V$。水素原子ではs状態だけを上げる], [#box[第6節]]),
  ([反粒子], [ある粒子と同じ質量とスピンをもち、電荷と、スピンに対する磁気モーメントの向きが逆の粒子。電子の反粒子が陽電子], [#box[第7節]]),
  ([ディラックの海], [負のエネルギーの状態がすべて電子で埋まっているとする考え。その穴が陽電子としてふるまう], [#box[第7節]]),
  ([対生成、対消滅], [$2 m$以上のエネルギーで粒子と反粒子が1~組できること。粒子と反粒子が1~組消えて、光などになること], [#box[第7節]]),
  ([荷電共役], [$psi_"c" = ii gamma^2 psi^*$。電荷$q$の解を、電荷$-q$の解に読みかえる], [#box[第7節]]),
)
