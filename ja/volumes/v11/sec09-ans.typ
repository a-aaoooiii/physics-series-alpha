#import "/template/physics.typ": *

#ans-chapter([第9節　分散と群速度])

#block(breakable:false)[
#answer("s9.1", [9.1], aim: [分散関係から位相速度と群速度を微分で求め、数値で比べること。])[
  #strong[(1)]　$v_"p" = omega \/ k = sqrt(g k) \/ k = sqrt(g \/ k)$ です。$v_"g" = upright(d) omega \/ upright(d) k = sqrt(g) dot 1 \/ (2 sqrt(k)) = (1 \/ 2) sqrt(g \/ k)$ で、$v_"p"$ のちょうど半分です。

  #strong[(2)]　$k = 2 pi \/ 10 approx 0.628$~rad/m なので
  $ v_"p" = sqrt(9.8 / 0.628) "m/s" approx 3.9 "m/s", quad v_"g" approx 2.0 "m/s" $
  です。沖から来る波の群れは、1つ1つの波の山の半分の速さで進みます。
]
]

#block(breakable:false)[
#answer("s9.2", [9.2], aim: [ばねの床に乗った弦の群速度を求めること。分散関係から、正弦波が進めない角振動数があることを読むこと。はじめの形のフーリエ変換と1次の近似から、波束が群速度で進むことを導くこと。])[
  #strong[(1)]　$omega^2 = v^2 k^2 + omega_"c"^2$ の両辺を $k$ で微分すると、$2 omega (dif omega \/ upright(d) k) = 2 v^2 k$ なので、$v_"g" = v^2 k \/ omega$ です。$v_"p" v_"g" = (omega \/ k)(v^2 k \/ omega) = v^2$ です。

  #strong[(2)]　分散関係から $k^2 = (omega^2 - omega_"c"^2) \/ v^2$ です。$omega < omega_"c"$ では右辺が負で、実数の $k$ がありません。$upright(e)^(ii k x)$ の形で進む正弦波は作れず、そのような角振動数で弦の端をゆすっても、ずれは場所とともに指数関数で小さくなるだけで、遠くへは伝わりません。

  #strong[(3)]　$t = 0$ の形のフーリエ変換は $A(k) = tilde(F)(k - k_0)$ です（第10巻第6節：$upright(e)^(ii k_0 x)$ をかけると、変換が $k_0$ だけずれる）。$F$ がゆっくり変わるので、$A(k)$ は $k_0$ のまわりにだけ大きく、ステップ4の1次の近似 $omega(k) approx omega_0 + v_"g" (k - k_0)$ が使えます。$q = k - k_0$ とおくと
  $ u(x, t) approx upright(e)^(ii (k_0 x - omega_0 t)) integral tilde(F)(q) upright(e)^(ii q (x - v_"g" t)) (dif q) / (2 pi) = upright(e)^(ii (k_0 x - omega_0 t)) F(x - v_"g" t) $
  です（最後は、フーリエ逆変換を場所 $x - v_"g" t$ で使いました）。包絡線 $F$ は、形を変えずに群速度で進みます。
]
]

#block(breakable:false)[
#answer("s9.3", [9.3], aim: [2つの正弦波の重ね合わせから、強弱の模様の速さ $Delta omega \/ Delta k$ を求め、それが群速度に近いことを確かめること。])[
  2つの角振動数は $omega_1 = 2 Omega sin(pi \/ 6) = Omega$ と $omega_2 = 2 Omega sin(pi \/ 4) = sqrt(2) Omega$、波数の差は $pi \/ (6 a)$ なので
  $ (Delta omega) / (Delta k) = ((sqrt(2) - 1) Omega) / (pi \/ (6 a)) = (6 (sqrt(2) - 1)) / pi a Omega approx 0.79 a Omega $
  です。群速度 $a Omega cos(k a \/ 2)$ は、$k a = pi \/ 3$ で $0.87 a Omega$、$k a = pi \/ 2$ で $0.71 a Omega$（#study-ref("read-15")[解説例「おもりの列の群速度」]）なので、強弱の模様の速さは、2つの群速度のあいだにあります。

  波数を近づけると、$Delta omega \/ Delta k$ は群速度に近づきます。
]
]

#block(breakable:false)[
#answer("s9.4", [9.4], aim: [エネルギー密度と流れの時間平均の比が、群速度になることを確かめること。])[
  $partial u \/ partial t = a omega sin(k x - omega t)$、$partial u \/ partial x = -a k sin(k x - omega t)$ です。$sin^2$ と $cos^2$ の平均はどちらも $1 \/ 2$ なので
  $ chevron.l e chevron.r = 1 / 4 rho omega^2 a^2 + 1 / 4 S k^2 a^2 + 1 / 4 rho omega_"c"^2 a^2 = 1 / 4 rho a^2 (omega^2 + v^2 k^2 + omega_"c"^2) = 1 / 2 rho omega^2 a^2 $
  です（$S = rho v^2$ と、分散関係 $v^2 k^2 + omega_"c"^2 = omega^2$ を使いました）。流れは
  $ P = S a^2 k omega sin^2(k x - omega t), quad chevron.l P chevron.r = 1 / 2 S k omega a^2 $
  です。比は
  $ (chevron.l P chevron.r) / (chevron.l e chevron.r) = (S k omega) / (rho omega^2) = (v^2 k) / omega = v_"g" $
  で、群速度に等しくなります。
]
]
