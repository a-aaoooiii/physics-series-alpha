#import "/template/physics.typ": *

#ans-chapter([第4節　変分法の例])

#block(breakable:false)[
#answer("s4.1", [4.1], aim: [オイラー-ラグランジュ方程式と第一積分を書き、双曲線関数の性質で確かめること。])[
  #strong[(1)]　$f = p^2 + y^2$ なので、$partial f \/ partial y' = 2 y'$、$partial f \/ partial y = 2 y$ です。オイラー-ラグランジュ方程式は
  $ upright(d) / (upright(d) x) (2 y') - 2 y = 0, quad "つまり" quad y'' = y $
  です。$f$ は $x$ を含まないので、第一積分は $y' (partial f \/ partial y') - f = 2 y'^2 - (y'^2 + y^2) = y'^2 - y^2$ です。

  #strong[(2)]　$y = sinh x$ では、$y' = cosh x$、$y'' = sinh x = y$ なので、方程式を満たします。第一積分は $y'^2 - y^2 = cosh^2 x - sinh^2 x = 1$ で、$x$ によらず一定です。
]
]

#block(breakable:false)[
#answer("s4.2", [4.2], aim: [サイクロイドが方程式を満たすことと、時間は違っても最後の速さは力学的エネルギー保存則で同じになることを、数で確かめること。])[
  #strong[(1)]　$sqrt(R \/ g) = sqrt(0.50 \/ 9.8)$~s $approx 0.226$~s です。サイクロイドでは
  $ t_"サ" = pi sqrt(R / g) approx 3.14 times 0.226 "s" approx 0.71 "s" $
  です。線分では、$sqrt(pi^2 + 4) approx 3.72$ なので
  $ t_"線" = sqrt(pi^2 + 4) sqrt(R / g) approx 3.72 times 0.226 "s" approx 0.84 "s" $
  です。

  #strong[(2)]　どちらの針金でも、垂直抗力は仕事をしません。B までに下がった高さ $2 R = 1.0$~m の分だけ、運動エネルギーが増えます。$(1 \/ 2) m v^2 = m g times 2 R$ から
  $ v = sqrt(4 g R) = sqrt(4 times 9.8 times 0.50) "m/s" approx 4.4 "m/s" $
  で、2つの針金で同じです。

  #strong[(3)]　$theta = pi \/ 2$ では $cos theta = 0$、$sin theta = 1$ なので、$y = R$、$y' = 1$ で、$y (1 + y'^2) = 2 R$ を満たします。
]
]

#block(breakable:false)[
#answer("s4.3", [4.3], aim: [膜の断面の式から輪の半径を求め、面積を積分で計算すること。円筒より面積が小さいことを数で確かめること。])[
  #strong[(1)]　$r_0 = c cosh (a \/ c) = 1.0 times cosh 0.5$~m $approx 1.13$~m です。

  #strong[(2)]　$y = cosh x$（$c = 1.0$~m、長さは m で測ります）では $sqrt(1 + y'^2) = cosh x$ なので、面積は
  $ A = 2 pi integral_(-0.5)^(0.5) cosh^2 x dif x = pi integral_(-0.5)^(0.5) (cosh 2 x + 1) dif x $
  です。$cosh 2 x$ の原始関数は $(1 \/ 2) sinh 2 x$ なので
  $ A = pi [1 / 2 sinh 2 x + x]_(-0.5)^(0.5) = pi (sinh 1 + 1) approx 3.14 times 2.175 space "m"^2 approx 6.83 space "m"^2 $
  です（$sinh$ は奇関数なので、$sinh(-1) = -sinh 1$ です）。

  #strong[(3)]　半径 $r_0 approx 1.13$~m、長さ 1.0~m の円筒の面積は、$2 pi r_0 times 1.0$~m $approx 7.09 space "m"^2$ です（$r_0 approx 1.128$~m で計算）。cosh の形の膜のほうが、約 0.25 m²（約 3.5%）小さくなります。
]
]
