#import "/template/physics.typ": *

#ans-chapter([入口テストの解答])

#block(breakable:false)[
#answer("in1", [1], kind: [入口テスト], aim: [ポアソン分布の確率と分散を求めることと、ランダムウォークの拡散係数から広がる時間を見積もれること。], back: [第34巻第5節（ポアソン分布）、第34巻第8節（ランダムウォーク）。この巻では第8節のブラウン運動と、第9節の粒子の数の分布で使います。])[
  #strong[(1)]　$P(n) = lambda^n ee^(-lambda) slash n!$に$lambda = 2$を入れて
  $ P(0) = ee^(-2) approx 0.135, quad P(1) = 2 ee^(-2) approx 0.271, quad P(2) = (4 ee^(-2)) / 2 approx 0.271 $
  です。分散は期待値と同じ$2$です。

  #strong[(2)]　$D = (1.0 times 10^(-6) "m")^2 slash (2 times 1.0 times 10^(-3) "s") = 5.0 times 10^(-10) space "m"^2slash"s"$です。$chevron.l x^2 chevron.r = 2 D t$なので
  $ t = (chevron.l x^2 chevron.r) / (2 D) = (1.0 times 10^(-6)) / (2 times 5.0 times 10^(-10)) "s" = 1.0 times 10^3 "s" $
  です。
]
]

#block(breakable:false)[
#answer("in2", [2], kind: [入口テスト], aim: [ガウス積分を変数で微分して2乗の平均の積分を求めることと、球座標の体積要素で3~次元の積分を計算できること。], back: [第10巻第6・7節（積分記号下の微分、ガウス積分）、第5巻第7節（球座標）。この巻では第3・5節の分配関数と、第7節の速さの分布で使います。])[
  #strong[(1)]　左辺を$a$で微分すると$-integral x^2 ee^(-a x^2) dif x$、右辺は$sqrt(pi) times (-1 slash 2) a^(-3 slash 2)$なので
  $ integral_(-infinity)^infinity x^2 ee^(-a x^2) dif x = sqrt(pi) / (2 a^(3 slash 2)) $
  です。

  #strong[(2)]　$dif V = r^2 sin theta dif r dif theta dif phi$で、角度の積分は$4 pi$です。(1)で$a = 1$とした値の半分が$integral_0^infinity r^2 ee^(-r^2) dif r = sqrt(pi) slash 4$なので
  $ integral ee^(-r^2) dif V = 4 pi times sqrt(pi) / 4 = pi^(3 slash 2) $
  です。$x$、$y$、$z$の積分に分けた$(sqrt(pi))^3$と一致します。
]
]

#block(breakable:false)[
#answer("in3", [3], kind: [入口テスト], aim: [自由エネルギーの微分から$S$と$P$を読みとることと、マイヤーの関係式で理想気体の熱容量を求められること。], back: [第33巻第2節（ヘルムホルツの自由エネルギー）、第32巻第4節（熱容量、マイヤーの関係式）。この巻では第2節の$F = -k_"B" T ln Z$と、第6節の比熱で使います。])[
  #strong[(1)]　$dif U = T dif S - P dif V$なので
  $ dif F = upright(d) U - T dif S - S dif T = -S dif T - P dif V $
  です。したがって$S = -(partial F slash partial T)_V$、$P = -(partial F slash partial V)_T$です。

  #strong[(2)]　$c_P = c_V + R = (5 slash 2) R approx 20.8$~#box[J/(mol·K)]で、$gamma = (5 slash 2) slash (3 slash 2) = 5 slash 3$です。
]
]

#block(breakable:false)[
#answer("in4", [4], kind: [入口テスト], aim: [ボルツマンのエントロピーと統計力学的温度から、エネルギーと温度の関係を導けることと、2~準位系の状態数を二項係数で数えられること。], back: [第35巻第4・5節（ボルツマンのエントロピー、統計力学的温度）、第35巻第1・8節（状態数、2~準位系）。この巻では第1節でカノニカル分布を導くときと、第2節の2~準位系で使います。])[
  #strong[(1)]　$S = k_"B" ln W = k_"B" ln A + (3 N slash 2) k_"B" ln E$なので
  $ 1 / T = (partial S) / (partial E) = (3 N k_"B") / (2 E), quad E = 3 / 2 N k_"B" T $
  です。

  #strong[(2)]　上にいる$n$~個の選び方の数$binom(4, n)$が状態数で、$n = 0, 1, 2, 3, 4$の順に1、4、6、4、1です。和は$16 = 2^4$で、4~つの要素がそれぞれ2~通りをとる数です。
]
]

#block(breakable:false)[
#answer("in5", [5], kind: [入口テスト], aim: [級数の和の形と、抵抗のある運動の終端速度、剛体球の散乱断面積を思い出せること。], back: [第2巻第5節（テイラー級数、等比級数）、第3巻第3節（抵抗力）、第7巻第9節（散乱断面積）。この巻では第9節の大分配関数の和と、第8節の輸送とブラウン運動で使います。])[
  #strong[(1)]　$ee^x = sum_(N = 0)^infinity x^N slash N! = 1 + x + x^2 slash 2 + dots$、$sum_(N = 0)^infinity r^N = 1 slash (1 - r)$です。

  #strong[(2)]　力のつり合い$F - b v = 0$から、速さは$F slash b$に近づきます。

  #strong[(3)]　粒子の進む線が球の中心から$a$以内を通れば当たるので、断面積は半径$a$の円の面積$pi a^2$です。
]
]
