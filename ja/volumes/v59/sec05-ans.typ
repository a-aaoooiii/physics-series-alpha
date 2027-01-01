#import "/template/physics.typ": *

#ans-chapter([第5節　渦度と循環定理])

#answer("s5.1", [5.1], aim: [いろいろな流れの渦度を成分で計算し、剛体回転と点渦を重ねた流れの円の循環を、渦度の流束と軸の上の渦の強さに分けて、ストークスの定理と結びつけられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　剛体回転では
  $ omega_z = (partial (Omega x)) / (partial x) - (partial (-Omega y)) / (partial y) = 2 Omega $
  で、ほかの成分は0なので$bold(omega) = (0, 0, 2 Omega)$です。ずれる流れでは$omega_z = 0 - partial (gamma y) slash partial y = -gamma$で、$bold(omega) = (0, 0, -gamma)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$v_x = -(A + B slash r^2) y$と$v_y = (A + B slash r^2) x$を微分します。$B slash r^2$を$x$で微分すると$-2 B x slash r^4$に、$y$で微分すると$-2 B y slash r^4$になるので
  $ (partial v_y) / (partial x) = A + B / r^2 - (2 B x^2) / r^4, quad (partial v_x) / (partial y) = -A - B / r^2 + (2 B y^2) / r^4 $
  です。$omega_z = partial v_y slash partial x - partial v_x slash partial y = 2 A + 2 B slash r^2 - 2 B (x^2 + y^2) slash r^4 = 2 A$で、点渦の部分（$B$の項）は渦度を生みません。$v_z = 0$で$v_x$、$v_y$は$z$によらないので、ほかの成分は0です。

  点渦（$A = 0$）では、原点以外で渦度は0です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　円の上の速度は円の接線の向きで、大きさは$(A + B slash r^2) r = A r + B slash r$です。循環は
  $ (A r + B / r) times 2 pi r = 2 A times pi r^2 + 2 pi B $
  です。1~つめの項は、円の中の一様な渦度$2 A$の流束です。2~つめの項$2 pi B$は半径によらず、軸の上に集まった点渦の渦の強さです。

  原点を囲まない閉じた道では、道が囲む面の上で渦度は$2 A$なので、ストークスの定理から、循環は$2 A$に道が囲む面積をかけたものです（点渦だけなら0）。
  ]
]

#set text(size:11.7pt)
#set par(leading:1.5em)
#answer("s5.2", [5.2], aim: [ランキン渦の芯の渦度と循環、中心の圧力の下がりを求め、点渦の流れの速さの変わり方を使えること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　芯の中は剛体回転で、角速度は$Omega = v slash r = Gamma slash (2 pi a^2)$なので、渦度は$omega = 2 Omega = Gamma slash (pi a^2)$です。芯の中では渦度が一定なので、その流束は渦度に断面積を掛けて求められます。
  $ omega pi a^2 = Gamma/(pi a^2) times pi a^2 = Gamma $
  芯の断面を通る渦度の流束は、芯の周囲に沿って求めた循環と一致します。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　芯の外では$v = Gamma slash (2 pi r)$なので
  $ p(infinity) - p(a) = integral_a^infinity rho Gamma^2 / (4 pi^2 r^3) dif r = (rho Gamma^2) / (8 pi^2 a^2) = 1 / 2 rho v_"max"^2 $
  です。芯の中では$v = v_"max" r slash a$なので
  $ p(a) - p(0) = integral_0^a rho (v_"max"^2 r) / a^2 dif r = 1 / 2 rho v_"max"^2 $
  です。合わせると、中心の圧力は遠くより$rho v_"max"^2$低くなります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　点渦の流れでは$v prop 1 slash r$なので、半径を5#sym.wj;分の1にすると速さは5~倍です。半径1.0~cmのところの速さは、0.20~#box[m/s]の5~倍の1.0~#box[m/s]です。
  ]
]

#set text(size:10.5pt)
#set par(leading:1.05em)
#answer("s5.3", [5.3], aim: [ベクトルの恒等式で定常なオイラー方程式を書きかえ、渦のない流れではベルヌーイの定理の値がどの流線でも同じになることを示せること。ケルビンの循環定理の導きをたどり、密度が圧力だけで決まらないときに残る項を求められること。], back: [#box[第3節]ステップ2のオイラー方程式と#box[第4節]ステップ2のベルヌーイの定理])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$x$#sym.wj;成分は
  $ (partial) / (partial x) (v^2 / 2) - (v_y omega_z - v_z omega_y) = v_x (partial v_x) / (partial x) + v_y (partial v_y) / (partial x) + v_z (partial v_z) / (partial x) - v_y ((partial v_y) / (partial x) - (partial v_x) / (partial y)) + v_z ((partial v_x) / (partial z) - (partial v_z) / (partial x)) $
  で、右辺は$v_x partial v_x slash partial x + v_y partial v_x slash partial y + v_z partial v_x slash partial z = ((bold(v) dot nabla) bold(v))_x$です。$y$、$z$も同じです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　定常なオイラー方程式$(bold(v) dot nabla) bold(v) = -nabla p slash rho - g nabla z$に（1）を入れると
  $ nabla (v^2 / 2) - bold(v) times bold(omega) = -nabla (p / rho + g z) $
  なので、#h(1.2pt)$nabla B = bold(v) times bold(omega)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$bold(omega) = bold(0)$なら、どこでも$nabla B = bold(0)$なので、$B$は空間全体で同じ値です。渦のある流れでも、$bold(v) times bold(omega)$は$bold(v)$に垂直なので、流線に沿っては$B$が変わりません。これが#box[ベルヌーイの定理]です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　ステップ4と同じく$dif Gamma slash upright(d) t = integral.cont_C (upright(D) bold(v) slash upright(D) t) dot dif bold(r)$で、オイラー方程式の$-nabla Phi$の項は勾配なので、1~周の積分が0です。ところが$rho$が$p$だけで決まらないと、$(1 slash rho) nabla p$は1~つの関数の勾配に書けず
  $ (dif Gamma) / (dif t) = -integral.cont_C 1 / rho nabla p dot dif bold(r) = -integral.cont_C (dif p) / rho $
  が残ります。海風のように、同じ高さで陸の上の空気が海の上より軽いと、この積分は0でなくなり、循環が生まれます。
  ]
]
