#import "/template/physics.typ": *

#ans-chapter([第5節　写像とロジスティック写像])

#answer("s5.1", [5.1], aim: [流れの解からポアンカレ写像をつくり、その固定点の安定性を、写像の傾きと流れでのずれの減り方の両方から説明できること。], back: [#box[第5節]ステップ2・3のポアンカレ写像])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$phi = phi_0 + t$なので、正の$x$#sym.wj;軸から出発した軌道が次に正の$x$#sym.wj;軸に戻るのは$t = 2 pi$のときです。$r(t) = 1 slash sqrt(1 + (1 slash r_0^2 - 1) ee^(-2 t))$に$t = 2 pi$を入れ、$r_0$を$r$と書けば$P(r)$になります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$P(r) = (1 + (r^(-2) - 1) E)^(-1 slash 2)$（$E = ee^(-4 pi)$）を微分すると
  $ P'(r) = -1 / 2 (1 + (r^(-2) - 1) E)^(-3 slash 2) times E times (-2 r^(-3)) = E r^(-3) (1 + (r^(-2) - 1) E)^(-3 slash 2) $
  で、$r = 1$では$P'(1) = E = ee^(-4 pi) approx 3.5 times 10^(-6)$です。#h(1.2pt)$abs(P'(1)) < 1$なので、固定点$r = 1$（リミットサイクル）は安定です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$dot(rho) approx -2 rho$から、ずれは$rho(t) = rho(0) ee^(-2 t)$です。1~周の時間$2 pi$で$ee^(-4 pi)$~倍になるので、（2）の$P'(1)$は、1~周するあいだにリミットサイクルからのずれが何倍になるかを表しています。
  ]
]

#answer("s5.2", [5.2], aim: [2~回続けた写像の固定点から2~周期の軌道を求め、安定性を判定できること。写像の固定点のまわりで、ずれが$f'(x^*)$~倍ずつ変わることを数で確かめられること。固定点の安定性が変わるパラメータの値を求め、そこで起こる分岐を見分けられること。], back: [#box[第5節]ステップ5・6の固定点と2~周期の軌道])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$f(f(x)) = r (r x (1 - x))(1 - r x (1 - x))$を展開すると
  $ f(f(x)) - x = -r^3 x^4 + 2 r^3 x^3 - (r^3 + r^2) x^2 + (r^2 - 1) x $
  です。#h(1.2pt)$-x (r x - r + 1)(r^2 x^2 - r (r + 1) x + (r + 1))$を展開します。まず
  $ (r x - r + 1)(r^2 x^2 - r (r + 1) x + (r + 1)) = r^3 x^3 - 2 r^3 x^2 + r^2 (r + 1) x + 1 - r^2 $
  で、これに$-x$をかけると、上と同じ式になります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$r = 3.2$では
  $ x = (4.2 plus.minus sqrt(4.2 times 0.2)) / 6.4 = (4.2 plus.minus 0.9165) / 6.4 $
  で、2~つの値は$0.799$と$0.513$です。#h(1.2pt)$-r^2 + 2 r + 4 = -10.24 + 6.4 + 4 = 0.16$で、大きさが1より小さいので安定です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$x^* = 1 - 1 slash 2.5 = 0.6$、$f'(x^*) = 2 - 2.5 = -0.5$です。
  $ x_1 = 2.5 times 0.58 times 0.42 = 0.609, quad x_2 = 2.5 times 0.609 times 0.391 approx 0.5953, quad x_3 approx 0.6023 $
  で、$x^*$との差は$-0.020$、#h(1.2pt)$+0.009$、#h(1.2pt)$-0.0047$、#h(1.2pt)$+0.0023$です。比は$-0.45$、#h(1.2pt)$-0.52$、#h(1.2pt)$-0.49$で、ほぼ$-0.5$~倍ずつ、符号を入れかえながら小さくなります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　固定点は$x = r x - r x^3$から$x = 0$と$x^2 = 1 - 1 slash r$で、正のものは$x^* = sqrt(1 - 1 slash r)$です。$f'(x) = r - 3 r x^2$なので
  $ f'(x^*) = r - 3 r (1 - 1 / r) = 3 - 2 r $
  です。#h(1.2pt)$abs(3 - 2 r) < 1$から、安定なのは$1 < r < 2$です。上の端の$r = 2$で$f'(x^*) = -1$を横切るので、ここで周期倍分岐が起こり、2~周期の軌道が生まれます。
  ]
]

#answer("s5.3", [5.3], aim: [分岐点の間隔の比を計算し、等比数列の和からたまり点を見積もれること。], back: [#box[第5節]ステップ7・8の分岐点の間隔])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$r_2 - r_1 = 0.449490$、$r_3 - r_2 = 0.094600$、$r_4 - r_3 = 0.020317$なので、比は
  $ 0.449490 / 0.094600 approx 4.751, quad 0.094600 / 0.020317 approx 4.656 $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$r_4$のあとの間隔は$0.020317 slash delta$、$0.020317 slash delta^2$、… なので、その和は
  $ (0.020317 slash delta) / (1 - 1 slash delta) = 0.020317 / (delta - 1) = 0.020317 / 3.669 approx 0.00554 $
  です。$r_infinity approx 3.564407 + 0.00554 approx 3.5699$で、正確な値3.56995とよく合います。
  ]
]
