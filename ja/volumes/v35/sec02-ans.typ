#import "/template/physics.typ": *

#ans-chapter([第2節　等重率の原理])

#block(breakable:false)[
#answer("s2.1", [2.1], aim: [等重率の原理を説明し、巨視状態の確率を状態数の比として求められること。], back: [第1節ステップ2の二項係数])[
  微視状態は全部で$2^(10) = 1024$~個で、等重率の原理から、どれも確率$1 slash 1024$です。

  #strong[(1)]　全部が左にいる微視状態は1~つなので、$1 slash 1024 approx 9.8 times 10^(-4)$です。

  #strong[(2)]　左に5~個いる状態数は$binom(10, 5) = 252$なので、確率は$252 slash 1024 approx 0.246$です。4~個と6~個はどちらも$binom(10, 4) = binom(10, 6) = 210$なので、4~個以上6~個以下である確率は
  $ (210 + 252 + 210) / 1024 = 672 / 1024 approx 0.656 $
  です。

  #strong[(3)]　等重率は平衡にある孤立系の確率についての仮定です。そこから導いた理想気体の状態方程式などを実験と比べて妥当性を調べます。
]
]

#block(breakable:false)[
#answer("s2.2", [2.2], aim: [玉と仕切りの数え方で微視状態を数え、1~つの粒子に注目した確率を等重率の原理から求められること。], back: [第34巻第3節の期待値])[
  #strong[(1)]　2~個の玉と3本の仕切りを並べるので、$binom(2 + 4 - 1, 4 - 1) = binom(5, 3) = 10$~個です。

  #strong[(2)]　粒子1が$k$~粒を持つ微視状態の数は、残りの3~個で$2 - k$~粒を分ける数$binom(2 - k + 2, 2)$です。$k = 0, 1, 2$で$binom(4, 2) = 6$、$binom(3, 2) = 3$、$binom(2, 2) = 1$なので、$P_1 (0) = 6 slash 10$、$P_1 (1) = 3 slash 10$、$P_1 (2) = 1 slash 10$です。期待値は$0 times 0.6 + 1 times 0.3 + 2 times 0.1 = 0.5$で、$q slash N = 2 slash 4 = 0.5$と等しくなります。どの粒子も同じ立場なので、期待値は平均の取り分に等しいはずです。
]
]

#block(breakable:false)[
#answer("s2.3", [2.3], aim: [等重率の原理から求めた確率と、1~周期のうちにいる時間の割合が一致することを確かめられること。], back: [第2巻第3節の逆三角関数、第34巻第2節の確率密度])[
  #strong[(1)]　確率密度$1 slash (pi sqrt(A^2 - x^2))$を積分して
  $ integral_(-A slash 2)^(A slash 2) (dif x) / (pi sqrt(A^2 - x^2)) = 1 / pi [arcsin x / A]_(-A slash 2)^(A slash 2) = 2 / pi times pi / 6 = 1 / 3 $
  です。

  #strong[(2)]　$abs(x) < A slash 2$は$abs(sin omega t) < 1 slash 2$のときです。$omega t$が0から$2 pi$までの1~周期で、これが成り立つのは、$0$から$pi slash 6$、$5 pi slash 6$から$7 pi slash 6$、$11 pi slash 6$から$2 pi$の区間で、長さの合計は$pi slash 6 + pi slash 3 + pi slash 6 = 2 pi slash 3$です。割合は$(2 pi slash 3) slash (2 pi) = 1 slash 3$で、(1)と一致します。
]
]
