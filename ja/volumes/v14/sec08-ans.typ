#import "/template/physics.typ": *

#ans-chapter([第8節　作用変数と断熱不変量])

#block(breakable:false)[
#answer("s8.1", [8.1], aim: [箱の中を往復する物体の作用変数を計算し、$T = upright(d) J \/ upright(d) E$ を確かめること。壁をゆっくり動かしたとき、$J$ が一定であることから速さとエネルギーを求めること。])[
  #strong[(1)]　$J = 2 m v a = 2 times 0.10 times 3.0 times 2.0 = 1.2 "J" dot "s"$ です。

  #strong[(2)]　$E = (1 \/ 2) m v^2 = 0.45$~J です。$J = 2 a sqrt(2 m E)$ を $E$ で微分すると
  $ (dif J) / (dif E) = a sqrt((2 m) / E) = 2.0 times sqrt(0.20 / 0.45) approx 1.33 "s" $
  です。$2 a \/ v = 4.0 \/ 3.0 approx 1.33$~s と一致します。

  #strong[(3)]　壁をゆっくり動かすので、$J = 2 m v a$ は一定です。$a$ が $1.0$~m になると
  $ v = J / (2 m a) = 1.2 / (2 times 0.10 times 1.0) = 6.0 "m/s" $
  で、エネルギーは $(1 \/ 2) times 0.10 times 6.0^2 = 1.8$~J（4倍）です。近づいてくる壁にはね返されるたびに、物体は少しずつ速くなります。
]
]

#block(breakable:false)[
#answer("s8.2", [8.2], aim: [振り子の作用変数を小角近似で書き、ひもをゆっくり縮めたときの振れの角とエネルギーの変化を、断熱不変量から求め、ゆっくり変える理由を言えること。])[
  #strong[(1)]　$J = 2 pi E \/ omega$ に、$E = (1 \/ 2) m g ell theta_0^2$、$omega = sqrt(g \/ ell)$ を入れると
  $ J = 2 pi times 1 / 2 m g ell theta_0^2 sqrt(ell / g) = pi m sqrt(g) thin ell^(3 \/ 2) theta_0^2 $
  です。

  #strong[(2)]　$J$ が一定なので、$theta_0^2 ell^(3 \/ 2)$ が一定です。$ell$ が $1 \/ 4$ になると、$theta_0$ は $(1 \/ 4)^(-3 \/ 4) = 4^(3 \/ 4) approx 2.83$ 倍で、$0.10 times 2.83 approx 0.28$~rad です。

  #strong[(3)]　$E \/ omega$ が一定で、$omega = sqrt(g \/ ell)$ は $ell$ が $1 \/ 4$ になると2倍なので、エネルギーも2倍です。

  #strong[(4)]　ステップ4では、$dot(ell)$ が1周期のあいだほぼ一定で、振り子がその時刻の $ell$ の軌道の上をほぼ回ることを使って、$J$ の増えた分と減った分が1周期ごとに打ち消し合うとしました。周期ほどの時間で縮めると、1周期のあいだに $ell$ も軌道も大きく変わって打ち消し合わず、$J$ は保たれません。
]
]

#block(breakable:false)[
#answer("s8.3", [8.3], aim: [壁ではね返る運動の軌道が、相空間でどんな閉じた曲線になるかを描き、作用変数を面積として求めること。$T = upright(d) J \/ upright(d) E$ の周期を、運動のようすと比べること。])[
  #strong[(1)]　$q > 0$ では $H = p^2 \/ (2 m) + (1 \/ 2) m omega^2 q^2 = E$ なので、軌道は単振動と同じ楕円
  $ q^2 / q_0^2 + p^2 / p_0^2 = 1, quad q_0 = sqrt((2 E) / (m omega^2)), quad p_0 = sqrt(2 m E) $
  の、$q >= 0$ の半分です。物体は壁 $q = 0$ に運動量 $-p_0$ でぶつかり、一瞬で $+p_0$ にはね返されるので、軌道は $q = 0$ の上の縦の線分（$p$ が $-p_0$ から $p_0$ へ飛ぶ）で閉じます。

  囲む面積は楕円の面積 $pi q_0 p_0$ の半分で、$q_0 p_0 = 2 E \/ omega$ なので
  $ J = 1 / 2 pi q_0 p_0 = (pi E) / omega $
  です。

  #strong[(2)]　$T = upright(d) J \/ upright(d) E = pi \/ omega$ です。$E$ によりません。

  #strong[(3)]　壁がないときの周期は $2 pi \/ omega$ です。壁があると、物体は単振動の $q > 0$ の半分だけを動きます。$q = 0$ から $q_0$ まで行って戻るのにかかる時間は、単振動の半周期 $pi \/ omega$ で、はね返りは一瞬なので、周期は $pi \/ omega$ です。(2) と一致します。
]
]
