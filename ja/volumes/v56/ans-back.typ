#import "/template/physics.typ": *

#ans-chapter([到達テストの解答])

#answer("out1", [1], kind: [到達テスト], aim: [電子の回折の極小から散乱角を求め、半径の式から核子の密度が一定であることを読み、α粒子が原子核に触れるエネルギーを見積もれること。], back: [#box[第1節]ステップ2・4・5と確認問題1.3])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　原子核の半径と電子の波数は
  $ R = 1.2 times 58^(1 slash 3) "fm" med = 4.645 "fm", quad k = (p c) / (ℏ c) = 400 / 197.3 space "fm"^(-1) med = 2.027 space "fm"^(-1) $
  です。極小は$q = 4.49 slash R = 0.967$~fm#super[−1]のところで、$q = 2 k sin(theta slash 2)$から
  $ sin theta / 2 = 0.967 / (2 times 2.027) = 0.238, quad theta / 2 = 13.8°, quad theta approx 27.6° $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$n = A slash ((4 slash 3) pi R^3)$で、$R^3 = 1.2^3 A$なので
  $ n = 3 / (4 pi times 1.728) space "fm"^(-3) med approx 0.138 space "fm"^(-3) $
  です。$A$が約分されて消えるので、密度は原子核によらず一定です。半径が$A^(1 slash 3)$に比例する、つまり体積が核子の数に比例するのは、核子が液体のように、決まった密度で詰まっていることを表しています。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　α粒子の半径は$1.2 times 4^(1 slash 3) = 1.905$~fmです。表面が触れるのは、中心のあいだの距離が$d = 4.645 + 1.905 = 6.55$~fmのときです。正面からぶつかるときは、運動エネルギーがすべてクーロン力のポテンシャルエネルギーに変わったところで止まるので
  $ E = (2 times 28 times 1.440 "MeV·fm") / (6.55 "fm") approx 12.3 "MeV" $
  です。これより大きなエネルギーでは、α粒子が原子核に触れて、クーロン力のほかに、近くでだけはたらく強い核力を受けます。

  ラザフォードの散乱公式はクーロン力だけを考えているので、合わなくなります。
  ]
]

#pagebreak(weak:true)
#set text(size:11.3pt)
#set par(leading:1.27em)
#answer("out2", [2], kind: [到達テスト], aim: [原子の質量から結合エネルギーを求め、質量公式の5~つの項を計算し、同じ質量数の原子核の原子の質量をくらべて、対の項がβ崩壊の向きを決めることを説明できること。], back: [#box[第2節]ステップ1・3〜7と確認問題2.3])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　炭素12の中性原子の質量は12~uです。陽子の代わりに水素原子の質量を使うと、電子6~個の質量が差を取るときに消えます。質量の不足は
  $ 6 times 1.007825 "u" + 6 times 1.008665 "u" - 12 "u" med = 0.098940 "u" $
  なので
  $ B = 0.098940 times 931.494 "MeV" med approx 92.16 "MeV", quad B / A approx 7.68 "MeV" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　スズ120では$Z=50$、$N=120-50=70$です。非対称の項には差$N-Z=20$の2#sym.wj;乗を使います。$A^(1 slash 3) = 4.932$、$A^(2 slash 3) = 24.33$を使い、#box[各項をMeV]で表すと
  $ a_V A = 1890.00, quad a_S A^(2 slash 3) = 433.05 $
  $ a_C (50 times 49) / 4.932 = 353.16 $
  $ a_A 20^2 / 120 = 79.00, quad delta = 11.2 / sqrt(120) = 1.02 $
  です。陽子数も中性子数も偶数なので、対の項は正です。体積の項から表面、クーロン、非対称の各項の大きさを引き、対の項を足します。
  $ B = 1890.00 - 433.05 - 353.16 - 79.00 + 1.02 approx 1025.8 "MeV" $
  です。実測値1020.5~MeVより5.3~MeV大きく、相対誤差は約0.5%です。
  ]

  #colbreak()
  #strong[到達テスト2　解答の続き]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$A^(2 slash 3) = 16$なので$Z_0 = 32 slash (1 + 0.0075 times 16) = 32 slash 1.12 approx 28.6$です。銅64は$Z = 29$、$N = 35$がともに奇数で、ニッケル64と亜鉛64は$Z$と$N$がともに偶数です。$delta = 11.2 slash sqrt(64) = 1.40$~MeVで、3~つの結合エネルギーは
  $ B(64, 28) &= 1008.0 - 284.8 - 134.379 - 23.700 + 1.400 = 566.521 "MeV" \
  B(64, 29) &= 1008.0 - 284.8 - 144.333 - 13.331 - 1.400 = 564.136 "MeV" \
  B(64, 30) &= 1008.0 - 284.8 - 154.643 - 5.925 + 1.400 = 564.032 "MeV" $
  です。原子の質量は$M c^2 = Z M(""^1"H") c^2 + N m_n c^2 - B$で、$(m_n - M(""^1"H")) c^2 = 0.782$~MeVなので、差は
  $ [M("Cu") - M("Zn")] c^2 &= 0.782 - 564.136 + 564.032 approx 0.68 "MeV" \
  [M("Cu") - M("Ni")] c^2 &= -0.782 - 564.136 + 566.521 approx 1.60 "MeV" $
  で、どちらも正なので、銅64は亜鉛64にも（β#super[−]崩壊）、ニッケル64にも（電子捕獲とβ#super[+]崩壊）崩壊できます。

  対の項がなければ、2~つの差はどちらも$2 delta = 2.80$~MeV小さく、#h(1.2pt)$-2.12$~MeVと$-1.20$~MeVになって、銅64がいちばん軽く安定になるはずです。

  対の項が、奇数どうしの銅64を$delta$だけ重く、偶数どうしの両隣を$delta$だけ軽くするので、銅64は両隣より重くなります。
  ]
]

#pagebreak(weak:true)
#set text(size:10.5pt)
#set par(leading:1.05em)
#answer("out3", [3], kind: [到達テスト], aim: [やりとりする粒子の質量から力の到達距離を求め、湯川ポテンシャルが満たす方程式を確かめ、ボルン近似で散乱の角度分布を見積もれること。], back: [#box[第3節]ステップ2〜5と確認問題3.3])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　到達距離は$ℏ slash (m c) = ℏ c slash (m c^2)$なので、π中間子では$197.3 slash 139.6 "fm" med approx 1.41$~fm、ρ中間子では$197.3 slash 775 "fm" med approx 0.255$~fmです。重い粒子のやりとりほど、短い距離だけではたらく力になります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$r phi = (g slash 4 pi) ee^(-mu r)$なので
  $ (dif^2 (r phi)) / (upright(d) r^2) = mu^2 g / (4 pi) ee^(-mu r) = mu^2 r phi, quad nabla^2 phi = 1 / r (dif^2 (r phi)) / (upright(d) r^2) = mu^2 phi $
  で、$(nabla^2 - mu^2) phi = 0$です。$mu -> 0$では$phi = g slash (4 pi r)$で、点電荷の静電ポテンシャルと同じ形（クーロン型）になります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$q = 2 k sin(theta slash 2)$は、真正面で0、真後ろで$2 k = 1.0$~fm#super[−1]です。微分断面積は$1 slash (q^2 + mu^2)^2$に比例するので、$mu^2 = 0.709^2 = 0.503$~fm#super[−2]として
  $ (dif sigma slash upright(d) Omega)_(180°) / (dif sigma slash upright(d) Omega)_(0°) = (mu^2 / (4 k^2 + mu^2))^2 = (0.503 / 1.503)^2 approx 0.11 $
  です。
  ]
]

#pagebreak(weak:true)
#answer("out4", [4], kind: [到達テスト], aim: [井戸型のポテンシャルで重陽子が結合する条件を求め、つなぎの条件から深さを決め、4~重極モーメントから$l = 2$の状態の混ざりとテンソル力を説明できること。], back: [#box[第4節]ステップ3・4・7と確認問題4.1])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　結合エネルギーを0に近づけたとき、井戸の中の波数$K_0 = sqrt(2 mu V_0) slash ℏ$が$K_0 a = pi slash 2$になれば、結合する状態が現れます。したがって
  $ V_0 = (pi^2 (ℏ c)^2) / (8 mu c^2 a^2) = (9.870 times 197.3^2) / (8 times 469.5 times 1.8^2) "MeV" med approx 31.6 "MeV" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　井戸の外で減る速さは
  $ kappa = sqrt(2 mu c^2 B) / (ℏ c) = sqrt(2 times 469.5 times 2.224) / 197.3 space "fm"^(-1) med = 45.70 / 197.3 space "fm"^(-1) med approx 0.2316 space "fm"^(-1) $
  です。$K = 1.799 slash 1.8 space "fm"^(-1) med = 0.9994$~fm#super[−1]、$cot 1.799 = -0.2322$なので
  $ K cot K a = 0.9994 times (-0.2322) space "fm"^(-1) med = -0.2321 space "fm"^(-1) med approx -kappa $
  で、条件を満たします。深さは
  $ V_0 = ((ℏ c K)^2) / (2 mu c^2) + B = (197.19^2) / 939.0 "MeV" + 2.224 "MeV" med approx 41.41 "MeV" + 2.22 "MeV" med approx 43.6 "MeV" $
  です。$1 slash kappa = 4.32$~fmは$B$と$mu$だけで決まり、$a$にはよりません。重陽子は弱く結びついているので、波動関数は井戸の半径よりずっと外まで広がっています。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　4~重極モーメントが0でないのは、電荷の分布が球対称でないことを示し、相対運動が$l = 0$だけではありえません。スピン1でパリティが正の状態には$l = 0$と$l = 2$が許されるので、$l = 2$の状態が少し（約4%）混ざっています。中心力は$l$を変えないので、混ぜるのは、2~つの核子のスピンの向きと、2~つを結ぶ線の向きの関係による力（テンソル力）です。テンソル力は全角運動量とパリティを変えませんが、$l$は変えます。
  ]
]

#pagebreak(weak:true)
#answer("out5", [5], kind: [到達テスト], aim: [調和振動子の縮退とスピン軌道相互作用から魔法数を導き、軌道の埋まり方から基底状態のスピンとパリティを予言し、中性子を取り去るエネルギーで殻の閉じ方を読めること。], back: [#box[第5節]ステップ3〜5と確認問題5.3])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　3~次元調和振動子の準位$(N + 3 slash 2) ℏ omega$には、空間の状態が$(N + 1)(N + 2) slash 2$~個あり、スピンの2~つをかけて、$N = 0, 1, 2$で2、6、12~個です。下から埋めると2、8、20で殻が閉じます。$N = 3$の殻（1fと2p、20~個）では、強いスピン軌道相互作用で$j = l + 1 slash 2$の1f#sub[7/2]（8~個）が大きく下がり、殻から離れて1~つの殻になるので、$20 + 8 = 28$で閉じます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　炭素13の7#sym.wj;番目の中性子は、1s#sub[1/2]（2~個）と1p#sub[3/2]（4~個）の上の1p#sub[1/2]に入るので、$1 slash 2^-$です（$l = 1$でパリティは$(-1)^1$）。カリウム39は、陽子が20~個の殻から1~つ足りず、1d#sub[3/2]に1~つ穴があるので$3 slash 2^+$です。ジルコニウム91は、50~個の殻の外の中性子1~個が2d#sub[5/2]に入るので$5 slash 2^+$です。どれも実際の値と合います。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　中性子1~個を取り去るエネルギーは
  $ ""^40"Ca" &: (38.970710 + 1.008665 - 39.962591) "u" med times c^2 approx 15.63 "MeV" \
  ""^41"Ca" &: (39.962591 + 1.008665 - 40.962278) "u" med times c^2 approx 8.36 "MeV" $
  です。$N = 20$は魔法数で、カルシウム40の中性子は閉じた殻（1d#sub[3/2]）を埋めているので、強く結びついています。

  カルシウム41の21#sym.wj;番目の中性子は、殻の間のすき間の上の1f#sub[7/2]にひとりで入るので、ずっと弱く結びついています（組になる相手がいない、対の効果も加わります）。
  ]
]

#pagebreak(weak:true)
#answer("out6", [6], kind: [到達テスト], aim: [質量と半減期から放射能を求め、放射平衡で放射能がそろうことを使い、α崩壊の半減期が$Q$でけた違いに変わることを透過率の指数で見積もれること。], back: [#box[第6節]ステップ2・3・7の放射能と#box[第7節]ステップ4・5の透過率と半減期])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　原子核の数は$N = (1.0 times 10^(-6) slash 131) times 6.022 times 10^(23) approx 4.60 times 10^(15)$です。崩壊定数は
  $ lambda = (ln 2) / T_(1 slash 2) = 0.693 / (8.02 times 86400 "s") = 0.693 / (6.93 times 10^5 "s") approx 1.00 times 10^(-6) space "s"^(-1) $
  なので、放射能は$lambda N approx 4.6 times 10^9$~Bqです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　放射平衡では、崩壊の連鎖の途中の原子核の放射能がすべて親と等しくなるので、$lambda_"Ra" N_"Ra" = lambda_"U" N_"U"$です。
  $ N_"Ra" / N_"U" = T_"Ra" / T_"U" = 1600 / (4.47 times 10^9) approx 3.58 times 10^(-7) $
  で、質量の比はこれに$226 slash 238$をかけて$3.40 times 10^(-7)$です。ウラン1~kgあたり、ラジウムは$3.4 times 10^(-4)$~g、つまり約0.34~mgです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$pi times 82 slash 137.0 = 1.880$なので、$G$の主な部分は
  $ G(6.115) = 1.880 sqrt(7318 / 6.115) approx 65.05, quad G(7.833) = 1.880 sqrt(7318 / 7.833) approx 57.47 $
  で、差は7.57です。半減期は$ee^(2 G)$に比例するので、比は$ee^(2 times 7.57) = ee^(15.1) approx 4 times 10^6$と見積もられます。実際の比は$186 "s" slash (1.64 times 10^(-4) "s") approx 1.1 times 10^6$で、6~けたのちがいを、指数だけで3~倍ほどの精度で説明できます。

  $G$の次の項$-2 sqrt(R slash b)$の分は$Q$によらないので差をとると消えますが、$R slash b$は0.2〜0.3で小さくないので、さらに次の項が残ります。

  かっこの式をそのまま使うと（$R = 1.2 (A'^(1 slash 3) + 4^(1 slash 3))$~fm）、$G$は26.5と19.5で、比は約$1.2 times 10^6$になり、実際とよく合います。
  ]
]

#pagebreak(weak:true)
#answer("out7", [7], kind: [到達テスト], aim: [3~種類のβ崩壊の$Q$を求め、電子のエネルギー分布から平均と崩壊定数の$Q$への依存を導き、γ遷移の種類と寿命を見積もれること。], back: [#box[第8節]ステップ1・4・5のβ崩壊と#box[第9節]ステップ2〜5の選択則と寿命])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]
  $ Q_(beta^-) &= (63.929764 - 63.929142) "u" med times c^2 = 0.000622 "u" med times c^2 approx 0.579 "MeV" \
  Q_"EC" &= (63.929764 - 63.927966) "u" med times c^2 = 0.001798 "u" med times c^2 approx 1.675 "MeV" \
  Q_(beta^+) &= 1.675 "MeV" - 1.022 "MeV" med approx 0.653 "MeV" $
  で、どれも正なので、3~つとも起こります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$Q >> m_e c^2$では$p c approx E approx T$なので、分布は$N(T) prop T^2 (Q - T)^2$です。$T$を$Q - T$に入れかえても同じ形なので、分布は$T = Q slash 2$について対称で、平均は$Q slash 2$です（残りの平均$Q slash 2$はニュートリノが持ち去ります）。実際には電子の質量のために、これより少し小さくなります。

  $Q << m_e c^2$では$E approx m_e c^2$、$p = sqrt(2 m_e T)$なので、$N(T) prop sqrt(T) (Q - T)^2$です。$T = Q t$とおくと
  $ lambda prop integral_0^Q sqrt(T) (Q - T)^2 dif T = Q^(7 slash 2) integral_0^1 sqrt(t) (1 - t)^2 dif t = 16 / 105 Q^(7 slash 2) $
  で、崩壊定数は$Q^(7 slash 2)$に比例します。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$2^+ -> 0^+$では、光子が運ぶ角運動量は$abs(2 - 0) <= L <= 2 + 0$から$L = 2$だけで、パリティが変わらないのでE2です。
  $60^(4 slash 3) = 234.9$、$1.333^5 = 4.209$なので
  $ lambda approx 7.3 times 10^7 times 234.9 times 4.209 space "s"^(-1) med approx 7.2 times 10^(10) space "s"^(-1) $
  で、寿命は$1 slash lambda approx 1.4 times 10^(-11)$~sです。
  ]
]

#pagebreak(weak:true)
#answer("out8", [8], kind: [到達テスト], aim: [質量公式から核分裂で出るエネルギーを、結合エネルギーから核融合の$Q$を求め、核融合が起こるエネルギーをガモフのエネルギーから計算できること。], back: [#box[第2節]ステップ3・4の質量公式と#box[第10節]ステップ1・4〜6の核分裂と核融合])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　表面の項は$A^(2 slash 3)$に、クーロンの項は$Z^2 slash A^(1 slash 3)$に比例します。質量数と電荷を等分すると、2つの破片の合計で、表面の項は$2 times (1 slash 2)^(2 slash 3) = 2^(1 slash 3)$~倍、クーロンの項は$2 times (1 slash 2)^2 slash (1 slash 2)^(1 slash 3) = 2^(-2 slash 3)$~倍になります。分かれる前の値は
  $ a_S A^(2 slash 3) = 17.8 times 38.19 "MeV" med = 679.8 "MeV", quad (a_C Z^2) / A^(1 slash 3) = (0.711 times 8464) / 6.180 "MeV" med = 973.8 "MeV" $
  です。クーロンのエネルギーは$(1 - 2^(-2 slash 3)) times 973.8 = 0.370 times 973.8 approx 360.3$~MeV減り、表面のエネルギーは$(2^(1 slash 3) - 1) times 679.8 = 0.260 times 679.8 approx 176.7$~MeV増えます。結合エネルギーはその差だけ増えるので、出るエネルギーは$360.3 - 176.7 approx 184$~MeVです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　重陽子とヘリウム3の結合エネルギーを$B_"d"$、$B_"He"$とすると
  $ M(""^2"H") = M(""^1"H") + m_n - B_"d" / c^2, quad M(""^3"He") = 2 M(""^1"H") + m_n - B_"He" / c^2 $
  なので
  $ Q = [2 M(""^2"H") - M(""^3"He") - m_n] c^2 = B_"He" - 2 B_"d" = 7.718 - 2 times 2.224 = 3.270 "MeV" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$pi slash 137.0 = 0.02293$なので
  $ E_"G" &= 2 times 1125 times 0.02293^2 "MeV" med approx 1.183 "MeV" med = 1183 "keV" \
  E_0 &= ((1183 times 10^2) / 4)^(1 slash 3) "keV" med = (2.96 times 10^4)^(1 slash 3) "keV" med approx 30.9 "keV" $
  です。熱運動のエネルギーの目安$k_"B" T$の約3~倍のエネルギーで、マクスウェル分布の速い側のすそにいる、わずかな粒子どうしが反応します。
  ]
]
