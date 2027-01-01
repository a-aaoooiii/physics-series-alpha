#import "/template/physics.typ": *

#ans-chapter([第9節　WKB近似と接続公式])

#answer("s9.1", [9.1], aim: [WKB近似の形を$ℏ$の展開から導き、確率流が一定になることと、折り返し点の近くで条件がこわれる様子を、式で確かめられること。], back: [#box[第38巻]#box[第5節]の確率流])[
  #strong[(1)]　$S' = S'_0 + ℏ S'_1$、$S'' = S''_0 + ℏ S''_1$を入れると
  $ (S'^2_0 + 2 ℏ S'_0 S'_1 + ℏ^2 S'^2_1) / (2 m) - (ii ℏ) / (2 m) (S''_0 + ℏ S''_1) + V = E $
  です。$ℏ^1$の項を集めると$(2 S'_0 S'_1 - ii S''_0) slash (2 m) = 0$なので、$S'_1 = (ii slash 2) S''_0 slash S'_0$です。$S'_0 = plus.minus p$なら$S''_0 = plus.minus p'$で、どちらの符号でも$S'_1 = (ii slash 2) p' slash p$です。

  #strong[(2)]　$theta(x) = integral^x p dif x' slash ℏ$と書くと$theta' = p slash ℏ$で、$phi = C p^(-1 slash 2) ee^(ii theta)$です。
  $ phi' = C (-1 / 2 p^(-3 slash 2) p' + ii / ℏ p^(1 slash 2)) ee^(ii theta), quad phi^* phi' = abs(C)^2 (-(p') / (2 p^2) + ii / ℏ) $
  なので、$op("Im")(phi^* phi') = abs(C)^2 slash ℏ$で、確率流は$j = (ℏ slash m) abs(C)^2 slash ℏ = abs(C)^2 slash m$です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$p p' = -m V' = -m F$なので$p' = -m F slash p$で
  $ abs(dif / (dif x) ℏ / p) = (ℏ abs(p')) / p^2 = (ℏ m F) / p^3 $
  です。許される側では$p = sqrt(2 m F abs(x - a))$なので、$p^3 = (2 m F)^(3 slash 2) abs(x - a)^(3 slash 2)$で
  $ (ℏ m F) / p^3 = 1 / 2 ℏ / (sqrt(2 m F) abs(x - a)^(3 slash 2)) = 1 / 2 (ell / abs(x - a))^(3 slash 2) = 1 / 2 abs(z)^(-3 slash 2) $
  です。$ell^(3 slash 2) = ℏ slash sqrt(2 m F)$を使いました。許されない側でも、$abs(p)$で同じ計算になります。
  ]
]

#answer("s9.2", [9.2], aim: [1~次式のポテンシャルの方程式を無次元の形にし、遠方での形が近似の解であることと、その精度を確かめられること。])[
  #strong[(1)]　$x - a = ell z$なので$dif^2 slash upright(d) x^2 = (1 slash ell^2) dif^2 slash upright(d) z^2$です。方程式は
  $ -ℏ^2 / (2 m ell^2) (dif^2 phi) / (dif z^2) + F ell z phi = 0, quad (dif^2 phi) / (dif z^2) = (2 m F ell^3) / ℏ^2 z phi = z phi $
  です（$ell^3 = ℏ^2 slash (2 m F)$）。電子では
  $ ell = (0.0381 "eV" dot "nm"^2 / (1 "eV/nm"))^(1 slash 3) = (0.0381 space "nm"^3)^(1 slash 3) approx 0.34 "nm" $
  で、WKB近似が使えるのは、折り返し点から1~nmほど以上離れたところです。

  #strong[(2)]　$zeta' = z^(1 slash 2)$なので
  $ y' = (-1 / 4 z^(-5 slash 4) - z^(1 slash 4)) ee^(-zeta) $
  です。もう1回微分すると
  $ y'' = (5 / 16 z^(-9 slash 4) - 1 / 4 z^(-3 slash 4) + 1 / 4 z^(-3 slash 4) + z^(3 slash 4)) ee^(-zeta) = z y + 5 / 16 z^(-2) y $
  です。余分な項$(5 slash 16) z^(-2) y$と$z y$の比は$(5 slash 16) z^(-3)$で、$z = 2$でも0.04です。$z$が大きいほど$y$は$y'' = z y$の解に近づくので、遠方での形がよい近似になります。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$z = 2$では$zeta = (2 slash 3) 2^(3 slash 2) approx 1.886$で
  $ ee^(-1.886) / (2 sqrt(pi) 2^(1 slash 4)) approx 0.1517 / 4.216 approx 0.0360 $
  です。本当の値0.0349より3%大きいだけです。$z = -3$では$zeta = (2 slash 3) 3^(3 slash 2) approx 3.464$で
  $ sin(3.464 + 0.785) / (sqrt(pi) 3^(1 slash 4)) approx (-0.895) / 2.333 approx -0.384 $
  で、本当の値$-0.3788$と1%ほどで合います。
  ]
]

#answer("s9.3", [9.3], aim: [接続公式を、増大する解と左右の折り返し点について確かめ、はね返りの位相の意味を説明できること。])[
  #strong[(1)]　許されない側で増大する解は、ステップ5と同じ計算で
  $ D' / sqrt(abs(p)) ee^(K) = D' sqrt(ell / ℏ) ee^(zeta) / z^(1 slash 4) $
  です。これは$"Bi"(z)$の遠方での形の$sqrt(pi) D' sqrt(ell slash ℏ)$~倍なので、$phi = sqrt(pi) D' sqrt(ell slash ℏ) "Bi"(z)$です。許される側の遠方では
  $ phi approx D' sqrt(ell / ℏ) cos(zeta + pi slash 4) / abs(z)^(1 slash 4) = D' / sqrt(p) cos(Theta + pi / 4) = -D' / sqrt(p) sin(Theta - pi / 4) $
  です。最後は$cos(Theta + pi slash 4) = cos((Theta - pi slash 4) + pi slash 2) = -sin(Theta - pi slash 4)$を使いました。

  #strong[(2)]　$Theta$は、$x$が折り返し点に近づくと減るので、$ee^(-ii Theta)$が折り返し点へ向かう波、$ee^(ii Theta)$がはね返る波です。
  $ 2 cos(Theta - pi / 4) = ee^(ii pi slash 4) ee^(-ii Theta) + ee^(-ii pi slash 4) ee^(ii Theta) $
  なので、係数の比は$ee^(-ii pi slash 4) slash ee^(ii pi slash 4) = ee^(-ii pi slash 2)$で、大きさは1（すべてはね返る）です。固い壁では$2 sin Theta = ii ee^(-ii Theta) - ii ee^(ii Theta)$で、比は$-1 = ee^(-ii pi)$です。

  はね返りでの位相のずれは、やわらかい折り返し点では$pi slash 2$、固い壁では$pi$で、$pi slash 2$だけ違います。

  定在波の形では、その半分の$pi slash 4$の違い（$cos(Theta - pi slash 4)$と$cos(Theta - pi slash 2)$）として現れます。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$tilde(x) = -x$とおくと、シュレディンガー方程式は、ポテンシャルを$V(-tilde(x))$とした同じ形の式です。左の折り返し点$x = b$は、許される領域が左（$tilde(x) < -b$）にある、右の折り返し点$tilde(x) = -b$になります。そこでの$Theta$と$K$を$x$に戻すと
  $ Theta = 1 / ℏ integral_b^x p dif x', quad K = 1 / ℏ integral_x^b abs(p) dif x' $
  で、どちらも折り返し点から測った積分の絶対値です。だから、接続公式は同じ形です。
  ]
]
