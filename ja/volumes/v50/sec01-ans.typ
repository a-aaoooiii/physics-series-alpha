#import "/template/physics.typ": *

#ans-chapter([第1節　クライン-ゴルドン方程式])

#answer("s1.1", [1.1], aim: [自然単位系とSIを、$ℏ c$と$ℏ$を使って行き来し、粒子の質量に対応する長さや原子の大きさを求められること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$1 "fm" = 1 slash (197.3 "MeV")$なので、$1 "fm" = 5.07 times 10^(-3) space "MeV"^(-1) = 5.07 times 10^(-9) space "eV"^(-1)$です。時間は$ℏ$をかけて、$1 space "eV"^(-1) -> ℏ slash (1 "eV") = 6.58 times 10^(-16)$~sです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$1 slash m = ℏ c slash (m c^2) = 197.3 slash 105.7 "fm" approx 1.87 "fm"$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$a_0 = 1 slash (m alpha) = 1.87 "fm" times 137.0 approx 256$~fmで、電子の水素原子（$5.29 times 10^4$~fm）の約$1 slash 207$です。エネルギーは
  $ (m alpha^2) / 2 = (105.7 times 10^6 "eV") / (2 times 137.0^2) approx 2.8 times 10^3 "eV" $
  で、約2.8~keVです。どちらも、質量の比$105.7 slash 0.511 approx 207$だけ、小さく・大きくなります。
  ]
]

#answer("s1.2", [1.2], aim: [SIのクライン-ゴルドン方程式を導き、平面波の群速度が粒子の速さになることと、平面波がどの慣性系でも同じ質量のクライン-ゴルドン方程式の解であることを確かめられること。], back: [#box[第29巻]#sym.wj;#box[第3節]のローレンツ変換、#box[第30巻]#sym.wj;#box[第2・3節]の4#sym.wj;元運動量と速度])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$E^2 phi = (ii ℏ partial_t)^2 phi = -ℏ^2 partial_t^2 phi$、$(p c)^2 phi = c^2 (-ii ℏ nabla)^2 phi = -ℏ^2 c^2 nabla^2 phi$なので
  $ -ℏ^2 (partial^2 phi) / (partial t^2) = -ℏ^2 c^2 nabla^2 phi + m^2 c^4 phi $
  です。両辺を$ℏ^2 c^2$で割って並べかえると
  $ (nabla^2 - 1 / c^2 (partial^2) / (partial t^2)) phi - ((m c) / ℏ)^2 phi = 0 $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$E = sqrt((p c)^2 + (m c^2)^2)$を$p$で微分すると
  $ (dif E) / (dif p) = (2 p c^2) / (2 sqrt((p c)^2 + (m c^2)^2)) = (p c^2) / E $
  です。相対論では$p = gamma m v$、$E = gamma m c^2$なので、$p c^2 slash E = v$で、粒子の速さと同じです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$t$と$x$を入れると$p x - E t = gamma (p - V E) x' - gamma (E - V p) t'$なので、$p' = gamma (p - V E)$、$E' = gamma (E - V p)$です（#box[第30巻]の4#sym.wj;元運動量の変換と同じ形）。
  $ E'^2 - p'^2 = gamma^2 ((E - V p)^2 - (p - V E)^2) = gamma^2 (1 - V^2)(E^2 - p^2) = E^2 - p^2 $
  です。どちらの慣性系でも、同じ質量$m$のクライン-ゴルドン方程式の解です。
  ]
]

#answer("s1.3", [1.3], aim: [非相対論の極限でシュレディンガー方程式に戻ることを、ポテンシャルがある場合もふくめて確かめ、近似がよい範囲を判断できること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　本文のステップ5と同じです。#h(1.2pt)$partial_t^2 phi = ee^(-ii m t) (-m^2 psi - 2 ii m partial_t psi + partial_t^2 psi)$をクライン-ゴルドン方程式$-partial_t^2 phi + nabla^2 phi - m^2 phi = 0$に入れると、$m^2 psi$が消えて$2 ii m partial_t psi - partial_t^2 psi + nabla^2 psi = 0$です。#h(1.2pt)$partial_t^2 psi$を落とし、$2 m$で割ると、$ii partial_t psi = -nabla^2 psi slash (2 m)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$(ii partial_t - V) phi = ee^(-ii m t) (m + ii partial_t - V) psi$です（$ii partial_t ee^(-ii m t) = m ee^(-ii m t)$）。もう1~回かけると
  $ (ii partial_t - V)^2 phi = ee^(-ii m t) (m^2 + 2 m (ii partial_t - V) + (ii partial_t - V)^2) psi $
  です。右辺は$ee^(-ii m t) (-nabla^2 + m^2) psi$なので、$m^2 psi$が消えて
  $ 2 m (ii partial_t - V) psi + (ii partial_t - V)^2 psi = -nabla^2 psi $
  です。$(ii partial_t - V) psi$は運動エネルギーくらいの大きさなので、2#sym.wj;乗の項は$2 m (ii partial_t - V) psi$よりずっと小さく、落とせます。

  $2 m$で割ると、$ii partial_t psi = -nabla^2 psi slash (2 m) + V psi$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　比はおよそ（運動エネルギー）$slash (2 m) = 1.0 slash (2 times 0.511) approx 1.0$で、小さくありません。この電子の速さは光の速さの約94%で、シュレディンガー方程式は使えません。
  ]
]
