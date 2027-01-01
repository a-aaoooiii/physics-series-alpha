#import "/template/physics.typ": *

#ans-chapter([第6節　2階線形微分方程式])

#answer("s6.1", [6.1], aim: [特性方程式を作って解き、解の種類（異なる2つの実数の解か、重解か）に応じて一般解を書くこと。1階の方程式2つに分けて、解がその形に限られることを示すこと。])[
  #strong[(1)]　特性方程式は $lambda^2 - 5 lambda + 6 = (lambda - 2)(lambda - 3) = 0$ で、$lambda = 2, 3$ です。一般解は
  $ x = C_1 upright(e)^(2 t) + C_2 upright(e)^(3 t) $
  です。

  #strong[(2)]　特性方程式は $lambda^2 - 4 = 0$ で、$lambda = plus.minus 2$ です。一般解は
  $ x = C_1 upright(e)^(2 t) + C_2 upright(e)^(-2 t) $
  です。$upright(e)^(2 t) = cosh 2 t + sinh 2 t$、$upright(e)^(-2 t) = cosh 2 t - sinh 2 t$ なので
  $ x = (C_1 + C_2) cosh 2 t + (C_1 - C_2) sinh 2 t = A cosh 2 t + B sinh 2 t $
  とも書けます（$A$、$B$ は定数）。双曲線関数の定義は第2巻第7節にあります。

  #strong[(3)]　特性方程式は $lambda^2 + 4 lambda + 4 = (lambda + 2)^2 = 0$ で、重解 $lambda = -2$ です。どの解 $x$ についても、$y = x' + 2 x$ とおくと
  $ y' + 2 y = x'' + 2 x' + 2 x' + 4 x = x'' + 4 x' + 4 x = 0 $
  なので、$y = C upright(e)^(-2 t)$ に限られます。すると $x' + 2 x = C upright(e)^(-2 t)$ で、積分因子 $upright(e)^(2 t)$ をかけると $(upright(e)^(2 t) x)' = C$ です。積分して $upright(e)^(2 t) x = C t + D$ なので、解は
  $ x = (C t + D) upright(e)^(-2 t) $
  の形に限られます。これが一般解で、ステップ2の $(C_1 + C_2 t) upright(e)^(-2 t)$ と同じ形です。
]

#answer("s6.2", [6.2], aim: [一般解の2つの定数を初期条件から決めること。導関数が0になる時刻から、いちばん大きな値を求めること。])[
  特性方程式 $lambda^2 + 5 lambda + 4 = (lambda + 1)(lambda + 4) = 0$ から $lambda = -1, -4$ で、$x = C_1 upright(e)^(-t) + C_2 upright(e)^(-4 t)$ です。初期条件から
  $ C_1 + C_2 = 0, quad -C_1 - 4 C_2 = 3 $
  なので、$C_2 = -1$、$C_1 = 1$ で
  $ x(t) = upright(e)^(-t) - upright(e)^(-4 t) $
  です。$x' = -upright(e)^(-t) + 4 upright(e)^(-4 t) = 0$ となるのは $upright(e)^(3 t) = 4$、つまり $t = (ln 4) \/ 3 approx 0.46$ のときです。そのとき $upright(e)^(-t) = 4^(-1 \/ 3)$ なので
  $ x = 4^(-1 \/ 3) - 4^(-4 \/ 3) = 4^(-1 \/ 3) (1 - 1 / 4) approx 0.63 times 0.75 approx 0.47 $
  です。$x$ は 0 から増えていちばん大きくなり、そのあと0に近づいていきます。
]

#answer("s6.3", [6.3], aim: [重ね合わせの原理を、代入で確かめること。右辺が0でない方程式では、解の定数倍が解にならないことを確かめること。])[
  #strong[(1)]　$x''_1 = 4 upright(e)^(2 t) = 4 x_1$、$x''_2 = 4 upright(e)^(-2 t) = 4 x_2$ なので、どちらも $x'' - 4 x = 0$ を満たします。$x = 3 x_1 - x_2 = 3 upright(e)^(2 t) - upright(e)^(-2 t)$ では
  $ x'' - 4 x = (12 upright(e)^(2 t) - 4 upright(e)^(-2 t)) - 4 (3 upright(e)^(2 t) - upright(e)^(-2 t)) = 0 $
  で、解です。

  #strong[(2)]　定数の関数 $x = -2$ では $x' = x'' = 0$ なので、左辺は $-2 times (-2) = 4$ で、解です。$x = -4$ なら $x'' + x' - 2 x = 8$ で、4 ではないので解ではありません。右辺の4は $x$ によらないので、$x$ を2倍すると左辺だけが2倍になり、等式がくずれます。重ね合わせの原理は、右辺が0の（同次の）方程式でだけ成り立ちます。
]

#answer("s6.4", [6.4], aim: [増えていく解 $theta_0 cosh kappa t$ に数値を入れ、指数関数で時間を求めること。])[
  棒の長さから、$kappa = sqrt(g \/ ell) = sqrt(10) approx 3.16$~1/s です。$theta(t) = theta_0 cosh kappa t$ が $0.10$ になるのは $cosh kappa t = 100$ のときです。$kappa t$ が大きいので $cosh kappa t approx upright(e)^(kappa t) \/ 2$ として、$upright(e)^(kappa t) approx 200$ から
  $ t approx (ln 200) / kappa approx 5.30 / 3.16 approx 1.7 "s" $
  です。わずか 0.001 rad の傾きでも、2 秒もたたずに 100 倍の 0.1 rad まで倒れます。
]
