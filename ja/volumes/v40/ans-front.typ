#import "/template/physics.typ": *

#ans-chapter([入口テストの解答])

#block(breakable:false)[
#answer("in1", [1], kind: [入口テスト], aim: [エルミート行列の固有値と固有ベクトルを求め、エルミート内積で直交を確かめられること。内積が左の成分の共役をとることを使えること。], back: [第8巻第9節（複素ベクトルとユニタリ行列）、第9巻第4節（エルミート行列）。この巻では第1・3〜5・#box[7節]で使います。])[
  #strong[(1)]　共役をとって転置すると、1~行目$(1, ii)$、2~行目$(-ii, 1)$にもどるので、$H^dagger = H$です。固有値は
  $ det(H - lambda I) = (1 - lambda)^2 - ii times (-ii) = (1 - lambda)^2 - 1 = 0 $
  から、$lambda = 0, 2$です。

  #strong[(2)]　$lambda = 0$では、1~行目から$a + ii b = 0$なので、$(1, ii) slash sqrt(2)$です。$lambda = 2$では、1~行目から$-a + ii b = 0$なので、$(1, -ii) slash sqrt(2)$です。エルミート内積は
  $ 1 / 2 (1^* times 1 + ii^* times (-ii)) = 1 / 2 (1 + (-ii)(-ii)) = 1 / 2 (1 - 1) = 0 $
  で、直交しています。

  #strong[(3)]　左の成分の共役をとるので
  $ chevron.l bold(z), bold(w) chevron.r = 1 times 1 + ii^* times 2 = 1 - 2 ii, quad chevron.l bold(w), bold(z) chevron.r = 1 times 1 + 2 times ii = 1 + 2 ii $
  です。順番を入れかえると、複素共役になります。
]
]

#block(breakable:false)[
#answer("in2", [2], kind: [入口テスト], aim: [行列の指数関数を級数で求め、ユニタリ行列がベクトルの大きさを変えないことを確かめられること。], back: [第9巻第6節（連立微分方程式と行列）、第8巻第9節（複素ベクトルとユニタリ行列）。この巻では第8節で使います。])[
  #strong[(1)]　$A^2 = I$なので、$A$の偶数乗は$I$、奇数乗は$A$です。級数を偶数の項と奇数の項に分けると
  $ ee^(ii theta A) = sum_(n = 0)^infinity ((ii theta)^n) / n! A^n = (1 - theta^2 / 2! + dots.c) I + ii (theta - theta^3 / 3! + dots.c) A = cos theta I + ii sin theta A $
  です。成分で書くと、1~行目$(cos theta, ii sin theta)$、2~行目$(ii sin theta, cos theta)$です。

  #strong[(2)]　$U = ee^(ii theta A)$とおくと、$U^dagger$は1~行目$(cos theta, -ii sin theta)$、2~行目$(-ii sin theta, cos theta)$です。#box[積の$(1, 1)$成分]は$cos^2 theta + sin^2 theta = 1$、$(1, 2)$成分は$ii cos theta sin theta - ii sin theta cos theta = 0$で、#box[ほかの成分]も同じように計算すると$U^dagger U = I$です。

  #strong[(3)]　$U (1, 0) = (cos theta, ii sin theta)$で、大きさの2乗は$cos^2 theta + |ii sin theta|^2 = 1$です。もとの$(1, 0)$と同じ大きさです。
]
]

#block(breakable:false)[
#answer("in3", [3], kind: [入口テスト], aim: [デルタ関数の変数変換と、ガウス関数とずれた指数関数のフーリエ変換、平面波の積分を使えること。], back: [第10巻第5〜8節（フーリエ変換、フーリエ変換の性質、ガウス関数と幅、デルタ関数）。この巻では第6節で使います。])[
  #strong[(1)]　$delta(2 x - 4) = delta(2 (x - 2)) = delta(x - 2) slash 2$なので、$(2^2 + 1) slash 2 = 5 slash 2$です。

  #strong[(2)]　フーリエ変換は$tilde(f)(k) = integral f(x) ee^(-ii k x) dif x$です。ガウス積分で、$ee^(-x^2 slash 2)$の変換は$sqrt(2 pi) ee^(-k^2 slash 2)$です。$ee^(2 ii x)$をかけると、$ee^(-ii k x) ee^(2 ii x) = ee^(-ii (k - 2) x)$なので、$k$を$k - 2$にずらした$sqrt(2 pi) ee^(-(k - 2)^2 slash 2)$です。

  #strong[(3)]　$integral ee^(-ii (k - k') x) dif x = 2 pi delta(k - k')$です（定数1のフーリエ変換が$2 pi delta(k)$）。
]
]

#block(breakable:false)[
#answer("in4", [4], kind: [入口テスト], aim: [ポアソン括弧を計算し、井戸の固有関数が直交することを確かめられること。], back: [第14巻第4節（ポアソン括弧）、第8巻第10節（関数のベクトル空間）、第38巻第7節（無限に深い井戸）。この巻では第1・7・8節で使います。])[
  #strong[(1)]　${f, g} = (partial f slash partial x)(partial g slash partial p) - (partial f slash partial p)(partial g slash partial x)$なので
  $ {x, H} = (partial H) / (partial p) = p / m, quad {p, H} = -(partial H) / (partial x) = -m omega^2 x $
  です。正準方程式$dot(x) = p slash m$、$dot(p) = -m omega^2 x$と同じです。

  #strong[(2)]　${x^2, p} = 2 x times 1 - 0 = 2 x$です。

  #strong[(3)]　異なる正の整数$n,m$では、$n-m$も$n+m$も0ではありません。

  積を和に直すと、$sin alpha sin beta = (cos (alpha - beta) - cos (alpha + beta)) slash 2$なので
  $ integral_0^L sin (n pi x slash L) sin (m pi x slash L) dif x = frac(1,2)(F(n-m)-F(n+m)) $
  です。ここで、0でない整数$j$について
  $ F(j)=integral_0^L cos (j pi x slash L) dif x = frac(L,j pi) [sin (j pi x slash L)]_0^L = 0 $
  です。両端で正弦の引数が$pi$の整数倍になるからです。したがって、もとの積分も0です。
  この結果は、無限井戸の異なる準位の波動関数が直交することを表しています。
]
]

#block(breakable:false)[
#answer("in5", [5], kind: [入口テスト], aim: [調和振動子のエネルギーと長さの目安、位置と運動量の演算子をかける順番の差、ポアソン分布の和と期待値を確かめられること。], back: [第39巻第5節（調和振動子）、第38巻第9節（演算子と期待値）、第34巻第5節（ポアソン分布）。この巻では第7・9・10節で使います。])[
  #strong[(1)]　$E_n = (n + 1 slash 2) ℏ omega$（$n = 0, 1, 2, dots$）、$ell = sqrt(ℏ slash (m omega))$です。

  #strong[(2)]　$hat(p) = -ii ℏ upright(d) slash upright(d) x$なので、積の微分で
  $ hat(x) hat(p) psi - hat(p) (x psi) = -ii ℏ x psi' + ii ℏ (psi + x psi') = ii ℏ psi $
  です。

  #strong[(3)]　指数関数の級数$sum lambda^n slash n! = ee^lambda$から、和は$ee^(-lambda) ee^lambda = 1$です。期待値は、$n = 0$の項が0なので
  $ sum_(n = 1)^infinity n (lambda^n ee^(-lambda)) / n! = lambda sum_(n = 1)^infinity (lambda^(n - 1) ee^(-lambda)) / (n - 1)! = lambda $
  です。
]
]
