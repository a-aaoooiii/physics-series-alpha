#import "/template/physics.typ": *

#ans-chapter([第4節　角運動量とトルク])

#block(breakable:false)[
#answer("s4.1", [4.1], aim: [角運動量を外積の成分で計算すること。位置と速度が直交するときの大きさを確かめること。])[
  #strong[(1)]　$bold(r)$ と $bold(v)$ の $z$ 成分が0なので、外積は $z$ 成分だけで
  $ bold(r) times bold(v) = (0, 0, 3.0 times 3.0 - 4.0 times (-4.0)) = (0, 0, 25) $
  です。$bold(L) = m bold(r) times bold(v) = (0, 0, 50)$~kg·m²/s です。

  #strong[(2)]　$bold(r) dot bold(v) = -12 + 12 = 0$ なので、直交します。大きさは 5.0 m と 5.0 m/s なので
  $ m |bold(r)| |bold(v)| = 2.0 times 5.0 times 5.0 = 50 $
  で、(1) の大きさ 50 kg·m²/s と等しくなります。
]
]

#block(breakable:false)[
#answer("s4.2", [4.2], aim: [トルクを外積の成分で計算し、その向きから回り始める向きを読むこと。])[
  #strong[(1)]　$z$ 成分だけが残り
  $ bold(N) = bold(r) times bold(F) = (0, 0, 0.20 times 10 - 0.10 times 5.0) = (0, 0, 1.5) "N" dot "m" $
  です。

  #strong[(2)]　$bold(N)$ は $z$ 軸の正の向きなので、右ねじの決まりから、$z$ 軸の正の向きから見て反時計回りに回り始めます。
]
]

#block(breakable:false)[
#answer("s4.3", [4.3], aim: [質点系の角運動量を変えるのは外力のトルクだけであることから、考えなくてよい力を見分けること。止まっている物体では、支点のまわりのトルクの和が0になることを使うこと。])[
  #strong[(1)]　子どもと板がおよぼし合う力は内力です。作用反作用の2つの力は、どちらも子どもが座っている点にはたらくので、ステップ3の式で $bold(r)_i - bold(r)_j = bold(0)$ となり、2つのトルクの和は $bold(0)$ です。支点が板を押す力は外力ですが、支点にはたらくので、支点からの位置ベクトルが $bold(0)$ で、トルクも $bold(0)$ です。残るのは、2人の子どもにはたらく重力のトルクだけです。

  #strong[(2)]　支点を原点とし、右向きに $x$ 軸、上向きに $y$ 軸をとります（$z$ 軸は手前向き）。左の子どもは $(-1.5, 0, 0)$~m で重力 $(0, -30 times 9.8, 0)$~N を受けるので、トルクの $z$ 成分は $(-1.5) times (-30 times 9.8) = 441$~N·m（反時計回り）です。右の子どもの位置を $(d, 0, 0)$~m とすると、トルクの $z$ 成分は $d times (-45 times 9.8) = -441 d$~N·m（時計回り）です。シーソーは止まっているので、和が0で
  $ 441 - 441 d = 0, quad d = 1.0 $
  です。右の子どもは、支点から右に 1.0 m の位置に座ります。重さとうでの長さの積が、左右で等しくなります。
]
]

#block(breakable:false)[
#answer("s4.4", [4.4], aim: [時刻とともに変わる角運動量とトルクを外積で計算し、$dif bold(L) \/ upright(d) t = bold(N)$ を確かめること。それが外積の微分の規則と運動方程式から出てくることを、具体的な運動で追うこと。])[
  #strong[(1)]　位置は $bold(r) = (v_0 t, 0, -g t^2 \/ 2)$、速度は $bold(v) = (v_0, 0, -g t)$ です。外積の成分を計算すると、$x$ 成分と $z$ 成分は0で、$y$ 成分は
  $ r_z v_x - r_x v_z = -1 / 2 g t^2 v_0 - v_0 t (-g t) = 1 / 2 g v_0 t^2 $
  なので、$bold(L) = (0, (1 \/ 2) m g v_0 t^2, 0)$ です。

  #strong[(2)]　重力 $bold(F) = (0, 0, -m g)$ のトルクは、$y$ 成分だけが残り
  $ bold(N) = bold(r) times bold(F) = (0, quad -1 / 2 g t^2 times 0 - v_0 t times (-m g), quad 0) = (0, m g v_0 t, 0) $
  です。(1) を時刻で微分すると $(0, m g v_0 t, 0)$ で、$bold(N)$ と等しくなります。

  #strong[(3)]　外積の微分の規則から
  $ (dif bold(L)) / (dif t) = m (dif bold(r)) / (dif t) times bold(v) + bold(r) times m (dif bold(v)) / (dif t) = m bold(v) times bold(v) + bold(r) times m (dif bold(v)) / (dif t) $
  です。1つ目の項は、$bold(v) times bold(v) = bold(0)$ なので $bold(0)$ です。2つ目の項は、運動方程式
  $ m (dif bold(v)) / (dif t) = (0, 0, -m g) = bold(F) $
  を使うと $bold(r) times bold(F)$ で、これは $bold(N)$ です。成分を1つずつ微分しなくても、外積の微分の規則と運動方程式から (2) の結果が出てきます。
]
]
