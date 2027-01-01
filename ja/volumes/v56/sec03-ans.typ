#import "/template/physics.typ": *

#ans-chapter([第3節　核力])

#answer("s3.1", [3.1], aim: [湯川の場が方程式を満たすことを、フーリエ変換の積分と、球対称なラプラシアンの両方から確かめ、流束が減ることで力が遠くまで届かないことを読み取り、結合エネルギーの事実ともつなげられること。], back: [#box[第2巻第7節]のオイラーの公式と#box[第2節]ステップ3の核力の届く範囲])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$sin k r = (ee^(ii k r) - ee^(-ii k r)) slash (2 ii)$と、#h(1.2pt)$integral_0^infinity ee^(-(mu minus.plus ii k) r) dif r = 1 slash (mu minus.plus ii k)$から
  $ integral_0^infinity ee^(-mu r) sin k r dif r = 1 / (2 ii) (1 / (mu - ii k) - 1 / (mu + ii k)) = 1 / (2 ii) (2 ii k) / (mu^2 + k^2) = k / (k^2 + mu^2) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$r phi = (g slash (4 pi)) ee^(-mu r)$を2~回微分すると
  $ (dif^2 (r phi)) / (dif r^2) = g / (4 pi) mu^2 ee^(-mu r) = mu^2 r phi $
  なので、#h(1.2pt)$nabla^2 phi = mu^2 phi$で、$(nabla^2 - mu^2) phi = 0$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$-upright(d) phi slash upright(d) r = (g slash (4 pi)) ee^(-mu r) (1 slash r^2 + mu slash r)$なので、球面を通る流束は
  $ 4 pi r^2 times g / (4 pi) ee^(-mu r) (1 / r^2 + mu / r) = g (1 + mu r) ee^(-mu r) $
  です。$r -> 0$では原点の源の強さ$g$に、$r -> infinity$では0になります。方程式を
  $ nabla dot (-nabla phi) = g delta^3 (bold(r)) - mu^2 phi $
  と書くと、原点を出た流束$g$が、まわりの$-mu^2 phi$（負の源）に吸い取られて減っていくことがわかります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　核子どうしが、離れていてもすべて引き合うなら、結合エネルギーは核子の組の数$A (A - 1) slash 2$に比例し、$B slash A$は$A$とともに大きくなるはずです。$B slash A$がほぼ一定なのは、1~つの核子がすぐ隣の核子とだけ結びつくからで、核力が届くのは、核子どうしの間隔（1〜2~fm）ほどまでです。（3）で$r -> infinity$の値が0になることと合っています。
  ]
]

#answer("s3.2", [3.2], aim: [到達距離と粒子の質量の関係$a = ℏ slash (m c)$を導いて使い、湯川の予言の大きさと、湯川型の力が距離とともにどれだけ速く弱まるかを、数で確かめられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$a = 197.3 slash 783 "fm" med approx 0.25$~fmです。図3.1でポテンシャルが正になる0.64~fmより内側の、芯と同じ程度の短さです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$omega^2 slash c^2 = k^2 + mu^2$の両辺に$ℏ^2 c^2$をかけ、$E = ℏ omega$、$p = ℏ k$とすると
  $ E^2 = (p c)^2 + (ℏ c mu)^2 $
  です。エネルギー運動量関係とくらべると、$m c^2 = ℏ c mu$なので
  $ a = 1 / mu = ℏ / (m c) $
  です。湯川が見積もった到達距離2~fmでは
  $ m c^2 = (197.3 "MeV·fm") / (2 "fm") approx 98.7 "MeV", quad 98.7 / 0.511 approx 193 $
  で、電子の約200~倍です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$ee^(-1 slash 1.41) approx 0.49$、$ee^(-3 slash 1.41) approx 0.12$、$ee^(-10 slash 1.41) approx 8.3 times 10^(-4)$です。10~fm離れると、同じ強さのクーロン型の1000#sym.wj;分の1ほどになります。
  ]
]

#answer("s3.3", [3.3], aim: [湯川ポテンシャルのフーリエ変換をボルン近似に使い、散乱の角度分布の広がりが$mu$で決まることを確かめられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　ステップ3から$tilde(V)(q) = -(g^2 slash (4 pi)) times 4 pi slash (q^2 + mu^2) = -g^2 slash (q^2 + mu^2)$なので
  $ f = -m / (2 pi ℏ^2) tilde(V)(q) = (m g^2) / (2 pi ℏ^2 (q^2 + mu^2)) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$q = 2 k sin(theta slash 2) <= 2 k$なので、$k << mu$なら$q^2 << mu^2$です。$f approx m g^2 slash (2 pi ℏ^2 mu^2)$となり、散乱角によりません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$dif sigma slash upright(d) Omega prop 1 slash (q^2 + mu^2)^2$が真正面（$q = 0$）の$1 slash 4$になるのは、$q^2 + mu^2 = 2 mu^2$、つまり$q = mu$のときです。$sin(theta slash 2) = mu slash (2 k) = 0.709 slash 2.0 approx 0.3545$なので、$theta approx 41.5 degree$です。
  ]
]
