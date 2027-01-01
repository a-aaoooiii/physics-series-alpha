#import "/template/physics.typ": *

#ans-chapter([第4節　二項分布])

#block(breakable:false)[
#answer("s4.1", [4.1], aim: [並びの確率と数から、ちょうど$n$~回と何回以上の確率を求められること。])[
  並び1つの確率は$(1 slash 2)^10 = 1 slash 1024$なので、並びの数を掛けて$P(n) = binom(10, n) slash 1024$です。

  #strong[(1)]　$binom(10, 5) = 252$なので、$P(5) = 252 slash 1024 approx 0.246$です。

  #strong[(2)]　$binom(10, 8) = 45$、$binom(10, 9) = 10$、$binom(10, 10) = 1$で、確率は$(45 + 10 + 1) slash 1024 approx 0.055$です。
]
]

#block(breakable:false)[
#answer("s4.2", [4.2], aim: [回数を和とみて期待値・標準偏差を求め、個々の確率を数で求められること。])[
  $N = 20$、$p = 0.1$、$q = 0.9$の二項分布です。

  #strong[(1)]　1~個ずつは期待値0.1、分散$0.1 times 0.9 = 0.09$です。和の期待値は2.0で、20~個は互いに独立なので分散は1.8、標準偏差は$sqrt(1.8) approx 1.3$です。

  #strong[(2)]　1~個も崩壊しない確率は$0.9^20$です。$0.9^2 = 0.81$を2乗していくと、$0.9^4 approx 0.656$、$0.9^8 approx 0.430$、$0.9^16 approx 0.185$になり、これに0.81を2~回掛けると、$0.9^18 approx 0.150$、$0.9^20 approx 0.12$です。ちょうど2~個の確率は
  $ P(2) = binom(20, 2) 0.1^2 times 0.9^18 = 190 times 0.01 times 0.150 approx 0.29 $
  です。
]
]

#block(breakable:false)[
#answer("s4.3", [4.3], aim: [二項定理を微分して、二項分布の期待値と分散を直接求められること。], back: [この節の「思い出そう」の二項定理、第3節ステップ4の分散])[
  #strong[(1)]　両辺を$p$で微分すると
  $ N (p + q)^(N - 1) = sum_(n = 0)^N n binom(N, n) p^(n - 1) q^(N - n) $
  です。両辺に$p$を掛けて$q = 1 - p$とおくと、$N p = sum_n n P(n) = chevron.l n chevron.r$です。

  #strong[(2)]　両辺を$p$で2~回微分して$p^2$を掛け、$q = 1 - p$とおくと
  $ N (N - 1) p^2 = sum_(n = 0)^N n (n - 1) P(n) = chevron.l n (n - 1) chevron.r $
  です。$chevron.l n^2 chevron.r = chevron.l n (n - 1) chevron.r + chevron.l n chevron.r$なので
  $ sigma^2 = N (N - 1) p^2 + N p - (N p)^2 = N p - N p^2 = N p q $
  です。
]
]
