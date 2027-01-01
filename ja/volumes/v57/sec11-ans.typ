#import "/template/physics.typ": *

#ans-chapter([第11節　ヒッグス機構])

#answer("s11.1", [11.1], aim: [メキシコの帽子の形のポテンシャルで、原点が極大であることと、ヒッグス粒子の自己結合を確かめ、測った質量からポテンシャルの定数を求められること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$s = abs(phi)^2 >= 0$として$V(s) = -mu^2 s + lambda s^2$です。$s = 0$での傾きは$upright(d) V slash upright(d) s = -mu^2 < 0$なので、$s$を0から増やすと$V$は下がります。$s$はどの向きにずれても増えるので、$phi = 0$はどの向きにも下がる極大（山の頂上）です。$mu^2 < 0$なら傾きは$-mu^2 > 0$で、$V$は$phi = 0$で最小になり、真空は対称なままです。このとき2~つの場は、どちらも質量$sqrt(-mu^2)$の粒子になります（#box[第51巻]と同じ形です）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$chi = 0$として、$(v + h)^4 = v^4 + 4 v^3 h + 6 v^2 h^2 + 4 v h^3 + h^4$です。#h(1.2pt)$-(mu^2 slash 2)(v + h)^2$には3#sym.wj;次の項がないので、3#sym.wj;次の項は
  $ lambda / 4 times 4 v h^3 = lambda v h^3 $
  だけです。3~つの$h$が1#sym.wj;点で結合する強さは$lambda v$に比例し、$lambda v = m_h^2 slash (2 v)$と書けるので、ヒッグス粒子の質量で決まります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$m_h = sqrt(2 lambda) v$から
  $ lambda = m_h^2 / (2 v^2) = 125.2^2 / (2 times 246.2^2) approx 0.129, quad mu = m_h / sqrt(2) = 125.2 / 1.414 "GeV" med approx 88.5 "GeV" $
  です。
  ]
]

#answer("s11.2", [11.2], aim: [真空のまわりで共変微分を計算してゲージ粒子の質量を確かめ、位相がゲージ場に取りこまれることと、大域的な対称性の場合との違いを説明できること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$v$は定数なので、#h(1.2pt)$partial_mu phi = partial_mu h slash sqrt(2)$です。よって
  $ D_mu phi = (partial_mu h - ii q A_mu (v + h)) / sqrt(2), quad (D_mu phi)^* = (partial_mu h + ii q A_mu (v + h)) / sqrt(2) $
  です。かけると、$h$と$A_mu$が実数なので交差の項$plus.minus ii q A (v + h) partial h$が打ち消し
  $ (D_mu phi)^* (D^mu phi) = 1 / 2 partial_mu h thin partial^mu h + 1 / 2 q^2 (v + h)^2 A_mu A^mu $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　ゲージ変換では$A_mu -> A_mu + partial_mu Lambda$なので、$Lambda = -theta slash q$では
  $ A'_mu = A_mu - 1 / q partial_mu theta $
  です。位相$theta$（南部-ゴールドストーン粒子の場）は消えたのではなく、ゲージ場の中に取りこまれています。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　ゲージ場がなければ、ステップ2のとおり、質量$m_h = sqrt(2) mu$の$h$と、質量0の南部-ゴールドストーン粒子$chi$が残ります。ゲージ場があると、$chi$はゲージ変換で消せて、その自由度は質量$q v$のゲージ粒子の縦の偏りになり、質量0のスカラーの粒子は残りません。自由度は、破れる前は複素スカラー場の2~つと質量0のゲージ粒子の2~つで4~つ、破れたあとは$h$の1~つと質量をもつゲージ粒子の3~つで4~つで、数は変わりません。
  ]
]

#answer("s11.3", [11.3], aim: [光子の場の結合が電荷の式になることを示し、結合の値からZボソンの質量を求め、ヒッグス場との結合を質量から求められること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　入れると、$A_mu$の係数は
  $ g sin theta_"W" T^3 + g' cos theta_"W" Y / 2 $
  です。
  $ sin theta_"W" = g' slash sqrt(g^2 + g'^2), quad cos theta_"W" = g slash sqrt(g^2 + g'^2) $
  なので、どちらの項の係数も$g g' slash sqrt(g^2 + g'^2)$になり
  $ (g g') / sqrt(g^2 + g'^2) (T^3 + Y / 2) = e (T^3 + Y / 2), quad e = (g g') / sqrt(g^2 + g'^2) = g sin theta_"W" $
  です。光子は電荷$Q = T^3 + Y slash 2$に比例して結合します。真空の値をもつ下の成分では$T^3 + Y slash 2 = -1 slash 2 + 1 slash 2 = 0$なので、$D_mu chevron.l Phi chevron.r$に$A_mu$の項は現れず、光子の質量の項$A_mu A^mu$は出ません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$g^2 + g'^2 = 0.4264 + 0.1282 = 0.5546$なので
  $ M_"Z" = sqrt(0.5546) times 246.2 / 2 "GeV" med approx 0.7447 times 123.1 "GeV" med approx 91.7 "GeV" $
  です。$cos theta_"W" = 0.653 slash 0.7447 approx 0.877$で、$M_"W" = g v slash 2 approx 80.4$~GeVを$0.877$でわっても同じ値になります。測った値91.2~GeVとの0.5%ほどの差は、高い次の補正で説明されます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$y_f = sqrt(2) m_f slash v$から
  $ y_b = (1.414 times 4.18) / 246.2 approx 0.024, quad y_tau = (1.414 times 1.777) / 246.2 approx 0.0102 $
  で、比は質量の比と同じ$4.18 slash 1.777 approx 2.35$です。
  ]
]
