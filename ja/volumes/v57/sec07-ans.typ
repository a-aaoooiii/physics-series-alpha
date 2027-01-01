#import "/template/physics.typ": *

#ans-chapter([第7節　粒子の交換と伝搬関数])

#answer("s7.1", [7.1], aim: [生成消滅演算子から場の演算子の行列要素を求め、2つの源の間の干渉を表す項を取り出し、同じ源が量子を出して吸収する項の和が発散することを示せること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$hat(a)_(bold(k)) |0 chevron.r = 0$なので、$hat(phi) |0 chevron.r = sum_(bold(k)) ee^(-ii bold(k) dot bold(x)) hat(a)_(bold(k))^dagger |0 chevron.r slash sqrt(2 omega_(bold(k)) V)$で、場の量子が1~個の状態の和です。真空との内積は0なので$chevron.l 0|hat(phi)|0 chevron.r = 0$です。#h(1.2pt)$|bold(k) chevron.r$との内積では、和の中で同じ$bold(k)$の項だけが1を与え、$chevron.l bold(k)|hat(phi)(bold(x))|0 chevron.r = ee^(-ii bold(k) dot bold(x)) slash sqrt(2 omega_(bold(k)) V)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$a = ee^(-ii bold(k) dot bold(x)_1)$、$b = ee^(-ii bold(k) dot bold(x)_2)$とおくと
  $ abs(a + b)^2 = abs(a)^2 + abs(b)^2 + a b^* + a^* b $
  です。#h(1.2pt)$abs(a) = abs(b) = 1$、$a b^* = ee^(-ii bold(k) dot bold(r))$で、$a b^* + a^* b$はその2~倍の実部なので、$2 + 2 cos(bold(k) dot bold(r))$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　和を積分に直すと
  $ -g^2 / V sum_(bold(k)) 1 / (omega_(bold(k))^2) -> -g^2 integral (dif^3 k) / (2 pi)^3 1 / (k^2 + m^2) = -g^2 / (2 pi^2) integral_0^infinity k^2 / (k^2 + m^2) dif k $
  です。$k$が大きいところでは、積分の中身は1に近づくので、積分は$k$の上限に比例して大きくなり、発散します。
  ]
]

#set text(size:11.6pt)
#set par(leading:1.45em)
#answer("s7.2", [7.2], aim: [伝搬関数から出るポテンシャルの、質量0の極限と距離による減り方を数で確かめ、止まった源のあいだの量子が仮想粒子であることを説明できること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$m -> 0$で$ee^(-m r) -> 1$なので、$V = -g^2 slash (4 pi r)$です。同じ符号の電荷どうしの電磁気のエネルギーは$+e^2 slash (4 pi r) = alpha slash r$で、SIに戻すと
  $ alpha (ℏ c) / r = (197.3 "MeV·fm") / (137.0 times 1 "fm") approx 1.44 "MeV" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$m = 139.6 slash 197.3 space "fm"^(-1) med approx 0.708 space "fm"^(-1)$なので、$ee^(-0.708) approx 0.49$、$ee^(-1.42) approx 0.24$、$ee^(-2.12) approx 0.12$です。$1 slash r$の分を除いても、1~fm遠くなるごとに半分ほどになります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　止まった源はエネルギーを渡さないので$q^0=0$です。質量$m>0$なら$q^2+m^2=bold(q)^2+m^2 >= m^2>0$です。質量が0でも、運動量の移りが0でない限り分母は正です。自由な粒子なら$q^2=-m^2$で分母が0になるはずです。この関係を満たさない量子を仮想粒子と呼びます。
  ]
]

#set text(size:10.5pt)
#set par(leading:1.05em)
#answer("s7.3", [7.3], aim: [重い粒子の伝搬関数を展開して接触の力を読み、運動量の移りが大きいと抑えがなくなることを数で確かめ、静電気の重なりのエネルギーの符号を求めて、スカラー場と符号が逆になる理由を説明できること。], back: [#box[第2巻第4節]のテイラー展開と#box[第10巻第5節]のフーリエ変換])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$1 slash (q^2 + M^2) = (1 slash M^2) slash (1 + q^2 slash M^2) approx (1 slash M^2)(1 - q^2 slash M^2)$です。最初の項$1 slash M^2$は$q$によらない定数で、定数のフーリエ変換はデルタ関数に比例するので、2~つの粒子が同じ点にいるときだけはたらく力になります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$q^2 = 10^4 space "GeV"^2$、$M_"W"^2 = 80.4^2 space "GeV"^2 med approx 6464 space "GeV"^2$なので
  $ 4.3 times q^2 / (q^2 + M_"W"^2) = 4.3 times 10000 / (10000 + 6464) approx 2.6 $
  です。運動量の移りがWボソンの質量より大きいと、弱い力の振幅は光子のやりとりと同じほどか、それより大きくなります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　電荷$q_2$のつくる静電ポテンシャルは
  $ A_2^0 = q_2 / (4 pi abs(bold(x) - bold(x)_2)), quad -nabla^2 A_2^0 = q_2 delta^3 (bold(x) - bold(x)_2) $
  です。エネルギー$(1 slash 2) integral rho A^0 dif^3 x$を展開すると、2つの交差項の積分は同じ値になります。係数$1 slash 2$を掛けると和は$integral rho_1 A_2^0 dif^3 x$なので
  $ integral q_1 delta^3 (bold(x) - bold(x)_1) q_2 / (4 pi abs(bold(x) - bold(x)_2)) dif^3 x = (q_1 q_2) / (4 pi r) $
  です。同じ符号なら正で、近づくほどエネルギーが上がる斥力です。スカラー場では、勾配の項がラグランジアン密度に$-(nabla phi)^2 slash 2$で入るので、エネルギーは$+(nabla phi)^2 slash 2$をふくみ、最小にする場で$H = -(1 slash 2) integral rho phi dif^3 x$になって、重なりの項は負でした（引力）。

  電磁場では、$A^0$の勾配の項が$+(nabla A^0)^2 slash 2$と逆の符号で入る（4#sym.wj;元ポテンシャルの時間成分で$eta^(0 0) = -1$がつく）ので、エネルギーは$+(1 slash 2) integral rho A^0 dif^3 x$になり、重なりの項の符号も逆になります。
  ]
]
