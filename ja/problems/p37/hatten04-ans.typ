#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：N = 1000 の磁化 m の確率の分布（面積を1にそろえた）。T = 2Tc（青の破線）と T = Tc（橙）。指数は N[s((1+m)/2) − ln2 + (Tc/T) m²/2]
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 6.0
  let sy = 0.27
  let nn = 1000
  let s(x) = -x * calc.ln(x) - (1 - x) * calc.ln(1 - x)
  let P(m, r) = calc.exp(nn * (s((1 + m) / 2) - calc.ln(2) + r * m * m / 2))
  let norm(r) = range(-300, 301).map(k => P(k / 500, r) / 500).sum()
  let n2 = norm(0.5)
  let n1 = norm(1.0)
  line((-0.62 * sx, 0), (0.68 * sx, 0), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 9.8 * sy), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.69 * sx, 0), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$m$])
  content((0, 10.0 * sy), anchor: "south", lab(size: 8.5pt, fill: c.sub)[確率（面積が1）])
  for (k, t) in ((-0.5, [$-0.5$]), (0, [0]), (0.5, [0.5])) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: 0.5pt + c.sub)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[#t])
  }
  fplot(m => P(m, 0.5) / n2, -0.25, 0.25, sx: sx, sy: sy, n: 160, stroke: (paint: c.blue, thickness: 1.3pt, dash: "dashed"))
  fplot(m => P(m, 1.0) / n1, -0.6, 0.6, sx: sx, sy: sy, n: 160, stroke: 1.3pt + c.orange)
  content((0.09 * sx, 6.0 * sy), anchor: "west", lab(size: 8.5pt, fill: c.blue)[$T = 2 T_upright(c)$（幅は $N^(-1 \/ 2)$ に比例）])
  content((0.27 * sx, 2.0 * sy), anchor: "west", lab(size: 8.5pt, fill: c.orange)[$T = T_upright(c)$（幅は $N^(-1 \/ 4)$ に比例）])
})

#solution([4], level: "hatten", title: [全員が全員と相互作用する], aim: [磁化を決めたときの自由エネルギーを、確率の分布として使うこと。どの項を残すかを、$N$ と $t$ のべきで見分けること。], fuda: "37-6, 37-7, 37-10, 35-1", back: [第6節の磁化を決めたときの自由エネルギー $f(m)$、第7節の $f(m)$ の展開、第10節のゆらぎと応答の関係と上部臨界次元、第35巻の状態数])[
  #plan[
    どの組も同じ強さなので、エネルギーは $m$ だけで書けます。そこで、「$m$ が同じ配置の数」と「ボルツマン因子」をかけると、$m$ の確率が近似なしに出ます。その指数を $m$ で展開すると、$m^2$ の項と $m^4$ の項のどちらが分布の幅を決めるかが見えます。

    (1) では $m^2$ の項が決め、$T = T_upright(c)$ では $m^2$ の項が消えて $m^4$ の項が決めます。(3) は、2つの項がちょうど同じくらいになる $t$ を $N$ で表し、$N$ に相関長の大きさのかたまりの個数を入れます。
  ]
  #solve[
    #strong[(1)]　#strong[エネルギーを $m$ で書く]　向きの和の2乗を展開すると、同じ番号どうしの $sigma_i^2 = 1$ が $N$ 個と、違う番号の組が2回ずつ現れます。
    $ (sum_i sigma_i)^2 = N + 2 sum_(i < j) sigma_i sigma_j $
    左辺は $N^2 m^2$ なので、エネルギーは
    $ E = -J / N sum_(i < j) sigma_i sigma_j = -J / (2 N) (N^2 m^2 - N) = -(N J) / 2 m^2 + J / 2 $
    です。最後の $J \/ 2$ は、どの配置でも同じなので、確率には関係しません。

    #strong[確率]　磁化が $m$ のとき、上向きは $N (1 + m) \/ 2$ 個です。その状態数の対数は、$N$ が大きいとき $N s((1 + m) \/ 2)$、$s(x) = -x ln x - (1 - x) ln (1 - x)$ です。状態数とボルツマン因子をかけると
    $ P(m) prop exp [N s((1 + m) / 2) + (beta N J) / 2 m^2] = ee^(-beta N f(m)), quad f(m) = -J / 2 m^2 - k_upright(B) T s((1 + m) / 2) $
    です（$beta = 1 \/ (k_upright(B) T)$）。

    この $f(m)$ は、平均場近似の、磁化を決めたときの自由エネルギーで、$z J$ を $J$ にしたものです。隣どうしの模型では近似でしたが、ここでは、組の積の和を $m$ で書くときに、何も近似していません。$N$ が大きいと、確率は $f(m)$ のいちばん低いところに集まるので、平均場近似が正しい答えになります。

    #strong[そろい始める温度]　$ln (1 plus.minus m)$ を展開すると、$s((1 + m) \/ 2) = ln 2 - m^2 \/ 2 - m^4 \/ 12 - dots$ です。$P(m)$ の指数は、定数を除いて
    $ -beta N f(m) = -N [1 / 2 (1 - J / (k_upright(B) T)) m^2 + 1 / 12 m^4 + dots] $
    です。$m^2$ の係数の符号は $k_upright(B) T = J$ で変わり、それより低い温度では、確率の山が $m = 0$ から $plus.minus m_0$ の2つに分かれます。したがって $T_upright(c) = J \/ k_upright(B)$ です。

    #strong[$T > T_upright(c)$ のゆらぎ]　$m^2$ の項が正なので、確率は $m = 0$ のまわりに集まります。$N$ が大きいと幅がせまく、$m^4$ の項は無視できます。
    $ P(m) prop exp [-N / 2 (1 - T_upright(c) / T) m^2] $
    平均0の正規分布の形 $ee^(-m^2 \/ (2 s_m^2))$ と比べると、分散 $s_m^2$ がそのまま $chevron.l m^2 chevron.r$ です。
    $ chevron.l m^2 chevron.r = 1 / (N (1 - T_upright(c) \/ T)) $

    無視した $m^4$ の項の大きさを確かめます。この $m^2$ を入れると $N m^4 \/ 12$ は $1 \/ N$ ほどで、$N$ が大きいと0に近づきます。

    #strong[磁化率]　磁場の項を加えると、エネルギーは $-h sum_i sigma_i = -N h m$ だけ変わります。$chevron.l m chevron.r$ を $h$ で微分すると、ゆらぎと応答の関係 $chi = beta N (chevron.l m^2 chevron.r - chevron.l m chevron.r^2)$ が出ます。$h = 0$ では $chevron.l m chevron.r = 0$ なので
    $ chi = (beta N) / (N (1 - T_upright(c) \/ T)) = 1 / (k_upright(B) (T - T_upright(c))) $
    です。平均場近似の磁化率と、同じ式です。

    #kotae[$P(m) prop ee^(-beta N f(m))$、$f(m) = -J m^2 \/ 2 - k_upright(B) T s((1 + m) \/ 2)$ で、$k_upright(B) T_upright(c) = J$。\ $T > T_upright(c)$ で $chevron.l m^2 chevron.r = 1 \/ [N (1 - T_upright(c) \/ T)]$、$chi = 1 \/ [k_upright(B) (T - T_upright(c))]$ は、平均場近似と同じ。]

    #strong[(2)]　$T = T_upright(c)$ では $m^2$ の項が消えるので、分布の幅を決めるのは $m^4$ の項です。
    $ P(m) prop ee^(-N m^4 \/ 12), quad chevron.l m^2 chevron.r = (integral_0^infinity m^2 ee^(-N m^4 \/ 12) dif m) / (integral_0^infinity ee^(-N m^4 \/ 12) dif m) $
    分布は左右対称なので、$m > 0$ の側だけで比をとりました。幅がせまいので、積分の上の端は無限大にしてかまいません。

    指数を $-u^4$ にそろえるため、$m = (12 \/ N)^(1 \/ 4) u$ と置換します。分子には $m^2 dif m$ から $(12 \/ N)^(3 \/ 4)$、分母には $dif m$ から $(12 \/ N)^(1 \/ 4)$ が出るので、比には $(12 \/ N)^(1 \/ 2)$ が残ります。
    $ chevron.l m^2 chevron.r = sqrt(12 / N) times 0.306 / 0.906 = (3.464 times 0.338) / sqrt(N) approx 1.17 / sqrt(N) $

    $N$ の $-1 \/ 2$ 乗です。(1) の $N^(-1)$ より、ずっとゆっくり小さくなります。$N = 1.0 times 10^6$ では
    $ T = 2 T_upright(c) &: quad chevron.l m^2 chevron.r = 2 / N = 2.0 times 10^(-6), quad sqrt(chevron.l m^2 chevron.r) approx 1.4 times 10^(-3) \
      T = T_upright(c) &: quad chevron.l m^2 chevron.r = 1.17 / 10^3, quad sqrt(chevron.l m^2 chevron.r) approx 0.034 $
    です。転移の温度では、24倍ほど大きくゆらぎます。図1は、$N = 1000$ の場合の分布です。

    #zu([1], fig1, [$N = 1000$ のときの磁化の確率の分布。$T_upright(c)$（橙）では、$m^2$ の項が消えるので山の上が平らになり、分布が広がる。])

    #kotae[$chevron.l m^2 chevron.r = 1.17 \/ sqrt(N)$ で、$N$ の $-1 \/ 2$ 乗。\ $N = 1.0 times 10^6$ で、ゆらぎの大きさは $2 T_upright(c)$ で 0.0014、$T_upright(c)$ で 0.034。]

    #strong[(3)]　#strong[(1) と (2) の分かれ目]　$t$ が小さいとき、$1 - T_upright(c) \/ T approx t$ なので、指数は
    $ -N (t / 2 m^2 + 1 / 12 m^4) $
    です。(1) の形になるのは、$m^4$ の項が無視できるときです。(1) の幅 $m^2 approx 1 \/ (N t)$ を入れると、$m^4$ の項は
    $ N / 12 times 1 / (N t)^2 = 1 / (12 N t^2) $
    です。これが1よりずっと小さければ、(1) の形のままです。

    逆に、(2) の幅 $m^2 approx 1 \/ sqrt(N)$ を $m^2$ の項に入れると、$sqrt(N) t \/ 2$ ほどです。これが1よりずっと小さければ、(2) の形になります。どちらの見方でも、分かれ目は $N t^2 approx 1$ です。
    - $N t^2 >> 1$：(1) の形。ふつうの小さなゆらぎ。
    - $N t^2 << 1$：(2) の形。転移の温度ちょうどと同じ、大きなゆらぎ。

    #strong[相関長の大きさのかたまり]　1辺 $xi$ の中の個数は $N = (xi \/ ell)^d$ です。$xi \/ ell approx t^(-1 \/ 2)$ を入れると
    $ N approx t^(-d \/ 2), quad N t^2 approx t^(2 - d \/ 2) = t^((4 - d) \/ 2) $
    です。$t -> 0$ でどうなるかは、指数 $(4 - d) \/ 2$ の符号で決まります。
    - $d < 4$：指数が正なので $N t^2 -> 0$ です。転移の温度に近づくと、かたまりのゆらぎは必ず (2) の形になります。
    - $d > 4$：指数が負なので $N t^2 -> infinity$ です。いくら近づいても、(1) の形のままです。
    - $d = 4$ は、$N t^2$ が $t$ によらない、ちょうど境目です。

    #strong[意味]　平均場近似は、$f(m)$ の谷の底の値だけを使い、そのまわりのゆらぎは小さいとします。転移の温度の少し下では $m_0^2 approx 3 abs(t)$ で、かたまりのゆらぎの2乗は $1 \/ (N abs(t))$ ほどなので、比は $1 \/ (N t^2)$ ほどです。

    $d < 4$ では、この比が限りなく大きくなり、ゆらぎが平均をおおい隠します。だから、3次元や2次元では、転移の温度のごく近くで平均場近似がくずれ、臨界指数がずれます。$d > 4$ では比が0に近づき、平均場近似の指数が正しくなります。この境目の $d = 4$ が、上部臨界次元です。

    #kotae[分かれ目は $N t^2 approx 1$ で、かたまりでは $N t^2 approx t^((4 - d) \/ 2)$。$t -> 0$ で、$d < 4$ なら (2) の形、$d > 4$ なら (1) の形。平均場近似を転移の温度の近くで使えるのは、$d > 4$ のとき。]
  ]
  #verify(
    unit: [$m$ も $N$ も $t$ も単位のない数です。$chi = 1 \/ [k_upright(B) (T - T_upright(c))]$ は 1/J で、$h$ がエネルギーであることと合っています。(3) の $xi \/ ell$ は長さの比なので、$N$ も単位のない数です。],
    limit: [$T -> infinity$ では $chevron.l m^2 chevron.r -> 1 \/ N$ です。互いに無関係な $plus.minus 1$ を $N$ 個平均したときの分散と同じです。(1) の式で $T -> T_upright(c)$ とすると発散しますが、本当の $m^2$ は1をこえません。その前に $m^4$ の項が無視できなくなり、(2) の $1.17 \/ sqrt(N)$ で止まります。],
    number: [$t = 0.010$ で試します。$d = 3$ では $N = 10^3$、$N t^2 = 0.1$ で、もう (2) の側に入っています。$t = 1.0 times 10^(-4)$ なら $N = 10^6$、$N t^2 = 0.01$ で、さらに進みます。$d = 5$ では、$t = 0.010$ で $N = 10^5$、$N t^2 = 10$、$t = 1.0 times 10^(-4)$ で $100$ と、(1) の側へ離れていきます。],
  )
  #pitfall[
    #slip([エネルギーを $-N J m^2$ と書く（組を2回ずつ数える）], [$(sum sigma_i)^2$ には、違う番号の組が2回ずつ現れます。そのままでは、転移の温度が $2 J \/ k_upright(B)$ と、2倍になります。], [$N = 2$ で、2つがそろった配置を試します。正しい式は $-J + J \/ 2 = -J \/ 2$ で、組1つのエネルギー $-(J \/ 2) sigma_1 sigma_2$ と合います。])
    #slip([(2) で、ゆらぎの大きさ $sqrt(chevron.l m^2 chevron.r)$ のほうを $N^(-1 \/ 2)$ の程度だとする], [「$N$ 個の平均のゆらぎは $1 \/ sqrt(N)$」は、$m^2$ の項が分布の幅を決めるときの話です。$N = 10^6$ で 0.001 となり、本当の 0.034 より1桁以上小さくなります。], [$T = T_upright(c)$ で (1) の式の分母が0になり、式が使えなくなっていることで気づけます。正しくは $N^(-1 \/ 4)$ の程度です。])
    #slip([(3) で、かたまりの個数を $N = xi \/ ell$ とする], [かたまりの個数は、1辺の個数の $d$ 乗です。$d$ 乗をとらないと、$N t^2$ は次元によらず $t^(3 \/ 2)$ になり、いつも平均場近似がくずれることになります。], [答えに $d$ が現れません。「次元でどう変わるか」という問いに答えられないことで気づけます。])
  ]
  #further[
    全員が全員と相互作用するのは、隣の数がとても多い、または次元がとても高い場合の極限とみなせます。金属の超伝導では、秩序変数がそろう長さの中に、とても多くの電子がいるため、$N t^2$ が小さくなるのは転移の温度のごく近くだけで、平均場近似がよく合います。この場合の理論は、第54巻第6節「ギンツブルグ-ランダウ理論」で扱います。
  ]
]
