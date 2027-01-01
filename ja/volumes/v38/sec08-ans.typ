#import "/template/physics.typ": *

#ans-chapter([第8節　重ね合わせと時間発展])

#block(breakable:false)[
#answer("s8.1", [8.1], aim: [2~つの定常状態の重ね合わせの時間発展を書き、確率密度の動き方を、固有関数の対称性から読めること。])[
  #strong[(1)]　各成分に、そのエネルギーで決まる位相因子を掛けます。
  $ psi(x, t) = 1 / sqrt(2) (phi_1 ee^(-ii E_1 t slash ℏ) + phi_3 ee^(-ii E_3 t slash ℏ)) $
  です。$phi_1$、$phi_3$は実数なので、本文のステップ3と同じ計算で
  $ |psi|^2 = 1 / 2 (phi_1^2 + phi_3^2) + phi_1 phi_3 cos((E_3 - E_1) t slash ℏ) $
  です。規格化と直交性から$integral_0^L |psi|^2 dif x = (1 + 1) slash 2 = 1$で、時刻によりません。

  #strong[(2)]　$E_3 - E_1 = (9 - 1) E_1 = 8 E_1$なので、周期は$2 pi ℏ slash (8 E_1) = h slash (8 E_1)$です。

  #strong[(3)]　確認問題7.1(2)から、$phi_1$と$phi_3$はどちらも井戸の中央について左右対称なので、積$phi_1 phi_3$も左右対称です。全体の積分は直交性から0なので、左半分の積分も右半分の積分も0です。したがって、左半分の確率は$(1 slash 2)(1 slash 2 + 1 slash 2) = 1 slash 2$のままです。確率密度は、中央と両わきのあいだで、左右対称のまま振動します。
]
]

#block(breakable:false)[
#answer("s8.2", [8.2], aim: [初めの波動関数の固有関数展開の係数を計算し、どの定常状態に近いかを判断できること。], back: [#study-ref("qin4")[入口テスト4]の正弦級数])[
  #strong[(1)]　$integral_0^L x^2 (L - x)^2 dif x = L^5 slash 30$なので、$A^2 L^5 slash 30 = 1$から$A = sqrt(30 slash L^5)$です。

  #strong[(2)]　$k = n pi slash L$、$f = x (L - x)$とおくと、$f(0) = f(L) = 0$、$f' = L - 2 x$、$f'' = -2$です。部分積分を1~回使うと、境界の項は$f(0) = f(L) = 0$で消えて
  $ integral_0^L f sin k x dif x = 1 / k integral_0^L f' cos k x dif x $
  です。もう1~回使うと、境界の項は$sin k L = sin n pi = 0$で消えて
  $ 1 / k integral_0^L f' cos k x dif x = 2 / k^2 integral_0^L sin k x dif x = 2 / k^3 (1 - cos n pi) = (2 L^3 (1 - (-1)^n)) / (n pi)^3 $
  です。係数は
  $ c_n = integral_0^L sqrt(2 / L) sin(n pi x slash L) dot A x (L - x) dif x = (4 sqrt(15) (1 - (-1)^n)) / (n pi)^3 $
  で、$n$が奇数なら$8 sqrt(15) slash (n pi)^3$、偶数なら0です。

  #strong[(3)]　$|c_1|^2 = 64 times 15 slash pi^6 = 960 slash pi^6 approx 0.9986$です。この状態は、99.9%がいちばん低いエネルギーの$n = 1$の状態で、放物線の形が$sin(pi x slash L)$にとても近いことを表しています。偶数の$n$がないのは、初めの形が中央について左右対称だからです。
]
]

#block(breakable:false)[
#answer("s8.3", [8.3], aim: [無限井戸のエネルギーが$n^2$に比例することから、波動関数の再生と折り返しを示せること。])[
  #strong[(1)]　すべての$n$で$E_n T slash ℏ = n^2 E_1 T slash ℏ$が$2 pi$の整数倍であればよく、$n = 1$で$E_1 T slash ℏ = 2 pi$なら、どの$n$でも$2 pi n^2$になります。最小の$T$は
  $ T_"rev" = (2 pi ℏ) / E_1 = 2 pi ℏ dot (2 m L^2) / (pi^2 ℏ^2) = (4 m L^2) / (pi ℏ) $
  です。

  #strong[(2)]　$t = T_"rev" slash 2$では、位相は$ee^(-ii n^2 pi) = (-1)^(n^2) = (-1)^n$です。$phi_n (L - x) = (-1)^(n + 1) phi_n (x)$から$(-1)^n phi_n (x) = -phi_n (L - x)$なので
  $ psi(x, T_"rev" slash 2) = sum_n c_n (-1)^n phi_n (x) = -sum_n c_n phi_n (L - x) = -psi(L - x, 0) $
  です。

  #strong[(3)]　(1)の式に$m = 9.11 times 10^(-31)$~kg、$L = 1.0 times 10^(-9)$~mを入れると
  $ T_"rev" = (4 times 9.11 times 10^(-31) times (1.0 times 10^(-9))^2) / (pi times 1.055 times 10^(-34)) "s" approx 1.1 times 10^(-14) "s" $
  です。
]
]
