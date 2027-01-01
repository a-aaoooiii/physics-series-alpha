#import "/template/physics.typ": *

#ans-chapter([第3節　エネルギーの保存])

#block(breakable:false)[
#answer("s3.1", [3.1], aim: [エネルギー関数を定義から計算すること。ラグランジアンが時刻を含むとき、エネルギー関数が $-partial L \/ partial t$ の割合で変わることを、運動方程式から確かめること。])[
  #strong[(1)]　$partial L \/ partial dot(r) = m dot(r)$、$partial L \/ partial dot(phi) = m r^2 dot(phi)$ なので
  $ h & = dot(r) dot m dot(r) + dot(phi) dot m r^2 dot(phi) - L = m dot(r)^2 + m r^2 dot(phi)^2 - 1 / 2 m (dot(r)^2 + r^2 dot(phi)^2) + U(r) \
  & = 1 / 2 m (dot(r)^2 + r^2 dot(phi)^2) + U(r) $
  で、運動エネルギーとポテンシャルエネルギーの和、つまり力学的エネルギーです。

  #strong[(2)]　$partial L \/ partial dot(x) = m dot(x)$ なので、$h = m dot(x)^2 - L = (1 \/ 2) m dot(x)^2 + (1 \/ 2) k(t) x^2$ です。時刻で微分し、運動方程式 $m dot.double(x) = -k(t) x$ を使うと
  $ (dif h) / (dif t) = dot(x) (m dot.double(x) + k(t) x) + 1 / 2 dot(k) x^2 = 1 / 2 dot(k) x^2 $
  です。$L$ が時刻を含むのは $k(t)$ の部分だけなので、これは $-partial L \/ partial t$ と一致します。$dot(k) > 0$ なら、$x=0$ の瞬間は $upright(d)h \/ upright(d)t=0$ です。$x != 0$ なら $upright(d)h \/ upright(d)t>0$ で、$h$ は増えます。

  ばねを硬くしていく人が、振動子に仕事をしているからです。
]
]

#pagebreak(weak:true)
#answer("s3.2", [3.2], aim: [位置が時刻にもよる系で、エネルギー関数は一定でも力学的エネルギーは変わることを確かめ、その増えた分が回す側のした仕事であることを確かめること。])[
  #strong[(1)]　$partial L \/ partial dot(r) = m dot(r)$ なので、エネルギー関数は次の式です。
  $ h = m dot(r)^2 - L = 1 / 2 m (dot(r)^2 - omega^2 r^2) $
  $r = r_0 cosh omega t$、$dot(r) = r_0 omega sinh omega t$ を入れると、$cosh^2 - sinh^2 = 1$ から
  $ h = 1 / 2 m r_0^2 omega^2 (sinh^2 omega t - cosh^2 omega t) = -1 / 2 m r_0^2 omega^2 $
  で、時刻によりません。

  #strong[(2)]　力学的エネルギーは、上の運動を入れて
  $ E = 1 / 2 m (dot(r)^2 + omega^2 r^2) = 1 / 2 m r_0^2 omega^2 (sinh^2 omega t + cosh^2 omega t) $
  です。$sinh^2 x + cosh^2 x = cosh 2 x$ なので
  $ E = 1 / 2 m r_0^2 omega^2 cosh 2 omega t $
  です。時刻0では $cosh 0 = 1$ です。重力と面の垂直抗力は仕事をしないので、棒がビーズにした仕事は、力学的エネルギーの増えた分です。

  $cosh 2 x - 1 = 2 sinh^2 x$ を使うと
  $ E(t) - E(0) = 1 / 2 m r_0^2 omega^2 (cosh 2 omega t - 1) = m r_0^2 omega^2 sinh^2 omega t $
  です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$omega ell_z = m r^2 omega^2 = m r_0^2 omega^2 cosh^2 omega t$ です。$cosh 2 x = 2 cosh^2 x - 1$ を使うと
  $ E - omega ell_z = 1 / 2 m r_0^2 omega^2 (cosh 2 omega t - 2 cosh^2 omega t) = -1 / 2 m r_0^2 omega^2 = h $
  で、本文ステップ6の $h = E - Omega ell_z$ と同じ関係です。$omega ell_z$ の増えた分は
  $ omega (ell_z (t) - ell_z (0)) = m r_0^2 omega^2 (cosh^2 omega t - 1) = m r_0^2 omega^2 sinh^2 omega t $
  で、(2) で求めた棒の仕事と一致します。棒のした仕事は $omega ell_z$ の増えた分で、$omega ell_z$ そのものではありません。
  ]
]
