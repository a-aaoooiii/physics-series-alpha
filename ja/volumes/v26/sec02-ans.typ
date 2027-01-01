#import "/template/physics.typ": *

#ans-chapter([第2節　拡散方程式を解く])

#block(breakable:false)[
#answer("s2.1", [2.1], aim: [初めの分布が $sin$ の形の和なら、各項がそのまま独立に消えていくことと、時定数が $n^2$ に反比例することを、数で確かめること。])[
  #strong[(1)]　初めの分布は、すでに $sin$ だけのフーリエ級数の形で、$b_1 = U_0$、$b_3 = U_0 \/ 2$、ほかの係数は0です。$tau_3 = tau_1 \/ 9$ なので
  $ u(x, t) = U_0 sin (pi x) / L dot ee^(-t \/ tau_1) + U_0 / 2 sin (3 pi x) / L dot ee^(-9 t \/ tau_1) $
  です。

  #strong[(2)]　振幅の比は
  $ ((U_0 \/ 2) ee^(-9 t \/ tau_1)) / (U_0 ee^(-t \/ tau_1)) = 1 / 2 ee^(-8 t \/ tau_1) $
  で、初めの値は $1 \/ 2$ です。比が初めの $1 \/ 100$ になるのは $ee^(-8 t \/ tau_1) = 1 \/ 100$ のときで、両辺の自然対数をとると
  $ t = tau_1 / 8 ln 100 approx 4.605 / 8 tau_1 approx 0.576 tau_1 $
  です。

  #strong[(3)]　$tau_1 = (0.30)^2 \/ (pi^2 times 2.0 times 10^(-5)) approx 456$~s なので、$t approx 0.5756 times 456 approx 262$~s（4分あまり）です。
]
]

#block(breakable:false)[
#answer("s2.2", [2.2], aim: [ノイマン条件では $cos$ の級数になり、消えない $n = 0$ の項が残ることと、それが初めの温度の平均で、熱の量が保たれることに合っていることを確かめること。])[
  #strong[(1)]　右半分では $f = 0$ なので、積分は左半分だけです。
  $ a_0 = 2 / L integral_0^(L \/ 2) U_0 dif x = U_0 $
  $ a_n = 2 / L integral_0^(L \/ 2) U_0 cos (n pi x) / L dif x = (2 U_0) / L dot L / (n pi) [sin (n pi x) / L]_0^(L \/ 2) = (2 U_0) / (n pi) sin (n pi) / 2 $
  です。$n$ が偶数なら $sin(n pi \/ 2) = 0$ です。本文のステップ6の式に入れて
  $ u(x, t) = U_0 / 2 + (2 U_0) / pi sum_(n = 1)^infinity 1 / n sin (n pi) / 2 cos (n pi x) / L dot ee^(-n^2 t \/ tau_1) $
  です。

  #strong[(2)]　$t -> infinity$ では、$n >= 1$ の項がすべて0に近づき、$u -> U_0 \/ 2$ です。熱の量に比例する $integral_0^L u dif x$ は、初めが $U_0 times L \/ 2$、最後が $(U_0 \/ 2) times L$ で、等しくなっています。

  #strong[(3)]　$x = 0$ では $cos 0 = 1$ です。$n = 1, 3, 5$ で $sin(n pi \/ 2) = 1, -1, 1$ なので
  $ u(0, tau_1) = U_0 / 2 + (2 U_0) / pi (ee^(-1) - 1 / 3 ee^(-9) + 1 / 5 ee^(-25) - dots) approx U_0 (0.5 + 0.6366 times 0.3679) approx 0.734 U_0 $
  です。かっこ内で省いた部分の絶対値は $ee^(-9) \/ 3<4.2 times 10^(-5)$ です。結果を有効数字3けたで表すと値は変わりません。
]
]

#pagebreak(weak:true)
#answer("s2.3", [2.3], aim: [端の温度が 0 ℃ でないとき、時刻によらない解を引いて、両端が0の問題に直して解くこと。])[
  #strong[(1)]　時刻によらない解は、両端の温度を結ぶ直線です。
  $ u_"s" (x) = U_1 x / L $
  初めは $u = 0$ なので、$w(x, 0) = 0 - u_"s" (x) = -U_1 x \/ L$ です。$w$ は両端で0です。

  #strong[(2)]　係数は
  $ b_n = 2 / L integral_0^L (-(U_1 x) / L) sin (n pi x) / L dif x = -(2 U_1) / L^2 integral_0^L x sin (n pi x) / L dif x $
  です。部分積分で、$sin(n pi x \/ L)$ を $-(L \/ (n pi)) cos(n pi x \/ L)$ の導関数と見ると
  $ integral_0^L x sin (n pi x) / L dif x = [-(L x) / (n pi) cos (n pi x) / L]_0^L + L / (n pi) integral_0^L cos (n pi x) / L dif x = -L^2 / (n pi) cos n pi $
  です（後の積分は、$sin$ が両端で0なので0）。$cos n pi = (-1)^n$ から
  $ b_n = -(2 U_1) / L^2 dot (-L^2 / (n pi) (-1)^n) = (2 U_1) / (n pi) (-1)^n $
  です。したがって
  $ u(x, t) = U_1 x / L + (2 U_1) / pi sum_(n = 1)^infinity (-1)^n / n sin (n pi x) / L dot ee^(-n^2 t \/ tau_1) $
  です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　中央 $x = L \/ 2$ では、$n$ が偶数の項は $sin(n pi \/ 2) = 0$ なので消えます。$n = 1$ と $n = 3$ では、$(-1)^n sin(n pi \/ 2)$ がそれぞれ $-1$ と $+1$ なので
  $ u(L / 2, tau_1) = U_1 / 2 + (2 U_1) / pi (-ee^(-1) + 1 / 3 ee^(-9) - dots) approx U_1 (0.5 - 0.2342) approx 0.266 U_1 $
  です。$t = 0$ で同じ計算をすると、和は $(2 \/ pi)(-1 + 1 \/ 3 - 1 \/ 5 + dots) = (2 \/ pi)(-pi \/ 4) = -1 \/ 2$ で、$u(L \/ 2, 0) = 0$ に戻ります。ここで $1 - 1 \/ 3 + 1 \/ 5 - dots = pi \/ 4$ は、本文の#study-ref("read-5")[解説例「一様に熱した棒の両端を冷やす」]の中央の式で $t = 0$ とおいた $U_0 = (4 U_0 \/ pi)(1 - 1 \/ 3 + 1 \/ 5 - dots)$ から出ます。
  ]
]
