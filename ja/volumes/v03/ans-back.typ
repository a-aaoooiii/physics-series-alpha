#import "/template/physics.typ": *

#ans-chapter([到達テストの解答])

#answer("out1", [1], kind: [到達テスト], aim: [力が位置や速度で決まると、運動方程式が微分方程式になること。代入で解を確かめ、初期条件で定数を決めること。はじめの位置と速度で解がただ1つに決まることを、一定の量 $E$ で示すこと。], back: [第1節（ステップ1〜5、一般解と特解の定義、定理「ばねの運動方程式の一般解」）])[
  #strong[(1)]　力が時刻だけで決まるなら、加速度 $F(t) \/ m$ を時刻で積分して速度を、もう1回積分して位置を求められます（第1巻第8節）。力が位置 $x$ や速度 $x'$ で決まると、右辺に、まだわからない $x(t)$ が入るので、そのまま積分できません。運動方程式は「わからない関数 $x(t)$ と、その導関数を結ぶ式」、つまり微分方程式になり、それを満たす関数を探す（方程式を解く）必要があります。

  #strong[(2)]　$x' = -2 A sin 2 t + 2 B cos 2 t$、$x'' = -4 A cos 2 t - 4 B sin 2 t = -4 x$ なので、解です。$x = cos 4 t$ では $x'' = -16 cos 4 t$ ですが、$-4 x = -4 cos 4 t$ です。たとえば $t = 0$ で左辺は $-16$、右辺は $-4$ と違うので、解ではありません。初期条件から、$A = x(0) = 0.30$ です。また、$x'(0) = 2 B = 0.40$ から $B = 0.20$ です。したがって
  $ x = 0.30 cos 2 t + 0.20 sin 2 t $
  です。

  #strong[(3)]　差 $y$ は、$y'' = x''_1 - x''_2 = -4 x_1 + 4 x_2 = -4 y$ と、$y(0) = 0$、$y'(0) = 0$ を満たします。力学的エネルギーにならって $E = (y')^2 + 4 y^2$ を作り、時刻で微分すると
  $ E' = 2 y' y'' + 8 y y' = 2 y' (y'' + 4 y) = 0 $
  なので、$E$ は時刻によりません。$t = 0$ では $E = 0$ なので、いつでも $E = 0$ です。$(y')^2$ も $4 y^2$ も0以上なので、和が0なら $y = 0$ です。

  つまり $x_1 = x_2$ で、はじめの位置と速度が同じ解は1つしかありません。
]

#answer("out2", [2], kind: [到達テスト], aim: [変数分離で解き、割り算で外れる定数の解を見落とさないこと。手順の正しさを置換積分で説明すること。冷めていく温度と、流れ出る水の時間を求めること。], back: [第2節（ステップ1・2、変数分離の定義、#study-ref("qE2-4")[例題「コーヒーが冷める時間」]、#study-ref("read-2")[解説例「水槽が空になるまでの時間」]）])[
  #strong[(1)]　$y != 0$ のところで両辺を $y^2$ で割ると $(1 \/ y^2)(dif y \/ upright(d) x) = 2 x$ です。両辺を $x$ で積分すると、左辺は置換積分（$y = y(x)$ とおく）で $integral dif y \/ y^2 = -1 \/ y$ になるので
  $ -1 / y = x^2 + C, quad y = -1 / (x^2 + C) $
  です。$y^2$ で割ったので、$y = 0$（定数の関数）は外れていますが、左辺も右辺も0になるので、これも解です。

  「両辺を積分する」手順は、左辺の $integral (1 \/ y^2) y' dif x$ を、置換積分の公式で $y$ についての積分 $integral dif y \/ y^2$ に直すことそのものなので、正しい手順です。

  #strong[(2)]　お茶の温度を $T$（℃）、置いてからの時間を $t$（分）とし、部屋との温度差を $u = T - 25$ とします。$u' = -k u$（$k > 0$）なので $u = 64 upright(e)^(-k t)$ です。$t = 6$ で $u = 32$ なので、$upright(e)^(-6 k) = 1 \/ 2$ です。したがって
  $ T = 25 + 64 (1 / 2)^(t \/ 6) $
  です。$T = 33$ では $u = 8 = 64 \/ 8$ なので $(1 \/ 2)^(t \/ 6) = 1 \/ 8$、つまり $t \/ 6 = 3$ で、18 分後です。

  #strong[(3)]　$h > 0$ のところで両辺を $sqrt(h)$ で割って積分すると、$integral h^(-1 \/ 2) dif h = 2 sqrt(h)$ から
  $ 2 sqrt(h) = 2 sqrt(0.81) - 0.030 t = 1.8 - 0.030 t $
  です。$h = 0$ になるのは $t = 1.8 \/ 0.030 = 60$~s です。
]

#answer("out3", [3], kind: [到達テスト], aim: [2つの形の抵抗力で運動方程式を立てること。速さ・終端速度・時間の目安を求めること。水平に減速する物体の速さと距離を求め、距離に限りがあるかを見分けること。], back: [第3節（抵抗力と終端速度の定義、ステップ1〜3、#study-ref("qE3-5")[例題「雨つぶの終端速度」]、よくある誤解）])[
  #strong[(1)]　運動方程式は $m v' = m g - b v$ です。$v_t = m g \/ b$、$tau = m \/ b$ とすると $v' = (v_t - v) \/ tau$ で、$u = v_t - v$ は $u' = -u \/ tau$ を満たします。$u(0) = v_t$ なので $u = v_t upright(e)^(-t \/ tau)$ で
  $ v = v_t (1 - upright(e)^(-t \/ tau)) $
  です。数値では $v_t = 0.010 times 9.8 \/ 0.049 = 2.0$~m/s、$tau = 0.010 \/ 0.049 approx 0.20$~s です。$tau$ の数倍（たとえば $3 tau approx 0.6$~s）で、速さは終端速度の 95% ほどになります。

  #strong[(2)]　運動方程式は $m v' = m g - c v^2$ です。$v_t = sqrt(m g \/ c)$ とすると $v' = (g \/ v_t^2)(v_t^2 - v^2)$ です。$0 <= v < v_t$ で変数分離し、$1 \/ (v_t^2 - v^2) = (1 \/ (2 v_t)) (1 \/ (v_t - v) + 1 \/ (v_t + v))$ と分けて積分すると
  $ 1 / (2 v_t) ln (v_t + v) / (v_t - v) = g / v_t^2 t $
  です（$t = 0$ で $v = 0$）。$(v_t + v) \/ (v_t - v) = upright(e)^(2 g t \/ v_t)$ を $v$ について解くと
  $ v = v_t (upright(e)^(2 g t \/ v_t) - 1) / (upright(e)^(2 g t \/ v_t) + 1) = v_t tanh (g t \/ v_t) $
  です。速さに比例する形は、霧のつぶやほこりのような小さな物体や、ねばりけの大きい液体の中をゆっくり動く物体に合います。

  速さの2乗に比例する形は、ボールや雨つぶのように、空気を押しのけて速く動く物体に合います。

  #strong[(3)]　$m v' = -b v$ から $v' = -v \/ 0.50 = -2 v$ なので、$v = 3.0 upright(e)^(-2 t)$（m/s）です。進んだ距離は
  $ x = integral_0^t 3.0 upright(e)^(-2 s) dif s = 1.5 (1 - upright(e)^(-2 t)) "m" $
  で、時間がたつと 1.5 m（$= v_0 m \/ b$）に近づきます。速さの2乗に比例する抵抗力 $-c v^2$ では、$m v' = -c v^2$ から $v = v_0 \/ (1 + c v_0 t \/ m)$、進んだ距離は $(m \/ c) ln (1 + c v_0 t \/ m)$ で、ゆっくりですが限りなく大きくなります。

  進む距離に限りがあるのは、速さに比例する抵抗力のときです。
]

#answer("out4", [4], kind: [到達テスト], aim: [積分因子で1階線形微分方程式を解くこと。一般解の組み立てを説明すること。周期的な力への遅れた応答を読むこと。強制振動の振幅と遅れを複素表示で求め、共鳴と、抵抗がないときの振幅の増え方を説明すること。], back: [第4節（ステップ1〜3、積分因子の定義、#study-ref("read-7")[解説例「周期的に変わる力で押す」]）、第7節（ステップ1〜3、複素表示の定義）、第9節（ステップ1〜3、定理「非同次方程式の一般解」、図9.1、#study-ref("read-13")[解説例「抵抗がないときの共鳴」]）])[
  #strong[(1)]　積分因子は $mu = upright(e)^(integral 2 dif t) = upright(e)^(2 t)$ です。両辺にかけると、左辺は $(x upright(e)^(2 t))'$ になるので
  $ x upright(e)^(2 t) = integral 4 t upright(e)^(2 t) dif t = 2 t upright(e)^(2 t) - upright(e)^(2 t) + C $
  です（部分積分）。したがって $x = 2 t - 1 + C upright(e)^(-2 t)$ で、$x(0) = -1 + C = 0$ から $C = 1$、$x = 2 t - 1 + upright(e)^(-2 t)$ です。

  #strong[(2)]　右辺を0にした $x' + 2 x = 0$ の一般解は $C upright(e)^(-2 t)$ で、$x_p = 2 t - 1$ はもとの方程式の1つの解です（$2 + 2 (2 t - 1) = 4 t$）。一般解はこの2つの和です。いつもこの形になるのは、方程式が線形だからです。もとの方程式の2つの解の差 $y$ は、引き算すると右辺が消えて、右辺を0にした方程式を満たします。だから、どの解も「1つの解 $x_p$ ＋ 右辺を0にした方程式の解」と書けます。

  #strong[(3)]　運動方程式は $v' + v \/ tau = (F_0 \/ m) cos omega t$ です。右辺を0にした方程式の解 $C upright(e)^(-t \/ tau)$ は時間とともに消えるので、残るのは力と同じ角振動数の解です。$v = op("Re") [V_c upright(e)^(-ii omega t)]$ とおくと、微分は $-ii omega$ をかけることなので
  $ (-ii omega + 1 / tau) V_c = F_0 / m, quad V_c = (F_0 tau \/ m) / (1 - ii omega tau) = (F_0 tau) / m (1 + ii omega tau) / (1 + omega^2 tau^2) $
  です。$V = |V_c| = F_0 tau \/ (m sqrt(1 + omega^2 tau^2))$、遅れは $V_c$ の偏角で、$tan delta = omega tau$（$0 < delta < pi \/ 2$）です。$omega tau = 1$ なら $delta = pi \/ 4$ で、速度は力から、時間にして $delta \/ omega = pi \/ (4 omega) = pi tau \/ 4$ だけ遅れます。

  #strong[(4)]　$x_p = op("Re") [A upright(e)^(-ii omega t)]$ を入れると、$(-omega^2 - ii gamma omega + omega_0^2) A = f_0$ なので
  $ A = f_0 / (omega_0^2 - omega^2 - ii gamma omega), quad |A| = f_0 / sqrt((omega_0^2 - omega^2)^2 + gamma^2 omega^2) $
  です。$0<phi<pi$ で、$omega != omega_0$ なら $tan phi = gamma omega \/ (omega_0^2-omega^2)$ です。$omega=omega_0=10$~rad/s のときは $tan phi$ を使えません。$A=f_0 \/ (-20 ii)=ii f_0 \/ 20$ から、$|A|=f_0 \/ 20$、$phi=pi \/ 2$ と読めます。ゆっくり押すと $|A| -> f_0 \/ 100$、$phi -> 0$ なので、振幅は5倍です。

  押す力の角振動数が $omega_0$ に近いとき、振幅が大きくなる現象を共鳴といいます。

  この例で $omega$ を小さな値から大きくしていくと、振幅は $f_0 \/ 100$ に近い値から増え、$omega_0$ の少し手前で最大になります。さらに $omega$ を大きくすると振幅は減り、0に近づきます。位相の遅れは0に近い値から増え、$omega=omega_0$ で $pi \/ 2$ を通って $pi$ に近づきます。

  #strong[(5)]　積の微分を2回使うと
  $ x'_p = f_0 / (2 omega_0) (sin omega_0 t + omega_0 t cos omega_0 t), quad x''_p = f_0 / (2 omega_0) (2 omega_0 cos omega_0 t - omega_0^2 t sin omega_0 t) $
  なので、$x''_p = f_0 cos omega_0 t - omega_0^2 x_p$ で、1つの解です。非同次方程式の一般解は、同次方程式の一般解との和
  $ x = C_1 cos omega_0 t + C_2 sin omega_0 t + x_p $
  です。$x_p (0) = 0$、$x'_p (0) = 0$ なので、$x(0) = C_1 = 0$、$x'(0) = omega_0 C_2 = v_0$ から $C_2 = v_0 \/ omega_0$ で、求める解は
  $ x = (v_0 / omega_0 + f_0 / (2 omega_0) t) sin omega_0 t $
  です。振れ幅は $abs(v_0\/omega_0+(f_0\/(2 omega_0))t)$ です。$v_0<0$ なら一度0まで小さくなります。どちらの向きに動き始めても、十分に時間がたつと一定の割合で増え続けます。
]

#answer("out5", [5], kind: [到達テスト], aim: [つり合いの位置からのずれで運動方程式を立て、単振動として解くこと。振幅と位相を初期条件から決め、エネルギーが一定で2つの形が入れかわることを示すこと。平衡点の安定性を判定し、微小振動の近似と、その使える範囲、不安定な平衡点からのずれの増え方を求めること。], back: [第5節（単振動・角振動数・位相の定義、ステップ1・3、#study-ref("qE5-6")[例題「ばねにつるした物体」]）、第11節（ステップ1〜3、平衡点の安定性と微小振動の近似の定義、#study-ref("read-15")[解説例「2つの谷をもつポテンシャルエネルギー」]）])[
  #strong[(1)]　つり合いでのばねの伸びを $d$ とすると $k d = m g$ です。下向きを正として、ずれ $xi$ のときの運動方程式は $m xi'' = m g - k (d + xi) = -k xi$ で、重力は消えます。これは単振動の式で、$omega = sqrt(k \/ m) = sqrt(40 \/ 0.10) = 20$~rad/s、周期 $T = 2 pi \/ omega = pi \/ 10 approx 0.31$~s、振動数 $f = 1 \/ T approx 3.2$~Hz です。

  #strong[(2)]　$xi(0) = a cos phi = 0.030$、$xi'(0) = a omega sin phi = 0.80$ から $a sin phi = 0.040$ です。2乗して足すと $a^2 = 0.030^2 + 0.040^2$ で $a = 0.050$~m、$cos phi = 0.6$、$sin phi = 0.8$ から $phi approx 0.93$~rad（約 $53 degree$）です。エネルギーを微分すると、$xi' (m xi'' + k xi) = 0$ なので一定で、値は $k a^2 \/ 2 = 40 times 0.050^2 \/ 2 = 0.050$~J です（$t = 0$ の値 $0.032 + 0.018$ と同じ）。$k xi^2 \/ 2 = E cos^2 (omega t - phi)$、$m (xi')^2 \/ 2 = E sin^2 (omega t - phi)$ なので、2つは1周期に2回ずつ入れかわります。

  #strong[(3)]　$U$ を微分すると $U'(x) = 3 x^2 - 12 = 3 (x - 2)(x + 2)$ なので、平衡点は $x = 2$ と $x = -2$ です。$U''(x) = 6 x$ から、$U''(2) = 12 > 0$ で $x = 2$ は安定、$U''(-2) = -12 < 0$ で $x = -2$ は不安定です。$x = 2$ のまわりでは
  $ omega = sqrt((U''(2)) / m) = sqrt(12 / 2.0) = sqrt(6) approx 2.4 "rad/s" $
  で、周期は $2 pi \/ omega approx 2.6$~s です。

  #strong[(4)]　$U'''(x) = 6$ なので
  $ (3 U''(2)) / (|U'''(2)|) = (3 times 12) / 6 = 6 "m" $
  です。振れ幅が 6 m よりずっと小さければ、近似が使えます。実際、$xi = x - 2$ とすると
  $ U(x) - U(2) = (x - 2)^2 (x + 4) = 6 xi^2 + xi^3 $
  で、3次の項と2次の項の比は、ちょうど $abs(xi) \/ 6$ です。不安定な平衡点までの距離 4 m にも近いので、それよりずっと小さな振れ幅でなければなりません。

  #strong[(5)]　$x = -2$ からのずれを $xi$ とすると、$m xi'' = -U''(-2) xi = 12 xi$ で、$xi'' = 6 xi$ です。$kappa = sqrt(6) approx 2.4$~1/s とすると、$xi(0) = xi_0$、$xi'(0) = 0$ の解は
  $ xi = xi_0 / 2 (upright(e)^(kappa t) + upright(e)^(-kappa t)) = xi_0 cosh kappa t $
  で、ずれが小さいあいだは、やがて $upright(e)^(kappa t)$ のように増えていき（約 0.41 s ごとに約 2.7 倍）、物体は平衡点から離れていきます。
]

#answer("out6", [6], kind: [到達テスト], aim: [重ね合わせの原理が線形だから成り立つことを説明すること。特性方程式で、異なる2つの実数の解と重解の場合の解を求めること。一般解がすべての解であることを示し、増えていく解を読むこと。複素数の解から実数の解を作り、複素表示で振幅・位相・速度を読むこと。振動の積の注意を確かめること。], back: [第6節（線形同次方程式と特性方程式の定義、定理「重ね合わせの原理」、ステップ1〜3、#study-ref("read-10")[解説例「上向きに立てた振り子」]）、第7節（ステップ1〜3、複素表示の定義、よくある誤解）])[
  #strong[(1)]　$X = C_1 x_1 + C_2 x_2$ とおいて代入すると
  $ X'' + a X' + b X = C_1 (x''_1 + a x'_1 + b x_1) + C_2 (x''_2 + a x'_2 + b x_2) = 0 $
  です。$x = -6 t^(-2)$ では $x'' = -36 t^(-4)$、$-x^2 = -36 t^(-4)$ で解です。$2 x$ では $(2 x)'' = -72 t^(-4)$ ですが、$-(2 x)^2 = -144 t^(-4)$ で、解ではありません。$x^2$ の項は $x$ について1次ではないので、$x$ を2倍すると右辺は4倍になり、左辺の2倍とつり合わなくなるからです。

  重ね合わせの原理は、方程式が線形のときだけ成り立ちます。

  #strong[(2)]　特性方程式は $(lambda - 3)(lambda + 2) = 0$ なので
  $ x = C_1 upright(e)^(3 t) + C_2 upright(e)^(-2 t) $
  です。初期条件から、$C_1 + C_2 = 0$ と $3 C_1 - 2 C_2 = 5$ が成り立つので、$C_1 = 1$、$C_2 = -1$ です。求める解は $x = upright(e)^(3 t) - upright(e)^(-2 t)$ です。

  2つ目の方程式では、特性方程式が $(lambda - 2)^2 = 0$ で、$2$ が重解です。一般解は
  $ x = (C_1 + C_2 t) upright(e)^(2 t) $
  です。$x = t upright(e)^(2 t)$ を微分すると
  $ x' = (1 + 2 t) upright(e)^(2 t), quad x'' = (4 + 4 t) upright(e)^(2 t) $
  なので
  $ x'' - 4 x' + 4 x = (4 + 4 t - 4 - 8 t + 4 t) upright(e)^(2 t) = 0 $
  です。$upright(e)^(2 t)$ も解なので、重ね合わせの原理から、一般解も解です。

  #strong[(3)]　1階の方程式に分けるため、$u = theta' + kappa theta$ とおくと、$u' = theta'' + kappa theta' = kappa^2 theta + kappa theta' = kappa u$ です。$(u upright(e)^(-kappa t))' = 0$ なので $u = u_0 upright(e)^(kappa t)$ に限られます。次に $theta' + kappa theta = u_0 upright(e)^(kappa t)$ に積分因子 $upright(e)^(kappa t)$ をかけると $(theta upright(e)^(kappa t))' = u_0 upright(e)^(2 kappa t)$ で
  $ theta = u_0 / (2 kappa) upright(e)^(kappa t) + C_2 upright(e)^(-kappa t) $
  です。どの解もこの形なので、一般解は $C_1 upright(e)^(kappa t) + C_2 upright(e)^(-kappa t)$ の形に限られます。数値では $kappa = sqrt(9.8 \/ 0.98) = sqrt(10) approx 3.16$~1/s で、初期条件から $C_1 = C_2 = 0.005$、$theta = 0.010 cosh kappa t$ です。

  $theta = 0.50$ では $cosh kappa t = 50$ で、$upright(e)^(-kappa t)$ は小さいので $upright(e)^(kappa t) approx 100$、$kappa t approx 2 ln 10 = 4.6$ で、$t approx 4.6 \/ 3.16 approx 1.5$~s です。

  #strong[(4)]　特性方程式は $lambda^2 + 4 lambda + 13 = 0$ で、その解は
  $ lambda = -2 plus.minus 3 ii $
  です。$z = upright(e)^((-2 + 3 ii) t) = upright(e)^(-2 t) cos 3 t + ii upright(e)^(-2 t) sin 3 t$ を $x + ii y$ とすると、係数が実数なので、方程式に入れた結果は $(x'' + 4 x' + 13 x) + ii (y'' + 4 y' + 13 y) = 0$ です。実部も虚部も0なので、$x = upright(e)^(-2 t) cos 3 t$ も $y = upright(e)^(-2 t) sin 3 t$ も解で、一般解は $upright(e)^(-2 t) (C_1 cos 3 t + C_2 sin 3 t)$ です。

  #strong[(5)]　$A = 2.0 upright(e)^(ii pi \/ 3)$ なので、$x = 2.0 cos (5.0 t - pi \/ 3)$ です。速度の複素振幅は
  $ -ii omega A = 5.0 upright(e)^(-ii pi \/ 2) times 2.0 upright(e)^(ii pi \/ 3) = 10 upright(e)^(-ii pi \/ 6) $
  なので、速度の振幅は 10 m/s、位相の遅れは $-pi \/ 6$（つまり $pi \/ 6$ だけ進んでいる）で、$v = 10 cos (5.0 t + pi \/ 6)$ です。

  $x$ を直接微分しても同じになります。積については
  $ cos 5 t sin 5 t = 1 / 2 sin 10 t, quad op("Re") [ii upright(e)^(-10 ii t)] = op("Re") [ii cos 10 t + sin 10 t] = sin 10 t $
  で、2倍違います。振動どうしの積は、先に実部をとってから計算します。
]

#answer("out7", [7], kind: [到達テスト], aim: [減衰振動の方程式を解き、過減衰・臨界減衰・減衰振動を区別すること。振れ幅の減り方を求め、臨界減衰が速く止まることを説明すること。], back: [第8節（ステップ1〜4、減衰振動と臨界減衰・過減衰の定義、図8.2）])[
  #strong[(1)]　$m x'' = -k x - b x'$ を $m$ で割ると $x'' + (b \/ m) x' + (k \/ m) x = 0$ なので、$gamma = b \/ m$、$omega_0 = sqrt(k \/ m) = sqrt(8.0 \/ 0.50) = 4.0$~rad/s です。$2 omega_0 = 8.0$~1/s と比べると、$b = 1.0$ では $gamma = 2.0 < 8.0$ で減衰振動、$b = 4.0$ では $gamma = 8.0$ で臨界減衰、$b = 5.0$ では $gamma = 10 > 8.0$ で過減衰です。

  #strong[(2)]　$gamma = 2.0$~1/s なので、振動の角振動数は $omega_1 = sqrt(omega_0^2 - gamma^2 \/ 4) = sqrt(15) approx 3.9$~rad/s で、解は
  $ x = upright(e)^(-t) (C_1 cos omega_1 t + C_2 sin omega_1 t) $
  です。$x(0) = C_1 = 0.10$、$x'(0) = -C_1 + omega_1 C_2 = -0.10$ から $C_2 = 0$ で
  $ x = 0.10 upright(e)^(-t) cos (sqrt(15) t) $
  です。振れ幅 $0.10 upright(e)^(-t)$ が半分になるのは、$t = ln 2 approx 0.69$~s です。

  #strong[(3)]　$b = 4.0$ では $gamma = 2 omega_0$ で、$x = (C_1 + C_2 t) upright(e)^(-4 t)$ です。$C_1 = 0.10$、$x'(0) = C_2 - 4 C_1 = 0$ から $C_2 = 0.40$ で、$x = 0.10 (1 + 4 t) upright(e)^(-4 t)$ です。$b = 5.0$ では特性方程式 $lambda^2 + 10 lambda + 16 = 0$ の解が $-2$ と $-8$ で、$x = C_1 upright(e)^(-2 t) + C_2 upright(e)^(-8 t)$ です。$C_1 + C_2 = 0.10$、$-2 C_1 - 8 C_2 = 0$ から $C_1 = 2 \/ 15$、$C_2 = -1 \/ 30$ です。時間がたつと、臨界減衰は $t upright(e)^(-4 t)$、過減衰は $upright(e)^(-2 t)$ のように減ります。$upright(e)^(-4 t)$ は $upright(e)^(-2 t)$ よりずっと速く小さくなるので、臨界減衰の方が速く0に近づきます。
]

#answer("out8", [8], kind: [到達テスト], aim: [積の時間平均を複素表示で求めること。押す力の仕事率の平均と、抵抗力が奪うエネルギーのつり合いを示すこと。共鳴の幅が $gamma$ になることを示すこと。Q値を、共鳴の鋭さと減衰の遅さの両方から読むこと。], back: [第8節（エネルギーの段落、確認問題8.4）、第10節（ステップ1〜3、複素表示の時間平均・共鳴の幅・Q値の定義、#study-ref("qE10-8")[例題「おんさの Q値」]）])[
  #strong[(1)]　$x$ の複素振幅は3、$y$ の複素振幅は $2 upright(e)^(ii pi \/ 3)$ なので
  $ chevron.l x y chevron.r = 1 / 2 op("Re") [3 times 2 upright(e)^(-ii pi \/ 3)] = 3 cos pi / 3 = 1.5 $
  です。

  #strong[(2)]　速度の複素振幅は $-ii omega A$ なので、$chevron.l P chevron.r = (1 \/ 2) op("Re") [F_0 overline((-ii omega A))] = (1 \/ 2) F_0 omega op("Im") A$ です。$A = f_0 \/ (omega_0^2 - omega^2 - ii gamma omega)$（$f_0 = F_0 \/ m$）を入れると
  $ chevron.l P chevron.r = F_0^2 / (2 m) (gamma omega^2) / ((omega_0^2 - omega^2)^2 + gamma^2 omega^2) $
  で、$omega = omega_0$ では $F_0^2 \/ (2 m gamma) = 0.20^2 \/ (2 times 0.50 times 0.50) = 0.080$~W です。抵抗力が奪うエネルギーの平均は $b chevron.l v^2 chevron.r = (m gamma \/ 2) omega^2 abs(A)^2$ で、$abs(A)^2$ を入れると上の式と同じになります。

  #colbreak()
  #strong[(3)]　$chevron.l P chevron.r = P_"max" \/ (1 + ((omega_0^2 - omega^2) \/ (gamma omega))^2)$ なので、半分になるのは $omega_0^2 - omega^2 = plus.minus gamma omega$ のときです。正の解は
  $ omega = sqrt(omega_0^2 + gamma^2 / 4) plus.minus gamma / 2 approx 20.25, quad 19.75 "rad/s" $
  で、差はちょうど $gamma = 0.50$~rad/s です。

  #strong[(4)]　$Q = omega_0 \/ gamma = 20 \/ 0.50 = 40$ です。エネルギーが $1 \/ upright(e)$ になる時間は $1 \/ gamma = 2.0$~s で、そのあいだの振動の回数は $Q \/ (2 pi) approx 6.4$ 回です。1周期に失われる割合は、およそ $2 pi \/ Q approx 0.16$ です（$upright(e)^(-gamma t)$ から計算すると $1 - upright(e)^(-2 pi \/ Q) approx 0.15$ で、$Q$ が大きいほど $2 pi \/ Q$ に近づきます）。
]
