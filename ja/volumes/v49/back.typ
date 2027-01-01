#import "/template/physics.typ": *

#chapter(kind: "back", title: [到達テスト])

#test-note()[
  値の計算には関数電卓を使ってかまいません。とくに書いていなければ$c = 1$です。
]

#exercise("out1", [1], kind: [到達テスト])[
  物質のエネルギー運動量テンソルを調べます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　静止系で数の密度$n_0$、1~つの粒子の質量$m$のちりが、$x$の向きに速さ$v$で流れています。数の流れ$N^mu$を$n_0$と$v$で、$T^(0 0)$、$T^(0 x)$、$T^(x x)$を$rho_0 = m n_0$と$v$で表し、それぞれが何の密度や流れかを答えなさい。],
    [(2)　静止系で$T^(mu nu) = "diag"(rho, p, p, p)$となる流体のテンソルが$(rho + p) u^mu u^nu + p eta^(mu nu)$と書けることを確かめ、速さ0.80で動く光の気体（$p = rho slash 3$）の$T^(0 0)$は$rho$の何倍かを求めなさい。],
    [(3)　平らな時空の$partial_mu T^(mu nu) = 0$から、ゆっくり流れ、圧力の小さい流体の連続の式と、$rho (partial_t bold(v) + (bold(v) dot nabla) bold(v)) = -nabla p$を導きなさい。],
  )
]

#exercise("out2", [2], kind: [到達テスト])[
  アインシュタイン方程式の形を決めます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　方程式を$a R^(mu nu) + b g^(mu nu) R = kappa T^(mu nu)$と仮定します。#h(1.2pt)$nabla_mu T^(mu nu) = 0$と、縮約したビアンキの恒等式$nabla_mu R^(mu nu) = (1 slash 2) nabla^nu R$から、$b = -a slash 2$でなければならない理由を説明しなさい。],
    [(2)　トレースを逆にした形
      $ R_(mu nu) = kappa (T_(mu nu) - 1 / 2 g_(mu nu) T) $
      を導き、ニュートン極限の$R_(0 0) approx nabla^2 Phi$、$T_(0 0) approx rho$、$T approx -rho$から、$kappa = 8 pi G$を決めなさい。],
    [(3)　真空では$R_(mu nu) = 0$となることを示しなさい。また、エネルギーの密度が同じちりと光の気体が、どちらも全体として止まっているとき、重力の源の強さは何倍ちがいますか。],
  )
]

#exercise("out3", [3], kind: [到達テスト])[
  計量$upright(d) s^2 = -A(r) dif t^2 + B(r) dif r^2 + r^2 (dif theta^2 + sin^2 theta dif phi^2)$を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　次の4つのクリストッフェル記号を求めなさい。
      $ Gamma^t_(t r), quad Gamma^r_(t t), quad Gamma^r_(r r), quad Gamma^r_(theta theta) $
    ],
    [(2)　リッチテンソルの成分から作った
      $ B / A R_(t t) + R_(r r) = (A B)' / (r A B), quad R_(theta theta) = 1 - 1 / B + r / (2 B) (B' / B - A' / A) $
      を使い、真空の方程式から$A = 1 - r_"s" slash r$を導き、遠くで$g_(t t) approx -(1 + 2 Phi)$となることから$r_"s" = 2 G M$を決めなさい（$'$は$r$での微分）。],
    [(3)　バーコフの定理を述べ、球対称に膨らんだり縮んだりする星からは重力波が出ない理由を説明しなさい。],
  )
]

#exercise("out4", [4], kind: [到達テスト])[
  シュヴァルツシルト時空のブラックホールを調べます（$r_"s" = 2 G M$）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　動径方向の光の世界線が$upright(d) t slash upright(d) r = plus.minus 1 slash (1 - r_"s" slash r)$を満たすことを示し、$r$が$r_"s"$に近づくと光円錐がどうなるかを説明しなさい。$r < r_"s"$では、物体の$r$が必ず減っていく理由も説明しなさい。],
    [(2)　遠くで止まっていた物体が落ちるとき、$upright(d) r slash upright(d) tau = -sqrt(r_"s" slash r)$です。$r = 4 r_"s"$から$r_"s"$まで落ちる固有時を$r_"s"$で表し、$r_"s" = 30$~kmのとき何秒かを求めなさい（SIでは$r_"s" slash c$が時間の単位）。],
    [(3)　質量が太陽の$2.0 times 10^9$~倍のブラックホール（太陽の$G M_dot.o slash c^2 = 1.48$~km）のシュヴァルツシルト半径と、事象の地平線で、頭と足が2.0~m離れた人が受ける潮汐の加速度$2 G M Delta r slash r^3$を求めなさい（$c = 3.0 times 10^8$~#box[m/s]）。],
  )
]

#exercise("out5", [5], kind: [到達テスト])[
  線形化した重力を調べます（$g_(mu nu) = eta_(mu nu) + h_(mu nu)$、#h(1.2pt)$|h_(mu nu)| << 1$）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$h$の1~次のクリストッフェル記号を書き、時間によらない$h_(0 0)$だけがあるとき、$Gamma^i_(0 0) = -(1 slash 2) partial_i h_(0 0)$となることを示しなさい。$h_(0 0) = -2 Phi$なら、ゆっくり動く物体の加速度はどうなりますか。],
    [(2)　座標を$x'^mu = x^mu + xi^mu (x)$と小さく取りかえると、$h'_(mu nu) = h_(mu nu) - partial_mu xi_nu - partial_nu xi_mu$となることを示し、電磁気のゲージ変換とどう対応するかを説明しなさい。],
    [(3)　ローレンツゲージの方程式$square overline(h)_(mu nu) = -16 pi G T_(mu nu)$を、止まった質量（$T_(0 0) = rho$、ほかの成分は小さい）の時間によらない場で、#h(1.2pt)$nabla^2 Phi = 4 pi G rho$とくらべて解き、$h_(0 0) = -2 Phi$、$h_(i j) = -2 Phi delta_(i j)$を導きなさい。],
  )
]

#exercise("out6", [6], kind: [到達テスト])[
  重力波を調べます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　真空で$overline(h)_(mu nu) = A_(mu nu) cos(k_lambda x^lambda)$が$square overline(h)_(mu nu) = 0$を満たす条件と、ローレンツゲージの条件を書きなさい。重力波は何の速さで進みますか。],
    [(2)　$z$の向きに進む重力波は、TTゲージで$h_(x x) = -h_(y y) = h_+$、$h_(x y) = h_(y x) = h_times$だけで表せます。$h_(mu nu)$の10~個の成分が2~個になる理由を、条件の数で説明しなさい。],
    [(3)　$h_+ = 1.0 times 10^(-21)$、$h_times = 0$の重力波が真上から来ます。$x$#sym.wj;軸から$30 degree$の向きに3.0~km離して置いた、自由に動ける2~つの物体（糸でつるした鏡など）の距離の、変化の最大値を求めなさい。],
  )
]

#exercise("out7", [7], kind: [到達テスト])[
  重力波の放射と検出を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　遠くで$overline(h)_(i j) approx (4 G slash r) integral T_(i j) dif V$です。平らな時空の保存の式から、$I^(i j) = integral rho x^i x^j dif V$について$integral T^(i j) dif V = (1 slash 2) dot.double(I)^(i j)$を示し、4~重極公式を導きなさい。また、質量の中心の運動が重力波を出さない理由を説明しなさい。],
    [(2)　太陽の10~倍の質量のブラックホール2~つが、間隔$a = 600$~kmの円軌道を回り、$r = 3.0 times 10^24$~mの距離にあります。重力波の振動数、振幅$h_0 = 4 G^2 m_1 m_2 slash (c^4 a r)$、放射の電力$P = (32 slash 5)(c^5 slash G)(G m_1 slash c^2)^2 (G m_2 slash c^2)^2 (G M slash c^2) slash a^5$（$M = m_1 + m_2$）を求めなさい（太陽の$G M_dot.o slash c^2 = 1.48$~km、$c = 3.0 times 10^8$~#box[m/s]、$c^5 slash G = 3.6 times 10^52$~W）。],
    [(3)　腕の長さ4.0~km、光の波長$1.064 times 10^(-6)$~mの干渉計で、（2）の重力波が真上から来たとき、2~つの光の位相の差の変化$4 pi L h slash lambda$を求めなさい。],
  )
]

#exercise("out8", [8], kind: [到達テスト])[
  一様等方な宇宙を調べます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　一様で等方な宇宙の計量で、$g_(0 i) = 0$となる理由と、空間の部分が$a(t)^2 gamma_(i j) (bold(x))$の形になる理由を説明しなさい。空間の曲がり方が3~種類に限られることも説明しなさい。],
    [(2)　共動座標が一定の2~つの銀河の距離の変わる速さが、膨張率$H$と距離の積になることを示しなさい。$H = 2.2 times 10^(-18) space "s"^(-1)$のとき、距離$3.0 times 10^24$~mの銀河が遠ざかる速さを求めなさい（SI）。],
    [(3)　$z = 4.0$の銀河から届いた光は、宇宙のスケール因子が今の何倍のときに出ましたか。水素原子が出す波長121.6~nmの光は、何nmで届きますか。],
  )
]

#exercise("out9", [9], kind: [到達テスト])[
  フリードマン方程式を調べます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　FLRW計量のクリストッフェル記号のうち、$t$をふくむもので0でないのは
      $ Gamma^t_(i j) = dot(a) / a g_(i j), quad Gamma^i_(t j) = Gamma^i_(j t) = dot(a) / a delta^i_j $
      です（$i$、$j$は空間の添字）。これを使って、$R_(t t) = -3 dot.double(a) slash a$を導きなさい。止まった完全流体の$R_(t t) = 4 pi G (rho + 3 p)$と合わせて、ふつうの物質や光があるとき膨張が減速する理由を説明しなさい。],
    [(2)　$dot(rho) + 3 (dot(a) slash a)(rho + p) = 0$から、物質（$p = 0$）と放射（$p = rho slash 3$）の密度が$a$にどう依存するかを導き、物質だけの平らな宇宙で$a$が$t^(2 slash 3)$に比例することを示しなさい。],
    [(3)　膨張率が$H = 2.2 times 10^(-18) space "s"^(-1)$の時刻に、密度（質量の密度）が$1.0 times 10^(-26) space "kg/m"^3$なら、空間の曲がり$k$は$1$、$0$、#h(1.2pt)$-1$のどれですか（$G = 6.67 times 10^(-11) "N" dot "m"^2"/kg"^2$）。],
  )
]

#chapter(kind: "back", title: [SIに戻す], lead: [この巻の$c = 1$の式を、SIの式に直す方法です。])

文字を次のように置きかえると、SIの式になります。置きかえたあと、両辺の単位がそろっているかを確かめると安心です。

#vol-table(
  ([時間$t$、固有時$tau$], [$c t$、$c tau$（時間を長さで測っていた）]),
  ([速さ$v$], [$v slash c$]),
  ([長さで表した質量$G M$], [$G M slash c^2$（シュヴァルツシルト半径は$2 G M slash c^2$）]),
  ([エネルギー$E$、電力$P$], [$E slash c^2$、$P slash c^3$（#box[第7節]。連星のエネルギー$E = -G m_1 m_2 slash (2 a)$はSIでも同じ形）]),
  ([エネルギーの密度・圧力にかかる$G$], [$G slash c^4$（アインシュタイン方程式の右辺は$8 pi G T_(mu nu) slash c^4$）。エネルギーの密度を質量の密度$rho$で書くときは、$rho c^2$に置きかえる]),
)

この巻の主な式を、SIで書くと次のようになります。

#vol-table(
  ([アインシュタイン方程式], [$R_(mu nu) - (1 slash 2) g_(mu nu) R = (8 pi G slash c^4) T_(mu nu)$（#box[第2節]）]),
  ([シュヴァルツシルト解], [$upright(d) s^2 = -(1 - r_"s" slash r) c^2 dif t^2 + dif r^2 slash (1 - r_"s" slash r) + r^2 dif Omega^2$、$r_"s" = 2 G M slash c^2$（#box[第3節]）]),
  ([線形化した方程式], [$square overline(h)_(mu nu) = -(16 pi G slash c^4) T_(mu nu)$（#box[第5節]）]),
  ([4~重極公式、放射の電力], [$overline(h)_(i j) = 2 G dot.double(I)_(i j) slash (c^4 r)$、$P = (G slash (5 c^5)) chevron.l dot.triple(Q)_(i j) dot.triple(Q)_(i j) chevron.r$（#box[第7節]）]),
  ([FLRW計量], [$upright(d) s^2 = -c^2 dif t^2 + a(t)^2 (dif chi^2 + S_k (chi)^2 dif Omega^2)$（#box[第8節]）]),
  ([フリードマン方程式], [$(dot(a) slash a)^2 = (8 pi G slash 3) rho - k c^2 slash a^2$、$dot.double(a) slash a = -(4 pi G slash 3)(rho + 3 p slash c^2)$、$rho_"c" = 3 H^2 slash (8 pi G)$（$rho$は質量の密度。#box[第9節]）]),
)

#chapter(kind: "back", title: [記号と言葉])

#glossary(
  ([完全流体のエネルギー運動量テンソル], [$T^(mu nu) = (rho + p) u^mu u^nu + p g^(mu nu)$。静止系でエネルギーの密度$rho$、向きによらない圧力$p$。$p = 0$がちり、光の気体は$p = rho slash 3$], [#box[第1節]]),
  ([曲がった時空の\ 保存の式], [$nabla_mu T^(mu nu) = 0$。ゆっくりした流れでは、連続の式と、圧力や重力による加速の式になる], [#box[第1節]]),
  ([アインシュタイン\ テンソル$G_(mu nu)$], [$R_(mu nu) - (1 slash 2) g_(mu nu) R$。縮約したビアンキの恒等式から、共変発散がいつも0], [#box[第2節]]),
  ([アインシュタイン\ 方程式], [$G_(mu nu) = 8 pi G T_(mu nu)$。トレースを逆にした形は$R_(mu nu) = 8 pi G (T_(mu nu) - (1 slash 2) g_(mu nu) T)$。真空では$R_(mu nu) = 0$。止まった流体では重力の源は$rho + 3 p$], [#box[第2節]]),
  ([シュヴァルツシルト解], [真空の方程式の、静的で球対称な解$-(1 - r_"s" slash r) dif t^2 + dif r^2 slash (1 - r_"s" slash r) + r^2 dif Omega^2$。$r_"s" = 2 G M$], [#box[第3節]]),
  ([バーコフの定理], [球対称な時空の真空の部分は、天体が時間とともに変わっていても、シュヴァルツシルト解になる], [#box[第3節]]),
  ([事象の地平線], [その内側で起きたことが、外の遠くへ決して伝わらない境目の面。シュヴァルツシルト解では$r = r_"s"$], [#box[第4節]]),
  ([ブラックホール], [事象の地平線に囲まれた、光も出てこられない時空の領域], [#box[第4節]]),
  ([線形化重力], [$g_(mu nu) = eta_(mu nu) + h_(mu nu)$として、$h$の1~次まで扱う近似。$overline(h)_(mu nu) = h_(mu nu) - (1 slash 2) eta_(mu nu) h$のローレンツゲージ$partial^mu overline(h)_(mu nu) = 0$で$square overline(h)_(mu nu) = -16 pi G T_(mu nu)$], [#box[第5節]]),
  ([重力波], [真空を光の速さで伝わる$h_(mu nu)$の横波。TTゲージで、#h(1.2pt)$+$と$times$の2~つの偏り$h_+$、$h_times$をもち、距離を$h slash 2$の割合でのび縮みさせる], [#box[第6節]]),
  ([重力の4~重極放射], [質量の分布の2~次のモーメント$I_(i j)$が変わるときに出る重力波。4~重極公式$overline(h)_(i j) = (2 G slash r) dot.double(I)_(i j)$], [#box[第7節]]),
  ([重力波干渉計], [直角に置いた2~本の腕にそって光を往復させ、腕の長さの差$L h$を、往復する光の道のりの差$2 L h$として光の干渉で測る装置], [#box[第7節]]),
  ([FLRW計量], [一様等方な宇宙の計量$-upright(d) t^2 + a(t)^2 (dif chi^2 + S_k (chi)^2 dif Omega^2)$。$S_k = sin chi$、$chi$、$sinh chi$（$k = 1$、$0$、#h(1.2pt)$-1$）], [#box[第8節]]),
  ([宇宙のスケール因子$a(t)$], [共動座標の差を、時刻$t$の長さに直す因子。銀河のあいだの距離は$a$に比例する], [#box[第8節]]),
  ([共動座標], [物質と一緒に動く観測者につけた、時間で変わらない座標$(chi, theta, phi)$], [#box[第8節]]),
  ([膨張率$H$], [$H = dot(a) slash a$。共動座標が一定の2~つの銀河の距離$D$は、$dot(D) = H D$で変わる], [#box[第8節]]),
  ([宇宙論的赤方偏移], [宇宙の膨張で、光の波長が出てから届くまでにのびること。$1 + z = lambda_0 slash lambda_"e" = a(t_0) slash a(t_"e")$], [#box[第8節]]),
  ([フリードマン方程式], [$(dot(a) slash a)^2 = (8 pi G slash 3) rho - k slash a^2$。加速度は$dot.double(a) slash a = -(4 pi G slash 3)(rho + 3 p)$。ちりは$rho prop a^(-3)$、放射は$rho prop a^(-4)$], [#box[第9節]]),
  ([臨界密度], [$rho_"c" = 3 H^2 slash (8 pi G)$。密度がこれより大きければ$k = 1$、等しければ$k = 0$、小さければ$k = -1$], [#box[第9節]]),
)
