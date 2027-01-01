#import "/template/physics.typ": *

#ans-chapter([第6節　重力波])

#answer("s6.1", [6.1], aim: [平面波が真空の方程式を満たすこととTTゲージの形を成分で確かめ、残ったゲージの自由で見かけの成分を消せること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$h_(mu nu)$は$t - z$だけの関数です。$t$で2~回微分すると$-omega^2 A_(mu nu) cos(omega (t - z))$、$z$で2~回微分しても（#h(1.2pt)$-1$が2~回かかるので）同じ$-omega^2 A_(mu nu) cos(omega (t - z))$で、$x$、$y$では0なので
  $ square h_(mu nu) = (partial_z^2 - partial_t^2) h_(mu nu) = -omega^2 A_(mu nu) cos(dots.c) + omega^2 A_(mu nu) cos(dots.c) = 0 $
  です。$A_(mu nu)$がどんな定数でも成り立ちます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　トレースは$eta^(mu nu) h_(mu nu) = h_(x x) + h_(y y) = h_+ - h_+ = 0$です。#h(1.2pt)$partial^mu h_(mu nu)$で0でない項は$mu = x$、$y$だけで、$h$は$x$、$y$によらないので、#h(1.2pt)$partial^mu h_(mu nu) = partial_x h_(x nu) + partial_y h_(y nu) = 0$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　この振幅は、ローレンツゲージの条件$A_(0 nu) + A_(3 nu) = 0$を満たします。ステップ3の選び方は、$B_1 = B_2 = 0$と、$B_0 - B_3 = -a$、$B_0 + B_3 = 0$から$B_0 = -a slash 2$、$B_3 = a slash 2$です。このとき$A'_(0 0) = a + B_0 - B_3 = 0$、$A'_(1 1) = A'_(2 2) = B_0 + B_3 = 0$、$A'_(1 2) = 0$で、ゲージの条件から$A'_(3 nu) = -A'_(0 nu) = 0$です。すべて0なので、座標の取りかえだけでできた見かけの波です。
  ]
]

#answer("s6.2", [6.2], aim: [計量から任意の向きの距離の変化を導き、2~つの偏りの向きと、相対的な加速度の式を確かめられること。], back: [#box[第48巻]#sym.wj;#box[第5節]の潮汐力と曲率])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　原点から角$theta$の向きの線は$x = s cos theta$、$y = s sin theta$（$0 <= s <= L_0$）なので、$dif x = cos theta dif s$、$dif y = sin theta dif s$です。
  $ g_(i j) dif x^i dif x^j = ((1 + h_+) cos^2 theta + 2 h_times sin theta cos theta + (1 - h_+) sin^2 theta) dif s^2 $
  $ = (1 + h_+ cos 2 theta + h_times sin 2 theta) dif s^2 $
  です（$cos^2 theta - sin^2 theta = cos 2 theta$、$2 sin theta cos theta = sin 2 theta$）。平方根を$s$について足すと、定理の式になります。
  $ L = L_0 sqrt(1 + h_+ cos 2 theta + h_times sin 2 theta) approx L_0 (1 + (h_+ cos 2 theta + h_times sin 2 theta) / 2) $
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$times$の偏りでは$Delta L slash L_0 = (h_times slash 2) sin 2 theta$です。$h_times > 0$の瞬間には、$theta = 45 degree$（と$225 degree$）の向きがいちばんのび、$theta = 135 degree$（と$315 degree$）の向きがいちばん縮み、輪は$45 degree$の向きに長い楕円です（図6.1）。$h_times < 0$の瞬間には、のびる向きと縮む向きが入れかわります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$xi^x = L_0 (1 + h_+ slash 2)$を2~回微分すると、$upright(d)^2 xi^x slash upright(d) t^2 = (L_0 slash 2) dot.double(h)_+$です。右辺は、$xi^y = 0$なので
  $ 1 / 2 dot.double(h)_(x x) xi^x = 1 / 2 dot.double(h)_+ L_0 (1 + h_+ / 2) approx L_0 / 2 dot.double(h)_+ $
  で（$h$の1~次）、一致します。
  ]
]

#answer("s6.3", [6.3], aim: [重力波による距離の変化と波長の大きさを見積もり、検出器の中で$h$を一定とみてよい理由を説明できること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　波に垂直な線の上では$h$は場所によらない（$t - z$だけの関数）ので、長い距離でも$Delta L = (h slash 2) L = 0.5 times 10^(-21) times 3.84 times 10^8 approx 1.9 times 10^(-13)$~mです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　重力波は光の速さで進むので、$lambda = c slash f = 3.0 times 10^8 slash 100 = 3.0 times 10^6$~m、つまり3000~kmです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　4~kmは波長3000~kmよりずっと短いので、腕がどの向きでも、検出器の端から端までで、波の位相は$2 pi times 4 slash 3000 approx 0.008$~radしか変わりません。同じ瞬間には、検出器のどこでも$h$はほぼ同じ値です。光が腕を通る時間（約$1.3 times 10^(-5)$~s）も、重力波の周期（0.01~s）よりずっと短いので、そのあいだも$h$はほぼ一定です。
  ]
]
