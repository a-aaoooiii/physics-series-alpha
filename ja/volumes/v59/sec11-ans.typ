#import "/template/physics.typ": *

#ans-chapter([第11節　弾性体])

#answer("s11.1", [11.1], aim: [変位の勾配をひずみと回転に分け、それぞれが表す変形を読み取れること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　0でない勾配は$partial u_x slash partial x = alpha$だけなので、$epsilon_(x x) = alpha$で、ほかの$epsilon_(i j)$と$omega_(i j)$は0です。$x$の向きにもとの長さの$alpha$~倍だけ伸び、体積も$sum_k epsilon_(k k) = alpha$の割合で増えます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　0でない勾配は$partial u_x slash partial y = gamma$だけなので、$epsilon_(x y) = epsilon_(y x) = gamma slash 2$、$omega_(x y) = gamma slash 2$、$omega_(y x) = -gamma slash 2$です。直角が$gamma$だけ小さくなるずれ（$2 epsilon_(x y) = gamma$）に、時計回りに角$gamma slash 2$の回転が重なったものです。体積は変わりません（#h(1.2pt)$sum_k epsilon_(k k) = 0$）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$partial u_x slash partial y = -theta$、#h(1.2pt)$partial u_y slash partial x = theta$なので、$epsilon_(x y) = (-theta + theta) slash 2 = 0$で、ひずみはすべて0です。$omega_(y x) = theta$で、$z$#sym.wj;軸のまわりに反時計回りに小さな角$theta$だけ回る、変形のない回転です。
  ]
]

#answer("s11.2", [11.2], aim: [ラメの定数からヤング率・ポアソン比・剛性率・体積弾性率を導き、数値で使えること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$epsilon_(y y) = -lambda epsilon_(x x) slash (2 (lambda + mu))$なので、#h(1.2pt)$sum_k epsilon_(k k) = epsilon_(x x) + 2 epsilon_(y y) = mu epsilon_(x x) slash (lambda + mu)$です。
  $ sigma_(x x) = lambda (mu epsilon_(x x)) / (lambda + mu) + 2 mu epsilon_(x x) = (mu (3 lambda + 2 mu)) / (lambda + mu) epsilon_(x x) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$1 + nu_"P" = (3 lambda + 2 mu) slash (2 (lambda + mu))$なので、$E slash (2 (1 + nu_"P")) = mu$です。$1 - 2 nu_"P" = mu slash (lambda + mu)$なので
  $ E / (3 (1 - 2 nu_"P")) = (3 lambda + 2 mu) / 3 = lambda + (2 mu) / 3 = K $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　体積弾性率は$K = 2.0 times 10^(11) slash (3 times 0.42)$~Pa $approx 1.6 times 10^(11)$~Paです。体積の変化の割合は$-p slash K = -1.0 times 10^8 slash (1.6 times 10^(11)) approx -6.3 times 10^(-4)$です。
  ]
]

#answer("s11.3", [11.3], aim: [つり合いの式に変形の条件を加えて力を決め、曲げの硬さの式を使えること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　柱の力を左から$F_1$、$F_2$、$F_3$とします。力のつり合いは$F_1 + F_2 + F_3 = P$、左端のまわりのモーメントのつり合いは$F_2 L slash 2 + F_3 L = P L slash 4$です。板はまっすぐなので、真ん中の柱の縮みは両端の縮みの平均で、力も$F_2 = (F_1 + F_3) slash 2$です。3~つの式から
  $ F_1 = (7 P) / 12, quad F_2 = P / 3, quad F_3 = P / 12 $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$I = w h^3 slash 12$の$h$は曲げる向きの厚さなので、立てた向き（$w = 1.0$~mm、$h = 30$~mm）と平らな向き（$w = 30$~mm、$h = 1.0$~mm）の比は
  $ (1.0 times 30^3) / (30 times 1.0^3) = 900 $
  です。立てた向きのほうが900~倍曲げにくくなります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　左の部分の伸び$T_1 (L slash 2) slash (E A)$と右の部分の縮み$C_2 (L slash 2) slash (2 E A)$が等しいので、$C_2 = 2 T_1$です。$T_1 + C_2 = P$から$T_1 = P slash 3$、$C_2 = 2 P slash 3$で、太くて縮みにくい右の部分の壁が2~倍の力を受けます。
  ]
]
