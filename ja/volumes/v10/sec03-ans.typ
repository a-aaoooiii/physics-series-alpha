#import "/template/physics.typ": *

#ans-chapter([第3節　複素フーリエ級数])

#block(breakable:false)[
#answer("s3.1", [3.1], aim: [オイラーの公式で、三角関数の積を $upright(e)^(ii n x)$ の和に直して係数を読むこと。微分と平行移動が係数のかけ算になることを、直接書き直した式で確かめること。])[
  #strong[(1)]　$cos x = (upright(e)^(ii x) + upright(e)^(-ii x)) \/ 2$ を2乗すると、$upright(e)^(ii x) upright(e)^(-ii x) = 1$ なので
  $ cos^2 x = (upright(e)^(2 ii x) + 2 + upright(e)^(-2 ii x)) / 4 = 1 / 2 + 1 / 4 upright(e)^(2 ii x) + 1 / 4 upright(e)^(-2 ii x) $
  です。0でない係数は、$c_0 = 1 \/ 2$、$c_2 = c_(-2) = 1 \/ 4$ です。

  #strong[(2)]　$k_n = n$ なので、ステップ3から、$f'$ の係数は $ii n c_n$ です。0でないのは $n = plus.minus 2$ だけで、$c_(plus.minus 2) = 1 \/ 4$ に $plus.minus 2 ii$ をかけた $plus.minus ii \/ 2$ です。直接書き直すと
  $ f'(x) = -sin 2 x = - (upright(e)^(2 ii x) - upright(e)^(-2 ii x)) / (2 ii) = ii / 2 upright(e)^(2 ii x) - ii / 2 upright(e)^(-2 ii x) $
  で一致します。ステップ4から、$pi \/ 2$ ずらした関数の係数は $upright(e)^(-ii n pi \/ 2) c_n$ です。$c_0 = 1 \/ 2$ はそのままで、$n = plus.minus 2$ では $upright(e)^(minus.plus ii pi) = -1$ がかかって $-1 \/ 4$ になり
  $ sin^2 x = (1 - cos 2 x) / 2 = 1 / 2 - 1 / 4 upright(e)^(2 ii x) - 1 / 4 upright(e)^(-2 ii x) $
  と一致します。
]
]

#block(breakable:false)[
#answer("s3.2", [3.2], aim: [複素数の指数関数のまま部分積分して、$c_n$ を求めること。$c_n = (a_n - ii b_n) \/ 2$ の関係で、実数の係数と結びつけること。])[
  $c_0$ は $f$ の平均で、$f$ は奇関数なので0です。$n != 0$ では、部分積分で $upright(e)^(-ii n x)$ を $upright(e)^(-ii n x) \/ (-ii n)$ の導関数と見ると
  $ integral_(-pi)^pi x upright(e)^(-ii n x) dif x = [(x upright(e)^(-ii n x)) / (-ii n)]_(-pi)^pi - 1 / (-ii n) integral_(-pi)^pi upright(e)^(-ii n x) dif x $
  です。2つ目は、1周期の積分なので0です。1つ目は、$upright(e)^(plus.minus ii n pi) = (-1)^n$ と $1 \/ (-ii n) = ii \/ n$ を使って
  $ [(x upright(e)^(-ii n x)) / (-ii n)]_(-pi)^pi = ii / n (pi (-1)^n + pi (-1)^n) = (2 pi ii (-1)^n) / n $
  です。したがって
  $ c_n = 1 / (2 pi) times (2 pi ii (-1)^n) / n = (ii (-1)^n) / n $
  です。$a_n = 0$、$b_n = 2 (-1)^(n + 1) \/ n$ を $c_n = (a_n - ii b_n) \/ 2$ に入れると、$-ii (-1)^(n + 1) \/ n = ii (-1)^n \/ n$ で一致します。
]
]

#block(breakable:false)[
#answer("s3.3", [3.3], aim: [離散フーリエ変換の定義の和を、$N = 4$ で手で計算すること。実数の並びの性質 $U_(N - j) = overline(U_j)$ と、戻す式を確かめること。])[
  $N = 4$ では $upright(e)^(-2 pi ii j n \/ 4) = (-ii)^(j n)$ で、$u_0 = u_1 = 1$ だけが残るので、$U_j = 1 + (-ii)^j$ です。$j = 0, 1, 2, 3$ で、$(-ii)^j = 1, -ii, -1, ii$ なので
  $ U_0 = 2, quad U_1 = 1 - ii, quad U_2 = 0, quad U_3 = 1 + ii $
  です。$U_3 = 1 + ii$ は $U_1 = 1 - ii$ の共役で、$U_(4 - 1) = overline(U_1)$ を満たします。戻す式で $n = 0$ とおくと、$upright(e)^0 = 1$ なので
  $ u_0 = 1 / 4 (U_0 + U_1 + U_2 + U_3) = 1 / 4 (2 + (1 - ii) + 0 + (1 + ii)) = 1 $
  で、もとの値に戻ります。
]
]

#block(breakable:false)[
#answer("s3.4", [3.4], aim: [初めのずれを基準振動の成分に分け、成分ごとに単振動させてから足し戻すこと。離散フーリエ変換が、連成振動を解く道具になることを見ること。])[
  #strong[(1)]　0番目の値だけが1なので、$U_j = u_0 upright(e)^0 = 1$（すべての $j$）です。$theta_j = 2 pi j \/ 4$ は $0, pi \/ 2, pi, 3 pi \/ 2$ なので
  $ omega_0 = 0, quad omega_1 = 2 Omega sin pi / 4 = sqrt(2) Omega, quad omega_2 = 2 Omega sin pi / 2 = 2 Omega, quad omega_3 = 2 Omega sin (3 pi) / 4 = sqrt(2) Omega $
  です。$j = 1$ と $j = 3$ は縮退しています。

  #strong[(2)]　時刻 $t$ では、それぞれの成分が $U_j cos omega_j t = cos omega_j t$ になり、これを戻す式で足します。$upright(e)^(ii n theta_3) = upright(e)^(3 ii pi n \/ 2) = upright(e)^(-ii pi n \/ 2)$ なので、$j = 1$ と $j = 3$ の組は $2 cos(pi n \/ 2)$ になり
  $ u_n (t) = 1 / 4 [1 + 2 cos (pi n) / 2 cos sqrt(2) Omega t + (-1)^n cos 2 Omega t] $
  です。$n = 0$ と $n = 2$ では
  $ u_0 (t) = 1 / 4 (1 + 2 cos sqrt(2) Omega t + cos 2 Omega t), quad u_2 (t) = 1 / 4 (1 - 2 cos sqrt(2) Omega t + cos 2 Omega t) $
  で、$t = 0$ では $u_0 = (1 + 2 + 1) \/ 4 = 1$、$u_2 = (1 - 2 + 1) \/ 4 = 0$ と、もとのずれに戻ります。定数の $1 \/ 4$ は、輪全体がそろってずれる形（角振動数0）の成分で、4つのずれの平均です。

  輪全体を動かす力がないので、時間がたっても変わりません。
]
]
