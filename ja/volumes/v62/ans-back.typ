#import "/template/physics.typ": *
#import "qcirc.typ": *

#ans-chapter([到達テストの解答])

#answer("out1", [1], kind: [到達テスト], aim: [量子ビットの状態をブロッホベクトルに直して測定の確率を求め、ゲートをブロッホ球の回転として使えること。], back: [#box[第1節]ステップ3・4と#box[第2節]ステップ4・5、図2.2])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$ii = ee^(ii pi slash 2)$なので、$theta slash 2 = pi slash 8$、$phi = pi slash 2$で、$theta = pi slash 4$です。ブロッホベクトルは
  $ bold(n) = (sin theta cos phi, sin theta sin phi, cos theta) = (0, 1 / sqrt(2), 1 / sqrt(2)) $
  です。0が出る確率は$cos^2 (pi slash 8) = (1 + cos (pi slash 4)) slash 2 approx 0.854$です。$ket(+)$の向きは$(1, 0, 0)$なので、$ket(+)$が出る確率は$(1 + n_x) slash 2 = 1 slash 2$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$H ket(0) = (ket(0) + ket(1)) slash sqrt(2)$、$H ket(1) = (ket(0) - ket(1)) slash sqrt(2)$を使うと
  $ H (cos pi / 8 ket(0) + ii sin pi / 8 ket(1)) = 1 / sqrt(2) (ee^(ii pi slash 8) ket(0) + ee^(-ii pi slash 8) ket(1)) = ee^(ii pi slash 8) 1 / sqrt(2) (ket(0) + ee^(-ii pi slash 4) ket(1)) $
  なので、全体の位相を除いて$theta = pi slash 2$、$phi = -pi slash 4$です。点は$(0, 0.71, 0.71)$から赤道の上の$(0.71, -0.71, 0)$に移りました。$H$は軸$(1, 0, 1) slash sqrt(2)$のまわりの$180 degree$の回転で、$(x, y, z)$を$(z, -y, x)$に移すことと合います。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　たとえば、$H$のあとに$S$をかけます。$H$は北極の$ket(0)$を$x$#sym.wj;軸の向きの$ket(+)$に回し、$S$は$z$#sym.wj;軸のまわりに$90 degree$~回して、$x$の向きを$y$の向きに移します。$S ket(+) = (ket(0) + ii ket(1)) slash sqrt(2)$です。$x$#sym.wj;軸のまわりに$-90 degree$~回す$R_x (-pi slash 2)$ 1~つでもつくれます。
  ]
]

#pagebreak(weak:true)
#answer("out2", [2], kind: [到達テスト], aim: [もつれの判定、CNOTと$H$によるベル状態への変換、別の基底での相関、混合状態の密度行列とブロッホベクトルを計算できること。], back: [#box[第3節]ステップ3〜5と#box[第4節]ステップ1〜3・5、確認問題4.1])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$c_(0 0) = c_(0 1) = c_(1 0) = 1 slash 2$、$c_(1 1) = -1 slash 2$で、$c_(0 0) c_(1 1) - c_(0 1) c_(1 0) = -1 slash 4 - 1 slash 4 = -1 slash 2 != 0$なので、もつれています。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　CNOTは$ket(10)$と$ket(11)$を入れかえるので
  $ 1 / 2 (ket(00) + ket(01) - ket(10) + ket(11)) = 1 / sqrt(2) (ket(0) ket(+) - ket(1) ket(-)) $
  です。量子ビット2に$H$をかけると、$ket(+) -> ket(0)$、$ket(-) -> ket(1)$なので、$(ket(00) - ket(11)) slash sqrt(2) = ket(Phi^-)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$ket(0) = (ket(+) + ket(-)) slash sqrt(2)$、$ket(1) = (ket(+) - ket(-)) slash sqrt(2)$を入れると、$ket(00) - ket(11) = ket(+ -) + ket(- +)$なので、$ket(Phi^-) = (ket(+ -) + ket(- +)) slash sqrt(2)$です。結果は必ず逆になり、同じになる確率は0です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$ketbra(0, 0)$は左上だけが1、$ketbra(+, +)$はすべての成分が$1 slash 2$なので
  $ rho = 1 / 2 ketbra(0, 0) + 1 / 2 ketbra(+, +) = mat(3 slash 4, 1 slash 4; 1 slash 4, 1 slash 4) $
  です。$op("tr") rho^2 = 9 slash 16 + 1 slash 16 + 1 slash 16 + 1 slash 16 = 3 slash 4 < 1$で、混合状態です。ブロッホベクトルは2~つの向き$(0, 0, 1)$と$(1, 0, 0)$の平均の$bold(r) = (1 slash 2, 0, 1 slash 2)$で、$(1 + |bold(r)|^2) slash 2 = 3 slash 4$とも合います。

  0が出る確率は$rho_(0 0) = 3 slash 4$です。
  ]
]

#pagebreak(weak:true)
#answer("out3", [3], kind: [到達テスト], aim: [純粋な状態から縮約密度行列を求め、固有値からフォン・ノイマン・エントロピーを計算し、全体と部分のエントロピーのちがいを説明できること。], back: [#box[第5節]ステップ1〜7、図5.1、確認問題5.1])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　係数の行列は、1#sym.wj;行目$(3, 1) slash sqrt(20)$、2#sym.wj;行目$(1, 3) slash sqrt(20)$の$C$なので
  $ rho_"A" = C C^dagger = 1 / 20 mat(10, 6; 6, 10) = mat(1 slash 2, 3 slash 10; 3 slash 10, 1 slash 2) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　トレースは1、行列式は$1 slash 4 - 9 slash 100 = 4 slash 25$なので、固有値は
  $ lambda^2 - lambda + 4 / 25 = 0 quad -> quad lambda = (1 plus.minus sqrt(1 - 16 slash 25)) / 2 = 0.8, 0.2 $
  です。$op("tr") rho_"A"^2 = 0.8^2 + 0.2^2 = 0.68$です。エントロピーは
  $ S = -(0.8 ln 0.8 + 0.2 ln 0.2) approx 0.179 + 0.322 = 0.501 $
  で、$ln 2$で割って約0.72ビットです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　全体は純粋な状態で、全体のことは完全にわかっています。それでもAだけを見ると混合状態で、わからない部分があります。情報の一部が、AとBのどちらかではなく、2~つの相関の中にあるからで、0.72ビットは、この状態のもつれの量です（ベル状態の1ビットより小さい）。Bの縮約密度行列も、同じ計算で同じ行列になり、エントロピーは同じ約0.72ビットです。
  ]
]

#pagebreak(weak:true)
#answer("out4", [4], kind: [到達テスト], aim: [分け合うベル状態がちがう場合のテレポーテーションの補正を導き、届く前のボブの状態から光より速く送れないことと、もとの状態が残らないことを説明できること。], back: [#box[第6節]ステップ1〜6と#box[第7節]ステップ2、確認問題6.1])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　全体を展開すると
  $ ket(psi) ket(Psi^+) = 1 / sqrt(2) (alpha ket(00) ket(1) + alpha ket(01) ket(0) + beta ket(10) ket(1) + beta ket(11) ket(0)) $
  です（左の2~つが量子ビット1・2）。$ket(00) = (ket(Phi^+) + ket(Phi^-)) slash sqrt(2)$、$ket(11) = (ket(Phi^+) - ket(Phi^-)) slash sqrt(2)$、$ket(01) = (ket(Psi^+) + ket(Psi^-)) slash sqrt(2)$、$ket(10) = (ket(Psi^+) - ket(Psi^-)) slash sqrt(2)$を入れてまとめると
  $ ket(psi) ket(Psi^+) = & 1 / 2 ket(Phi^+) (alpha ket(1) + beta ket(0)) + 1 / 2 ket(Phi^-) (alpha ket(1) - beta ket(0)) \
    & + 1 / 2 ket(Psi^+) (alpha ket(0) + beta ket(1)) + 1 / 2 ket(Psi^-) (alpha ket(0) - beta ket(1)) $
  です。ボブの状態とかけるゲートは、$ket(Phi^+)$なら$X ket(psi)$で$X$、$ket(Phi^-)$なら$X Z ket(psi)$で$X$のあとに$Z$、$ket(Psi^+)$なら$ket(psi)$で何もせず、$ket(Psi^-)$なら$Z ket(psi)$で$Z$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　結果が届く前のボブは、4~つの状態$X ket(psi)$、$X Z ket(psi)$、$ket(psi)$、$Z ket(psi)$が$1 slash 4$ずつ混ざった集まりです。係数はそれぞれ$(beta, alpha)$、$(-beta, alpha)$、$(alpha, beta)$、$(alpha, -beta)$なので、密度行列の対角は$(|alpha|^2 + |beta|^2) slash 2 = 1 slash 2$ずつ、非対角は$(beta alpha^* - beta alpha^* + alpha beta^* - alpha beta^*) slash 4 = 0$で、$I slash 2$です。$alpha$、$beta$によらないので、ボブは入力を判別できません。状態を復元するには、光速を超えて伝わることのない2ビットの記録が必要です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　アリスが測ったあと、量子ビット1・2は測って出たベル状態になり、$alpha$、$beta$の情報は残りません。もしアリスの手元にもとの状態が残ったら、未知の状態$ket(psi)$がアリスとボブの2か所にできることになり、未知の状態は写せないという複製不可能定理に反します。
  ]
]

#pagebreak(weak:true)
#answer("out5", [5], kind: [到達テスト], aim: [BB84で盗み聞きを見つけるのに必要な数を見積もり、1~重項の相関からCHSHの不等式の破れを計算し、複製不可能定理が安全性を支えることを説明できること。], back: [#box[第7節]ステップ2・4・5・7、確認問題7.2])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　比べた1ビットが食い違う確率は$1 slash 4$なので、$n$~個すべてが一致して見逃す確率は$(3 slash 4)^n$です。$(3 slash 4)^n <= 0.001$から$n >= ln 0.001 slash ln 0.75 approx 24.0$で、$(3 slash 4)^24 approx 0.00100$はわずかに大きいので、$n >= 25$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　1~重項では$E = -cos (theta_a - theta_b)$なので
  $ S = -cos 30 degree - (-cos 90 degree) + (-cos 30 degree) + (-cos 30 degree) = -3 cos 30 degree = -(3 sqrt(3)) / 2 approx -2.60 $
  です。#h(1.2pt)$|S| approx 2.60 > 2$なので、CHSHの不等式を破っています。局所性が成り立ち、結果が前もって決まっている（イブが前もって知りうる）しくみでは説明できない相関です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　写せる機械があれば、イブは送られてきた量子ビットの写しをとり、もとの量子ビットはそのままボブに送れます。ボブの結果は乱れず、2人の鍵は食い違いません。基底が公表されたあとに、イブは写しを正しい基底で測って鍵の値を読み取れます。盗み聞きが状態を乱すのは、未知の状態を写せないからです。
  ]
]

#pagebreak(weak:true)
#answer("out6", [6], kind: [到達テスト], aim: [グローバーのアルゴリズムを係数の折り返しで具体的に計算していちばんよい回数を求め、位相のオラクルと干渉で関数の性質を見分け、干渉が必要な理由を説明できること。], back: [#box[第8節]ステップ1〜6、#study-ref("read-6")[解説例「4~つの中から探す」]、図8.1])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　はじめの係数を$a = 1 slash sqrt(8)$とします。
  - 1~回目：$O_w$で目印が$-a$、平均は$(7 a - a) slash 8 = 0.75 a$です。折り返すと、目印は$1.5 a + a = 2.5 a$、ほかは$1.5 a - a = 0.5 a$です。確率は$(2.5)^2 slash 8 = 25 slash 32 approx 0.78$です。
  - 2~回目：$O_w$のあとの平均は$(3.5 a - 2.5 a) slash 8 = 0.125 a$です。折り返すと、目印は$0.25 a + 2.5 a = 2.75 a$、ほかは$-0.25 a$で、確率は$121 slash 128 approx 0.95$です。
  - 3~回目：$O_w$のあとの平均は$(-1.75 a - 2.75 a) slash 8 = -0.5625 a$です。折り返すと、目印は$-1.125 a + 2.75 a = 1.625 a$で、確率は$(1.625)^2 slash 8 approx 0.33$です。
  いちばんよいのは$k = 2$です。$sin theta = 1 slash sqrt(8)$から$theta approx 0.361$、$pi slash (4 theta) - 1 slash 2 approx 1.67$とも合います。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$H times.o H ket(00) = (ket(00) + ket(01) + ket(10) + ket(11)) slash 2$です。$f(x) = 0$なら$O_f$は何もせず、もう1回$H times.o H$をかけると$ket(00)$に戻るので、確実に00が出ます。$f(x) = x_1 plus.o x_2$なら、$ket(01)$と$ket(10)$の符号が変わって
  $ 1 / 2 (ket(00) - ket(01) - ket(10) + ket(11)) = ket(-) ket(-) $
  になり、$H times.o H$で$ket(11)$になるので、確実に11が出ます。00が出れば定数、出なければ半分で1を返す関数と、1~回の呼び出しで見分けられます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$O_w$は目印の係数の符号を変えるだけで、大きさは変えないので、確率は変わりません。しかも$O_w^2 = I$なので、くり返しても符号が行き来するだけです。符号のちがいを大きさのちがいに変えるには、$D$で係数どうしを干渉させる必要があります。
  ]
]

#pagebreak(weak:true)
#set text(size:10pt)
#set par(leading:0.9em)
#answer("out7", [7], kind: [到達テスト], aim: [量子フーリエ変換の積の形を具体的な数で確かめ、周期から最大公約数で素因数分解し、$y slash N$に近い分数から周期を決められること。], back: [#box[第9節]ステップ1〜3・6・8・9、確認問題9.1])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　定義では、$x = 5$、$y = 3$なので
  $ 1 / sqrt(8) ee^(2 pi ii dot 15 slash 8) = 1 / sqrt(8) ee^(-ii pi slash 4) $
  です。積の形では、$x_1 = 1$、$x_2 = 0$、$x_3 = 1$で、$0.x_3 = 1 slash 2$、$0.x_2 x_3 = 1 slash 4$、$0.x_1 x_2 x_3 = 5 slash 8$なので、3~つの因子は$ket(0) - ket(1)$、$ket(0) + ii ket(1)$、$ket(0) + ee^(5 pi ii slash 4) ket(1)$（それぞれ$1 slash sqrt(2)$をかけたもの）です。

  $ket(011)$では、1つ目から$ket(0)$の係数1、2つ目と3つ目から$ket(1)$の係数$ii$と$ee^(5 pi ii slash 4)$をとるので
  $ 1 / sqrt(8) times ii times ee^(5 pi ii slash 4) = 1 / sqrt(8) ee^(7 pi ii slash 4) = 1 / sqrt(8) ee^(-ii pi slash 4) $
  で、一致します。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$4^x mod 35$は、$x = 0, 1, dots, 6$で$1, 4, 16, 29, 11, 9, 1$なので、$r = 6$です。$4^3 = 64$で、$64 mod 35 = 29$、$29 + 1 = 30$は35で割り切れません。
  $ gcd(64 - 1, 35) = gcd(63, 35) = 7, quad gcd(64 + 1, 35) = gcd(65, 35) = 5 $
  なので、$35 = 5 times 7$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$y slash N$と$2 slash 3$を比べると
  $ 1365 / 2048 approx 0.66650, quad 2 / 3 approx 0.66667 $
  で、差は約$1.6 times 10^(-4)$です。$1 slash (2 N)$は約$2.4 times 10^(-4)$なので、差はそれより小さくな#sym.wj;っています。$N = 2048$は$35^2$より大きいので、差がこれ以下で分母が35より小さい分数は、$2 slash 3$だけです。

  $k slash r$を約分したものが$2 slash 3$なので、$r$は3の倍数です。$r = 3$を試すと、$4^3 mod 35 = 29$で1ではないので、ちがいます。次の6を試すと
  $ 4^6 mod 35 = 29^2 mod 35 = 841 mod 35 = 1 $
  なので、$r = 6$と決まります。$y = 1365$は、$4 times 2048 slash 6 approx 1365.3$にいちばん近い$y$でした。
  ]
]

#pagebreak(weak:true)
#set text(size:10.5pt)
#set par(leading:1.05em)
#answer("out8", [8], kind: [到達テスト], aim: [弱いもつれの重なりで干渉が見えにくくなる回数を求め、緩和時間の関係を導き、誤り訂正の失敗する確率と9~量子ビットの符号の直し方を説明できること。], back: [#box[第10節]ステップ3〜6、#study-ref("read-10")[解説例「待つと、干渉が見えにくくなる」]、#box[第11節]ステップ2・4・6])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　非対角成分が$gamma$~倍になると、0が出る確率は$(1 + gamma) slash 2$、1は$(1 - gamma) slash 2$で、差は$gamma$です。$gamma = ee^(-N epsilon^2 slash 2) = 1 slash 2$から
  $ N = (2 ln 2) / epsilon^2 = (2 times 0.6931) / 0.0025 approx 554.5 $
  なので、約555~個です（近似を使わずに$cos^N epsilon = 1 slash 2$を解いても$N approx 554.3$で、555~個めで半分を下回ります）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　独立な2~つの原因の倍率はかけ合わさるので、$ee^(-t slash (2 T_1)) ee^(-t slash T_phi) = ee^(-t slash T_2)$から
  $ 1 / T_2 = 1 / (2 T_1) + 1 / T_phi $
  です。$1 slash T_phi = 1 slash 60 - 1 slash 160 = 5 slash 480 = 1 slash 96$（単位は$"μs"^(-1)$）なので、$T_phi = 96 thin "μs"$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$3 p^2 - 2 p^3 = 0.0075 - 0.00025 = 7.25 times 10^(-3)$で、符号を使わないときの$0.05$の約$1 slash 7$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$Y = ii X Z$なので、7~個目にビット反転と位相反転が同時に起きたのと同じです。3つ目の組（7〜9~個目）の中では、$Z_7 Z_8$が$-1$、$Z_8 Z_9$が$+1$になり、7~個目の反転とわかるので、7~個目に$X$をかけます。また、3つ目の組の符号が変わるので、1〜6~個目の$X$の積は$+1$のまま、4〜9~個目の$X$の積が$-1$になり、3つ目の組とわかるので、7〜9~個目のどれか1~個に$Z$をかけます。両方を直すと、全体の位相を除いて、もとの状態に戻ります。
  ]
]
