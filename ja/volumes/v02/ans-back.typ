#import "/template/physics.typ": *

#ans-chapter([到達テストの解答])

#answer("out1", [1], kind: [到達テスト], aim: [1次の近似で値を見積もり、2階微分からずれの上限を求めること。ずれが $h$ より速く0に近づくことを、導関数の定義から説明すること。相対的な変化で、誤差の伝わり方を計算すること。], back: [第1節（ステップ1・3・4、1次の近似の定義、定理「1次の近似のずれ」、#study-ref("qE1-3")[例題「測定の誤差の伝わり方」]）])[
  #strong[(1)]　$f(x)=1\/x$ なので $f'(x)=-1\/x^2$、$f''(x)=2\/x^3$ です。$a=2$、$h=0.1$ とおくと、1次の近似は
$ 1/2.1 approx f(2)+f'(2) dot 0.1 = 1/2-1/4 dot 0.1=0.475 $
です。$2<=x<=2.1$ では $2\/x^3$ は正で、$x$ が増えるほど小さくなります。最大値は左端で $M=2\/2^3=1\/4$ です。したがって、ずれの大きさは
$ M/2 h^2 = 1/8 times 0.1^2 = 0.00125 $
以下です。実際、$1\/2.1=10\/21=0.47619 dots$ です。近似値との差は $1\/840 approx 0.00119$ で、上限を超えません。

  #strong[(2)]　ずれを $h$ で割ると
  $ (f(a + h) - f(a) - f'(a) h) / h = (f(a + h) - f(a)) / h - f'(a) $
  です。導関数の定義から、$h -> 0$ で右辺の1つ目の項は $f'(a)$ に近づくので、全体は $f'(a) - f'(a) = 0$ に近づきます。

  ずれを $h$ で割っても0に近づくので、ずれは $h$ よりも速く0に近づきます。

  #colbreak()
  #strong[到達テスト 1　解答の続き]

  #strong[(3)]　$g$ は $ell T^(-2)$ に比例するので、求めた $g$ は本当の値の $1.005 times 0.998^(-2)$ 倍です。$(1 + x)^r approx 1 + r x$ から $0.998^(-2) = (1 - 0.002)^(-2) approx 1 + 0.004$ で
  $ 1.005 times 1.004 = 1 + 0.005 + 0.004 + 0.00002 approx 1.009 $
  です（2つの小さな数の積 0.00002 は無視できます）。求めた $g$ は、本当の値より約 0.9% 大きくなります。

  第1節の「深追い注意」で第4巻の範囲としたのは、変数が2つある関数の1次の近似の一般の形です。ここでは $g$ の倍率が「$ell$ の倍率」と「$T$ の倍率の $-2$ 乗」の積に分かれるので、1つの量の近似 $(1 + x)^r approx 1 + r x$ を2回使うだけで計算できます。
]

#pagebreak(weak:true)
#answer("out2", [2], kind: [到達テスト], aim: [積分で定義した自然対数から、積の性質を導くこと。逆関数として指数関数を微分すること。$upright(e)$ を極限で表すこと。「変化の割合が量に比例する」量の形が決まることを示し、半減期を計算すること。], back: [第2節（ステップ1・2・3、自然対数の定義、ネイピア数と指数関数の定義、#study-ref("read-5")[解説例「$upright(e)$ を数で求める」]、#study-ref("qE2-4")[例題「放射性の原子核の崩壊と半減期」]）])[
  #strong[(1)]　積分の区間を $a$ で分けると
  $ ln (a b) = integral_1^(a b) (dif t) / t = integral_1^a (dif t) / t + integral_a^(a b) (dif t) / t $
  です。2つ目の積分で $t = a s$ と置換すると、$dif t = a dif s$ で、$t$ が $a$ から $a b$ まで変わるとき $s$ は1から $b$ まで変わるので
  $ integral_a^(a b) (dif t) / t = integral_1^b (a dif s) / (a s) = integral_1^b (dif s) / s = ln b $
  です。したがって $ln (a b) = ln a + ln b$ です。

  #strong[(2)]　指数関数は自然対数の逆関数なので、$ln (upright(e)^x) = x$ です。(1) から
  $ ln (upright(e)^a upright(e)^b) = ln upright(e)^a + ln upright(e)^b = a + b = ln upright(e)^(a + b) $
  です。$(ln x)' = 1 \/ x > 0$ で、$ln x$ は増え続ける関数なので、自然対数の値が等しい2つの正の数は等しく、$upright(e)^a upright(e)^b = upright(e)^(a + b)$ です。

  導関数は、$ln (upright(e)^x) = x$ の両辺を $x$ で微分して求めます。$(ln y)' = 1 \/ y$（微積分の基本定理から）と合成関数の微分から
  $ 1 / (upright(e)^x) dot (upright(e)^x)' = 1 $
  なので、$(upright(e)^x)' = upright(e)^x$ です。

  #colbreak()
  #strong[到達テスト 2　解答の続き]

  #strong[(3)]　$h = 1 \/ n$ とすると、$ln 1 = 0$ なので
  $ n ln (1 + 1 / n) = (ln (1 + h) - ln 1) / h $
  です。$n -> infinity$ で $h -> 0$ なので、これは $ln x$ の $x = 1$ での導関数 $1 \/ 1 = 1$ に近づきます。$(1 + 1 \/ n)^n = upright(e)^(n ln (1 + 1 \/ n))$ で、指数の部分が1に近づき、指数関数はなめらかに変わるので、$(1 + 1 \/ n)^n$ は $upright(e)^1 = upright(e)$ に近づきます。

  #strong[(4)]　積の微分と $N' = -lambda N$ から
  $ (N upright(e)^(lambda t))' = N' upright(e)^(lambda t) + N lambda upright(e)^(lambda t) = (-lambda N + lambda N) upright(e)^(lambda t) = 0 $
  です。導関数がいつも0なので、$N upright(e)^(lambda t)$ は一定で、$t = 0$ での値 $N(0)$ に等しくなります。したがって $N(t) = N(0) upright(e)^(-lambda t)$ に限られます。

  $1 \/ 8 = (1 \/ 2)^3$ なので、12 日は半減期の3回分で、半減期 $T_(1 \/ 2)$ は 4 日です。$upright(e)^(-lambda T_(1 \/ 2)) = 1 \/ 2$ から
  $ lambda = (ln 2) / T_(1 \/ 2) = 0.693 / 4 approx 0.17 $
  です。単位は 1/日です。$lambda$ は、その瞬間に原子核が減る速さを、そのときの原子核の数で割った値です。1日で実際に減る割合 $1 - upright(e)^(-lambda) = 1 - 2^(-1 \/ 4) approx 0.16$ とは少し違います。
]

#pagebreak(weak:true)
#answer("out3", [3], kind: [到達テスト], aim: [3つの面積の比較から $sin h \/ h -> 1$ を導くこと。導関数の定義と加法定理で $sin x$ を微分すること。逆関数の微分で $arctan$ の導関数を求め、積分に使うこと。逆三角関数で、ばねにつながれた物体が進む時間を求めること。], back: [第3節（ステップ1〜4、図3.1、2つの極限、三角関数の微分、逆三角関数の導関数と積分、#study-ref("read-8")[解説例「ばねにつながれた物体が進む時間」]）])[
  #strong[(1)]　中心を O、点 A $= (1, 0)$、点 P $= (cos h, sin h)$ とし、A での接線と直線 OP の交点を点 T $= (1, tan h)$ とします。三角形 OAP は、底辺 1、高さ $sin h$ で、面積は $(1 \/ 2) sin h$ です。おうぎ形 OAP の面積は $(1 \/ 2) times 1^2 times h = h \/ 2$ です。三角形 OAT は、底辺 1、高さ $tan h$ で、面積は $(1 \/ 2) tan h$ です。三角形 OAP はおうぎ形に含まれ、おうぎ形は三角形 OAT に含まれるので
  $ 1 / 2 sin h < h / 2 < 1 / 2 tan h, quad "つまり" quad sin h < h < tan h $
  です。各辺を $sin h > 0$ で割ると $1 < h \/ sin h < 1 \/ cos h$ で、逆数をとると
  $ cos h < (sin h) / h < 1 $
  です。$h -> 0$ で $cos h -> 1$ なので、はさまれた $(sin h) \/ h$ も1に近づきます。$h < 0$ のときは、$sin (-h) \/ (-h) = sin h \/ h$ なので、同じ値になり、やはり1に近づきます。

  #strong[(2)]　加法定理から
  $ (sin (x + h) - sin x) / h = (sin x cos h + cos x sin h - sin x) / h = - sin x dot (1 - cos h) / h + cos x dot (sin h) / h $
  です。$h -> 0$ では $(1 - cos h) \/ h -> 0$、$(sin h) \/ h -> 1$ なので、右辺は $cos x$ に近づきます。したがって $(sin x)' = cos x$ です。

  #colbreak()
  #strong[到達テスト 3　解答の続き]

  #strong[(3)]　$y = arctan x$ は、$x = tan y$（$-pi \/ 2 < y < pi \/ 2$）ということです。$tan (arctan x) = x$ の両辺を $x$ で微分すると、合成関数の微分から
  $ 1 / (cos^2 y) dot y' = 1 $
  です。$1 \/ cos^2 y = 1 + tan^2 y = 1 + x^2$ なので
  $ (arctan x)' = 1 / (1 + x^2) $
  です。したがって
  $ integral_0^1 (dif x) / (1 + x^2) = arctan 1 - arctan 0 = pi / 4 $
  です。

  #strong[(4)]　正の向きに動いているあいだ（$0 <= x < A$）は $v = omega sqrt(A^2 - x^2) > 0$ で、時刻を位置の関数と見ると $dif t \/ upright(d) x = 1 \/ v$ です。$x = 0$ から $A \/ 2$ までの時間は
  $ integral_0^(A \/ 2) (dif x) / (omega sqrt(A^2 - x^2)) = 1 / omega [arcsin x / A]_0^(A \/ 2) = 1 / omega dot pi / 6 = pi / (6 omega) $
  です。$x = A$ では $v = 0$ で、$1 \/ v$ は限りなく大きくなります。そこで、上の端を $A$ より手前の $x$ にして積分し、$x$ を $A$ に近づけます。

  $arcsin (x \/ A)$ は $x = A$ までとぎれずにつながっているので、$x = A \/ 2$ から $A$ までの時間は
  $ 1 / omega (arcsin 1 - arcsin 1 / 2) = 1 / omega (pi / 2 - pi / 6) = pi / (3 omega) $
  で、前半の2倍です。速さ $omega sqrt(A^2 - x^2)$ は $x$ が $A$ に近いほど小さく、$x = A$ で0になります。同じ距離でも、遅いところを進むほうが時間がかかるからです。
]

#pagebreak(weak:true)
#answer("out4", [4], kind: [到達テスト], aim: [導関数をそろえる条件から、テイラー展開の係数を導くこと。部分積分で剰余の式を導くこと。2次までの展開で値を求め、剰余の式で誤差の上限を見積もること。ポテンシャルエネルギーの谷の近くの力がばねの形になることを、2次の展開で示すこと。], back: [第4節（ステップ1・2、テイラー展開の定義、テイラーの定理、よく使う展開、#study-ref("read-10")[解説例「数で確かめる」]、#study-ref("read-11")[解説例「ポテンシャルエネルギーの谷の近く」]）])[
  #strong[(1)]　$p(x)$ を $k$ 回微分します。$(x - a)^j$ で $j < k$ の項は、$k$ 回微分すると0になります。$j = k$ の項 $c_k (x - a)^k$ は、$k$ 回微分すると $c_k k!$ になります。$j > k$ の項は、$k$ 回微分しても $(x - a)^(j - k)$ が残るので、$x = a$ では0です。したがって
  $ p^((k))(a) = k! c_k $
  です。これが $f^((k))(a)$ と等しいとすると、$c_k = f^((k))(a) \/ k!$ です。

  #strong[(2)]　微積分の基本定理から $f(x)-f(a)=integral_a^x f'(s) dif s$ です。$x$ を固定し、$s$ で微分すると1になる $-(x-s)$ を使って部分積分します。
$ f(x)-f(a) &= [-(x-s) f'(s)]_a^x + integral_a^x (x-s) f''(s) dif s \
 &= (x-a) f'(a)+integral_a^x (x-s) f''(s) dif s $
今度は $s$ で微分すると $x-s$ になる $-(x-s)^2\/2$ を使います。2回目の部分積分は
$ integral_a^x (x-s) f''(s) dif s
 &= [-(x-s)^2/2 f''(s)]_a^x + integral_a^x (x-s)^2/2 f'''(s) dif s \
 &= (x-a)^2/2 f''(a)+integral_a^x (x-s)^2/2 f'''(s) dif s $
どちらも上端 $s=x$ の項が0です。下端の値を引くと、2つのマイナスが打ち消し合います。項の前に付く符号はどちらも $+$ ですが、項の値が正とは限りません。最初の式に代入して1次と2次の項を左辺に移せば
$ R_2=integral_a^x (x-s)^2/2 f'''(s) dif s $
が得られます。

  #colbreak()
  #strong[到達テスト 4　解答の続き]

  #strong[(3)]　$f(x) = ln (1 + x)$ では、$f'(x) = 1 \/ (1 + x)$、$f''(x) = -1 \/ (1 + x)^2$ なので、$f(0) = 0$、$f'(0) = 1$、$f''(0) = -1$ で
  $ ln (1 + x) approx x - x^2 / 2, quad ln 1.1 approx 0.1 - 0.005 = 0.095 $
  です。$f'''(s) = 2 \/ (1 + s)^3$ は、$0 <= s <= 0.1$ で2以下なので、$M = 2$ として
  $ |R_2| <= 2 / 3! times 0.1^3 approx 0.00033 $
  です（本当の値は $ln 1.1 = 0.09531 dots$ で、誤差は 0.00031 です）。

  #strong[(4)]　$U'(x) = -2 \/ x^3 + 2 \/ x^2 = 2 (x - 1) \/ x^3$ です。$0 < x < 1$ では $U' < 0$（$U$ は減る）、$x > 1$ では $U' > 0$（$U$ は増える）なので、$U$ がいちばん小さくなるのは $a = 1$ で、$U(1) = 1 - 2 = -1$~J です。$U''(x) = 6 \/ x^4 - 4 \/ x^3$ から $U''(1) = 2$ で、$U'(1) = 0$ なので
  $ U(x) approx U(1) + 1 / 2 U''(1)(x - 1)^2 = -1 + (x - 1)^2 $
  です。力は
  $ F = - (dif U) / (dif x) approx -2 (x - 1) $
  で、$x = 1$ からのずれに比例し、ずれと逆向きです。ばね定数 $k = 2$~N/m のばねの力 $-k (x - 1)$ と同じ形です。
]

#pagebreak(weak:true)
#answer("out5", [5], kind: [到達テスト], aim: [部分和から、等比級数の和と収束の条件を導くこと。項が0に近づいても収束するとは限らないことを説明すること。比の判定で収束半径を求めること。剰余が0に近づくことから、テイラー級数の和が関数の値になることを示し、必要な次数を決めること。], back: [第5節（ステップ1〜4、級数の収束の定義、等比級数、比の判定、収束半径の定義、#study-ref("read-14")[解説例「$upright(e)^x$ はテイラー級数に一致する」]）])[
  #strong[(1)]　$S_n = 1 + r + dots.c + r^n$ と $r S_n = r + r^2 + dots.c + r^(n + 1)$ の差をとると、$(1 - r) S_n = 1 - r^(n + 1)$ なので
  $ S_n = (1 - r^(n + 1)) / (1 - r) $
  です。$|r| < 1$ なら $r^(n + 1) -> 0$ なので、$S_n -> 1 \/ (1 - r)$ です。$|r| >= 1$ なら $|r^k| >= 1$ で、項が0に近づきません。級数が収束するなら、項 $a_n = S_n - S_(n - 1)$ は $S - S = 0$ に近づくはずなので、収束しません。

  #strong[(2)]　$k <= x <= k + 1$ では $1 \/ x <= 1 \/ k$ なので、$1 \/ k >= integral_k^(k + 1) dif x \/ x$ です。$k = 1$ から $n$ まで足すと
  $ 1 + 1 / 2 + dots.c + 1 / n >= integral_1^(n + 1) (dif x) / x = ln (n + 1) $
  です。$ln (n + 1)$ は $n$ とともに限りなく大きくなるので、部分和も限りなく大きくなり、発散します。項が0に近づくことは、収束するための必要条件にすぎません。

  #colbreak()
  #strong[到達テスト 5　解答の続き]

  #strong[(3)]　$L<q<1$ となる数 $q$ を1つ選びます。比 $a_(k+1)\/a_k$ が $L$ に近づくので、ある番号 $N$ 以降では $a_(k+1) <= q a_k$ です。繰り返すと $a_(N+j)<=a_N q^j$ となるので
$ a_N + dots.c + a_(N+j) <= a_N (1+q+dots.c+q^j) <= a_N/(1-q) $
です。$k<N$ の項の和を足しても、部分和は一定の値を超えません。項は正なので部分和は増え続け、上限があるため収束します。

次に、べき級数の係数を $c_k$ とします。ここでは $abs(c_k\/c_(k+1))$ が近づく値が収束半径 $R$ です。

(a)　$c_k=1\/k$ なら比は $(k+1)\/k -> 1$ なので、$R=1$ です。

(b)　$c_k=1\/k!$ なら比は $(k+1)! \/ k! = k+1 -> infinity$ なので、どんな $x$ でも収束し、$R=infinity$ です。

(c)　$c_k=2^k$ なら比は $2^k\/2^(k+1)=1\/2$ なので、$R=1\/2$ です。

  #strong[(4)]　テイラーの定理を $a = 0$、$x = 1$ で使うと
  $ upright(e) = sum_(k=0)^n 1 / k! + R_n, quad |R_n| <= M / (n + 1)! $
  で、$M$ は $0 <= s <= 1$ での $upright(e)^s$ のいちばん大きな値 $upright(e) < 3$ です。したがって $|R_n| <= 3 \/ (n + 1)!$ で、$n -> infinity$ で0に近づきます。

  部分和は $upright(e)$ に近づくので、級数の和は $upright(e)$ です。

  $3 \/ (n + 1)! < 0.0005$ となるのは $(n + 1)! > 6000$ のときです。$7! = 5040$、$8! = 40320$ なので、$n + 1 = 8$、つまり $1 \/ 7!$ の項（7次）まで足したときからです。

  そのときの和は $2.71825 dots$ で、$upright(e) = 2.71828 dots$ と小数第3位まで一致します。
]

#pagebreak(weak:true)
#answer("out6", [6], kind: [到達テスト], aim: [複素数の四則・共役・絶対値を計算すること。極形式でかけ算を「絶対値の積・偏角の和」として計算すること。ド・モアブルの定理で $n$ 乗と $n$ 乗根を求めること。平面の回転をかけ算で計算すること。], back: [第6節（ステップ1〜3、共役と絶対値の定義、極形式と偏角の定義、かけ算と割り算の意味、ド・モアブルの定理、#study-ref("read-17")[解説例「割り算」]、#study-ref("qE6-8")[例題「平面の回転」]、#study-ref("read-18")[解説例「$1$ の $n$ 乗根」]）])[
  #strong[(1)]　$z w = (1 + sqrt(3) ii)(1 - ii) = 1 - ii + sqrt(3) ii - sqrt(3) ii^2 = (1 + sqrt(3)) + (sqrt(3) - 1) ii$ です。割り算は、分母と分子に $overline(w) = 1 + ii$ をかけて
  $ z / w = ((1 + sqrt(3) ii)(1 + ii)) / ((1 - ii)(1 + ii)) = ((1 - sqrt(3)) + (1 + sqrt(3)) ii) / 2 $
  です。$overline(z) = 1 - sqrt(3) ii$、$|z| = sqrt(1 + 3) = 2$ です。複素平面では、$z$ は点 $(1, sqrt(3))$、$w$ は点 $(1, -1)$、$overline(z)$ は点 $(1, -sqrt(3))$（$z$ を実軸について折り返した点）です。

  #strong[(2)]　$|z|=2$、$|w|=sqrt(2)$ です。実部と虚部をそれぞれの絶対値で割ると、偏角の主値は順に $pi\/3$、$-pi\/4$ です。したがって
$ z&=2(cos(pi/3)+ii sin(pi/3)) \
 w&=sqrt(2)(cos(-pi/4)+ii sin(-pi/4)) $
一般に、絶対値を $r,s>0$、偏角を $alpha,beta$ として積を展開します。
$ z w &= r s (cos alpha + ii sin alpha)(cos beta+ii sin beta) \
 &= r s (cos alpha cos beta-sin alpha sin beta) \
 &quad + ii r s (sin alpha cos beta+cos alpha sin beta) \
 &= r s (cos(alpha+beta)+ii sin(alpha+beta)) $
最後の行に加法定理を使いました。絶対値は $r s$、偏角は $alpha+beta$（$2 pi$ の整数倍の違いを除く）です。

この問題では $|z w|=2 sqrt(2)$、偏角の主値は $pi\/3-pi\/4=pi\/12$ です。一方、(1) の答えでは $|z w|^2=(1+sqrt(3))^2+(sqrt(3)-1)^2=8$ となり、平方根を取ると同じ $2 sqrt(2)$ です。

  #colbreak()
  #strong[到達テスト 6　解答の続き]

  #strong[(3)]　ド・モアブルの定理から、$z^6 = 2^6 (cos 2 pi + ii sin 2 pi) = 64$ です。

  $u = r (cos phi + ii sin phi)$ とすると、ド・モアブルの定理から
  $ u^4 = r^4 (cos 4 phi + ii sin 4 phi) $
  です。$-16 = 16 (cos pi + ii sin pi)$ なので、$r^4 = 16$ から $r = 2$、$4 phi = pi + 2 pi m$（$m$ は整数）から $phi = pi \/ 4 + m pi \/ 2$ です。$m = 0, 1, 2, 3$ で異なる4つの点になり
  $ u = sqrt(2) + sqrt(2) ii, quad - sqrt(2) + sqrt(2) ii, quad - sqrt(2) - sqrt(2) ii, quad sqrt(2) - sqrt(2) ii $
  です。

  #strong[(4)]　$120 degree$ 回すことは、$cos 120 degree + ii sin 120 degree = -1 \/ 2 + (sqrt(3) \/ 2) ii$ をかけることです。
  $ (sqrt(3) + ii)(- 1 / 2 + sqrt(3) / 2 ii) = - sqrt(3) / 2 + 3 / 2 ii - 1 / 2 ii + sqrt(3) / 2 ii^2 = - sqrt(3) + ii $
  なので、回した点は $(-sqrt(3), 1)$ です。原点からの距離は、回す前も後も $sqrt(3 + 1) = 2$ です。
]

#pagebreak(weak:true)
#answer("out7", [7], kind: [到達テスト], aim: [級数からオイラーの公式を導き、単位円の上の点として読むこと。三角関数を指数関数で書いて、公式を導くこと。複素指数関数の微分で、実部が満たす式を確かめること。双曲線関数の性質を定義から導き、逆関数の値を求めること。], back: [第7節（ステップ1〜4、オイラーの公式、複素指数関数の微分、双曲線関数の定義、#study-ref("read-20")[解説例「3倍角の公式」]、#study-ref("read-23")[解説例「$sinh$ の逆関数と、積分への応用」]、確認問題7.3）])[
  #strong[(1)]　$ii^2 = -1$、$ii^3 = -ii$、$ii^4 = 1$ なので
  $ upright(e)^(ii theta) = 1 + ii theta - theta^2 / 2! - ii theta^3 / 3! + theta^4 / 4! + ii theta^5 / 5! - dots.c $
  です。実部と虚部に分けると
  $ upright(e)^(ii theta) = (1 - theta^2 / 2! + theta^4 / 4! - dots.c) + ii (theta - theta^3 / 3! + theta^5 / 5! - dots.c) = cos theta + ii sin theta $
  です（かっこの中は、$cos theta$ と $sin theta$ の級数です）。$|upright(e)^(ii theta)| = sqrt(cos^2 theta + sin^2 theta) = 1$ なので、$upright(e)^(ii theta)$ は、複素平面の単位円の上の、偏角 $theta$ の点です。

  #strong[(2)]　$upright(e)^(ii theta) upright(e)^(-ii theta) = 1$ を使って3乗を展開すると
  $ cos^3 theta = 1 / 8 (upright(e)^(3 ii theta) + 3 upright(e)^(ii theta) + 3 upright(e)^(-ii theta) + upright(e)^(-3 ii theta)) = 1 / 8 (2 cos 3 theta + 6 cos theta) = (cos 3 theta + 3 cos theta) / 4 $
  です（$upright(e)^(ii phi) + upright(e)^(-ii phi) = 2 cos phi$ を使いました）。

  #colbreak()
  #strong[到達テスト 7　解答の続き]

  #strong[(3)]　$lambda = -1 + 2 ii$ とすると、$z' = lambda z$、$z'' = lambda^2 z$ です。$lambda^2 = 1 - 4 ii + 4 ii^2 = -3 - 4 ii$ なので
  $ lambda^2 + 2 lambda + 5 = (-3 - 4 ii) + (-2 + 4 ii) + 5 = 0 $
  となり、
  $ z'' + 2 z' + 5 z = (lambda^2 + 2 lambda + 5) z = 0 $
  です。$z = upright(e)^(-t) (cos 2 t + ii sin 2 t)$ の実部が $x(t) = upright(e)^(-t) cos 2 t$ です。実部の導関数は導関数の実部で、係数 1、2、5 は実数なので
  $ x'' + 2 x' + 5 x = op("Re") (z'' + 2 z' + 5 z) = 0 $
  です。

  #strong[(4)]　定義から
  $ cosh^2 x - sinh^2 x = (upright(e)^(2 x) + 2 + upright(e)^(-2 x)) / 4 - (upright(e)^(2 x) - 2 + upright(e)^(-2 x)) / 4 = 4 / 4 = 1 $
  です。$(upright(e)^(-x))' = -upright(e)^(-x)$ なので、$(cosh x)' = (upright(e)^x - upright(e)^(-x)) \/ 2 = sinh x$ です。

  $sinh x = 3 \/ 4$ は $upright(e)^x - upright(e)^(-x) = 3 \/ 2$ です。$u = upright(e)^x > 0$ とすると、$u - 1 \/ u = 3 \/ 2$ で、両辺に $2 u$ をかけて
  $ 2 u^2 - 3 u - 2 = (2 u + 1)(u - 2) = 0 $
  です。$u > 0$ なので $u = 2$ で、$x = ln 2$ です（$op("arsinh") (3 \/ 4) = ln (3 \/ 4 + 5 \/ 4) = ln 2$ とも一致します）。
]

#pagebreak(weak:true)
#answer("out8", [8], kind: [到達テスト], aim: [導関数から展開の係数を求めること。小角近似で、振り子の運動方程式が単振動の式になることを示し、周期を求めること。近似のずれを、展開の次の項で見積もること。次元解析で関係の形を見抜き、式の誤りを見つけること。桁の見積もりで、近似してよいかを判断すること。], back: [第4節（よく使う展開）、第8節（ステップ1〜3、小角近似の定義、近似のずれの段落、次元と次元解析の定義、#study-ref("read-26")[解説例「空気の抵抗を無視してよいか」]、確認問題8.1〜8.3）])[
  #strong[(1)]　2次までの展開は
  $ f(x) approx f(0) + f'(0) x + (f''(0)) / 2! x^2 $
  です。$sin x$ は $f(0) = 0$、$f'(0) = cos 0 = 1$、$f''(0) = -sin 0 = 0$ で、$sin x approx x$ です。$upright(e)^x$ は $f(0) = f'(0) = f''(0) = 1$ で、$upright(e)^x approx 1 + x + x^2 \/ 2$ です。$(1 + x)^r$ は $f'(x) = r (1 + x)^(r - 1)$、$f''(x) = r (r - 1)(1 + x)^(r - 2)$ から $f(0) = 1$、$f'(0) = r$、$f''(0) = r (r - 1)$ で
  $ (1 + x)^r approx 1 + r x + (r (r - 1)) / 2 x^2 $
  です。

  #strong[(2)]　両辺を $m ell$ で割ると $theta'' = -(g \/ ell) sin theta$ で、小角近似 $sin theta approx theta$ から
  $ theta'' = - g / ell theta $
  です。$omega^2 = g \/ ell$ とした単振動の式で、周期は $T = 2 pi \/ omega = 2 pi sqrt(ell \/ g)$ です。$T = 2.0$~s になるのは
  $ ell = g (T / (2 pi))^2 = 9.8 times (2.0 / (2 pi))^2 approx 0.99 "m" $
  のときです。

  #strong[(3)]　$sin theta = theta - theta^3 \/ 6 + dots.c$ なので、ずれの割合は
  $ (theta - sin theta) / (sin theta) approx (theta^3 \/ 6) / theta = theta^2 / 6 = 0.09 / 6 = 0.015 $
  で、およそ 1.5% です。

  #colbreak()
  #strong[到達テスト 8　解答の続き]

  #strong[(4)]　$T = C m^a ell^b g^c$ とします。$[m] = "M"$、$[ell] = "L"$、$[g] = "L" "T"^(-2)$ なので
  $ "T"^1 = "M"^a "L"^b ("L" "T"^(-2))^c = "M"^a "L"^(b + c) space "T"^(-2 c) $
  です。指数を比べると $a = 0$、$b + c = 0$、$-2 c = 1$ で、$c = -1 \/ 2$、$b = 1 \/ 2$ です。したがって $T = C sqrt(ell \/ g)$ です（(2) から $C = 2 pi$）。

  いっぽう、$[g \/ ell] = "L" "T"^(-2)\/"L" = "T"^(-2)$ なので、$sqrt(g \/ ell)$ の次元は $"T"^(-1)$ です。周期の次元 $"T"$ とそろわないので、$T = 2 pi sqrt(g \/ ell)$ は誤りです。

  #strong[(5)]　空気の抵抗の大きさは
  $ rho r^2 v^2 = 1.2 times 0.033^2 times 50^2 approx 3.3 "N" $
  で、重力は $m g = 0.058 times 9.8 approx 0.57$~N です。空気の抵抗は重力の約6倍で、重力より大きいので、無視できません。
]
