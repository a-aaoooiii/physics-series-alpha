#import "/template/physics.typ": *

#ans-chapter([入口テストの解答])

#block(width:100%,breakable:false)[
#answer("in1", [1], kind: [入口テスト], aim: [双曲線関数の性質と、複素数の比を位相で書くこと、$sinh$と$sin$のつながりを使えること。], back: [第2巻第6節（複素数と複素平面）、第2巻第7節（オイラーの公式、双曲線関数）。この巻では第1・2・#box[7節]で使います。])[
  #strong[(1)]　定義から
  $ cosh^2 x - sinh^2 x = ((ee^x + ee^(-x))^2 - (ee^x - ee^(-x))^2) / 4 = 1, quad (cosh x)' = (ee^x - ee^(-x)) / 2 = sinh x $
  です。

  #strong[(2)]　$a + ii b = sqrt(a^2 + b^2) ee^(ii delta)$（$tan delta = b slash a$）と書くと、共役は$a - ii b = sqrt(a^2 + b^2) ee^(-ii delta)$なので、比は$ee^(-2 ii delta)$で、$tan delta = b slash a$です。

  #strong[(3)]　$sinh(ii x) = (ee^(ii x) - ee^(-ii x)) slash 2 = (2 ii sin x) slash 2 = ii sin x$です。
]
]

#block(width:100%,breakable:false)[
#answer("in2", [2], kind: [入口テスト], aim: [定数係数の2階の微分方程式を特性方程式で解き、初期条件で解がただ1~つに決まることを使えること。], back: [第3巻第6節（特性方程式）、第3巻第1節（初期条件と一般解）。この巻では第1・3・#box[4節]で使います。])[
  #strong[(1)]　特性方程式$lambda^2 = -k^2$から$lambda = plus.minus ii k$で、$y = C_1 cos k x + C_2 sin k x$です。$lambda^2 = kappa^2$からは$y = C_1 ee^(kappa x) + C_2 ee^(-kappa x)$です。

  #strong[(2)]　$ee^(kappa x)$は限りなく大きくなるので、$C_1 = 0$として$y = C ee^(-kappa x)$です。

  #strong[(3)]　$y = C_1 cos 2 x + C_2 sin 2 x$に条件を入れると$C_1 = 0$、$C_2 = 1$で、$y = sin 2 x$です。解は値と傾きでただ1~つに決まるので、ほかにありません。
]
]

#block(width:100%,breakable:false)[
#answer("in3", [3], kind: [入口テスト], aim: [2行2列の行列の行列式と固有値を求め、行列式が1の行列の固有値の性質を使えること。], back: [第8巻第5節（行列式）、第9巻第1節（固有値）。この巻では第7節で使います。])[
  #strong[(1)]　行列式は$2 times 2 - 1 times 1 = 3$です。固有値は$(2 - lambda)^2 - 1 = 0$から$lambda = 1$、$3$です。

  #strong[(2)]　固有値は$mu^2 - mu + 1 = 0$の解で、$mu = (1 plus.minus ii sqrt(3)) slash 2 = ee^(plus.minus ii pi slash 3)$で、$|mu|^2 = 1 slash 4 + 3 slash 4 = 1$です。

  #strong[(3)]　積の行列式は行列式の積なので、$det M^n = (det M)^n = 1$です。
]
]

#block(width:100%,breakable:false)[
#answer("in4", [4], kind: [入口テスト], aim: [デルタ関数の積分、弦のつなぎ目での反射率と透過率、エルミート多項式の方程式を思い出せること。], back: [第10巻第8節（デルタ関数）、第11巻第8節（反射率と透過率）、第27巻第4節（エルミート多項式）。この巻では第1・5・#box[6節]で使います。])[
  #strong[(1)]　$x = 2$での$x^2$の値で4、$x = 0$での$cos x$の値で1です。

  #strong[(2)]　反射の振幅の比は$(Z_1 - Z_2) slash (Z_1 + Z_2) = -2 slash 4 = -1 slash 2$なので、反射率は$1 slash 4$、透過率は$1 - 1 slash 4 = 3 slash 4$です。

  #strong[(3)]　$H'_2 = 8 y$、$H''_2 = 8$なので、$8 - 2 y dot 8 y + 4 (4 y^2 - 2) = 8 - 16 y^2 + 16 y^2 - 8 = 0$です。
]
]

#block(width:100%,breakable:false)[
#answer("in5", [5], kind: [入口テスト], aim: [無限井戸の固有値と固有関数、2~つの向きの波の確率流、標準偏差と運動量の期待値を思い出せること。], back: [第38巻第7節（無限井戸）、第38巻第5節（確率流）、第34巻第3・#box[6節]（分散、ガウス分布）、第38巻第9節（期待値）。この巻では第1〜3・#box[8節]で使います。])[
  #strong[(1)]　$E_n = n^2 pi^2 ℏ^2 slash (2 m L^2)$、$phi_n (x) = sqrt(2 slash L) sin (n pi x slash L)$（$0 < x < L$、$n = 1, 2, dots$）です。

  #strong[(2)]　$j = (ℏ k slash m)(|A|^2 - |B|^2)$です。右向きの流れから、左向きの流れを引いたものです。

  #strong[(3)]　標準偏差は$s$です。$psi$が実数なら$psi psi' = (psi^2 slash 2)'$なので、$chevron.l p chevron.r = -ii ℏ integral psi psi' dif x = 0$です。
]
]
