#import "/template/physics.typ": *

#ans-chapter([第11節　メトロポリス法])

#answer("s11.1", [11.1], aim: [2~つの状態のマルコフ連鎖で分布の変わり方を追い、定常分布に近づく速さと、受け入れる確率の比が定常分布を決めることを確かめられること。], back: [#box[第11節]ステップ1〜3])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　上向きにとどまる確率は$1 - ee^(-1) approx 0.632$、上向きから下向きへは0.368、下向きから上向きへは1です。はじめは下向きなので、1~回目は必ず上向き（確率1）です。2~回目は$1 times 0.632 = 0.632$、3~回目は
  $ 0.632 times 0.632 + 0.368 times 1 approx 0.767 $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　0.731からのずれは、#h(1.2pt)$-0.731$、#h(1.2pt)$+0.269$、#h(1.2pt)$-0.099$、#h(1.2pt)$+0.036$で、1~回ごとに約$-0.368$~倍になります。#h(1.2pt)$-0.368 = 1 - 0.368 - 1$は、2~つの移る確率の和を1から引いた値です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　詳細つり合い$P(arrow.t) times ee^(-1) = P(arrow.b) times 0.5$から、$P(arrow.t) slash P(arrow.b) = 0.5 ee approx 1.36$、$P(arrow.t) approx 0.576$です。ボルツマン分布（0.731）とはちがう分布になります。定常分布を決めるのは、受け入れる確率の比なので、その比を$ee^(-beta Delta E)$にそろえなければなりません。
  ]
]

#answer("s11.2", [11.2], aim: [イジング模型の反転の$Delta E$と受け入れる確率を求め、温度によるメトロポリス法の動き方のちがいと、格子の大きさの影響を説明できること。], back: [#box[第11節]ステップ4・5])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$S_i = 1 + 1 + 1 - 1 = 2$なので、$Delta E = 2 J times 1 times 2 = 4 J$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$k_"B" T = 2.0 J$では
  $ ee^(-4 J slash (2.0 J)) = ee^(-2) approx 0.135, quad ee^(-8 J slash (2.0 J)) = ee^(-4) approx 0.018 $
  です。$k_"B" T_"c" approx 2.269 J$では
  $ ee^(-4 slash 2.269) approx 0.172, quad ee^(-8 slash 2.269) approx 0.029 $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　温度がとても高いと$ee^(-beta Delta E)$は1に近く、ほとんどの反転を受け入れるので、向きはでたらめに入れかわります。温度がとても低いと、エネルギーの上がる反転はほとんど受け入れないので、エネルギーを下げる動きだけになり、そろった状態からほとんど動かなくなります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$T_"c"$から離れた温度では$L$に反比例するので、$0.167 times 16 slash 64 approx 0.042$です。
  ]
]

#answer("s11.3", [11.3], aim: [相関のある標本で独立な標本の数を見積もり、相関を無視すると誤差を小さく見積もりすぎることを確かめられること。], back: [#box[第11節]ステップ6])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$N slash (2 tau) = 1000 slash (2 times 20) = 25$~個ほどです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$0.05 slash sqrt(25) = 0.01$です。相関を無視した$0.05 slash sqrt(1000) approx 0.0016$は、その約6#sym.wj;分の1で、誤差を小さく見積もりすぎています。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　独立な標本の数が$(0.05 slash 0.002)^2 = 625$~個要るので、$625 times 2 times 20 = 25000$スイープです。
  ]
]
