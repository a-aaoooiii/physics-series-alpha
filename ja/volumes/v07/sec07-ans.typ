#import "/template/physics.typ": *

#ans-chapter([第7節　回転座標系])

#block(breakable:false)[
#answer("s7.1", [7.1], aim: [回転数を角速度に直し、回転座標系で、遠心力と静止摩擦力のつり合いを書くこと。])[
  #strong[(1)]　1分間に 45 回転なので、1秒間に $45 \/ 60 = 0.75$ 回転で、角速度は
  $ omega = 2 pi times 0.75 approx 4.71 "rad/s" $
  です。遠心力の大きさは
  $ m omega^2 s = 5.0 times 10^(-3) times 4.71^2 times 0.10 approx 1.1 times 10^(-2) "N" $
  です。

  #strong[(2)]　回転台の座標系では、消しゴムは止まっているので、コリオリ力ははたらかず、遠心力と静止摩擦力がつり合います。摩擦力は $mu m g$ までしか出せないので、すべらない条件は $mu m g >= m omega^2 s$ で
  $ mu >= (omega^2 s) / g = (4.71^2 times 0.10) / 9.8 approx 0.23 $
  です。最小値は約 0.23 です。
]
]

#block(breakable:false)[
#answer("s7.2", [7.2], aim: [外積を2回、成分で計算して、遠心力が軸から遠ざかる向きであることを確かめること。])[
  まず
  $ bold(omega) times bold(r) = (0 times z - omega y, quad omega x - 0 times z, quad 0 times y - 0 times x) = (-omega y, omega x, 0) $
  です。もう1回 $bold(omega)$ との外積をとると
  $ bold(omega) times (bold(omega) times bold(r)) &= (0 times 0 - omega times omega x, quad omega times (-omega y) - 0 times 0, quad 0 times omega x - 0 times (-omega y)) \
  &= (-omega^2 x, -omega^2 y, 0) $
  です。したがって、遠心力は
  $ -m bold(omega) times (bold(omega) times bold(r)) = m omega^2 (x, y, 0) $
  です。$(x, y, 0)$ は、$z$ 軸の上の点 $(0, 0, z)$ から物体へ向かう、$z$ 軸に垂直なベクトルなので、遠心力は $z$ 軸から遠ざかる向きです。

  大きさは $m omega^2 sqrt(x^2 + y^2)$ で、$sqrt(x^2 + y^2)$ は軸からの距離です。
]
]

#block(breakable:false)[
#answer("s7.3", [7.3], aim: [コリオリ力の大きさを求めること。外積を計算して、コリオリ力の向きを決めること。])[
  #strong[(1)]　床の上の速度は鉛直な $bold(omega)$ に垂直なので、コリオリ力による加速度の大きさは
  $ 2 omega v' = 2 times 0.50 times 2.0 = 2.0 space "m/s"^2 $
  です。

  #strong[(2)]　外積を成分で計算すると
  $ bold(omega) times bold(v)' &= (0, 0, omega) times (-v, 0, 0) \
  &= (0 times 0 - omega times 0, quad omega times (-v) - 0 times 0, quad 0 times 0 - 0 times (-v)) = (0, -omega v, 0) $
  なので、コリオリ力は
  $ -2 m bold(omega) times bold(v)' = (0, 2 m omega v, 0) $
  で、$y$ の正の向きです。物体は $-x$ の向きに動いているので、上から見ると、動く向きの右は $+y$ の向きです。中心に向かって動くときも、コリオリ力は動く向きの右にはたらきます。
]
]

#block(breakable:false)[
#answer("s7.4", [7.4], aim: [位置を回転座標系の成分に直し、ステップ3・4の関係を数で確かめること。])[
  #strong[(1)]　慣性系 S では $bold(r) = (u t, 0)$ なので、$t = 1.0$~s で $(0.50, 0)$~m です。円板の座標系 S′ では軸が $omega t$ だけ回るので、位置の成分は $bold(r)'=(u t cos(omega t),-u t sin(omega t))$ です。時刻と速さを代入すると、
  $ bold(r)' = (0.50 cos 1.0, space -0.50 sin 1.0) approx (0.27, -0.42) "m" $
  です。中心からの距離は、どちらも 0.50 m です。

  #strong[(2)]　$c=cos(omega t)$、$s=sin(omega t)$ とおきます。$dif c \/ upright(d) t=-omega s$、$dif s \/ upright(d) t=omega c$ なので、(1) を時刻で順に微分すると
  $ bold(v)' &= u(c-omega t s, -s-omega t c), \
    bold(a)' &= u omega (-2 s-omega t c, -2 c+omega t s). $
  $omega t = 1.0$ を入れると、$bold(v)' approx (-0.15, -0.69)$~m/s、$bold(a)' approx (-1.11, -0.12)$~m/s² です。$omega = 1.0$~rad/s で、$bold(omega) times (A_x, A_y, 0) = omega (-A_y, A_x, 0)$ なので
  $ bold(v)' + bold(omega) times bold(r)' approx (-0.15, -0.69) + (0.42, 0.27) = (0.27, -0.42) "m/s" $
  です。大きさは $sqrt(0.27^2 + 0.42^2) approx 0.50$~m/s で、$u$ に等しくなります。コリオリ力と遠心力の和を $m$ で割ると
  $ -2 bold(omega) times bold(v)' - bold(omega) times (bold(omega) times bold(r)') approx (-1.38, 0.30) + (0.27, -0.42) = (-1.11, -0.12) space "m/s"^2 $
  で、$bold(a)'$ に等しくなります（水平な力ははたらかないので、ステップ4の運動方程式そのものです）。
]
]
