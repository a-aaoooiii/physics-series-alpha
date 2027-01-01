#import "/template/physics.typ": *

#ans-chapter([第6節　回転群の既約表現])

#answer("s6.1", [6.1], aim: [回転の群の既約表現の指標を等比級数から導き、$2 pi$の回転での値と、同じ角の回転が同じ類に入ることを確かめられること。], back: [#box[第2巻]#sym.wj;#box[第5節]の等比級数、#box[第5節]ステップ7のスピンの回転])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　まず$alpha$が$2 pi$の整数倍でない場合を考えます。$q=ee^(-ii alpha)$とおき、半整数の$m$についても$q^m$は$ee^(-ii m alpha)$を表すと決めます。和は$q^(-j) + q^(-j + 1) + dots.c + q^j$で、項は$2 j + 1$~個です。等比級数の和の式から
  $ sum_(m = -j)^j q^m = q^(-j) (1 - q^(2 j + 1)) / (1 - q) = (q^(-j) - q^(j + 1)) / (1 - q) $
  です。分母と分子に$q^(-1 slash 2)$をかけると、分母は$q^(-1 slash 2) - q^(1 slash 2) = ee^(ii alpha slash 2) - ee^(-ii alpha slash 2) = 2 ii sin(alpha slash 2)$、分子は$q^(-(j + 1 slash 2)) - q^(j + 1 slash 2) = 2 ii sin((2 j + 1) alpha slash 2)$なので、比は$sin((2 j + 1) alpha slash 2) slash sin(alpha slash 2)$です。$alpha$が$2 pi$の整数倍のときは、もとの有限和の値を使います。分数の極限も、有限和の連続性から同じ値になります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$chi_j (2 pi) = sum_m ee^(-ii 2 pi m)$で、$j = 1$では$m$が整数なので各項が1で、$chi_1 (2 pi) = 3$です。$j = 3 slash 2$では$m$が半整数なので各項が$-1$で、$chi_(3 slash 2) (2 pi) = -4$です。$2 pi$の回転はSO(3)では何もしない回転ですが、SU(2)では$-I$です。半整数の$j$の表現では、それが$-I$のまま表されます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$R_y (90 degree)$は、1~行めが$(0, 0, 1)$、2~行めが$(0, 1, 0)$、3~行めが$(-1, 0, 0)$の行列で、$bold(e)_z$を$bold(e)_x$に移します。$S R_z (alpha) S^(-1)$を計算すると、1~行めが$(1, 0, 0)$、2~行めが$(0, cos alpha, -sin alpha)$、3~行めが$(0, sin alpha, cos alpha)$で、$R_x (alpha)$です。$z$#sym.wj;軸のまわりの回転を、$z$#sym.wj;軸を$x$#sym.wj;軸へ向ける回転ではさむと、$x$#sym.wj;軸のまわりの同じ角の回転になります。
  ]
]

#answer("s6.2", [6.2], aim: [角運動量の合成の規則を、指標の積と和の式として確かめ、積の状態がそのままでは既約表現でないことを、ステップ2の議論で説明できること。], back: [#study-ref("qin4")[入口テスト4]の角運動量の合成])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　左辺は
  $ chi_1 chi_(1 slash 2) = (1 + 2 cos alpha) times 2 cos(alpha / 2) = 2 cos(alpha / 2) + 4 cos alpha cos(alpha / 2) $
  です。積和の公式$2 cos A cos B = cos(A + B) + cos(A - B)$を第2項に使うと、全体は
  $ 2 cos(alpha / 2) + 2 cos((3 alpha) / 2) + 2 cos(alpha / 2) = 2 cos((3 alpha) / 2) + 4 cos(alpha / 2) $
  です。一方、$chi_(3 slash 2) = 2 cos(3 alpha slash 2) + 2 cos(alpha slash 2)$、$chi_(1 slash 2) = 2 cos(alpha slash 2)$で、和は同じです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$chi_1^2 = 1 + 4 cos alpha + 4 cos^2 alpha = 3 + 4 cos alpha + 2 cos 2 alpha$です（$2 cos^2 alpha = 1 + cos 2 alpha$）。右辺は
  $ chi_0 + chi_1 + chi_2 = 1 + (1 + 2 cos alpha) + (1 + 2 cos alpha + 2 cos 2 alpha) = 3 + 4 cos alpha + 2 cos 2 alpha $
  で、等しくなります。$alpha = 0$とおくと$3^2 = 1 + 3 + 5$で、2~つの$j = 1$の積の状態9~個が、$J = 0$、1、2の$1 + 3 + 5$~個に分かれることを数えた式です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　つくりません。積の状態では、$hat(J)_z$の固有値が$M = 0$の状態が2~つ（#h(1.2pt)$lr(|arrow.t arrow.b chevron.r)$と$lr(|arrow.b arrow.t chevron.r)$#h(1.2pt)）あるので、ステップ2の「$W$の中の$hat(J)_z$の固有状態は$|j, m chevron.r$のどれか」が言えません。実際、1~重項$(lr(|arrow.t arrow.b chevron.r) - lr(|arrow.b arrow.t chevron.r)) slash sqrt(2)$の数倍の集まりは、どの回転でも変わらず、自分の中に移る部分です。4~つの状態は、ステップ5のとおり$chi_0 + chi_1$（1~重項と3~重項）に分かれます。
  ]
]

#answer("s6.3", [6.3], aim: [回転の群の指標を正三角形の群の元に限って既約表現に分け、準位の分かれ方を数え、半整数の$j$では二重群が要る理由を説明できること。], back: [#box[第3節]ステップ7・8の指標の表と分解])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$chi_3 (120 degree) = 1 + 2 (cos 120 degree + cos 240 degree + cos 360 degree) = 1 + 2 (-1 slash 2 - 1 slash 2 + 1) = 1$、$chi_3 (180 degree) = (-1)^3 = -1$なので、指標は$(7, 1, -1)$です。
  $ m_1 = (7 + 2 - 3) / 6 = 1, quad m_2 = (7 + 2 + 3) / 6 = 2, quad m_3 = (14 - 2 + 0) / 6 = 2 $
  で、$Gamma_1 + 2 Gamma_2 + 2 Gamma_3$です。準位は5~つ（縮退の数は1、1、1、2、2）に分かれます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$z$#sym.wj;軸のまわりの回転では、$z$は変わらず、$x$と$y$は混ざります。面の中の軸のまわりの$180 degree$の回転では、$z$の符号が変わります。$z$は回転で1、裏返しで$-1$の$Gamma_2$です。$x$、$y$は#box[第2節]の2~次元の表現と同じように変わるので、2~つで$Gamma_3$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$chi_(1 slash 2) (120 degree) = 2 cos 60 degree = 1$、$chi_(1 slash 2) (180 degree) = 2 cos 90 degree = 0$で、指標を$(2, 1, 0)$とすると、$m_1 = (2 + 2 + 0) slash 6 = 2 slash 3$で整数になりません。SU(2)では、$120 degree$の回転を3~回続けると$360 degree$で$-I$になり、$r^3 = e$という正三角形の群の規則が守られないからです（$r^2$を$240 degree$の回転とすると、$chi_(1 slash 2) (240 degree) = -1$で、$r$と同じ値にもなりません）。$D^(1 slash 2)$を6~つの元に限ったものは、正三角形の群の表現になっていません。
  ]
]
