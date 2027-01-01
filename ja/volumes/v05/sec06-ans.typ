#import "/template/physics.typ": *

#ans-chapter([第6節　重積分])

#block(breakable:false)[
#answer("s6.1", [6.1], aim: [長方形の上の重積分を、2つの順の累次積分で計算すること。$x$ だけの関数と $y$ だけの関数の積なら、1変数の積分の積になることを確かめること。])[
  #strong[(1)]　$x$ を先に積分すると、内側では $y$ を定数として
  $ integral_0^3 (x + 2 y) dif x = [x^2 / 2 + 2 x y]_(x=0)^3 = 9 / 2 + 6 y $
  です。外側は $integral_0^2 (9 \/ 2 + 6 y) dif y = [9 y \/ 2 + 3 y^2]_0^2 = 9 + 12 = 21$ です。$y$ を先に積分すると、内側は
  $ integral_0^2 (x + 2 y) dif y = [x y + y^2]_(y=0)^2 = 2 x + 4 $
  で、外側は $integral_0^3 (2 x + 4) dif x = [x^2 + 4 x]_0^3 = 9 + 12 = 21$ です。どちらも 21 です。

  #strong[(2)]　$x$ を先に積分すると、内側の積分では $y^2$ は定数なので、積分の外に出せます。
  $ integral_0^3 x y^2 dif x = y^2 integral_0^3 x dif x $
  $integral_0^3 x dif x$ はただの数なので、外側の積分の外にも出せて
  $ integral_0^2 (y^2 integral_0^3 x dif x) dif y = (integral_0^3 x dif x)(integral_0^2 y^2 dif y) = 9 / 2 times 8 / 3 = 12 $
  です。
]
]

#block(breakable:false)[
#answer("s6.2", [6.2], aim: [曲線で囲まれた領域で、累次積分の範囲を正しく決めること。順番を入れかえたときの範囲を、領域から読み直すこと。])[
  #strong[(1)]　$x$ を決めると、$y$ は $x^2$ から $x$ まで動くので
  $ integral_0^1 (integral_(x^2)^x dif y) dif x = integral_0^1 (x - x^2) dif x = 1 / 2 - 1 / 3 = 1 / 6 $
  です。

  #strong[(2)]　同じ範囲で $x$ を積分して
  $ integral_0^1 (integral_(x^2)^x x dif y) dif x = integral_0^1 x (x - x^2) dif x = 1 / 3 - 1 / 4 = 1 / 12 $
  です。

  #strong[(3)]　$0 <= y <= 1$ で $y$ を決めると、$y <= x$ から $x >= y$、$x^2 <= y$ と $x >= 0$ から $x <= sqrt(y)$ です。$x$ は $y$ から $sqrt(y)$ まで動きます（$0 <= y <= 1$ では $y <= sqrt(y)$）。面積は
  $ integral_0^1 (integral_y^sqrt(y) dif x) dif y = integral_0^1 (sqrt(y) - y) dif y = [2 / 3 y^(3 \/ 2) - y^2 / 2]_0^1 = 2 / 3 - 1 / 2 = 1 / 6 $
  で、(1) と一致します。
]
]

#block(breakable:false)[
#answer("s6.3", [6.3], aim: [体積積分を、3回の累次積分で計算すること。範囲が外側の変数で変わる場合も扱うこと。])[
  #strong[(1)]　いちばん内側で $z$ について積分すると
  $ integral_0^a rho_0 (1 + z / a) dif z = rho_0 [z + z^2 / (2 a)]_0^a = 3 / 2 rho_0 a $
  です。これは $x$ と $y$ によらないので、$y$ と $x$ についての積分で、それぞれ $a$ 倍になります。

  質量は $(3 \/ 2) rho_0 a^3$ です。数値では $1.5 times 1.0 times 10^3 times 0.20^3 = 12$~kg です。

  #strong[(2)]　範囲は#study-ref("read-15")[解説例「四面体の体積」]と同じです。いちばん内側は $integral_0^(1 - x - y) z dif z = (1 - x - y)^2 \/ 2$ です。次の積分は、$u = 1 - x - y$ とおくと $dif u = -upright(d) y$ で、$y = 0$ のとき $u = 1 - x$、$y = 1 - x$ のとき $u = 0$ なので
  $ integral_0^(1 - x) (1 - x - y)^2 / 2 dif y = integral_0^(1 - x) u^2 / 2 dif u = (1 - x)^3 / 6 $
  です（1つ目の等号では、$dif y = -upright(d) u$ のマイナスを、積分の下端と上端の入れかえで消しました）。最後は
  $ integral_0^1 (1 - x)^3 / 6 dif x = [-(1 - x)^4 / 24]_0^1 = 1 / 24 $
  です。
]
]

#block(breakable:false)[
#answer("s6.4", [6.4], aim: [円板の上の重積分を、極座標で計算すること。面積要素の $r$ を忘れないこと。面積要素 $r dif r dif phi$ を、扇形の面積の差から確かめること。])[
  #strong[(1)]　極座標で、$r$ は 0 から $R$、$phi$ は 0 から $2 pi$ です。内側は
  $ integral_0^R sigma_0 (1 - r / R) r dif r = sigma_0 (R^2 / 2 - R^2 / 3) = (sigma_0 R^2) / 6 $
  で、外側の積分で $2 pi$ 倍すると、質量は $pi sigma_0 R^2 \/ 3$ です。1 m² あたりの質量がどこでも $sigma_0$ の円板なら、質量は $sigma_0 times pi R^2$ なので、その $1 \/ 3$ 倍です。

  #strong[(2)]　小片の面積は、中心角 $Delta phi$ で半径 $r + Delta r$ の扇形と、半径 $r$ の扇形の面積の差なので
  $ 1 / 2 (r + Delta r)^2 Delta phi - 1 / 2 r^2 Delta phi = r Delta r Delta phi + 1 / 2 (Delta r)^2 Delta phi $
  です。数値を入れると
  $ 1 / 2 times (2.1^2 - 2.0^2) times 0.050 &= 0.01025 space "m"^2 \
  r Delta r Delta phi = 2.0 times 0.10 times 0.050 &= 0.0100 space "m"^2 $
  です。差の $0.00025$~m² は $r Delta r Delta phi$ の 2.5% で、$Delta r \/ (2 r) = 0.10 \/ 4.0 = 0.025$ に等しくなります。$Delta r$ を小さくするほど、この割合は小さくなります。
]
]
