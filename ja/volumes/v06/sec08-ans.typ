#import "/template/physics.typ": *

#ans-chapter([第8節　円軌道の安定性])

#block(breakable:false)[
#answer("s8.1", [8.1], aim: [万有引力の円軌道で、有効ポテンシャルの2階微分から距離の振動の角振動数を求め、回る角速度に等しいことを確かめること。])[
  #strong[(1)]　$U_"eff" = -k \/ r + L^2 \/ (2 m r^2)$ を2回微分すると
  $ U''_"eff" (r) = -(2 k) / r^3 + (3 L^2) / (m r^4) $
  です。$r_0 = L^2 \/ (m k)$ なので $L^2 = m k r_0$ で、$3 L^2 \/ (m r_0^4) = 3 k \/ r_0^3$ です。したがって
  $ U''_"eff" (r_0) = -(2 k) / r_0^3 + (3 k) / r_0^3 = k / r_0^3, quad omega_r = sqrt(k / (m r_0^3)) $
  です。回る角速度は $omega_phi = L \/ (m r_0^2) = sqrt(m k r_0) \/ (m r_0^2) = sqrt(k \/ (m r_0^3))$ で、$omega_r$ に等しくなります。

  #strong[(2)]　$k = G M m$ なので $omega_r = sqrt(G M \/ r_0^3)$ で、周期は
  $ (2 pi) / omega_r = 2 pi sqrt(r_0^3 / (G M)) = 2 pi sqrt((7.0 times 10^6)^3 / (3.98 times 10^14)) approx 5.8 times 10^3 "s" $
  です（約97分）。円軌道を1周する時間と同じで、距離は1周に1回だけ最も近くなります。
]
]

#block(breakable:false)[
#answer("s8.2", [8.2], aim: [距離の4乗に反比例する引力の円軌道が不安定であることを、有効ポテンシャルの形から確かめること。])[
  #strong[(1)]　有効ポテンシャルは
  $ U_"eff" (r) = -c / (3 r^3) + L^2 / (2 m r^2) $
  です。微分して0とおくと $c \/ r^4 - L^2 \/ (m r^3) = 0$ なので、$r_0 = m c \/ L^2$ です。2階微分は
  $ U''_"eff" (r) = -(4 c) / r^5 + (3 L^2) / (m r^4) $
  で、$L^2 \/ m = c \/ r_0$ を入れると、$U''_"eff" (r_0) = -4 c \/ r_0^5 + 3 c \/ r_0^5 = -c \/ r_0^5 < 0$ です。ステップ3の $(3 - n) c \/ r_0^(n + 1)$ で $n = 4$ としたものと同じです。

  #strong[(2)]　$U_"eff" (r_0) = -c \/ (3 r_0^3) + c \/ (2 r_0^3) = c \/ (6 r_0^3) > 0$ で、$r_0$ は山の頂上です。押すと運動エネルギーが少し増えるので、全エネルギーは山の頂上の値より少し大きくなります。外向きに押すと、$r$ が大きくなるほど $U_"eff"$ は下がって0に近づき、全エネルギーより低いままなので、物体は戻らずに遠くへ去ります。内向きに押すと、$r$ が小さくなるほど $U_"eff"$ は下がり続けるので、物体は加速しながら中心に落ちこみます。
]
]

#answer("s8.3", [8.3], aim: [一般の中心力で、距離の振動と回る角速度の比を求めること。逆2乗に小さな $1 \/ r^4$ の引力が加わると、近点の向きが進むことを示すこと。])[
  #strong[(1)]　ステップ3と同じように、有効ポテンシャルの2階微分は
  $ U''_"eff" (r) = -f'(r) + (3 L^2) / (m r^4) $
  です。平衡点の条件 $L^2 \/ (m r_0^3) = -f(r_0)$ から、$3 L^2 \/ (m r_0^4) = -3 f(r_0) \/ r_0$ です。したがって
  $ omega_r^2 = (U''_"eff" (r_0)) / m = (-f'(r_0) - 3 f(r_0) \/ r_0) / m, quad omega_phi^2 = -f(r_0) / (m r_0) $
  です。割り算すると、分母と分子に $-f(r_0) \/ (m r_0)$ が共通なので
  $ omega_r^2 / omega_phi^2 = (-f'(r_0) - 3 f(r_0) \/ r_0) / (-f(r_0) \/ r_0) = 3 + (r_0 f'(r_0)) / f(r_0) $
  です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$f'(r) = 2 k \/ r^3 + 4 lambda \/ r^5$ なので、$r_0 f'(r_0) = 2 k \/ r_0^2 + 4 lambda \/ r_0^4$ です。分子と分母を $k \/ r_0^2$ で割ると
  $ (r_0 f'(r_0)) / f(r_0) = -(2 k \/ r_0^2 + 4 lambda \/ r_0^4) / (k \/ r_0^2 + lambda \/ r_0^4) = -(2 + 4 delta) / (1 + delta) $
  で、(1) から
  $ omega_r^2 / omega_phi^2 = 3 - (2 + 4 delta) / (1 + delta) = (3 + 3 delta - 2 - 4 delta) / (1 + delta) = (1 - delta) / (1 + delta) $
  です。$delta$ が小さいとき、1次の近似で
  $ omega_phi / omega_r = (1 + delta)^(1 \/ 2) (1 - delta)^(-1 \/ 2) approx (1 + delta / 2)(1 + delta / 2) approx 1 + delta $
  です。ここで、$delta^2$ の項は小さいので落としました。したがって、1周あたりに進む角は $Delta = 2 pi (omega_phi \/ omega_r - 1) approx 2 pi delta$ です。
  ]
]

#block(breakable:false)[
#answer("s8.4", [8.4], aim: [一般相対論による水星の近日点移動を、円に近い軌道の式で見積もること。])[
  #strong[(1)]　$k = G M m$ なので
  $ delta = lambda / (k r_0^2) = (3 G M L^2) / (m c^2 times G M m r_0^2) = (3 L^2) / (m^2 c^2 r_0^2) $
  です。$L^2 = G M m^2 r_0$ を入れると、$delta = 3 G M \/ (c^2 r_0)$ です。

  #strong[(2)]　数値を入れると
  $ delta = (3 times 1.33 times 10^20) / ((3.00 times 10^8)^2 times 5.79 times 10^10) approx 7.66 times 10^(-8) $
  で、1周あたりに進む角は $2 pi delta approx 4.81 times 10^(-7)$~rad です。100年（36525日）のあいだに水星は $36525 \/ 88.0 approx 415$ 周するので、進む角は
  $ 415 times 4.81 times 10^(-7) "rad" approx 2.00 times 10^(-4) "rad" $
  です。$1 "rad" = (180 \/ pi) degree$、$1 degree = 3600$ 秒角なので、$2.00 times 10^(-4) times (180 \/ pi) times 3600 approx 41$ 秒角です。観測で残った約43秒角に近い値です。水星の軌道は離心率が約0.21の楕円で、そのことまで含めると、$r_0$ のかわりに $a (1 - e^2)$（$a$ は長半径）を使った式になり、約43秒角になります（第48巻第7節「近日点移動」）。
]
]
