#import "/template/physics.typ": *

#ans-chapter([第3節　ローレンツ変換])

#block(breakable:false)[
#answer("s3.1", [3.1], aim: [ローレンツ変換で、できごとの座標を$c t$と$x$の形で変換し、結果の意味を読みとれること。])[
  #strong[(1)]　$gamma = 1 \/ sqrt(1 - 0.64) = 1 \/ 0.60 = 5 \/ 3 approx 1.67$です。

  #strong[(2)]　$c t' = gamma (c t - beta x)$、$x' = gamma (x - beta c t)$で、$beta = 0.80$です。1つめのできごとは
  $ c t' = 5 / 3 (10 - 0.80 times 8.0) "m" = 6.0 "m", quad x' = 5 / 3 (8.0 - 0.80 times 10) "m" = 0 $
  で、S′の原点O′で起きています（$x = 0.80 c t$はO′の動きそのものです）。O′の時計は$t' = 6.0 \/ c approx 2.0 times 10^(-8)$~sを指しています。

  2つめのできごとは、$c t' = (5 \/ 3) times 10$~m $approx 16.7$~m、$x' = (5 \/ 3)(0 - 0.80 times 10)$~m $approx -13.3$~mです。
]
]

#block(breakable:false)[
#answer("s3.2", [3.2], aim: [ローレンツ変換の逆の変換を、式を解くことと逆行列の両方で求められること。], back: [第8巻第5・6節　行列式と逆行列])[
  $t' = gamma (t - V x \/ c^2)$と$x' = gamma (x - V t)$から、まず$x$を消して$t$を求めます。2つめの式に$V \/ c^2$をかけて1つめに足すと、$t' + V x' \/ c^2 = gamma t (1 - V^2 \/ c^2) = t \/ gamma$なので、$t = gamma (t' + V x' \/ c^2)$です。

  同じように、1つめに$V$をかけて2つめに足すと、$x' + V t' = x \/ gamma$で、$x = gamma (x' + V t')$です。どちらも、$V$を$-V$にした形です。

  行列では、行列式が$gamma^2 - gamma^2 beta^2 = 1$なので
  $ mat(gamma, -gamma beta; -gamma beta, gamma)^(-1) = mat(gamma, gamma beta; gamma beta, gamma) $
  で、$beta$を$-beta$にしたものです。
]
]

#block(breakable:false)[
#answer("s3.3", [3.3], aim: [同時性の相対性を、ローレンツ変換の式から数で求め、遅いときはほとんど同時のまま（ガリレイ変換）になることを確かめること。])[
  S′では$x$が大きいほうが先です。右の値から左の値を引きます。$Delta t' = gamma (Delta t - V Delta x \/ c^2)$で$Delta t = 0$なので
  $ Delta t' = -gamma V Delta x \/ c^2 = -1.25 times 0.60 times 300 \/ (3.0 times 10^8) "s" = -7.5 times 10^(-7) "s" $
  です。負号は、右のできごとのほうが早いことを表します。

  $V = 300$~m/sでは$gamma approx 1$で、差は$300 times 300 \/ (3.0 times 10^8)^2$~s $= 1.0 times 10^(-12)$~sです。この差を無視できる精度では、ガリレイ変換と同じく同時とみなせます。
]
]
