#import "/template/physics.typ": *

#ans-chapter([第5節　ロンドン方程式])

#answer("s5.1", [5.1], aim: [侵入長と表面の電流から、超伝導の電子の速さとエネルギーの大きさをつかみ、電流の運動エネルギーと中の磁場のエネルギーの関係を確かめられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$lambda prop (n_"s" e^2 slash m)^(-1 slash 2)$から$n_"s" e^2 slash m prop lambda^(-2)$で、実際の値は自由電子とした値の
  $ (15 / 37)^2 approx 0.16 $
  倍です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$J = n_"s" e v$から
  $ v = J / (n_"s" e) = (8.6 times 10^11) / (1.32 times 10^29 times 1.602 times 10^(-19)) "m/s" med approx 41 "m/s" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$v = J slash (n_"s" e)$と$m slash (n_"s" e^2) = mu_0 lambda^2$から、体積あたりの運動エネルギーは
  $ 1 / 2 n_"s" m v^2 = 1 / 2 m / (n_"s" e^2) J^2 = 1 / 2 mu_0 lambda^2 J^2 = B_0^2 / (2 mu_0) ee^(-2 x slash lambda) $
  です（$J = (B_0 slash (mu_0 lambda)) ee^(-x slash lambda)$を入れました）。面積あたりでは
  $ integral_0^infinity B_0^2 / (2 mu_0) ee^(-2 x slash lambda) dif x = B_0^2 / (2 mu_0) times lambda / 2 $
  です。中に入った磁場のエネルギーも、面積あたり
  $ integral_0^infinity B^2 / (2 mu_0) dif x = B_0^2 / (2 mu_0) integral_0^infinity ee^(-2 x slash lambda) dif x = B_0^2 / (2 mu_0) times lambda / 2 $
  で、2~つは等しくなります。
  ]
]

#answer("s5.2", [5.2], aim: [板の中の磁場をベクトルポテンシャルの形のロンドン方程式で求め、薄い膜では反磁性が弱いぶん、平行な磁場の臨界磁場が大きくなることを示せること。], back: [#box[第2巻第4節]のテイラー展開と#box[第4節]ステップ8の凝縮エネルギー])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$B = upright(d) A slash upright(d) x$と、アンペールの法則$-upright(d) B slash upright(d) x = mu_0 J_y = -A slash lambda^2$から$dif^2 A slash upright(d) x^2 = A slash lambda^2$で、まん中で$A = 0$、両面で$B = B_0$となる解は
  $ A(x) = lambda B_0 (sinh((x - d slash 2) slash lambda)) / (cosh(d slash (2 lambda))), quad B(x) = B_0 (cosh((x - d slash 2) slash lambda)) / (cosh(d slash (2 lambda))) $
  です。#h(1.2pt)$integral_0^d cosh((x - d slash 2) slash lambda) dif x = 2 lambda sinh(d slash (2 lambda))$なので
  $ overline(B) = B_0 (2 lambda) / d tanh(d / (2 lambda)) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$y = d slash (2 lambda)$は小さいので、$tanh y approx y - y^3 slash 3$を使うと
  $ overline(B) approx B_0 (1 - y^2 / 3) = B_0 (1 - d^2 / (12 lambda^2)) $
  です。$B_0 = mu_0 H_0$と$overline(B) = mu_0 (H_0 + M)$から、$M approx -H_0 d^2 slash (12 lambda^2)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$M = -H d^2 slash (12 lambda^2)$を入れると
  $ -mu_0 integral_0^(H_0) M dif H = mu_0 d^2 / (12 lambda^2) times H_0^2 / 2 = (mu_0 H_0^2 d^2) / (24 lambda^2) $
  です。これが$mu_0 H_"c"^2 slash 2$に等しくなるのは
  $ H_0 = sqrt(12) lambda / d H_"c" = 2 sqrt(3) lambda / d H_"c" $
  のときです。$d = lambda slash 5$では$2 sqrt(3) times 5 approx 17$~倍です。
  ]
]

#answer("s5.3", [5.3], aim: [2流体模型で侵入長の温度による変化を計算し、超伝導の電流の慣性を運動インダクタンスとして表せること。], back: [#box[第20巻第5・6節]の自己インダクタンスと電流のエネルギー])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$lambda slash lambda(0) = 1 slash sqrt(1 - t^4)$に、$t = 0.5$、$0.9$、$0.99$を順に入れると
  $ 1 / sqrt(0.9375) approx 1.03, quad 1 / sqrt(0.3439) approx 1.71, quad 1 / sqrt(0.0394) approx 5.04 $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　電流の大きさは$I = n_"s" e v A$なので$v = I slash (n_"s" e A)$です。体積$A ell$の電子の運動エネルギーは
  $ 1 / 2 n_"s" m v^2 times A ell = 1 / 2 (m ell) / (n_"s" e^2 A) I^2 $
  で、$m slash (n_"s" e^2) = mu_0 lambda^2$から$L_"k" = mu_0 lambda^2 ell slash A$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$lambda^2 slash A = (10^(-7))^2 slash (2 times 10^(-8) times 2 times 10^(-8)) = 25$なので
  $ L_"k" = 4 pi times 10^(-7) times 25 times 10^(-3) "H" med approx 3.1 times 10^(-8) "H" $
  で、約31 nHです。
  ]
]
