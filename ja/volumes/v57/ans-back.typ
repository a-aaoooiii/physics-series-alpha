#import "/template/physics.typ": *

#ans-chapter([到達テストの解答])

#answer("out1", [1], kind: [到達テスト], aim: [クォークの電荷から粒子の電荷を求め、保存則で反応を判定し、力の強さをくらべ、崩壊幅と2体の崩壊の運動量を計算できること。], back: [#box[第1節]ステップ2・5・6の電荷と保存則、#box[第2節]ステップ1・2・6の崩壊幅と運動量])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　uは$+2 slash 3$、dとsは$-1 slash 3$なので
  $ p : 2 / 3 + 2 / 3 - 1 / 3 = 1, quad n : 2 / 3 - 1 / 3 - 1 / 3 = 0, quad Delta^(++) : 3 times 2 / 3 = 2, quad Omega^- : 3 times (-1 / 3) = -1 $
  です。$p -> e^+ + pi^0$では、バリオン数が1から0に変わる（電子のレプトン数も0から$-1$に変わる）ので、起こりません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　どちらの力も距離の2#sym.wj;乗に反比例するので、比は距離によらず
  $ (G m_p^2) / (e^2 slash (4 pi epsilon_0)) = (6.674 times 10^(-11) times (1.673 times 10^(-27))^2) / (2.307 times 10^(-28)) approx (1.868 times 10^(-64)) / (2.307 times 10^(-28)) approx 8.1 times 10^(-37) $
  です。重力は、電気の力より36~けたほど弱いのです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　寿命と分岐比は
  $ tau = ℏ / Gamma = (6.582 times 10^(-25)) / 2.495 "s" med approx 2.6 times 10^(-25) "s", quad B = 84.0 / 2495 approx 0.034 $
  で、分岐比は3.4%です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$m_nu = 0$では、$p = (m_K^2 - m_mu^2) slash (2 m_K)$なので
  $ p = (493.7^2 - 105.7^2) / (2 times 493.7) "MeV" med = 232567 / 987.4 "MeV" med approx 235.5 "MeV" $
  です。
  ]
]

#pagebreak(weak:true)
#answer("out2", [2], kind: [到達テスト], aim: [Cパリティの選択則を崩壊に当てはめ、アイソスピンの合成の係数から崩壊の比を求め、電荷の式を確かめられること。], back: [#box[第3節]ステップ4・5のCパリティと#box[第4節]ステップ3〜5のアイソスピンの合成と電荷])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　Cパリティは掛け算で決まり、光子$n$~個の状態では$(-1)^n$です。電磁相互作用はCパリティを保存するので、はじめの$pi^0$の$+1$と同じでなければなりません。2~個では$(-1)^2 = +1$で起こり、3~個では$(-1)^3 = -1$なので起こりません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$l = 0$では$C = (-1)^S$です。$S = 0$は$C = +1$で、2~つの光子（#h(1.2pt)$+1$）に崩れます。$S = 1$は$C = -1$で、3~つの光子に崩れます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　崩壊の振幅は、それぞれの状態の係数に比例します（$hat(T)$がアイソスピンと交換するので、同じ$A_(3 slash 2)$がかかる）。起こりやすさは係数の2#sym.wj;乗の比で
  $ Gamma(p pi^0) : Gamma(n pi^+) = 2 / 3 : 1 / 3 = 2 : 1 $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　uは$I_3 = +1 slash 2$、sは$I_3 = 0$なので$I_3 = 1$です。バリオン数$B = 1$、ストレンジネス$S = -1$なので$Y = 0$で、$Q = 1 + 0 = 1$です。クォークの電荷の和$2 slash 3 + 2 slash 3 - 1 slash 3 = 1$とも合います。
  ]
]

#pagebreak(weak:true)
#answer("out3", [3], kind: [到達テスト], aim: [局所ゲージ変換で共変微分が場と同じように変わることを示し、光子が質量0であることと、非可換ゲージ場の自己相互作用を説明できること。], back: [#box[第5節]ステップ3・5の共変微分と光子の質量、#box[第6節]ステップ3〜5の場の強さと自己相互作用])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　変換のあとの共変微分は$partial_mu - ii q A_mu - ii q partial_mu Lambda$です。これを$ee^(ii q Lambda) phi$にかけると
  $ (partial_mu - ii q A_mu - ii q partial_mu Lambda)(ee^(ii q Lambda) phi) = ee^(ii q Lambda) (partial_mu phi + ii q partial_mu Lambda thin phi - ii q A_mu phi - ii q partial_mu Lambda thin phi) = ee^(ii q Lambda) D_mu phi $
  で、#h(1.2pt)$partial_mu Lambda$の項は打ち消し合います。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$A_mu A^mu -> A_mu A^mu + 2 A^mu partial_mu Lambda + partial_mu Lambda thin partial^mu Lambda$と変わるので、質量の項は局所ゲージ変換で変わってしまいます。局所ゲージ不変性を求めると、この項を入れられず、光子の質量は0でなければなりません（実験でも$10^(-18)$~eVより小さい）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　SU（2）は$4 - 1 = 3$、SU（3）は$9 - 1 = 8$です。SU（2）の場の強さは
  $ F_(mu nu)^c = partial_mu A_nu^c - partial_nu A_mu^c + g epsilon_(a b c) A_mu^a A_nu^b $
  で、$A$の2#sym.wj;次の項をふくみます。ラグランジアン密度$-(1 slash 2) op("tr")(F_(mu nu) F^(mu nu))$には、$A$の3#sym.wj;次（強さ$g$）と4#sym.wj;次（$g^2$）の項が入り、ゲージ粒子どうしが結合します。

  ゲージ粒子自身が「電荷」をもつのです。電磁場では$F_(mu nu) = partial_mu A_nu - partial_nu A_mu$が$A$の1#sym.wj;次だけなので、光子どうしは直接には結合しません。
  ]
]

#pagebreak(weak:true)
#answer("out4", [4], kind: [到達テスト], aim: [伝搬関数から力の到達距離と振幅の比を求め、ファインマン図の頂点の数から断面積の次数を数え、比$R$からハドロンの断面積を求められること。], back: [#box[第7節]ステップ3・4の伝搬関数と#box[第8節]ステップ2・4・5の図と断面積])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　伝搬関数$1 slash (q^2 + M^2)$のフーリエ変換は$ee^(-M r) slash (4 pi r)$なので、到達距離は$1 slash M$（SIでは$ℏ slash (M c)$）です。Wボソンでは$0.1973 slash 80.4 "fm" med approx 2.5 times 10^(-3) "fm"$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$q << M_"W"$なので
  $ (g^2 slash (q^2 + M_"W"^2)) / (e^2 slash q^2) approx 4.3 times (q / M_"W")^2 = 4.3 times (0.1 / 80.4)^2 approx 6.7 times 10^(-6) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　電子と陽電子が1~つの頂点で消えて仮想光子になり、その光子がもう1~つの頂点で$mu^+ mu^-$になる図です。頂点が2~つなので振幅は$e^2$に、断面積は$e^4$、つまり$alpha^2$に比例します。$s = 400 space "GeV"^2$なので、断面積は$86.9 slash 400$~nb $approx 0.217$~nbです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　電荷の2#sym.wj;乗の和は
  $ 4 / 9 + 1 / 9 + 1 / 9 + 4 / 9 + 1 / 9 = 11 / 9, quad R = 3 times 11 / 9 = 11 / 3 approx 3.67 $
  なので、ハドロンができる断面積は$3.67 times 0.217$~nb $approx 0.80$~nbです。
  ]
]

#pagebreak(weak:true)
#answer("out5", [5], kind: [到達テスト], aim: [色が必要な理由を排他原理から説明し、結合定数の変わり方を数で確かめ、閉じ込めのポテンシャルでクォークが取り出せないことを説明できること。], back: [#box[第9節]ステップ1・3〜6と確認問題9.3])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　いちばん軽い状態なので空間の波動関数は入れかえで対称、スピン$3 slash 2$でスピンもすべて上向きにでき対称、種類もsばかりで対称です。3~つの同じフェルミ粒子の状態が入れかえで対称になり、パウリの排他原理と矛盾します。クォークに3~つの値をとる色があり、色の状態が完全反対称（色の1~重項）なら、全体は反対称になり、矛盾がなくなります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$ln(Q^2 slash Lambda^2) = 2 ln 500 approx 12.43$なので
  $ alpha_"s" (50 "GeV") = (12 pi) / (23 times 12.43) approx 0.132 $
  です。10~GeVの約0.18より小さく、エネルギーが高いほど結合が弱くなる漸近的自由が確かめられます。5~倍のエネルギーで3#sym.wj;割ほどしか小さくならず、変わり方は対数的です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　必要なエネルギーは
  $ Delta V = a (1 / 0.5 - 1 / 2.5) + kappa (2.5 - 0.5) = (0.079 times 1.6 + 0.9 times 2.0) "GeV" med approx 1.9 "GeV" $
  です。π中間子（0.14~GeV）の14~個分ほどにあたるので、実際には、引き離す途中で真空から新しいクォークと反クォークの対ができて管が切れ、色の1~重項のハドロンになります。

  クォークは単独で取り出せず（閉じ込め）、高いエネルギーではハドロンのかたまり（ジェット）が出てきます。
  ]
]

#pagebreak(weak:true)
#answer("out6", [6], kind: [到達テスト], aim: [点の相互作用の崩壊幅から寿命を求め、パリティの破れを説明し、左巻きの成分のヘリシティの割合と、W・Zボソンの質量を計算できること。], back: [#box[第2節]ステップ1・2の崩壊幅と#box[第10節]ステップ2・4・7〜9の弱い相互作用])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$1.777^5 approx 17.72$なので
  $ Gamma(tau -> e nu overline(nu)) = ((1.166 times 10^(-5))^2 times 17.72) / (192 pi^3) "GeV" med approx 4.05 times 10^(-13) "GeV" $
  です。この部分幅は全体の17.8%なので、全体の幅と寿命は
  $ Gamma = (4.05 times 10^(-13) "GeV") / 0.178 approx 2.27 times 10^(-12) "GeV" $
  $ tau = ℏ / Gamma = (6.582 times 10^(-25) "GeV·s") / (2.27 times 10^(-12) "GeV") approx 2.9 times 10^(-13) "s" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　パリティ変換では、電子の運動量$bold(p)$は逆向きになり、原子核のスピン$bold(J)$（角運動量）は変わらないので、$bold(J) dot bold(p)$は符号を変えます。パリティが保存するなら、ある過程とそれをパリティ変換した過程は同じ確率で起こり、$bold(J)$の向きと逆の向きに出る電子の数は等しいはずです。実験では逆の向きに多かったので、パリティは保存しません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$E = 0.50 + 0.511 = 1.011$~MeV、$p = sqrt(1.011^2 - 0.511^2)$~MeV $approx 0.872$~MeVなので、$v = p slash E approx 0.863$です。ヘリシティ$-1 slash 2$の割合は$(1 + v) slash 2 approx 0.93$（93%）です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$M_"W"^2 = pi alpha slash (sqrt(2) G_"F" sin^2 theta_"W")$から
  $ M_"W" = sqrt((pi slash 128) / (sqrt(2) times 1.166 times 10^(-5))) "GeV" / sqrt(0.23) approx (38.58 "GeV") / 0.4796 approx 80.4 "GeV" $
  です。$cos theta_"W" = sqrt(0.77) approx 0.877$なので、$M_"Z" = M_"W" slash cos theta_"W" approx 80.4 slash 0.877 "GeV" med approx 91.7 "GeV"$です。
  ]
]

#pagebreak(weak:true)
#answer("out7", [7], kind: [到達テスト], aim: [メキシコの帽子の形のポテンシャルで真空と粒子の質量を求め、ヒッグス機構を自由度で説明し、真空の値から結合を求められること。], back: [#box[第11節]ステップ1〜4・6・7と確認問題11.3])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$s = abs(phi)^2$として$V = -mu^2 s + lambda s^2$の最小は$s = mu^2 slash (2 lambda)$なので、#h(1.2pt)$abs(phi) = v slash sqrt(2)$#h(1.2pt)、$v = mu slash sqrt(lambda)$です。$phi_1 = v + h$、$phi_2 = chi$を入れて2#sym.wj;次まで展開すると
  $ V approx med "定数" + lambda v^2 h^2 + 0 dot chi^2 $
  なので、$h$の質量は$m_h = sqrt(2 lambda) v = sqrt(2) mu$、$chi$の質量は0（南部-ゴールドストーン粒子）です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$phi = (v + h) ee^(ii theta) slash sqrt(2)$と書くと、ゲージ変換で位相$theta$（$chi$にあたる）を消せるので、$chi$は物理的な粒子として残りません。そのかわり、#h(1.2pt)$-(D_mu phi)^* (D^mu phi)$から$-(1 slash 2) q^2 v^2 A_mu A^mu$が出て、ゲージ粒子は質量$q v$をもちます。自由度は、はじめが複素スカラー場の2~つと質量0のゲージ粒子の2~つで4~つ、あとが$h$の1~つと質量のあるゲージ粒子の3~つで4~つです。$chi$の自由度は、ゲージ粒子の縦の偏りになりました。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　真空の値と結合は
  $ v = (sqrt(2) times 1.166 times 10^(-5))^(-1 slash 2) "GeV" med approx 246 "GeV" $
  $ g = (2 times 80.4) / 246 approx 0.65, quad y_b = (sqrt(2) times 4.18) / 246 approx 0.024 $
  です。
  ]
]

#pagebreak(weak:true)
#answer("out8", [8], kind: [到達テスト], aim: [電荷の式で1#sym.wj;世代の電荷を確かめ、ニュートリノ振動の確率を導いて距離を求め、標準模型の外にある問題を説明できること。], back: [#box[第12節]ステップ2・5・8と確認問題12.2])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$Q = T^3 + Y slash 2$から、$nu_"L"$は$1 slash 2 - 1 slash 2 = 0$、$e_"L"$は$-1 slash 2 - 1 slash 2 = -1$、$e_"R"$は$0 - 1 = -1$です。右巻きの成分の電荷の和は、$u_"R"$が$3 times 2 slash 3 = 2$、$d_"R"$が$3 times (-1 slash 3) = -1$、$e_"R"$が$-1$で、合わせて0です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　時刻$t$の状態は$-sin theta ee^(-ii E_1 t) |nu_1 chevron.r + cos theta ee^(-ii E_2 t) |nu_2 chevron.r$なので、$nu_mu$のまま残る振幅は
  $ chevron.l nu_mu|psi(t) chevron.r = sin^2 theta ee^(-ii E_1 t) + cos^2 theta ee^(-ii E_2 t) $
  です。$x=(E_2-E_1)t$とおき、振幅の絶対値を2#sym.wj;乗すると
  $ sin^4 theta + cos^4 theta + 2 sin^2 theta cos^2 theta cos x = 1 - 2 sin^2 theta cos^2 theta (1 - cos x) $
  で（$sin^4 theta + cos^4 theta = 1 - 2 sin^2 theta cos^2 theta$）、$1 - cos x = 2 sin^2 (x slash 2)$、$2 sin theta cos theta = sin 2 theta$を使うと$1 - sin^2 2 theta sin^2 ((E_2 - E_1) t slash 2)$です。$E_2 - E_1 approx Delta m^2 slash (2 E)$、$t approx L$を入れると、確かめたい式になります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$1.27 times 2.5 times 10^(-3) L slash 2.0 = pi slash 2$から、$L approx 990$~kmです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　たとえば次のものです（2~つでよい）。ニュートリノの質量：最小限の標準模型では0ですが、振動から質量があることがわかり、その小ささの理由も説明されません。暗黒物質：ふつうの物質の約5~倍ある見えない物質にあたる粒子が、標準模型にありません。物質と反物質の差：標準模型のCPの破れだけでは、宇宙に反物質がほとんどないことを説明できません。重力：重力を量子化した理論がなく、プランク質量と$v$の17~けたの開きも説明されません。
  ]
]
