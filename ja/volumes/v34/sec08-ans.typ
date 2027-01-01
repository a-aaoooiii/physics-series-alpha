#import "/template/physics.typ": *

#ans-chapter([第8節　ランダムウォーク])

#block(breakable:false)[
#answer("s8.1", [8.1], aim: [4~歩の分布から$chevron.l X^2 chevron.r = N a^2$を、2通りの計算で拡散係数が一致することを確かめられること。], back: [第4節ステップ1の二項分布、第2巻第4節のテイラー展開])[
  #strong[(1)]　右へ進んだ歩数を$n$とすると$X_4 = (2 n - 4) a$で、$n$は$N = 4$、$p = 1 slash 2$の二項分布に従います。$X_4 = -4 a, -2 a, 0, 2 a, 4 a$の確率は、それぞれ$1 slash 16$、$4 slash 16$、$6 slash 16$、$4 slash 16$、$1 slash 16$です。

  #strong[(2)]　$chevron.l X_4^2 chevron.r = (16 times 1 + 4 times 4 + 0 times 6 + 4 times 4 + 16 times 1) a^2 slash 16 = 4 a^2 = N a^2$です（$N = 4$）。

  #strong[(3)]　1~歩ごとの式$P(x, t + tau) = (1 slash 4) P(x - a, t) + (1 slash 2) P(x, t) + (1 slash 4) P(x + a, t)$の右辺を$a$の2次まで展開すると$P + (a^2 slash 4) partial^2 P slash partial x^2$なので、$D = a^2 slash (4 tau)$です。1~歩の分散は$a^2 slash 4 + a^2 slash 4 = a^2 slash 2$で、中心極限定理から$N a^2 slash 2 = 2 D t$（$t = N tau$）なので、同じ$D$です。
]
]

#block(breakable:false)[
#answer("s8.2", [8.2], aim: [偏りのあるランダムウォークの期待値と分散を求め、長い時間では偏りが広がりに勝つことを確かめること。], back: [第3節ステップ4・5の分散])[
  #strong[(1)]　1~歩の変位$s$は、$chevron.l s chevron.r = a (p - q)$、$chevron.l s^2 chevron.r = a^2$なので、分散は
  $ a^2 - a^2 (p - q)^2 = a^2 ((p + q)^2 - (p - q)^2) = 4 p q a^2 $
  です（$p + q = 1$）。$N$~歩は独立なので、$chevron.l X_N chevron.r = N a (p - q)$、分散は$4 N p q a^2$です。

  #strong[(2)]　$p - q = 0.2$、$4 p q = 0.96$なので、条件は$0.2 N a > 2 sqrt(0.96 N) a$です。両辺を$0.2 sqrt(N) a$で割ると$sqrt(N) > 10 sqrt(0.96) approx 9.80$なので、$N > 96$です。偏りによるずれは$N$に比例し、広がりは$sqrt(N)$に比例するので、歩数が多いと偏りが勝ちます。
]
]

#block(breakable:false)[
#answer("s8.3", [8.3], aim: [拡散係数から、広がる距離と、ある距離まで広がる時間を見積もれること。])[
  #strong[(1)]　$t = 3600$~sなので
  $ sqrt(2 D t) = sqrt(2 times 5 times 10^(-10) times 3600) "m" = sqrt(3.6 times 10^(-6)) "m" approx 1.9 times 10^(-3) "m" $
  で、約2~mmです。

  #strong[(2)]　$chevron.l r^2 chevron.r = 6 D t = (1 times 10^(-3) "m")^2$から
  $ t = (1 times 10^(-6)) / (6 times 5 times 10^(-10)) "s" approx 3.3 times 10^2 "s" $
  で、約6~分です。
]
]
