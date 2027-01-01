#import "/template/physics.typ": *

#ans-chapter([第6節　ポテンシャル流])

#answer("s6.1", [6.1], aim: [正則な複素ポテンシャルが、渦がなく縮まない流れを表すことを説明し、円柱の表面の速さから、ベルヌーイの定理で圧力を求められること。], back: [#box[第25巻第3節]のコーシー-リーマンの関係式])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$Phi = phi + upright(i) psi$は正則なので、$phi$と$psi$はコーシー-リーマンの関係式を満たし、$phi$は平面のラプラス方程式$partial^2 phi slash partial x^2 + partial^2 phi slash partial y^2 = 0$を満たします（#box[第25巻第4節]）。速度$bold(v) = nabla phi$は勾配なので、回転が0で渦がありません。発散は$nabla dot nabla phi = nabla^2 phi = 0$なので、流体は縮みません。つまり$phi$は、ステップ1の2~つの条件を満たす速度ポテンシャルで、速度は$dif Phi slash upright(d) z = v_x - upright(i) v_y$から求まります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　ベルヌーイの定理から$p = p_infinity + rho U^2 slash 2 - rho (2 U sin theta)^2 slash 2$なので、$C_p = 1 - 4 sin^2 theta$です。$C_p = 0$は$sin theta = plus.minus 1 slash 2$で、$theta = plus.minus 30 degree$、#h(1.2pt)$plus.minus 150 degree$の4#sym.wj;点です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　前のよどみ点は$C_p = 1$、真上は$C_p = -3$なので、差は
  $ Delta p = 1/2 rho U^2 times 4 = 2 rho U^2 = 2 times 1.2 times 10^2 "Pa" med = 2.4 times 10^2 "Pa" $
  です。
  ]
]

#answer("s6.2", [6.2], aim: [循環のある円柱のよどみ点を求め、表面の圧力を積分して、揚力$rho U Gamma$を導き、流れの向きの力が0になることを示せること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　よどみ点は$sin theta = -Gamma slash (4 pi a U)$の点です。$Gamma = 2 pi a U$なら$sin theta = -1 slash 2$で、$theta = -30 degree$と$-150 degree$です。$Gamma = 4 pi a U$なら$sin theta = -1$で、2~つのよどみ点が真下（$theta = -90 degree$）で1~つに重なります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$p = p_infinity + rho U^2 slash 2 - rho V^2 slash 2$に$V^2$の3~つの項を入れ、#h(1.2pt)$-sin theta thin a dif theta$をかけて積分します。
  - 定数の項：$integral_0^(2 pi) sin theta dif theta = 0$なので0です。
  - $-2 rho U^2 sin^2 theta$の項：$integral_0^(2 pi) sin^3 theta dif theta = 0$なので0です。
  - $-rho U Gamma sin theta slash (pi a)$の項：

  $ -integral_0^(2 pi) (-(rho U Gamma) / (pi a) sin theta) sin theta thin a dif theta = (rho U Gamma) / pi integral_0^(2 pi) sin^2 theta dif theta = rho U Gamma $
  合わせて$F_y = rho U Gamma$です。

  $F_x$は、3~つの項に$-cos theta thin a dif theta$をかけて積分します。定数の項は$integral_0^(2 pi) cos theta dif theta = 0$で0です。ほかの2~つの項も
  $ integral_0^(2 pi) sin^2 theta cos theta dif theta = [(sin^3 theta) / 3]_0^(2 pi) = 0, quad integral_0^(2 pi) sin theta cos theta dif theta = [(sin^2 theta) / 2]_0^(2 pi) = 0 $
  なので、$F_x = 0$です。循環があってもなくても（$Gamma = 0$はステップ4）、流れの向きの力は0です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　単位長さあたり$rho U Gamma = 1.2 times 5.0 times 3.0$~#box[N/m] $= 18$~#box[N/m]なので、長さ2.0~mでは36~Nです。
  ]
]

#answer("s6.3", [6.3], aim: [ジューコフスキーの変換で、円の上半分のすぐ外が板の上の面に写ることを確かめ、クッタの条件の揚力で迎え角を見積もれること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$zeta = (a + h) upright(e)^(upright(i) theta)$なら$a^2 slash zeta = (a^2 slash (a + h)) upright(e)^(-upright(i) theta)$なので、$z$の虚部は
  $ op("Im") z = (a + h) sin theta - a^2 / (a + h) sin theta = (h (2 a + h)) / (a + h) sin theta $
  です。$0 < theta < pi$では$sin theta > 0$なので正です。$h -> 0$で$z$は板の上の点$2 a cos theta$に近づくので、円の上半分のすぐ外は、板のすぐ上、つまり上の面に写ります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$dif Phi slash upright(d) zeta = U (upright(e)^(-upright(i) alpha) - a^2 upright(e)^(upright(i) alpha) slash zeta^2) + upright(i) Gamma slash (2 pi zeta)$に$zeta = -a$を入れると
  $ U (upright(e)^(-upright(i) alpha) - upright(e)^(upright(i) alpha)) - upright(i) Gamma / (2 pi a) = -2 upright(i) U sin alpha - 2 upright(i) U sin alpha = -4 upright(i) U sin alpha $
  で、0ではありません。一方、$dif z slash upright(d) zeta = 1 - a^2 slash zeta^2$は$zeta = -a$で0なので、前の縁の速さは無限大です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　機体の重さは$300 times 9.81$~N $approx 2.94 times 10^3$~Nなので、翼の単位長さあたりに必要な揚力は
  $ L = (2.94 times 10^3) / 15 "N/m" med = 196 "N/m" $
  です。
  $ sin alpha = L / (pi rho U^2 c) = 196 / (pi times 1.2 times 25^2 times 1.0) = 0.083 $
  なので、$alpha approx 4.8 degree$です。
  ]
]
