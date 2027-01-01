#import "/template/physics.typ": *

#ans-chapter([第6節　理想気体を数える])

#block(breakable:false)[
#answer("s6.1", [6.1], aim: [ガウス積分を2~通りに計算して高次元球の体積を求め、次元が大きいと体積が表面の近くに集まることを、数で確かめること。], back: [第10巻第7節のガウス積分とガンマ関数])[
  #strong[(1)]　1~つ目の計算では$I = (sqrt(pi))^4 = pi^2$です。2~つ目の計算では、$t = r^2$と置換して
  $ I = integral_0^infinity ee^(-r^2) 4 C_4 r^3 dif r = 2 C_4 integral_0^infinity t ee^(-t) dif t = 2 C_4 $
  なので、$C_4 = pi^2 slash 2$、$V_4 (R) = pi^2 R^4 slash 2$です（定理の式と同じ）。

  #strong[(2)]　殻に入る割合は$1 - 0.99^n$です。$n = 3$では$1 - 0.970 = 0.030$、$n = 300$では$1 - 0.049 = 0.951$です。$n = 3 times 10^4$では
  $ 0.99^(3 times 10^4) = ee^(3 times 10^4 times ln 0.99) approx ee^(-301.5) approx 10^(-131) $
  なので、割合は$1 - 10^(-131)$で、ほとんど1です。
]
]

#block(breakable:false)[
#answer("s6.2", [6.2], aim: [理想気体のエントロピーの式から、温度と体積を変えたときの変化を求め、状態量であることを確かめること。], back: [第4節ステップ2の真空への膨張])[
  #strong[(1)]　体積と粒子の数が同じなので、変わるのは$(3 slash 2) N k_"B" ln E$の項だけです。$E$は$T$に比例するので$E_2 slash E_1 = 2$で
  $ Delta S = 3 / 2 N k_"B" ln 2 = 3 / 2 R ln 2 = 1.5 times 8.314 times 0.693 "J/K" approx 8.64 "J/K" $
  です。

  #strong[(2)]　温度が同じなら$E$も同じなので、変わるのは$N k_"B" ln V$の項だけです。
  $ Delta S = N k_"B" ln 2 = R ln 2 approx 5.76 "J/K" $
  です。第4節の真空への膨張でも、エネルギーは変わらず体積が2~倍になったので、同じ値です。エントロピーは状態だけで決まるので、温度を保ってゆっくり広げても、真空へ広げても、変化は同じです。
]
]

#block(breakable:false)[
#answer("s6.3", [6.3], aim: [次元を変えた理想気体で、状態数とエントロピーを求め、温度とエネルギーの関係と、圧力にあたる量を導けること。], back: [第34巻第6節のスターリングの公式、第32巻第10節の基本関係式])[
  #strong[(1)]　座標の積分は原子ごとに$A$なので$A^N$です。運動量は$2 N$~次元の、半径$sqrt(2 m E)$の球の中なので、自由度$2 N$で
  $ Omega(E, A, N) = A^N / h^(2 N) times (pi^N (2 m E)^N) / Gamma(N + 1) = (A / h^2)^N (2 pi m E)^N / N! $
  です。

  #strong[(2)]　スターリングの公式$ln N! approx N ln N - N$を使うと
  $ S = k_"B" ln Omega approx N k_"B" [ln A + ln ((2 pi m E) / (N h^2)) + 1] $
  です。
  $ 1 / T = (partial S) / (partial E) = (N k_"B") / E, quad Pi = T (partial S) / (partial A) = (N k_"B" T) / A $
  なので、$E = N k_"B" T$（原子1~つあたり$k_"B" T$）、$Pi A = N k_"B" T$です。$Pi$はJ/m² = N/mで、面の上の長さあたりの力です。
]
]
