#import "/template/physics.typ": *

#ans-chapter([第10節　コヒーレント状態])

#block(breakable:false)[
#answer("s10.1", [10.1], aim: [固有値の式と交換関係から、コヒーレント状態の$n$のばらつきを求め、ポアソン分布の値と結びつけられること。], back: [#study-ref("qin5")[入口テスト5]のポアソン分布、第9節ステップ2])[
  #strong[(1)]　$hat(a) hat(a)^dagger = hat(a)^dagger hat(a) + 1$を、まんなかに使うと
  $ hat(N)^2 = hat(a)^dagger (hat(a) hat(a)^dagger) hat(a) = hat(a)^dagger (hat(a)^dagger hat(a) + 1) hat(a) = (hat(a)^dagger)^2 hat(a)^2 + hat(a)^dagger hat(a) $
  です。$hat(a)^2 |alpha chevron.r = alpha^2 |alpha chevron.r$、そのブラは$(alpha^*)^2 chevron.l alpha|$なので、$chevron.l alpha|hat(N)^2|alpha chevron.r = |alpha|^4 + |alpha|^2$です。$chevron.l N chevron.r = |alpha|^2$なので、$sigma_n^2 = |alpha|^4 + |alpha|^2 - |alpha|^4 = |alpha|^2$、$sigma_n = |alpha|$です。

  #strong[(2)]　$P(n) = ee^(-4) 4^n slash n!$なので
  $ P(3) = 0.0183 times 64 / 6 approx 0.195, quad P(4) = 0.0183 times 256 / 24 approx 0.195 $
  $ P(5) = 0.0183 times 1024 / 120 approx 0.156 $
  です。

  #strong[(3)]　$hat(H) = ℏ omega (hat(N) + 1 slash 2)$なので、$chevron.l E chevron.r = ℏ omega (4 + 1 slash 2) = 4.5 ℏ omega$、$sigma_E = ℏ omega sigma_n = 2 ℏ omega$です。
]
]

#answer("s10.2", [10.2], aim: [消滅演算子の固有値の式を微分方程式として解き、コヒーレント状態がずれたガウス型の波束だということと、違う状態どうしの重なりを求められること。], back: [第9節ステップ7の基底状態、第10節ステップ1])[
  #strong[(1)]　位置表示で$hat(a) = (x slash ell + ell upright(d) slash upright(d) x) slash sqrt(2)$なので、$hat(a) psi = alpha psi$は
  $ x / ell psi + ell (dif psi) / (dif x) = sqrt(2) alpha psi, quad (dif psi) / (dif x) = ((sqrt(2) alpha) / ell - x / ell^2) psi $
  です。両辺を$psi$で割って積分すると
  $ ln psi = (sqrt(2) alpha x) / ell - x^2 / (2 ell^2) + med "定数" $
  で、$psi prop exp(-x^2 slash (2 ell^2) + sqrt(2) alpha x slash ell)$です。

  #strong[(2)]　$alpha$が実数なら、指数を平方完成して
  $ -x^2 / (2 ell^2) + (sqrt(2) alpha x) / ell = -(x - sqrt(2) ell alpha)^2 / (2 ell^2) + alpha^2 $
  です。$|psi|^2 prop ee^(-(x - sqrt(2) ell alpha)^2 slash ell^2)$は、$ee^(-(x - x_0)^2 slash (2 sigma^2))$で$x_0 = sqrt(2) ell alpha$、$2 sigma^2 = ell^2$としたもので、標準偏差は$sigma = ell slash sqrt(2)$です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　$chevron.l beta|$では係数が共役になり、$chevron.l m|n chevron.r = delta_(m n)$なので
  $ chevron.l beta|alpha chevron.r = ee^(-|alpha|^2 slash 2 - |beta|^2 slash 2) sum_n (beta^* alpha)^n / n! = ee^(-|alpha|^2 slash 2 - |beta|^2 slash 2 + beta^* alpha) $
  です。絶対値の2乗は、指数が$-|alpha|^2 - |beta|^2 + beta^* alpha + beta alpha^* = -|alpha - beta|^2$なので、$ee^(-|alpha - beta|^2)$です。0にはならないので、直交しません。ただし、$|alpha - beta|$が大きいと急に小さくなり、ほとんど直交します。
  ]
]

#answer("s10.3", [10.3], aim: [コヒーレント状態の運動と広がりを具体的な$alpha$で求めて不確定性関係の等号を確かめ、振幅が大きいほど古典に近づくことと、$n$の分布の山を読み取れること。], back: [第10節ステップ2〜5、#study-ref("read-11")[解説例「ばねにつけたおもり」]])[
  #strong[(1)]　$alpha = 3$は$|alpha| = 3$、$theta = 0$なので、$A = sqrt(2) ell times 3 = 3 sqrt(2) ell approx 4.2 ell$で
  $ chevron.l x chevron.r_t = 3 sqrt(2) ell cos omega t, quad chevron.l p chevron.r_t = -(3 sqrt(2) ℏ) / ell sin omega t $
  です（$m omega A = 3 sqrt(2) m omega ell = 3 sqrt(2) ℏ slash ell$）。

  #strong[(2)]　$hat(p)^2 = -(ℏ^2 slash (2 ell^2))(hat(a)^2 + (hat(a)^dagger)^2 - hat(a) hat(a)^dagger - hat(a)^dagger hat(a))$です。$hat(a) hat(a)^dagger = hat(a)^dagger hat(a) + 1$を使ってから期待値をとると、時刻$t$の$alpha(t)$を$alpha$と書いて
  $ chevron.l p^2 chevron.r = -ℏ^2 / (2 ell^2) ((alpha - alpha^*)^2 - 1), quad chevron.l p chevron.r^2 = -ℏ^2 / (2 ell^2) (alpha - alpha^*)^2 $
  なので、$sigma_p^2 = ℏ^2 slash (2 ell^2)$です。$sigma_x = ell slash sqrt(2) approx 0.71 ell$とかけて、$sigma_x sigma_p = ℏ slash 2$です。振幅との比は$sigma_x slash A = 1 slash 6 approx 0.17$です。一般には$sigma_x slash A = 1 slash (2 |alpha|)$で、$|alpha|$が大きいほど、振幅にくらべて広がりが小さくなり、点のように往復する古典的なおもりに近づきます。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　$lambda = |alpha|^2 = 9$のポアソン分布です。となりの比は$P(n) slash P(n - 1) = 9 slash n$なので、$n < 9$では増え、$n > 9$では減り、$n = 9$でちょうど1です。いちばん出やすいのは$n = 8$と$n = 9$で、同じ確率（約0.13）です。
  ]
]
