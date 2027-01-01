#import "/template/physics.typ": *

#ans-chapter([第3節　ビリアル定理])

#answer("s3.1", [3.1], aim: [ビリアル定理を導く積分で表面の圧力が式にどう現れるかを確かめ、全エネルギーを求め、相対論的な気体では全エネルギーが0になることを示せること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　ステップ1と同じく、静水圧平衡の式の両辺に$4 pi r^3$をかけて中心から表面まで積分します。右辺は$Omega$のままです。左辺の部分積分では、表面の項が0にならずに残ります。
  $ integral_0^R 4 pi r^3 (dif P) / (dif r) dif r = [4 pi r^3 P]_0^R - 3 integral P dif V = 4 pi R^3 P_"s" - 3 integral P dif V $
  これが$Omega$に等しいので、$3 integral P dif V + Omega = 4 pi R^3 P_"s"$です。外から押す圧力は、重力と同じく星を縮める向きにはたらくので、内側のガスの圧力の和$3 integral P dif V$は、そのぶん大きくなります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$Omega = -(3 slash 5) times 6.674 times 10^(-11) times (1.989 times 10^(30))^2 slash (6.957 times 10^8)$~J #box[$approx -2.3 times 10^(41)$~J]です。全エネルギーは#box[$E = Omega slash 2 approx -1.1 times 10^(41)$~J]です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$P = u slash 3$なら$3 integral P dif V = integral u dif V = U$なので、ステップ1の式は$U + Omega = 0$です。全エネルギーは$E = U + Omega = 0$で、星をばらばらにするのにエネルギーが要らない、ぎりぎりの状態です。
  ]
]

#set text(size:11.4pt)
#set par(leading:1.35em)
#answer("s3.2", [3.2], aim: [ビリアル定理から比熱が負になることを確かめ、ガスの雲が重力で縮むかどうかを温度で比べられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　ビリアル定理から$E = U + Omega = -U$で、$U = (3 slash 2) N k_"B" overline(T)$なので
  $ E = -3 / 2 N k_"B" overline(T), quad (dif E) / (dif overline(T)) = -3 / 2 N k_"B" < 0 $
  です。光を出して$E$が減ると、$overline(T)$は上がります。ふつうの物体とは逆に、比熱が負です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　分子の水素は2~原子分子ですが、回転が凍結した低温では、1分子の熱運動のエネルギーは並進の$(3 slash 2) k_"B" T$だけです（#box[第45巻第10節]）。単原子の気体と同じく$U = (3 slash 2) N k_"B" overline(T)$なので、ステップ3の式が使えます。#box[$R = 0.1 "pc" med = 3.086 times 10^15$~m]なので
  $ overline(T) = 1 / 5 times (2.3 times 1.673 times 10^(-27) times 6.674 times 10^(-11) times 1.989 times 10^(30)) / (1.381 times 10^(-23) times 3.086 times 10^15) "K" med approx 2.4 "K" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　10~Kは（2）の2.4~Kより高いので、熱運動のエネルギーが重力にまさり、雲は自分の重力だけでは縮みません（圧力が勝つ）。$overline(T)$は同じ半径なら質量に比例するので、10~Kでつり合う質量は$10 slash 2.4 times 1 M_dot.o approx 4 M_dot.o$です。これより重い雲は、重力が勝って縮みはじめます。
  ]
]

#set text(size:10.5pt)
#set par(leading:1.05em)
#answer("s3.3", [3.3], aim: [光を出したときの内部エネルギーと重力のエネルギーの変わり方を求め、ケルビン-ヘルムホルツの時間を比で見積もれること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　星が光を出した分だけ全エネルギーが減り、$Delta E = -1.0 times 10^(40) "J"$です。ビリアル定理から
  $ Delta U = -Delta E = +1.0 times 10^(40) "J", quad Delta Omega = 2 Delta E = -2.0 times 10^(40) "J" $
  で、内部エネルギーが増え（熱くなる）、重力のエネルギーが減ります（縮む）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$t_"KH"$は$M^2 slash (R L)$に比例するので、太陽との比は
  $ (10^2) / (4 times 10^4) = 2.5 times 10^(-3), quad t_"KH" approx 1 times 10^7 med "年" med times 2.5 times 10^(-3) = 2.5 times 10^4 med "年" $
  です。重く明るい星ほど、重力のエネルギーをすぐに使いきります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　46#sym.wj;億年で出す光のエネルギーは
  $ L_dot.o t = 3.828 times 10^(26) "W" med times 4.6 times 10^9 times 3.156 times 10^7 "s" med approx 5.6 times 10^(43) "J" $
  で、#h(1.2pt)#box[$abs(E) approx 1.1 times 10^(41)$~J]の約500~倍です。重力のエネルギーだけでは、まったく足りません。
  ]
]
