#import "/template/physics.typ": *

#ans-chapter([第4節　ボルツマンのエントロピー])

#block(breakable:false)[
#answer("s4.1", [4.1], aim: [状態数の積がエントロピーの和になることを数値で確かめ、エントロピーの大きさと状態数の大きさの関係をつかむこと。])[
  #strong[(1)]　$S_"A" = k_"B" ln 10^(20) = 20 ln 10 thin k_"B" approx 46.1 k_"B"$、$S_"B" = 30 ln 10 thin k_"B" approx 69.1 k_"B"$です。全体の状態数は$10^(50)$なので、全体のエントロピーは$50 ln 10 thin k_"B" approx 115.1 k_"B"$で、和と等しくなります。

  #strong[(2)]　$ln W = S slash k_"B" = 1 slash (1.381 times 10^(-23)) approx 7.24 times 10^(22)$なので
  $ W = ee^(7.24 times 10^(22)) = 10^(7.24 times 10^(22) slash ln 10) approx 10^(3.1 times 10^(22)) quad (ln 10 approx 2.303) $
  です。エントロピーが1~J/Kでも、状態数を十進法で表すには約$3.1 times 10^(22)$~桁が必要です。
]
]

#block(breakable:false)[
#answer("s4.2", [4.2], aim: [状態数の比からエントロピーの変化を求め、もとに戻る確率が状態数の比の逆数であることを使えること。])[
  #strong[(1)]　体積が3~倍になるので、$N = 6.02 times 10^(23)$として
  $ W_2 / W_1 = 3^N = 10^(N log_10 3) = 10^(6.02 times 10^(23) times 0.477) approx 10^(2.87 times 10^(23)) $
  で、エントロピーの変化は$Delta S = N k_"B" ln 3 = (1 "mol") R ln 3 approx 9.13$~J/Kです。

  #strong[(2)]　平衡では各分子が独立に確率$1 slash 3$でもとの部分にいます。全部がそこにいる確率は$(1 slash 3)^N=W_1 slash W_2 approx 10^(-2.87 times 10^(23))$です。
]
]

#block(breakable:false)[
#answer("s4.3", [4.3], aim: [分子が少ないと、もとに戻る確率が無視できないことと、状態数が最大の巨視状態だけで数えたエントロピーとの差が$ln (N + 1)$以下であることを確かめること。], back: [第1節ステップ2の状態数、第2節ステップ3の確率])[
  #strong[(1)]　$2^(-20) = 1 slash 1048576 approx 9.5 times 10^(-7)$です。100万回に1~回ほどで、分子が20~個なら、ありえないほど小さくはありません。

  #strong[(2)]　$k_"B"$を単位として
  $ ln 2^(20) = 20 ln 2 approx 13.86, quad ln binom(20, 10) = ln 184756 approx 12.13 $
  です。差は約1.74で、$ln 21 approx 3.04$以下です。$N = 20$では差が全体の1割を超えますが、$N$が大きくなっても差は$ln N$の程度なので、$N ln 2$にくらべて無視できます。
]
]
