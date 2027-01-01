#import "/template/physics.typ": *

#ans-chapter([到達テストの解答])

#answer("out1", [1], kind: [到達テスト], aim: [タイプAとタイプBの不確かさを見積もって合成し、導いた量の不確かさを誤差の伝播で求めて拡張不確かさでも書き、系統誤差を見分けられること。], back: [#box[第1節]ステップ2・3・5・6、#study-ref("read-1")[解説例「振り子の周期を10~回測る」]、確認問題1.2、#box[第2節]ステップ1〜6、#study-ref("read-2")[解説例「振り子から重力加速度を求める」]、確認問題2.1・2.2])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$u_"A" = s slash sqrt(10) = 0.020 slash 3.162 approx 0.0063$~sです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$u_"B" = 0.005 slash sqrt(3) approx 0.0029$~sで、$u_"c" (T) = sqrt(0.0063^2 + 0.0029^2) approx 0.0070$~sです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　ばね定数は
  $ k = (4 pi^2 times 0.200) / 1.250^2 approx 5.053 "N/m" $
  です。相対的な不確かさは、$m$が$0.001 slash 0.200 = 0.005$、$T^2$が$2 times 0.0070 slash 1.250 = 0.0112$なので
  $ (u_"c" (k)) / k = sqrt(0.005^2 + 0.0112^2) approx 0.0123 $
  で、$u_"c" (k) approx 0.06$~#box[N/m]です。周期から求めた0.0112は質量から求めた0.005の約2~倍です。ばね定数の精度を上げるには、まず周期の測定を改善します。

  結果は$k = 5.05 plus.minus 0.06$~#box[N/m]で、拡張不確かさ（標準不確かさの2~倍）では$k = (5.05 plus.minus 0.12)$~#box[N/m]です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　たとえば、ストップウォッチの時計そのものが少し速く進む場合や、押しはじめだけがいつも遅れる（止めるときは動きを見越して押す）場合です。どの回も同じ向きに同じだけずれるので、平均しても打ち消し合わず、くり返しても小さくなりません。別の器具でくらべたり、まとめて10~周期を測ったりして見つけ、補正します。
  ]
]

#pagebreak(weak:true)
#set text(size:12pt)
#set par(leading:1.7em)
#answer("out2", [2], kind: [到達テスト], aim: [不確かさに見合ったけたで結果を書き、片対数のグラフで直線にして定数を読み、あとから再現できる記録をつけられること。], back: [#box[第3節]ステップ1・2・5〜8、確認問題3.1・3.3])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　不確かさの最初の数字が2なので2~けたにして$0.023$、値をその桁まで丸めて$g = 9.807 plus.minus 0.023$~#box[m/s]#super[2]です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　振幅の比の対数をとると$ln (A slash A_0) = -(gamma slash 2)t$です。横軸に時刻、縦軸に振幅をとり、縦軸だけを対数目盛りにします。自然対数で読んだ傾きは$-gamma slash 2$なので、$gamma = 2 ln (10.0 slash 4.0) slash (100 "s") approx 1.8 times 10^(-2) space "s"^(-1)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　たとえば、振り子の長さ、初めの振れ角、振れ幅を測った器具とその最小目盛りを記録します。長さと振れ角がわかれば同じ条件で実験を繰り返せます。器具と目盛りの記録があれば、振れ幅の読み取りに伴う不確かさを見積もり直せます。
  ]
]

#pagebreak(weak:true)
#set text(size:10.5pt)
#set par(leading:1.05em)
#answer("out3", [3], kind: [到達テスト], aim: [重みつき平均とカイ2#sym.wj;乗で結果どうしの矛盾を判断し、最尤法で寿命を見積もれること。], back: [#box[第4節]ステップ1〜3・6、#study-ref("read-4")[解説例「2~つの測定をまとめる」]、確認問題4.1・4.2])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　重みは$1 slash sigma^2$で、25、100、11.1です。和は136.1なので
  $ hat(mu) = (25 times 10.2 + 100 times 9.8 + 11.1 times 10.1) / 136.1 approx 9.90, quad sigma_mu = 1 / sqrt(136.1) approx 0.09 $
  で、$9.90 plus.minus 0.09$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$chi^2 = (0.302 slash 0.2)^2 + (0.098 slash 0.1)^2 + (0.202 slash 0.3)^2 approx 2.28 + 0.96 + 0.45 approx 3.7$で、自由度は$nu = 3 - 1 = 2$です。$chi^2$と$nu$の差1.7は、ばらつきの目安$sqrt(2 nu) = 2$より小さく、偶然でも起こる大きさなので、矛盾しているとはいえません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　尤度の対数と、それを$tau$で微分して0とおいた式は
  $ ln L = sum_i (-t_i / tau - ln tau) = -(sum_i t_i) / tau - 4 ln tau, quad (sum_i t_i) / tau^2 - 4 / tau = 0 $
  です。これから、$tau$のいちばんありそうな値は時間の平均
  $ hat(tau) = (sum_i t_i) / 4 = (1.2 + 0.5 + 2.1 + 0.8) / 4 = 1.15 "s" $
  です。
  ]
]

#pagebreak(weak:true)
#answer("out4", [4], kind: [到達テスト], aim: [倍精度の細かさと桁落ちの大きさを見積もって式を変形し、数値微分のいちばんよいきざみ幅を求め、台形則の組み合わせの精度を確かめられること。], back: [#box[第5節]ステップ2〜4、#study-ref("read-6")[解説例「2#sym.wj;次方程式の小さいほうの解」]、確認問題5.1・5.2、#box[第6節]ステップ2〜6、#study-ref("read-7")[解説例「指数関数の微分」]、#study-ref("read-8")[解説例「指数関数を積分する」]、確認問題6.1〜6.3])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　1の次に大きい数は$1 + 2^(-52)$なので、$epsilon = 2^(-52) approx 2.2 times 10^(-16)$です。計算した$cos x approx 1 - 5 times 10^(-11)$には、1の$epsilon$~倍ほどの丸め誤差がありえます。差$5 times 10^(-11)$にくらべると、相対誤差は$epsilon slash (5 times 10^(-11)) approx 4 times 10^(-6)$ほどにもなりえます（16~けたのうち、10~けたほどが失われます）。$1 - cos x = 2 sin^2 (x slash 2)$と書きかえれば、引き算がなくなります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　誤差の目安を微分して0とおくと
  $ E(h) = (abs(f''') h^2) / 6 + (epsilon abs(f)) / h, quad (abs(f''') h) / 3 - (epsilon abs(f)) / h^2 = 0, quad h^3 = 3 epsilon abs(f / f''') $
  です。#h(1.2pt)$abs(f slash f''') = sin 1 slash cos 1 approx 1.56$なので
  $ h = (3 times 2.2 times 10^(-16) times 1.56)^(1 slash 3) approx 1 times 10^(-5) $
  で、そのときの誤差は$3 times 10^(-11)$ほどです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$T_2 = 1 times (0 + 1 + 16 slash 2) = 9$、$T_4 = 0.5 times (0 + 0.0625 + 1 + 5.0625 + 16 slash 2) = 7.0625$で、$(4 T_4 - T_2) slash 3 = (28.25 - 9) slash 3 approx 6.4167$、誤差は$0.0167$です。$f'''' = 24$、$h = 0.5$なので、目安は$2 times 0.5^4 times 24 slash 180 approx 0.0167$で一致します（$x^4$では、この式がちょうど成り立ちます）。
  ]
]

#pagebreak(weak:true)
#set text(size:11pt)
#set par(leading:1.25em)
#answer("out5", [5], kind: [到達テスト], aim: [オイラー法を手で進め、調和振動子でエネルギーがふえる割合を求め、長い計算でシンプレクティック積分を選ぶ理由を説明できること。], back: [#box[第7節]ステップ1・3〜6、#study-ref("read-9")[解説例「減っていく量」]、確認問題7.1〜7.3])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　1#sym.wj;段で$x$が$1 - h = 0.5$~倍になるので、$x(1) = 0.5^2 = 0.25$です。正しい値$ee^(-1) approx 0.368$より$0.12$小さく、$h$が大きいとオイラー法の誤差は大きくなります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　1#sym.wj;段で$q^2 + p^2$が$1 + h^2 = 1.0025$~倍になり、1~周期は$2 pi slash 0.05 approx 126$~段なので、$1.0025^126 approx 1.37$~倍です。シンプレクティック・オイラー法$p' = p - h q$、$q' = q + h p'$では
  $ det mat(1 - h^2, h; -h, 1) = (1 - h^2) + h^2 = 1 $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　4#sym.wj;次のルンゲ-クッタ法は1#sym.wj;段の精度は高いものの、エネルギーのずれが1#sym.wj;段ごとに同じ向きにたまり、時間に比例して大きくなります。シンプレクティック積分は相空間の面積を保ち、エネルギーから少しずれた量をほぼ保つので、エネルギーのずれは一定の幅で振動するだけで、たまりません。10#sym.wj;億段のような長い計算では、エネルギーのずれがたまらないほうを選びます。
  ]
]

#pagebreak(weak:true)
#set text(size:10.5pt)
#set par(leading:1.05em)
#answer("out6", [6], kind: [到達テスト], aim: [差分法を手で進めて安定の条件を確かめ、固有値の比からべき乗法と逆反復の速さを、格子の間隔から緩和法の回数と格子の弦のずれを見積もれること。], back: [#box[第8節]ステップ1〜6、図8.1・8.2、確認問題8.1〜8.3、#box[第9節]ステップ2・3・6、#study-ref("read-11")[解説例「2#sym.wj;行2#sym.wj;列で試す」]、確認問題9.1・9.3])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$r = D Delta t slash Delta x^2 <= 1 slash 2$から$Delta t <= Delta x^2 slash (2 D) = (1.0 times 10^(-6)) slash (2.0 times 10^(-4)) = 5.0 times 10^(-3)$~sです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　となりの値は$-(-1)^j$なので、$u_j^1 = (-1)^j + 0.75 times (-4) (-1)^j = -2 (-1)^j$です（増幅率$G = 1 - 4 r sin^2 (k Delta x slash 2)$の$k Delta x = pi$での値）。この成分は1#sym.wj;段ごとに符号を変えて2~倍になり、はじめは小さくても、すぐに格子1~つおきのギザギザが大きくなって、計算が爆発します。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　固有値は5と3です。1~回ごとに、べき乗法のレイリー商の誤差は$(3 slash 5)^2 = 0.36$~倍、$sigma = 2.8$の逆反復での固有ベクトルのずれは$abs(3 - 2.8) slash abs(5 - 2.8) = 0.2 slash 2.2 approx 0.09$~倍になります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　区間の数$N$が2~倍になります。緩和法のずれは1~回に$cos (pi slash N) approx 1 - pi^2 slash (2 N^2)$~倍ずつ減るので、回数は$N^2$に比例して4~倍です。格子の弦のずれ$-(q a)^2 slash 24$は、同じ基準振動では間隔$a$の2#sym.wj;乗に比例するので、4#sym.wj;分の1です。
  ]
]

#pagebreak(weak:true)
#answer("out7", [7], kind: [到達テスト], aim: [モンテカルロ法の標準偏差と次元によらない理由、密度にしたがう乱数の作り方を示し、メトロポリス法の詳細つり合いと、相関のある標本の誤差を見積もれること。], back: [#box[第10節]ステップ1〜3・5、#study-ref("read-12")[解説例「円周率を見積もる」]、確認問題10.1〜10.3、#box[第11節]ステップ1〜4・6、#study-ref("read-14")[解説例「磁場の中の1~つの向き」]、確認問題11.1〜11.3])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$sigma_f^2 = chevron.l 1 - X^2 chevron.r - (pi slash 4)^2 = 2 slash 3 - 0.6169 approx 0.0498$、$sigma_f approx 0.223$なので、標準偏差は$0.223 slash sqrt(10^4) approx 0.0022$です。この誤差は中心極限定理から決まり、点が何次元にあっても$N^(-1 slash 2)$でへります。台形則は$d$~次元で各方向に$n$~点とると、$N = n^d$#sym.wj;点で誤差が$n^(-2) = N^(-2 slash d)$なので、$d > 4$ではモンテカルロ法のほうが同じ点の数で正確です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　状態1から2へは$Delta E = 2 k_"B" T$なので確率$ee^(-2)$で、2から1へは確率1で移ります。詳細つり合い$P_1 ee^(-2) = P_2 times 1$から$P_2 slash P_1 = ee^(-2) = ee^(-(E_2 - E_1) slash (k_"B" T))$で、ボルツマン分布の比です。詳細つり合いが成り立つので、この分布が定常分布です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　累積分布は$F(x) = integral_0^x 2 x' dif x' = x^2$で、$F(x) = u$を解いて$x = sqrt(u)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　独立とみなせる標本の数は$10^5 slash (2 times 100) = 500$ほどなので、$0.03 slash sqrt(500) approx 0.0013$です。
  ]
]

#pagebreak(weak:true)
#answer("out8", [8], kind: [到達テスト], aim: [高速フーリエ変換の手順で変換を計算し、エイリアシングを説明し、計算の量と、畳み込みを速く計算できる理由を説明できること。], back: [#box[第12節]ステップ1〜6、#study-ref("read-15")[解説例「4~個の値を手で変換する」]、図12.2、確認問題12.1〜12.3])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　偶数番目$(2, 1)$の変換は$(3, 1)$、奇数番目$(0, 1)$の変換は$(1, -1)$です。$w = -ii$なので
  $ U_0 = 3 + 1 = 4, quad U_1 = 1 + (-ii)(-1) = 1 + ii, quad U_2 = 3 - 1 = 2, quad U_3 = 1 - ii $
  です。定義からは$U_1 = 2 + 0 + 1 times (-1) + 1 times ii = 1 + ii$で、一致します。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　ナイキスト振動数は100~Hzです。170~Hzは、読み取りの振動数200~Hzとのちがい30~Hzと同じ値に読み取られるので、30~Hzの成分と区別できず、30~Hzの成分に重なります（エイリアシング）。重なった大きさは2~つの成分の位相で決まり、30~Hzの成分を正しく読めません。読み取る前に、100~Hzより高い成分をフィルターで取り除く必要があります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　かけ算の回数は$N^2 = 2^32 approx 4.3 times 10^9$と$(N slash 2) log_2 N = 2^15 times 16 approx 5.2 times 10^5$で、高速フーリエ変換のほうが約8000~倍少なくてすみます。輪の上の畳み込みは、離散フーリエ変換すると変換の積$C_j = A_j B_j$になります。$A_j$、$B_j$を高速フーリエ変換で求めてかけ、逆の変換で戻せば、$N^2$~回のかわりに$N log_2 N$程度ですみます。
  ]
]
