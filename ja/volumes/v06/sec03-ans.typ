#import "/template/physics.typ": *

#ans-chapter([第3節　2体問題と換算質量])

#block(breakable:false)[
#answer("s3.1", [3.1], aim: [2つの運動方程式から、重心と相対位置の運動方程式を導くこと。一様な重力があっても相対運動は変わらないことを確かめること。換算質量を計算し、一方がずっと重いと換算質量が軽いほうの質量に近づくことを確かめること。])[
  #strong[(1)]　運動方程式は
  $ m_1 bold(r)''_1 = bold(F)(bold(r)) + m_1 bold(g), quad m_2 bold(r)''_2 = -bold(F)(bold(r)) + m_2 bold(g) $
  です。2つを足すと $bold(F)$ が打ち消し合い、$M bold(R)'' = M bold(g)$ です。重心は、質量 $M$ の1つの物体が重力だけを受けるときと同じ運動をします。2つの式をそれぞれの質量で割って引くと
  $ bold(r)'' = bold(r)''_1 - bold(r)''_2 = (bold(F) / m_1 + bold(g)) - (-bold(F) / m_2 + bold(g)) = (1 / m_1 + 1 / m_2) bold(F) $
  で、$bold(g)$ は消えます。両辺に $mu = m_1 m_2 \/ (m_1 + m_2)$ をかけると $mu bold(r)'' = bold(F)(bold(r))$ で、重力がないときと同じです。

  #strong[(2)]　陽子の質量を $1836 m_upright(e)$ とすると
  $ mu = (m_upright(e) times 1836 m_upright(e)) / (m_upright(e) + 1836 m_upright(e)) = 1836 / 1837 m_upright(e) approx 0.99946 m_upright(e) $
  です。電子の質量より、約 0.05% 小さくなります。
]
]

#block(breakable:false)[
#answer("s3.2", [3.2], aim: [重心の位置を、相対位置と質量の比から求めること。])[
  太陽を物体 2、木星を物体 1 とすると、太陽の中心から重心までの距離は $(m_1 \/ M) r$ なので
  $ (1.90 times 10^27) / (1.99 times 10^30 + 1.90 times 10^27) times 7.78 times 10^11 approx 7.42 times 10^8 "m" $
  です。太陽の半径 $6.96 times 10^8$~m より少し大きく、重心は太陽の表面のすぐ外にあります。太陽は、この点のまわりを、木星の公転と同じ約12年の周期で回ります。
]
]

#block(breakable:false)[
#answer("s3.3", [3.3], aim: [相対運動の運動方程式を、換算質量を使って円運動に当てはめ、周期を求めること。])[
  #study-ref("read-9")[解説例「同じ質量の2つの星」]から $omega = sqrt(2 G m \/ d^3)$ です。
  $ omega = sqrt((2 times 6.67 times 10^(-11) times 2.0 times 10^30) / (1.0 times 10^11)^3) approx 5.17 times 10^(-7) "rad/s" $
  なので、周期は
  $ T = (2 pi) / omega approx 1.2 times 10^7 "s" $
  です。1日は $8.64 times 10^4$~s なので、約 $1.4 times 10^2$ 日です。
]
]

#block(breakable:false)[
#answer("s3.4", [3.4], aim: [重心のまわりの角運動量が、相対運動の角運動量 $mu bold(r) times bold(v)$ になることを示し、中心力のもとで保存されることを説明すること。])[
  #strong[(1)]　時刻で微分すると、$bold(v)'_1 = (m_2 \/ M) bold(v)$、$bold(v)'_2 = -(m_1 \/ M) bold(v)$ です。したがって
  $ bold(L)' = m_1 (m_2 / M)^2 bold(r) times bold(v) + m_2 (m_1 / M)^2 bold(r) times bold(v) = (m_1 m_2 (m_2 + m_1)) / M^2 bold(r) times bold(v) = mu bold(r) times bold(v) $
  です（2つ目の項では、マイナスどうしの積が正になります）。

  #strong[(2)]　$mu bold(r) times bold(v)$ を時刻で微分すると、$bold(v) times bold(v) = bold(0)$ なので、相対運動の運動方程式 $mu (upright(d) bold(v) \/ upright(d) t) = bold(F)$ を使って $bold(r) times mu (upright(d) bold(v) \/ upright(d) t) = bold(r) times bold(F)$ です。$bold(F)$ が $bold(r)$ と平行なら、この外積は $bold(0)$ です。第5巻第5節の中心力の場合と同じで、$bold(L)'$ は変わりません。
]
]
