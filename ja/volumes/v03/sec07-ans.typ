#import "/template/physics.typ": *

#ans-chapter([第7節　複素数で解く振動])

#answer("s7.1", [7.1], aim: [特性方程式の複素数の解 $-alpha plus.minus ii beta$ から、実数の一般解 $upright(e)^(-alpha t) (C_1 cos beta t + C_2 sin beta t)$ を書くこと。])[
  #strong[(1)]　$lambda^2 + 9 = 0$ から $lambda = plus.minus 3 ii$（$alpha = 0$、$beta = 3$）で
  $ x = C_1 cos 3 t + C_2 sin 3 t $
  です。

  #strong[(2)]　$lambda^2 + 2 lambda + 10 = 0$ から $lambda = -1 plus.minus sqrt(1 - 10) = -1 plus.minus 3 ii$ で
  $ x = upright(e)^(-t) (C_1 cos 3 t + C_2 sin 3 t) $
  です。振動しながら小さくなります。

  #strong[(3)]　$lambda^2 - 2 lambda + 5 = 0$ から $lambda = 1 plus.minus sqrt(1 - 5) = 1 plus.minus 2 ii$（$alpha = -1$）で
  $ x = upright(e)^t (C_1 cos 2 t + C_2 sin 2 t) $
  です。振動しながら、振れ幅が大きくなっていきます。
]

#answer("s7.2", [7.2], aim: [振動の式から複素振幅を読み、逆に複素振幅から振動を書くこと。速度の複素振幅が $-ii omega A$ になることを使うこと。])[
  #strong[(1)]　$a = 2$、$phi = pi \/ 3$ なので、$A = 2 upright(e)^(ii pi \/ 3) = 2 (cos (pi \/ 3) + ii sin (pi \/ 3)) = 1 + sqrt(3) ii$ です。

  #strong[(2)]　$-sin theta = cos (theta + pi \/ 2)$ なので、$-3 sin omega t = 3 cos (omega t - (-pi \/ 2))$ で、$a = 3$、$phi = -pi \/ 2$ です。$A = 3 upright(e)^(-ii pi \/ 2) = -3 ii$ です。確かめると
  $ op("Re") [-3 ii (cos omega t - ii sin omega t)] = op("Re") [-3 ii cos omega t - 3 sin omega t] = -3 sin omega t $
  です（$ii^2 = -1$）。

  #strong[(3)]　速度の複素振幅は $-ii omega A = upright(e)^(-ii pi \/ 2) omega dot 2 upright(e)^(ii pi \/ 3) = 2 omega upright(e)^(-ii pi \/ 6)$ です。絶対値 $2 omega$、偏角 $-pi \/ 6$ なので
  $ v = 2 omega cos (omega t + pi / 6) $
  です。直接微分した $-2 omega sin (omega t - pi \/ 3) = 2 omega cos (omega t - pi \/ 3 + pi \/ 2)$ と一致します。
]

#answer("s7.3", [7.3], aim: [同じ角振動数の振動の和を、複素振幅の和として計算すること。], back: [第2巻第6節（極形式と共役な複素数）、第7節（オイラーの公式）])[
  #strong[(1)]　$2 cos omega t$ の複素振幅は 2、$2 sin omega t = 2 cos (omega t - pi \/ 2)$ の複素振幅は $2 ii$ です。和は $A = 2 + 2 ii = 2 sqrt(2) upright(e)^(ii pi \/ 4)$ なので
  $ 2 cos omega t + 2 sin omega t = 2 sqrt(2) cos (omega t - pi / 4) $
  です。

  #strong[(2)]　3つの振動の複素振幅は、1、$upright(e)^(2 pi ii \/ 3)$、$upright(e)^(-2 pi ii \/ 3)$ です（$cos (omega t + 2 pi \/ 3)$ は $phi = -2 pi \/ 3$）。和は
  $ 1 + upright(e)^(2 pi ii \/ 3) + upright(e)^(-2 pi ii \/ 3) = 1 + 2 cos (2 pi) / 3 = 1 + 2 times (- 1 / 2) = 0 $
  なので、3つの振動の和は、いつも0です。複素平面では、長さ1の3本の矢印が $120 degree$ ずつ開いていて、足すと閉じた正三角形になります。
]

#answer("s7.4", [7.4], aim: [運動エネルギーのように振動の2乗が出てくるときは、先に実部をとってから計算しなければならないことを確かめること。])[
  #strong[(1)]　速度の複素振幅は $-ii omega A = a omega upright(e)^(ii (phi - pi \/ 2))$ なので
  $ v = a omega cos (omega t - phi + pi / 2) = -a omega sin (omega t - phi) $
  です。運動エネルギーは $(1 \/ 2) m a^2 omega^2 sin^2 (omega t - phi)$ です。$sin^2$ の1周期の平均は $1 \/ 2$ なので（第5節）、運動エネルギーの平均は $m a^2 omega^2 \/ 4$ です。

  #strong[(2)]　$A^2 = a^2 upright(e)^(2 ii phi)$ なので
  $ V^2 = (-ii omega)^2 A^2 upright(e)^(-2 ii omega t) = -a^2 omega^2 upright(e)^(-ii (2 omega t - 2 phi)), quad op("Re") (V^2) = -a^2 omega^2 cos (2 omega t - 2 phi) $
  です。$cos$ の1周期の平均は0なので、まちがえた計算では平均が0になってしまいます。本当の平均 $m a^2 omega^2 \/ 4$ とは違います。
]
