#import "/template/physics.typ": *

#ans-chapter([第6節　ラグランジュ方程式を使う])

#block(breakable:false)[
#answer("s6.1", [6.1], aim: [位置が時刻にもよる一般化座標で、ラグランジュ方程式を立てて解くこと。拘束の力が式に出てこない理由を、ずらす向きとの関係で説明すること。拘束が動くと、力学的エネルギーが保存されないことを見ること。])[
  #strong[(1)]　第1節の#study-ref("read-1")[解説例「平面の極座標と、回る棒の上のビーズ」]から $T = (1 \/ 2) m (dot(r)^2 + r^2 omega^2)$ で、水平な面の上なので重力のポテンシャルエネルギーは変わらず、$U = 0$ とできます。$L = (1 \/ 2) m (dot(r)^2 + r^2 omega^2)$ です。$partial L \/ partial dot(r) = m dot(r)$、$partial L \/ partial r = m r omega^2$ なので
  $ m dot.double(r) = m r omega^2, quad "つまり" quad dot.double(r) = omega^2 r $
  です。

  #strong[(2)]　$r = r_0 cosh omega t$ を微分すると、$dot(r) = r_0 omega sinh omega t$、$dot.double(r) = r_0 omega^2 cosh omega t = omega^2 r$ で、方程式を満たします。$t = 0$ では $cosh 0 = 1$、$sinh 0 = 0$ なので、$r = r_0$、$dot(r) = 0$ です。ビーズは、外へ向かってどんどん速くなります。運動エネルギー $(1 \/ 2) m r_0^2 omega^2 (sinh^2 omega t + cosh^2 omega t)$ は増え続けますが、それは回る棒の垂直抗力が、ビーズに仕事をするからです。

  #strong[(3)]　ずらすのは同じ時刻の動き方どうしなので、$r$ をずらす向きは、その時刻の棒の向きです。垂直抗力は棒に垂直なので、ずらしたときに仕事をせず、作用の1次の変わり方に入りません（ステップ5）。そのため、実際の運動は、棒の上の動き方の中で作用を停留させます。停留するかどうかは座標によらないので、$r$ で書いた作用 $integral L(r, dot(r)) dif t$ も停留し、$r$ のラグランジュ方程式が成り立ちます（ステップ1）。(2) で見たとおり、垂直抗力は実際の動きでは仕事をしますが、条件になるのは、ずらしたときの仕事が0であることだけです。
]
]

#pagebreak(weak:true)
#answer("s6.2", [6.2], aim: [支点が動く振り子で、時刻を含むラグランジアンから運動方程式を出すこと。項の打ち消し合いを、1つずつ確かめること。])[
  #strong[(1)]　おもりの高さは $y = -ell cos theta$ なので、$U = -m g ell cos theta$ です。確認問題1.2の $T$ と合わせて
  $ L = 1 / 2 m (A^2 omega^2 sin^2 omega t - 2 A omega ell dot(theta) sin omega t cos theta + ell^2 dot(theta)^2) + m g ell cos theta $
  です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$dot(theta)$ で偏微分すると
  $ (partial L) / (partial dot(theta)) = m (ell^2 dot(theta) - A omega ell sin omega t cos theta) $
  です。これを時刻で微分します。$sin omega t$ と $cos theta$ の両方が時刻とともに変わるので、積の微分から
  $ upright(d) / (upright(d) t) (partial L) / (partial dot(theta)) = m (ell^2 dot.double(theta) - A omega^2 ell cos omega t cos theta + A omega ell dot(theta) sin omega t sin theta) $
  です。一方、$theta$ で偏微分すると
  $ (partial L) / (partial theta) = m A omega ell dot(theta) sin omega t sin theta - m g ell sin theta $
  です。引き算すると、$A omega ell dot(theta) sin omega t sin theta$ の項が打ち消し合い
  $ m ell^2 dot.double(theta) - m A omega^2 ell cos omega t cos theta + m g ell sin theta = 0 $
  です。$m ell$ で割って移項すると、$ell dot.double(theta) = A omega^2 cos omega t cos theta - g sin theta$ です。$A = 0$ なら、ふつうの振り子の式に戻ります。
  ]
]

#block(breakable:false)[
#answer("s6.3", [6.3], aim: [一般化座標が2つあるとき、座標ごとにラグランジュ方程式を立てること。特別な解（円錐振り子）を、方程式に入れて確かめること。])[
  #strong[(1)]　$U = -m g ell cos theta$ なので
  $ L = 1 / 2 m ell^2 (dot(theta)^2 + dot(phi)^2 sin^2 theta) + m g ell cos theta $
  です。$theta$ については、$partial L \/ partial dot(theta) = m ell^2 dot(theta)$、$partial L \/ partial theta = m ell^2 dot(phi)^2 sin theta cos theta - m g ell sin theta$ なので
  $ m ell^2 dot.double(theta) = m ell^2 dot(phi)^2 sin theta cos theta - m g ell sin theta $
  です。$phi$ については、$partial L \/ partial dot(phi) = m ell^2 dot(phi) sin^2 theta$、$partial L \/ partial phi = 0$ なので
  $ upright(d) / (upright(d) t) (m ell^2 dot(phi) sin^2 theta) = 0 $
  です。

  #strong[(2)]　$theta = theta_0$ が一定なら、$phi$ の方程式から $dot(phi) sin^2 theta_0$ が一定、つまり $dot(phi)$ が一定です。$theta$ の方程式で $dot.double(theta) = 0$ とすると、$dot(phi)^2 sin theta_0 cos theta_0 = (g \/ ell) sin theta_0$ です。$sin theta_0 != 0$ で割って
  $ dot(phi)^2 = g / (ell cos theta_0) $
  です。円錐振り子の回る角速度として、力のつり合いから求める式と同じです。
]
]
