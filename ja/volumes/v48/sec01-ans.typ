#import "/template/physics.typ": *

#ans-chapter([第1節　等価原理])

#answer("s1.1", [1.1], aim: [2~つの質量の差がどれだけ小さいかを数で感じ、加速する系や自由落下する系の中の運動を、慣性力で説明できること。], back: [#box[第7巻]#sym.wj;#box[第6節]の慣性力])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$a_1$と$a_2$はどちらもほぼ$g$なので、分母の$(a_1 + a_2) slash 2$は$g$です。加速度の差は$Delta a approx eta g = 9.8 times 10^(-15) space "m/s"^2$で、1~s後のずれは
  $ 1 / 2 Delta a t^2 = 1 / 2 times 9.8 times 10^(-15) times 1^2 approx 4.9 times 10^(-15) "m" $
  で、原子核の大きさ程度です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　ロケットの系では、下向きの重力$m_"G" g$に、下向きの慣性力$m_"I" times 2 g$が加わります。上向きを正として
  $ m_"I" a' = -m_"G" g - 2 m_"I" g $
  で、$m_"G" = m_"I"$なので$a' = -3 g$です。物体は、ロケットに対して下向きに$3 g$で落ちます（質量によりません）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　エレベーターの系では、重力と慣性力が打ち消すので、ボールには力がはたらきません。ボールは、横向きに2~#box[m/s]で、まっすぐ一定の速さで進んで見えます（壁に当たるまで）。
  ]
]

#answer("s1.2", [1.2], aim: [加速する箱の中で光が曲がって見えることを、慣性系からの見方で計算し、その大きさを見積もれること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　光が入る瞬間に、箱と同じ速さで動く慣性系を選び、そのときを$t = 0$とします。この慣性系では、光は$x = c t$、高さ一定でまっすぐ進みます。箱は、その間に上へ$a t^2 slash 2$動くので、箱に対する光の高さは$y = -a t^2 slash 2$です。$t = x slash c$を入れると
  $ y = -a / 2 (x / c)^2 = -a / (2 c^2) x^2 $
  となります。$x$の2~乗に比例し、係数が負なので、光の道すじは下に開く放物線です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$x = 3$~mを入れると
  $ y = -(9.8 times 3^2) / (2 times (3.0 times 10^8)^2) approx -4.9 times 10^(-16) "m" $
  で、$4.9 times 10^(-16)$~m下がっています。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　傾きは$upright(d) y slash upright(d) x = -a x slash c^2$なので、$x = 3$~mでは
  $ (a x) / c^2 = (9.8 times 3) / (3.0 times 10^8)^2 approx 3.3 times 10^(-16) "rad" $
  だけ水平から下に傾きます。高さの変化は距離の2~乗に比例し、傾きの大きさは距離に比例します。箱の幅を2~倍にすると、下がる距離は4~倍、傾きは2~倍になります。
  ]
]

#answer("s1.3", [1.3], aim: [潮汐の加速度$2 G M Delta z slash r^3$を、地表・小さな天体の近く・月の潮汐で計算し、大きさを比べられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$G M slash r^2 = g$なので$G M slash r^3 = g slash r$です。頭と足の差は
  $ Delta a = (2 g) / r Delta z = (2 times 9.8) / (6.37 times 10^6) times 2 approx 6.2 times 10^(-6) space "m/s"^2 $
  で、$g$の約$6 times 10^(-7)$~倍です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$r = 1.0 times 10^6$~mなので
  $ Delta a = (2 times 1.33 times 10^(21)) / (1.0 times 10^6)^3 times 2 approx 5.3 times 10^3 space "m/s"^2 $
  です。$g$の約540~倍で、人は縦に強く引きのばされます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　地球の表面の、月に近い側では、地球の中心より月に$R = 6.37 times 10^6$~m近いので
  $ Delta a = (2 G M_"月") / d^3 R = (2 times 4.9 times 10^(12) times 6.37 times 10^6) / (3.84 times 10^8)^3 approx 1.1 times 10^(-6) space "m/s"^2 $
  です。$g$の約$10^(-7)$~倍ですが、海の水を動かして、潮の満ち引きを起こします。
  ]
]
