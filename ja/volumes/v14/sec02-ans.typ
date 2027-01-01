#import "/template/physics.typ": *

#ans-chapter([第2節　ハミルトニアンと正準方程式])

#answer("s2.1", [2.1], aim: [ラグランジアンからハミルトニアンを作り、正準方程式が振り子の運動方程式になることを確かめること。$H$ の保存から、振れの大きさを求めること。])[
  #strong[(1)]　$p_theta = partial L \/ partial dot(theta) = m ell^2 dot(theta)$ なので、$dot(theta) = p_theta \/ \(m ell^2\)$ です。
  $ H = p_theta dot(theta) - L = p_theta^2 / (m ell^2) - p_theta^2 / (2 m ell^2) - m g ell cos theta = p_theta^2 / (2 m ell^2) - m g ell cos theta $
  です。

  #strong[(2)]　正準方程式は
  $ dot(theta) = (partial H) / (partial p_theta) = p_theta / (m ell^2), quad dot(p)_theta = -(partial H) / (partial theta) = -m g ell sin theta $
  です。1つめの式を時刻で微分すると $dot(p)_theta = m ell^2 dot.double(theta)$ です。これを2つめの式に入れて $m ell^2$ で割ると、$dot.double(theta) = -(g \/ ell) sin theta$ です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$H$ は時刻を含まないので一定です。最下点（$theta = 0$）では
  $ H = 0.70^2 / (2 times 0.50 times 1.0^2) - 0.50 times 9.8 times 1.0 = 0.49 - 4.9 = -4.41 "J" $
  です。いちばん大きく振れたところでは $p_theta = 0$ なので、$-4.9 cos theta_"max" = -4.41$ から $cos theta_"max" = 0.90$ で、$theta_"max" approx 0.45$~rad（約 26°）です。

  電卓がなくても、小さい角の近似 $cos theta approx 1 - theta^2 \/ 2$（第2巻第4節）から $theta_"max"^2 approx 2 times (1 - 0.90) = 0.20$ で、$theta_"max" approx 0.45$~rad です。
  ]
]

#block(breakable:false)[
#answer("s2.2", [2.2], aim: [位置が時刻にもよる系で、ハミルトニアンは一定でも運動エネルギーは変わることを、正準方程式の解で確かめること。])[
  #strong[(1)]　$p = m dot(r)$ なので
  $ H = p dot(r) - L = p^2 / m - 1 / 2 m ((p / m)^2 + omega^2 r^2) = p^2 / (2 m) - 1 / 2 m omega^2 r^2 $
  です。正準方程式は $dot(r) = partial H \/ partial p = p \/ m$、$dot(p) = -partial H \/ partial r = m omega^2 r$ です。

  #strong[(2)]　$dot(r) = r_0 omega sinh omega t = p \/ m$、$dot(p) = m r_0 omega^2 cosh omega t = m omega^2 r$ で、どちらの式も満たします。$H$ に入れると、$cosh^2 - sinh^2 = 1$ から
  $ H = 1 / 2 m r_0^2 omega^2 (sinh^2 omega t - cosh^2 omega t) = -1 / 2 m omega^2 r_0^2 $
  で、時刻によりません。

  #strong[(3)]　$sinh^2 x + cosh^2 x = cosh 2 x$ を使うと
  $ T = 1 / 2 m (dot(r)^2 + omega^2 r^2) = 1 / 2 m r_0^2 omega^2 (sinh^2 omega t + cosh^2 omega t) = 1 / 2 m r_0^2 omega^2 cosh 2 omega t $
  です。$t > 0$ では $cosh 2 omega t$ は増え続けるので、$T$ は増えます。棒がビーズを押して仕事をするからです。
]
]

#block(breakable:false)[
#answer("s2.3", [2.3], aim: [中心力のハミルトニアンで、循環座標の運動量を定数として入れ、自由度1の問題として円軌道を求めること。])[
  #strong[(1)]　ステップ5と同じく
  $ H = p_r^2 / (2 m) + p_phi^2 / (2 m r^2) - alpha / r $
  です。$H$ は $phi$ を含まないので、$dot(p)_phi = -partial H \/ partial phi = 0$ で、$p_phi$ は一定です。

  #strong[(2)]　$p_phi$ を定数とみると、$H = p_r^2 \/ (2 m) + U_"eff" (r)$、$U_"eff" = p_phi^2 \/ \(2 m r^2\) - alpha \/ r$ です。円軌道では $r$ が変わらないので、$p_r = m dot(r) = 0$ がずっと続き、$dot(p)_r = 0$ です。正準方程式から
  $ dot(p)_r = -(partial H) / (partial r) = p_phi^2 / (m r^3) - alpha / r^2 = 0 $
  なので、$r_0 = p_phi^2 \/ (m alpha)$ です。$p_phi=0$ では $dot(p)_r=-alpha \/ r^2<0$ で、円軌道にはなりません。

  #strong[(3)]　$dot(phi) = partial H \/ partial p_phi = p_phi \/ \(m r_0^2\)$ です。$r_0 = p_phi^2 \/ (m alpha)$ を入れると
  $ dot(phi) = p_phi / m times (m alpha)^2 / p_phi^4 = (m alpha^2) / p_phi^3 $
  です。角速度の符号は $p_phi$ と同じで、正にも負にもなります。
]
]
