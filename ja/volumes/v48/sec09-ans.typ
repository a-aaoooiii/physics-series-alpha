#import "/template/physics.typ": *

#ans-chapter([第9節　衛星の時計])

#answer("s9.1", [9.1], aim: [保存量から円軌道の角速度と時計の進み方を近似なしで求め、ケプラーの第3法則の形がシュヴァルツシルト時空でも保たれることを確かめられること。], back: [#box[第6節]ステップ6の保存量、#study-ref("qs7.1")[確認問題7.1]の円軌道])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$dot(t) = E slash (1 - 2 M slash r)$、$dot(phi) = L slash r^2$なので
  $ Omega = dot(phi) / dot(t) = (L (1 - 2 M slash r)) / (E r^2), quad Omega^2 = (L^2 (1 - 2 M slash r)^2) / (E^2 r^4) $
  です。$L^2$と$E^2$を入れると、$(1 - 2 M slash r)^2$が約分されて
  $ Omega^2 = (M r^2) / (r - 3 M) dot (1 - 3 M slash r) / r^4 = M / r^3 $
  です（$(1 - 3 M slash r) slash (r - 3 M) = 1 slash r$）。ケプラーの第3法則の形が、正確に成り立ちます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　本文のステップ1の式に$v^2 = r^2 Omega^2 = M slash r$を入れると
  $ (dif tau) / (dif t) = sqrt(1 - (2 M) / r - M / r) = sqrt(1 - (3 M) / r) $
  です。$upright(d) tau slash upright(d) t = 1 slash dot(t) = (1 - 2 M slash r) slash E$に（1）の$E$を入れても、同じ式になります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$sqrt(1 - 3 slash 6) = sqrt(1 slash 2) approx 0.71$~倍です。
  ]
]

#answer("s9.2", [9.2], aim: [衛星と地上の時計の進み方の差$M slash R - 3 M slash (2 r)$を、いろいろな軌道で計算し、0になる高さを求められること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　差は
  $ 4.43 times 10^(-3) times (1 / (6.371 times 10^6) - 1.5 / (6.771 times 10^6)) approx -2.86 times 10^(-10) $
  で負なので、遅れます。1~日では$2.86 times 10^(-10) times 86400 "s" approx 24.7$~μs遅れます（速さによる遅れ28.26~μsが、重力による進み3.55~μsより大きい）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$24.7 times 365 approx 9.0 times 10^3$~μsで、約9~ms若くなります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$4.43 times 10^(-3) times (1 slash (6.371 times 10^6) - 1.5 slash (4.216 times 10^7)) approx 5.38 times 10^(-10)$で、1~日に約46.5~μs進みます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$M slash R = 3 M slash (2 r)$から$r = 3 R slash 2$で、高さは$R slash 2 approx 3200$~kmです。
  ]
]

#answer("s9.3", [9.3], aim: [GPSの相対論補正の大きさを、振動数・距離・地球の自転の効果について数で確かめられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　かけると
  $ 10.23 times 10^6 times 4.4647 times 10^(-10) approx 4.57 times 10^(-3) "Hz" $
  です。$10230000 - 0.00457 = 10229999.99543$~Hzで、10.22999999543~MHzです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　光が1~nsに進む距離なので
  $ 3.0 times 10^8 times 1 times 10^(-9) = 0.30 "m" $
  です。38.5~μsでは、光速を$2.998 times 10^8$~#box[m/s]として$1.15 times 10^4$~m、つまり約11.5~kmです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　遅れる割合は
  $ v^2 / (2 c^2) = 465^2 / (2 times (3.0 times 10^8)^2) approx 1.2 times 10^(-12) $
  で、1~日では$1.2 times 10^(-12) times 86400 "s" approx 1.0 times 10^(-7)$~s、つまり約0.1~μsです。衛星の補正（38.5~μs）にくらべて小さいですが、#study-ref("read-12")[解説例「GPSの相対論補正」]の割合$4.4647 times 10^(-10)$には、この分も入っています。
  ]
]
