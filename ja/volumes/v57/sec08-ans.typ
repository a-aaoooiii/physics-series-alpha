#import "/template/physics.typ": *

#ans-chapter([第8節　ファインマン図])

#answer("s8.1", [8.1], aim: [反応のいちばん簡単な図の頂点の数から、断面積の結合定数の次数を数え、結合定数どうしをくらべ、同じ粒子が出ていく反応に図が2~つあることを説明できること。], back: [#box[第44巻第4節]の同種粒子])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　（a）電子が光子を吸って出すので、頂点は2~つで、$alpha^2$に比例します。（b）電子の線が光子を1~つずつ出しながら陽電子の線につながり、頂点は2~つで$alpha^2$です。（c）図8.1の（a）の線の1~本から光子を1~つ出す図で、頂点は3~つ、$alpha^3$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$alpha_"W" = 0.65^2 slash (4 pi) approx 0.034 approx 1 slash 30$です。$e = sqrt(4 pi slash 137.0) approx 0.30$なので、$g slash e approx 2.1$で、Wボソンとの結合のほうが強いことがわかります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　出ていく2つの電子は区別できません。初めの電子の一方が上の線の終点に出る図と、下の線の終点に出る図を描きます。2つの図は終点を入れ替えた関係にあります。同種のフェルミ粒子を交換すると符号が変わるので、全体の振幅は2つの振幅の差です（#box[第44巻第4節]）。
  ]
]

#set text(size:11.6pt)
#set par(leading:1.45em)
#answer("s8.2", [8.2], aim: [やりとりされる光子の運動量の2#sym.wj;乗からラザフォードの角度の分布を導き、交差で粒子と反粒子を読みかえ、断面積をSIの単位で求められること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　エネルギーは変わらないので$q^0 = 0$で、$bold(q) = bold(p)_"後" - bold(p)_"前"$です。大きさが等しく、なす角が$theta$なので
  $ q^2 = bold(q)^2 = 2 p^2 - 2 p^2 cos theta = 2 p^2 (1 - cos theta) = 4 p^2 sin^2 theta / 2 $
  です。光子の伝搬関数から振幅に$1 slash q^2$が現れます。電子が十分遅くスピン因子が角度によらないとき、この因子の絶対値を2乗するので、断面積は$alpha^2 slash q^4$に比例します。$p$を固定すれば、角度によって変わるのは$1 slash sin^4 (theta slash 2)$の部分です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　出ていく$e^-$の線は、はじめの側で矢印が時間と逆向きになるので、入ってくる$e^+$です。下の線の矢印を逆にした図は、$mu^-$を$mu^+$と読んで$e^- mu^+ -> e^- mu^+$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$sigma = 4 pi slash (3 times 137.0^2) space "GeV"^(-2) med approx 2.23 times 10^(-4) space "GeV"^(-2)$です。面積の単位に直すために、#box[$(ℏ c)^2 = 0.03893 "GeV²·fm²"$]を掛けると
  $ sigma approx 2.23 times 10^(-4) times 0.03893 space "fm"^2 med approx 8.7 times 10^(-6) space "fm"^2 med approx 87 "nb" $
  です。
  ]
]

#set text(size:10.5pt)
#set par(leading:1.05em)
#answer("s8.3", [8.3], aim: [対をつくれるクォークの電荷から比$R$を計算し、断面積とルミノシティから事象の数を見積もり、レプトンの対の断面積が等しい理由を説明できること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　5~GeVではu・d・s・cが対をつくれるので、$sum Q_q^2 = 4 slash 9 + 1 slash 9 + 1 slash 9 + 4 slash 9 = 10 slash 9$で、色が3~つなら$R = 10 slash 3 approx 3.3$、1~つなら$1.1$です。20~GeVではbも加わって$sum Q_q^2 = 11 slash 9$で、$R = 11 slash 3 approx 3.7$、1~つなら$1.2$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　ミュー粒子の対の断面積は
  $ sigma(mu^+ mu^-) = 86.9 / 144 "nb" med approx 0.60 "nb" med = 0.60 times 10^(-33) space "cm"^2 $
  なので、1~秒に$0.60 times 10^(-33) times 10^(34) approx 6$~回です。ハドロンの事象は$R = 11 slash 3$~倍で、1~秒に約22~回です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　タウ粒子は、ミュー粒子と電荷（#h(1.2pt)$-1$）もスピン（$1 slash 2$）も同じなので、頂点の結合定数とスピンの因子が同じです。十分に高いエネルギーでは質量の違いも無視できるので、同じ図から同じ断面積になります。
  ]
]
