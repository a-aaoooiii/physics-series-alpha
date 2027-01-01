#import "/template/physics.typ": *

#ans-chapter([第1節　測定と不確かさ])

#answer("s1.1", [1.1], aim: [くり返し測った値から平均・標準偏差・平均の不確かさを計算し、必要な回数と、わかった系統誤差の補正を扱えること。], back: [#box[第1節]ステップ3〜5])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　和は500.5なので、平均は$overline(R) = 100.1 thin Omega$です。平均からのずれは$0.2, 0, -0.3, 0.3, -0.2$で、2#sym.wj;乗の和は$0.26 thin Omega^2$です。
  $ s = sqrt(0.26 / 4) thin Omega approx 0.25 thin Omega, quad u = s / sqrt(5) approx 0.11 thin Omega $
  なので、結果は$R = (100.10 plus.minus 0.11) thin Omega$です（不確かさの最初の数字が1か2のときは、2~けたで書きます）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$s slash sqrt(N) <= 0.05$から、$N >= (s slash 0.05)^2 = 0.065 slash 0.0025 = 26$です。26~回以上測ればよく、いまの5~回の約5~倍です。ここでは、$s^2 = 0.26 slash 4 = 0.065$を丸めずに使いました。（1）で丸めた$s approx 0.25 thin Omega$で計算すると25~回になりますが、25~回では$u = sqrt(0.065 slash 25) approx 0.051 thin Omega$となり、$0.05 thin Omega$をこえます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　いつも$0.5 thin Omega$大きく示すのは系統誤差です。平均から引いて補正すると、結果は$R = (99.60 plus.minus 0.11) thin Omega$です。補正の値そのものにも不確かさがあれば、それも不確かさにふくめます（#box[第2節]）。
  ]
]

#answer("s1.2", [1.2], aim: [具体的な場面で、誤差が偶然誤差か系統誤差かを見分け、平均で小さくなるかどうかを判断できること。], back: [#box[第1節]ステップ2・3])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　反応のぶれは、速くも遅くもなるので偶然誤差です。平均すると小さくなります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　温度が高いとものさしが伸び、目盛りの間隔が広がるので、長さはいつも短く読まれます。系統誤差で、平均しても小さくなりません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　いつも同じ側から見るので、読みはいつも同じ向きにずれます。系統誤差で、平均しても小さくなりません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　雑音のふらつきは、正にも負にも出るので偶然誤差です。平均すると小さくなります。
  ]
]

#answer("s1.3", [1.3], aim: [測った値と基準の値のずれを不確かさとくらべ、ガウス分布の確率から、系統誤差を疑うべきかを判断できること。], back: [#box[第1節]ステップ7])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　ずれは$0.01 space "m/s"^2$で、不確かさ$0.02$の半分です。偶然でも十分起こるずれなので、食いちがうとはいえません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　ずれは$0.18 space "m/s"^2$で、不確かさの$0.18 slash 0.04 = 4.5$~倍です。偶然だけでこれほどずれることは、ほとんどありません（#h(1.2pt)$plus.minus 3 u$の外でさえ約0.3%）。長さの測り方、振れ幅の大きさ、時間の測り方などに、見落とした系統誤差があると考えて調べます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$plus.minus u$の外になる確率は約$1 - 0.683 = 0.317$なので、$20 times 0.317 approx 6$~回ほどです。#h(1.2pt)$plus.minus 2 u$の外は約$0.046$なので、$20 times 0.046 approx 1$~回ほどです。逆に、20~回とも基準の値が$plus.minus u$の中に入っていたら、不確かさを大きく見積もりすぎているかもしれません。
  ]
]
