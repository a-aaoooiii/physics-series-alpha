#import "/template/physics.typ": *

#ans-chapter([第6節　連立微分方程式と行列])

#answer("s6.1", [6.1], aim: [連立線形微分方程式を行列で書き、固有ベクトルの向きに分けて解くこと。初期条件から係数を決め、それぞれの向きの成分の減り方の違いを読み取ること。])[
  $bold(x) = (T_1, T_2)$ とすると $bold(x)' = A bold(x)$ で、$A$ は1行目が $(-3, 1)$、2行目が $(1, -3)$ の行列です。固有方程式は $(-3 - lambda)^2 - 1 = 0$ で、$-3 - lambda = plus.minus 1$ から、固有値は $-2$ と $-4$ です。

  $lambda = -2$ では $A + 2 I$ の1行目 $(-1, 1)$ から固有ベクトルは $(1, 1)$、$lambda = -4$ では $A + 4 I$ の1行目 $(1, 1)$ から $(1, -1)$ です。したがって
  $ bold(x)(t) = c_1 upright(e)^(-2 t) mat(1; 1) + c_2 upright(e)^(-4 t) mat(1; -1) $
  です。$t = 0$ で、$c_1 + c_2 = 60$、$c_1 - c_2 = 20$ なので、$c_1 = 40$、$c_2 = 20$ で
  $ T_1(t) = 40 upright(e)^(-2 t) + 20 upright(e)^(-4 t), quad T_2(t) = 40 upright(e)^(-2 t) - 20 upright(e)^(-4 t) $
  です。$t = 0$ で、たしかに60と20です。平均の温度（$(1, 1)$ の向き）はまわりへ逃げる分だけ $upright(e)^(-2 t)$ で下がり、温度差（$(1, -1)$ の向き）は、たがいのやりとりも加わって、より速く $upright(e)^(-4 t)$ で小さくなります。
]

#answer("s6.2", [6.2], aim: [崩壊が続く2つの原子核の数を、連立線形微分方程式として解くこと。解から、途中の原子核の数が最も多くなる時刻を求めること。])[
  #strong[(1)]　$bold(x) = (N_A, N_B)$ とすると $bold(x)' = M bold(x)$ で、$M$ は1行目が $(-2, 0)$、2行目が $(2, -1)$ です。1行2列が0なので、固有方程式は $(-2 - lambda)(-1 - lambda) = 0$ で、固有値は $-2$ と $-1$ です。$lambda = -2$ では、$M + 2 I$ の2行目 $(2, 1)$ から $2 v_1 + v_2 = 0$ で、固有ベクトルは $(1, -2)$ です。$lambda = -1$ では、$M + I$ の1行目 $(-1, 0)$ から $v_1 = 0$ で、固有ベクトルは $(0, 1)$ です。

  #strong[(2)]　$bold(x)(t) = c_1 upright(e)^(-2 t) (1, -2) + c_2 upright(e)^(-t) (0, 1)$ で、$t = 0$ で $(N_0, 0)$ になるには、1番目の成分から $c_1 = N_0$、2番目の成分から $-2 c_1 + c_2 = 0$ で $c_2 = 2 N_0$ です。したがって
  $ N_A (t) = N_0 upright(e)^(-2 t), quad N_B (t) = 2 N_0 (upright(e)^(-t) - upright(e)^(-2 t)) $
  です。$N_A$ は、第2巻第2節と同じ、ただの崩壊です。

  #strong[(3)]　$N_B$ を微分すると
  $ N'_B = 2 N_0 (-upright(e)^(-t) + 2 upright(e)^(-2 t)) = 2 N_0 upright(e)^(-2 t) (2 - upright(e)^t) $
  で、$upright(e)^t < 2$ では正、$upright(e)^t > 2$ では負です。したがって、$N_B$ が最も多くなるのは $t = ln 2$（$upright(e)^t = 2$）のときで、$upright(e)^(-t) = 1 \/ 2$、$upright(e)^(-2 t) = 1 \/ 4$ なので、$N_B = 2 N_0 (1 \/ 2 - 1 \/ 4) = N_0 \/ 2$ です。
]

#answer("s6.3", [6.3], aim: [2乗すると零行列になる行列では、指数関数の級数が2項で終わることを確かめること。力がはたらかない運動を、行列の指数関数で解くこと。])[
  #strong[(1)]　$N^2$ の1行1列は $0 dot 0 + 1 dot 0 = 0$、1行2列は $0 dot 1 + 1 dot 0 = 0$、2行目はすべて0なので、$N^2$ は零行列です。すると $N^3 = N^2 N$ なども零行列で、級数は2項で終わり
  $ upright(e)^(N t) = I + N t = mat(1, t; 0, 1) $
  です。

  #strong[(2)]　$x' = v$、$v' = 0$ は、$(x, v)' = (v, 0) = N (x, v)$ と書けます。解は
  $ (x, v) = upright(e)^(N t) (x_0, v_0) = (x_0 + v_0 t, space v_0) $
  で、速度が一定のまま、位置が $v_0 t$ だけ進む、等速直線運動です。
]

#pagebreak(weak:true)
#answer("s6.4", [6.4], aim: [行列の指数関数の級数を、$A^2 = -omega^2 I$ を使って、$cos$ と $sin$ の級数にまとめること。単振動の解が行列の指数関数で書けることと、固有値の実部0と虚部 $omega$ が、振幅が変わらないことと角振動数に表れることを確かめること。])[
  #strong[(1)]　行と列を順にかけて
  $ A^2 = mat(0 dot 0 + 1 dot (-omega^2), 0 dot 1 + 1 dot 0; (-omega^2) dot 0 + 0 dot (-omega^2), (-omega^2) dot 1 + 0 dot 0) = mat(-omega^2, 0; 0, -omega^2) = -omega^2 I $
  で、$A$ の固有値はステップ5の $plus.minus ii omega$、実部は0、虚部は $plus.minus omega$ です。

  #strong[(2)]　$A^(2 m) = (-omega^2)^m I$、$A^(2 m + 1) = (-omega^2)^m A$ なので、偶数乗の項を集めると
  $ (1 - (omega t)^2 / 2! + (omega t)^4 / 4! - dots.c) I = cos omega t space I $
  です。奇数乗の項は、$A^(2 m + 1) t^(2 m + 1) = (-1)^m (omega t)^(2 m + 1) A \/ omega$ なので
  $ 1 / omega (omega t - (omega t)^3 / 3! + (omega t)^5 / 5! - dots.c) A = (sin omega t) / omega A $
  です。合わせて、$upright(e)^(A t) = cos omega t space I + (sin omega t) \/ omega space A$ です。

  #strong[(3)]　$A (x_0, v_0) = (v_0, -omega^2 x_0)$ なので
  $ upright(e)^(A t) mat(x_0; v_0) = cos omega t mat(x_0; v_0) + (sin omega t) / omega mat(v_0; -omega^2 x_0) = mat(x_0 cos omega t + (v_0 \/ omega) sin omega t; v_0 cos omega t - omega x_0 sin omega t) $
  です。1番目の成分が単振動の解、2番目がその速度です。固有値の実部が0なので振幅は変わらず、虚部の $omega$ が角振動数です。
]
