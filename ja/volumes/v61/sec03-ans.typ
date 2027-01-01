#import "/template/physics.typ": *

#ans-chapter([第3節　リミットサイクル])

#answer("s3.1", [3.1], aim: [$r$の1~次元の力学系に直して、閉じた軌道（円）と原点の安定性を、$f'$の符号と流れの向きから判定できること。], back: [#box[第3節]ステップ1・2の半径の変化])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$f(r) = r (r - 1)(2 - r)$が0になる$r > 0$は$r = 1$と$r = 2$で、$dot(phi) = 1$なので、どちらも円をまわる閉じた軌道です。$r = 1$での$f'$は、$(r - 1)$を微分した項だけが残り、$f'(1) = 1 dot (2 - 1) = 1 > 0$で不安定です。$r = 2$では$(2 - r)$を微分した項だけが残り、$f'(2) = 2 dot (2 - 1) dot (-1) = -2 < 0$で安定です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$r$が小さいと$f(r) approx r dot (-1) dot 2 = -2 r < 0$で、$r$は減ります。原点は安定です（$phi$が回るので、安定な渦状点）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$0 < r < 1$では$f < 0$なので、$r(0) = 0.5$からは回りながら原点に近づきます。$1 < r < 2$では$f > 0$なので、$r(0) = 1.5$からは回りながら円$r = 2$に近づきます。不安定な円$r = 1$が、2~つの行き先の境目です。
  ]
]

#set text(size:11pt)
#set par(leading:1.2em)
#answer("s3.2", [3.2], aim: [ファン・デル・ポール振動子と同じ考え方（原点の安定性、1~周のエネルギーの収支）を、別の式に使えること。], back: [#box[第3節]ステップ3・4のエネルギー収支])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$v = dot(x)$として$dot(x) = v$、$dot(v) = mu (v - v^3 slash 3) - x$です。原点のヤコビ行列は、1#sym.wj;行目$(0, 1)$、2#sym.wj;行目$(-1, mu)$で、$tau = mu$、$Delta = 1$です。$0 < mu < 2$では$tau^2 - 4 Delta = mu^2 - 4 < 0$、$tau > 0$なので、不安定な渦状点です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$dif E slash upright(d) t = dot(x) (dot.double(x) + x) = mu (dot(x)^2 - dot(x)^4 slash 3)$です。$dot(x) approx -A sin t$とすると、$chevron.l sin^2 t chevron.r = 1 slash 2$、$chevron.l sin^4 t chevron.r = 3 slash 8$（与えられた式で$cos$の項はならすと0）なので
  $ chevron.l (dif E) / (dif t) chevron.r = mu (A^2 / 2 - 1 / 3 dot (3 A^4) / 8) = (mu A^2) / 2 (1 - A^2 / 4) $
  です。$A < 2$で正、$A > 2$で負なので、振幅は$A = 2$に近づきます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　式を時間で微分すると
  $ dot.triple(x) - mu (1 - dot(x)^2) dot.double(x) + dot(x) = 0 $
  です（$dif (dot(x) - dot(x)^3 slash 3) slash upright(d) t = (1 - dot(x)^2) dot.double(x)$）。$y = dot(x)$とおくと$dot.double(y) - mu (1 - y^2) dot(y) + y = 0$で、ファン・デル・ポール振動子の式です。
  ]
]

#set text(size:10.5pt)
#set par(leading:1.05em)
#answer("s3.3", [3.3], aim: [軌道を閉じこめる円環を見つけ、ポアンカレ-ベンディクソンの定理から閉じた軌道があることを示せること。平面ではカオスが起こらない理由を説明できること。], back: [#box[第3節]ステップ7・8の閉じた軌道の条件])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$q = x^2 + 2 y^2$とおくと
  $ x dot(x) + y dot(y) = x^2 - x y - x^2 q + x y + y^2 - y^2 q = r^2 (1 - q) $
  です。$q = r^2 (cos^2 phi + 2 sin^2 phi) = r^2 (1 + sin^2 phi)$なので、$r dot(r) = r^2 (1 - r^2 (1 + sin^2 phi))$を$r$で割って、示す式が得られます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$0 <= sin^2 phi <= 1$です。$r = 1 slash 2$では、$1 - (1 slash 4)(1 + sin^2 phi) >= 1 - 1 slash 2 = 1 slash 2 > 0$なので$dot(r) > 0$です。$r = 2$では、$1 - 4 (1 + sin^2 phi) <= 1 - 4 = -3 < 0$なので$dot(r) < 0$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　固定点では$(1 - q) x = y$と$(1 - q) y = -x$が成り立つので、$(1 - q)^2 x = -x$です。$(1 - q)^2 >= 0$なので$x = 0$、すると$y = 0$で、固定点は原点だけです。（2）から、円環$1 slash 2 <= r <= 2$に入った軌道は外に出られず、円環の中には固定点がありません。ポアンカレ-ベンディクソンの定理から、円環の中に閉じた軌道があります。カオスが起こらないのは、この系が平面の自励系だからです。軌道は交わらず、平面の閉じた曲線は内側と外側を分けるので、有界な範囲にとどまる軌道は、固定点か閉じた軌道（または固定点を結ぶ軌道の組）に近づくしかありません（ステップ8）。この系では、$r < 1 slash sqrt(2)$で$dot(r) > 0$、$r > 1$で$dot(r) < 0$なので、原点のほかから出た軌道はどれも円環に入り、閉じた軌道に近づきます。
  ]
]
