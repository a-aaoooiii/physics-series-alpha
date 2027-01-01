#import "/template/physics.typ": *

#ans-chapter([到達テストの解答])

#answer("out1", [1], kind: [到達テスト], aim: [自然単位系とSIを行き来し、クライン-ゴルドン方程式を導いて、どの慣性系でも同じ形であることと、非相対論の極限を示せること。], back: [#box[第1節]ステップ1の単位換算、ステップ2〜5の波動方程式と非相対論極限])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　長さは$ℏ c slash (m_p c^2) = 197.3 "MeV" dot "fm" slash 938.3 "MeV" approx 0.210$~fm、時間は
  $ ℏ / (m_p c^2) = (6.582 times 10^(-16) "eV" dot "s") / (9.383 times 10^8 "eV") approx 7.01 times 10^(-25) "s" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$(ii partial_t)^2 phi = ((-ii nabla)^2 + m^2) phi$は$-partial_t^2 phi = -nabla^2 phi + m^2 phi$なので
  $ (nabla^2 - partial_t^2 - m^2) phi = 0, quad "つまり" quad (square - m^2) phi = 0 $
  です。平面波では$nabla^2$が$-p^2$、#h(1.2pt)$partial_t^2$が$-E^2$になるので、#h(1.2pt)$-p^2 + E^2 - m^2 = 0$で、条件は$E^2 = p^2 + m^2$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$square = nabla^2 - partial_t^2$はローレンツ変換で形を変えず（入口テスト1(2)）、$m^2$はただの数です。$phi$を、ある点での値がどの慣性系でも同じスカラーとすれば、方程式は新しい系でも$(square' - m^2) phi = 0$の形になります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$partial_t phi = ee^(-ii m t) (partial_t - ii m) psi$、#h(1.2pt)$partial_t^2 phi = ee^(-ii m t) (partial_t^2 - 2 ii m partial_t - m^2) psi$なので、方程式は
  $ nabla^2 psi - partial_t^2 psi + 2 ii m partial_t psi = 0 $
  になります。$psi$の変わる速さは運動エネルギーの程度で$m$よりずっと小さいので、#h(1.2pt)$partial_t^2 psi$は$2 m partial_t psi$にくらべて落とせて、$ii partial_t psi = -nabla^2 psi slash (2 m)$です。
  ]
]

#pagebreak(weak:true)
#answer("out2", [2], kind: [到達テスト], aim: [負のエネルギーの成分が捨てられないことと、密度が負になりうることを示し、2~つの問題の原因を説明できること。], back: [#box[第2節]ステップ1の初期条件、ステップ3〜5の密度と流れ])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$t = 0$で$phi = A + B$、#h(1.2pt)$partial_t phi = -ii E_p (A - B)$（空間の因子は除く）なので
  $ A = 1 / 2 (phi + ii / E_p partial_t phi), quad B = 1 / 2 (phi - ii / E_p partial_t phi) $
  です。$B = 0$になるのは$partial_t phi = -ii E_p phi$のときだけで、2~つを自由に与えれば、一般には$B != 0$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　方程式から$partial_t^2 phi = nabla^2 phi - m^2 phi$で、
  $ partial_t rho = ii / (2 m) (phi^* partial_t^2 phi - phi partial_t^2 phi^*) = ii / (2 m) (phi^* nabla^2 phi - phi nabla^2 phi^*) $
  です。#h(1.2pt)$partial_t phi^* partial_t phi$の項と$m^2$の項は打ち消し合いました。右辺は
  $ ii / (2 m) nabla dot (phi^* nabla phi - phi nabla phi^*) = -nabla dot bold(j) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　空間の因子$ee^(ii bold(p) dot bold(x))$は絶対値が1なので、時間の部分だけで計算します。$phi^* partial_t phi$の$ee^(plus.minus 2 ii E_p t)$で振動する項は、$phi partial_t phi^*$の同じ項と引き算で消えるので
  $ rho = ii / (2 m) (-2 ii E_p abs(a)^2 + 2 ii E_p abs(b)^2) = E_p / m (abs(a)^2 - abs(b)^2) $
  です。時間によらず、#h(1.2pt)$abs(b) > abs(a)$なら負になります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　時間について2#sym.wj;階なので、はじめに$phi$と$partial_t phi$の2~つを決めなければならず、それには正と負の両方のエネルギーの成分が要ります（(1)）。また、$rho$には$partial_t phi$が入っていて、#h(1.2pt)$partial_t phi$は$phi$と別に選べるので、$rho$の符号は決まりません（(3)）。
  ]
]

#pagebreak(weak:true)
#answer("out3", [3], kind: [到達テスト], aim: [係数の条件を導いて4#sym.wj;行4#sym.wj;列が要る理由を説明し、ガンマ行列の形に直し、負にならない密度の連続の式を導けること。], back: [#box[第3節]ステップ2〜5の反交換関係、ステップ6の連続の式])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$(ii partial_t)^2 psi = (bold(alpha) dot bold(p) + beta m)^2 psi$の右辺は
  $ sum_(i, j) 1 / 2 {alpha_i, alpha_j} p_i p_j + sum_i {alpha_i, beta} p_i m + beta^2 m^2 $
  です。これが$p^2 + m^2$になるための条件は、${alpha_i, alpha_j} = 2 delta_(i j) I$、${alpha_i, beta} = 0$、$beta^2 = I$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$beta^2 = I$とエルミートであることから、固有値は$plus.minus 1$です。$alpha_1^2 = I$、$alpha_1 beta = -beta alpha_1$とトレースの巡回性から
  $ "tr" beta = "tr"(alpha_1 alpha_1 beta) = "tr"(alpha_1 beta alpha_1) = -"tr"(alpha_1 alpha_1 beta) = -"tr" beta $
  で、$"tr" beta = 0$です。$alpha_i$も同じです。固有値$plus.minus 1$の数が等しいので、行と列の数は偶数です。2#sym.wj;行2#sym.wj;列では、トレースが0のエルミート行列は$bold(a) dot bold(sigma)$（$bold(a)$は実数のベクトル）と書け、${bold(a) dot bold(sigma), bold(b) dot bold(sigma)} = 2 (bold(a) dot bold(b)) I$なので、反交換は3~次元のベクトルの直交と同じです。

  たがいに反交換する行列は3~つまでで、4~つ（$alpha_1$、$alpha_2$、$alpha_3$、$beta$）は作れません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$ii partial_t psi = (-ii bold(alpha) dot nabla + beta m) psi$に左から$beta$をかけ、$beta^2 = I$を使うと、$ii beta partial_t psi + ii beta alpha_i partial_i psi - m psi = 0$で、$(ii gamma^0 partial_0 + ii gamma^i partial_i - m) psi = 0$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　エルミート共役をとると$-ii partial_t psi^dagger = ii (partial_i psi^dagger) alpha_i + m psi^dagger beta$です。
  $ partial_t (psi^dagger psi) = psi^dagger (-alpha_i partial_i psi - ii m beta psi) + (-(partial_i psi^dagger) alpha_i + ii m psi^dagger beta) psi = -partial_i (psi^dagger alpha_i psi) $
  なので、#h(1.2pt)$partial_t rho + nabla dot bold(j) = 0$です。
  ]
]

#pagebreak(weak:true)
#answer("out4", [4], kind: [到達テスト], aim: [止まった粒子の解とスピンの対応を言い、ディラックスピノルの下の2~成分の大きさを求め、全角運動量の保存からスピン$1 slash 2$を説明できること。], back: [#box[第4節]ステップ1〜4のスピノル、ステップ5・6の全角運動量])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$bold(p)=0$では$hat(H)=beta m$です。$beta$と$Sigma_z$はともに対角行列なので、対角成分を同じ順に読み取ります。
  $ beta="diag"(1,1,-1,-1), quad Sigma_z="diag"(1,-1,1,-1) $
  $E=+m$の解は$(1,0,0,0)^upright(T)$と$(0,1,0,0)^upright(T)$に$ee^(-ii m t)$を掛けたものです。$E=-m$の解は$(0,0,1,0)^upright(T)$と$(0,0,0,1)^upright(T)$に$ee^(ii m t)$を掛けたものです。どちらの組でも$Sigma_z$の固有値は順に$+1$と$-1$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　静止エネルギーを加えると$E=1.00+0.511=1.511$~MeVです。運動量の大きさは$p=sqrt(E^2-m^2) approx 1.422$~MeVです。したがって下の2~成分と上の2~成分の大きさの比は
  $ frac(p,E+m) approx frac(1.422,1.511+0.511) approx 0.70 $
  となります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$hat(L)_z = hat(x) hat(p)_y - hat(y) hat(p)_x$と$[hat(p)_a, hat(x)_b] = -ii delta_(a b)$から、$[hat(p)_x, hat(L)_z] = -ii hat(p)_y$、$[hat(p)_y, hat(L)_z] = ii hat(p)_x$、$[hat(p)_z, hat(L)_z] = 0$です。$alpha_j$と$beta$は$hat(L)_z$と交換するので、$[hat(H), hat(L)_z] = -ii (alpha_x hat(p)_y - alpha_y hat(p)_x) = -ii (bold(alpha) times bold(p))_z != 0$で、$hat(L)_z$は保存しません。一方、$[hat(H), hat(L)_z + Sigma_z slash 2] = -ii (bold(alpha) times bold(p))_z + ii (bold(alpha) times bold(p))_z = 0$なので、$hat(L)_z + Sigma_z slash 2$は保存します。$bold(Sigma) slash 2$は角運動量の交換関係を満たし、成分の固有値は$plus.minus 1 slash 2$なので、軌道角運動量に$1 slash 2$の角運動量が加わった全角運動量が保存します。これが、ディラック方程式がスピン$1 slash 2$の粒子を表すといえる理由です。
  ]
]

#pagebreak(weak:true)
#answer("out5", [5], kind: [到達テスト], aim: [最小結合のディラック方程式から$(bold(sigma) dot bold(pi))^2$を計算してg = 2を導き、スピン共鳴の振動数を求め、陽子とのちがいを説明できること。], back: [#box[第5節]ステップ1〜4の最小結合と磁気モーメント、#study-ref("read-4")[解説例「電子のスピン共鳴」]])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$ii partial_t psi = (bold(alpha) dot (bold(p) - q bold(A)) + beta m + q A^0) psi$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$A^0 = 0$で、エネルギー$E$の解は
  $ (E - m) phi = bold(sigma) dot bold(pi) thin chi, quad (E + m) chi = bold(sigma) dot bold(pi) thin phi $
  を満たすので、$chi$を消すと$(E^2 - m^2) phi = (bold(sigma) dot bold(pi))^2 phi$です。パウリ行列の積の公式から$(bold(sigma) dot bold(pi))^2 = pi^2 + ii bold(sigma) dot (bold(pi) times bold(pi))$で
  $ (bold(pi) times bold(pi))_k = 1 / 2 epsilon_(i j k) [pi_i, pi_j] = ii q epsilon_(i j k) partial_i A_j = ii q B_k $
  なので、$(bold(sigma) dot bold(pi))^2 = pi^2 - q bold(sigma) dot bold(B)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$E = m + epsilon$（$epsilon << m$）で$E^2 - m^2 approx 2 m epsilon$なので
  $ epsilon phi = (pi^2 / (2 m) - q / (2 m) bold(sigma) dot bold(B)) phi = (pi^2 / (2 m) - 2 times q / (2 m) hat(bold(S)) dot bold(B)) phi $
  で、$g = 2$です。エネルギーの差は$2 mu_"B" B = 2 times 5.79 times 10^(-5) times 0.50 approx 5.79 times 10^(-5)$~eV、振動数は
  $ f = (5.79 times 10^(-5) "eV") / (4.14 times 10^(-15) "eV" dot "s") approx 1.4 times 10^10 "Hz" $
  （14~GHz）です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　g = 2は、電荷をもつ点の粒子をディラック方程式で表したときの予言です。陽子は点の粒子ではなく、内部に構造をもつので、大きくはずれます。
  ]
]

#pagebreak(weak:true)
#answer("out6", [6], kind: [到達テスト], aim: [パウリ方程式の近似と規格化をそろえる理由を説明し、補正の意味とスピン軌道相互作用の形を示し、水素原子での大きさを求められること。], back: [#box[第6節]ステップ2〜6の近似と規格化、ステップ8の水素原子])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　上と下の式は$ii partial_t phi = bold(sigma) dot bold(p) thin chi + V phi$、$ii partial_t chi = bold(sigma) dot bold(p) thin phi + V chi - 2 m chi$です。遅い粒子では、2~つめの式の$ii partial_t chi$と$V chi$は$2 m chi$にくらべて小さいので、$chi approx bold(sigma) dot bold(p) thin phi slash (2 m)$です。確率は$integral (phi^dagger phi + chi^dagger chi) dif V approx integral phi^dagger (1 + p^2 slash (4 m^2)) phi dif V$で、一部が下の2~成分にあります。$phi$のままでは確率の合計が1にならず、補正の演算子にエルミートでない項が残ります。$Phi = (1 + p^2 slash (8 m^2)) phi$にすると、速さの2#sym.wj;乗の次まで規格化がそろいます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　エネルギー運動量関係の展開
  $ sqrt(p^2 + m^2) = m + p^2 / (2 m) - p^4 / (8 m^3) + dots $
  の3~つめの項で、運動エネルギーの相対論の補正です。中心力では$nabla V = (dif V slash upright(d) r) bold(r) slash r$なので
  $ bold(sigma) dot (nabla V times bold(p)) = 1 / r (dif V) / (dif r) bold(sigma) dot hat(bold(L)) = 2 / r (dif V) / (dif r) hat(bold(S)) dot hat(bold(L)) $
  で、$4 m^2$で割ると$(1 slash (2 m^2)) (1 slash r) (dif V slash upright(d) r) hat(bold(L)) dot hat(bold(S))$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$V = -alpha slash r$では$dif V slash upright(d) r = alpha slash r^2$で、$hat(bold(L)) dot hat(bold(S))$は$j = 3 slash 2$で$1 slash 2$、$j = 1 slash 2$で$-1$です。差は
  $ alpha / (2 m^2) times (m^3 alpha^3) / 24 times (1 / 2 + 1) = (m alpha^4) / 32 approx 4.5 times 10^(-5) "eV" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　原子核の外では$nabla^2 (1 slash r) = 0$なので、ダーウィン項は原子核の位置にだけ値をもち、ずれは$(pi alpha slash (2 m^2)) abs(psi(bold(0)))^2$です。$l >= 1$では原点の近くで$psi$が$r^l$に比例して0になるので、s状態だけが変わります。2sでは
  $ (pi alpha) / (2 m^2) times 1 / (8 pi a^3) = (m alpha^4) / 16 approx 9.1 times 10^(-5) "eV" $
  です。
  ]
]

#pagebreak(weak:true)
#answer("out7", [7], kind: [到達テスト], aim: [海の穴が反粒子としてふるまうことを説明し、不変質量からしきいのエネルギーを求め、荷電共役を当て、海の考えの限界を述べられること。], back: [#box[第7節]ステップ2・3の穴と対生成、ステップ4〜7の荷電共役と海の限界])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　真空にくらべて、エネルギー$+E_p$、運動量$-bold(p)$、電荷$+e$で、スピンの向きも逆になります。$E_p = sqrt(p^2 + m^2)$なので、質量$m$で正の電荷の粒子、つまり電子の反粒子（陽電子）としてふるまいます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　はじめの全エネルギーは$E_gamma + m$、全運動量の大きさは$E_gamma$なので、不変質量の2#sym.wj;乗は$(E_gamma + m)^2 - E_gamma^2 = 2 E_gamma m + m^2$です。できる3~つの粒子の不変質量は、すべてが止まって見える系で最小の$3 m$なので
  $ 2 E_gamma m + m^2 >= 9 m^2 quad -> quad E_gamma >= 4 m = 2.044 "MeV" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$alpha_2 beta = -beta alpha_2$と$beta^2 = I$から
  $ C beta = ii beta alpha_2 beta = -ii beta beta alpha_2 = -ii alpha_2, quad beta C = ii beta beta alpha_2 = ii alpha_2 $
  なので、$C beta = -beta C$です。$psi^* = (0, 0, 0, 1)^upright(T) ee^(-ii m t)$に$C$をかけると$C$の4#sym.wj;列めが残り
  $ psi_"c" = (1, 0, 0, 0)^upright(T) ee^(-ii m t) $
  です。エネルギーは$+m$、$Sigma_z$の固有値は$+1$で、正のエネルギーでスピンが上向きの解です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　海の電荷とエネルギーが無限大になること、排他原理のないスピン0の粒子にも反粒子があること、対生成と対消滅で粒子の数が変わり、1~つの粒子の方程式では扱えないこと、のうち2~つを挙げればよいです。
  ]
]
