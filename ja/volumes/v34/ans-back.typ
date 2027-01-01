#import "/template/physics.typ": *

#ans-chapter([到達テストの解答])

#answer("out1", [1], kind: [到達テスト], aim: [場合に分けて足す計算で、条件付き確率を求め、情報が増えると確率が変わることを確かめること。独立かどうかを、定義の式で判定できること。], back: [第1節ステップ4〜6、#study-ref("read-1")[解説例「検出器が知らせたとき」]、確認問題1.2])[
  部品が不良品である事象を$D$、1~回目と2~回目の判定が「不良」である事象を$B_1$、$B_2$とします。

  良品である事象は$D$の余事象$overline(D)$で、$P(D) = 0.020$、$P(B_1 | D) = 0.95$、$P(B_1 | overline(D)) = 0.030$です。

  #strong[(1)]　不良品と良品に分けて足すと
  $ P(B_1) = 0.020 times 0.95 + 0.980 times 0.030 = 0.0190 + 0.0294 = 0.0484 $
  です。

  #strong[(2)]　$P(D inter B_1) = 0.0190$なので
  $ P(D | B_1) = 0.0190 / 0.0484 approx 0.39 $
  です。不良品はもともと少ないので、「不良」と出ても、半分以上は良品です。

  #strong[(3)]　不良品かどうかを固定すると判定は独立です。2~回とも「不良」と出る確率は不良品なら$0.95^2$、良品なら$0.030^2$です。
  $ P(B_1 inter B_2) = 0.020 times 0.9025 + 0.980 times 0.0009 = 0.01805 + 0.000882 = 0.018932 $
  なので、$P(D | B_1 inter B_2) = 0.01805 slash 0.018932 approx 0.95$です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$P(B_1) P(B_2) = 0.0484^2 approx 0.0023$で、$P(B_1 inter B_2) approx 0.0189$と等しくないので、独立ではありません。1~回目が「不良」と出たとき、2~回目も「不良」と出る確率は
  $ P(B_2 | B_1) = 0.0189 / 0.0484 approx 0.39 $
  で、何も知らないときの$P(B_2) = 0.0484$より大きくなっています。1~回目が「不良」と出ると、その部品が不良品である確率が0.020から0.39に上がり、2~回目も「不良」と出やすくなるからです。

  不良品かどうかを固定した場合に限り、判定は独立です。
  ]
]

#pagebreak(weak:true)
#answer("out2", [2], kind: [到達テスト], aim: [確率密度関数の積分で確率を求め、確率変数を取り替えたときの確率密度関数と、期待値・分散、独立な和の分散を計算できること。], back: [第2節ステップ2・4、定理（確率変数の取り替え）、第3節ステップ1〜5、定理（独立な確率変数の和）、確認問題2.3・3.1])[
  #strong[(1)]　積分は
  $ integral_0^pi 1 / 2 sin theta dif theta = 1 / 2 [-cos theta]_0^pi = 1 / 2 (1 + 1) = 1 $
  です。$Theta < pi slash 3$の確率は
  $ integral_0^(pi slash 3) 1 / 2 sin theta dif theta = 1 / 2 (1 - cos (pi / 3)) = 1 / 4 $
  です。

  #strong[(2)]　$u = cos theta$は$0 <= theta <= pi$で1つずつ対応し、$abs(dif theta slash upright(d) u) = 1 slash abs(dif u slash upright(d) theta) = 1 slash sin theta$です。
  $ p_U (u) = p(theta) abs((dif theta) / (dif u)) = 1 / 2 sin theta times 1 / (sin theta) = 1 / 2 quad (-1 <= u <= 1) $
  で、$U$は$-1$から1まで一様に分布します。

  #strong[(3)]　$chevron.l U chevron.r = integral_(-1)^1 u slash 2 dif u = 0$、$chevron.l U^2 chevron.r = integral_(-1)^1 u^2 slash 2 dif u = 1 slash 3$なので、分散は$1 slash 3 - 0^2 = 1 slash 3$です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　和の期待値はいつも期待値の和で、独立なので分散も足し算です。期待値は$300 times 0 = 0$、分散は$300 times 1 slash 3 = 100$で、標準偏差は$sqrt(100) = 10$です。300~本の矢印の$z$成分の和は、ふつう$plus.minus 10$~本分くらいにしかなりません。
  ]
]

#pagebreak(weak:true)
#answer("out3", [3], kind: [到達テスト], aim: [独立な試行の数え上げが二項分布になり、$N$が大きく$p$が小さいとポアソン分布で表せることを使い、検出回数のばらつきと待ち時間を見積もれること。], back: [第4節ステップ1・2、定理（二項分布の期待値と分散）、第5節ステップ1〜3、定理（ポアソン分布の期待値と分散）、#study-ref("read-6")[解説例「検出器の数え方」]、確認問題5.1・5.2])[
  #strong[(1)]　どの原子も、1~秒間に崩壊するかしないかの独立な試行なので、$n$は二項分布に従います。
  $ N = 1.0 times 10^(10), quad p = 2.5 times 10^(-10), quad N p = 2.5, quad N p (1 - p) approx 2.5 $
  なので、期待値も分散も2.5です（$1 - p$は1とほとんど区別できません）。

  #strong[(2)]　$N$がとても大きく、$p$がとても小さく、$N p = 2.5$が決まった大きさなので、期待値$lambda = 2.5$のポアソン分布で表せます。$P(n) = lambda^n ee^(-lambda) slash n!$から
  $ P(0) = ee^(-2.5) approx 0.082, quad P(1) = 2.5 ee^(-2.5) approx 0.205 $
  $ P(2) = 2.5^2 / 2 ee^(-2.5) approx 0.257, quad P(3) = 2.5^3 / 6 ee^(-2.5) approx 0.214 $
  です。

  #strong[(3)]　$t$~秒間数えると、期待値は$lambda = 2.5 t$で、標準偏差は$sqrt(lambda)$です。相対的なばらつきは$1 slash sqrt(lambda)$なので、$1 slash sqrt(lambda) = 0.02$から$lambda = 2.5 times 10^3$、$t = 1.0 times 10^3$~s（約17~分）です。この間に崩壊する原子は$2.5 times 10^3$~個で、全体の$10^(10)$~個に比べてごくわずかなので、割合は変わらないとしてかまいません。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　次の崩壊までの時間が1.0~秒より長いのは、数えたあとの1.0~秒間に1つも崩壊しないときです。その数は期待値2.5のポアソン分布に従うので、確率は(2)の$P(0) = ee^(-2.5) approx 0.082$と同じです。待ち時間は、平均0.40~sの指数分布に従っています。
  ]
]

#pagebreak(weak:true)
#answer("out4", [4], kind: [到達テスト], aim: [階乗の積分を山の近くで展開してスターリングの公式を導き、二項分布の山の形からガウス分布を導いて、確率を見積もれること。], back: [第6節ステップ1〜5、第10巻第7節のガウス積分、#study-ref("read-7")[解説例「コインを100~回投げる」]、確認問題6.3])[
  #strong[(1)]　$x^n ee^(-x) = ee^(f(x))$、$f(x) = n ln x - x$とおきます。$f'(x) = n slash x - 1$は$x = n$で0になり、$f''(x) = -n slash x^2$は$x = n$で$-1 slash n$です。山の近くで2次まで展開すると
  $ f(x) approx n ln n - n - (x - n)^2 / (2 n) $
  です。山の幅$sqrt(n)$は$n$に比べて小さいので、積分の範囲を$-infinity$までのばしてガウス積分を使うと
  $ n! approx n^n ee^(-n) integral_(-infinity)^infinity ee^(-(x - n)^2 slash (2 n)) dif x = sqrt(2 pi n) n^n ee^(-n) $
  です。

  #strong[(2)]　$q = 1 - p$とします。$n = N p$では$N - n = N q$なので
  $ ln P(N p) = ln N! - ln (N p)! - ln (N q)! + N p ln p + N q ln q $
  です。(1)の式の対数$ln m! approx m ln m - m + (1 slash 2) ln(2 pi m)$を入れると、$m ln m$の項は
  $ N ln N - N p ln (N p) - N q ln (N q) + N p ln p + N q ln q = 0 $
  と消えます（$ln N$の項どうしと、$ln p$、$ln q$の項どうしが打ち消し合います）。$-m$の項も$-N + N p + N q = 0$と消えて
  $ ln P(N p) approx 1 / 2 ln (2 pi N) - 1 / 2 ln (2 pi N p) - 1 / 2 ln (2 pi N q) = -1 / 2 ln (2 pi N p q) $
  が残ります。$N p q = 900 times 0.1 times 0.9 = 81$なので、$P(90) approx 1 slash sqrt(2 pi times 81) approx 0.0443$です（二項分布から直接求めても小数第4位まで同じです）。

#block(width: 100%, breakable:false,sticky:true)[
  #strong[(3)]　隣り合う確率の比は$P(n+1) slash P(n)=((N-n) slash (n+1))(p slash q)$です。対数の差を微分で近似し、山の近くで$n+1 approx n$とすると
  $ (dif) / (dif n) ln P(n) approx ln (N - n) - ln n + ln (p / q) $
  で、これが0になるのは$(N - n) p = n q$、つまり$n = N p$です。もう1~回微分すると$-1 slash (N - n) - 1 slash n$で、$n = N p$では$-1 slash (N q) - 1 slash (N p) = -1 slash (N p q)$です。2次まで展開すると
  $ ln P(n) approx ln P(N p) - (n - N p)^2 / (2 N p q) $
  で、期待値$N p$、分散$N p q$のガウス分布の形です。(2)の$P(N p) approx 1 slash sqrt(2 pi N p q)$は、ガウス分布の頂上の高さと一致しています。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　期待値は90、標準偏差は$sqrt(81) = 9$なので、72~回から108~回は平均$plus.minus 2 sigma$の範囲で、確率はおよそ0.95です。二項分布の値を正確に足すと0.960で、少し大きくなります。和には端の72~回と108~回の確率がまるごと入るので、ガウス分布でいえば71.5から108.5まで積分したことに当たるからです（その積分は0.960）。
  ]
]

#pagebreak(weak:true)
#answer("out5", [5], kind: [到達テスト], aim: [特性関数を計算して期待値と分散を読み、独立な和の特性関数が積になることから中心極限定理を確かめ、ローレンツ型の分布ではこの定理を使えないことを説明できること。], back: [第7節ステップ1〜5、定義（特性関数）、定理（中心極限定理）、確認問題7.1〜7.3])[
  #strong[(1)]　$phi(k) = integral_0^infinity ee^(-x) ee^(ii k x) dif x = integral_0^infinity ee^(-(1 - ii k) x) dif x = 1 slash (1 - ii k)$です。展開すると
  $ phi(k) = 1 + ii k + (ii k)^2 + dots = 1 + ii k - k^2 + dots $
  です。$phi(k) = 1 + ii k chevron.l X chevron.r - (k^2 slash 2) chevron.l X^2 chevron.r + dots$と比べて、$chevron.l X chevron.r = 1$、$chevron.l X^2 chevron.r = 2$なので、分散は$2 - 1 = 1$です。

  #strong[(2)]　独立な和の特性関数は積なので、$phi_S (k) = (1 - ii k)^(-N)$です。

  #strong[(3)]　$chevron.l ee^(ii k Z) chevron.r = ee^(-ii k sqrt(N)) chevron.l ee^(ii (k slash sqrt(N)) S_N) chevron.r$なので
  $ phi_Z (k) = ee^(-ii k sqrt(N)) (1 - (ii k) / sqrt(N))^(-N) $
  です。$u = ii k slash sqrt(N)$として、$-ln(1 - u) = u + u^2 slash 2 + u^3 slash 3 + dots$を使うと
  $ ln phi_Z (k) = -ii k sqrt(N) + N (u + u^2 / 2 + u^3 / 3 + dots) = -k^2 / 2 - (ii k^3) / (3 sqrt(N)) + dots $
  で、$N -> infinity$では$-k^2 slash 2$だけが残ります。$phi_Z -> ee^(-k^2 slash 2)$は、平均0、分散1のガウス分布の特性関数です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　平均を$M = S_N slash N$とすると、$chevron.l ee^(ii k M) chevron.r = chevron.l ee^(ii (k slash N) S_N) chevron.r$なので
  $ phi_M (k) = (ee^(-b abs(k) slash N))^N = ee^(-b abs(k)) $
  で、1~個のときと同じです。特性関数が同じなので、$M$の確率密度関数も$(b slash pi) slash (x^2 + b^2)$のままで、$N$によりません。

  この分布では$integral x^2 p(x) dif x$が限りなく大きくなり、平均も分散も定義できないので、中心極限定理の条件を満たしません。いくつ平均しても、ばらつきは狭まりません。
  ]
]

#pagebreak(weak:true)
#answer("out6", [6], kind: [到達テスト], aim: [ランダムウォークの位置の期待値と分散を求め、1~歩ごとの式から拡散方程式と拡散係数を導き、二項分布と熱核の関係と、拡散の時間の見積もりを使えること。], back: [第8節ステップ1〜3、定理（ランダムウォークと熱核）、式を読む、#study-ref("read-8")[解説例「かき混ぜない紅茶の砂糖」]、図8.2、確認問題8.1・8.3])[
  #strong[(1)]　1~歩ごとの変位$s_i$は$plus.minus a$を確率$1 slash 2$ずつでとるので、$chevron.l s_i chevron.r = 0$、$chevron.l s_i^2 chevron.r = a^2$です。$X_N = s_1 + dots + s_N$は独立な和なので、期待値は0、分散は$N a^2$です。

  #strong[(2)]　左辺を$t$で1次まで、右辺を$x$で2次まで展開すると
  $ P + tau (partial P) / (partial t) approx 1 / 2 (2 P + a^2 (partial^2 P) / (partial x^2)) $
  です（右辺の$plus.minus a thin partial P slash partial x$は打ち消し合います）。$P$を消して$tau$で割ると
  $ (partial P) / (partial t) = a^2 / (2 tau) (partial^2 P) / (partial x^2), quad D = a^2 / (2 tau) $
  です。

  #strong[(3)]　50~歩で原点に戻るのは、右へ25~歩、左へ25~歩のときなので、確率は
  $ binom(50, 25) / 2^50 approx 0.1123 $
  です。熱核では、$t = 50 tau$で$D t = 50 a^2 slash 2 = 25 a^2$なので
  $ 2 a times 1 / sqrt(4 pi D t) = (2 a) / sqrt(100 pi a^2) = 2 / sqrt(100 pi) approx 0.1128 $
  で、0.5%ほどの差で一致します。$X_N$は間隔$2 a$の値しかとらないので、1つの値の確率は、確率密度に$2 a$を掛けたものになります。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　3次元では$chevron.l r^2 chevron.r = 6 D t$なので
  $ t = (chevron.l r^2 chevron.r) / (6 D) = (1.0 times 10^(-5))^2 / (6 times 4 times 10^(-13)) "s" approx 42 "s" $
  です。
  ]
]

#pagebreak(weak:true)
#answer("out7", [7], kind: [到達テスト], aim: [平均のばらつき$sigma slash sqrt(N)$と誤差の伝播の式を使い、2つの測定のずれに相関があるときは、共分散の項を足して計算できること。], back: [第9節ステップ1〜3、定義（共分散と相関係数）、定理（誤差の伝播）、#study-ref("read-9")[解説例「振り子で測った重力加速度」]、確認問題9.1〜9.3])[
  #strong[(1)]　$N = 9$~回の平均のばらつきは$0.06 slash sqrt(9) = 0.02$~cmです。

  #strong[(2)]　$V = pi times 2.00^2 times 6.00 slash 4=6 pi approx 18.85$~cm³です。$V$は$d^2 h$に比例するので、$partial V slash partial d = 2 V slash d$、$partial V slash partial h = V slash h$で、割合で書くと
  $ (sigma_V / V)^2 = (2 sigma_d / d)^2 + (sigma_h / h)^2 = 0.010^2 + 0.0033^2 approx 1.11 times 10^(-4) $
  です。$sigma_V slash V approx 0.0105$なので、$V = 18.8 plus.minus 0.2$~cm³です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　ずれに相関があると、誤差の伝播の式に共分散の項$2 (partial V slash partial d)(partial V slash partial h) sigma_(d h)$がつきます。$sigma_(d h) = rho sigma_d sigma_h$（$rho$は相関係数）を割合で書くと
  $ (sigma_V / V)^2 = (2 sigma_d / d)^2 + (sigma_h / h)^2 + 2 times 2 times 1 times rho (sigma_d / d) (sigma_h / h) approx (1.11 + 0.67 rho) times 10^(-4) $
  です。$V approx 18.85$~cm³を掛けると、$rho = 0.5$と$rho = -0.5$では
  $ sigma_V approx 18.85 sqrt(1.44 times 10^(-4)) space "cm"^3 approx 0.23 space "cm"^3, quad sigma_V approx 18.85 sqrt(0.78 times 10^(-4)) space "cm"^3 approx 0.17 space "cm"^3 $
  です。$d$と$h$はどちらも大きくなると$V$を大きくするので、共分散が正（同じ向きにずれやすい）なら、2つのずれが足し合わさって$V$のばらつきが大きくなります。共分散が負なら、打ち消し合って小さくなります。
  ]
]

#pagebreak(weak:true)
#answer("out8", [8], kind: [到達テスト], aim: [最小2乗法で直線と原点を通る直線を求め、傾きと切片のばらつきを誤差の伝播で求めること。変数を取り替えて直線にする関係を選べること。], back: [第10節ステップ1〜4、定義（最小2乗法）、定理（傾きと切片のばらつき）、#study-ref("read-10")[解説例「5つの点に直線を引く」]、確認問題10.1〜10.3])[
  $x = V$、$y = I$とすると、和は次のとおりで、$Delta = N S_(x x) - S_x^2 = 105$です。
  $ N = 6, quad S_x = 21, quad S_(x x) = 91, quad S_y = 4.21, quad S_(x y) = 18.19 $

  #strong[(1)]
  $ a = (6 times 18.19 - 21 times 4.21) / 105 approx 0.197 "mA/V", quad b = (91 times 4.21 - 21 times 18.19) / 105 approx 0.011 "mA" $
  です。

  #strong[(2)]　第10節の定理$sigma_a = sigma sqrt(N slash Delta)$、$sigma_b = sigma sqrt(S_(x x) slash Delta)$から
  $ sigma_a = 0.02 times sqrt(6 / 105) approx 0.0048 "mA/V", quad sigma_b = 0.02 times sqrt(91 / 105) approx 0.019 "mA" $
  です。$b = 0.011 plus.minus 0.019$~mAは、0からのずれが$sigma_b$より小さいので、0と見なしてかまいません。

  #strong[(3)]　原点を通る直線では
  $ a = S_(x y) / S_(x x) = 18.19 / 91 approx 0.1999 "mA/V", quad sigma_a = sigma / sqrt(S_(x x)) = 0.02 / sqrt(91) approx 0.0021 "mA/V" $
  です。$R = 1 slash a approx 5.00$~V/mA $= 5.00$~kΩで、$abs(dif R slash upright(d) a) = 1 slash a^2$なので、誤差の伝播から$R$のばらつきは$sigma_a slash a^2 approx 0.052$~kΩ、$R = 5.00 plus.minus 0.05$~kΩです。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　対数をとると$ln I = ln I_0 - t slash tau$で、$ln I$を縦軸、$t$を横軸にとると直線になります。最小2乗法で求めた傾きを$a$とすると$a = -1 slash tau$なので、$tau = -1 slash a$です。
  ]
]
