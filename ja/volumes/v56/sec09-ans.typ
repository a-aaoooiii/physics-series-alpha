#import "/template/physics.typ": *

#ans-chapter([第9節　γ崩壊])

#answer("s9.1", [9.1], aim: [角運動量とパリティの規則で許される遷移を数え上げ、反跳の小ささを確かめ、光子を1~つ出せない遷移がどう起こるかを説明できること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$4^+ -> 2^+$では$L = 2, 3, 4, 5, 6$で、パリティが変わらないので、偶数の$L$は電気的、奇数の$L$は磁気的です。E2、M3、E4、M5、E6が許されます（E2が主）。$2^+ -> 0^+$では$L = 2$だけで、E2です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　反跳のエネルギーは
  $ E_gamma^2 / (2 M c^2) = (1.333 "MeV")^2 / (2 times 59.93 times 931.494 "MeV") approx 1.6 times 10^(-5) "MeV" med approx 16 "eV" $
  で、γ線のエネルギーの約10#sym.wj;万分の1です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$0 -> 0$では光子を1~つ出せません。内部転換で電子を出すか、エネルギーが電子2~個分（1.022~MeV）よりずっと大きいので、電子と陽電子の対を出して移ります（酸素16のこの状態は、おもに対を出します）。
  ]
]

#answer("s9.2", [9.2], aim: [自然放出の式から2~重極の放射の速さを原子核の大きさで表し、γ線の寿命のけたと、角運動量が上がると遅くなることを見積もれること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$abs(bold(d)_(f i))^2 = e^2 R^2$を入れて、分母と分子に$4$をかけて整理すると
  $ (omega^3 e^2 R^2) / (3 pi epsilon_0 ℏ c^3) = 4 / 3 e^2 / (4 pi epsilon_0 ℏ c) omega (omega R)^2 / c^2 = 4 / 3 e^2 / (4 pi epsilon_0 ℏ c) omega (k R)^2 $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$k R = 10 slash 197.3 approx 0.051$、$omega = 2 slash (6.582 times 10^(-22)) space "s"^(-1) med approx 3.0 times 10^(21)$~s#super[−1]なので
  $ lambda("E1") approx 4 / 3 times 1 / 137 times 3.0 times 10^(21) times 2.6 times 10^(-3) space "s"^(-1) med approx 7.6 times 10^(16) space "s"^(-1) $
  で、寿命は約$1.3 times 10^(-17)$~sです（$omega^3$に比例し、ステップ4の1~MeVの8~倍の速さ）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$lambda("E2") approx 7.6 times 10^(16) times 2.6 times 10^(-3) space "s"^(-1) med approx 2 times 10^(14)$~s#super[−1]で、寿命は約$5 times 10^(-15)$~sです。
  ]
]

#answer("s9.3", [9.3], aim: [内部転換の電子の特徴を答え、遷移の種類で半減期がけた違いに変わることから、核異性体を説明し、反跳がγ線の共鳴を妨げることを確かめられること。], back: [#box[第44巻第2節]の寿命と幅、#box[第8節]ステップ4の電子の分布])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$661.7 - 37.4 = 624.3$~keVです。β崩壊の電子とちがい、決まったエネルギーの線になります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　E1なら
  $ lambda("E1") &approx 1.0 times 10^(14) times 137^(2 slash 3) times 0.6617^3 space "s"^(-1) \
  &approx 1.0 times 10^(14) times 26.6 times 0.290 space "s"^(-1) med approx 7.7 times 10^(14) space "s"^(-1) $
  なので、半減期は約$9 times 10^(-16)$~sです。M4の見積もり（約340~s）の$10^(17)$分の1以下です。

  実際の2.55分（153~s）はM4の見積もりとけたが合います。$L >= 4$でパリティが変わるのでE1は許されず、ずっと遅いM4で崩れることが、長く生きる理由です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　反跳のエネルギーは
  $ (0.0144 "MeV")^2 / (2 times 57 times 931.494 "MeV") approx 1.95 times 10^(-9) "MeV" med approx 2.0 times 10^(-3) "eV" $
  です。幅は$ℏ slash tau = 6.582 times 10^(-16) "eV·s" slash (142 times 10^(-9) "s") approx 4.6 times 10^(-9)$~eVで、反跳はその約40#sym.wj;万倍です。
  ]
]
