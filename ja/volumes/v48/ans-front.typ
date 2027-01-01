#import "/template/physics.typ": *

#ans-chapter([入口テストの解答])

#answer("in1", [1], kind: [入口テスト], aim: [小さな量の1~次の近似を使い、近似の誤差の大きさと、万有引力のポテンシャルエネルギーが地表近くで$m g z$になることを確かめられること。], back: [#box[第2巻]#sym.wj;#box[第4節]のテイラー展開、#box[第6巻]#sym.wj;#box[第2節]の重力ポテンシャル])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　テイラー展開$(1 + x)^n approx 1 + n x$で$n = 1 slash 2$とすると$sqrt(1 + x) approx 1 + x slash 2$、$x$を$-x$、$n = -1 slash 2$とすると$1 slash sqrt(1 - x) = (1 - x)^(-1 slash 2) approx 1 + x slash 2$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　2~次まで展開すると$sqrt(1 - x) approx 1 - x slash 2 - x^2 slash 8$なので、差はおよそ
  $ x^2 / 8 = (1.4 times 10^(-9))^2 / 8 = 2.45 times 10^(-19) $
  です。1~次の近似で十分です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$r = R + z$とすると
  $ U = -(G M m) / (R (1 + z slash R)) approx -(G M m) / R (1 - z / R) = -(G M m) / R + (G M m) / R^2 z $
  で、変わる分は$(G M m slash R^2) z = m g z$です。
  ]
]

#answer("in2", [2], kind: [入口テスト], aim: [エネルギーの保存から脱出速度を、円運動の運動方程式から周期を求められること。], back: [#box[第6巻]#sym.wj;#box[第2節]の脱出速度と#box[第7節]のケプラーの法則])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　表面から速さ$v$で出た物体が、遠くでちょうど止まるとき、エネルギーの保存から$(1 slash 2) m v^2 - G M m slash R = 0$です。$v = sqrt(2 G M slash R)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　円運動の運動方程式$m v^2 slash r = G M m slash r^2$から$v = sqrt(G M slash r)$で、周期は
  $ T = (2 pi r) / v = 2 pi sqrt(r^3 / (G M)), quad T^2 = (4 pi^2) / (G M) r^3 $
  です。$T^2$は$r^3$に比例します。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$sqrt(2 times 3.99 times 10^14 slash (6.37 times 10^6)) approx 1.12 times 10^4$~#box[m/s]、つまり11.2~#box[km/s]です。
  ]
]

#answer("in3", [3], kind: [入口テスト], aim: [時間の遅れ、不変間隔と固有時、相対論的ドップラー効果の近似を使えること。], back: [#box[第29巻]#sym.wj;#box[第4・6・7節]の時間の遅れ、不変間隔、ドップラー効果])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$10 times sqrt(1 - 0.6^2) = 10 times 0.8 = 8$~年です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　時計が止まって見える慣性系では$dif x = upright(d) y = upright(d) z = 0$なので$upright(d) s^2 = -c^2 dif t'^2$で、その系の時間$t'$が時計の時間です。$upright(d) tau = upright(d) t' = sqrt(-upright(d) s^2) slash c$です。$upright(d) s^2$はどの慣性系でも同じなので、この式はどの系で計算しても成り立ちます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$(1 - beta)^(1 slash 2) approx 1 - beta slash 2$、$(1 + beta)^(-1 slash 2) approx 1 - beta slash 2$なので
  $ f approx f_0 (1 - beta / 2)(1 - beta / 2) approx f_0 (1 - beta) $
  です（$beta^2$を落としました）。
  ]
]

#answer("in4", [4], kind: [入口テスト], aim: [ラグランジアンから角運動量の保存と有効ポテンシャルを導き、$u = 1 slash r$の軌道の方程式を作れること。], back: [#box[第12巻]#sym.wj;#box[第3節]の運動方程式、#box[第6巻]#sym.wj;#box[第5・6節]の有効ポテンシャルと軌道])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$L$は$phi$を含まないので、$phi$の方程式は$upright(d)(partial L slash partial dot(phi)) slash upright(d) t = upright(d)(m r^2 dot(phi)) slash upright(d) t = 0$です。$r^2 dot(phi)$は一定です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　エネルギーは運動エネルギーとポテンシャルエネルギーの和で、$r^2 dot(phi)^2 = ell^2 slash (m^2 r^2)$を使うと
  $ (m / 2)(dot(r)^2 + r^2 dot(phi)^2) - (G M m) / r = m / 2 dot(r)^2 + underbrace(ell^2 / (2 m r^2) - (G M m) / r, U_"eff" (r)) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$dot(phi) = ell u^2 slash m$と$r = 1 slash u$から$dot(r) = (upright(d) r slash upright(d) phi) dot(phi) = -(1 slash u^2) u' times ell u^2 slash m = -(ell slash m) u'$です。（2）の式は
  $ ell^2 / (2 m) u'^2 + ell^2 / (2 m) u^2 - G M m u = thick "一定" $
  となります。$phi$で微分し、共通の因子$u'$をくくると
  $ u' (frac(ell^2,m) (u''+u)-G M m)=0 $
  です。$u' != 0$の区間では括弧の中が0なので、$u'' + u = G M m^2 slash ell^2$です。折り返し点では両側から極限をとります。円軌道なら、半径方向の力のつり合いから同じ式が得られます。
  ]
]

#answer("in5", [5], kind: [入口テスト], aim: [計量からクリストッフェル記号、測地線方程式、曲率テンソルを計算できること。], back: [#box[第47巻]#sym.wj;#box[第4・6・7節]のクリストッフェル記号、測地線、曲率])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$g_(theta theta) = a^2$、$g_(phi phi) = a^2 sin^2 theta$で、$theta$だけによります。0でないのは
  $ Gamma^theta_(phi phi) = -1 / (2 a^2) partial_theta (a^2 sin^2 theta) = -sin theta cos theta, quad Gamma^phi_(theta phi) = Gamma^phi_(phi theta) = 1 / (2 a^2 sin^2 theta) partial_theta (a^2 sin^2 theta) = cot theta $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　測地線方程式は
  $ dot.double(theta) - sin theta cos theta thin dot(phi)^2 = 0, quad dot.double(phi) + 2 cot theta thin dot(theta) dot(phi) = 0 $
  です。$theta = pi slash 2$、$dot(theta) = 0$では、1~つめは$cos(pi slash 2) = 0$で成り立ち、2~つめは$dot.double(phi) = 0$で、$phi$が一定の速さでふえます。赤道を一定の速さで回る曲線は、測地線です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$Gamma^theta_(theta m)$はすべて0なので
  $ R^theta""_(phi theta phi) = partial_theta Gamma^theta_(phi phi) - Gamma^theta_(phi phi) Gamma^phi_(theta phi) = -(cos^2 theta - sin^2 theta) + cos^2 theta = sin^2 theta $
  です。
  ]
]
