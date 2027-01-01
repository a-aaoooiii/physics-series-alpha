#import "/template/physics.typ": *

#ans-chapter([第8節　減衰振動])

#answer("s8.1", [8.1], aim: [特性方程式の解の種類（複素数・重解・異なる2つの実数）から、3つの場合を区別し、一般解を書くこと。])[
  #strong[(1)]　$lambda^2 + 2 lambda + 26 = 0$ から $lambda = -1 plus.minus sqrt(1 - 26) = -1 plus.minus 5 ii$ です。複素数の解なので減衰振動で
  $ x = upright(e)^(-t) (C_1 cos 5 t + C_2 sin 5 t) $
  です（$gamma = 2$、$omega_0 = sqrt(26)$ で、$gamma < 2 omega_0$）。

  #strong[(2)]　$lambda^2 + 6 lambda + 9 = (lambda + 3)^2 = 0$ で重解 $lambda = -3$ なので、臨界減衰で
  $ x = (C_1 + C_2 t) upright(e)^(-3 t) $
  です（$gamma = 6 = 2 omega_0$）。

  #strong[(3)]　$lambda^2 + 5 lambda + 4 = (lambda + 1)(lambda + 4) = 0$ で、異なる2つの負の実数の解なので、過減衰で
  $ x = C_1 upright(e)^(-t) + C_2 upright(e)^(-4 t) $
  です（$gamma = 5 > 2 omega_0 = 4$）。
]

#answer("s8.2", [8.2], aim: [減衰係数と角振動数を数値で求めること。振れ幅が $upright(e)^(-gamma t \/ 2)$ で、エネルギーが振れ幅の2乗で減ることを使うこと。], back: [(2) 第2巻第2節（自然対数を使って半減期を求める例）])[
  #strong[(1)]　$gamma = b \/ m = 1.0 \/ 0.50 = 2.0$~1/s です。$omega_0 = sqrt(k \/ m) = sqrt(50 \/ 0.50) = 10$~rad/s で、$gamma < 2 omega_0$ なので減衰振動です。$omega_1 = sqrt(omega_0^2 - gamma^2 \/ 4) = sqrt(10^2 - 1.0^2) = sqrt(99) approx 9.95$~rad/s です。

  #strong[(2)]　$upright(e)^(-gamma t \/ 2) = 1 \/ 2$ から、$t = 2 ln 2 \/ gamma = ln 2 approx 0.69$~s です。周期は $2 pi \/ omega_1 approx 0.63$~s なので、そのあいだに約 1.1 回振動します。

  #strong[(3)]　エネルギーは振れ幅の2乗に比例するので、$(1 \/ 2)^2 = 1 \/ 4$ になります。
]

#answer("s8.3", [8.3], aim: [臨界減衰の解が行き過ぎないことを、導関数の符号で示すこと。指数関数の値を比べて、止まるまでの時間の見当をつけ、過減衰より臨界減衰のほうが速く止まることを確かめること。])[
  #strong[(1)]　積の微分から
  $ x' = x_0 (omega_0 upright(e)^(-omega_0 t) - omega_0 (1 + omega_0 t) upright(e)^(-omega_0 t)) = - x_0 omega_0^2 t upright(e)^(-omega_0 t) $
  です。$t > 0$ では $t upright(e)^(-omega_0 t) > 0$ なので、$x' < 0$ です。$x$ は減り続けますが、$1 + omega_0 t > 0$ なので $x$ はいつも正で、0を横切りません。

  #strong[(2)]　$x \/ x_0 = (1 + 10 t) upright(e)^(-10 t)$ に3つの時刻を入れると、次のとおりです。
  $ t = 0.60 "s" &: quad 7 upright(e)^(-6) approx 0.017 \
    t = 0.65 "s" &: quad 7.5 upright(e)^(-6.5) approx 0.011 \
    t = 0.70 "s" &: quad 8 upright(e)^(-7) approx 0.0073 $
  1% を下回るのは 0.65 s と 0.70 s のあいだで、およそ 0.7 s 後です。

  #strong[(3)]　$gamma \/ 2 = 25$~1/s なので
  $ lambda_+ = -25 + sqrt(25^2 - 10^2) = -25 + sqrt(525) approx -2.09 "1/s" $
  です。ステップ4の近似 $lambda_+ approx -omega_0^2 \/ gamma$ でも、$-100 \/ 50 = -2.0$~1/s です。$upright(e)^(lambda_+ t) = 0.01$ となるのは、$t = ln 100 \/ 2.09 approx 2.2$~s です。臨界減衰の (2) の約 0.7 s の、3倍ほどかかります。

  抵抗を強くしすぎると、かえって戻るのが遅くなります。
]

#pagebreak(weak:true)
#answer("s8.4", [8.4], aim: [抵抗が弱いときの角振動数のずれと、1周期あたりのエネルギーの減り方を、近似で見積もること。])[
  #strong[(1)]　$u = gamma^2 \/ (4 omega_0^2)$ として $sqrt(1 - u) approx 1 - u \/ 2$ を使うと
  $ omega_1 = omega_0 sqrt(1 - gamma^2 / (4 omega_0^2)) approx omega_0 (1 - gamma^2 / (8 omega_0^2)) $
  です。$gamma^2 \/ (8 omega_0^2) = 0.010 \/ (8 times 39.5) approx 3 times 10^(-5)$ なので、$omega_1$ は $omega_0$ より、およそ 0.003% 小さいだけです。抵抗が弱いと、振動の速さはほとんど変わりません。

  #strong[(2)]　エネルギーは $upright(e)^(-gamma t)$ で減ります。周期は $T = 2 pi \/ omega_1 approx 1.0$~s です。1周期のあいだに、エネルギーは $upright(e)^(-gamma T) = upright(e)^(-0.10) approx 0.905$ 倍になります。失われるのは、はじめのエネルギーの約 9.5% です。
]
