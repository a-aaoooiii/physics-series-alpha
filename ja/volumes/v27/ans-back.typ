#import "/template/physics.typ": *

#ans-chapter([到達テストの解答])

#answer("out1", [1], kind: [到達テスト], aim: [陪関数を作って零点を数え、球面の上の関数を $Y_(l m)$ に分けて、球の内と外のラプラス方程式を解き、多重極モーメント $q_(l m)$ を求められること。], back: [第1節ステップ3〜9、定義、式を読む、#study-ref("read-1")[解説例「球面のポテンシャルが $V_0 x^2 \/ R^2$ のとき」]、確認問題1.1〜1.3])[
  #strong[(1)]　$P'_3 = (15 x^2 - 3) \/ 2$、$P''_3 = 15 x$ なので
  $ P_3^1 = 3 / 2 (5 x^2 - 1) sqrt(1 - x^2), quad P_3^2 = 15 x (1 - x^2) $
  です。$-1 < x < 1$ の零点は、$P_3^1$ が $x = plus.minus 1 \/ sqrt(5)$ の2個、$P_3^2$ が $x = 0$ の1個で、どちらも $l - m$ 個です。

  #strong[(2)]　問題の球面調和関数から
  $ Y_(2,-1)-Y_(2 1)=2sqrt(15/(8 pi)) sin theta cos theta cos phi $
  です。球面の値を展開すると
  $ V_0 sin theta cos theta cos phi=V_0 sqrt((2 pi)/15)(Y_(2,-1)-Y_(2 1)) $
  で、$l = 2$ の項だけです。中では $(r \/ R)^2$、外では遠くで0に近づく $(R \/ r)^3$ をかけ、$r^2 sin theta cos theta cos phi = x z$ なので
  $ u_"中"=(V_0 x z)/R^2, quad u_"外"=(V_0 R^3 x z)/r^5 $
  です。どちらも球面で指定された値に戻ります。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　外の解で $Y_(2 m)$ の係数を $q_(2 m) \/ (5 epsilon_0 r^3)$ と比べると
  $ q_(2, -1) = -q_(2 1) = 5 epsilon_0 V_0 R^3 sqrt((2 pi) / 15) = epsilon_0 V_0 R^3 sqrt((10 pi) / 3) $
  です。ほかの $q_(l m)$ は0です。
  ]
]

#pagebreak(weak:true)
#answer("out2", [2], kind: [到達テスト], aim: [方程式をスツルム-リウヴィル問題の形に直して重みを見つけ、端で $p = 0$ になる問題では関数と導関数が端で有限なら端の項が消えることを説明できること。], back: [第2節ステップ3・6、定理、確認問題2.1])[
  #strong[(1)]　$A = 1 - x^2$、$B = -3 x$ なので、$integral B \/ A dif x = (3 \/ 2) ln(1 - x^2)$ です。
  $ p = (1 - x^2)^(3 \/ 2), quad mu = p / A = (1 - x^2)^(1 \/ 2), quad w = sqrt(1 - x^2) $
  で、方程式は $((1 - x^2)^(3 \/ 2) y')' + lambda sqrt(1 - x^2) y = 0$ です。

  #strong[(2)]　$y = 1$ は $lambda = 0$ の解です。$y = 4 x^2 - 1$ では、$y' = 8 x$、$y'' = 8$ なので
  $ (1 - x^2) times 8 - 3 x times 8 x + lambda (4 x^2 - 1) = (4 lambda - 32) x^2 + 8 - lambda $
  で、$lambda = 8$ です。重みつきの内積は、$x = sin t$ と置換して計算します。$dif x = cos t dif t$、$sqrt(1 - x^2) = cos t$ なので
  $ integral_(-1)^1 (4 x^2 - 1) sqrt(1 - x^2) dif x = integral_(-pi \/ 2)^(pi \/ 2) (4 sin^2 t - 1) cos^2 t dif t = 4 times pi / 8 - pi / 2 = 0 $
  です（$integral sin^2 t cos^2 t dif t = pi \/ 8$、$integral cos^2 t dif t = pi \/ 2$）。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　端の項は $[p (overline(f) g' - overline(f)' g)]_(-1)^1$ で、$p = (1 - x^2)^(3 \/ 2)$ は $x = plus.minus 1$ で0です。$f$、$g$ が端で有限でなめらかなら、端の項は自動的に0になるので、演算子はエルミートです。したがって第2節の定理から、固有値は実数で、違う固有値の固有関数は重み $w$ で直交します。ルジャンドル方程式の $x = plus.minus 1$ と同じく、「端で有限」が端の条件の役をします。
  ]
]

#pagebreak(weak:true)
#answer("out3", [3], kind: [到達テスト], aim: [ベッセル関数の級数を書けることと、零点から膜の振動数を求めること。球の $l = 0$ のモードとの違いを説明できること。], back: [第3節ステップ1〜4・6、#study-ref("read-5")[解説例「太鼓の膜の振動数」]、よくある誤解、確認問題3.3])[
  #strong[(1)]　$m = 2$ の級数の初めの2つの項は
  $ k = 0 : thin ((x \/ 2)^2) / (0! times 2!) = x^2 / 8, quad k = 1 : thin -((x \/ 2)^4) / (1! times 3!) = -x^4 / 96 $
  なので
  $ J_2 (x) = x^2 / 8 - x^4 / 96 + dots $
  です。

  #strong[(2)]　$f_(m n) = v alpha_(m n) \/ (2 pi a)$ です。
  $ f_(0 1) = (50 times 2.405) / (2 pi times 0.20) "Hz" approx 96 "Hz", quad f_(1 1) = (50 times 3.832) / (2 pi times 0.20) "Hz" approx 1.5 times 10^2 "Hz" $
  です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　球の中で有限な $l = 0$ の解は $j_0 (k r) = sin(k r) \/ (k r)$ で、$r = a$ で0になるのは $k a = n pi$ のときです。振動数の比は $1 : 2 : 3 : dots$ と整数になります。膜の $m = 0$ のモードの比は $1 : 2.30 : 3.60$ で、整数になりません。$j_0$ の零点は $pi, 2 pi, 3 pi, dots$ で、どれも最初の零点の整数倍ですが、$J_0$ の零点 $2.405, 5.520, 8.654$ は、$2.405$ の整数倍の位置にないからです。
  ]
]

#pagebreak(weak:true)
#answer("out4", [4], kind: [到達テスト], aim: [遠くで0に近づく条件が固有値 $lambda = 2 n$ を決めることを説明でき、振動子の固有関数の式と、直交性を使った積分を手で計算できること。], back: [第4節ステップ1〜3・5〜7、定理（エルミート多項式の直交性）、よくある誤解、#study-ref("read-8")[解説例「$x^2$ の重みつき平均を、直交性で求める」]、確認問題4.1])[
  #strong[(1)]　係数は $a_(k+2)=(2k-lambda)a_k \/ ((k+1)(k+2))$ を満たします。$lambda$ が $2n$ の形でないとき、偶数次と奇数次のうち、初めの係数が0でない級数は止まりません。十分先では係数の符号がそろい、$k=2j$ でも $2j+1$ でも、比は $3 \/ (4(j+1))$ より大きくなります。

  これは $ee^(3x^2 \/ 4)$ の隣り合う項の係数の比です。したがって正の側で、止まらない部分の絶対値は十分遠くでこの指数関数の正の定数倍を上回ります。$ee^(-x^2 \/ 2)$ をかけても0には近づきません。両側で $psi$ が0に近づくなら、$psi(x)$ と $psi(-x)$ の和と差から、偶関数の部分と奇関数の部分もそれぞれ0に近づくはずです。よって少なくとも一方の端で条件が破れます。

  #strong[(2)]　$E = ee^(-x^2 \/ 2)$ と書くと、$E' = -x E$ なので
  $ psi'_1 = (2 - 2 x^2) E, quad psi''_1 = (-4 x - x (2 - 2 x^2)) E = (2 x^3 - 6 x) E $
  です。$-psi''_1 + x^2 psi_1 = (-2 x^3 + 6 x + 2 x^3) E = 6 x E = 3 psi_1$ です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　$n = 1$ とおくと $x H_1 = H_2 \/ 2 + H_0$ です（確かめると $2 x^2 = (4 x^2 - 2) \/ 2 + 1$）。直交性から $H_0 H_2$ の項は消え
  $ integral x H_1 H_2 ee^(-x^2) dif x = 1 / 2 integral H_2^2 ee^(-x^2) dif x = 1 / 2 times 2^2 times 2! sqrt(pi) = 4 sqrt(pi) $
  です。
  ]
]

#pagebreak(weak:true)
#answer("out5", [5], kind: [到達テスト], aim: [つなぎの条件でグリーン関数を求め、点の力と分布した力の応答を重ね合わせて使えること。グリーン関数の対称性と、時間の問題との違いを説明できること。], back: [第5節ステップ2〜6、#study-ref("read-10")[解説例「一様な力でたわむ弦」]、確認問題5.1])[
  #strong[(1)]　$T G'' = -delta(x - x')$、両端で0です。$x < x'$ では $G = A x$、$x > x'$ では $G = B (L - x)$ です。$x = x'$ での2つの条件は
  $ A x' = B (L - x') quad ("つながる"), quad T (-B - A) = -1 quad ("傾きの飛び") $
  で、$A = (L - x') \/ (T L)$、$B = x' \/ (T L)$ です。したがって
  $ G(x, x') = cases(x (L - x') \/ (T L) & quad (x <= x'), x' (L - x) \/ (T L) & quad (x >= x')) $
  です。

  #strong[(2)]　重ね合わせると、真ん中のずれは、$F$ による $F G(L \/ 2, L \/ 2) = F L \/ (4 T)$ と、重さによる $-f_0 L^2 \/ (8 T)$ の和です。0にするには
  $ F = (f_0 L) / 2 $
  で、弦全体の重さ $f_0 L$ の半分です。

  #strong[(3)]　$0 <= x <= L \/ 2$ では $G(x, L \/ 2) = x \/ (2 T)$ なので
  $ u = (F x) / (2 T) - (f_0 x (L - x)) / (2 T) = (f_0 x) / (4 T) (L - 2 (L - x)) = (f_0 x (2 x - L)) / (4 T) $
  です。$u' = f_0 (4 x - L) \/ (4 T) = 0$ から、いちばん下がるのは $x = L \/ 4$ で、そのずれは $f_0 (L \/ 4)(L \/ 2 - L) \/ (4 T) = -f_0 L^2 \/ (32 T)$ です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(4)]　$x <= x'$ では $G(x, x') = x (L - x') \/ (T L)$ です。$G(x', x)$ は点 $x$ を押したときの点 $x'$ のずれで、$x'$ は押した点より右なので2つ目の形を使い、やはり $x (L - x') \/ (T L)$ です（$x >= x'$ も同じ）。時間の問題では、条件をすべて初め（力を加える前は止まっている）に与えるので、力の前の応答は0です。弦では条件を両端に1つずつ与えるので、押した点の両側に、端で0になる直線が残ります。
  ]
]

#pagebreak(weak:true)
#answer("out6", [6], kind: [到達テスト], aim: [平面の上の値から空間のポテンシャルを作る積分を、帯の形の境界の値で計算できること。], back: [第6節ステップ4・5、#study-ref("read-12")[解説例「円板の電極の、軸の上のポテンシャル」]、確認問題6.2])[
  #strong[(1)]　問題の積分で、$phi(x', y', 0)$ は $-b < x' < b$ で $V_0$ です。$A^2 = (x - x')^2 + z^2$ とおき、$y'$ の積分で $y' = A tan u$ と置換すると（$dif y' = A dif u \/ cos^2 u$）
  $ integral_(-infinity)^infinity (dif y') / (A^2 + y'^2)^(3 \/ 2) = 1 / A^2 integral_(-pi \/ 2)^(pi \/ 2) cos u dif u = 2 / A^2 $
  なので
  $ phi(x, z) = z / (2 pi) V_0 integral_(-b)^b 2 / ((x - x')^2 + z^2) dif x' = (z V_0) / pi integral_(-b)^b (dif x') / ((x' - x)^2 + z^2) $
  です。

  #strong[(2)]　$integral dif u \/ (u^2 + z^2) = (1 \/ z) arctan(u \/ z)$ で、$u = x' - x$ は $-b - x$ から $b - x$ まで動くので
  $ phi(x, z) = V_0 / pi (arctan (b - x) / z - arctan (-b - x) / z) = V_0 / pi (arctan (b - x) / z + arctan (b + x) / z) $
  です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　$abs(x)=b$ では片方の $arctan$ が0、もう片方が $pi \/ 2$ に近づくので、極限は $V_0 \/ 2$ です。$z -> +0$ で $abs(x) < b$ なら2つの $arctan$ がどちらも $pi \/ 2$ に近づくので $V_0$、$abs(x) > b$ なら $pi \/ 2$ と $-pi \/ 2$ で打ち消し合うので0になり、平面の上の値に戻ります。$x = 0$ では $phi = (2 V_0 \/ pi) arctan(b \/ z)$ で、$z$ が $b$ より十分大きいと $arctan(b \/ z) approx b \/ z$ なので、$phi approx 2 V_0 b \/ (pi z)$ です。
  ]
]

#pagebreak(weak:true)
#answer("out7", [7], kind: [到達テスト], aim: [波動方程式のグリーン関数の導き方の要点（振動子と極の位置）を説明でき、遅れた時刻の式を点の源に使えること。], back: [第7節ステップ1・2・5、式を読む、確認問題7.2・7.3])[
  #strong[(1)]　空間について変換すると、$(1 \/ c^2)(partial^2 tilde(G) \/ partial t^2 + c^2 k^2 tilde(G)) = delta(t)$ で、質量 $1 \/ c^2$、角振動数 $c k$ の振動子がたたかれる式です。時間について変換すると $tilde(G)(bold(k), omega) = c^2 \/ (c^2 k^2 - omega^2)$ で、減衰を限りなく小さくした極限として、極を $plus.minus c k - ii epsilon$ と下半分に置きます。$t < 0$ では $ee^(-ii omega t)$ が上の半円で小さくなるので上で閉じ、内側に極がないので0です。$t > 0$ では下で閉じ、2つの留数の和 $ii c sin(c k t) \/ k$ に $-2 pi ii \/ (2 pi) = -ii$ をかけて、$c sin(c k t) \/ k$ です。

  #strong[(2)]　距離 $r$ の点には、時刻 $t-r \/ c$ の源の強さを $4 pi r$ で割った値が届くので
  $ psi(bold(r), t) = q / (4 pi r) sin omega (t - r / c) = q / (4 pi r) sin(omega t - k r) quad (k = omega \/ c) $
  です。振れ幅は $1 \/ r$ で小さくなり、位相は原点より $k r$ だけ遅れます。距離が1波長 $2 pi \/ k$ 長くなるごとに、位相は $2 pi$ 遅れます。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　$psi = q theta(t - r \/ c) \/ (4 pi r)$ です。距離 $r$ の点では時刻 $r \/ c$ までは0で、そのあとは $q \/ (4 pi r)$ です。観測点を固定して十分に時間がたつと、$q \/ (4 pi r) = q G_0$ で、時間に依存しない点の源のポテンシャルになります。その形は、速さ $c$ で外へ広がりながらできあがっていきます。
  ]
]

#pagebreak(weak:true)
#answer("out8", [8], kind: [到達テスト], aim: [端の条件に合った固有関数で、グリーン関数を和で書き、つなぎの条件で求めたものと比べられること。共鳴しないモードを節の位置から言えること。], back: [第8節ステップ1・3〜5、#study-ref("read-14")[解説例「弦のグリーン関数を、固有関数の和で確かめる」]、第5節の確認問題5.2])[
  #strong[(1)]　固有値の式は $-T phi'' = lambda phi$ です。$phi(0) = 0$ から $phi = sin k x$ で、$phi'(L) = k cos k L = 0$ から $k L = (2 n - 1) pi \/ 2$ です。
  $ phi_n = sin ((2 n - 1) pi x) / (2 L), quad lambda_n = T ((2 n - 1) pi / (2 L))^2, quad N_n = integral_0^L phi_n^2 dif x = L / 2 $
  です（$n = 1, 2, dots$）。

  #strong[(2)]　$w = 1$、$lambda = 0$ なので
  $ G(x, x') = sum_(n = 1)^infinity (2 \/ L) / (T ((2 n - 1) pi \/ (2 L))^2) sin ((2 n - 1) pi x) / (2 L) sin ((2 n - 1) pi x') / (2 L) $
  です。$x = x' = L$ では $sin^2 ((2 n - 1) pi \/ 2) = 1$ なので
  $ G(L, L) = (8 L) / (T pi^2) (1 + 1 / 3^2 + 1 / 5^2 + dots) = (8 L) / (T pi^2) times pi^2 / 8 = L / T $
  です。

  #strong[(3)]　$G(x, x') = min(x, x') \/ T$ で $x = x' = L$ とすると $L \/ T$ で、(2) と一致します。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(4)]　偶数番目のモードは共鳴しません。$x' = L \/ 2$ では $sin(n pi x' \/ L) = sin(n pi \/ 2)$ で、$n$ が偶数のとき0です。ステップ5の和で、偶数の $n$ の項は分子が0なので、$omega_2, omega_4, dots$ では共鳴しません。真ん中は偶数番目のモードの節だからです。
  ]
]
