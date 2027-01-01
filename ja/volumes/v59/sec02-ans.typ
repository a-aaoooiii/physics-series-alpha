#import "/template/physics.typ": *

#ans-chapter([第2節　応力テンソル])

#answer("s2.1", [2.1], aim: [応力テンソルから、斜めの面の垂直応力とせん断応力、主応力と主軸の向きを求め、主応力が等しくないと傾いた面にせん断応力が生じることを示せること。また、力のモーメントから応力テンソルが対称なことを示せること。], back: [#box[第13巻第7節]の主軸と固有値])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$bold(t) = sigma hat(bold(n))$の成分は
  $ t_x = (30 + 10) / sqrt(2) approx 28.3 "MPa", quad t_y = (10 + 10) / sqrt(2) approx 14.1 "MPa", quad t_z = 0 $
  です。面に垂直な成分は$bold(t) dot hat(bold(n)) = (40 + 20) slash 2 = 30$~MPaです。また
  $ abs(bold(t))^2 = (40^2 + 20^2) / 2 space "MPa"^2 med = 1000 space "MPa"^2 $
  なので、面に沿った成分の大きさは$sqrt(1000 - 30^2)$~MPa $= 10$~MPaです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　固有値の式$(30 - lambda)(10 - lambda) - 10^2 = 0$、つまり$lambda^2 - 40 lambda + 200 = 0$から
  $ lambda = 20 plus.minus sqrt(400 - 200) = 20 plus.minus 14.1 $
  で、主応力は約34.1~MPaと5.9~MPaです。大きいほうの固有ベクトルを$(cos phi, sin phi)$とすると、$(30 - 34.1) cos phi + 10 sin phi = 0$から$tan phi = 0.414 = tan 22.5 degree$で、主軸は$x$#sym.wj;軸から$22.5 degree$の向きです（$tan 2 phi = 2 sigma_(x y) slash (sigma_(x x) - sigma_(y y)) = 1$とも一致します）。
  ]

  #colbreak()
  #strong[確認問題2.1　解答の続き]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　主軸を座標軸にとると$sigma = "diag"(sigma_1, sigma_2)$です。$hat(bold(n)) = (1, 1) slash sqrt(2)$の面では$bold(t) = (sigma_1, sigma_2) slash sqrt(2)$で、垂直な成分は$(sigma_1 + sigma_2) slash 2$です。残りは
  $ bold(t) - (sigma_1 + sigma_2) / 2 hat(bold(n)) = (sigma_1 - sigma_2) / (2 sqrt(2)) (1, -1) $
  で、大きさは$(sigma_1 - sigma_2) slash 2$です。主応力が等しくなければ、傾いた面にはせん断応力がはたらきます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　右と左の面のせん断の力$sigma_(y x) a$は反時計まわりに、上と下の面の$sigma_(x y) a$は時計まわりに、どれも腕$a slash 2$ではたらくので、中心のまわりの力のモーメントは$(sigma_(y x) - sigma_(x y)) a^2$です。これを慣性モーメントで割ると、角加速度は
  $ ((sigma_(y x) - sigma_(x y)) a^2) / (rho a^4 slash 6) = (6 (sigma_(y x) - sigma_(x y))) / (rho a^2) $
  で、$a -> 0$で限りなく大きくなります。小さな部分ほど限りなく速く回り始めることはないので、$sigma_(x y) = sigma_(y x)$でなければなりません。
  ]
]

#answer("s2.2", [2.2], aim: [引っぱった棒の斜めの面の垂直応力とせん断応力を計算し、たがいに垂直な面のせん断応力の大きさが等しいことを確かめ、応力から力を求められること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$theta = 30 degree$では$sigma_n = 100 times cos^2 30 degree = 75$~MPa、$tau = 50 sin 60 degree approx 43$~MPaです。$theta = 60 degree$では$sigma_n = 100 times cos^2 60 degree = 25$~MPa、$tau = 50 sin 120 degree approx 43$~MPaです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$theta = 120 degree$では$tau = 100 times abs(cos 120 degree sin 120 degree)$~MPa $approx 43$~MPaで、$theta = 30 degree$と同じです。垂直な面どうしのせん断が等しいのは、$sigma$が対称なためです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　断面積と力は
  $ A = pi (5.0 times 10^(-3))^2 space "m"^2 med approx 7.85 times 10^(-5) space "m"^2, quad F = sigma_0 A approx 7.9 times 10^3 "N" $
  です。
  ]
]

#answer("s2.3", [2.3], aim: [静水圧の式から水の底の圧力と壁の受ける力を求め、ガウスの定理で浮力を導けること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$p = p_0 + rho g h = 1.013 times 10^5 + 1.00 times 10^3 times 9.81 times 4.0$~Pa $approx 1.41 times 10^5$~Paです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　深さ$h$の幅$W$、高さ$dif h$の帯には、水から$rho g h W dif h$の力がはたらきます（気圧の分は除く）。合計は
  $ F = integral_0^H rho g h W dif h = 1 / 2 rho g W H^2 = 1 / 2 times 1.00 times 10^3 times 9.81 times 1.0 times 4.0^2 "N" med approx 7.8 times 10^4 "N" $
  です。深いところほど強く押されるので、深さの2#sym.wj;乗に比例します。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　表面の圧力は、物体を同じ形の水に置きかえても変わらないので、物体のところにも静水圧の式に従う圧力の場があるとして計算できます。$x$#sym.wj;成分は$-integral.surf_S p n_x dif S$で、ベクトル$(p, 0, 0)$にガウスの定理を使うと$-integral_V partial p slash partial x dif V$です。$y$、$z$も同じなので、合計の力は$-integral_V nabla p dif V$です。静水圧の式で$nabla p = rho bold(g) = (0, 0, -rho g)$なので
  $ -integral_V nabla p dif V = (0, 0, rho g V) $
  で、押しのけた水の重さ$rho g V$に等しい上向きの力（浮力）になります。
  ]
]
