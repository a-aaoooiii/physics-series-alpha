#import "/template/physics.typ": *

#chapter(kind: "back", title: [到達テスト])



#exercise("out1", [1], kind: [到達テスト])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$f(x) = 1 \/ x$ を $x = 2$ のまわりで1次の近似にし、$1 \/ 2.1$ の近似値を求めなさい。また、区間 $2 <= x <= 2.1$ での $|f''(x)|$ のいちばん大きな値を使って、近似のずれの上限を求めなさい。],
    [(2)　1次の近似のずれ $f(a + h) - f(a) - f'(a) h$ を $h$ で割ったものが、$h -> 0$ で0に近づく理由を、導関数の定義を使って説明しなさい。],
    [(3)　振り子の周期 $T$ と糸の長さ $ell$ を測り、$g = 4 pi^2 ell \/ T^2$ から重力の加速度を求めます。$ell$ を本当の値の 1.005 倍に、$T$ を本当の値の 0.998 倍に測ってしまいました。求めた $g$ は、本当の値からおよそ#box[#set text(cjk-latin-spacing: none);何%]ずれますか。],
  )
]

#exercise("out2", [2], kind: [到達テスト])[
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　自然対数の定義 $ln x = integral_1^x dif t \/ t$ から、$a, b > 0$ について $ln (a b) = ln a + ln b$ を導きなさい。],
    [(2)　指数関数 $y = upright(e)^x$ が自然対数の逆関数であることを使って、指数法則 $upright(e)^a upright(e)^b = upright(e)^(a + b)$ と、$(upright(e)^x)' = upright(e)^x$ を導きなさい。],
    [(3)　$n ln (1 + 1 \/ n)$ が $n -> infinity$ で1に近づくことを、$ln x$ の $x = 1$ での導関数を使って説明しなさい。また、このことから $(1 + 1 \/ n)^n -> upright(e)$ を導きなさい。],
    [(4)　ある放射性の原子核の数 $N(t)$ は、$dif N \/ upright(d) t = -lambda N$（$lambda > 0$ は定数）にしたがって減ります。$N(t) = N(0) upright(e)^(-lambda t)$ に限られることを示しなさい。また、12 日で数がはじめの $1 \/ 8$ になったとき、半減期と $lambda$ を求めなさい（$ln 2 = 0.693$ とする）。],
  )
]

#exercise("out3", [3], kind: [到達テスト])[
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　半径1の円で、中心角 $h$（$0 < h < pi \/ 2$、弧度法）のおうぎ形の面積と、それをはさむ2つの三角形の面積を比べて、$sin h < h < tan h$ を示しなさい。このことから、$(sin h) \/ h -> 1$（$h -> 0$）を導きなさい。],
    [(2)　加法定理と、2つの極限 $(sin h) \/ h -> 1$、$(1 - cos h) \/ h -> 0$ を使って、$(sin x)' = cos x$ を導きなさい。],
    [(3)　$y = arctan x$ の導関数を、逆関数の微分の考え方で求めなさい。また、$integral_0^1 dif x \/ (1 + x^2)$ を求めなさい。],
    [(4)　ばねにつながれた物体（ばね定数 $k$、質量 $m$）を $x = A$（$A>0$）から静かに離すと、位置 $x$ での速さは $omega sqrt(A^2 - x^2)$（$omega = sqrt(k \/ m)$）です。物体が正の向きに動くとき、$x = 0$ から $A \/ 2$ までと、$A \/ 2$ から $A$ までにかかる時間を、積分で求めなさい。2つの時間が違う理由も答えなさい。],
  )
]

#exercise("out4", [4], kind: [到達テスト])[
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　多項式 $p(x) = sum_(j=0)^n c_j (x - a)^j$ について、$p^((k))(a) = k! c_k$（$0 <= k <= n$）を示しなさい。また、$p^((k))(a) = f^((k))(a)$ となる係数が $c_k = f^((k))(a) \/ k!$ であることを導きなさい。],
    [(2)　$R_2 = f(x) - f(a) - f'(a)(x - a) - f''(a)(x - a)^2 \/ 2$ とします。$f$ は $a$ と $x$ の間で両端を含め3階まで連続に微分できるとし、微積分の基本定理と部分積分を2回使って、$R_2 = integral_a^x ((x - s)^2 \/ 2) f'''(s) dif s$ を示しなさい。],
    [(3)　$ln (1 + x)$ を $x = 0$ のまわりで2次まで展開して、$ln 1.1$ の近似値を求めなさい。テイラーの定理の剰余の式を使って、誤差の上限も求めなさい。],
    [(4)　直線上を動く物体のポテンシャルエネルギーが $U(x) = 1 \/ x^2 - 2 \/ x$（$x > 0$、$U$ は J、$x$ は m）です。$U$ がいちばん小さくなる位置 $a$ を求め、$U$ を $x = a$ のまわりで2次まで展開しなさい。$x = a$ の近くの力がばねの力と同じ形になることを示し、ばね定数にあたる値を求めなさい。],
  )
]

#exercise("out5", [5], kind: [到達テスト])[
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　等比級数 $sum_(k=0)^infinity r^k$ の部分和 $S_n = 1 + r + dots.c + r^n$ を求め（$r != 1$）、$|r| < 1$ なら和が $1 \/ (1 - r)$ になることを示しなさい。$|r| >= 1$ のときに収束しない理由も答えなさい。],
    [(2)　項 $1 \/ k$ は0に近づくのに、級数 $sum_(k=1)^infinity 1 \/ k$ が発散する理由を説明しなさい。],
    [(3)　項が正の級数で、$a_(k + 1) \/ a_k$ が1より小さい値 $L$ に近づくなら収束する理由を、等比級数と比べて説明しなさい。また、次のべき級数の収束半径を求めなさい。\ (a)~$sum_(k=1)^infinity x^k \/ k$　(b)~$sum_(k=0)^infinity x^k \/ k!$　(c)~$sum_(k=0)^infinity 2^k x^k$],
    [(4)　$upright(e)^x$ のテイラー級数で、$sum_(k=0)^infinity 1 \/ k! = upright(e)$ となることを、剰余が0に近づくことから示しなさい（$upright(e) < 3$ を使ってよい）。剰余の上限が 0.0005 より小さくなるのは、何次まで足したときからですか。],
  )
]

#exercise("out6", [6], kind: [到達テスト])[
  $z = 1 + sqrt(3) ii$、$w = 1 - ii$ とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$z w$、$z \/ w$、$overline(z)$、$|z|$ を求めなさい。また、$z$、$w$、$overline(z)$ を複素平面に描きなさい。],
    [(2)　$z$ と $w$ を極形式で表しなさい（偏角は主値）。極形式の2つの複素数をかけると、絶対値は積に、偏角は和になることを加法定理で示し、$z w$ の絶対値と偏角を求めて、(1) の $z w$ の絶対値と一致することを確かめなさい。],
    [(3)　$z^6$ を求めなさい。また、$u^4 = -16$ となる $u$ を、すべて $x + ii y$ の形で求めなさい。],
    [(4)　点 $(sqrt(3), 1)$ を、原点のまわりに $120 degree$ だけ反時計回りに回した点の座標を、複素数のかけ算で求めなさい。],
  )
]

#exercise("out7", [7], kind: [到達テスト])[
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$upright(e)^x$ の級数 $sum_(k=0)^infinity x^k \/ k!$ に $x = ii theta$ を入れ、$ii$ のべきが $ii, -1, -ii, 1$ をくり返すことを使って、オイラーの公式を導きなさい（級数が収束することは認めてよい）。また、$upright(e)^(ii theta)$ が複素平面のどんな点を表すかを答えなさい。],
    [(2)　$cos theta = (upright(e)^(ii theta) + upright(e)^(-ii theta)) \/ 2$ を使って、$cos^3 theta$ を $cos 3 theta$ と $cos theta$ で表しなさい。],
    [(3)　$x(t) = upright(e)^(-t) cos 2 t$ が $x'' + 2 x' + 5 x = 0$ を満たすことを、$z(t) = upright(e)^((-1 + 2 ii) t)$ の微分を使って示しなさい。],
    [(4)　双曲線関数の定義から、$cosh^2 x - sinh^2 x = 1$ と $(cosh x)' = sinh x$ を示しなさい。また、$sinh x = 3 \/ 4$ となる実数 $x$ を求めなさい。],
  )
]

#exercise("out8", [8], kind: [到達テスト])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$sin x$、$upright(e)^x$、$(1 + x)^r$ を、$x = 0$ のまわりで2次まで展開しなさい。係数は、導関数から求めなさい。],
    [(2)　長さ $ell$ の糸の先に質量 $m$ のおもりをつけた振り子の運動方程式は、糸が鉛直とつくる角を $theta$（弧度法）として $m ell theta'' = -m g sin theta$ です。これを小角近似で単振動の式にし、周期を $ell$ と $g$ で表しなさい。周期が 2.0 s になる糸の長さを求めなさい（$g = 9.8 space "m/s"^2$）。],
    [(3)　(2) の振り子で、振れ角が 0.3 rad のとき、$m g sin theta$ を $m g theta$ で置きかえたずれは、およそ#box[#set text(cjk-latin-spacing: none);何%]ですか。展開の次の項を使って見積もりなさい。],
    [(4)　(2) の振り子の周期 $T$ が $m$、$ell$、$g$ だけで決まるとして、次元解析で $T$ を表しなさい（次元をもたない数 $C$ は残してよい）。また、ある人が書いた $T = 2 pi sqrt(g \/ ell)$ が誤りであることを、次元を調べて示しなさい。],
    [(5)　テニスボール（半径 3.3 cm、質量 58 g）を 50 m/s で打ちました。空気の抵抗の大きさを $rho r^2 v^2$（$rho approx 1.2 space "kg/m"^3$）として、重力と桁を比べ、このボールの運動で空気の抵抗を無視してよいかを答えなさい。],
  )
]

#chapter(kind: "back", title: [記号と言葉])

#part[第1〜3節　近似と関数]
#glossary(
  ([1次の近似], [$f(a + h) approx f(a) + f'(a) h$。グラフを点 $a$ での接線で置きかえる近似], [第1節]),
  ([1次の近似のずれ], [$a$ と $a + h$ のあいだで $|f''| <= M$ なら、$|f(a + h) - f(a) - f'(a) h| <= (M \/ 2) h^2$], [第1節]),
  ([相対的な変化 $Delta y \/ y$], [もとの値に対する変化の割合。$y = C x^r$ なら $Delta y \/ y approx r Delta x \/ x$], [第1節]),
  ([自然対数 $ln x$], [$integral_1^x dif t \/ t$（$x > 0$）。$ln (a b) = ln a + ln b$、$(ln x)' = 1 \/ x$], [第2節]),
  ([ネイピア数 $upright(e)$], [$ln x = 1$ となる数（$2.71828 dots$）。$(1 + 1 \/ n)^n$ の $n -> infinity$ での極限], [第2節]),
  ([指数関数 $upright(e)^x$（$exp x$）], [自然対数の逆関数。$upright(e)^a upright(e)^b = upright(e)^(a + b)$、$(upright(e)^x)' = upright(e)^x$], [第2節]),
  ([$a^x$（$a > 0$）], [$upright(e)^(x ln a)$ で定める。$(a^x)' = a^x ln a$], [第2節]),
  ([三角関数の微分], [$(sin x)' = cos x$、$(cos x)' = -sin x$、$(tan x)' = 1 \/ cos^2 x$（$x$ は弧度法）], [第3節]),
  ([逆三角関数 $arcsin$、$arctan$], [$sin x = y$（$-pi \/ 2 <= x <= pi \/ 2$）となる $x$ が $arcsin y$、$tan x = y$（$-pi \/ 2 < x < pi \/ 2$）となる $x$ が $arctan y$。$(arcsin x)' = 1 \/ sqrt(1 - x^2)$、$(arctan x)' = 1 \/ (1 + x^2)$], [第3節]),
)
#pagebreak(weak:true)
#part[第4〜6節　展開・級数と複素数]
#glossary(
  ([$f^((n))$], [$f$ を $n$ 回微分したもの（$f^((0)) = f$、$f^((2)) = f''$）], [第4節]),
  ([テイラー展開], [$f(a) + f'(a)(x - a) + dots.c + f^((n))(a) (x - a)^n \/ n!$ で近似すること。この多項式が $n$ 次のテイラー多項式], [第4節]),
  ([剰余 $R_n$（テイラーの定理）], [$R_n = integral_a^x (x - s)^n f^((n + 1))(s) \/ n! dif s$。$a$ と $x$ のあいだで $|f^((n + 1))| <= M$ なら $|R_n| <= M |x - a|^(n + 1) \/ (n + 1)!$], [第4節]),
  ([級数、部分和、収束、発散], [はじめの $n + 1$ 項の和 $S_n$ がある値に近づくとき、級数は収束し、その値を和と呼ぶ。近づく値がなければ発散], [第5節]),
  ([等比級数], [$sum r^k = 1 \/ (1 - r)$（$|r| < 1$）。$|r| >= 1$ では発散する], [第5節]),
  ([比の判定], [項が正の級数で $a_(k + 1) \/ a_k -> L$ のとき、$L < 1$ なら収束、$L > 1$ なら発散], [第5節]),
  ([べき級数、収束半径 $R$], [$sum c_k x^k$ の形の級数。$|x| < R$ で収束し、$|x| > R$ で発散するときの $R$], [第5節]),
  ([テイラー級数], [テイラー多項式の次数を限りなく大きくしたべき級数。剰余が0に近づくとき、もとの関数に一致する], [第5節]),
  ([複素数 $z = x + ii y$], [$ii^2 = -1$ となる $ii$ と実数 $x$、$y$ で書ける数。$x$ が実部 $op("Re") z$、$y$ が虚部 $op("Im") z$], [第6節]),
  ([複素平面], [$z = x + ii y$ を点 $(x, y)$ で表した平面。横軸が実軸、縦軸が虚軸], [第6節]),
  ([共役 $overline(z)$、絶対値 $|z|$], [$overline(z) = x - ii y$（実軸について折り返した点）。$|z| = sqrt(x^2 + y^2)$（原点からの距離）], [第6節]),
  ([極形式、偏角 $arg z$], [$z = r (cos theta + ii sin theta)$（$r = |z|$）。$theta$ が偏角で、$-pi < theta <= pi$ にとったものが主値 $op("Arg") z$], [第6節]),
  ([ド・モアブルの定理], [$(cos theta + ii sin theta)^n = cos n theta + ii sin n theta$（$n$ は整数）], [第6節]),
)
#pagebreak(weak:true)
#part[第7〜8節　振動と物理の近似]
#glossary(
  ([オイラーの公式], [$upright(e)^(ii theta) = cos theta + ii sin theta$。$upright(e)^(ii theta)$ は単位円の上の、偏角 $theta$ の点], [第7節]),
  ([複素指数関数 $upright(e)^z$], [$z = x + ii y$ に対して $upright(e)^x (cos y + ii sin y)$。$(upright(e)^(lambda t))' = lambda upright(e)^(lambda t)$（$lambda$ は複素数の定数）], [第7節]),
  ([双曲線関数 $cosh$、$sinh$、$tanh$], [$cosh x = (upright(e)^x + upright(e)^(-x)) \/ 2$、$sinh x = (upright(e)^x - upright(e)^(-x)) \/ 2$、$tanh x = sinh x \/ cosh x$。$cosh^2 x - sinh^2 x = 1$], [第7節]),
  ([$cos z$、$sin z$（複素数の $z$）], [$cos z = (upright(e)^(ii z) + upright(e)^(-ii z)) \/ 2$、$sin z = (upright(e)^(ii z) - upright(e)^(-ii z)) \/ (2 ii)$。$cos (ii x) = cosh x$], [第7節]),
  ([$op("arsinh")$], [$sinh$ の逆関数。$op("arsinh") y = ln (y + sqrt(y^2 + 1))$、導関数は $1 \/ sqrt(1 + y^2)$], [第7節]),
  ([小角近似], [角 $theta$（弧度法）の大きさが1よりずっと小さいとき、$sin theta approx theta$、$cos theta approx 1 - theta^2 \/ 2$、$tan theta approx theta$ とする近似], [第8節]),
  ([次元 $[q]$], [物理量 $q$ が、長さ $"L"$・質量 $"M"$・時間 $"T"$ を何乗した組み合わせか。例：$[F] = "M" "L" "T"^(-2)$], [第8節]),
  ([次元解析], [式の両辺の次元がそろうことを使って、物理量の関係の形を見抜き、式の誤りを見つける方法], [第8節]),
  ([桁の見積もり、$A tilde B$], [大まかな値を組み合わせて、量が10の何乗かを決めること。$A tilde B$ は「$A$ と $B$ の桁が同じ」], [第8節]),
)
