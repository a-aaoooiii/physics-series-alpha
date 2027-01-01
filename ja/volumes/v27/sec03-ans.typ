#import "/template/physics.typ": *

#ans-chapter([第3節　ベッセル関数])

#answer("s3.1", [3.1], aim: [ガンマ関数で書いた級数を項ごとに微分してベッセル関数どうしの関係を導き、それを使って、重み $r$ のついた積分を計算できるようにすること。])[
  #strong[(1)]　$J_0 = sum_(k = 0)^infinity (-1)^k (x \/ 2)^(2 k) \/ (k!)^2$ を項ごとに微分します。$k = 0$ の項は定数で0になり、$k >= 1$ の項は
  $ (upright(d)) / (upright(d) x) ((-1)^k (x \/ 2)^(2 k)) / ((k!)^2) = ((-1)^k 2 k (x \/ 2)^(2 k - 1) times 1 \/ 2) / ((k!)^2) = ((-1)^k (x \/ 2)^(2 k - 1)) / (k! (k - 1)!) $
  です。$k = j + 1$ とおくと、この項は
  $ ((-1)^(j + 1) (x \/ 2)^(2 j + 1)) / ((j + 1)! thin j!) $
  で、$J_1 = sum_j (-1)^j (x \/ 2)^(2 j + 1) \/ (j! (j + 1)!)$ の各項の $-1$ 倍です。したがって、$J'_0 = -J_1$ です。

  次に、$x^nu = 2^nu (x \/ 2)^nu$ なので、$x^nu J_nu = sum (-1)^k 2^nu (x \/ 2)^(2 k + 2 nu) \/ (k! thin Gamma(k + nu + 1))$ です。微分すると
  $ (x^nu J_nu)' = sum_(k = 0)^infinity ((-1)^k 2^nu (k + nu) (x \/ 2)^(2 k + 2 nu - 1)) / (k! thin Gamma(k + nu + 1)) = sum_(k = 0)^infinity ((-1)^k 2^nu (x \/ 2)^(2 k + 2 nu - 1)) / (k! thin Gamma(k + nu)) $
  です（$Gamma(k + nu + 1) = (k + nu) Gamma(k + nu)$）。$2^nu (x \/ 2)^(2 k + 2 nu - 1) = x^nu (x \/ 2)^(2 k + nu - 1)$ なので、右辺は $x^nu J_(nu - 1)$ です。$nu = 1$ では $(x J_1)' = x J_0$ です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(2)]　$s = alpha r \/ a$ と置換すると、$r = a s \/ alpha$、$dif r = (a \/ alpha) dif s$ で、$r$ が $0$ から $a$ のとき $s$ は $0$ から $alpha$ です。
  $ integral_0^a J_0 ((alpha r) / a) r dif r = a^2 / alpha^2 integral_0^alpha s J_0 (s) dif s = a^2 / alpha^2 [s J_1 (s)]_0^alpha = a^2 / alpha J_1 (alpha) $
  です（(1) から $s J_0 = (s J_1)'$、$s = 0$ では $s J_1 = 0$）。
  ]
]

#block(breakable:false)[
#answer("s3.2", [3.2], aim: [重み $r$ の直交性を使って、膜の形をベッセル関数のモードに分ける手順を、フーリエ級数の係数の求め方と同じように使えること。])[
  #strong[(1)]　$u_0 = sum_n c_n J_0 (alpha_(0 n) r \/ a)$ の両辺に $J_0 (alpha_(0 n') r \/ a) r$ をかけて、$0$ から $a$ まで積分します。直交性から、右辺は $n = n'$ の項だけが残り、$c_(n') (a^2 \/ 2) J_1 (alpha_(0 n'))^2$ です。左辺は、問題の2つ目の積分から $u_0 (a^2 \/ alpha_(0 n')) J_1 (alpha_(0 n'))$ です。したがって
  $ c_n = (u_0 (a^2 \/ alpha_(0 n)) J_1 (alpha_(0 n))) / ((a^2 \/ 2) J_1 (alpha_(0 n))^2) = (2 u_0) / (alpha_(0 n) J_1 (alpha_(0 n))) $
  です。

  #strong[(2)]　$c_1 = 2 u_0 \/ (2.405 times 0.5191) approx 1.60 u_0$、$c_2 = 2 u_0 \/ (5.520 times (-0.3403)) approx -1.06 u_0$ です。符号が交互に変わり、大きさは少しずつ小さくなります。初めの形はふち $r = a$ で $u_0$ から0へ飛んでいるので、係数はゆっくりとしか小さくなりません。
]
]

#pagebreak(weak:true)
#answer("s3.3", [3.3], aim: [球ベッセル関数 $j_1$ を、$j_0$ から作れることと、方程式を満たすことを手で確かめ、球の中の定在波の条件に使い、遠くでの形で零点を見積もれること。])[
  #strong[(1)]　$j_0 = sin x \/ x$ を、商の微分で微分します。
  $ j'_0 = (cos x) / x - (sin x) / x^2 $
  です。$-1$ 倍すると $sin x \/ x^2 - cos x \/ x$ で、$j_1$ です。

  #strong[(2)]　$j_1 = sin x \/ x^2 - cos x \/ x$ を微分します。
  $ j'_1 = (cos x) / x^2 - (2 sin x) / x^3 + (sin x) / x + (cos x) / x^2 = (2 cos x) / x^2 - (2 sin x) / x^3 + (sin x) / x $
  $ j''_1 = -(2 sin x) / x^2 - (4 cos x) / x^3 - (2 cos x) / x^3 + (6 sin x) / x^4 + (cos x) / x - (sin x) / x^2 $
  です。3つの項は
  $ x^2 j''_1 &= -3 sin x - (6 cos x) / x + (6 sin x) / x^2 + x cos x \
  2 x j'_1 &= (4 cos x) / x - (4 sin x) / x^2 + 2 sin x \
  (x^2 - 2) j_1 &= sin x - x cos x - (2 sin x) / x^2 + (2 cos x) / x $
  です。足すと、$sin x$ の係数は $-3 + 2 + 1$、$cos x \/ x$ は $-6 + 4 + 2$、$sin x \/ x^2$ は $6 - 4 - 2$、$x cos x$ は $1 - 1$ で、どれも0です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　球の中心で有限な解を選ぶので、ふちの条件は $j_l (k a)=0$ です。$l=0$ の最初の正の零点は $k a=pi approx 3.142$ です。$l=1$ では $sin x=x cos x$ から $tan x=x$ となり、$k a approx 4.493$ です。振動数は $l=0$ の約1.43倍です。

  遠くでの形 $sin(x-l pi \/ 2) \/ x$ を使うと、$l=0$ では正確に $pi$ が得られます。$l=1$ の場合、$x=pi \/ 2$ は原点に近すぎてこの近似が使えません。実際、$j_1 (pi \/ 2)=4 \/ pi^2 approx 0.41$ です。次の零点 $3 pi \/ 2 approx 4.712$ を使うと、4.493より約5%大きく見積もることになります。
  ]
]
