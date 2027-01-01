#import "/template/physics.typ": *

#ans-chapter([入口テストの解答])

#block(breakable:false)[
#answer("in1", [1], kind: [入口テスト], aim: [双曲線関数のテイラー級数と微分、対数の展開を使えること。], back: [第2巻第4節（テイラー展開）、第2巻第7節（双曲線関数）。この巻では第2・5・#box[7節]の展開で使います。])[
  #strong[(1)]　$sinh x = x + x^3 slash 6 + dots$、$cosh x = 1 + x^2 slash 2 + dots$なので
  $ tanh x = (x + x^3 slash 6) / (1 + x^2 slash 2) approx (x + x^3 / 6)(1 - x^2 / 2) approx x - x^3 / 3 $
  です。

  #strong[(2)]　$cosh x = (ee^x + ee^(-x)) slash 2$、$sinh x = (ee^x - ee^(-x)) slash 2$から、$cosh^2 x - sinh^2 x = (2 + 2) slash 4 = 1$です。商の微分で、$(tanh x)' = (cosh^2 x - sinh^2 x) slash cosh^2 x = 1 slash cosh^2 x$です。

  #strong[(3)]　$ln (1 + x) = x - x^2 slash 2 + x^3 slash 3 - dots$です。
]
]

#block(breakable:false)[
#answer("in2", [2], kind: [入口テスト], aim: [2~行2~列の行列の固有値を求め、べき乗のトレースを固有値で表せること。], back: [第9巻第1節（固有値と固有ベクトル）、第9巻第2節（対角化、トレース）。この巻では第4節の転送行列で使います。])[
  #strong[(1)]　$det (A - lambda I) = (p - lambda)^2 - q^2 = 0$から、$lambda = p + q$（固有ベクトル$(1, 1)$）と$lambda = p - q$（$(1, -1)$）です。

  #strong[(2)]　$A = P D P^(-1)$と対角化すると$A^N = P D^N P^(-1)$で、トレースは$P$によらないので、$op("tr") A^N = (p + q)^N + (p - q)^N$です。2項の比$((p-q) slash (p+q))^N$は$N$が増すと0に近づきます。したがって$(p+q)^N$がトレースの大部分を占めます。
]
]

#block(breakable:false)[
#answer("in3", [3], kind: [入口テスト], aim: [ファン・デル・ワールスの状態方程式の定数の意味、平衡の条件、潜熱とエントロピーの関係を思い出せること。], back: [第33巻第8節（ファン・デル・ワールスの状態方程式）、第33巻第5節（平衡条件）、第33巻第7節（潜熱）。この巻では第1・7・#box[8節]で使います。])[
  #strong[(1)]　$(P + a n^2 slash V^2)(V - n b) = n R T$です。$a$は分子どうしの引力で圧力が下がる分、$b$は分子の大きさのために動ける体積が減る分（1~molあたり）を表します。

  #strong[(2)]　ヘルムホルツの自由エネルギー$F = U - T S$が最小の状態です。

  #strong[(3)]　$L = T Delta s = 373 times 109$~J/#sym.wj;mol $approx 4.07 times 10^4$~J/#sym.wj;molです。
]
]

#block(breakable:false)[
#answer("in4", [4], kind: [入口テスト], aim: [2~準位系の分配関数、$s(x)$の最大、ゆらぎと応答の関係を思い出せること。], back: [第35巻第8節（2~準位系）、第35巻第1節（状態数と$s(x)$）、第36巻第2節（分配関数）、第36巻第4節（ゆらぎと応答の関係）。この巻では第2・6・#box[10節]で使います。])[
  #strong[(1)]　$z = 1 + ee^(-beta epsilon)$、$chevron.l E chevron.r = epsilon ee^(-beta epsilon) slash (1 + ee^(-beta epsilon)) = epsilon slash (ee^(beta epsilon) + 1)$、$F = -k_"B" T ln (1 + ee^(-epsilon slash (k_"B" T)))$です。

  #strong[(2)]　$s'(x) = -ln x + ln (1 - x) = 0$から$x = 1 slash 2$で、最大値は$s(1 slash 2) = ln 2$です。

  #strong[(3)]　$chevron.l E^2 chevron.r - chevron.l E chevron.r^2 = k_"B" T^2 C_V$です。
]
]

#block(breakable:false)[
#answer("in5", [5], kind: [入口テスト], aim: [磁気モーメントのエネルギー、磁化率の分類、球座標と球対称なラプラシアンを使えること。], back: [第19巻第10節（磁気モーメント）、第22巻第6・#box[7節]（磁化、磁化率、磁性体の分類）、第5巻第7節（球座標）、第16巻第6節（球対称な関数のラプラシアン）。この巻では第1〜3・10節で使います。])[
  #strong[(1)]　$U = -bold(m) dot bold(B)$です。同じ向きで$-m B$、逆向きで$+m B$なので、差は$2 m B$です。

  #strong[(2)]　$bold(M) = chi_"m" bold(H)$で定義します。常磁性は$chi_"m"$が正で小さく、反磁性は負で小さく、強磁性は非常に大きく、$H$に比例しません。

  #strong[(3)]　$dif V = r^2 sin theta dif r dif theta dif phi$で、$integral_0^R r^2 dif r integral_0^pi sin theta dif theta integral_0^(2 pi) dif phi = (R^3 slash 3) times 2 times 2 pi = 4 pi R^3 slash 3$です。

  #strong[(4)]　$nabla^2 f = r^(-2) (r^2 f')'$で、$f = 1 slash r$では$r^2 f' = -1$が一定なので、$r > 0$で0です。
]
]
