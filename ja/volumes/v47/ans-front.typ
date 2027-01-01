#import "/template/physics.typ": *

#ans-chapter([入口テストの解答])

#answer("in1", [1], kind: [入口テスト], aim: [極座標のヤコビアン、連鎖律、面要素を使えること。], back: [#box[第4巻]#sym.wj;#box[第7節]（多変数の連鎖律）、#box[第5巻]#sym.wj;#box[第6節]（極座標）、#box[第5巻]#sym.wj;#box[第7節]（ヤコビアン）。この巻では#box[第1・2・4〜6節]で使います。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　偏微分を並べると
  $ det mat(partial x slash partial r, partial x slash partial phi; partial y slash partial r, partial y slash partial phi) = det mat(cos phi, -r sin phi; sin phi, r cos phi) = r cos^2 phi + r sin^2 phi = r $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$r$、$phi$で書くと$f = r^2 (cos^2 phi - sin^2 phi) = r^2 cos 2 phi$なので、#h(1.2pt)$partial f slash partial phi = -2 r^2 sin 2 phi$です。連鎖律では、#h(1.2pt)$partial x slash partial phi = -r sin phi$、#h(1.2pt)$partial y slash partial phi = r cos phi$、#h(1.2pt)$partial f slash partial x = 2 x$、#h(1.2pt)$partial f slash partial y = -2 y$から
  $ (partial f) / (partial phi) = (-r sin phi)(2 r cos phi) + (r cos phi)(-2 r sin phi) = -4 r^2 sin phi cos phi = -2 r^2 sin 2 phi $
  で、一致します。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　面要素は$r dif r dif phi$なので
  $ integral_0^(2 pi) integral_0^R r dif r dif phi = R^2 / 2 times 2 pi = pi R^2 $
  です。
  ]
]

#answer("in2", [2], kind: [入口テスト], aim: [球座標の線要素、発散、面要素を使えること。], back: [#box[第5巻]#sym.wj;#box[第7節]（球座標）、#box[第15巻]#sym.wj;#box[第5節]（面要素）、#box[第16巻]#sym.wj;#box[第5節]（曲線座標の勾配と発散、スケール因子）。この巻では#box[第2・3・5節]で使います。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$r$だけを$dif r$変えると長さ$dif r$、$theta$だけを変えると半径$r$の円の上で$r dif theta$、$phi$だけを変えると半径$r sin theta$の円の上で$r sin theta dif phi$動きます。3~つの向きは直交するので
  $ dif s^2 = upright(d) r^2 + r^2 dif theta^2 + r^2 sin^2 theta dif phi^2 $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　球座標の発散の式で、$r$の成分だけが$A_r = 1 slash r^2$なので
  $ nabla dot bold(A) = 1 / r^2 partial_r (r^2 times 1 / r^2) = 1 / r^2 partial_r 1 = 0 $
  です（$r > 0$）。原点では場を定義していません。半径の違う2つの球面に挟まれた部分を考えると、どちらの球面でも外向きの流束は$4 pi r^2 times (1 slash r^2)=4 pi$です。外側から出る量と内側から入る量は等しくなります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　球面の上では$r = a$で、面要素は$a^2 sin theta dif theta dif phi$なので
  $ integral_0^(2 pi) integral_0^pi a^2 sin theta dif theta dif phi = a^2 times 2 times 2 pi = 4 pi a^2 $
  です。
  ]
]

#answer("in3", [3], kind: [入口テスト], aim: [オイラー-ラグランジュ方程式を書き、座標を含まない$L$から保存量を出せること。], back: [#box[第12巻]#sym.wj;#box[第3節]（オイラー-ラグランジュ方程式）。この巻では#box[第6節]で使います。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$partial L slash partial dot(x) = dot(x)$、#h(1.2pt)$partial L slash partial x = 0$なので$dot.double(x) = 0$、同じく$dot.double(y) = 0$です。1回積分すると速度の両成分は定数$v_x,v_y$です。さらに積分すると
  $ x=x_0+v_x t, quad y=y_0+v_y t $
  です。変位は常に$(v_x,v_y)$の定数倍で、速さは$sqrt(v_x^2+v_y^2)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$L$は$phi$を含まないので$partial L slash partial phi = 0$で、$phi$の方程式は
  $ dif / (dif t) (partial L) / (partial dot(phi)) = upright(d) / (dif t) (r^2 dot(phi)) = 0 $
  です。$r^2 dot(phi)$は一定です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$x$をパラメーターにして$L = sqrt(1 + y'^2)$とすると、$L$は$y$を含まないので
  $ dif / (dif x) (y') / sqrt(1 + y'^2) = 0 $
  です。左辺をもう1段計算すると
  $ frac(y'',sqrt(1+y'^2))-frac(y'^2 y'',(1+y'^2)^(3 slash 2))=frac(y'',(1+y'^2)^(3 slash 2)) $
  です。分母は正なので$y''=0$です。傾きは一定で、両端を結ぶ直線になります。
  ]
]

#answer("in4", [4], kind: [入口テスト], aim: [ミンコフスキー計量で添字を下げ、2~階のテンソルの対角和とローレンツ変換の不変量を確かめられること。], back: [#box[第13巻]#sym.wj;#box[第7節]（2~階のテンソル）、#box[第29巻]#sym.wj;#box[第3節]（ローレンツ変換）、#box[第29巻]#sym.wj;#box[第6節]（ミンコフスキー計量）、#box[第30巻]#sym.wj;#box[第1節]（4~元テンソル、添字の上げ下げ）。この巻では#box[第1・2節]で使います。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$eta$は対角なので、$A_0 = -A^0$、$A_1 = A^1$、$A_2 = A^2$、$A_3 = A^3$です。
  $ A_mu A^mu = -(A^0)^2 + (A^1)^2 + (A^2)^2 + (A^3)^2 $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$T'_(i i) = R_(i k) R_(i l) T_(k l)$で、$R_(i k) R_(i l) = (R^upright(T) R)_(k l) = delta_(k l)$なので、$T'_(i i) = delta_(k l) T_(k l) = T_(k k)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　2つの平方を別々に展開します。
  $ -(x'^0)^2=gamma^2 (-(x^0)^2+2 beta x^0 x^1-beta^2 (x^1)^2) $
  $ (x'^1)^2=gamma^2 ((x^1)^2-2 beta x^0 x^1+beta^2 (x^0)^2) $
  足すと、$x^0 x^1$の項が打ち消し合って
  $ -(x'^0)^2 + (x'^1)^2 = gamma^2 (1 - beta^2)(-(x^0)^2 + (x^1)^2) $
  です。$gamma^2 = 1 slash (1 - beta^2)$なので、#h(1.2pt)$-(x^0)^2 + (x^1)^2$に等しくなります。
  ]
]

#answer("in5", [5], kind: [入口テスト], aim: [1変数と2変数のテイラー展開と、ガウスの定理を使えること。], back: [#box[第2巻]#sym.wj;#box[第4節]（テイラー展開）、#box[第13巻]#sym.wj;#box[第4節]（多変数のテイラー展開）、#box[第15巻]#sym.wj;#box[第4節]（ガウスの定理）。この巻では#box[第3・5・7・8節]で使います。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$sin x = x - x^3 slash 6 + dots.c$なので
  $ sin 0.1 approx 0.1 - 0.001 / 6 approx 0.099833 $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　原点で$f = 1$、1~階微分は$-sin x cos y$、#h(1.2pt)$-cos x sin y$でどちらも0です。2~階微分は$partial_x^2 f = -1$、#h(1.2pt)$partial_y^2 f = -1$、#h(1.2pt)$partial_x partial_y f = sin x sin y = 0$なので
  $ cos x cos y = 1 - (x^2 + y^2) / 2 + dots.c $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$nabla dot bold(r) = 3$なので、ガウスの定理から、流束は
  $ integral 3 dif V = 3 times 4 / 3 pi R^3 = 4 pi R^3 $
  です。球面の上で$bold(r) dot hat(bold(n)) = R$なので、$R times 4 pi R^2$と直接計算しても同じです。
  ]
]
