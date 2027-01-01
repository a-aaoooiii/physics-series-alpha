#import "/template/physics.typ": *

#ans-chapter([第9節　対称こま])

#answer("s9.1", [9.1], aim: [保存される一般化運動量が、角運動量の鉛直な成分と、こまの軸の向きの成分であることを、オイラー角の式から確かめること。また、$p_phi$ から道筋を読むこと。])[
  #strong[(1)]　$bold(e)_z$ の物体の軸の成分を使うと
  $ bold(L) dot bold(e)_z = I_1 omega_1 sin theta sin psi + I_1 omega_2 sin theta cos psi + I_3 omega_3 cos theta $
  です。$omega_1 sin psi + omega_2 cos psi$ に第6節の式を入れると、$dot(theta)$ の項は $cos psi sin psi - sin psi cos psi = 0$ で消え、$dot(phi) sin theta (sin^2 psi + cos^2 psi) = dot(phi) sin theta$ が残ります。したがって
  $ bold(L) dot bold(e)_z = I_1 dot(phi) sin^2 theta + I_3 omega_3 cos theta = p_phi $
  です。

  #strong[(2)]　$bold(e)_3$ は $bold(e)_1$、$bold(e)_2$ に垂直な単位ベクトルなので、$bold(L) dot bold(e)_3 = I_3 omega_3 = p_psi$ です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　はじめ $theta = 50 degree$、$dot(phi) = -0.5$ なので、ステップ2の式から
  $ p_phi = I_1 dot(phi) sin^2 theta + p_psi cos theta = -0.5 times 0.5868 + 3 times 0.6428 approx 1.635 $
  です。$dot(phi)$ の分子は、両端で
  $ p_phi - p_psi cos 50 degree = 1.635 - 1.928 = -0.293, quad p_phi - p_psi cos 77 degree = 1.635 - 0.675 = 0.960 $
  で、分母 $I_1 sin^2 theta$ は正なので、$dot(phi)$ は $50 degree$ で負、$77 degree$ で正です。軸の先は、高いところでは逆向きに、低いところでは前向きに進み、輪を描きます（ステップ5の2つめの場合）。
  ]
]

#pagebreak(weak:true)
#answer("s9.2", [9.2], aim: [一定の傾きの歳差運動の2次方程式を、実際の数値で解くこと。速いこまの近似がどのくらい正しいかを確かめること。$I_1$ は平行軸の定理で出すこと。])[
  まず、$I_1 = 4.0 times 10^(-5) + 0.10 times 0.040^2 = 2.0 times 10^(-4)$~kg·m² です（支点のまわり。平行軸の定理から）。

  #strong[(1)]　回る速さの項と、根号の中で引く項は
  $ I_3 omega_3 = 5.0 times 10^(-5) times 188 = 9.40 times 10^(-3) "kg" dot "m"^2"/s" $
  $ 4 I_1 M g d cos 60 degree = 4 times 2.0 times 10^(-4) times 0.10 times 9.8 times 0.040 times 0.5 = 1.568 times 10^(-5) $
  です。根号の中とその平方根は
  $ 8.836 times 10^(-5) - 1.568 times 10^(-5) = 7.268 times 10^(-5), quad sqrt(7.268 times 10^(-5)) = 8.525 times 10^(-3) $
  で、分母は $2 I_1 cos 60 degree = 2.0 times 10^(-4)$ なので
  $ dot(phi)_"遅" = ((9.40 - 8.525) times 10^(-3)) / (2.0 times 10^(-4)) approx 4.4 "rad/s", quad dot(phi)_"速" = ((9.40 + 8.525) times 10^(-3)) / (2.0 times 10^(-4)) approx 90 "rad/s" $
  です。

  #strong[(2)]　$M g d \/ (I_3 omega_3) = 0.0392 \/ (9.40 times 10^(-3)) approx 4.2$~rad/s で、正確な値より約 5% 小さくなります。ステップ7の $x = 1.568 \/ 8.836 approx 0.18$ が、1よりずっと小さいとまでは言えないからです。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　根号の中が0以上なので、$I_3 omega_3 >= sqrt(1.568 times 10^(-5)) approx 3.96 times 10^(-3)$ で
  $ omega_3 >= (3.96 times 10^(-3)) / (5.0 times 10^(-5)) approx 79 "rad/s" $
  です（1秒に約 13 回転）。
  ]
]

#block(breakable:false)[
#answer("s9.3", [9.3], aim: [鉛直に立って回るこまの有効ポテンシャルを2次まで近似し、2次の項が消える境目では、近似前の式で谷かどうかを調べること。])[
  #strong[(1)]　$p_phi = p_psi = p$ とすると、1つめの項は $p^2 (1 - cos theta)^2 \/ (2 I_1 sin^2 theta)$ です。与えられた式から
  $ (1 - cos theta) / (sin theta) = (2 sin^2 (theta \/ 2)) / (2 sin(theta \/ 2) cos(theta \/ 2)) = tan(theta \/ 2) approx theta / 2 $
  なので、1つめの項は $p^2 theta^2 \/ (8 I_1)$ です。$cos theta approx 1 - theta^2 \/ 2$ と合わせて
  $ U_"eff" approx M g d + (p^2 / (8 I_1) - (M g d) / 2) theta^2 $
  です。

  #strong[(2)]　2次の項だけで $theta=0$ が谷の底だとわかるのは、$theta^2$ の係数が正のときです。つまり $p^2 > 4 I_1 M g d$ です。$p = I_3 omega_3$ なので
  $ |omega_3| > (2 sqrt(I_1 M g d)) / I_3 . $
  逆に、2次の係数が負なら谷ではありません。境目では $p^2=4 I_1 M g d$ です。(1) の近似の前に戻り、$sin^2 theta=(1-cos theta)(1+cos theta)$ を使います。
  $ (U_"eff" (theta)-U_"eff" (0))/(M g d)
    &= (2(1-cos theta))/(1+cos theta) + cos theta - 1 \
    &= (1-cos theta)^2/(1+cos theta). $
  わずかでも傾くと正なので、境目も谷です。ただし、角の2乗に比例する項はなく、4乗の項から始まります。

  #strong[(3)]　$I_1 M g d = 2.0 times 10^(-4) times 0.0392 = 7.84 times 10^(-6)$ で、その平方根は $2.8 times 10^(-3)$ です。したがって境目は $|omega_3| = 2 times 2.8 times 10^(-3) \/ (5.0 times 10^(-5)) = 112$~rad/s（1秒に約 18 回転）です。この値を下回ると、鉛直に立った状態は小さな傾きに対して不安定になります。
]
]
