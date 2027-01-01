#import "/template/physics.typ": *

#ans-chapter([到達テストの解答])

#answer("out1", [1], kind: [到達テスト], aim: [偶奇から0になる係数を見抜き、フーリエ係数を求めること。値が飛ぶ点での級数の値、パーセバルの等式、ギブス現象を、1つの関数で確かめること。], back: [第2節（ステップ1・3・4、フーリエ級数とフーリエ係数の定義、定理「フーリエ級数の収束」）、第4節（ステップ4・5、定理「パーセバルの等式」、ギブス現象の定義、図4.2）])[
  #strong[(1)]　$f(-x) = f(x)$ なので偶関数です。$f sin n x$ は奇関数で、$b_n = 0$ です。

  #strong[(2)]　$a_0 = (1 \/ pi) integral_(-pi \/ 2)^(pi \/ 2) dif x = 1$ です。$n >= 1$ では
  $ a_n = 1 / pi integral_(-pi \/ 2)^(pi \/ 2) cos n x dif x = 2 / (n pi) sin (n pi) / 2 $
  で、偶数の $n$ では0、$n = 1, 3, 5, dots$ では $2 \/ pi, -2 \/ (3 pi), 2 \/ (5 pi), dots$ です。フーリエ級数は
  $ 1 / 2 + 2 / pi (cos x - (cos 3 x) / 3 + (cos 5 x) / 5 - dots.c) $
  です。

  #strong[(3)]　$x = pi \/ 2$ では、奇数の $n$ の $cos(n pi \/ 2)$ がすべて0なので、級数の値は $1 \/ 2$ です。左右の値1と0の平均で、定理と合っています。

  #strong[(4)]　$f^2 = f$ なので、$f^2$ の1周期の平均は $1 \/ 2$ です。パーセバルの等式を2で割ると、平均は、定数の項の2乗 $(a_0 \/ 2)^2$ と、部品ごとの $a_n^2 \/ 2$ の和です。定数の項は $(1 \/ 2)^2 = 1 \/ 4$ で、$1 \/ 2$ の50%です。$n = 1$ の部品は
  $ a_1^2 / 2 = 1 / 2 times 4 / pi^2 = 2 / pi^2 approx 0.203 $
  で、$0.203 \/ 0.5 approx 0.41$、約41%です。すべての部品を足すと、奇数の $n$ で $a_n^2 \/ 2 = 2 \/ (n^2 pi^2)$ なので
  $ 1 / 2 = 1 / 4 + 2 / pi^2 (1 + 1 / 3^2 + 1 / 5^2 + dots.c), quad "よって" quad 1 + 1 / 3^2 + 1 / 5^2 + dots.c = pi^2 / 8 $
  です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(5)]　$x = pi \/ 2$ は、値が1から0へ飛ぶ点です（飛びの大きさ1）。部分和は、飛ぶ点のすぐ内側で1を約0.09（飛びの約9%）だけ超え、すぐ外側で0を約0.09だけ下回ります（ギブス現象）。項を増やすと、この山と谷は飛ぶ点に近づいて細くなりますが、高さはほとんど変わりません。2乗の誤差は0に近づきますが、飛ぶ点のすぐ近くの飛び出しは残ります。
  ]
]

#pagebreak(weak:true)
#answer("out2", [2], kind: [到達テスト], aim: [周期を、周期の定義と傾きの条件から決めること。直交関係、複素フーリエ係数と $a_n$・$b_n$ の関係、微分と係数の関係を確かめること。], back: [第1節（ステップ1〜4、周期関数の定義、定理「三角関数の直交関係」、確認問題1.1）、第3節（ステップ1〜3、複素フーリエ級数の定義）])[
  #strong[(1)]　$cos 2 x$ は周期 $pi$、$sin 3 x$ は周期 $2 pi \/ 3$ で、$2 pi$ はどちらの周期の整数倍でもあるので、$f$ は周期 $2 pi$ の関数です。これより短い周期がないことを確かめます。周期 $P$ では、$f(P)$ も $f(-P)$ も $f(0)$ に等しい（$x = 0$ と $x = -P$ で $f(x + P) = f(x)$ を使う）ので、$f(P) + f(-P) = 4 cos 2 P$ が $2 f(0) = 4$ に等しく、$cos 2 P = 1$、つまり $P$ は $pi$ の整数倍です。さらに、傾き $f' = -4 sin 2 x + 3 cos 3 x$ も周期 $P$ でくり返すので、$f'(P) = f'(0) = 3$ です。$P = m pi$ では $sin 2 P = 0$、$cos 3 P = (-1)^m$ なので、$3 (-1)^m = 3$ から $m$ は偶数です。したがって、いちばん短い周期は $2 pi$ です。

  #strong[(2)]　積を和に直すと、$cos 2 x sin 3 x = (1 \/ 2)(sin 5 x + sin x)$ で、$sin$ の1周期の積分は0なので、1つ目は0です。$cos^2 2 x = (1 + cos 4 x) \/ 2$ なので、2つ目は $(1 \/ 2) times 2 pi = pi$ です。

  #strong[(3)]　オイラーの公式から
  $ f(x) = upright(e)^(2 ii x) + upright(e)^(-2 ii x) - ii / 2 upright(e)^(3 ii x) + ii / 2 upright(e)^(-3 ii x) $
  なので、$c_2 = c_(-2) = 1$、$c_3 = -ii \/ 2$、$c_(-3) = ii \/ 2$ です。$c_n = (a_n - ii b_n) \/ 2$、$c_(-n) = (a_n + ii b_n) \/ 2$ から、$a_n = c_n + c_(-n)$、$b_n = ii (c_n - c_(-n))$ なので
  $ a_2 = 1 + 1 = 2, quad b_3 = ii (- ii / 2 - ii / 2) = 1 $
  で、もとの係数に戻ります。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$f'$ の係数は $ii n c_n$ なので、$n = plus.minus 2$ で $plus.minus 2 ii$、$n = plus.minus 3$ で $3 ii (-ii \/ 2) = 3 \/ 2$ と $-3 ii (ii \/ 2) = 3 \/ 2$ です。足し戻すと
  $ 2 ii (upright(e)^(2 ii x) - upright(e)^(-2 ii x)) + 3 / 2 (upright(e)^(3 ii x) + upright(e)^(-3 ii x)) = 2 ii (2 ii sin 2 x) + 3 cos 3 x = -4 sin 2 x + 3 cos 3 x $
  で、$f$ を直接微分した結果と一致します。
  ]
]

#pagebreak(weak:true)
#answer("out3", [3], kind: [到達テスト], aim: [弦の形を $sin$ だけの級数で表し、対称性から0になる係数を説明すること。部分和がいちばんよい近似であることを、1つの部品で確かめること。係数の小さくなり方と、形のなめらかさを結びつけること。], back: [第2節（ステップ5、#study-ref("read-3")[解説例「中央をつまんだ弦」]）、第4節（ステップ1〜3・6、定理「部分和はいちばんよい近似」）])[
  #strong[(1)]　$f$ が $h$ の区間だけを積分して
  $ b_n = 2 / L integral_(L \/ 4)^(3 L \/ 4) h sin (n pi x) / L dif x = (2 h) / (n pi) [cos (n pi) / 4 - cos (3 n pi) / 4] $
  です。$n = 1$ では $cos(pi \/ 4) - cos(3 pi \/ 4) = sqrt(2)$ なので、$b_1 = 2 sqrt(2) h \/ pi approx 0.90 h$ です。$n = 2$ では $cos(pi \/ 2) - cos(3 pi \/ 2) = 0$ で、$b_2 = 0$ です。$n = 3$ では $cos(3 pi \/ 4) - cos(9 pi \/ 4) = -sqrt(2)$ なので、$b_3 = -2 sqrt(2) h \/ (3 pi) approx -0.30 h$ です。

  $f$ は $x = L \/ 2$ について左右対称です。偶数の $n$ の $sin(n pi x \/ L)$ は、$x$ を $L - x$ に変えると符号が変わる（$x = L \/ 2$ について点対称）ので、積分の左半分と右半分が打ち消し合い、$b_n = 0$ です。

  #strong[(2)]　$s_1 = sin(pi x \/ L)$ とすると、2乗を開いて
  $ integral_0^L (f - alpha s_1)^2 dif x = |f|^2 - 2 alpha chevron.l s_1, f chevron.r + alpha^2 L / 2 $
  です（$|s_1|^2 = L \/ 2$）。$alpha$ の2次式で、いちばん小さくなるのは $alpha = chevron.l s_1, f chevron.r \/ (L \/ 2) = (2 \/ L) chevron.l s_1, f chevron.r$ のときで、これは $b_1$ の式そのものです。

  部分和がいちばんよい近似であることの、1つの部品の場合です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$cos(n pi \/ 4) - cos(3 n pi \/ 4)$ は、$n$ によって $0$、$plus.minus sqrt(2)$ のどれかで、大きくならないので、$b_n$ は $1 \/ n$ のように小さくなります。中央をつまんだ三角形の弦は $1 \/ n^2$ なので、こちらの方が細かい部品を多く含みます。この形は $x = L \/ 4$ と $3 L \/ 4$ で値が飛ぶのに対し、三角形の形は連続で、傾きだけが飛ぶからです。微分しても連続である回数が多いほど、係数は速く小さくなります。
  ]
]

#pagebreak(weak:true)
#answer("out4", [4], kind: [到達テスト], aim: [離散フーリエ変換を手で計算し、実数の並びの性質と戻す式を確かめること。$N$ 個の点では $j$ と $j + N$ の形が区別できないことを説明すること。], back: [第3節（ステップ5・6、離散フーリエ変換の定義、#study-ref("read-5")[解説例「4つの点の離散フーリエ変換」]、図3.2）])[
  #strong[(1)]　$N = 4$ では $upright(e)^(-2 pi ii j n \/ 4) = (-ii)^(j n)$ で、$u_1 = 1$、$u_3 = -1$ だけが残るので、$U_j = (-ii)^j - (-ii)^(3 j)$ です。
  $ U_0 = 0, quad U_1 = -ii - ii = -2 ii, quad U_2 = -1 - (-1) = 0, quad U_3 = ii - (-ii) = 2 ii $

  #strong[(2)]　$U_3 = 2 ii$ は $U_1 = -2 ii$ の共役です。戻す式では、$upright(e)^(2 pi ii dot 3 n \/ 4) = upright(e)^(-ii pi n \/ 2)$ なので
  $ u_n = 1 / 4 (-2 ii upright(e)^(ii pi n \/ 2) + 2 ii upright(e)^(-ii pi n \/ 2)) = - ii / 2 (upright(e)^(ii pi n \/ 2) - upright(e)^(-ii pi n \/ 2)) = - ii / 2 times 2 ii sin (pi n) / 2 = sin (pi n) / 2 $
  です。$n = 0, 1, 2, 3$ で $0, 1, 0, -1$ に戻ります。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$sin(5 pi n \/ 2) = sin(pi n \/ 2 + 2 pi n) = sin(pi n \/ 2)$ で、整数の $n$ ではいつも等しくなります。$5 pi n \/ 2 = 2 pi dot 5 n \/ 4$ は $j = 5 = 1 + 4$ の形で、$upright(e)^(2 pi ii (j + N) n \/ N) = upright(e)^(2 pi ii j n \/ N)$ だからです。点と点のあいだで、ちょうど1回多く振動する波は、点の上だけを見ると、ずれのない同じ値をとります。
  ]
]

#pagebreak(weak:true)
#answer("out5", [5], kind: [到達テスト], aim: [フーリエ変換を、複素フーリエ級数の極限として説明すること。定義の積分と平行移動の性質が同じ答えを出すこと、実数の関数の変換の性質、$x$ をかける性質と微分の性質、$upright(e)^(ii k_0 x)$ をかける性質を確かめること。四角い山で、$x$ での幅と $k$ での幅が反比例することを確かめること。], back: [第5節（ステップ1〜3、#study-ref("read-8")[解説例「四角い山」]）、第6節（ステップ1・4・6、まとめ「フーリエ変換の性質」）、第7節（定理「ガウス関数のフーリエ変換」）])[
  #strong[(1)]　周期 $2 L$ の複素フーリエ級数の係数は $c_n = (1 \/ 2 L) integral_(-L)^L f upright(e)^(-ii k_n x) dif x$ です。$f$ が有限の範囲でだけ0でないなら、$2 L c_n$ は、$tilde(f)(k) = integral_(-infinity)^infinity f upright(e)^(-ii k x) dif x$ の $k = k_n$ での値です。波数の間隔 $Delta k = pi \/ L$ を使うと、$c_n = tilde(f)(k_n) Delta k \/ 2 pi$ なので、級数は $sum tilde(f)(k_n) upright(e)^(ii k_n x) Delta k \/ 2 pi$ という長方形の和です。$L -> infinity$ で $Delta k -> 0$ なので、和は積分 $integral tilde(f)(k) upright(e)^(ii k x) dif k \/ 2 pi$ になり、これが逆変換の式です。

  #strong[(2)]　定義の積分では
  $ integral_0^b upright(e)^(-ii k x) dif x = [upright(e)^(-ii k x) / (-ii k)]_0^b = (1 - upright(e)^(-ii k b)) / (ii k) $
  です。一方、この関数は $|x| < b \/ 2$ の四角い山を右へ $b \/ 2$ ずらしたものなので、変換は
  $ upright(e)^(-ii k b \/ 2) (2 sin (k b \/ 2)) / k = upright(e)^(-ii k b \/ 2) (upright(e)^(ii k b \/ 2) - upright(e)^(-ii k b \/ 2)) / (ii k) = (1 - upright(e)^(-ii k b)) / (ii k) $
  で、一致します。$f$ は実数なので、$tilde(f)(-k) = overline(tilde(f)(k))$ で、大きさは $k$ と $-k$ で同じです。実際、大きさは $|2 sin(k b \/ 2) \/ k|$ で、$k$ の偶関数です。

  四角い山の変換の中央の山は、$sin (k b \/ 2) = 0$ となる $k = plus.minus 2 pi \/ b$ のあいだで、幅は $4 pi \/ b$ です。$b$ を2倍にすると、幅は $1 \/ 2$ 倍になります。

  $x$ での幅 $b$ と、$k$ での幅 $4 pi \/ b$ の積は $4 pi$ で、$b$ によりません。幅が反比例しています（時刻の四角いパルスでも、$t$ と $omega$ で同じことが成り立ちます）。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　「$x$ をかける」性質から
  $ ii (dif) / (dif k) (sqrt(2 pi) upright(e)^(-k^2 \/ 2)) = - ii k sqrt(2 pi) upright(e)^(-k^2 \/ 2) $
  です。一方、$x upright(e)^(-x^2 \/ 2) = -(dif \/ upright(d) x) upright(e)^(-x^2 \/ 2)$ なので、微分の性質（$ii k$ がかかる）から、変換は $-ii k sqrt(2 pi) upright(e)^(-k^2 \/ 2)$ で、一致します。最後に、$cos 3 x = (upright(e)^(3 ii x) + upright(e)^(-3 ii x)) \/ 2$ です。

  $upright(e)^(ii k_0 x)$ をかけると変換が $k_0$ だけずれる性質を、$k_0 = 3$ と $-3$ で使うと、$upright(e)^(-|x|) cos 3 x$ の変換は
  $ 1 / 2 (2 / (1 + (k - 3)^2) + 2 / (1 + (k + 3)^2)) = 1 / (1 + (k - 3)^2) + 1 / (1 + (k + 3)^2) $
  です。
  ]
]

#pagebreak(weak:true)
#answer("out6", [6], kind: [到達テスト], aim: [ガウス積分を導き、積分記号下の微分を条件を確かめて使い、ガウス関数の変換を微分方程式から求めて、幅の反比例関係をのばす性質で説明すること。ガンマ関数とデルタ関数の計算を確かめること。], back: [第7節（ステップ1・2・4〜8、定理「ガウス積分」「ガウス関数のフーリエ変換」、#study-ref("read-13")[解説例「ガンマ関数で積分を求める」]）、第6節（ステップ3・5）、第8節（ステップ6・7、定理「デルタ関数の変数変換」、#study-ref("read-17")[解説例「$delta(x^2 - a^2)$」]）])[
  #strong[(1)]　$I = integral upright(e)^(-x^2) dif x$ とおくと、$I^2 = integral.double upright(e)^(-(x^2 + y^2)) dif A$ で、極座標に直すと
  $ I^2 = integral_0^(2 pi) integral_0^infinity upright(e)^(-r^2) r dif r dif theta = 2 pi [- upright(e)^(-r^2) / 2]_0^infinity = pi $
  です。$I > 0$ なので $I = sqrt(pi)$ です（平面全体の積分は、正方形と円ではさむ極限で確かめられます）。

  #strong[(2)]　被積分関数を $k$ で偏微分したものの大きさは $|x| upright(e)^(-a x^2)$ で、$k$ によらず、積分は有限（$1 \/ a$）です。したがって積分記号下の微分が使えて
  $ (dif tilde(f)) / (dif k) = integral (-ii x) upright(e)^(-a x^2) upright(e)^(-ii k x) dif x $
  です。$-ii x upright(e)^(-a x^2) = (ii \/ 2 a)(dif \/ upright(d) x) upright(e)^(-a x^2)$ と書いて部分積分すると、端の項は0で
  $ (dif tilde(f)) / (dif k) = - ii / (2 a) integral upright(e)^(-a x^2) (-ii k) upright(e)^(-ii k x) dif x = - k / (2 a) tilde(f) $
  です。$tilde(f) upright(e)^(k^2 \/ 4 a)$ を微分すると0なので、$tilde(f)(k) = tilde(f)(0) upright(e)^(-k^2 \/ 4 a) = sqrt(pi \/ a) upright(e)^(-k^2 \/ 4 a)$ です。$upright(e)^(-a x^2)$ を $upright(e)^(-x^2 \/ 2 sigma^2)$ の形に書くと、$x$ での幅は $sigma = 1 \/ sqrt(2 a)$、$k$ での幅は $sqrt(2 a)$ で、積は1です。

  のばす性質で見ると、$upright(e)^(-a x^2)$ は $upright(e)^(-x^2)$ の $x$ を $c x$（$c = sqrt(a)$）にかえたものなので、変換は $(1 \/ c)$ 倍で $k \/ c$ にかわります。

  $x$ で $c$ 分の1に縮むと、$k$ では $c$ 倍に広がるので、幅の積は $a$ によりません。

  #strong[(3)]　$x^(3 \/ 2) = x^(5 \/ 2 - 1)$ なので、積分は $Gamma(5 \/ 2) = (3 \/ 2)(1 \/ 2) sqrt(pi) = 3 sqrt(pi) \/ 4$ です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$g(x) = x^2 - pi^2$ は $x = plus.minus pi$ で0で、$|g'(plus.minus pi)| = 2 pi$ なので
  $ delta(x^2 - pi^2) = (delta(x - pi) + delta(x + pi)) / (2 pi) $
  です。したがって、1つ目の積分は
  $ integral cos x thin delta(x^2 - pi^2) dif x = (cos pi + cos(-pi)) / (2 pi) = -1 / pi $
  です。2つ目の変換は、$upright(e)^(-ii k a) - upright(e)^(ii k a) = -2 ii sin k a$ です。
  ]
]

#pagebreak(weak:true)
#answer("out7", [7], kind: [到達テスト], aim: [値が飛ぶ関数の導関数をデルタ関数で書くこと。畳み込みを積分で求め、畳み込み定理を導いて使うこと。ぼやけを重ねると幅の2乗が足されることを説明すること。], back: [第8節（ステップ3・4、階段関数の定義）、第9節（ステップ1〜3・5、畳み込みの定義、定理「畳み込み定理」）、第6節（ステップ6）])[
  #strong[(1)]　$x = 0$ で値が0から1へ飛ぶので、$e'_2 (x) = delta(x) - 2 theta(x) upright(e)^(-2 x)$ です。

  #strong[(2)]　被積分関数が0でないのは $0 < x' < x$ のときだけなので、$x > 0$ では
  $ (e_2 * e_2)(x) = integral_0^x upright(e)^(-2 x') upright(e)^(-2 (x - x')) dif x' = upright(e)^(-2 x) integral_0^x dif x' = x upright(e)^(-2 x) $
  で、$x < 0$ では0です。まとめて $theta(x) x upright(e)^(-2 x)$ です。

  #strong[(3)]　$f * h$ の変換は $integral upright(e)^(-ii k x) [integral f(x') h(x - x') dif x'] dif x$ です。$integral |f| dif x$ と $integral |h| dif x$ が有限なら、積分の順番を入れかえられます。先に $x$ で積分すると、中の積分は $h$ を $x'$ だけずらした関数の変換 $upright(e)^(-ii k x') tilde(h)(k)$ なので
  $ integral f(x') upright(e)^(-ii k x') tilde(h)(k) dif x' = tilde(f)(k) tilde(h)(k) $
  です。したがって、$e_2 * e_2$ の変換は $1 \/ (2 + ii k)^2$ です。(2) の $x e_2 (x)$ を「$x$ をかける」性質で変換しても $ii (dif \/ upright(d) k)(1 \/ (2 + ii k)) = 1 \/ (2 + ii k)^2$ で、一致します。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　面積1の幅 $sigma$ のガウス関数の変換は $upright(e)^(-sigma^2 k^2 \/ 2)$ です。3回重ねると、畳み込み定理から変換は3つの積 $upright(e)^(-3 sigma^2 k^2 \/ 2)$ で、これは幅 $sqrt(3) sigma$ のガウス関数の変換です。幅は $sqrt(3) sigma approx 1.7 sigma$ で、$3 sigma$ ではありません。変換の世界では、幅の2乗が指数の中で足し算になるからです。
  ]
]

#pagebreak(weak:true)
#answer("out8", [8], kind: [到達テスト], aim: [時間のフーリエ変換の符号の理由を説明すること。応答関数とインパルス応答を求め、数値で読むこと。減衰の速さとスペクトルの幅を結びつけること。一般の力への応答が畳み込みになることと、応答関数とインパルス応答の関係を確かめること。], back: [第10節（ステップ1・3、時間のフーリエ変換の定義、#study-ref("read-20")[解説例「減衰振動のスペクトル」]）、第11節（ステップ2〜6、応答関数とインパルス応答の定義、定理「応答関数とインパルス応答」）])[
  #strong[(1)]　$tilde(f)(omega) = integral f upright(e)^(ii omega t) dif t$、$f(t) = integral tilde(f) upright(e)^(-ii omega t) dif omega \/ 2 pi$ です。振動の複素表示の約束では、角振動数 $omega$ の振動を $upright(e)^(-ii omega t)$ と書くので、戻す式の成分をこの形にそろえます（$x$ の正の向きに進む波 $upright(e)^(ii (k x - omega t))$ で、空間の成分は $upright(e)^(ii k x)$、時間の成分は $upright(e)^(-ii omega t)$）。分ける式は、その共役をかけて積分するので、符号が空間と逆になります。

  #strong[(2)]　運動方程式は $m (x'' + gamma x' + omega_0^2 x) = F$ です。変換すると、$x'$ は $-ii omega tilde(x)$、$x''$ は $-omega^2 tilde(x)$ になるので
  $ chi(omega) = 1 / (m (omega_0^2 - omega^2 - ii gamma omega)) $
  です。$omega_0 = sqrt(50 \/ 0.50) = 10$~rad/s、$gamma = b \/ m = 0.20$~1/s なので
  $ chi(0) = 1 / (m omega_0^2) = 0.020 "m/N", quad |chi(omega_0)| = 1 / (m gamma omega_0) = 1 / (0.50 times 0.20 times 10) "m/N" = 1.0 "m/N" $
  です。

  #strong[(3)]　インパルス応答は $G(t) = theta(t) upright(e)^(-gamma t \/ 2) sin(omega_1 t) \/ (m omega_1)$（$omega_1 = sqrt(omega_0^2 - gamma^2 \/ 4) approx 10.0$~rad/s）で、力積 $J$ の瞬間の力への応答は
  $ x(t) = J G(t) = theta(t) J / (m omega_1) upright(e)^(-0.10 t) sin omega_1 t $
  です（$t$ は s）。振れ幅の最初の大きさは $J \/ (m omega_1) = 0.010 \/ (0.50 times 10.0) "m" = 2.0 times 10^(-3) "m"$ です。$t < 0$ で $x = 0$ なのは、力を加える前に、おもりが動き出すことはないからです（原因より前に、結果は起こりません）。

  #strong[(4)]　(3) の変位の変換は $J chi(omega)$ です。実際の振動には正と負の角振動数の成分があるので、正の側の山の近くで考えます。$gamma \/ omega_0 = 0.020$ と小さいため、確認問題11.2の近似を使うと、$|tilde(x)|^2=J^2 |chi|^2$ の高さが半分になるのは $omega approx omega_0 plus.minus gamma \/ 2$ です。2点の間隔は約 $0.20$~rad/s です。Q値は $omega_0 \/ gamma = 10 \/ 0.20 = 50$ です。振れ幅は $upright(e)^(-0.10 t)$ で、およそ10秒で $1 \/ upright(e)$ になります。長く鳴り続けるほど（$gamma$ が小さいほど）、スペクトルの山は細く、角振動数がはっきり決まります。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(5)]　力は $F(t) = integral F(t') delta(t - t') dif t'$ と書けて、時刻 $t'$ の、力積 $F(t') dif t'$ の瞬間の力の積み重ねです。系の性質は時刻によらないので、それぞれへの応答は $G$ を $t'$ だけ遅らせた $F(t') dif t' thin G(t - t')$ で、線形なので足し合わせると
  $ x(t) = integral G(t - t') F(t') dif t' = (G * F)(t) $
  です。次に、$F(t) = delta(t)$ なら $tilde(F) = 1$ なので、$tilde(x) = chi tilde(F) = chi$ です。一方、このときの応答 $x$ は、定義からインパルス応答 $G$ です。

  したがって、$G$ のフーリエ変換は $chi$ に等しくなります。
  ]
]
