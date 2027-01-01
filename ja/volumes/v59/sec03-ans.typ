#import "/template/physics.typ": *

#ans-chapter([第3節　完全流体の運動方程式])

#answer("s3.1", [3.1], aim: [剛体回転の流れの加速度を$(bold(v) dot nabla) bold(v)$で計算し、オイラー方程式から圧力と水面の形を求め、体積の保存から水面の下がりを見積もれること。], back: [#box[第1節]ステップ4の加速度と#box[第5巻第6節]の極座標での面積積分])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$nabla dot bold(v) = partial (-Omega y) slash partial x + partial (Omega x) slash partial y = 0$です。成分ごとに
  $ ((bold(v) dot nabla) bold(v))_x = v_x (partial v_x) / (partial x) + v_y (partial v_x) / (partial y) = (-Omega y) times 0 + (Omega x)(-Omega) = -Omega^2 x $
  で、同じように$((bold(v) dot nabla) bold(v))_y = (-Omega y)(Omega) + (Omega x) times 0 = -Omega^2 y$、$z$#sym.wj;成分は0です。軸へ向かう大きさ$Omega^2 r$の加速度で、等速円運動と同じです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　流れは定常なので、オイラー方程式は$rho (-Omega^2 x, -Omega^2 y, 0) = -nabla p + (0, 0, -rho g)$です。したがって
  $ (partial p) / (partial x) = rho Omega^2 x, quad (partial p) / (partial y) = rho Omega^2 y, quad (partial p) / (partial z) = -rho g $
  で、これを満たすのは$p = p_0 + rho Omega^2 (x^2 + y^2) slash 2 - rho g z$です。各方向に偏微分すると、もとの式に戻ります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　中心の水面の高さを$z_0$とすると、水面$z = z_0 + Omega^2 r^2 slash (2 g)$の下の水の体積は、$r$で積分して$pi R^2 (z_0 + Omega^2 R^2 slash (4 g))$です。これが回す前の$pi R^2 H$と等しいので、中心の水面は$Omega^2 R^2 slash (4 g) = 6.0^2 times 0.15^2 slash (4 times 9.81)$~m $approx 0.021$~m、約2.1~cm下がります。
  ]
]

#answer("s3.2", [3.2], aim: [加速する容器の中の水の圧力の勾配をオイラー方程式から求め、水面の傾きを等圧面として求められること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　車の進む向きを$x$、鉛直上向きを$z$とします。水の粒子の加速度は$(a, 0, 0)$なので
  $ rho a = -(partial p) / (partial x), quad 0 = -(partial p) / (partial z) - rho g $
  で、#h(1.2pt)$nabla p = (-rho a, 0, -rho g)$です。前ほど圧力が低くなります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　水面は気圧と同じ圧力の等圧面です。水面に沿って動くときの圧力の変化は
  $ dif p = -rho a dif x - rho g dif z = 0 $
  なので、$dif z slash upright(d) x = -a slash g$です。水面は前へ行くほど下がり、水平からの傾きは$tan theta = a slash g$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$tan theta = 2.0 slash 9.81 approx 0.204$なので$theta approx 11.5 degree$です。高さの差は$4.0 times 0.204$~m $approx 0.82$~mで、後ろのほうが高くなります。
  ]
]

#answer("s3.3", [3.3], aim: [定常な流れの圧力をオイラー方程式から求め、速さの大きいところほど圧力が低いことを確かめられること。], back: [#box[第1節]ステップ4の物質微分による加速度])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　#box[第1節]のとおり$(bold(v) dot nabla) bold(v) = (k^2 x, k^2 y, 0)$なので、オイラー方程式は$rho k^2 (x, y, 0) = -nabla p$です。
  $ (partial p) / (partial x) = -rho k^2 x, quad (partial p) / (partial y) = -rho k^2 y $
  を満たし、原点で$p_0$になるのは$p = p_0 - rho k^2 (x^2 + y^2) slash 2$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　圧力がいちばん高いのは原点（よどみ点）です。速さの2#sym.wj;乗は$abs(bold(v))^2 = k^2 (x^2 + y^2)$なので、$p + rho abs(bold(v))^2 slash 2 = p_0$がどこでも成り立ち、速さが0のよどみ点で圧力がいちばん高く、速いところほど低くなっています（#box[第4節]のベルヌーイの定理の例です）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$rho k^2 r^2 slash 2 = 1.0 times 10^3 times 2.0^2 times 0.50^2 slash 2$~Pa $= 500$~Paだけ低くなります。
  ]
]

#answer("s3.4", [3.4], aim: [オイラー方程式を成分で導き、式の数と壁での条件を説明できること。], back: [#box[第1節]ステップ5の連続の式と#box[第2節]ステップ5の応力の発散])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$sigma_(x x) = -p$、$sigma_(x y) = sigma_(x z) = 0$なので、#h(1.2pt)$sum_j partial sigma_(x j) slash partial x_j = partial (-p) slash partial x + 0 + 0 = -partial p slash partial x$です。粒子の運動方程式$rho dif V thin upright(D) v_x slash upright(D) t = -(partial p slash partial x) dif V + rho g_x dif V$を$dif V$でわり、#box[成分で書くと]
  $ rho ((partial v_x) / (partial t) + v_x (partial v_x) / (partial x) + v_y (partial v_x) / (partial y) + v_z (partial v_x) / (partial z)) = -(partial p) / (partial x) + rho g_x $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　粒子ごとの密度が変わらないことを表す$upright(D) rho slash upright(D) t = 0$を加えます。未知の量は$bold(v)$の3~つと$p$、$rho$、式はオイラー方程式の3~つと$nabla dot bold(v) = 0$、$upright(D) rho slash upright(D) t = 0$で、どちらも5~つです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　壁の上（$y = 0$）では$bold(v) dot hat(bold(n)) = v_y = k y = 0$なので、流れは壁をつきぬけず、条件を満たします。壁に沿った速さ$k abs(x)$は0ではありませんが、完全流体ではかまいません（本当の流体では、壁のすぐ近くで0になります）。
  ]
]
