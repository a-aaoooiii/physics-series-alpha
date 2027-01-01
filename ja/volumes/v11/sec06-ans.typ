#import "/template/physics.typ": *

#ans-chapter([第6節　弦の振動をモードに分ける])

#block(breakable:false)[
#answer("s6.1", [6.1], aim: [分離定数が負でないと、両端を固定した条件を満たす0でない解がないことを、具体的に確かめること。])[
  #strong[(1)]　左端の条件 $X(0) = C + D = 0$ から $D = -C$ です。右端の条件は
  $ X(L) = C (upright(e)^(p L) - upright(e)^(-p L)) = 0 $
  です。$p L > 0$ なので $upright(e)^(p L) > 1 > upright(e)^(-p L)$ で、かっこの中は0ではありません。したがって $C = 0$、$D = 0$ で、$X = 0$ です。

  #strong[(2)]　$X'' = 0$ なら $X = C + D x$ で、$X(0) = C = 0$、$X(L) = D L = 0$ なので $X = 0$ です。
]
]

#block(breakable:false)[
#answer("s6.2", [6.2], aim: [はじめの形がいくつかのモードの和のとき、各モードの基準座標を、自分の角振動数で単振動させて足すこと。周期が基本振動で決まることを確かめること。])[
  #strong[(1)]　はじめの形が、すでに $n = 1$ と $n = 3$ のモードの和なので、$A_1 = a$、$A_3 = a \/ 2$ で、ほかの係数は0です。$w_0 = 0$ なので $B_n = 0$ で
  $ u(x, t) = a sin (pi x) / L cos omega_1 t + a / 2 sin (3 pi x) / L cos omega_3 t, quad omega_1 = (pi v) / L, quad omega_3 = (3 pi v) / L $
  です。0でない基準座標は、$q_1 = a cos omega_1 t$ と、$q_3 = (a \/ 2) cos omega_3 t$ の2つで、それぞれ $q''_n = -omega_n^2 q_n$ に従う、ばらばらの単振動です（ステップ5の表）。

  #strong[(2)]　$t = L \/ (3 v)$ では $omega_1 t = pi \/ 3$、$omega_3 t = pi$ なので、$cos omega_1 t = 1 \/ 2$、$cos omega_3 t = -1$ で
  $ u = a / 2 sin (pi x) / L - a / 2 sin (3 pi x) / L $
  です。

  #strong[(3)]　はじめの形に戻るには、$cos omega_1 t = 1$ と $cos omega_3 t = 1$ が同時に成り立つ必要があります。$omega_3 = 3 omega_1$ なので、$omega_1 t = 2 pi$ のとき、つまり $t = 2 L \/ v$ に初めて戻ります。
]
]

#block(breakable:false)[
#answer("s6.3", [6.3], aim: [つまむ位置に節をもつモードは含まれないことを、係数の式と節の位置の両方で確かめること。])[
  #strong[(1)]　$b_n$ が0になるのは $sin(n pi \/ 4) = 0$ のとき、つまり $n = 4, 8, 12, dots$ です。これらのモードは、つまんだ点 $x = L \/ 4$ に節をもちます。三角の形の係数は、つまんだ点でのモードの値 $sin(n pi \/ 4)$ に比例するので、そこに節をもつモードは含まれません。

  #strong[(2)]　$b_2 \/ b_1 = (sin(pi \/ 2) \/ 4) \/ (sin(pi \/ 4) \/ 1) = (1 \/ 4) \/ (sqrt(2) \/ 2) = sqrt(2) \/ 4 approx 0.35$ です。
]
]

#block(breakable:false)[
#answer("s6.4", [6.4], aim: [たたいた弦の係数を、はじめの速度の $sin$ だけのフーリエ係数として計算し、$n$ についての小さくなり方を読むこと。])[
  #strong[(1)]　$B_n = (2 \/ (L omega_n)) integral w_0 sin(n pi x \/ L) dif x$ で、$w_0$ は $L \/ 2 - d \/ 2 < x < L \/ 2 + d \/ 2$ でだけ $W$ なので
  $ B_n = (2 W) / (L omega_n) dot L / (n pi) [cos (n pi (L \/ 2 - d \/ 2)) / L - cos (n pi (L \/ 2 + d \/ 2)) / L] $
  です。$cos(A - B) - cos(A + B) = 2 sin A sin B$（$A = n pi \/ 2$、$B = n pi d \/ (2 L)$）から
  $ B_n = (4 W) / (n pi omega_n) sin (n pi) / 2 sin (n pi d) / (2 L) $
  です。

  #strong[(2)]　$n pi d \/ (2 L)$ が小さいとき、$sin(n pi d \/ (2 L)) approx n pi d \/ (2 L)$ なので
  $ B_n approx (4 W) / (n pi omega_n) sin (n pi) / 2 dot (n pi d) / (2 L) = (2 W d) / (L omega_n) sin (n pi) / 2 $
  で、ステップ4の式です。$omega_n = n pi v \/ L$ は $n$ に比例するので、$|B_n|$ は（奇数の $n$ で）$1 \/ n$ のように小さくなります。
]
]
