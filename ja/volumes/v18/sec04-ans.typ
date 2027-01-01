#import "/template/physics.typ": *

#ans-chapter([第4節　導体にはたらく力])

#block(breakable:false)[
#answer("s4.1", [4.1], aim: [仮想仕事の方法で板の引き合う力を求め、面積あたりの力の式と比べること。])[
  #strong[(1)]　ポテンシャルの差が一定なので、$F = +(partial U \/ partial x)_V$ を使います。間隔を $x$ とすると $U = epsilon_0 A V^2 \/ (2 x)$ で、$F = -epsilon_0 A V^2 \/ (2 x^2)$（負は引き合い）です。$x = d$ での大きさは
  $ F = (8.85 times 10^(-12) times 0.010 times 100^2) / (2 times (1.0 times 10^(-3))^2) approx 4.4 times 10^(-4) "N" $
  です。ずいぶん小さな力です。

  #strong[(2)]　あいだの電場は $E = V \/ d = 1.0 times 10^5$~V/m なので
  $ f = epsilon_0 / 2 E^2 = (8.85 times 10^(-12)) / 2 times (1.0 times 10^5)^2 approx 4.4 times 10^(-2) space "N/m"^2 $
  です。面積 0.010 m² をかけると (1) の値になります。
]
]

#block(breakable:false)[
#answer("s4.2", [4.2], aim: [面積あたりの力を求め、電荷が負でも外向きであることを確かめること。])[
  面電荷密度は
  $ sigma = Q / (4 pi R^2) = (-1.0 times 10^(-8)) / (4 pi times (0.010)^2) approx -8.0 times 10^(-6) space "C/m"^2 $
  です。面積あたりの力は
  $ f = sigma^2 / (2 epsilon_0) = (-8.0 times 10^(-6))^2 / (2 times 8.85 times 10^(-12)) approx 3.6 space "N/m"^2 $
  で、$sigma^2$ に比例するので、電荷が負でも外向きです。大気圧（約 $1.0 times 10^5$~N/m²）にくらべると、とても小さな力です。
]
]

#block(breakable:false)[
#answer("s4.3", [4.3], aim: [電荷一定と、ポテンシャルの差一定のそれぞれで、板を引き離す仕事を求めること。ポテンシャルの差一定では、電池の仕事も入れてエネルギーの出入りを数えること。])[
  #strong[(1)]　電荷一定では、静電エネルギーは $U = Q^2 x \/ (2 epsilon_0 A)$ で、間隔 $x$ に比例します。ゆっくり広げるので、引く人がする仕事は静電エネルギーの増えた分で
  $ W = Q^2 (2 d) / (2 epsilon_0 A) - (Q^2 d) / (2 epsilon_0 A) = (Q^2 d) / (2 epsilon_0 A) $
  です。

  #strong[(2)]　ポテンシャルの差一定では、板が引き合う力の大きさは $epsilon_0 A V^2 \/ (2 x^2)$ なので、引く人がする仕事は
  $ W = integral_d^(2 d) (epsilon_0 A V^2) / (2 x^2) dif x = (epsilon_0 A V^2) / 2 (1 / d - 1 / (2 d)) = (epsilon_0 A V^2) / (4 d) $
  です。電荷は $epsilon_0 A V \/ d$ から $epsilon_0 A V \/ (2 d)$ に減るので、電荷の変化は $Delta Q = -epsilon_0 A V \/ (2 d)$ で、電池がする仕事は $V Delta Q = -epsilon_0 A V^2 \/ (2 d)$ です（電池はエネルギーを受け取ります）。静電エネルギーの変化は
  $ Delta U = 1 / 2 (epsilon_0 A) / (2 d) V^2 - 1 / 2 (epsilon_0 A) / d V^2 = -(epsilon_0 A V^2) / (4 d) $
  です。引く人の仕事と電池の仕事を足すと $epsilon_0 A V^2 \/ (4 d) - epsilon_0 A V^2 \/ (2 d) = -epsilon_0 A V^2 \/ (4 d)$ で、$Delta U$ と等しく、エネルギーの出入りはつり合っています。
]
]
