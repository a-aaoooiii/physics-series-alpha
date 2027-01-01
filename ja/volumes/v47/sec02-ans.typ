#import "/template/physics.typ": *

#ans-chapter([第2節　計量テンソル])

#answer("s2.1", [2.1], aim: [球座標と斜めの座標の計量を求め、長さと角度を計量から計算できること。], back: [#study-ref("qin2")[入口テスト2]の球座標、#box[第2節]ステップ3の斜めの座標])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$x = r sin theta cos phi$、$y = r sin theta sin phi$、$z = r cos theta$を微分すると
  $ dif x = sin theta cos phi dif r + r cos theta cos phi dif theta - r sin theta sin phi dif phi $
  $ dif y = sin theta sin phi dif r + r cos theta sin phi dif theta + r sin theta cos phi dif phi $
  $ dif z = cos theta dif r - r sin theta dif theta $
  です。2~乗して足すと、各項の係数は
  $ dif r^2 : sin^2 theta (cos^2 phi + sin^2 phi) + cos^2 theta = 1 $
  $ dif theta^2 : r^2 cos^2 theta + r^2 sin^2 theta = r^2, quad dif phi^2 : r^2 sin^2 theta (sin^2 phi + cos^2 phi) = r^2 sin^2 theta $
  です。$dif r dif theta$の係数は$2 r sin theta cos theta - 2 r cos theta sin theta = 0$で、$dif r dif phi$と$dif theta dif phi$の係数も、$cos phi sin phi$の項が打ち消し合って0です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　球面の上では$r = a$で一定、緯線の上では$theta = theta_0$も一定なので、$dif s = a sin theta_0 dif phi$です。$phi$について0から$2 pi$まで積分すると、長さは$2 pi a sin theta_0$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　2~つの単位の変位を$U^i = (1, 0)$、$V^i = (0, 1)$とします。内積は$g_(i j) U^i V^j = g_(1 2) = cos alpha$で、長さはどちらも$sqrt(g_(1 1)) = sqrt(g_(2 2)) = 1$です。なす角は$cos Theta = cos alpha$から$Theta = alpha$です。
  ]
]

#answer("s2.2", [2.2], aim: [添字を下げた量の変わり方を示し、極座標と斜めの座標で、反変成分・共変成分・長さを計算できること。], back: [#box[第2節]ステップ4の逆行列、#study-ref("read-2")[解説例「極座標の勾配」]])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　変わり方の式を入れると
  $ g'_(i j) V'^j = (partial x^k) / (partial x'^i) (partial x^l) / (partial x'^j) g_(k l) (partial x'^j) / (partial x^m) V^m = (partial x^k) / (partial x'^i) g_(k l) delta^l_m V^m = (partial x^k) / (partial x'^i) V_k $
  です。途中で$j$について先に足すと、座標変換とその逆変換の積が現れます。
  $ frac(partial x^l,partial x'^j) frac(partial x'^j,partial x^m)=delta^l_m $
  残るのは下の添字$i$に対する変換だけです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　長さの2~乗は$g_(r r) (V^r)^2 + g_(phi phi) (V^phi)^2 = 9 + r^2 times 16 slash r^2 = 25$なので、長さは5です。共変成分は$V_r = g_(r r) V^r = 3$、$V_phi = g_(phi phi) V^phi = r^2 times 4 slash r = 4 r$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$g_(1 1) = g_(2 2) = 1$、$g_(1 2) = 1 slash 2$なので、$V_1 = 1 + 1 slash 2 = 3 slash 2$、$V_2 = 3 slash 2$です。長さの2~乗は$V_i V^i = 3$で、長さは$sqrt(3)$です。逆行列は
  $ g^(i j) = 1 / (sin^2 alpha) mat(1, -cos alpha; -cos alpha, 1) = 4 / 3 mat(1, -1 slash 2; -1 slash 2, 1) $
  で、$g^(1 j) V_j = (4 slash 3)(3 slash 2 - 3 slash 4) = 1$、$g^(2 j) V_j = 1$と、反変成分に戻ります。
  ]
]

#answer("s2.3", [2.3], aim: [回る座標の計量を導き、止まっている時計の遅れと光円柱の大きさを、数で見積もれること。], back: [#box[第29巻]#sym.wj;#box[第6節]の固有時、#box[第2節]ステップ5の回る座標])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　円筒座標の慣性系の線要素は
  $ dif s^2 = -c^2 dif t^2 + dif r^2 + r^2 dif phi^2 + dif z^2 $
  です。$dif phi = upright(d) phi' + Omega dif t$を入れると、$r^2 dif phi^2 = r^2 dif phi'^2 + 2 Omega r^2 dif phi' dif t + Omega^2 r^2 dif t^2$なので
  $ dif s^2 = -(c^2 - Omega^2 r^2) dif t^2 + 2 Omega r^2 dif phi' dif t + dif r^2 + r^2 dif phi'^2 + dif z^2 $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　赤道の速さは$v = Omega r = 7.29 times 10^(-5) times 6.38 times 10^6 approx 465$~#box[m/s]です。時計の進み方は$sqrt(1 - v^2 slash c^2) approx 1 - v^2 slash (2 c^2)$~倍なので、1~日の遅れは
  $ (v^2) / (2 c^2) times 8.64 times 10^4 "s" = (465^2) / (2 times (3.00 times 10^8)^2) times 8.64 times 10^4 "s" approx 1.0 times 10^(-7) "s" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　角速度は$Omega = 2 pi slash (0.034 "s") approx 185$~#box[rad/s]です。光円柱の半径は
  $ c / Omega = (3.00 times 10^8) / 185 "m" approx 1.6 times 10^6 "m" $
  で、約1600~kmです。
  ]
]
