#import "/template/physics.typ": *

#ans-chapter([第5節　分子の振動])

#block(breakable:false)[
#answer("s5.1", [5.1], aim: [第4節の方法で、3つの原子の伸び縮みの基準振動を求め、平行移動を角振動数0の形として見分けること。])[
  #strong[(1)]　本文ステップ1・2で、$m_1 = m_2 = m$ とした場合です。行列式は
  $ det(K - omega^2 M) = (k - m omega^2) omega^2 (m^2 omega^2 - 3 k m) $
  で、これが0になるのは
  $ omega^2 = 0, quad k / m, quad (3 k) / m $
  です。したがって角振動数は $0$、$sqrt(k / m)$、$sqrt((3 k) / m)$
  です。

  #strong[(2)]　ステップ3の形で $m_1 = m_2$ とすると、$omega = 0$ は $(1, 1, 1)$、$omega^2 = k \/ m$ は $(1, 0, -1)$、$omega^2 = 3 k \/ m$ は $(1, -2, 1)$ です。$(1, 1, 1)$ は3つの原子が同じだけずれる平行移動で、ばねが伸びないので角振動数が0です。確かめると、たとえば $(K - (3 k \/ m) M)(1, -2, 1)$ の1行目は $(k - 3 k) - k(-2) = 0$ です。
]
]

#block(breakable:false)[
#answer("s5.2", [5.2], aim: [平行移動と回転の動き方を引いて、分子の基準振動の数を数えること。直線の分子では回転が2つしかないことに注意すること。])[
  #strong[(1)]　直線でない4個の原子なので、$3 times 4 - 6 = 6$ です。

  #strong[(2)]　直線の4個の原子なので、$3 times 4 - 5 = 7$ です。

  #strong[(3)]　直線でない5個の原子なので、$3 times 5 - 6 = 9$ です。
]
]

#pagebreak(weak:true)
#answer("s5.3", [5.3], aim: [縮退した2つの曲がりの振動を重ねると、位相をずらせば各原子が軸のまわりに円を描き、位相をそろえれば、ある面の中で曲がる基準振動になることを確かめること。重心が動かないことも確かめること。])[
  #strong[(1)]　$m_1 = 16$、$m_2 = 12$ なので、曲がる振動の形は次のとおりです。
  $ bold(a)_upright(b) = (1, -(2 m_1) / m_2, 1) = (1, -8 / 3, 1) $
  O と C の、$y$ の向きと $z$ の向きのずれは
  $ "O:" (y, z) = A (cos omega_upright(b) t, sin omega_upright(b) t), quad "C:" (y, z) = -8 / 3 A (cos omega_upright(b) t, sin omega_upright(b) t) $
  で、O は半径 $A$、C は半径 $(8 \/ 3) A$ の円を描きます。

  #strong[(2)]　C の $(y, z)$ は、どの時刻でも O の $(y, z)$ の $-8 \/ 3$ 倍なので、軸から見て反対側にあります。どちらも同じ角速度 $omega_upright(b)$ で同じ向きに回ります。

  #strong[(3)]　$y$ の向きの運動量の和は、2つの O と1つの C を合わせて
  $ 16 dot 2 dot (-A omega_upright(b) sin omega_upright(b) t) + 12 dot (8 / 3 A omega_upright(b) sin omega_upright(b) t) = (-32 + 32) A omega_upright(b) sin omega_upright(b) t = 0 $
  です。$z$ の向きも同じで、運動量の和は0なので、重心は動きません。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$y$ と $z$ のずれを並べた6つの成分は $A (bold(a)_upright(b), bold(a)_upright(b)) cos omega_upright(b) t$ で、どの成分も同じ角振動数・同じ位相で振動します。$z$ の向きの $K$ は $K_y$ と同じ行列なので、$y$ の3つの成分も $z$ の3つの成分も $(K_y - omega_upright(b)^2 M) bold(a)_upright(b) = bold(0)$ を満たし、これは角振動数 $omega_upright(b)$ の基準振動です。各原子は $y = z$ の向き（$y$ 軸と $z$ 軸から $45 degree$）にずれるので、分子は、軸とその向きを含む面の中で曲がります。同じ角振動数の2つの形に、それぞれ定数をかけて足したものも、零ベクトルでなければ基準振動の形です。
  ]
]
