#import "/template/physics.typ": *

#ans-chapter([第11節　線形応答])

#block(breakable:false)[
#answer("s11.1", [11.1], aim: [インパルス応答との畳み込みで、力が途中で止まる場合の応答を求めること。力が止まったあとも、過去の力の分だけ応答が残ることを見ること。])[
  #strong[(1)]　$0 < t < T$ では、#study-ref("read-21")[解説例「一定の力を加え始めたときの応答」]と同じなので
  $ v(t) = F_0 / b (1 - upright(e)^(-t \/ tau)) $
  です。

  #strong[(2)]　$t > T$ では、力は $0 < t' < T$ のあいだだけなので、畳み込みの積分はその区間だけが残り
  $ v(t) = integral_0^T 1 / m upright(e)^(-(t - t') \/ tau) F_0 dif t' = (F_0 tau) / m [upright(e)^(-(t - t') \/ tau)]_(t' = 0)^(t' = T) = F_0 / b (upright(e)^(-(t - T) \/ tau) - upright(e)^(-t \/ tau)) $
  です。$t = T$ とおくと $(F_0 \/ b)(1 - upright(e)^(-T \/ tau))$ で、(1) の $t = T$ の値と一致し、つながっています。$t > T$ で力がなくなったあとは、抵抗によって時間 $tau$ の目安で減っていきます。
]
]

#block(breakable:false)[
#answer("s11.2", [11.2], aim: [共鳴の近くで応答関数を近似し、山の幅が $gamma$ になることを確かめ、$chi = tilde(G)$ から減衰振動のスペクトルと結びつけること。速度の応答関数を求めること。])[
  #strong[(1)]　近似を入れると、分母は $m (2 omega_0 (omega_0 - omega) - ii gamma omega_0)$ なので
  $ |chi(omega)|^2 approx 1 / (m^2 [4 omega_0^2 (omega_0 - omega)^2 + gamma^2 omega_0^2]) = 1 / (4 m^2 omega_0^2) dot 1 / ((omega - omega_0)^2 + gamma^2 \/ 4) $
  です。

  #strong[(2)]　最大値は $omega = omega_0$ のときです。分母の $(omega - omega_0)^2 + gamma^2 \/ 4$ が、最大のときの2倍になると半分になるので、半分になるのは $omega - omega_0 = plus.minus gamma \/ 2$ のときで、幅は $gamma$ です。第10節の減衰振動のスペクトルと、定数倍を除いて同じ形です。$chi$ は $G$ のフーリエ変換なので、$|chi|^2$ は、たたいたあとの減衰振動 $G$ のスペクトルそのものだからです。

  #strong[(3)]　$x'$ の変換は $-ii omega tilde(x)$ なので、速度の応答関数は $-ii omega chi(omega)$ です。$omega = omega_0$ では、$chi$ が $ii \/ (m gamma omega_0)$ なので、速度の応答関数は $1 \/ (m gamma)$ で、正の実数です。偏角が0なので、速度は力と同じ位相で変わり、力はいつも動く向きに押しています（第3巻第9節）。
]
]

#block(breakable:false)[
#answer("s11.3", [11.3], aim: [インパルス応答が、運動方程式と瞬間の力の直後の条件を満たし、$t < 0$ で0であることの意味を読むこと。抵抗のない場合の極限を、物理の運動として読むこと。])[
  #strong[(1)]　$t > 0$ で $G = A upright(e)^(-gamma t \/ 2) sin omega_1 t$（$A = 1 \/ (m omega_1)$）は、第3巻第8節の減衰振動の解の形（$C_1 = 0$、$C_2 = A$）なので、$G'' + gamma G' + omega_0^2 G = 0$ を満たします。$G(0) = A times 1 times sin 0 = 0$ です。微分すると
  $ G' = A upright(e)^(-gamma t \/ 2) (omega_1 cos omega_1 t - gamma / 2 sin omega_1 t) $
  です。力を加える前は $G$ が一定で、左から見た傾きは0です。力を加えた直後は、上の式で $t$ を正の側から0に近づけ、$G'(0^+) = A omega_1 = 1 \/ m$ です。$t < 0$ で $G = 0$ なのは、力より前に振動子が動き出さないことを表します。

  #strong[(2)]　$gamma -> 0$ では $omega_1 -> omega_0$、$upright(e)^(-gamma t \/ 2) -> 1$ なので、$G(t) = theta(t) sin(omega_0 t) \/ (m omega_0)$ です。時刻0に力積1でたたかれた振動子は、つり合いの位置から速さ $1 \/ m$ で動き出し、振れ幅 $1 \/ (m omega_0)$ の単振動をいつまでも続けます。抵抗がないので、振動は減りません。
]
]

#block(breakable:false)[
#answer("s11.4", [11.4], aim: [インパルス応答との畳み込みで、一定の力を急に加えたときの振動子の運動を求めること。急に加えた力では、伸びが静かに引いたときの2倍まで達することを読むこと。])[
  #strong[(1)]　$t > 0$ では、畳み込みの積分は $0 < t' < t$ だけが残ります。
  $ x(t) = integral_0^t (sin omega_0 (t - t')) / (m omega_0) F_0 dif t' = F_0 / (m omega_0) [(cos omega_0 (t - t')) / omega_0]_(t' = 0)^(t' = t) = F_0 / (m omega_0^2) (1 - cos omega_0 t) $
  です（$t'$ で微分すると、$cos omega_0 (t - t')$ の導関数は $omega_0 sin omega_0 (t - t')$ です）。$m omega_0^2 = k$ なので、$x(t) = (F_0 \/ k)(1 - cos omega_0 t)$ です。

  #strong[(2)]　$1 - cos omega_0 t$ の最大値は2なので、伸びの最大値は $2 F_0 \/ k$ で、静かに引いたときの伸び $F_0 \/ k$ の2倍です。急に力を加えると、ばねはつり合いの位置 $F_0 \/ k$ を通り過ぎ、そのまわりで振動するからです。
]
]
