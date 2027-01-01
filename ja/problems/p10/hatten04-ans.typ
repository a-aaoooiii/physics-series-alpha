#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：へこみ y(x)（平均のへこみ P/(2LK) を1とする。下向き）。κL = 0.5（青）と κL = 3（橙の破線）
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.55 // L = 1 の長さ
  let sy = 0.8
  let st = (paint: c.sub, thickness: 0.5pt)
  let y(x, z) = {
    let r = calc.rem(calc.abs(x) + 1, 2) - 1
    z * calc.cosh(z * (1 - calc.abs(r))) / calc.sinh(z)
  }
  line((-2.9 * sx, 0), (3.05 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0.35), (0, -3.55 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.05 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0.08, -3.55 * sy - 0.02), anchor: "west", lab(size: 8pt, fill: c.sub)[$y$])
  for (k, tx) in ((-2, [$-2 L$]), (-1, [$-L$]), (1, [$L$]), (2, [$2 L$])) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, 0.12), anchor: "south", lab(size: 8pt, fill: c.sub, tx))
  }
  line((-2.8 * sx, -sy), (2.8 * sx, -sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  content((-2.85 * sx, -sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$P \/ (2 L K)$])
  curve(x => (x * sx, -y(x, 3.0) * sy), -2.8, 2.8, n: 280, stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  curve(x => (x * sx, -y(x, 0.5) * sy), -2.8, 2.8, n: 280, stroke: (paint: c.blue, thickness: 1.5pt))
  line((0.2 * sx, -y(0.2, 3.0) * sy), (0.62 * sx, -2.55 * sy), stroke: (paint: c.sub, thickness: 0.4pt))
  content((0.65 * sx, -2.55 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$kappa L = 3$])
  line((-0.85 * sx, -y(0.85, 0.5) * sy), (-0.95 * sx, -1.75 * sy), stroke: (paint: c.sub, thickness: 0.4pt))
  content((-0.95 * sx, -1.8 * sy), anchor: "north", lab(size: 8pt, fill: c.blue)[$kappa L = 0.5$])
})

#solution([4], level: "hatten", title: [等間隔に押された弦：2通りの足し算], aim: [同じ量を、点の応答の写しの和と、波数の成分の和の2通りで計算すること。2つが等しいことから、級数の値と、長方形の和の誤差を読みとること。], fuda: "10-3, 10-5, 10-7, 10-8", back: [第5節の「両側に減っていく指数関数の山」の変換と写しの考え方、第3節の複素フーリエ級数、第8節のデルタ関数、第7節のガウス関数の変換])[
  #plan[
    つり合いの式は線形なので、たくさんの点を押したときのへこみは、1点を押したときのへこみを足したものです。写しの和は等比級数になります。いっぽう、全体は周期 $2 L$ でくり返すので、フーリエ級数にも分けられます。微分がかけ算になるので、係数はすぐ決まります。

    (3) は、(1) で見たことを、一般の $f$ で行います。写しを足した周期関数の係数は、もとの $f$ の変換の、とびとびの波数での値になります。長方形の和の誤差は、波数の和のうち、$k = 0$ 以外の項です。
  ]
  #solve[
    #strong[(1)]　つり合いの式に $p = P delta(x)$ を入れて、両辺をフーリエ変換します。$y''_1$ の変換は $-k^2 tilde(y)_1$、$delta(x)$ の変換は1なので
    $ -S k^2 tilde(y)_1 - K tilde(y)_1 + P = 0, quad tilde(y)_1 (k) = P / (S k^2 + K) = P / S dot 1 / (k^2 + kappa^2) $
    です（$K = S kappa^2$ を使いました）。$upright(e)^(-kappa abs(x))$ の変換が $2 kappa \/ (kappa^2 + k^2)$ であることと比べると、係数を合わせるだけで逆変換が決まります。
    $ y_1 (x) = P / (2 S kappa) upright(e)^(-kappa abs(x)) $
    へこみは、押した点から $1 \/ kappa$ くらいの距離まで広がります。

    #strong[写しの和]。つり合いの式は線形なので、$x = 2 L m$ の力によるへこみ $y_1 (x - 2 L m)$ を、すべての $m$ について足します。
    $ y(x) = sum_(m = -infinity)^infinity y_1 (x - 2 L m) = P / (2 S kappa) sum_(m = -infinity)^infinity upright(e)^(-kappa abs(x - 2 L m)) $

    $x = 0$ では、$m = 0$ の項が1、$plus.minus m$ の項が $upright(e)^(-2 kappa L m)$ ずつです。公比 $r = upright(e)^(-2 kappa L)$ の等比級数なので
    $ y(0) = P / (2 S kappa) (1 + 2 sum_(m = 1)^infinity r^m) = P / (2 S kappa) (1 + (2 r) / (1 - r)) = P / (2 S kappa) dot (1 + r) / (1 - r) $
    です。分子と分母に $upright(e)^(kappa L)$ をかけると、$(upright(e)^(kappa L) + upright(e)^(-kappa L)) \/ (upright(e)^(kappa L) - upright(e)^(-kappa L)) = 1 \/ tanh kappa L$ になります。
    $ y(0) = P / (2 S kappa tanh kappa L) $

    $x = L$ では、いちばん近い力が、左右に1つずつ、距離 $L$ にあります。次は距離 $3 L$ に1つずつ、と続くので
    $ y(L) = P / (2 S kappa) times 2 (upright(e)^(-kappa L) + upright(e)^(-3 kappa L) + dots.c) = P / (2 S kappa) times (2 upright(e)^(-kappa L)) / (1 - upright(e)^(-2 kappa L)) = P / (2 S kappa sinh kappa L) $
    です。最後の等号では、分子と分母に $upright(e)^(kappa L)$ をかけました。

    #strong[フーリエ級数]。$p(x)$ も $y(x)$ も、周期 $2 L$ でくり返します。1周期 $-L < x < L$ の中の力は、原点の1つだけです。だから、$p(x)$ の係数は、どの $n$ でも同じ値です。
    $ 1 / (2 L) integral_(-L)^L P delta(x) upright(e)^(-ii k_n x) dif x = P / (2 L), quad k_n = (n pi) / L $
    $y(x)$ の係数を $c_n$ とします。微分するごとに $ii k_n$ がかかるので、つり合いの式の $n$ 番目の成分は
    $ -S k_n^2 c_n - K c_n + P / (2 L) = 0, quad c_n = P / (2 L (S k_n^2 + K)) $
    です。$y(x)$ は連続で、係数は $1 \/ n^2$ のように小さくなるので、級数はどの $x$ でも $y(x)$ に等しくなります。
    $ y(x) = P / (2 L) sum_(n = -infinity)^infinity upright(e)^(ii k_n x) / (S k_n^2 + K) $

    #kotae[$y_1 = P upright(e)^(-kappa abs(x)) \/ (2 S kappa)$。$y(x)$ は $sum y_1 (x - 2 L m)$、または $(P \/ 2 L) sum upright(e)^(ii k_n x) \/ (S k_n^2 + K)$（$k_n = n pi \/ L$）。\
    $y(0) = P \/ (2 S kappa tanh kappa L)$、$y(L) = P \/ (2 S kappa sinh kappa L)$。]

    #strong[(2)]　求める和の形に合わせるため、フーリエ級数の分母を、$s = kappa L \/ pi$ とおいて書き直します。$K = S kappa^2$ と $k_n = n pi \/ L$ から、次の形になります。
    $ S k_n^2 + K = S (k_n^2 + kappa^2) = (S pi^2) / L^2 (n^2 + s^2) $
    級数で $x = 0$ とおくと
    $ y(0) = P / (2 L) times L^2 / (S pi^2) sum_(n = -infinity)^infinity 1 / (n^2 + s^2) = (P L) / (2 pi^2 S) sum_(n = -infinity)^infinity 1 / (n^2 + s^2) $
    です。写しの和で求めた $y(0)$ も、$kappa = pi s \/ L$ を入れて $s$ で書きます。
    $ y(0) = P / (2 S kappa tanh kappa L) = (P L) / (2 pi S s tanh pi s) $
    2つは同じへこみなので、等しいとおいて、両辺に $2 pi^2 S \/ (P L)$ をかけます。
    $ sum_(n = -infinity)^infinity 1 / (n^2 + s^2) = pi / (s tanh pi s) $
    $L$ は好きに選べるので、$s$ がどんな正の数でも成り立ちます。

    次に、$z = kappa L$ が小さいときを調べます。$K = S kappa^2$ を使うと
    $ y(0) = P / (2 S kappa tanh kappa L) = P / (2 S kappa^2 L) dot (kappa L) / (tanh kappa L) = P / (2 L K) dot z / (tanh z) $
    です。$cosh z approx 1 + z^2 \/ 2$、$sinh z approx z + z^3 \/ 6$ を入れて、2次の項まで残します。
    $ z / (tanh z) = (z cosh z) / (sinh z) approx (1 + z^2 \/ 2) / (1 + z^2 \/ 6) approx 1 + z^2 / 2 - z^2 / 6 = 1 + z^2 / 3 $
    したがって、次の式になります。
    $ y(0) approx P / (2 L K) [1 + (kappa L)^2 / 3] $
    $P \/ (2 L)$ は、力をならしたときの、1 m あたりの力です。$P \/ (2 L K)$ は、力を一様にならして押したときのへこみで、フーリエ級数の $n = 0$ の項そのものです。

    平らさは、まん中と押した点の比で見ます。$tanh z \/ sinh z = 1 \/ cosh z$ なので
    $ (y(L)) / (y(0)) = 1 / (cosh kappa L) >= 0.99, quad "つまり" quad cosh kappa L <= 1 / 0.99 approx 1.0101 $
    です。$cosh z approx 1 + z^2 \/ 2$ から $z^2 <= 0.0202$、$z <= 0.142$ です。$kappa L$ がおよそ 0.14 以下なら、弦はほとんど平らにへこみます。力の間隔 $2 L$ で言うと、へこみの広がり $1 \/ kappa$ の 0.28 倍以下です。図2で、間隔が狭いときと広いときを比べます。

    #zu([2], fig2, [へこみ $y(x)$（下向き）。1 m あたりの力の平均 $P \/ (2 L)$ をそろえて比べた。間隔が狭い $kappa L = 0.5$（青）では、点線の $P \/ (2 L K)$ に近づき、$y(L)$ は $y(0)$ の約89%。間隔が広い $kappa L = 3$（橙の破線）では約10%で、力ごとのへこみが分かれる。])

    #kotae[和は $pi \/ (s tanh pi s)$。$y(0) approx (P \/ 2 L K)[1 + (kappa L)^2 \/ 3]$。99% 以上になるのは、$kappa L$ がおよそ 0.14 以下のとき。]

    #strong[(3)]　(1) と同じように、$f$ の写しを足した関数を考えます。
    $ F(x) = sum_(m = -infinity)^infinity f(x - 2 L m) $
    $F$ は周期 $2 L$ なので、フーリエ級数に分けられます。係数の積分で、項ごとに $u = x - 2 L m$ と置換します。$k_n times 2 L m = 2 pi n m$ なので、$upright(e)^(-ii k_n x) = upright(e)^(-ii k_n u)$ です。区間 $-L < x < L$ は、$m$ ごとに $2 L$ ずつずれた区間に移り、全部で数直線全体をすき間なくおおいます。
    $ 1 / (2 L) integral_(-L)^L F(x) upright(e)^(-ii k_n x) dif x = 1 / (2 L) integral_(-infinity)^infinity f(u) upright(e)^(-ii k_n u) dif u = (tilde(f)(k_n)) / (2 L) $
    $f$ は連続で区分的になめらかで、遠くで速く0に近づくので、$F$ も連続で区分的になめらかです。だから、級数はどの $x$ でも $F(x)$ に等しくなります。$x = 0$ とおくと、$F(0) = sum f(-2 L m)$ は、番号の符号を変えれば $sum f(2 L m)$ なので
    $ sum_(m = -infinity)^infinity f(2 L m) = 1 / (2 L) sum_(n = -infinity)^infinity tilde(f)((n pi) / L) $
    です。$x$ の側のとびとびの点での和が、$k$ の側のとびとびの点での和に等しくなりました。

    $2 L$ を $h$ と書きかえて、両辺に $h$ をかけると、左辺が長方形の和になります。
    $ h sum_(m = -infinity)^infinity f(m h) = sum_(n = -infinity)^infinity tilde(f)((2 pi n) / h) = integral_(-infinity)^infinity f dif x + sum_(n != 0) tilde(f)((2 pi n) / h) $
    右辺の $n = 0$ の項 $tilde(f)(0)$ は、積分の値そのものです。長方形の和の誤差は、$n != 0$ の項の和です。

    #strong[ガウス関数]。変換は $tilde(f)(k) = tilde(f)(0) upright(e)^(-sigma^2 k^2 \/ 2)$ です。誤差の割合は、$tilde(f)(0)$ で割って、$n = plus.minus 1$ の2つの項がほとんどです。
    $ 2 upright(e)^(-2 pi^2 sigma^2 \/ h^2) $
    $n = plus.minus 2$ の項は、指数が4倍になるので、ずっと小さく、無視できます。値は次のとおりです。
    $ h = sigma: quad 2 upright(e)^(-2 pi^2) approx 2 times 2.7 times 10^(-9) approx 5 times 10^(-9) $
    $ h = 2 sigma: quad 2 upright(e)^(-pi^2 \/ 2) approx 2 times 0.0072 approx 0.014 $
    $h = 2 sigma$ の誤差は、約 1.4% です。

    #strong[指数関数の山]。$upright(e)^(-a abs(x))$ の変換は $2 a \/ (a^2 + k^2)$ で、積分の値は $2 \/ a$ です。長方形の和を積分の値で割ると、(2) の和で $s = a h \/ (2 pi)$ とした形になります。
    $ a / 2 sum_(n = -infinity)^infinity (2 a) / (a^2 + (2 pi n \/ h)^2) = s^2 sum_(n = -infinity)^infinity 1 / (n^2 + s^2) = (pi s) / (tanh pi s) approx 1 + (pi s)^2 / 3 $
    誤差の割合は、$(pi s)^2 \/ 3 = (a h)^2 \/ 12$ です。$a h = 1$ では $1 \/ 12$ で、約8%です。

    #strong[違いの理由]。誤差を決めるのは、波数 $2 pi \/ h$ より細かい成分が、$f$ にどれだけ含まれるかです。$upright(e)^(-a abs(x))$ には $x = 0$ に角があり、変換は $1 \/ k^2$ でしか小さくなりません。$h$ を半分にして $2 pi \/ h$ を2倍にしても、誤差はほぼ $1 \/ 4$ になるだけです。

    ガウス関数は、何回微分しても連続です。変換は $upright(e)^(-sigma^2 k^2 \/ 2)$ で、$k$ のどんなべきよりも速く小さくなります。$h$ を $2 sigma$ から $sigma$ へ半分にするだけで、誤差は 1.4% から $5 times 10^(-9)$ まで減ります。

    #kotae[$sum f(2 L m) = (1 \/ 2 L) sum tilde(f)(n pi \/ L)$。誤差の割合は、ガウス関数で約 $5 times 10^(-9)$（$h = sigma$）と約 1.4%（$h = 2 sigma$）、$upright(e)^(-a abs(x))$ で約8%。角があると、細かい波数の成分が $1 \/ k^2$ でしか減らず、誤差が残る。]
  ]
  #verify(
    unit: [$K \/ S$ の単位は (N/m²) ÷ N $=$ 1/m² なので、$kappa$ は 1/m です。$P \/ (S kappa)$ は N ÷ (N/m) $=$ m で、へこみの単位になっています。],
    limit: [$kappa L -> infinity$ では $tanh kappa L -> 1$ で、$y(0)$ は1点だけを押したときの $P \/ (2 S kappa)$ に戻ります。$s -> 0$ では、(2) の右辺は $1 \/ s^2 + pi^2 \/ 3$ に近づきます。$n = 0$ の項 $1 \/ s^2$ を除くと $2 sum_(n >= 1) 1 \/ n^2 = pi^2 \/ 3$ で、知っている $sum 1 \/ n^2 = pi^2 \/ 6$ に合います。],
    number: [$h = 2 sigma$ のガウス関数を、直接足します。$x = 0$、$plus.minus 2 sigma$、$plus.minus 4 sigma$ の値は $1$、$upright(e)^(-2) approx 0.1353$、$upright(e)^(-8) approx 0.0003$ なので、長方形の和は次の値です。
      $ 2 sigma (1 + 2 times 0.1353 + 2 times 0.0003) approx 2.542 sigma $
      積分の値 $sigma sqrt(2 pi) approx 2.507 sigma$ の 1.014 倍で、誤差は 1.4% です。],
  )
  #pitfall[
    - $y(L)$ で、近い力を片側だけ数える誤り：$y(L)$ が半分の $P \/ (4 S kappa sinh kappa L)$ になります。$kappa L -> 0$ で $y(L) \/ y(0)$ が $1 \/ 2$ に近づいてしまい、間隔を狭くしても平らにならないことから気づけます。
    - フーリエ級数の係数を、$1 \/ (2 L)$ をつけずに $tilde(y)_1 (k_n)$ とする誤り：$y(0)$ の単位が m² になります。(2) の和も、左辺には単位がないのに、右辺が長さ $2 L$ で割られた形になるので、気づけます。
    - (3) で、「$h$ を半分にすると、誤差はいつも $1 \/ 4$」とする誤り：ガウス関数では、$h = 2 sigma$ の 1.4% から、$h = sigma$ で 0.36% と予想することになります。本当の誤差は約 $5 times 10^(-9)$ です。何回微分しても連続な関数では、変換が $k$ のどんなべきよりも速く小さくなることを思い出すと、気づけます。
  ]
  #further[
    1点を押したときのへこみを足し合わせて全体を作る考え方は、第27巻第5節「グリーン関数の考え方」で、いろいろな方程式に広げます。$x$ の側で間隔 $2 L$ に並べると、$k$ の側では間隔 $pi \/ L$ の点だけが残ります。この関係を3次元の結晶で使うのが、第52巻第2節「逆格子」です。
  ]
]
