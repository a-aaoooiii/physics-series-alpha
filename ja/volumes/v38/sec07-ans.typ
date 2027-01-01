#import "/template/physics.typ": *

#ans-chapter([第7節　無限に深い井戸])

#block(breakable:false)[
#answer("s7.1", [7.1], aim: [境界条件から許されないエネルギーを除き、固有関数の節の数と対称性、確率を計算できること。])[
  #strong[(1)]　$E = 0$では$phi'' = 0$なので、$phi = A + B x$です。境界条件から$A = 0$、$B L = 0$で、$phi$はどこでも0です。

  $E < 0$では、$kappa = sqrt(-2 m E) slash ℏ$として$phi'' = kappa^2 phi$なので
  $ phi = A sinh kappa x + B cosh kappa x $
  です。$phi(0) = B = 0$、$phi(L) = A sinh kappa L = 0$です。$kappa L > 0$なら$sinh kappa L > 0$なので、$A = 0$です。

  #strong[(2)]　節は、$sin(n pi x slash L) = 0$となる$x = L slash n, 2 L slash n, dots, (n - 1) L slash n$の$n - 1$~個で、弦の$n$番目の基準振動と同じです。$x = y + L slash 2$を入れると、$theta = n pi y slash L$として
  $ sin(n pi x slash L) = sin(theta + (n pi) / 2) $
  です。$n = 2 j + 1$（奇数）なら、これは$(-1)^j cos theta$で、$y$の偶関数です。$n = 2 j$（偶数）なら$(-1)^j sin theta$で、奇関数です。

  #strong[(3)]　$sin^2 theta = (1 - cos 2 theta) slash 2$を使うと
  $ integral_0^(L slash 3) 2 / L sin^2(pi x slash L) dif x = 2 / L [x / 2 - L / (4 pi) sin(2 pi x slash L)]_0^(L slash 3) = 1 / 3 - sqrt(3) / (4 pi) approx 0.196 $
  です。古典的な値$1 slash 3$より小さくなるのは、$n = 1$の確率密度が中央に集まり、壁の近くで小さいからです。
]
]

#block(breakable:false)[
#answer("s7.2", [7.2], aim: [井戸の幅と、状態のあいだを移るときに出る光の波長を結びつけられること。], back: [第1節ステップ4の光子、第7節ステップ3の固有値])[
  #strong[(1)]　$E_2 - E_1 = 3 h^2 slash (8 m L^2)$が光子のエネルギー$h c slash lambda$に等しいので
  $ L = sqrt((3 h lambda) / (8 m c)) = sqrt((3 times 6.63 times 10^(-34) times 600 times 10^(-9)) / (8 times 9.11 times 10^(-31) times 3.00 times 10^8)) "m" approx 7.4 times 10^(-10) "m" $
  です。メートルからナノメートルに直すと、井戸の幅は約0.74~nmです。

  この値をもとの式に戻してみます。$E_1=h^2 slash (8 m L^2) approx 1.10 times 10^(-19)$~Jです。準位差はこの3~倍で、光子のエネルギー
  $ frac(h c,lambda)=frac(6.63 times 10^(-34) times 3.00 times 10^8,600 times 10^(-9)) "J" approx 3.32 times 10^(-19) "J" $
  と丸めの範囲で一致します。

  #strong[(2)]　エネルギーの差は$1 slash L^2$に比例するので、$L$を2~倍にすると差は$1 slash 4$になり、波長は4~倍（2400~nm）になります。

  #strong[(3)]　$n = 3$から$n = 2$では、エネルギーの差は$(9 - 4) E_1 = 5 E_1$で、(1)の差$3 E_1$の$5 slash 3$~倍です。同じ井戸なら、遷移の前後で$E_1$は共通です。波長の比はエネルギー差の比の逆数なので
  $ frac(lambda_(3 arrow.r 2),lambda_(2 arrow.r 1))=frac(4-1,9-4)=frac(3,5) $
  です。求める波長は$600 times 3 slash 5 = 360$~nmで、差が大きいほど波長は短くなります。
]
]

#block(breakable:false)[
#answer("s7.3", [7.3], aim: [直交性を使って重ね合わせを規格化し、場所による確率のかたよりを計算できること。], back: [第2節ステップ4の規格化、第7節ステップ5の直交性])[
  #strong[(1)]　直交性から、$phi_1 phi_2$の積分は0なので
  $ integral_0^L |psi|^2 dif x = A^2 (1 + 4) = 5 A^2 = 1 $
  で、$A = 1 slash sqrt(5)$です。

  #strong[(2)]　$2 sin a sin b = cos(a - b) - cos(a + b)$から
  $ integral_0^(L slash 2) phi_1 phi_2 dif x &= 1 / L integral_0^(L slash 2) (cos(pi x slash L) - cos(3 pi x slash L)) dif x \ &= 1 / L [L / pi sin(pi x slash L) - L / (3 pi) sin(3 pi x slash L)]_0^(L slash 2) $
  です。$sin(pi slash 2) = 1$、$sin(3 pi slash 2) = -1$なので、値は$1 slash pi + 1 slash (3 pi) = 4 slash (3 pi)$です。

  #strong[(3)]　$|phi_n|^2$は$x = L slash 2$について左右対称なので、$integral_0^(L slash 2) phi_n^2 dif x = 1 slash 2$です。したがって
  $ integral_0^(L slash 2) |psi|^2 dif x = 1 / 5 (1 / 2 + 4 dot 4 / (3 pi) + 4 dot 1 / 2) = 1 / 2 + 16 / (15 pi) approx 0.84 $
  です。干渉項が正なので、粒子は右半分より左半分で見つかりやすくなります。
]
]
