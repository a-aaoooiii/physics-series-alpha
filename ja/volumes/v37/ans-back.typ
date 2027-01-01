#import "/template/physics.typ": *

#ans-chapter([到達テストの解答])

#answer("out1", [1], kind: [到達テスト], aim: [相互作用のある気体の分配関数を配置積分で書き、第2ビリアル係数を分子間のポテンシャルで表して、ファン・デル・ワールスの定数と分子の大きさ・ボイル温度を見積もれること。], back: [第1節（ステップ1〜6、定義、#study-ref("read-1")[解説例「窒素の分子の大きさとボイル温度」]、確認問題1.1〜1.3）])[
  #strong[(1)]　運動量の積分は分子ごとに分かれ、ガウス積分になります。
  $ Z = 1 / N! ((2 pi m k_"B" T)^(3 slash 2) / h^3)^N Q_N, quad Q_N = integral ee^(-beta sum_(i < j) u(r_(i j))) dif^3 bold(r)_1 dots dif^3 bold(r)_N $
  です。$u = 0$では$Q_N = V^N$で、理想気体の$Z = z^N slash N!$に戻ります。

  #strong[(2)]　$B_2 = -(1 slash 2) integral f dif^3 bold(r)$、$f = ee^(-beta u) - 1$です。$r < d$では$f = -1$で、半径$d$の球の体積の半分$(2 pi slash 3) d^3$を与えます。$r > d$では$f approx -beta u$なので
  $ B_2 = (2 pi) / 3 d^3 + beta / 2 integral_d^infinity u(r) 4 pi r^2 dif r = b' - a' / (k_"B" T) $
  で、$b' = (2 pi slash 3) d^3$、$a' = -2 pi integral_d^infinity u(r) r^2 dif r$（引力$u < 0$で正）です。

  #strong[(3)]　2~つの式の差から
  $ a = (B(500) - B(200)) / (1 slash (R times 200) - 1 slash (R times 500)) = (5.5 times 10^(-5)) / (3.61 times 10^(-4)) approx 0.152 space "Pa·m"^6 slash "mol"^2 $
  です。500~Kでの値を使うと、
  $ b = B(500) + a / (R times 500) approx 4.37 times 10^(-5) space "m"^3slash"mol" $
  $b = N_"A" (2 pi slash 3) d^3$から$d approx 0.33$~nm、ボイル温度は$B = 0$から$T_"B" = a slash (R b) approx 420$~Kです（実際の値は約410~K）。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$B(300) = b - a slash (R times 300) approx -1.74 times 10^(-5) space "m"^3slash"mol"$です。$n slash V approx P slash (R T)$なので
  $ (P V) / (n R T) - 1 approx (B n) / V approx (B P) / (R T) = (-1.74 times 10^(-5) times 1.0 times 10^6) / (8.314 times 300) approx -0.007 $
  で、理想気体より約0.7%小さくなります。
  ]
]

#pagebreak(weak:true)
#answer("out2", [2], kind: [到達テスト], aim: [2つの向きをとる磁気モーメントの平均と磁化を求め、キュリーの法則と、それが成り立たなくなる条件を数で確かめられること。], back: [第2節（ステップ1〜3、法則、#study-ref("read-2")[解説例「硫酸銅の結晶の常磁性」]、確認問題2.1〜2.3）])[
  #strong[(1)]　2~つの向きのエネルギーは$minus.plus mu B$です。$x = mu B slash (k_"B" T)$とおくと
  $ z = ee^x + ee^(-x) = 2 cosh x, quad chevron.l sigma chevron.r = (ee^x - ee^(-x)) / z = tanh x $
  です。

  #strong[(2)]　$M = n mu tanh x$です。$x << 1$では$tanh x approx x$なので
  $ M approx (n mu^2 B) / (k_"B" T), quad chi_"m" = (mu_0 M) / B = (mu_0 n mu^2) / (k_"B" T) $
  で、$1 slash T$に比例します。300~Kでは
  $ chi_"m" = (4 pi times 10^(-7) times 2.0 times 10^28 times (9.27 times 10^(-24))^2) / (1.381 times 10^(-23) times 300) approx 5.2 times 10^(-4) $
  です。

  #strong[(3)]　$x = 9.27 times 10^(-24) slash (1.381 times 10^(-23) times 4.2) approx 0.15982$、$tanh x approx 0.15848$で、比例の式は約0.85%大きくなります。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$tanh x = 0.90$から$x approx 1.47$なので
  $ B = (1.47 times 1.381 times 10^(-23) times 2.0) / (9.27 times 10^(-24)) "T" approx 4.4 "T" $
  です。
  ]
]

#pagebreak(weak:true)
#answer("out3", [3], kind: [到達テスト], aim: [イジング模型のエネルギーを数え、磁気モーメントのつくる磁場では強磁性を説明できないことと、境の自由エネルギーから1~次元と2~次元のちがいを見積もれること。], back: [第3節（ステップ1〜5、定義、#study-ref("read-3")[解説例「磁気モーメントどうしの磁場による力では足りない」]、確認問題3.1〜3.4）])[
  #strong[(1)]　3×3の格子点には隣り合う組が12あり、中央の4~つの組だけが逆向きです。磁場の項は$-h (8 - 1)$なので
  $ E = -J (12 - 4) + 4 J - 7 h = -4 J - 7 h $
  です。

  #strong[(2)]　$mu_0 mu^2 slash (4 pi r^3) = 10^(-7) times (1.7 times 9.27 times 10^(-24))^2 slash (0.25 times 10^(-9))^3 approx 1.6 times 10^(-24)$~Jで、$k_"B"$で割ると約0.1~Kです。1388~Kよりずっと小さいので、強磁性の原因にはなりません。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$Delta F = 2 J - k_"B" T ln N$が負になるのは
  $ T > (2 J) / (k_"B" ln N) = 200 / (ln (1.0 times 10^4)) "K" approx 22 "K" $
  のときです。$N -> infinity$では、どんな$T > 0$でも負になります。正方格子では、長さ$L$の境のエネルギーが$2 J L$、形の数がおよそ$3^L$なので
  $ Delta F approx L (2 J - k_"B" T ln 3) $
  です。$T < 2 J slash (k_"B" ln 3) approx 180$~Kでは境ができにくく、向きがそろったまま保たれます。
  ]
]

#pagebreak(weak:true)
#answer("out4", [4], kind: [到達テスト], aim: [転送行列で鎖の分配関数・自由エネルギー・相関を求め、逆向きにそろう鎖の相関の符号と長さを説明できること。], back: [第4節（ステップ1〜5、定義、#study-ref("read-4")[解説例「低温の鎖の相関の長さ」]、確認問題4.1〜4.3）])[
  #strong[(1)]　転送行列を
  $ cal(T) = mat(ee^(beta J), ee^(-beta J); ee^(-beta J), ee^(beta J)) $
  として、$Z = op("tr") cal(T)^N$です。

  #strong[(2)]　固有値は$ee^(beta J) plus.minus ee^(-beta J)$、つまり$2 cosh beta J$と$2 sinh beta J$です。$J < 0$では2~つめが負ですが、大きさは1~つめより小さいので、$N$が大きいとき
  $ f = -k_"B" T ln (2 cosh beta abs(J)) $
  です。$cosh$は偶関数なので、$J > 0$の鎖と同じです。第4節の磁化の式
  $ m = (sinh beta h) / sqrt(sinh^2 beta h + ee^(-4 beta J)) $
  は$J < 0$でも成り立ち、$h = 0$で0です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$chevron.l sigma_i sigma_(i + r) chevron.r = (tanh beta J)^r = (-tanh beta abs(J))^r$で、$r$が偶数なら正（同じ向き）、奇数なら負（逆向き）になり、交互にそろいます。大きさは$ee^(-r slash xi)$、$xi = -1 slash ln tanh beta abs(J)$で、$k_"B" T = 2 abs(J)$では$xi approx 1.3$、$abs(J) slash 2$では$xi approx 27$です。
  ]
]

#pagebreak(weak:true)
#answer("out5", [5], kind: [到達テスト], aim: [平均場近似の自己無撞着方程式を立てて解き、$T_"c"$の近くの磁化と磁化率を求め、平均場近似が$T_"c"$を高く見積もる理由を説明できること。], back: [第5節（ステップ1〜6、定義、#study-ref("read-5")[解説例「鉄の相互作用の強さを見積もる」]、確認問題5.1〜5.3）、第9節（ステップ4）])[
  #strong[(1)]　隣の6~つの向きを平均$m$で置きかえて、実効的な磁場は$h + z J m = h + 6 J m$です。$m = tanh (beta (6 J m + h))$です。

  #strong[(2)]　$h = 0$で、$y = m$と$y = tanh (6 J m slash (k_"B" T))$の交点を考えます。$tanh$は1に近づくので、原点での傾き$6 J slash (k_"B" T)$が1より大きいと、原点のほかにも交わります。

  #strong[(3)]　$k_"B" T_"c" = 6 J$から
  $ J = (1.381 times 10^(-23) times 300) / 6 "J" approx 6.9 times 10^(-22) "J" $
  です。285~K（$T slash T_"c" = 0.95$）では、$m_0 approx sqrt(3 times 0.05) approx 0.39$（$m = tanh (m slash 0.95)$を解くと0.38）です。330~Kでは$chi = 1 slash (k_"B" (T - T_"c")) = 1 slash (1.381 times 10^(-23) times 30) approx 2.4 times 10^21 space "J"^(-1)$です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$T_"c" = 4.51 J slash k_"B" = 4.51 times 50$~K $approx 226$~Kです。平均場近似は、隣の向きのゆらぎを無視して、まわりがいつも平均どおりにそろっているとみなすので、そろった状態をこわす効果を小さく見積もり、$T_"c"$を高く予言します。
  ]
]

#pagebreak(weak:true)
#answer("out6", [6], kind: [到達テスト], aim: [有限の系の平均が0になる理由と自発磁化の定義を結びつけ、向きが入れかわる時間を見積もり、いろいろな系の秩序変数を挙げられること。], back: [第6節（ステップ1〜5、定義、#study-ref("read-6")[解説例「小さな結晶の向きは、いつまでそろっているか」]、確認問題6.1〜6.3）])[
  #strong[(1)]　$h = 0$では、すべての向きを反転してもエネルギーは変わらないので、配置とその反転は同じ確率です。$sigma_i$は反転で符号を変えるので、平均は0です。$N -> infinity$を先にとると、反転するには巨大な自由エネルギーの山を越える必要があり、わずかな$h > 0$で選ばれた$+m_0$の側にとどまります。そのあと$h -> +0$としても$+m_0$が残ります。順を逆にすると、有限の系の平均の0が残ります。

  #strong[(2)]　反転させるには、断面を横切る境を1回作る必要があり、逆向きの組が$L^2$~個できるので、山の高さは$2 J L^2$ほどです。入れかわる時間は$10^(-12)$~s $times ee^(2 J L^2 slash (k_"B" T))$ほどなので、$10^(-12) times ee^(2 L^2 slash 2.25) >= 3.2 times 10^8$から、$2 L^2 slash 2.25 >= ln (3.2 times 10^20) approx 47.2$、$L^2 >= 53$で、$L >= 7.3$、つまり1辺に8~個（全部で約500~個）以上です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　反強磁性では、市松模様の白と黒の格子点で符号を変えて平均した磁化です。白と黒の役を入れかえる対称性があり、対称な状態では白と黒が同じなので0です。液体と気体では、密度の差$rho_"液" - rho_"気"$が秩序変数で、臨界点より上では2~つの相の区別がなくなるので0です。
  ]
]

#pagebreak(weak:true)
#answer("out7", [7], kind: [到達テスト], aim: [対称性からランダウ理論の形を決め、2~次転移の秩序変数・熱容量・磁化率と、1~次転移の温度・とび・潜熱・過冷却と過熱を求められること。], back: [第7節（ステップ1〜5、定義、#study-ref("read-7")[解説例「平均場近似の熱容量のとび」]、確認問題7.1〜7.3）、第8節（ステップ1〜6、定義、#study-ref("read-8")[解説例「1~次転移の温度と潜熱」]、確認問題8.1〜8.3）])[
  #strong[(1)]　$m$と$-m$の状態は同じエネルギーなので、$f(m) = f(-m)$です。奇数のべきは$m -> -m$で符号を変えるので、入りません。

  #strong[(2)]　$m_0^2 = a_0 (T_"c" - T) slash (2 b) = 2.0 times 10^(-23) times 10 slash (8.0 times 10^(-21)) = 0.025$で$m_0 approx 0.16$です。熱容量のとびは
  $ Delta c = (T_"c" a_0^2) / (2 b) = (400 times (2.0 times 10^(-23))^2) / (8.0 times 10^(-21)) "J/K" = 2.0 times 10^(-23) "J/K" $
  で、1~molあたり約12~#box[J/(mol·K)]です。$1 slash chi$は上で$2 a_0 (T - T_"c")$、下で$4 a_0 (T_"c" - T)$なので、傾きは低温側で$-4a_0$、高温側で$2a_0$です。大きさの比は低温側と高温側で$2:1$です。

  #strong[(3)]　転移の温度は
  $ T_"t" = T_0 + b^2 / (4 a_0 g) = 380 "K" + (4.0 times 10^(-42)) / (3.2 times 10^(-43)) "K" = 392.5 "K" $
  です。とびは$m_1 = sqrt(abs(b) slash (2 g)) = sqrt(0.25) = 0.50$です。$Delta s = a_0 m_1^2 = 5.0 times 10^(-24)$~J/Kなので、潜熱は
  $ N_"A" T_"t" Delta s approx 6.022 times 10^23 times 392.5 times 5.0 times 10^(-24) "J/mol" approx 1.2 times 10^3 "J/mol" $
  です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　Aは$m$が0から続けて立ち上がり、エントロピーも続いていて熱容量がとぶので、2~次転移です。Bは$m$とエントロピーがとび、潜熱があるので、1~次転移です。Bの$m = 0$の谷は$T > T_0 = 380$~Kで、横の谷は$T < T_1 = T_0 + b^2 slash (3 a_0 g) approx 397$~Kで残ります。そのため、冷やすと380~Kまで、温めると397~Kまで、もとの状態にとどまれます（過冷却と過熱）。転移が起こりうるのは、冷やすときは380〜392.5~K、温めるときは392.5〜397~Kのあいだで、行きと帰りで転移の温度がちがうヒステリシスが起こりえます。
  ]
]

#pagebreak(weak:true)
#answer("out8", [8], kind: [到達テスト], aim: [測定の値から臨界指数を求めて模型の値とくらべ、指数の関係を使えること。相関関数の和から磁化率と相関長の関係を導き、普遍性と上部臨界次元を説明できること。], back: [第9節（ステップ1〜6、定義、確認問題9.1〜9.3）、第10節（ステップ1〜6、定義、#study-ref("read-10")[解説例「相関長ののび方」]、確認問題10.1〜10.3）])[
  #strong[(1)]　$beta = ln (0.357 slash 0.168) slash ln 10 approx 0.754 slash 2.303 approx 0.327$です。平均場近似の$1 slash 2$、2~次元の$1 slash 8$とはちがい、3~次元イジング模型の0.326に近い値です。

  #strong[(2)]　$alpha = 2 - 2 beta - gamma approx 2 - 0.65 - 1.24 = 0.11$、$delta = 1 + gamma slash beta approx 1 + 1.24 slash 0.327 approx 4.8$です。どちらも3~次元イジング模型の値に近くなります。

  #strong[(3)]　$chevron.l sigma_j chevron.r = sum sigma_j ee^(-beta E) slash Z$、$E = E_0 - sum h_i sigma_i$を$h_i$で微分すると、分子から$beta chevron.l sigma_i sigma_j chevron.r$、$Z$から$-beta chevron.l sigma_i chevron.r chevron.l sigma_j chevron.r$が出て、$beta G_(i j)$になります。$chi = beta sum G$で、和を積分に置きかえると
  $ chi prop integral_0^infinity 4 pi r^2 A (ee^(-r slash xi)) / r dif r = 4 pi A xi^2 $
  です。$xi prop abs(t)^(-1 slash 2)$なら$chi prop abs(t)^(-1)$で、$gamma = 1$です。液体と気体では、密度のゆらぎの和が縮みやすさ（圧縮率）に比例します。

  臨界点では相関長がのびて圧縮率が発散し、密度のゆらぎが大きなかたまりで広がるので、光が強く散らばって、液体がにごって見えます（臨界タンパク光）。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　二酸化炭素の臨界点、2~種類の液体が混ざり始める点、1方向にそろう磁石は、どれも3~次元で、秩序変数が1成分（$plus.minus$の2~つの向きにあたる）なので、同じ3~次元イジング模型のクラスです。鉄の強磁性は、向きが空間のどの向きもとれる3成分の秩序変数なので、別のクラス（ハイゼンベルク）です。平均場近似の指数が正しくなるのは、空間の次元が4より大きいときです。
  ]
]
