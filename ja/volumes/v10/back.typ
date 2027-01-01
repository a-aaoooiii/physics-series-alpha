#import "/template/physics.typ": *

#chapter(kind: "back", title: [到達テスト])



#exercise("out1", [1], kind: [到達テスト])[
  周期 $2 pi$ の関数 $f$ が、$|x| < pi \/ 2$ で1、$pi \/ 2 <= |x| <= pi$ で0です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$f$ は偶関数ですか、奇関数ですか。それをもとに、計算しなくても0になるフーリエ係数を答えなさい。],
    [(2)　フーリエ係数を求め、フーリエ級数を書きなさい。],
    [(3)　級数の $x = pi \/ 2$ での値を求め、フーリエ級数の収束の定理と合っていることを確かめなさい。],
    [(4)　パーセバルの等式を使って、$f^2$ の1周期の平均のうち、定数の項と $n = 1$ の部品が、それぞれ#box[#set text(cjk-latin-spacing: none);何%]を占めるかを答えなさい。また、$1 + 1 \/ 3^2 + 1 \/ 5^2 + dots.c$ の値を求めなさい。],
    [(5)　部分和が $x = pi \/ 2$ の近くでどうなるかを、飛び出しのおよその大きさも含めて説明しなさい。項を増やすと、飛び出しはどうなりますか。],
  )
]

#exercise("out2", [2], kind: [到達テスト])[
  $f(x) = 2 cos 2 x + sin 3 x$ を考えます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$f$ の周期（いちばん短いもの）を求めなさい。],
    [(2)　$integral_(-pi)^pi cos 2 x sin 3 x dif x = 0$ と $integral_(-pi)^pi cos^2 2 x dif x = pi$ を、積を和に直す式で示しなさい。],
    [(3)　$f$ を $upright(e)^(ii n x)$ の和で書き、0でない複素フーリエ係数 $c_n$ をすべて答えなさい。それらから、$a_2$ と $b_3$ を求めなさい。],
    [(4)　微分すると係数に $ii n$ がかかることを使って、$f'$ の複素フーリエ係数を求め、$f$ を直接微分した結果と一致することを確かめなさい。],
  )
]

#exercise("out3", [3], kind: [到達テスト])[
  両端を固定した長さ $L$ の弦が、$L \/ 4 < x < 3 L \/ 4$ で高さ $h$、それ以外で0の形に、一瞬だけなっているとします（角のある形のままで考えます）。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$sin$ だけの級数 $sum b_n sin(n pi x \/ L)$ の係数 $b_n$ を求め、$b_1$、$b_2$、$b_3$ を答えなさい。偶数の $n$ で $b_n = 0$ になる理由を、形の対称性で説明しなさい。],
    [(2)　1つの部品 $alpha sin(pi x \/ L)$ で、2乗の誤差 $integral_0^L (f - alpha sin(pi x \/ L))^2 dif x$ をいちばん小さくする $alpha$ を求め、$b_1$ と比べなさい。],
    [(3)　$b_n$ は $n$ が大きいとき、どのように小さくなりますか。中央をつまんだ三角形の弦（係数が $1 \/ n^2$ のように小さくなる）と比べ、その違いを形のなめらかさで説明しなさい。],
  )
]

#exercise("out4", [4], kind: [到達テスト])[
  輪のように並んだ $N = 4$ 個の点の値 $(u_0, u_1, u_2, u_3) = (0, 1, 0, -1)$ を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　離散フーリエ変換 $U_0$、…、$U_3$ を求めなさい。],
    [(2)　$U_3 = overline(U_1)$ を確かめ、戻す式を使って、もとの並びが $sin(pi n \/ 2)$ であることを示しなさい。],
    [(3)　この4つの点の上では、$sin(pi n \/ 2)$ と $sin(5 pi n \/ 2)$ が区別できないことを確かめ、その理由を説明しなさい。],
  )
]

#exercise("out5", [5], kind: [到達テスト])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　周期 $2 L$ の複素フーリエ級数から出発して、$L -> infinity$ でフーリエ変換と逆変換の式が出てくることを説明しなさい。],
    [(2)　$b > 0$ とします。$0 < x < b$ で1、ほかで0の関数のフーリエ変換を、定義の積分で求めなさい。また、$|x| < b \/ 2$ で1の四角い山の変換 $2 sin(k b \/ 2) \/ k$ と、平行移動の性質から同じ結果を出しなさい。その変換の大きさが $k$ の偶関数になる理由を答えなさい。さらに、$b$ を2倍にすると、四角い山の変換の、$k = 0$ のまわりの中央の山の幅（両側で最初に0になる点のあいだ）は何倍になりますか。],
    [(3)　$upright(e)^(-x^2 \/ 2)$ の変換が $sqrt(2 pi) upright(e)^(-k^2 \/ 2)$ であることを使って、$x upright(e)^(-x^2 \/ 2)$ の変換を、「$x$ をかける」性質と、「$x upright(e)^(-x^2 \/ 2)$ は $upright(e)^(-x^2 \/ 2)$ の導関数の $-1$ 倍」であることの、2通りで求めなさい。また、$upright(e)^(-|x|)$ の変換が $2 \/ (1 + k^2)$ であることを使って、$upright(e)^(-|x|) cos 3 x$ の変換を求めなさい。],
  )
]

#exercise("out6", [6], kind: [到達テスト])[
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$integral_(-infinity)^infinity upright(e)^(-x^2) dif x = sqrt(pi)$ を、平面の重積分に直して示しなさい。],
    [(2)　$a > 0$ とします。$tilde(f)(k) = integral upright(e)^(-a x^2) upright(e)^(-ii k x) dif x$ を $k$ で微分して $dif tilde(f) \/ upright(d) k = -(k \/ 2 a) tilde(f)$ を示し、$tilde(f)(k)$ を求めなさい。積分記号の中で微分してよい理由も答えなさい。また、$x$ での幅と $k$ での幅の積が $a$ によらないことを、「のばす」性質（$f(c x)$ の変換）を使って説明しなさい。],
    [(3)　ガンマ関数を使って、$integral_0^infinity x^(3 \/ 2) upright(e)^(-x) dif x$ を求めなさい。],
    [(4)　$integral_(-infinity)^infinity cos x thin delta(x^2 - pi^2) dif x$ と、$delta(x - a) - delta(x + a)$ のフーリエ変換を求めなさい。],
  )
]

#exercise("out7", [7], kind: [到達テスト])[
  $e_2(x) = theta(x) upright(e)^(-2 x)$（$x > 0$ で $upright(e)^(-2 x)$、$x < 0$ で0）とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$e_2$ の導関数を、デルタ関数を使って書きなさい。],
    [(2)　$e_2 * e_2$ を定義の積分で求めなさい。],
    [(3)　畳み込みのフーリエ変換が変換の積になること（畳み込み定理）を、積分の順番を入れかえて示しなさい。それと、$e_2$ の変換が $1 \/ (2 + ii k)$ であることを使って、(2) の結果の変換を求めなさい。],
    [(4)　幅 $sigma$ の同じガウス関数のぼやけを3回重ねると、全体の幅はいくらになりますか。畳み込み定理を使って理由を説明しなさい。],
  )
]

#exercise("out8", [8], kind: [到達テスト])[
  質量 $m = 0.50$~kg のおもりが、ばね定数 50 N/m のばねにつながれ、速さに比例する抵抗力 $-b x'$（$b = 0.10$~kg/s）を受けます。外から力 $F(t)$ を加えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　時間のフーリエ変換と逆変換の式を書き、空間のフーリエ変換と指数の符号が逆になる理由を説明しなさい。],
    [(2)　応答関数 $chi(omega)$ を導き、$chi(0)$ と $|chi(omega_0)|$（$omega_0$ は、抵抗がないときの角振動数）を数値で求めなさい。],
    [(3)　つり合いの位置で静止していたおもりに、時刻0に力積 $J = 0.010$~N·s の瞬間の力を加えたときの変位 $x(t)$ を求め、振れ幅の最初の大きさを答えなさい。$t < 0$ で $x = 0$ であることの意味を説明しなさい。],
    [(4)　抵抗が弱いときの近似で、(3) の $|tilde(x)(omega)|^2$ の正の側の山について、高さが半分になる2点の間隔（rad/s）とQ値を求め、振動が鳴り続ける時間との関係を説明しなさい。],
    [(5)　一般の力 $F(t)$ への応答が $x = G * F$ になることを、力を瞬間の力の積み重ねと見て説明しなさい。また、応答関数がインパルス応答のフーリエ変換であることを、$F(t) = delta(t)$ を入れて説明しなさい。],
  )
]

#chapter(kind: "back", title: [記号と言葉])

#glossary(
  ([周期関数], [すべての $x$ で $f(x + P) = f(x)$ となる正の数 $P$（周期）がある関数。ふつう、いちばん短い $P$ を周期と呼ぶ], [第1節]),
  ([三角関数の直交関係], [$-pi <= x <= pi$ で、正の整数 $m$、$n$ について $chevron.l cos m x, cos n x chevron.r = chevron.l sin m x, sin n x chevron.r = pi delta_(m n)$、$chevron.l sin m x, cos n x chevron.r = 0$], [第1節]),
  ([フーリエ係数 $a_n$、$b_n$], [$a_n = (1 \/ L) integral_(-L)^L f cos(n pi x \/ L) dif x$、$b_n$ は $sin$ で同じ。$a_0 \/ 2$ は1周期の平均], [第2節]),
  ([フーリエ級数], [$a_0 \/ 2 + sum (a_n cos(n pi x \/ L) + b_n sin(n pi x \/ L))$。区分的になめらかなら、連続な点で $f$、値が飛ぶ点で左右の平均に収束], [第2節]),
  ([区分的になめらか], [1周期の中で、有限個の点を除いてなめらか（微分でき、導関数が連続）で、除いた点でも $f$ と導関数が左右から有限の値に近づくこと], [第2節]),
  ([波数 $k$], [長さ1あたりに波の中身（位相）が進む量。$k = 2 pi \/ lambda$、単位は rad/m], [第2節]),
  ([複素フーリエ級数 $c_n$], [$f = sum c_n upright(e)^(ii k_n x)$、$c_n = (1 \/ 2 L) integral f upright(e)^(-ii k_n x) dif x$（$k_n = n pi \/ L$）。$n >= 1$ で $c_n = (a_n - ii b_n) \/ 2$、$c_(-n) = (a_n + ii b_n) \/ 2$], [第3節]),
  ([離散フーリエ変換 $U_j$], [$U_j = sum_n u_n upright(e)^(-2 pi ii j n \/ N)$、$u_n = (1 \/ N) sum_j U_j upright(e)^(2 pi ii j n \/ N)$], [第3節]),
  ([2乗の誤差 $E_N$], [部分和 $S_N$ と $f$ の差の大きさの2乗 $integral (f - S_N)^2 dif x$。$n <= N$ の部品の和のうちで、これをいちばん小さくするのが $S_N$], [第4節]),
  ([パーセバルの等式], [$(1 \/ L) integral_(-L)^L f^2 dif x = a_0^2 \/ 2 + sum (a_n^2 + b_n^2)$。2乗の平均は部品ごとの和], [第4節]),
  ([ギブス現象], [値が飛ぶ点の近くで、部分和が飛びの約9%だけ飛び出し、項を増やしても高さが小さくならないこと], [第4節]),
  ([フーリエ変換 $tilde(f)(k)$], [$tilde(f)(k) = integral f upright(e)^(-ii k x) dif x$。逆変換は $f = integral tilde(f) upright(e)^(ii k x) dif k \/ 2 pi$], [第5節]),
  ([フーリエ変換の性質], [変換は、$f(x - x_0)$ で $upright(e)^(-ii k x_0) tilde(f)$、$upright(e)^(ii k_0 x) f$ で $tilde(f)(k - k_0)$、$f(c x)$ で $tilde(f)(k \/ c) \/ abs(c)$、$f'$ で $ii k tilde(f)$、$x f$ で $ii dif tilde(f) \/ upright(d) k$], [第6節]),
  ([積分記号下の微分], [$dif \/ upright(d) k integral g dif x = integral partial g \/ partial k dif x$。$|partial g \/ partial k|$ を、$k$ によらない積分できる関数でおさえられれば使える], [第6節]),
  ([ガウス積分], [$integral_(-infinity)^infinity upright(e)^(-a x^2) dif x = sqrt(pi \/ a)$（$a > 0$）], [第7節]),
  ([幅の反比例関係], [$x$ での幅と $k$ での幅の積が、縮めてものばしても変わらないこと。$upright(e)^(-x^2 \/ 2 sigma^2)$ では $sigma times (1 \/ sigma) = 1$], [第7節]),
  ([ガンマ関数 $Gamma(s)$], [$Gamma(s) = integral_0^infinity x^(s - 1) upright(e)^(-x) dif x$。$Gamma(n + 1) = n!$、$Gamma(1 \/ 2) = sqrt(pi)$], [第7節]),
  ([デルタ関数 $delta(x)$], [$integral f(x) delta(x - a) dif x = f(a)$ となる、面積1の細く高い山の極限。単位は $1 \/ (x "の単位")$], [第8節]),
  ([階段関数 $theta(x)$], [$x > 0$ で1、$x < 0$ で0。導関数は $delta(x)$], [第8節]),
  ([デルタ関数の変数変換], [$delta(g(x)) = sum delta(x - x_i) \/ abs(g'(x_i))$（$x_i$ は $g$ が0になる点で、$g'(x_i) != 0$）], [第8節]),
  ([畳み込み $f * h$], [$(f * h)(x) = integral f(x') h(x - x') dif x'$。点の応答 $h$ を、入力 $f$ の各点について重ね合わせたもの], [第9節]),
  ([畳み込み定理], [$f * h$ の変換は $tilde(f) tilde(h)$。積 $f h$ の変換は $(1 \/ 2 pi) tilde(f) * tilde(h)$], [第9節]),
  ([時間のフーリエ変換], [$tilde(f)(omega) = integral f upright(e)^(ii omega t) dif t$、$f = integral tilde(f) upright(e)^(-ii omega t) dif omega \/ 2 pi$。成分を振動の約束 $upright(e)^(-ii omega t)$ にそろえる], [第10節]),
  ([スペクトル], [$|tilde(f)(omega)|^2$。エネルギーの角振動数ごとの分布], [第10節]),
  ([応答関数 $chi(omega)$], [線形な系で $tilde(x)(omega) = chi(omega) tilde(F)(omega)$ となる倍率。振動子では $1 \/ (m (omega_0^2 - omega^2 - ii gamma omega))$], [第11節]),
  ([インパルス応答 $G(t)$], [止まっていた系に $delta(t)$ の力を加えたときの応答。$x = G * F$、$chi = tilde(G)$、$t < 0$ で0], [第11節]),
)
