#import "/template/physics.typ": *

#ans-chapter([第11節　3次元の力学的エネルギー保存])

#block(breakable:false)[
#answer("s11.1", [11.1], aim: [力学的エネルギー保存で、高さの差から速さを求めること。最高点では速度が水平になることと組み合わせて、高さを求めること。])[
  #strong[(1)]　地面を高さ0とすると、屋上での力学的エネルギーは $(1 \/ 2) m times 10^2 + m g times 15$ で、地面に着く直前は $(1 \/ 2) m v^2$ です。等しいので
  $ v = sqrt(10^2 + 2 times 9.8 times 15) = sqrt(394) approx 20 "m/s" $
  です。

  #strong[(2)]　はたらく力は重力（保存力）だけなので、力学的エネルギーが保存されます。速さは、運動エネルギーとポテンシャルエネルギー $m g z$ から決まり、ポテンシャルエネルギーは高さだけで決まるので、投げる向きは速さに影響しません。

  #strong[(3)]　速度の水平の成分は $10 cos 30 degree approx 8.66$~m/s で変わりません。最高点では鉛直の成分が0なので、速さは水平の成分だけです。屋上からの最高点の高さを $H$ とすると
  $ 1 / 2 m times 10^2 = 1 / 2 m times 8.66^2 + m g H $
  から、$H = (100 - 75) \/ (2 times 9.8) approx 1.3$~m です（$8.66^2 approx 75$）。
]
]

#block(breakable:false)[
#answer("s11.2", [11.2], aim: [張力が仕事をしないことを使って、振り子の速さを力学的エネルギー保存で求めること。円運動の加速度から、張力を求めること。])[
  #strong[(1)]　はなす点は最下点より $ell = 0.80$~m 高く、張力は仕事をしないので
  $ 1 / 2 m v^2 = m g ell, quad v = sqrt(2 times 9.8 times 0.80) = sqrt(15.68) approx 4.0 "m/s" $
  です。

  #strong[(2)]　最下点では、張力 $T$（上向き）と重力 $m g$（下向き）の合力が、中心向き（上向き）の加速度 $v^2 \/ ell$ を生みます。運動方程式は
  $ T - m g = m v^2 / ell = m (2 g ell) / ell = 2 m g $
  なので、$T = 3 m g = 3 times 0.20 times 9.8 approx 5.9$~N です。おもりの重さの3倍です。
]
]

#answer("s11.3", [11.3], aim: [3次元の運動方程式の解を確かめ、力学的エネルギーを成分で計算して一定になることを確かめること。$upright(d) K \/ upright(d) t = bold(F) dot bold(v)$ と、仕事と運動エネルギーの関係を、具体的な運動で確かめること。])[
  #strong[(1)]　成分ごとに2回微分すると $dif^2 bold(r) \/ upright(d) t^2 = (-A omega^2 cos omega t, -B omega^2 sin omega t, 0) = -omega^2 bold(r)$ です。$m omega^2 = k$ なので、$m (dif^2 bold(r) \/ upright(d) t^2) = -k bold(r)$ で、運動方程式を満たします。

  #strong[(2)]　$bold(v) = (-A omega sin omega t, B omega cos omega t, 0)$ なので
  $ E = 1 / 2 m omega^2 (A^2 sin^2 omega t + B^2 cos^2 omega t) + 1 / 2 k (A^2 cos^2 omega t + B^2 sin^2 omega t) $
  です。$m omega^2 = k$ を使ってまとめると、$sin^2 omega t + cos^2 omega t = 1$ から
  $ E = 1 / 2 k (A^2 (sin^2 omega t + cos^2 omega t) + B^2 (cos^2 omega t + sin^2 omega t)) = 1 / 2 k (A^2 + B^2) $
  で、時刻によらず一定です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　(2) の式の第1項が運動エネルギー $K$ です。$K$ を時刻で微分したもの（合成関数の微分）と、$bold(F) dot bold(v) = -k bold(r) dot bold(v)$ を成分で計算したものは
  $ (dif K) / (dif t) = m omega^3 (A^2 - B^2) sin omega t cos omega t, quad bold(F) dot bold(v) = k omega (A^2 - B^2) sin omega t cos omega t $
  で、$k = m omega^2$ なので等しくなります。$t = 0$ から $t = pi \/ (2 omega)$ までに、$K$ は $(1 \/ 2) m omega^2 B^2$ から $(1 \/ 2) m omega^2 A^2$ に変わるので、仕事と運動エネルギーの関係（ステップ1）から、力がした仕事は $(1 \/ 2) k (A^2 - B^2)$ です。
  ]
]

#block(breakable:false)[
#answer("s11.4", [11.4], aim: [摩擦がない場合の速さと実際の速さを比べ、失われた力学的エネルギーを求めること。それが、速度と逆向きの力の仕事であることを説明すること。])[
  #strong[(1)]　摩擦がなければ、垂直抗力は仕事をしないので、$(1 \/ 2) m v^2 = m g h$ から
  $ v = sqrt(2 times 9.8 times 1.5) = sqrt(29.4) approx 5.4 "m/s" $
  です。

  #strong[(2)]　下の端を高さ0とすると、はじめと下の端での力学的エネルギーは
  $ m g h = 2.0 times 9.8 times 1.5 = 29.4 "J", quad 1 / 2 times 2.0 times 4.0^2 = 16 "J" $
  なので、失われたのは約 13 J です。重力のほかに物体が受けるのは、すべり台からの力（垂直抗力と摩擦力）で、これがステップ3の $bold(F)_"他"$ です。

  面に垂直な垂直抗力は速度と垂直なので、速度との内積は0です。面に沿って速度と逆向きにはたらく摩擦力は、速度との内積が負です。

  そのため $upright(d) E \/ upright(d) t = bold(F)_"他" dot bold(v) < 0$ となり、摩擦力が力学的エネルギーを減らしました。減った分は、主に熱になります。
]
]
