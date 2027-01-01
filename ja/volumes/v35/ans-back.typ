#import "/template/physics.typ": *

#ans-chapter([到達テストの解答])

#answer("out1", [1], kind: [到達テスト], aim: [微視状態と巨視状態を区別して状態数を数え、等重率の原理で確率を求められること。状態数の対数がいちばん大きくなる巨視状態と、そのまわりの幅が$1 slash sqrt(N)$に比例することを示せること。], back: [第1節ステップ1〜4、確認問題1.2・1.3、第2節ステップ1〜3、定義（等重率の原理とミクロカノニカル分布）、確認問題2.1])[
  #strong[(1)]　分子1~つごとに3~つの区画の選び方があるので、微視状態は$3^3 = 27$~個です。左にいる$n$~個の選び方が$binom(3, n)$~通りで、残りの$3 - n$~個は、それぞれほかの2~つの区画のどちらかにいるので$2^(3 - n)$~通りです。
  $ W(0) = 1 times 8 = 8, quad W(1) = 3 times 4 = 12, quad W(2) = 3 times 2 = 6, quad W(3) = 1 $
  で、合計は$27$です。

  #strong[(2)]　等重率の原理は、「平衡にある孤立した系では、エネルギーなどの条件を満たす微視状態が、どれも同じ確率で現れる」というものです。この原理から、27~個の微視状態はどれも確率$1 slash 27$なので
  $ P(n = 1) = W(1) / 27 = 12 / 27 = 4 / 9 approx 0.44 $
  です。

  #strong[(3)]　(1)と同じように数えると
  $ W(n) = binom(N, n) 2^(N - n) $
  です。スターリングの公式で$ln binom(N, n) approx N s(x)$です（$s(x) = -x ln x - (1 - x) ln (1 - x)$）。したがって
  $ ln W approx N [s(x) + (1 - x) ln 2] $
  です。$x$で微分すると、$s'(x) = ln ((1 - x) slash x)$なので
  $ (dif ln W) / (dif x) = N [ln (1 - x) / x - ln 2] = 0 quad -> quad (1 - x) / x = 2, quad x = 1 / 3 $
  です。左の区画の体積の割合$1 slash 3$と同じです。このとき$ln W approx N ln 3$で、全部の微視状態の数$3^N$の対数と同じ大きさです。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(4)]　$(1 - x) ln 2$は$x$の1次式なので、2~回微分すると0です。$s''(x) = -1 slash x - 1 slash (1 - x)$は、$x = 1 slash 3$で$-3 - 3 slash 2 = -9 slash 2$です。したがって
  $ ln W approx N ln 3 - 9 / 4 N (x - 1 / 3)^2 $
  で、$W$は$x = 1 slash 3$を中心とするガウス分布の形です。$ee^(-(x - 1 slash 3)^2 slash (2 sigma_x^2))$とくらべると
  $ 1 / (2 sigma_x^2) = (9 N) / 4, quad sigma_x = sqrt(2) / (3 sqrt(N)) approx 0.47 / sqrt(N) $
  で、幅は$1 slash sqrt(N)$に比例します。
  ]
]

#pagebreak(weak:true)
#answer("out2", [2], kind: [到達テスト], aim: [相空間の領域の面積から状態数を求め、等重率の原理で求めた位置の分布が時間の平均と一致することを確かめられること。拡大の考えで状態数のべき乗を示し、エネルギーと温度の関係を導けること。], back: [第3節ステップ1〜4、定義（相空間での状態数）、確認問題3.1・3.2、第2節ステップ5、確認問題2.3、第5節の定義（統計力学的温度）、ステップ4、確認問題5.1])[
  #strong[(1)]　粒子が上がれる最高点の高さを$q_0 = E slash (m g)$とします。高さ$q$（$0 <= q <= q_0$）では、$abs(p) <= sqrt(2 m (E - m g q))$です。面積は、$u = E - m g q$とおくと（$dif q = -upright(d) u slash (m g)$）
  $ integral_0^(q_0) 2 sqrt(2 m (E - m g q)) dif q = (2 sqrt(2 m)) / (m g) integral_0^E sqrt(u) dif u = (4 sqrt(2 m)) / (3 m g) E^(3 slash 2) $
  です。自由度は1なので$h$で割って
  $ Omega(E) = (4 sqrt(2 m)) / (3 m g h) E^(3 slash 2) $
  です。

  #strong[(2)]　$E$から$E + delta E$のあいだの領域は、高さ$q$では、$p > 0$と$p < 0$の2~つの細い帯で、帯の$p$の向きの幅は$delta p = delta E slash abs(partial H slash partial p) = m delta E slash abs(p)$です。$q$から$q + dif q$の部分の面積は$2 m delta E dif q slash abs(p)$で、どの点も同じ確からしさなので、確率密度関数は$1 slash abs(p)$に比例します。$abs(p) = sqrt(2 m (E - m g q)) = m sqrt(2 g (q_0 - q))$なので、$1 slash sqrt(q_0 - q)$に比例します。
  $ integral_0^(q_0) (dif q) / sqrt(q_0 - q) = 2 sqrt(q_0) $
  を使って規格化すると
  $ P(q) = 1 / (2 sqrt(q_0 (q_0 - q))) quad (0 <= q < q_0) $
  です。時間の平均では、高さ$q$での速さ$v = sqrt(2 g (q_0 - q))$を使って、1~往復のうち$q$から$q + dif q$にいる時間は$2 dif q slash v$です。

  確率密度関数は$1 slash v$に比例し、$1 slash v$も$1 slash sqrt(q_0 - q)$に比例するので、規格化すると同じ$P(q)$になります。

  粒子は、ゆっくり動く最高点の近くで見つかりやすくなります。

  #strong[(3)]　$Omega(E)$は、$sum_i (p_i^2 slash (2 m) + m g q_i) <= E$、$q_i >= 0$の領域の$2 N$~次元の体積を$h^N$で割ったものです。すべての$q_i$を$lambda$~倍、すべての$p_i$を$sqrt(lambda)$~倍に拡大すると、どの項も$lambda$~倍になるので、エネルギーが$E$以下の領域は、エネルギーが$lambda E$以下の領域に移ります（$q_i >= 0$も保たれます）。体積は$lambda^N times (sqrt(lambda))^N = lambda^(3 N slash 2)$~倍になるので
  $ Omega(lambda E) = lambda^(3 N slash 2) Omega(E), quad Omega(E) prop E^(3 N slash 2) $
  です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(4)]　$S = k_"B" ln Omega = (3 N slash 2) k_"B" ln E + med "定数"$なので
  $ 1 / T = (partial S) / (partial E) = (3 N k_"B") / (2 E), quad E / N = 3 / 2 k_"B" T $
  です。$h$は$E$によらない項$-N k_"B" ln h$に入るだけなので、温度の式には残りません。1~次元の箱の中を自由に動く粒子なら$E slash N = (1 slash 2) k_"B" T$で、重力のポテンシャルエネルギーの分だけ$k_"B" T$大きくなっています。
  ]
]

#pagebreak(weak:true)
#answer("out3", [3], kind: [到達テスト], aim: [状態数の比と熱力学で同じエントロピー変化を求め、増大則を確率で説明できること。], back: [第2節ステップ3、#study-ref("read-2")[解説例「分子が片側に集まる確率」]、第4節ステップ2〜4、#study-ref("read-5")[解説例「1~molの気体が2~倍の体積に広がる」]、確認問題4.2・4.3])[
  #strong[(1)]　各分子は独立に確率0.99で指定の領域にいます。$N=6.022 times 10^(23)$とすると
  $ P = 0.99^N, quad log_(10) P = N log_(10) 0.99 = 6.022 times 10^(23) times (-4.365 times 10^(-3)) approx -2.63 times 10^(21) $
  で、$P approx 10^(-2.63 times 10^(21))$です。

  #strong[(2)]　運動量の範囲は同じなので、状態数の比は体積比の$N$乗です。
  $ Delta S = k_"B" ln frac(W_V,W_(0.99 V)) = (1 "mol") R ln frac(1,0.99) = 8.314 times 0.01005 "J/K" approx 0.0836 "J/K" $
  です。初めと終わりの温度が同じなので、熱力学では可逆等温膨張で計算します。
  $ Delta S = n R ln frac(V_2,V_1) = (1 "mol") R ln frac(1,0.99) $
  です。$R = N_"A" k_"B"$なので、2~つは一致します。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　$W$を容器全体で許された全微視状態の数、$W_"A"$をそのうちAに属する数とします。等重率から
  $ P(upright(A)) = W_"A" / W = exp(ln W_"A" - ln W) = exp(-(S - S_"A") / k_"B") $
  です。(2)から$(S-S_"A") slash k_"B" approx 6.05 times 10^(21)$なので
  $ P(upright(A)) = ee^(-6.05 times 10^(21)) = 10^(-6.05 times 10^(21) slash 2.303) approx 10^(-2.63 times 10^(21)) $
  となり、(1)と一致します。

  平衡でエントロピーの小さい状態を観測する確率は指数関数的に小さくなります。これが増大則の統計的な意味です。等重率だけでは平衡に達する時間は決まりません。
  ]
]

#pagebreak(weak:true)
#answer("out4", [4], kind: [到達テスト], aim: [エネルギーを分け合う2~つの系で、全体の状態数を最大にする条件から熱平衡を求め、エネルギーの移る向きとエントロピーの増加を確かめられること。], back: [第5節ステップ1〜4、定義（統計力学的温度）、#study-ref("read-6")[解説例「温度の違う2~つの集まりを触れ合わせる」]、確認問題5.2、第4節ステップ1、定義（ボルツマンのエントロピー）、確認問題4.1、第6節ステップ5])[
  #strong[(1)]　$2 N$~個の単振動の状態数は$E_"A"^(2 N)$に、体積が一定の$N$~個の原子の気体の状態数は$E_"B"^(3 N slash 2)$に比例します。AとBの微視状態は別々に選べるので、全体の状態数は積$Omega_"A" (E_"A") Omega_"B" (E - E_"A")$です。対数を$E_"A"$で微分して0とおくと
  $ (2 N) / E_"A" - (3 N slash 2) / (E - E_"A") = 0 quad -> quad E_"A" = 4 / 7 E, quad E_"B" = 3 / 7 E $
  です。温度は$1 slash T = partial S_"A" slash partial E_"A" = 2 N k_"B" slash E_"A"$から
  $ T = E_"A" / (2 N k_"B") = (2 E) / (7 N k_"B") $
  です。Bでも$E_"B" = (3 slash 2) N k_"B" T = 3 E slash 7$で、温度がそろっています。

  #strong[(2)]　$1 slash T_"A" = 2 N k_"B" slash (E slash 2)$、$1 slash T_"B" = (3 N slash 2) k_"B" slash (E slash 2)$なので
  $ T_"A" = E / (4 N k_"B"), quad T_"B" = E / (3 N k_"B") $
  で、Bのほうが温度が高くなっています。エネルギーはBからAへ移ります。(1)で$E_"A"$が$E slash 2$から$4 E slash 7$に増えることとも合います。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　Aの微視状態とBの微視状態は別々に選べるので、全体の状態数は積$W_"A" W_"B"$です。対数をとると
  $ S = k_"B" ln (W_"A" W_"B") = k_"B" ln W_"A" + k_"B" ln W_"B" = S_"A" + S_"B" $
  で、和になります。エントロピーの変化は
  $ Delta S = 2 N k_"B" ln (4 slash 7) / (1 slash 2) + 3 / 2 N k_"B" ln (3 slash 7) / (1 slash 2) = N k_"B" (2 ln 8 / 7 + 3 / 2 ln 6 / 7) $
  です。$2 ln (8 slash 7) approx 0.2671$、$(3 slash 2) ln (6 slash 7) approx -0.2312$なので、$Delta S approx 0.0358 N k_"B"$で、正です。Bの減少よりAの増加のほうが大きくなっています。
  ]
]

#pagebreak(weak:true)
#answer("out5", [5], kind: [到達テスト], aim: [ガウス積分から高次元球の体積を導き、理想気体の状態数・エントロピー・エネルギーと温度の関係・状態方程式を導けること。エネルギーと運動量の関係を変えたとき、何が変わり、何が変わらないかを説明できること。], back: [第6節ステップ1〜5、定理（高次元球の体積）、確認問題6.1〜6.3、第3節ステップ4、確認問題3.2])[
  #strong[(1)]　$n$~次元のガウス積分を2~通りに計算します。座標ごとに分けると
  $ I = integral ee^(-(x_1^2 + dots.c + x_n^2)) dif x_1 dots.c dif x_n = (integral_(-infinity)^infinity ee^(-x^2) dif x)^n = pi^(n slash 2) $
  です。一方、$V_n (r) = C_n r^n$とおくと、半径$r$から$r + dif r$の殻の体積は$n C_n r^(n - 1) dif r$なので、$t = r^2$とおいて
  $ I = integral_0^infinity ee^(-r^2) n C_n r^(n - 1) dif r = (n C_n) / 2 integral_0^infinity ee^(-t) t^(n slash 2 - 1) dif t = n / 2 C_n Gamma(n / 2) = C_n Gamma(n / 2 + 1) $
  です。2~つを等しいとおくと$C_n = pi^(n slash 2) slash Gamma(n slash 2 + 1)$です。

  #strong[(2)]　位置は、原子ごとに体積$V$の中なので$V^N$です。運動量は、$sum abs(bold(p)_i)^2 slash (2 m) <= E$が半径$sqrt(2 m E)$の$3 N$~次元の球なので
  $ Omega(E) = V^N / h^(3 N) times (pi^(3 N slash 2) (2 m E)^(3 N slash 2)) / Gamma(3 N slash 2 + 1) = (V / h^3)^N (2 pi m E)^(3 N slash 2) / Gamma(3 N slash 2 + 1) $
  です。スターリングの公式$ln Gamma(3 N slash 2 + 1) approx (3 N slash 2) ln (3 N slash 2) - 3 N slash 2$を使うと
  $ S = k_"B" ln Omega approx N k_"B" [ln V + 3 / 2 ln (4 pi m E) / (3 N h^2) + 3 / 2] $
  です。

  #strong[(3)]　熱力学の基本関係式から$(partial S slash partial E)_(V, N) = 1 slash T$、$(partial S slash partial V)_(E, N) = P slash T$です。
  $ 1 / T = (3 N k_"B") / (2 E), quad P / T = (N k_"B") / V $
  なので、$E = (3 slash 2) N k_"B" T$、$P V = N k_"B" T$です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(4)]　運動量の部分は、次の領域の$3 N$~次元の体積です。
  $ c abs(bold(p)_1) + c abs(bold(p)_2) + dots.c + c abs(bold(p)_N) <= E $
  すべての$bold(p)_i$を$lambda$~倍すると、左辺も$lambda$~倍になります。エネルギーが$E$以下の領域は$lambda E$以下の領域に移り、体積は$lambda^(3 N)$~倍になるので
  $ Omega prop V^N E^(3 N) $
  です。$S = N k_"B" ln V + 3 N k_"B" ln E + med "定数"$から
  $ 1 / T = (3 N k_"B") / E, quad P / T = (N k_"B") / V $
  で、$E = 3 N k_"B" T$、$P V = N k_"B" T$です。粒子1~つあたりのエネルギーは、(3)の$(3 slash 2) k_"B" T$の2~倍になりますが、状態方程式は同じです。

  状態方程式は、位置だけを数えた$V^N$から出てくるので、エネルギーと運動量の関係によりません。

  $E$を使って書くと、圧力は(3)で$P = 2 E slash (3 V)$、(4)で$P = E slash (3 V)$です。
  ]
]

#pagebreak(weak:true)
#answer("out6", [6], kind: [到達テスト], aim: [サッカー-テトロードの式でエントロピーを数値で求め、実験とくらべられること。原子を区別した数え方の矛盾と、$N!$で割る意味、混合のエントロピーを説明できること。], back: [第7節ステップ1〜6、定理（サッカー-テトロードの式）、#study-ref("read-8")[解説例「アルゴンのエントロピーを実験とくらべる」]、確認問題7.1〜7.3])[
  #strong[(1)]　原子1~つあたりの体積は
  $ V / N = (k_"B" T) / P = (1.381 times 10^(-23) times 298) / (1.0 times 10^5) space "m"^3 approx 4.115 times 10^(-26) space "m"^3 $
  です。
  $ (2 pi m k_"B" T) / h^2 = (2 pi times 3.351 times 10^(-26) times 1.381 times 10^(-23) times 298) / (6.626 times 10^(-34))^2 space "m"^(-2) approx 1.974 times 10^(21) space "m"^(-2) $
  の$3 slash 2$乗は$8.77 times 10^(31) space "m"^(-3)$で、$V slash N$をかけると$3.61 times 10^6$、対数は$15.10$です。
  $ S_"m" = R (15.10 + 2.50) approx 146.3 "J/(mol·K)" $
  です。実験値146.3~#box[J/(mol·K)]と、表示した桁まで一致します。

  #strong[(2)]　$N!$で割らないエントロピーは$S' = N k_"B" [ln V + (3 slash 2) ln (4 pi m E slash (3 N h^2)) + 3 slash 2]$です。仕切りを入れると、それぞれの側は$N slash 2$~個、体積$V slash 2$、エネルギー$E slash 2$で、$E slash N$は変わりません。2~つの側の和は
  $ 2 times N / 2 k_"B" [ln V / 2 + 3 / 2 ln (4 pi m E) / (3 N h^2) + 3 / 2] = S' - N k_"B" ln 2 $
  なので、$-N k_"B" ln 2 = -R ln 2 approx -5.76$~J/K変わったことになります。仕切りを入れても、両側の気体の温度・圧力・密度は何も変わらないので、エントロピーは変わらないはずです。

  もし変わるなら、孤立した系のエントロピーが何もしないで減り、仕切りを抜けば何も変わらないのに$5.76$~J/K増えることになり、エントロピーが状態で決まる量になりません。

  同じ種類の原子は、入れかえても新しい微視状態にならないので、状態数を$N!$で割ります。エントロピーから$k_"B" ln N! approx N k_"B" (ln N - 1)$を引くと、$ln V$が$ln (V slash N)$に、$3 slash 2$が$5 slash 2$に変わり、$E = (3 slash 2) N k_"B" T$を入れると(1)の式になります。

  エントロピーは系の大きさに比例します。両側はどちらも$V slash N$と$E slash N$が同じなので、2~つの側の和はもとのエントロピーと等しく、変化は0になります。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　違う種類の気体は、混ぜても、それぞれが体積$V$から$2 V$に広がったのと同じです。
  $ Delta S = R ln 2 + R ln 2 = 2 R ln 2 = 2 times 8.314 times 0.693 "J/K" approx 11.5 "J/K" $
  です。ネオンどうしなら、仕切りを抜いたあとは2.0~molのネオンが体積$2 V$にあり、$N!$で割ったエントロピーは$S(2 E, 2 V, 2 N) = 2 S(E, V, N)$なので、変化は0です。
  ]
]

#pagebreak(weak:true)
#answer("out7", [7], kind: [到達テスト], aim: [2~準位系の状態数とエントロピーをエネルギーの関数として求め、温度の定義から上の準位にいる割合と熱容量を導けること。割合が半分を超えると温度が負になることを、数値で確かめられること。], back: [第8節ステップ1〜5、定義（負の温度）、確認問題8.1〜8.3、第1節ステップ3、第5節の定義（統計力学的温度）])[
  #strong[(1)]　上の準位にいる$n$~個の選び方の数が状態数で、$W = binom(N, n)$、エネルギーは$E = n epsilon$です。スターリングの公式で、$x = n slash N$として
  $ S = k_"B" ln W approx N k_"B" s(x), quad s(x) = -x ln x - (1 - x) ln (1 - x) $
  です。$E$が$epsilon$増えると$n$が1増えるので
  $ 1 / T = (partial S) / (partial E) = 1 / epsilon (partial S) / (partial n) = k_"B" / epsilon s'(x) = k_"B" / epsilon ln (1 - x) / x $
  です。$(1 - x) slash x = ee^(epsilon slash (k_"B" T))$を$x$について解くと
  $ x = 1 / (ee^(epsilon slash (k_"B" T)) + 1) $
  です。

  #strong[(2)]　0.80~Kでは$epsilon slash (k_"B" T) = 2.5$で、$x = 1 slash (ee^(2.5) + 1) = 1 slash 13.18 approx 0.0759$です。5.0~Kでは$epsilon slash (k_"B" T) = 0.40$で、$x = 1 slash (ee^(0.4) + 1) = 1 slash 2.492 approx 0.401$です。$x = 0.90$では
  $ ee^(epsilon slash (k_"B" T)) = (1 - 0.90) / 0.90 = 1 / 9, quad epsilon / (k_"B" T) = -ln 9 approx -2.197, quad T = (2.0 "K") / (-2.197) approx -0.91 "K" $
  です。正の温度では、$x$はいつも$1 slash 2$より小さく、$x = 0.90$には負の温度が要ります。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　エネルギーは、$N epsilon = N_"A" k_"B" times 2.0 "K" = R times 2.0 "K"$を使って
  $ E = N epsilon x = 8.314 times 2.0 times 0.0759 "J" approx 1.26 "J" $
  です。熱容量は$C = N epsilon upright(d) x slash upright(d) T$です。$beta epsilon = epsilon slash (k_"B" T)$と書くと、$beta epsilon$の$T$での微分は$-beta epsilon slash T$なので
  $ C = N epsilon (ee^(beta epsilon)) / (ee^(beta epsilon) + 1)^2 (beta epsilon) / T = N k_"B" ((beta epsilon)^2 ee^(beta epsilon)) / (ee^(beta epsilon) + 1)^2 = N k_"B" (beta epsilon slash 2)^2 / (cosh^2 (beta epsilon slash 2)) $
  です。$beta epsilon = 2.5$では$1.25^2 slash cosh^2 1.25 approx 0.438$なので、$C approx 0.438 R approx 3.64$~J/Kです。
  ]
]

#pagebreak(weak:true)
#answer("out8", [8], kind: [到達テスト], aim: [負の温度の系が、どの正の温度の系よりも熱いことを、エントロピーの変化で説明できること。熱平衡になるまでのエネルギーとエントロピーの変化を、数値で求められること。], back: [第8節ステップ2・3・5、定義（負の温度）、#study-ref("read-9")[解説例「同じエントロピーで、温度の符号が逆」]、第5節ステップ3、第4節ステップ3])[
  #strong[(1)]　はじめ$x = 0.90$で、問題7 (2)から温度は$T_"系" = -0.91$~Kです。上の準位が半分より多いので、エネルギーが減るとエントロピーは増えます。エネルギー$dif E$（$> 0$）が2~準位系から熱浴へ移るとすると
  $ dif S_"系" = frac(-upright(d) E,T_"系") = (dif E) / (0.91 "K") > 0, quad dif S_"浴" = (dif E) / (300 "K") > 0 $
  です。どちらのエントロピーも増えるので、初めは2~準位系から熱浴へエネルギーが移ります。上の割合が半分を下回った後も、系の温度が300~Kより高い間は全体のエントロピーが増えます。

  #strong[(2)]　熱平衡では2~準位系の温度も300~Kになり
  $ x = 1 / (ee^(2.0 slash 300) + 1) approx 0.498 $
  です。熱浴に移ったエネルギーは
  $ N epsilon (0.90 - 0.498) = 8.314 times 2.0 times 0.402 "J" approx 6.68 "J" $
  です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　問題7 (1)の$S approx N k_"B" s(x)$で、1.0~molでは$N k_"B" = R$です。
  $ s(0.90) = -0.90 ln 0.90 - 0.10 ln 0.10 approx 0.0948 + 0.2303 = 0.3251 $
  で、$s(0.498) approx ln 2 approx 0.6931$なので
  $ Delta S_"系" = R (0.6931 - 0.3251) approx 3.06 "J/K", quad Delta S_"浴" = (6.68 "J") / (300 "K") approx 0.0223 "J/K" $
  です。全体は$3.06 + 0.02 = 3.08$~J/K増えています。増加のほとんどは、2~準位系が上下半分ずつに近づく分です。
  ]
]
