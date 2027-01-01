#import "/template/physics.typ": *

#ans-chapter([第6節　磁場のエネルギー])

#block(breakable:false)[
#answer("s6.1", [6.1], aim: [長いソレノイドの自己インダクタンスとエネルギーを数値で求め、磁場のエネルギー密度に体積をかけたものと一致することを確かめること。])[
  #strong[(1)]　長さあたりの巻き数と断面積は
  $ n = 500 / 0.25 = 2.0 times 10^3 "/m", quad S = pi times 0.020^2 approx 1.26 times 10^(-3) space "m"^2 $
  です。自己インダクタンスは
  $ L = mu_0 n^2 S ell approx 4 pi times 10^(-7) times (2.0 times 10^3)^2 times 1.26 times 10^(-3) times 0.25 approx 1.6 times 10^(-3) "H" $
  で、エネルギーは $(1 \/ 2) L I^2 approx (1 \/ 2) times 1.58 times 10^(-3) times 2.0^2 approx 3.2 times 10^(-3)$~J です。

  #strong[(2)]　中の磁場は $B = mu_0 n I approx 4 pi times 10^(-7) times 2.0 times 10^3 times 2.0 approx 5.0 times 10^(-3)$~T で、エネルギー密度は
  $ B^2 / (2 mu_0) approx (5.03 times 10^(-3))^2 / (2 times 1.26 times 10^(-6)) approx 10 space "J/m"^3 $
  です。中の体積は $S ell approx 3.14 times 10^(-4)$~m³ なので、かけると約 $3.2 times 10^(-3)$~J で、(1) と一致します。
]
]

#block(breakable:false)[
#answer("s6.2", [6.2], aim: [太い内導体の中の磁場をアンペールの法則で求め、その中のエネルギーを積分すること。エネルギーから、内導体の中の磁場の分も含めた自己インダクタンスを求めること。])[
  #strong[(1)]　半径 $s$（$s < a$）の円が囲む電流は、断面積の割合から $I s^2 \/ a^2$ です。アンペールの法則から
  $ B times 2 pi s = mu_0 I s^2 / a^2, quad B = (mu_0 I s) / (2 pi a^2) $
  です。

  #strong[(2)]　半径 $s$ と $s + dif s$ のあいだの殻の体積は $2 pi s ell dif s$ なので
  $ U_"中" = integral_0^a 1 / (2 mu_0) ((mu_0 I s) / (2 pi a^2))^2 times 2 pi s ell dif s = (mu_0 I^2 ell) / (4 pi a^4) integral_0^a s^3 dif s = (mu_0 I^2 ell) / (16 pi) $
  です。$a$ によらないことに注意してください。

  #strong[(3)]　2つの導体のあいだのエネルギーは、本文の#study-ref("read-10")[解説例「同軸ケーブルのインダクタンスをエネルギーから求める」]と同じ $(mu_0 I^2 ell \/ 4 pi) ln (b \/ a)$ です。外導体の外には磁場がありません。合計を $L I^2 \/ 2$ とおくと
  $ L = (mu_0 ell) / (2 pi) (ln b / a + 1 / 4) $
  です。内導体の中の磁場の分だけ、細い管の場合より $mu_0 ell \/ (8 pi)$ 大きくなります。
]
]

#block(breakable:false)[
#answer("s6.3", [6.3], aim: [電池を外したあとのコイルと抵抗の回路の電流を求め、抵抗で出る熱の合計が、コイルにたくわえられていたエネルギーに等しいことを確かめること。])[
  #strong[(1)]　電池がないので、回路の起電力はコイルの $-L thin upright(d) I \/ upright(d) t$ だけで、それが $R I$ に等しくなります。
  $ -L (dif I) / (dif t) = R I $
  両辺を $L$ で割ると $upright(d) I \/ upright(d) t + I \/ tau = 0$（$tau = L \/ R$）で、右辺が0なので、解は $I = C_1 ee^(-t \/ tau)$ です（第3巻第4節）。$I(0) = I_0$ から $C_1 = I_0$ で、$I = I_0 ee^(-R t \/ L)$ です。

  #strong[(2)]　熱の合計は
  $ integral_0^infinity R I_0^2 ee^(-2 R t \/ L) dif t = R I_0^2 times L / (2 R) = 1 / 2 L I_0^2 $
  で、コイルにたくわえられていたエネルギーに等しくなります。
]
]

#block(breakable:false)[
#answer("s6.4", [6.4], aim: [2つの回路のエネルギーが負にならないことが、$M^2 <= L_1 L_2$ の中身であることを確かめること。])[
  #strong[(1)]　$U = (1 \/ 2) L_1 I_1^2 + M I_1 I_2 + (1 \/ 2) L_2 I_2^2 = 2.0 - 7.0 + 4.5 = -0.5$~mJ です（インダクタンスを mH で入れたので、$U$ は mJ）。

  #strong[(2)]　$U$ は磁場の2乗の積分なので、どんな電流でも負になりません。(1) で負になったので、この記録はありえません。$M^2 = 49$ は $L_1 L_2 = 36$（mH²）より大きく、ステップ6の不等式も満たしません。
]
]
