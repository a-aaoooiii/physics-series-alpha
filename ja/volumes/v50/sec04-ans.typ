#import "/template/physics.typ": *

#ans-chapter([第4節　ディラック方程式の解])

#answer("s4.1", [4.1], aim: [止まった粒子の4~つの解とそのエネルギー・スピンを求め、$bold(Sigma) slash 2$がスピン$1 slash 2$の角運動量の性質をもつことを確かめられること。], back: [#box[第42巻]#sym.wj;#box[第2節]のパウリ行列の積])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$bold(p) = 0$では$ii partial_t psi = beta m psi$で、$beta$は対角なので成分ごとに解けます。
  $ psi_1 = (1, 0, 0, 0)^upright(T) ee^(-ii m t), quad psi_2 = (0, 1, 0, 0)^upright(T) ee^(-ii m t) $
  $ psi_3 = (0, 0, 1, 0)^upright(T) ee^(ii m t), quad psi_4 = (0, 0, 0, 1)^upright(T) ee^(ii m t) $
  で、エネルギーは$psi_1$、$psi_2$が$+m$、$psi_3$、$psi_4$が$-m$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　どちらも対角のブロックの形なので
  $ Sigma_z beta = mat(sigma_z, 0; 0, -sigma_z) = beta Sigma_z $
  で、交換します。$Sigma_z$は対角に$1, -1, 1, -1$が並ぶので、固有値は$psi_1$が$+1$、$psi_2$が$-1$、$psi_3$が$+1$、$psi_4$が$-1$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　ブロックごとにかけると、$[Sigma_x, Sigma_y]$は対角のブロックに$[sigma_x, sigma_y] = 2 ii sigma_z$が並ぶので$2 ii Sigma_z$で
  $ [hat(S)_x, hat(S)_y] = 1 / 4 [Sigma_x, Sigma_y] = (2 ii) / 4 Sigma_z = ii hat(S)_z $
  です。$sigma_k^2 = I$から$Sigma_k^2 = I$（4#sym.wj;行4#sym.wj;列）なので、$hat(S)_x^2 + hat(S)_y^2 + hat(S)_z^2 = 3 times I slash 4 = (3 slash 4) I$です。
  ]
]

#answer("s4.2", [4.2], aim: [ディラック方程式の平面波の解からエネルギー運動量関係を導き、ディラックスピノルを書いて確かめ、下の2~成分の大きさを見積もれること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$(E + m) chi = bold(sigma) dot bold(p) thin phi$に左から$bold(sigma) dot bold(p)$をかけると$(E + m) bold(sigma) dot bold(p) thin chi = p^2 phi$です。左辺に1~つめの式$bold(sigma) dot bold(p) thin chi = (E - m) phi$を入れると、$(E + m)(E - m) phi = p^2 phi$です。$phi != 0$の解では$E^2 - m^2 = p^2$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$bold(sigma) dot bold(p) = p sigma_z$で、$sigma_z (0, 1)^upright(T) = (0, -1)^upright(T)$なので
  $ u = sqrt(E_p + m) (0, 1, 0, -p slash (E_p + m))^upright(T) $
  です。この$bold(p)$では
  $ hat(H) = mat(m I, p sigma_z; p sigma_z, -m I) $
  です。#h(1.2pt)$sqrt(E_p + m)$を除いて$u$にかけると、上の2~成分は
  $ m mat(0; 1) + p sigma_z mat(0; -p slash (E_p + m)) = mat(0; m + p^2 slash (E_p + m)) = E_p mat(0; 1) $
  です（$m (E_p + m) + p^2 = E_p^2 + m E_p$）。下の2~成分は
  $ p sigma_z mat(0; 1) - m mat(0; -p slash (E_p + m)) = mat(0; -(p E_p) slash (E_p + m)) = E_p mat(0; -p slash (E_p + m)) $
  です。どちらも$E_p$~倍なので、$hat(H) u = E_p u$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　10~keVでは$E = 0.521$~MeV、$p = sqrt(0.521^2 - 0.511^2) approx 0.1016$~MeV、10~MeVでは$E = 10.511$~MeV、$p = sqrt(10.511^2 - 0.511^2) approx 10.50$~MeVです。比は
  $ 0.1016 / (0.521 + 0.511) approx 0.098, quad 10.50 / (10.511 + 0.511) approx 0.95 $
  です。遅い電子では下の2~成分は小さく、速い電子では上とほぼ同じ大きさです。
  ]
]

#answer("s4.3", [4.3], aim: [軌道角運動量とスピンの交換子を成分で計算し、全角運動量の$z$#sym.wj;成分が保存することと、運動の向きのスピンの成分が保存することを確かめられること。], back: [#box[第40巻]#sym.wj;#box[第7節]の正準交換関係、#box[第3節]ステップ4のディラック表示])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$hat(L)_z = hat(x) hat(p)_y - hat(y) hat(p)_x$で、$[hat(p)_x, hat(x)] = -ii$なので
  $ [hat(p)_x, hat(L)_z] = [hat(p)_x, hat(x)] hat(p)_y = -ii hat(p)_y, quad [hat(p)_y, hat(L)_z] = -[hat(p)_y, hat(y)] hat(p)_x = ii hat(p)_x $
  です。$[hat(p)_z, hat(L)_z] = 0$で、$alpha_i$と$beta m$は$hat(L)_z$と交換するので
  $ [hat(H), hat(L)_z] = alpha_x (-ii hat(p)_y) + alpha_y (ii hat(p)_x) = -ii (alpha_x hat(p)_y - alpha_y hat(p)_x) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　ブロックのかけ算で$[alpha_x, Sigma_z]$は、右上と左下に$[sigma_x, sigma_z] = -2 ii sigma_y$が並ぶので$-2 ii alpha_y$です。同じように$[sigma_y, sigma_z] = 2 ii sigma_x$から$[alpha_y, Sigma_z] = 2 ii alpha_x$です。$[alpha_z, Sigma_z]$と$[beta, Sigma_z]$は0なので
  $ [hat(H), Sigma_z / 2] = 1 / 2 (hat(p)_x (-2 ii alpha_y) + hat(p)_y (2 ii alpha_x)) = ii (alpha_x hat(p)_y - alpha_y hat(p)_x) $
  です。(1)と足すと0です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$bold(p) = (0, 0, p)$のとき、ハミルトニアン演算子は$alpha_z p + beta m$です。$alpha_z$と$beta$は、どちらも$Sigma_z$と交換するので（ブロックの中では、$sigma_z$と$sigma_z$か、$sigma_z$と単位行列をかけるだけです）、$Sigma_z$は$hat(H)$と交換します。2~つのディラックスピノルは
  $ u_+ = sqrt(E_p + m) (1, 0, p slash (E_p + m), 0)^upright(T), quad u_- = sqrt(E_p + m) (0, 1, 0, -p slash (E_p + m))^upright(T) $
  で、$Sigma_z$（対角に$1, -1, 1, -1$）をかけると、$u_+$は$+1$~倍、$u_-$は$-1$~倍です。$p > 0$なら、運動の向きにそろったスピンと、逆を向いたスピンです。
  ]
]
