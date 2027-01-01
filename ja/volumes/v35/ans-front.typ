#import "/template/physics.typ": *

#ans-chapter([入口テストの解答])

#block(breakable:false)[
#answer("in1", [1], kind: [入口テスト], aim: [二項係数で並び方の数を数えて確率を求めることと、スターリングの公式で大きな数の階乗の対数を見積もれること。], back: [第34巻第4・6節（二項分布、スターリングの公式）。この巻では第1節で状態数を数えるときと、第6〜8節で状態数の対数を求めるときに使います。])[
  #strong[(1)]　6~回のうち表が出る3~回の選び方は$binom(6, 3) = 20$~通りで、表と裏の並び方は全部で$2^6 = 64$~通りです。どの並び方も同じ確率なので
  $ P = 20 / 64 = 5 / 16 approx 0.31 $
  です。

  #strong[(2)]　$ln 100 approx 4.6052$なので
  $ 100 ln 100 - 100 approx 460.52 - 100 = 360.52 $
  です。$(1 slash 2) ln (200 pi) = (1 slash 2) ln 628.3 approx 3.22$を足すと363.74で、$ln 100!$と4~桁まで一致します。$n ln n - n$だけでは3.2ずれますが、ずれの割合は1%に満たず、$n$が大きくなるほど小さくなります。
]
]

#block(breakable:false)[
#answer("in2", [2], kind: [入口テスト], aim: [対数関数のテイラー展開を2次まで計算できることと、双曲線関数の定義と基本の関係を使えること。], back: [第2巻第4節（テイラー展開）、第2巻第7節（双曲線関数）。この巻では第1節で状態数の山の形を調べるときと、第8節で2~準位系の熱容量を書くときに使います。])[
  #strong[(1)]　$ln (1 slash 2 + y) = -ln 2 + ln (1 + 2 y)$と書き、$ln (1 + u) approx u - u^2 slash 2$を使うと
  $ ln (1 / 2 + y) approx -ln 2 + 2 y - 2 y^2, quad ln (1 / 2 - y) approx -ln 2 - 2 y - 2 y^2 $
  です。足すと1次の項が消えて
  $ f(y) approx -2 ln 2 - 4 y^2 $
  です。$f(y) = ln (1 slash 4 - y^2) = -ln 4 + ln (1 - 4 y^2)$と書いても、同じ結果になります。

  #strong[(2)]　$cosh x = (ee^x + ee^(-x)) slash 2$、$sinh x = (ee^x - ee^(-x)) slash 2$、$tanh x = sinh x slash cosh x$です。
  $ cosh^2 x - sinh^2 x = ((ee^x + ee^(-x))^2 - (ee^x - ee^(-x))^2) / 4 = 4 / 4 = 1 $
  なので、両辺を$cosh^2 x$で割ると$1 - tanh^2 x = 1 slash cosh^2 x$です。
]
]

#block(breakable:false)[
#answer("in3", [3], kind: [入口テスト], aim: [ガウス積分を変数の取りかえで使えることと、ガンマ関数の値を漸化式で求められること。], back: [第10巻第7節（ガウス積分、ガンマ関数）。この巻では第6節で、高次元の球の体積を求めるのに使います。])[
  #strong[(1)]　$x = sqrt(2) u$とおくと、$dif x = sqrt(2) dif u$、$x^2 slash 2 = u^2$なので
  $ integral_(-infinity)^infinity ee^(-x^2 slash 2) dif x = sqrt(2) integral_(-infinity)^infinity ee^(-u^2) dif u = sqrt(2 pi) approx 2.51 $
  です。

  #strong[(2)]　$Gamma(s + 1) = s Gamma(s)$を2~回使うと
  $ Gamma(5 / 2) = 3 / 2 Gamma(3 / 2) = 3 / 2 times 1 / 2 Gamma(1 / 2) = 3 / 4 sqrt(pi) approx 1.33 $
  です。$Gamma(1) = integral_0^infinity ee^(-t) dif t = 1$から始めると、$Gamma(4) = 3 times 2 times 1 times Gamma(1) = 3! = 6$です。
]
]

#block(breakable:false)[
#answer("in4", [4], kind: [入口テスト], aim: [1~自由度の運動を相空間の曲線として描き、囲む面積を計算できることと、リウヴィルの定理を述べられること。], back: [第14巻第3節（相空間）、第14巻第6節（リウヴィルの定理）、第14巻第8節（作用変数）。この巻では第2節で単振動の位置の分布を求めるときと、第3節で相空間の体積から状態数を数えるときに使います。])[
  #strong[(1)]　$H = E$を書きかえると
  $ q^2 / (2 E slash (m omega^2)) + p^2 / (2 m E) = 1 $
  で、$q$の向きの半径が$sqrt(2 E slash (m omega^2))$、$p$の向きの半径が$sqrt(2 m E)$の楕円です。面積は
  $ pi sqrt((2 E) / (m omega^2)) sqrt(2 m E) = (2 pi E) / omega $
  です。この面積は、作用変数$J = integral.cont p dif q$です。

  #strong[(2)]　面積は変わりません。正準方程式にしたがって動く相空間の点の集まりは、形は変わっても、面積（多くの自由度では体積）を保ちます。これがリウヴィルの定理です。
]
]

#block(breakable:false)[
#answer("in5", [5], kind: [入口テスト], aim: [理想気体の等温変化のエントロピー変化を計算できることと、熱力学の基本関係式からエントロピーの偏微分を読み取れること。], back: [第32巻第8節（エントロピー）、第32巻第10節（熱力学の基本関係式）。この巻では第4節で真空への膨張のエントロピーを熱力学とくらべるときと、第5・6節で温度と圧力をエントロピーの微分で表すときに使います。])[
  #strong[(1)]　温度が一定の理想気体では内部エネルギーが変わらないので、気体が受け取る熱は、気体がする仕事$n R T ln (V_2 slash V_1)$に等しくなります。温度$T$で割ると
  $ Delta S = n R ln V_2 / V_1 = 1.0 times 8.314 times ln 2 approx 5.76 "J/K" $
  です。

  #strong[(2)]　$dif S = (1 slash T) dif U + (P slash T) dif V$の、$dif U$と$dif V$の係数を読むと
  $ ((partial S) / (partial U))_V = 1 / T, quad ((partial S) / (partial V))_U = P / T $
  です。
]
]
