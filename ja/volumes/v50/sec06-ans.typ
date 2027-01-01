#import "/template/physics.typ": *

#ans-chapter([第6節　非相対論極限])

#answer("s6.1", [6.1], aim: [静止エネルギーをくくり出してパウリ方程式を導き、スピンの項から、スピンの歳差とサイクロトロン運動の関係を読み取れること。], back: [#box[第42巻]#sym.wj;#box[第3節]のスピンの歳差、#box[第19巻]#sym.wj;#box[第2節]のサイクロトロン運動])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$ii partial_t (ee^(-ii m t) phi) = ee^(-ii m t) (m phi + ii partial_t phi)$で、下の成分も同じです。$bold(alpha) dot bold(pi)$は上と下を入れかえ、$beta m$は上に$+m$、下に$-m$をかけるので、両辺の$ee^(-ii m t)$を払うと
  $ m phi + ii (partial phi) / (partial t) = bold(sigma) dot bold(pi) thin chi + m phi + q A^0 phi, quad m chi + ii (partial chi) / (partial t) = bold(sigma) dot bold(pi) thin phi - m chi + q A^0 chi $
  です。1~つめから$m phi$を、2~つめから$m chi$を両辺で引くと、ステップ1の2~つの式になります。下の式で$2 m chi$以外を落とすと$chi approx bold(sigma) dot bold(pi) thin phi slash (2 m)$で、上の式に入れ、#box[第5節]の$(bold(sigma) dot bold(pi))^2$の式を使うと、パウリ方程式になります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$bold(B) = (0, 0, B)$では$-(q slash (2 m)) bold(sigma) dot bold(B) = -(q B slash (2 m)) sigma_z = -(q B slash m) hat(S)_z$なので、$omega_0 = -q B slash m$です。電子では$q = -e$なので$omega_0 = e B slash m = omega_"c"$で、サイクロトロン運動の角振動数と等しくなります。スピンの向きと運動の向きが、同じ角振動数で回ります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$omega_"c" = e B slash m = 1.60 times 10^(-19) times 1.45 slash (1.88 times 10^(-28)) "rad/s" approx 1.23 times 10^9 "rad/s"$です。差の振動数は
  $ (a omega_"c") / (2 pi) = (0.00116 times 1.23 times 10^9) / (2 pi) "Hz" approx 2.3 times 10^5 "Hz" $
  です。実際の実験では、この差の振動数（約229 kHz）を精密に測って$a$を決めています。
  ]
]

#answer("s6.2", [6.2], aim: [パウリ行列の積の公式と交換子を使って、スピン軌道相互作用とダーウィン項の形を導けること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$sigma_i sigma_j = delta_(i j) I + ii epsilon_(i j k) sigma_k$から
  $ bold(sigma) dot bold(p) thin V thin bold(sigma) dot bold(p) = sum_(i, j) sigma_i sigma_j p_i V p_j = sum_i p_i V p_i + ii epsilon_(i j k) sigma_k p_i V p_j $
  です。任意の関数$f$について
  $ #h(1.5pt) p_i (V f) = -ii partial_i (V f) = V (-ii partial_i f) - ii (partial_i V) f $
  なので$p_i V = V p_i - ii partial_i V$で、$p_i V p_j = V p_i p_j - ii (partial_i V) p_j$です。$p_i p_j$は$i$、$j$について対称なので$epsilon_(i j k) V p_i p_j$の和は0で、残りは$ii epsilon_(i j k) sigma_k (-ii) (partial_i V) p_j = epsilon_(i j k) sigma_k (partial_i V) p_j = bold(sigma) dot (nabla V times bold(p))$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　(1)と同じく$[p_i, V] = -ii partial_i V$なので、$[p_i, [p_i, V]] = -ii [p_i, partial_i V] = -ii (-ii partial_i^2 V) = -partial_i^2 V$です。一方、交換子を書き出すと
  $ [p_i, [p_i, V]] = p_i (p_i V - V p_i) - (p_i V - V p_i) p_i = p_i p_i V - 2 p_i V p_i + V p_i p_i $
  です。$i$について足すと、$p^2 V - 2 sum_i p_i V p_i + V p^2 = -nabla^2 V$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$partial_i V = (dif V slash upright(d) r) x_i slash r$なので
  $ (nabla V times bold(p))_k = epsilon_(i j k) (partial_i V) p_j = 1 / r (dif V) / (dif r) epsilon_(i j k) x_i p_j = 1 / r (dif V) / (dif r) hat(L)_k $
  です。$r$の関数は左にあり、$hat(L)_k = epsilon_(i j k) x_i p_j$です。$bold(sigma)$は$hat(bold(L))$と交換するので
  $ bold(sigma) dot (nabla V times bold(p)) = 1 / r (dif V) / (dif r) bold(sigma) dot hat(bold(L)) = 2 / r (dif V) / (dif r) hat(bold(S)) dot hat(bold(L)) $
  です。
  ]
]

#answer("s6.3", [6.3], aim: [3~つの補正を1#sym.wj;次の摂動として計算し、足すと$j$だけで決まることと、因子$1 slash 2$が#box[第43巻]と合うことを、$n = 2$で確かめられること。], back: [#box[第43巻]#sym.wj;#box[第3節]の縮退のある摂動論、#box[第42巻]#sym.wj;#box[第5節]の角運動量の合成])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　運動エネルギーの補正は、#study-ref("read-5")[解説例「水素原子の1s準位の補正」]と同じく$chevron.l -p^4 slash (8 m^3) chevron.r = -(1 slash (2 m)) chevron.l (E_2 - V)^2 chevron.r$です。2sでは
  $ chevron.l (E_2 - V)^2 chevron.r = E_2^2 + 2 E_2 alpha chevron.l 1 / r chevron.r + alpha^2 chevron.l 1 / r^2 chevron.r = (1 / 64 - 1 / 16 + 1 / 4) m^2 alpha^4 = 13 / 64 m^2 alpha^4 $
  なので、運動エネルギーの補正は$-(13 slash 128) m alpha^4$です。ダーウィン項は
  $ (pi alpha) / (2 m^2) dot 1 / (8 pi a^3) = 1 / 16 m alpha^4 = 8 / 128 m alpha^4 $
  で、スピン軌道相互作用は$l = 0$で0です。合計は$-(5 slash 128) m alpha^4$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　2pでは$chevron.l (E_2 - V)^2 chevron.r = (1 slash 64 - 1 slash 16 + 1 slash 12) m^2 alpha^4 = (7 slash 192) m^2 alpha^4$なので、運動エネルギーの補正は$-(7 slash 384) m alpha^4$です。ダーウィン項は、$psi(bold(0)) = 0$なので0です。スピン軌道相互作用は、$dif V slash upright(d) r = alpha slash r^2$から$(alpha slash (2 m^2)) chevron.l 1 slash r^3 chevron.r chevron.l hat(bold(L)) dot hat(bold(S)) chevron.r = (m alpha^4 slash 48) chevron.l hat(bold(L)) dot hat(bold(S)) chevron.r$です。$j = 3 slash 2$では$hat(bold(L)) dot hat(bold(S)) = 1 slash 2$、$j = 1 slash 2$では$-1$なので
  $ j = 3 / 2 : -7 / 384 + 4 / 384 = -1 / 128, quad j = 1 / 2 : -7 / 384 - 8 / 384 = -5 / 128 $
  です（$m alpha^4$を単位）。2pの$j = 1 slash 2$は、2sの$j = 1 slash 2$と同じ$-5 slash 128$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　差は$(-1 slash 128 + 5 slash 128) m alpha^4 = m alpha^4 slash 32 = 1.45 times 10^(-3) slash 32 "eV" approx 4.5 times 10^(-5)$~eVで、振動数は$4.53 times 10^(-5) slash (4.14 times 10^(-15)) "Hz" approx 1.1 times 10^10$~Hz（約11~GHz）です。スピン軌道相互作用だけの差で、因子$1 slash 2$を入れた#box[第43巻]の約$4.5 times 10^(-5)$~eVと一致します。
  ]
]
