#import "/template/physics.typ": *

#ans-chapter([第7節　回路の振動])

#block(breakable:false)[
#answer("s7.1", [7.1], aim: [コイルとコンデンサーの回路の角振動数を求め、電流の最大値を電荷の振動から求めること。エネルギーが電場と磁場を行き来し、最大値が等しいことを数値で確かめること。])[
  #strong[(1)]　角振動数は
  $ omega_0 = 1 / sqrt(L C) = 1 / sqrt(1.0 times 10^(-2) times 1.0 times 10^(-6)) = 1.0 times 10^4 "rad/s" $
  です。振動数は $omega_0 \/ (2 pi) approx 1.6 times 10^3$~Hz、周期は $2 pi \/ omega_0 approx 6.3 times 10^(-4)$~s です。

  #strong[(2)]　電流は $I = upright(d) q \/ upright(d) t = -q_0 omega_0 sin omega_0 t$ なので、大きさの最大値は
  $ q_0 omega_0 = 1.0 times 10^(-5) times 1.0 times 10^4 = 0.10 "A" $
  です。

  #strong[(3)]　コンデンサーのエネルギーの最大値と、コイルのエネルギーの最大値は
  $ q_0^2 / (2 C) = (1.0 times 10^(-5))^2 / (2 times 1.0 times 10^(-6)) = 5.0 times 10^(-5) "J", quad 1 / 2 L I_"最大"^2 = 1 / 2 times 1.0 times 10^(-2) times 0.10^2 = 5.0 times 10^(-5) "J" $
  で、等しくなります。
]
]

#block(breakable:false)[
#answer("s7.2", [7.2], aim: [RLC回路を第3巻の減衰振動と対応させ、振幅の減り方と振動の回数を求めること。臨界減衰になる抵抗を求めること。])[
  #strong[(1)]　$gamma = R \/ L = 2.0 \/ (1.0 times 10^(-2)) = 200$ /s です。$omega_0 = 1 \/ sqrt(L C) = 1.0 times 10^4$~rad/s なので $gamma < 2 omega_0$ で、電荷は減衰振動します。

  #strong[(2)]　振幅は $ee^(-gamma t \/ 2)$ に比例するので、半分になるのは $gamma t \/ 2 = ln 2$ のとき
  $ t = (2 ln 2) / gamma = (2 times 0.693) / 200 approx 6.9 times 10^(-3) "s" $
  です。$omega_1 = sqrt(omega_0^2 - gamma^2 \/ 4) = sqrt(10^8 - 10^4) approx 1.0 times 10^4$~rad/s なので、周期は約 $6.3 times 10^(-4)$~s で、このあいだに約 $6.9 times 10^(-3) \/ (6.3 times 10^(-4)) approx 11$ 回振動します。

  #strong[(3)]　臨界減衰は $gamma = 2 omega_0$、つまり $R = 2 sqrt(L \/ C) = 2 sqrt(1.0 times 10^(-2) \/ (1.0 times 10^(-6))) = 200 thin Omega$ です。
]
]

#pagebreak(weak:true)
#block(breakable:false)[
#answer("s7.3", [7.3], aim: [RLC回路の共鳴の角振動数とQ値を求めること。共鳴のとき、コンデンサーの両端のポテンシャルの差が起電力の $Q$ 倍になることを確かめること。共鳴から外れると、インピーダンスが大きくなり電流が減ることを確かめること。])[
  #strong[(1)]　共鳴の角振動数とQ値は
  $ omega_0 = 1 / sqrt(L C) = 1.0 times 10^4 "rad/s", quad Q = (omega_0 L) / R = (1.0 times 10^4 times 1.0 times 10^(-2)) / 10 = 10 $
  です。

  #strong[(2)]　共鳴のときは $abs(Z) = R$ なので、電流の振幅は $cal(E)_0 \/ R = 0.10$~A です。仕事率の平均は $(1 \/ 2) times 0.10^2 times 10 = 0.050$~W です。コンデンサーの両端のポテンシャルの差の振幅は
  $ abs(tilde(I)) / (omega_0 C) = 0.10 / (1.0 times 10^4 times 1.0 times 10^(-6)) = 10 "V" $
  で、起電力の $Q = 10$ 倍です。

  #strong[(3)]　$omega = 2.0 times 10^4$~rad/s では $omega L = 200 thin Omega$、$1 \/ (omega C) = 50 thin Omega$ なので
  $ abs(Z) = sqrt(10^2 + (200 - 50)^2) approx 1.5 times 10^2 thin Omega $
  です。電流の振幅は $1.0 \/ 150 approx 6.7 times 10^(-3)$~A で、共鳴のときの約 $1 \/ 15$ です。
]
]
