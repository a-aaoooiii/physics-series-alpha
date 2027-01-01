#import "/template/physics.typ": *

#ans-chapter([第1節　階段ポテンシャル])

#block(width:100%,breakable:false)[
#answer("s1.1", [1.1], aim: [境目のつなぎ方と反射率・透過率の式を使い、上りの段と下りの段で、はね返る割合を計算できること。], back: [#study-ref("qin5")[入口テスト5]の確率流、第1節ステップ2・3])[
  #strong[(1)]　$(k - k')^2 + 4 k k' = k^2 + 2 k k' + k'^2 = (k + k')^2$なので
  $ R + T = ((k - k')^2 + 4 k k') / (k + k')^2 = 1 $
  です。

  #strong[(2)]　$k' slash k = sqrt(1 - V_0 slash (2 V_0)) = 1 slash sqrt(2)$なので
  $ r = (1 - 1 slash sqrt(2)) / (1 + 1 slash sqrt(2)) = (sqrt(2) - 1) / (sqrt(2) + 1) = (sqrt(2) - 1)^2 = 3 - 2 sqrt(2) approx 0.172 $
  で、$R = r^2 approx 0.029$、$T = 1 - R approx 0.971$です。

  #strong[(3)]　$x > 0$では運動エネルギーが$E + V_0 = 9 E$なので、$k' = sqrt(2 m times 9 E) slash ℏ = 3 k$です。$x = 0$で$phi$と$phi'$をつなぐと$1 + r = t$、$ii k (1 - r) = 3 ii k t$で、2~つめは$1 - r = 3 t$なので、1~つめと足して$t = 1 slash 2$、$r = t - 1 = -1 slash 2$です。
  $ R = |r|^2 = 1 / 4, quad T = k' / k |t|^2 = 3 times (1 / 2)^2 = 3 / 4 $
  です。古典的な粒子は、下りの段ではかならず進みますが、量子力学では4分の1がはね返ります。
]
]

#block(width:100%,breakable:false)[
#answer("s1.2", [1.2], aim: [全反射の振幅を位相で表し、定在波の位置と段での確率密度を、壁の高さとエネルギーの比から読めること。], back: [#study-ref("qin1")[入口テスト1]の位相、第1節ステップ5])[
  #strong[(1)]　$|k - ii kappa| = |k + ii kappa| = sqrt(k^2 + kappa^2)$なので、$|r| = 1$です。$k + ii kappa = sqrt(k^2 + kappa^2) ee^(ii delta)$とすると、共役は$k - ii kappa = sqrt(k^2 + kappa^2) ee^(-ii delta)$なので
  $ r = (sqrt(k^2 + kappa^2) ee^(-ii delta)) / (sqrt(k^2 + kappa^2) ee^(ii delta)) = ee^(-2 ii delta) $
  です。$tan delta = kappa slash k$です。

  #strong[(2)]　左側では位相の共通因子をくくり出せます。
  $ phi=ee^(ii k x)+ee^(-2 ii delta) ee^(-ii k x)=2 ee^(-ii delta) cos(k x+delta) $
  共通因子の絶対値は1です。$|phi|^2 = 4 cos^2(k x + delta)$がいちばん大きいのは$k x + delta = 0, -pi, -2 pi, dots$のときです。$x < 0$で段にいちばん近いのは$x = -delta slash k$です。

  #strong[(3)]　$E -> V_0$では$kappa -> 0$なので$delta -> 0$で、$x = 0$の確率密度$4 E slash V_0$は4（山の高さ）に近づきます。段の位置が定在波の山になり、自由端に似ています。$E -> 0$では$kappa slash k -> infinity$なので$delta -> pi slash 2$で、$x = 0$の確率密度は0に近づきます。段の位置が節になり、固定端に似ています。
]
]

#block(width:100%,breakable:false)[
#answer("s1.3", [1.3], aim: [とても遅い中性子で、全反射の条件、しみ出す深さ、反射率を見積もれること。], back: [#study-ref("read-2")[解説例「段の中にしみ出す電子」]のしみ出す深さ])[
  #strong[(1)]　$V_0 = 2.5 times 10^(-7) times 1.60 times 10^(-19)$~J $= 4.0 times 10^(-26)$~Jです。$m v^2 slash 2 = V_0$から
  $ v = sqrt((2 V_0) / m) = sqrt((2 times 4.0 times 10^(-26)) / (1.675 times 10^(-27))) "m/s" approx 6.9 "m/s" $
  で、これより遅い中性子は、すべてはね返ります。

  #strong[(2)]　運動エネルギーは
  $ E = (m v^2) / 2 = 0.5 times 1.675 times 10^(-27) times 5.0^2 "J" approx 2.09 times 10^(-26) "J" $
  なので、$V_0 - E approx 1.91 times 10^(-26)$~Jです。
  $ kappa = sqrt(2 m (V_0 - E)) / ℏ = sqrt(2 times 1.675 times 10^(-27) times 1.91 times 10^(-26)) / (1.055 times 10^(-34)) space "m"^(-1) approx 7.6 times 10^7 space "m"^(-1) $
  で、確率密度は$ee^(-2 kappa x)$なので、深さは$1 slash (2 kappa) approx 6.6 times 10^(-9)$~m（約7~nm）です。

  #strong[(3)]　同じように$E approx 8.38 times 10^(-26)$~Jなので、$V_0 slash E approx 0.478$です。
  $ k' / k = sqrt(1 - 0.478) approx 0.723, quad R = ((1 - 0.723) / (1 + 0.723))^2 approx 0.026 $
  です。
]
]
