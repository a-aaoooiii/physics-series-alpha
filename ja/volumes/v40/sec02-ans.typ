#import "/template/physics.typ": *

#ans-chapter([第2節　測定])

#block(breakable:false)[
#answer("s2.1", [2.1], aim: [状態を固有関数で展開して、測ったときに出る値と確率を求め、測ったあとの状態の変わり方を使えること。], back: [第2節ステップ2・3、#study-ref("read-2")[解説例「無限井戸の粒子のエネルギーを測る」]])[
  #strong[(1)]　$theta = pi x slash L$とおくと、$sin theta = sqrt(L slash 2) phi_1$、$sin 3 theta = sqrt(L slash 2) phi_3$なので
  $ psi = A / 4 (3 sin theta - sin 3 theta) = A / 4 sqrt(L / 2) (3 phi_1 - phi_3) $
  です。$phi_1$と$phi_3$は直交して規格化されているので、$integral |psi|^2 dif x = (A^2 slash 16)(L slash 2)(9 + 1) = 1$から$A = 4 slash sqrt(5 L)$です。このとき
  $ psi = 1 / sqrt(10) (3 phi_1 - phi_3), quad c_1 = 3 / sqrt(10), quad c_3 = -1 / sqrt(10) $
  で、ほかの係数は0です。

  #strong[(2)]　出る値は$E_1$と$E_3 = 9 E_1$だけで、確率は$|c_1|^2 = 9 slash 10$、$|c_3|^2 = 1 slash 10$です。
  $ chevron.l E chevron.r = 9 / 10 E_1 + 1 / 10 dot 9 E_1 = 9 / 5 E_1 = 1.8 E_1 $
  です。

  #strong[(3)]　0です。$E_3$が出た直後の状態は$phi_3$で、$phi_1$の係数は0になっているからです。
]
]

#answer("s2.2", [2.2], aim: [縮退した固有値（パリティ）の測定で、該当する項を取り出して規格化し、続けて別の量を測ったときの確率を求められること。], back: [第2節ステップ4・6のパリティと交換子])[
  #strong[(1)]　$theta = 2 pi x slash L$とおくと、$psi = (ee^(ii theta) + ee^(2 ii theta)) slash sqrt(2 L)$です。偶関数の部分（パリティ$+1$の項）は
  $ psi_+ = 1 / sqrt(2 L) (cos theta + cos 2 theta) $
  です。1周の積分は、$cos^2 theta$と$cos^2 2 theta$がどちらも$L slash 2$、$cos theta cos 2 theta$が0なので
  $ integral_0^L |psi_+|^2 dif x = 1 / (2 L) (L / 2 + L / 2) = 1 / 2 $
  です。$+1$が出る確率は$1 slash 2$で、直後の状態は$psi_+$を規格化した
  $ 1 / sqrt(L) (cos theta + cos 2 theta) $
  です。

  #strong[(2)]　$cos theta = (ee^(ii theta) + ee^(-ii theta)) slash 2$を使うと、(1)の状態は
  $ 1 / 2 (phi_1 + phi_(-1) + phi_2 + phi_(-2)) $
  です。運動量は$p_1$、$-p_1$、$2 p_1$、$-2 p_1$が、それぞれ確率$1 slash 4$で出ます。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　エネルギーは$p_n^2 slash (2 m)$なので、出るのは、$n = plus.minus 1$の$p_1^2 slash (2 m)$と、$n = plus.minus 2$の$4 p_1^2 slash (2 m)$だけです。測る前は、$c_1$、$c_2$から確率は$1 slash 2$ずつです。(1)のあとの状態では、それぞれ
  $ |c_1|^2 + |c_(-1)|^2 = 1 / 4 + 1 / 4 = 1 / 2, quad |c_2|^2 + |c_(-2)|^2 = 1 / 2 $
  で、この状態では変わりません。出る値が変わらないのは、$hat(H) = hat(p)^2 slash (2 m)$と$hat(P)$が交換するからです（本文ステップ5）。

  $hat(H) phi = E phi$なら$hat(H) (hat(P) phi) = hat(P) hat(H) phi = E hat(P) phi$で、偶関数の部分$(phi + hat(P) phi) slash 2$が0でなければ、これも同じ$E$の固有関数です。したがって、パリティを測っても新しいエネルギーは出ません。

  確率まで同じなのは、$phi_1$と$phi_2$で偶関数の重みがともに半分だからです。交換するだけでは確率の一致は保証されません（$(phi_1 + sqrt(2 slash L) cos (4 pi x slash L)) slash sqrt(2)$では、$+1$のあと確率が$1 slash 3$、$2 slash 3$に変わります）。
  ]
]

#block(breakable:false)[
#answer("s2.3", [2.3], aim: [関数にかけて順番を入れかえる計算で、交換子を求められること。])[
  #strong[(1)]　$hat(p)^2 psi = -ℏ^2 psi''$なので
  $ [hat(x), hat(p)^2] psi = -ℏ^2 x psi'' + ℏ^2 (x psi)'' = -ℏ^2 x psi'' + ℏ^2 (2 psi' + x psi'') = 2 ℏ^2 psi' $
  です（$(x psi)'' = 2 psi' + x psi''$）。$2 ii ℏ hat(p) psi = 2 ii ℏ (-ii ℏ psi') = 2 ℏ^2 psi'$なので、$[hat(x), hat(p)^2] = 2 ii ℏ hat(p)$です。

  #strong[(2)]　$hat(P) hat(x) psi$は、$x psi(x)$の$x$を$-x$に変えたものなので、$(-x) psi(-x)$です。一方、$hat(x) hat(P) psi = x psi(-x)$です。したがって$hat(P) hat(x) = -hat(x) hat(P)$で
  $ [hat(x), hat(P)] = hat(x) hat(P) - hat(P) hat(x) = 2 hat(x) hat(P) $
  です。

  #strong[(3)]　運動エネルギーの部分は、本文ステップ5のとおり、$hat(p)^2$と$hat(P)$が交換します。ポテンシャルの部分は、左右対称なので
  $ hat(P) (V psi) = V(-x) psi(-x) = V(x) psi(-x) = V hat(P) psi $
  となり、$V$と$hat(P)$も交換します。合わせて$[hat(H), hat(P)] = 0$です。
]
]
