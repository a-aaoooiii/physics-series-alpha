#import "/template/physics.typ": *

#ans-chapter([入口テストの解答])

#block(breakable:false)[
#answer("in1", [1], kind: [入口テスト], aim: [4元ベクトルをローレンツ変換し、添字を下げて内積を計算し、4元速度を作れること。], back: [第29巻第3節（ローレンツ変換）、第30巻第1・2節（4元ベクトル、添字の上げ下げ、4元速度）。この巻では第1〜3節で使います。])[
  #strong[(1)]　$gamma = 1 \/ sqrt(1 - 0.36) = 1.25$なので
  $ A'^0 = gamma (A^0 - beta A^1) = 1.25 times (5.0 - 0.60 times 4.0) = 3.25 $
  $ A'^1 = gamma (A^1 - beta A^0) = 1.25 times (4.0 - 0.60 times 5.0) = 1.25 $
  で、$A'^mu = (3.25, 1.25, 0, 0)$です。下つき添字では時間成分の符号が変わり
  $ A_mu = (-5.0, 4.0, 0, 0), quad A_mu A^mu = -25 + 16 = -9.0 $
  です。S′でも$-(3.25)^2 + (1.25)^2 = -9.0$です。

  #strong[(2)]　$gamma_u = 1 \/ sqrt(1 - 0.64) = 5 \/ 3$なので
  $ U^mu = gamma_u (c, u, 0, 0) = (5 c \/ 3, 4 c \/ 3, 0, 0) = (5.0 times 10^8, 4.0 times 10^8, 0, 0) "m/s" $
  です。$U_mu U^mu = (-25 + 16) c^2 \/ 9 = -c^2$になっています。
]
]

#block(breakable:false)[
#answer("in2", [2], kind: [入口テスト], aim: [マクスウェル方程式を書き、ポテンシャルから電場と磁場を求め、電荷の保存を導けること。], back: [第21巻第3・6節（マクスウェル方程式、ポテンシャルで書く）。この巻では#box[第1〜4節]で使います。])[
  #strong[(1)]　$op("div") bold(E) = rho \/ epsilon_0$、$op("div") bold(B) = 0$、$op("rot") bold(E) = -partial bold(B) \/ partial t$、$op("rot") bold(B) = mu_0 bold(J) + mu_0 epsilon_0 partial bold(E) \/ partial t$です。

  #strong[(2)]　$bold(E) = -nabla phi - partial bold(A) \/ partial t = (0, 0, -a x)$です。$bold(B) = op("rot") bold(A)$の成分は
  $ B_x = (partial A_z) / (partial y) - (partial A_y) / (partial z) = 0, quad B_y = (partial A_x) / (partial z) - (partial A_z) / (partial x) = -a t, quad B_z = 0 $
  です。$op("rot") bold(E)$の$y$成分は$partial E_x \/ partial z - partial E_z \/ partial x = a$で、ほかの成分は0です。$-partial bold(B) \/ partial t = (0, a, 0)$と等しいので、ファラデーの法則を満たします。

  #strong[(3)]　アンペール-マクスウェルの法則の両辺で発散を取ります。左辺では、たとえば$B_z$を含む項が
  $ partial_x partial_y B_z - partial_y partial_x B_z = 0 $
  と打ち消し合います。$B_x,B_y$でも同じです。右辺の電場の発散をガウスの法則で置き換えると
  $ 0 = mu_0 op("div") bold(J) + mu_0 epsilon_0 (partial) / (partial t) op("div") bold(E) = mu_0 (op("div") bold(J) + (partial rho) / (partial t)) $
  です。$mu_0$で割ると連続の式になります。変位電流の項が電荷密度の時間変化に対応しています。
]
]

#block(breakable:false)[
#answer("in3", [3], kind: [入口テスト], aim: [直線電流の磁場、ローレンツ力、線電荷の電場を計算でき、リエナール-ヴィーヒェルトポテンシャルの遅れた時刻を言えること。], back: [第19巻第2・4節（ローレンツ力、直線電流の磁場）、第17巻第3節（線電荷の電場）、第28巻第9節（リエナール-ヴィーヒェルトポテンシャル）。この巻では#box[第5・6節]で使います。])[
  #strong[(1)]　$B = mu_0 I \/ (2 pi r) = (2 times 10^(-7) times 5.0 \/ 0.020)$~T $= 5.0 times 10^(-5)$~Tです。

  #strong[(2)]　磁場は導線のまわりを回る向きなので、導線に平行な速度と垂直です。
  $ F = q v B = 1.6 times 10^(-19) times 1.0 times 10^5 times 5.0 times 10^(-5) "N" = 8.0 times 10^(-19) "N" $
  です。

  #strong[(3)]　$1 \/ (2 pi epsilon_0) = 2 times 9.0 times 10^9$なので
  $ E = lambda / (2 pi epsilon_0 r) = (2 times 9.0 times 10^9 times 1.0 times 10^(-9)) / 0.020 "V/m" = 9.0 times 10^2 "V/m" $
  です。

  #strong[(4)]　$phi = q \/ (4 pi epsilon_0 (R - bold(R) dot bold(v) \/ c))$（$bold(A) = bold(v) phi \/ c^2$）です。$bold(R)$は、遅れた時刻$t_"r"$の電荷の位置から観測する点へのベクトル、$bold(v)$はそのときの速度です。$t_"r"$は$c (t - t_"r") = R$で決まり、光が電荷から観測する点まで届くのにかかる時間だけ前の時刻です。
]
]

#block(breakable:false)[
#answer("in4", [4], kind: [入口テスト], aim: [ラグランジュ方程式、循環座標、エネルギー関数、オイラー-ラグランジュ方程式を使えること。], back: [第12巻第3・6・7節（オイラー-ラグランジュ方程式、ラグランジュ方程式、一般化運動量と循環座標）、第13巻第3節（エネルギー関数）。この巻では#box[第7〜9節]で使います。])[
  #strong[(1)]　$L$は$theta$を含まないので、$theta$は循環座標です。$theta$のラグランジュ方程式は
  $ upright(d) / (upright(d) t) (m r^2 dot(theta)) = 0 $
  で、一般化運動量$p_theta = m r^2 dot(theta)$（角運動量）が一定です。

  #strong[(2)]　まず$L$を速度で偏微分すると$p_x=m dot(x)$です。エネルギー関数は
  $ h &= dot(x) p_x-L \
      &= m dot(x)^2-(frac(m dot(x)^2,2)-frac(k x^2,2)) \
      &= frac(m dot(x)^2,2)+frac(k x^2,2) $
  です。ばねのポテンシャルエネルギーの符号が正に変わります。

  #strong[(3)]　$f = y'^2 + y^2$なので、$partial f \/ partial y' = 2 y'$、$partial f \/ partial y = 2 y$です。$(upright(d) \/ upright(d) x)(2 y') - 2 y = 0$、つまり$y'' = y$です。
]
]

#block(breakable:false)[
#answer("in5", [5], kind: [入口テスト], aim: [弦の波の速さと、エネルギー密度・エネルギーの流れの時間平均を求められること。], back: [第11巻第2・4・7節（弦の運動方程式、正弦波、波のエネルギー）。この巻では第8節で使います。])[
  #strong[(1)]　$v = sqrt(S \/ rho) = sqrt(4.0 \/ 0.010)$~m/s $= 20$~m/sです。

  #strong[(2)]　$u$の時刻と場所での偏微分を$u_t = partial u \/ partial t$、$u_x = partial u \/ partial x$と書くと
  $ u_t = -A omega cos(k x - omega t), quad u_x = A k cos(k x - omega t) $
  で、$S k^2 = rho omega^2$なので
  $ e = 1 / 2 rho u_t^2 + 1 / 2 S u_x^2 = rho A^2 omega^2 cos^2(k x - omega t) $
  です。$cos^2$の時間平均は$1 \/ 2$なので、時間平均を第11巻と同じく$chevron.l space chevron.r$で表すと
  $ chevron.l e chevron.r = 1 / 2 rho A^2 omega^2 = 1 / 2 times 0.010 times (2.0 times 10^(-3))^2 times (2 pi times 50)^2 "J/m" approx 2.0 times 10^(-3) "J/m" $
  です。流れは
  $ P = -S u_x u_t = S A^2 k omega cos^2(k x - omega t) $
  で、$S k = rho v omega$なので、時間平均は
  $ chevron.l P chevron.r = 1 / 2 rho v A^2 omega^2 = v chevron.l e chevron.r approx 20 times 1.97 times 10^(-3) "W" approx 3.9 times 10^(-2) "W" $
  です。
]
]
