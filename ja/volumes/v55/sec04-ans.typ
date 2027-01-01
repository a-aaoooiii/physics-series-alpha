#import "/template/physics.typ": *

#ans-chapter([第4節　分子の結合])

#answer("s4.1", [4.1], aim: [焦点をA、Bとする座標で重なりの積分を計算し、その極限と大きさから、2~つの軌道の重なり方をつかめること。], back: [#box[第1巻第6節]の部分積分と#box[第5巻第6節]の重積分])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$r_A + r_B = R lambda$なので、被積分関数は$ee^(-R lambda)$だけで、$phi_0$の積分は$2 pi$です。$mu$の積分は$integral_(-1)^1 (lambda^2 - mu^2) dif mu = 2 lambda^2 - 2 slash 3$なので
  $ S = 1 / pi times 2 pi times R^3 / 8 integral_1^infinity ee^(-R lambda) (2 lambda^2 - 2 / 3) dif lambda = R^3 / 2 integral_1^infinity ee^(-R lambda) (lambda^2 - 1 / 3) dif lambda $
  です。部分積分をくり返して
  $ integral_1^infinity lambda^2 ee^(-R lambda) dif lambda = ee^(-R) (1 / R + 2 / R^2 + 2 / R^3), quad integral_1^infinity ee^(-R lambda) dif lambda = ee^(-R) / R $
  なので
  $ S = R^3 / 2 ee^(-R) (1 / R + 2 / R^2 + 2 / R^3 - 1 / (3 R)) = ee^(-R) (R^2 / 3 + R + 1) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$R -> 0$では$S -> 1$で、2~つの軌道が同じ場所に重なり、同じ関数になります。$R -> infinity$では$S -> 0$で、2~つの軌道は重ならず、別々の原子になります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　
  $ S(2.0) &= ee^(-2) (1 + 2 + 4 / 3) approx 0.135 times 4.33 approx 0.586 \
  S(2.5) &= ee^(-2.5) (1 + 2.5 + 2.083) approx 0.0821 times 5.58 approx 0.458 $
  です。結合の長さのあたりでも、半分ほど重なっています。
  ]
]

#answer("s4.2", [4.2], aim: [3~つの積分からポテンシャルエネルギーの曲線の値を求め、谷の深さと振動のエネルギーの大きさの違いを、ボルン-オッペンハイマー近似の段の違いとして確かめられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$R = 2.0$では$S approx 0.586$、$J approx -0.473$、$K approx -0.406$で
  $ U_+ = 1 / 2.0 + (-0.473 - 0.406) / 1.586 approx 0.500 - 0.554 = -0.054 $
  なので、#h(1.2pt)$-0.054 times 27.21$~eV#h(3pt)$approx -1.46$~eVです。$R = 3.0$では$S approx 0.349$、$J approx -0.330$、$K approx -0.199$で
  $ U_+ = 1 / 3.0 + (-0.330 - 0.199) / 1.349 approx 0.333 - 0.392 = -0.059 $
  なので、約$-1.61$~eVです。どちらも谷の底の$-1.76$~eVより高く、谷の形を確かめられます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$R = 2.5$では$S approx 0.458$、$J approx -0.391$、$K approx -0.287$で
  $ U_- = 1 / 2.5 + (-0.391 + 0.287) / (1 - 0.458) approx 0.400 - 0.192 = 0.208 $
  なので、約$+5.7$~eVです。水素原子と陽子が離れた状態より高いので、原子核は離れようとし、分子はできません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　ばね定数をSIの単位にすると
  $ (1.7 times 1.602 times 10^(-19) "J") / (5.29 times 10^(-11) "m")^2 approx 97 "N/m" $
  です。$M slash 2 approx 8.4 times 10^(-28)$~kgなので
  $ omega &= sqrt(97 / (8.4 times 10^(-28))) space "s"^(-1) med approx 3.4 times 10^14 space "s"^(-1) \
  ℏ omega &approx 1.055 times 10^(-34) times 3.4 times 10^14 "J" med approx 0.22 "eV" $
  です。谷の深さ1.76~eVの8分の1ほどで、電子のエネルギー（eV）と振動のエネルギー（0.1~eVの程度）の段の違いが確かめられます。

  振動のいちばん低い準位は谷の底より$ℏ omega slash 2 approx 0.11$~eV上にある（#box[第39巻第5節]）ので、実際に分子を原子に分けるのに要るエネルギーは、谷の深さよりこの分だけ小さくなります。
  ]
]

#answer("s4.3", [4.3], aim: [結合次数で共有結合ができるかを判断し、共有結合でスピンが逆向きになる理由と、電子が2~つになると結合がどう変わるかを説明できること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　He#sub[2]#super[+]は電子が3~つで、結合性に2~つ、反結合性に1~つなので、結合次数は$(2 - 1) slash 2 = 1 slash 2$で、分子イオンとして存在できます。He#sub[2]は結合性に2~つ、反結合性に2~つで0なので、共有結合では結びつきません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　3~重項ではスピンの部分が対称なので、全体が反対称になるには、空間の部分が反対称でなければなりません。2~つの電子を同じ結合性軌道$psi_+$に入れると空間の部分は対称になってしまうので、片方を反結合性の$psi_-$に入れる必要があります。反結合性軌道のエネルギーの上がり方は、結合性の下がり方より大きいので、全体として結合しません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$4.75 slash 2.79 approx 1.70$~倍です。2~つめの電子も結合性軌道に入って結合を強めますが、同じ軌道の2~つの電子は互いに反発するので、そのエネルギーの分だけ、ちょうど2~倍にはなりません。
  ]
]
