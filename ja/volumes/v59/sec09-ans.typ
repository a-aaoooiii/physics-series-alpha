#import "/template/physics.typ": *

#ans-chapter([第9節　粘性流の解])

#answer("s9.1", [9.1], aim: [ポアズイユ流の流量と壁の応力を計算し、力のつり合いで結果を確かめられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]
  $ Q = integral_0^a G / (4 eta) (a^2 - s^2) 2 pi s dif s = (pi G) / (2 eta) [a^2 s^2 / 2 - s^4 / 4]_0^a = (pi G) / (2 eta) a^4 / 4 = (pi G a^4) / (8 eta) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$dif w slash upright(d) s = -G s slash (2 eta)$なので、壁（$s = a$）でこする応力は$eta times G a slash (2 eta) = G a slash 2$です。壁の面積$2 pi a L$をかけると$pi a^2 G L = pi a^2 (p_1 - p_2)$で、両端の圧力差による力と#box[つり合います。]
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　同じ流量では、圧力の差は$a^4$に反比例するので、$1 slash 0.90^4 approx 1.5$~倍です。
  ]
]

#answer("s9.2", [9.2], aim: [球面の積分を対称性で求め、ストークスの抵抗力を圧力の分と粘性の分に分けられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$i != j$では、$n_i$の符号を変える鏡映で球面は変わらず、$n_i n_j$の符号だけが変わるので、積分は0です。3~つの$i = j$の積分は、軸を入れかえても同じなので等しく、和は$integral.surf 1 dif S = 4 pi a^2$です。だから、それぞれ$4 pi a^2 slash 3$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　圧力の分は、ステップ5の$(3 eta U slash (2 a)) (bold(e)_z dot hat(bold(n))) hat(bold(n))$を積分して、$z$#sym.wj;成分が
  $ (3 eta U) / (2 a) integral.surf n_z n_z dif S = (3 eta U) / (2 a) times (4 pi a^2) / 3 = 2 pi eta a U $
  です。粘性の分は$(3 eta U slash (2 a)) (bold(e)_z - (bold(e)_z dot hat(bold(n))) hat(bold(n)))$を積分して
  $ (3 eta U) / (2 a) (4 pi a^2 - (4 pi a^2) / 3) = 4 pi eta a U $
  です。（1）から$x$、$y$#sym.wj;成分は0です。合わせて$6 pi eta a U$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$a = 2.0 times 10^(-5)$~mなので
  $ U = (2 (rho_s - rho) g a^2) / (9 eta) = (2 times 1.6 times 10^3 times 9.81 times (2.0 times 10^(-5))^2) / (9 times 1.0 times 10^(-3)) "m/s" med approx 1.4 times 10^(-3) "m/s" $
  です。$"Re" med = 1.4 times 10^(-3) times 4.0 times 10^(-5) slash (1.0 times 10^(-6)) approx 5.6 times 10^(-2)$で、ストークスの抵抗法則が使えます。
  ]
]

#answer("s9.3", [9.3], aim: [境界層の厚さの式を、レイノルズ数や流体の種類、速さとの関係で読み、流れがはがれるしくみを説明できること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$delta slash x approx 5.0 sqrt(nu slash (U x)) = 5.0 slash sqrt("Re"_x)$です。$"Re"_x$が大きいほど、境界層は相対的に薄くなります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　前の縁から5.0~cmでは$"Re"_x = 5.0 times 0.050 slash (1.0 times 10^(-6)) = 2.5 times 10^5$で、層流の範囲なので
  $ delta approx 5.0 sqrt((1.0 times 10^(-6) times 0.050) / 5.0) "m" med = 5.0 times 10^(-4) "m" $
  です。同じ場所の空気のときの約4#sym.wj;分の1です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$delta prop U^(-1 slash 2)$なので、2#sym.wj;分の1になります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　前半分では、外の流れは下流へ進むほど速くなり、ベルヌーイの定理（#box[第4節]）で圧力が下がるので、層の中の流体は下流へ押されて、はがれません。後ろ半分では、外の流れが遅くなって圧力が上がり、層の中の遅い流体が押し戻されます。壁の近くで流れが逆向きになると、層は表面からはがれます（ステップ7）。
  ]
]
