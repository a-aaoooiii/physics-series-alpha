#import "/template/physics.typ": *

#ans-chapter([第8節　放射の反作用])

#block(breakable:false)[
#answer("s8.1", [8.1], aim: [$tau$を古典電子半径と質量から読みとり、反作用の力の仕事を確かめること。])[
  #strong[(1)]　$tau = e^2 \/ (6 pi epsilon_0 m c^3)$の分母と分子を整理すると
  $ tau = 2 / 3 e^2 / (4 pi epsilon_0 m c^2) 1 / c = 2 / 3 r_e / c $
  です（$6 pi = (3 \/ 2) times 4 pi$）。

  #strong[(2)]　電荷の大きさは同じで、$tau$は質量に反比例するので、$1 \/ 1836$倍です。
  $ tau_"p" = (6.27 times 10^(-24)) / 1836 "s" approx 3.4 times 10^(-27) "s" $
  です。

  #strong[(3)]　$a = omega v$から$bold(F)_"rad" dot bold(v) = m tau dot(bold(a)) dot bold(v) = -m tau omega^2 v^2 = -m tau a^2 = -P$です。$bold(v) dot bold(a) = 0$なので、ステップ2の$[bold(v) dot bold(a)]$はどの区間でも0です。
]
]

#block(breakable:false)[
#answer("s8.2", [8.2], aim: [近似をしない特性方程式から、放射減衰と、意味のない解の両方を見つけること。])[
  #strong[(1)]　$x = ee^(s t)$なら$dot.double(x) = s^2 x$、$dot.triple(x) = s^3 x$です。運動方程式に入れて$x$で割ると、$s^2 = -omega_0^2 + tau s^3$、つまり$tau s^3 - s^2 - omega_0^2 = 0$です。

  #strong[(2)]　$s = ii omega_0 + delta$を入れ、$delta$も$tau$に比例する小さな量（$tau$の1次）として、$tau$の2次になる$tau delta$、$delta^2$の項を捨てます。$s^2 approx -omega_0^2 + 2 ii omega_0 delta$、$tau s^3 approx tau (ii omega_0)^3 = -ii tau omega_0^3$なので
  $ -ii tau omega_0^3 - (-omega_0^2 + 2 ii omega_0 delta) - omega_0^2 = 0 quad -> quad delta = -(omega_0^2 tau) / 2 $
  です。実数の解は$x = op("Re")[ee^((ii omega_0 + delta) t)] = ee^(-omega_0^2 tau t \/ 2) cos omega_0 t$で、振れ幅は$ee^(-gamma t \/ 2)$、エネルギーは振れ幅の2乗なので$ee^(-gamma t)$で減ります（$gamma = omega_0^2 tau$）。ステップ4と同じ結果です。

  #strong[(3)]　$s$が大きい実数なら、$omega_0^2$は$s^2$に比べて小さいので、$tau s^3 approx s^2$から$s approx 1 \/ tau$です。この解$x prop ee^(t \/ tau)$は、$6 times 10^(-24)$~sごとに$ee$倍にふくらみます。エネルギーがどこからも来ないのに運動が激しくなるので、実際には起こらない解です。そのため、放射の反作用の式は、このような解を除いて、小さな補正として使います。
]
]

#block(breakable:false)[
#answer("s8.3", [8.3], aim: [放射減衰の式を別の線に当てはめ、線の幅が波長によらないことを確かめること。])[
  #block(breakable: false)[
  #strong[(1)]
  $ omega_0 = (2 pi times 3.00 times 10^8) / (1.22 times 10^(-7)) "rad/s" approx 1.55 times 10^16 "rad/s", quad gamma = omega_0^2 tau approx 1.5 times 10^9 space "s"^(-1) $
  で、$1 \/ gamma approx 6.7 times 10^(-10)$~s（0.67~ns）です。589~nmの線（16~ns）より短い時間で光を出し終えます。
  ]

  #strong[(2)]　線の幅は589~nmの線と同じで、波長に比べた幅は
  $ Delta lambda = (4 pi) / 3 r_e approx 1.2 times 10^(-14) "m", quad (Delta lambda) / lambda approx (1.2 times 10^(-14)) / (1.22 times 10^(-7)) approx 9.7 times 10^(-8) $
  です。589~nmの線（$2 times 10^(-8)$）のおよそ5倍です。波長で測った幅は同じでも、短い波長の線のほうが、波長に比べた幅は広くなります。
]
]
