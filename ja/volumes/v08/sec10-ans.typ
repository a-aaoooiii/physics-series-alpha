#import "/template/physics.typ": *

#ans-chapter([第10節　関数のベクトル空間])

#block(breakable:false)[
#answer("s10.1", [10.1], aim: [関数の内積と大きさを、定積分で計算すること。グラム-シュミットの直交化と同じ考えで、関数を直交させ、大きさ1にすること。])[
  #strong[(1)]　定積分で計算します。
  $ chevron.l 1, x chevron.r = integral_0^1 x dif x = 1 / 2, quad chevron.l 1, 1 chevron.r = integral_0^1 1 dif x = 1, quad chevron.l x, x chevron.r = integral_0^1 x^2 dif x = 1 / 3 $
  なので、関数 $1$ の大きさは $1$、関数 $x$ の大きさは $1 \/ sqrt(3)$ です。

  #strong[(2)]　$chevron.l 1, x - c chevron.r = 1 \/ 2 - c$ が0になるのは、$c = 1 \/ 2$ のときです。大きさの2乗は
  $ chevron.l x - 1 / 2, x - 1 / 2 chevron.r = integral_0^1 (x - 1 / 2)^2 dif x = [1 / 3 (x - 1 / 2)^3]_0^1 = 1 / 3 (1 / 8 + 1 / 8) = 1 / 12 $
  なので、大きさは $1 \/ sqrt(12) = 1 \/ (2 sqrt(3))$ です。大きさで割ると $2 sqrt(3) (x - 1 \/ 2) = sqrt(3) (2 x - 1)$ で、$1$ と $sqrt(3) (2 x - 1)$ が、大きさ1の直交する2つの関数です。
]
]

#block(breakable:false)[
#answer("s10.2", [10.2], aim: [積を和に直す式を使って、$sin$ の関数どうしの内積を計算し、直交することと大きさを確かめること。])[
  $A = pi x \/ L$、$B = 3 pi x \/ L$ として積を和に直すと、$A - B = -2 pi x \/ L$、$A + B = 4 pi x \/ L$ で、$cos$ は符号を変えても同じなので
  $ chevron.l s_1, s_3 chevron.r = 1 / 2 integral_0^L [cos (2 pi x) / L - cos (4 pi x) / L] dif x = 1 / 2 [L / (2 pi) sin (2 pi x) / L - L / (4 pi) sin (4 pi x) / L]_0^L $
  です。$sin 2 pi = sin 4 pi = sin 0 = 0$ なので、かっこの中は $x = L$ でも $x = 0$ でも0です。したがって $chevron.l s_1, s_3 chevron.r = 0$ で、直交します。大きさの2乗は
  $ |s_3|^2 = 1 / 2 integral_0^L [1 - cos (6 pi x) / L] dif x = 1 / 2 [x - L / (6 pi) sin (6 pi x) / L]_0^L = 1 / 2 (L - 0) = L / 2 $
  です。
]
]

#answer("s10.3", [10.3], aim: [対称な区間で、奇関数の積分が0になることを使うこと。内積の3つ目の決まり（正であること）が、どんな積分でも成り立つわけではないことを確かめること。関数のグラム-シュミットの直交化で、直交する関数を作ること。])[
  #strong[(1)]　$chevron.l 1, x chevron.r = integral_(-1)^1 x dif x = [x^2 \/ 2]_(-1)^1 = 1 \/ 2 - 1 \/ 2 = 0$ で、直交します。

  また、$f = g = 1$ では $integral_(-1)^1 x dot 1 dot 1 dif x = 0$ ですが、$1$ は零ベクトルではありません。零ベクトルでないのに、自分自身との積分が0になるので、3つ目の決まり（正であること）を満たしません（$f = g = 1 - x$ では $-4 \/ 3$ と、負にもなります）。

  入れかえと、足し算と数倍の決まりは満たします。同じ積分 $integral_(-1)^1 x dif x = 0$ でも、2つの関数 $1$ と $x$ の内積が0なのは「直交する」ことで、1つの関数で0になるのは、決まりが破れていることです。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　必要な内積を計算します。
  $ chevron.l 1, 1 chevron.r = 2, quad chevron.l x, x chevron.r = integral_(-1)^1 x^2 dif x = 2 / 3, quad chevron.l 1, x^2 chevron.r = 2 / 3, quad chevron.l x, x^2 chevron.r = integral_(-1)^1 x^3 dif x = 0 $
  大きさが1でない関数の向きの部分は、第7節の「よくある誤解」のとおり、大きさの2乗で割った係数で引きます。
  $ x^2 - (chevron.l 1, x^2 chevron.r) / (chevron.l 1, 1 chevron.r) dot 1 - (chevron.l x, x^2 chevron.r) / (chevron.l x, x chevron.r) dot x = x^2 - (2 \/ 3) / 2 - 0 = x^2 - 1 / 3 $
  確かめると、$chevron.l 1, x^2 - 1 \/ 3 chevron.r = 2 \/ 3 - 2 \/ 3 = 0$、$chevron.l x, x^2 - 1 \/ 3 chevron.r = integral_(-1)^1 (x^3 - x \/ 3) dif x = 0$ です。
  ]
]

#answer("s10.4", [10.4], aim: [グラフの対称性から、内積が0になることを見抜くこと。置換積分と部分積分を組み合わせて、係数を計算すること。])[
  #strong[(1)]　$f(L - x) = (L - x) x = f(x)$ なので、$f$ のグラフは $x = L \/ 2$ について左右対称です。一方
  $ s_2 (L - x) = sin (2 pi (L - x)) / L = sin(2 pi - (2 pi x) / L) = -sin (2 pi x) / L = -s_2 (x) $
  なので、$s_2$ は $x = L \/ 2$ について点対称（左右で符号が逆）です。積 $f s_2$ も左右で符号が逆になるので、左半分と右半分の積分が打ち消し合い、$chevron.l s_2, f chevron.r = 0$、つまり $b_2 = 0$ です。

  #strong[(2)]　$u = pi x \/ L$ とおくと、$x = L u \/ pi$、$dif x = (L \/ pi) dif u$ で、$x$ が $0$ から $L$ まで動くとき、$u$ は $0$ から $pi$ まで動きます。$x (L - x) = (L^2 \/ pi^2) u (pi - u)$ なので
  $ integral_0^L x (L - x) sin (pi x) / L dif x &= L^3 / pi^3 integral_0^pi u (pi - u) sin u dif u \
  &= L^3 / pi^3 (pi integral_0^pi u sin u dif u - integral_0^pi u^2 sin u dif u) $
  です。部分積分で、1つ目は
  $ integral_0^pi u sin u dif u = [-u cos u]_0^pi + integral_0^pi cos u dif u = pi + [sin u]_0^pi = pi $
  です。2つ目は、部分積分を2回使って
  $ integral_0^pi u^2 sin u dif u &= [-u^2 cos u]_0^pi + 2 integral_0^pi u cos u dif u \
  &= pi^2 + 2 ([u sin u]_0^pi - integral_0^pi sin u dif u) = pi^2 + 2 (0 - 2) = pi^2 - 4 $
  です。したがって、かっこの中は $pi dot pi - (pi^2 - 4) = 4$ で
  $ b_1 = 2 / L times (4 L^3) / pi^3 = (8 L^2) / pi^3 approx 0.258 L^2 $
  です。$f$ の最大値 $L^2 \/ 4 = 0.25 L^2$ とほとんど同じで、$b_1 \/ (L^2 \/ 4) = 32 \/ pi^3 approx 1.03$ です。放物線の形は、$s_1$ の向きの部分 $b_1 s_1$ とほとんど重なります。

  $b_1$ が最大値より3%ほど大きいので、残りの $f - b_1 s_1$ は、まん中で少し負、両端の近くで少し正の小さな形です。

  この残りを $s_3$ などの形で表すことは、第10巻のフーリエ級数で扱います。
]
