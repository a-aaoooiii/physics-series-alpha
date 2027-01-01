#import "/template/physics.typ": *
#import "qcirc.typ": *

#ans-chapter([第7節　複製不可能定理と量子鍵配送])

#answer("s7.1", [7.1], aim: [具体的な状態で、写しの操作が成り立たないことを内積で確かめ、写せる場合と写せない場合の境目を、定理の言葉で説明できること。], back: [#box[第7節]ステップ1・2])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$"CNOT" ket(+) ket(0) = (ket(00) + ket(11)) slash sqrt(2)$、$ket(+) ket(+) = (ket(00) + ket(01) + ket(10) + ket(11)) slash 2$なので、共通の項$ket(00)$、$ket(11)$の係数をかけて足して
  $ 1 / sqrt(2) times 1 / 2 times (1 + 1) = 1 / sqrt(2) approx 0.71 $
  です。1ではないので、同じ状態ではなく、CNOTは$ket(+)$を写せません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　両方を写せるなら、ステップ2から$braket(0, +) = braket(0, +)^2$でなければなりません。ところが$braket(0, +) = 1 slash sqrt(2)$で、$braket(0, +)^2 = 1 slash 2$なので、成り立ちません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　矛盾しません。$braket(0, 1) = 0$は$0 = 0^2$を満たし、$ket(0)$と$ket(1)$は、前もってわかっている直交する組です。定理が禁じるのは、どの状態かわからない状態、とくに重ね合わせを写すことです。$ket(0)$と$ket(1)$だけを写すのは、ふつうのビットを写すのと同じです。
  ]
]

#set text(size:11.1pt)
#set par(leading:1.38em)
#answer("s7.2", [7.2], aim: [BB84の表から鍵を取り出し、盗み聞きによる誤りの確率と、見のがす確率を計算できること。], back: [#box[第7節]ステップ4・5])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　アリスとボブの基底が同じなのは、位置1（$Z$）、3（$X$）、5（$Z$）、6（$X$）、8（$X$）、10（$Z$）です。そこでのアリスのビットを並べて、鍵は1、0、0、0、1、1です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　位置1では、アリスとボブの基底はどちらも$Z$です。イブが$Z$を選べば（確率$1 slash 2$）、$ket(1)$を得てそのまま送り直すので、誤りません。$X$を選べば（確率$1 slash 2$）、$ket(plus.minus)$のどちらかを送り直すので、ボブの$Z$の結果は確率$1 slash 2$で0になります。誤る確率は$1 slash 2 times 1 slash 2 = 1 slash 4$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　照合する1ビットで結果が一致する確率は$1-1 slash 4=3 slash 4$です。30ビットの結果は独立なので、すべてが一致する確率は
  $ (3 / 4)^30 = ee^(30 ln 0.75) approx ee^(-8.63) approx 1.8 times 10^(-4) $
  です。
  ]
]

#set text(size:10.5pt)
#set par(leading:1.05em)
#answer("s7.3", [7.3], aim: [CHSHの不等式のもとになる式を自分で確かめ、1~重項で$|S|$がいちばん大きくなる向きと値$2 sqrt(2)$を求め、盗み聞きでもつれが失われた集まりの$S$と比べられること。], back: [#box[第7節]ステップ7])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$B = B'$なら、最初のかっこは0、2つ目は$2 B$で、全体は$2 A' B = plus.minus 2$です。$B = -B'$なら、次のかっこが0、1つ目が$2 B$で、$2 A B = plus.minus 2$です。とりうる値は$2$と$-2$だけです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$E = -cos(theta_a - theta_b)$に、$a$と$a'$の角$0 degree$、$90 degree$と、$b'$の角$theta_b + 90 degree$を入れると
  $ E(a, b) = -cos theta_b, quad E(a, b') = -cos(theta_b + 90 degree) = sin theta_b $
  $ E(a', b) = -cos(90 degree - theta_b) = -sin theta_b, quad E(a', b') = -cos(-theta_b) = -cos theta_b $
  です。したがって
  $ S &= -cos theta_b - sin theta_b - sin theta_b - cos theta_b \
    &= -2 (cos theta_b + sin theta_b) = -2 sqrt(2) sin(theta_b + 45 degree) $
  です（最後は三角関数の合成です）。#h(1.2pt)$|S|$がいちばん大きいのは、$theta_b + 45 degree$が$90 degree$のとき、つまり$theta_b = 45 degree$（$b = 45 degree$、$b' = 135 degree$）のときで
  $ E(a, b) = E(a', b) = E(a', b') = -cos 45 degree, quad E(a, b') = cos 45 degree $
  となり、$S = -2 sqrt(2) approx -2.83$、#h(1.2pt)$|S| > 2$です。図7.1 (b)の向きは、この組の中で不等式をいちばん大きく破る向きです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$E = -cos theta_a cos theta_b$から、$E(a, b) = -cos 45 degree$、$E(a, b') = -cos 135 degree = cos 45 degree$、$E(a', b) = E(a', b') = 0$（$cos 90 degree = 0$）です。
  $ S = -cos 45 degree - cos 45 degree + 0 + 0 = -sqrt(2) approx -1.41 $
  で、#h(1.2pt)$|S| <= 2$です。2人は、#h(1.2pt)$|S|$が$2 sqrt(2)$から大きく下がったことで、盗み聞きに気づけます。
  ]
]
