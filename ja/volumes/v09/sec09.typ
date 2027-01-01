#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図9.1：両端を固定した N = 6 個のおもりの列の基準振動 j = 1, 2, 3, 6。ずれ（実際は列の向き）を縦に描いた。破線は sin(nθ) の曲線
#let fig91 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let N = 6
  let sx = 0.62
  let sy = 0.32
  let row(y0, j) = {
    let th = j * calc.pi / (N + 1)
    line((0, y0), ((N + 1) * sx, y0), stroke: (paint: c.line, thickness: 0.5pt))
    for e in (0, N + 1) {
      line((e * sx, y0 - 0.22), (e * sx, y0 + 0.22), stroke: (paint: c.sub, thickness: 1.3pt))
    }
    curve(u => (u * sx, y0 + calc.sin(u * th) * sy), 0, N + 1, n: 120, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
    for n in range(1, N + 1) {
      let v = calc.sin(n * th)
      line((n * sx, y0), (n * sx, y0 + v * sy), stroke: (paint: c.blue, thickness: 0.6pt))
      circle((n * sx, y0 + v * sy), radius: 0.07, fill: c.blue, stroke: none)
    }
    content(((N + 1) * sx + 0.25, y0), anchor: "west", lab(size: 8pt)[$j = #j$])
  }
  row(0, 1)
  row(-0.85, 2)
  row(-1.7, 3)
  row(-2.55, 6)
  for n in range(1, N + 1) {
    content((n * sx, -2.55 - 0.45), anchor: "north", lab(size: 8pt, fill: c.sub)[#n])
  }
  content((0, -2.55 - 0.45), anchor: "north", lab(size: 8pt, fill: c.sub)[0])
  content(((N + 1) * sx, -2.55 - 0.45), anchor: "north", lab(size: 8pt, fill: c.sub)[7])
})

// 図9.2：分散関係 ω = 2√(k/m) sin(θ/2)（θ は隣どうしの位相のずれ）。点は N = 6 の基準振動。破線は θ が小さいときの直線 ω = √(k/m) θ
#let fig92 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.3
  let sy = 1.0
  xy-axes(x0: 0, x1: calc.pi, y0: 0, y1: 2.0, sx: sx, sy: sy, xt: (), yt: (1, 2), xl: [$theta$], yl: [$omega \/ sqrt(k \/ m)$])
  line((calc.pi * sx, -0.06), (calc.pi * sx, 0.06), stroke: (paint: c.sub, thickness: 0.5pt))
  content((calc.pi * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$pi$])
  line((0, 0), (2.1 * sx, 2.1 * sy), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  fplot(t => 2 * calc.sin(t / 2), 0, calc.pi, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.2pt))
  for j in range(1, 7) {
    let t = j * calc.pi / 7
    circle((t * sx, 2 * calc.sin(t / 2) * sy), radius: 0.06, fill: c.red, stroke: none)
  }
  line((calc.pi * sx, 0), (calc.pi * sx, 2 * sy), stroke: (paint: c.line, thickness: 0.5pt, dash: "dotted"))
  content((1.25 * sx, 1.72 * sy), anchor: "south-east", lab(size: 8pt, fill: c.sub)[$omega = sqrt(k \/ m) theta$])
  content((calc.pi * sx - 0.2, 0.8 * sy), anchor: "north-east", lab(size: 8pt, fill: c.blue)[$omega = 2 sqrt(k \/ m) sin(theta \/ 2)$])
})

#opener(no: 9, title: [たくさんの質点の振動], subtitle: [おもりの列の基準振動は正弦関数で、角振動数は波長で決まる])

#goals(time: [80〜100分],
  [同じおもりがたくさん並んだ列の基準振動（#strong[格子振動の基準振動]）が、正弦関数の形になることを示し、角振動数を求められる],
  [角振動数と波長の関係（#strong[分散関係]）を導き、波長が長いときと最も短いときのようすを説明できる],
  [輪のようにつながった列の基準振動を、複素数の形 $upright(e)^(ii n theta)$ で求め、その直交を確かめられる],
)

#prereq[第7節（基準振動）、第3節（輪の上の3つのおもり）、第8巻第9節（エルミート内積）、第3巻第7節（複素表示）、第2巻第5節（等比級数）、第2巻第7節（オイラーの公式）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

固体の結晶では、たくさんの原子が規則正しく並び、隣どうしが、ばねのような力でつながっています。

その振動は、熱や音の正体です。第7節で、おもりが2つや3つのときの基準振動を求めましたが、おもりが何万、何億と並ぶと、固有方程式を手で解くことはできません。

ところが、同じおもりを同じばねでつないで1列に並べたときは、計算する前に基準振動の形を言い当てられます。

答えは正弦関数で、隣へ移るたびに、正弦関数の中の角が少しずつ進む形です。そして、基準振動の角振動数は、その正弦関数の波長で決まります。

この関係（分散関係）は、おもりの列を伝わる波を調べる入口にもなります。

#recall(src: [第3・7節、第8巻第9節、第2巻第5・7節])[
  - 基準振動（第7節）：$bold(x)'' = -B bold(x)$ の $B$ の固有ベクトルが基準振動の形、固有値が角振動数の2乗です。
  - 輪の上の3つのおもり（第3節）：行列の固有値は $0$、$3$、$3$ で、固有値3は2重に縮退していました。
  - エルミート内積（第8巻第9節）：$chevron.l bold(z), bold(w) chevron.r = overline(z_1) w_1 + dots.c + overline(z_N) w_N$ で、左のベクトルの成分の共役をとります。
  - 等比級数（第2巻第5節）：$r != 1$ なら $1 + r + r^2 + dots.c + r^(N - 1) = (1 - r^N) \/ (1 - r)$ です。
  - オイラーの公式（第2巻第7節）：$upright(e)^(ii theta) = cos theta + ii sin theta$ で、$upright(e)^(ii theta) + upright(e)^(-ii theta) = 2 cos theta$ です。
  - 三角関数の公式（高校の数学）：加法定理と半角の公式から、次の2つが成り立ちます。
    $ sin(alpha + beta) + sin(alpha - beta) = 2 sin alpha cos beta, quad 1 - cos theta = 2 sin^2 theta / 2 $
]

#part[両端を固定した列]

#step(1, [おもりの列の運動方程式])[
  質量 $m$ の $N$ 個のおもりを、ばね定数 $k$ の $N + 1$ 本のばねで、両側の壁とたがいに一直線につなぎます。

  つり合いの位置からのずれを $x_1$、…、$x_N$ とし、壁の位置を $x_0 = x_(N + 1) = 0$（動かない）とします。$n$ 番目のおもりは、右のばねから $k (x_(n + 1) - x_n)$、左のばねから $-k (x_n - x_(n - 1))$ の力を受けるので
  $ m x''_n = k (x_(n + 1) - 2 x_n + x_(n - 1)) quad (n = 1, 2, dots, N) $
  です。行列で書くと $bold(x)'' = -(k \/ m) K bold(x)$ で、$K$ は対角に2、そのすぐ上と下に $-1$ が並び、ほかは0の $N$ 行 $N$ 列の行列です。

  $N = 2$ は第8巻第8節の、$N = 3$ は第1節の例題の行列です。
]

#step(2, [正弦関数の形を入れてみる])[
  基準振動では、どのおもりも同じ $cos(omega t - phi)$ でそろって振動するので（第7節）、その前の数（ずれの形）を $x_n$ と書き、$x_n = sin n theta$（$theta$ は、これから決める数）と予想して、右辺に入れます。加法定理から
  $ x_(n + 1) + x_(n - 1) = sin(n theta + theta) + sin(n theta - theta) = 2 sin n theta cos theta $
  なので、半角の公式を使って
  $ x_(n + 1) - 2 x_n + x_(n - 1) = -2 (1 - cos theta) sin n theta = -4 sin^2 (theta \/ 2) dot x_n $
  です。どの $n$ でも、$x_n$ の同じ数倍になりました。$K bold(x)$ の第 $n$ 成分は、この左辺の符号を変えたものなので、$K bold(x) = 4 sin^2 (theta \/ 2) bold(x)$ で、$bold(x)$ は $K$ の固有ベクトルです。

  ただし、これは $n = 1$ と $n = N$ の式でも成り立つ必要があります。そこでは、壁の $x_0 = 0$、$x_(N + 1) = 0$ を使っています。

  $x_0 = sin 0 = 0$ はいつも成り立ちます。$x_(N + 1) = sin (N + 1) theta = 0$ となるには
  $ theta = theta_j = (j pi) / (N + 1) quad (j = 1, 2, dots, N) $
  であればよいのです。こうして、$N$ 個の基準振動が求まりました。$j$ 番目の形と角振動数は
  $ x_n = sin (n j pi) / (N + 1), quad omega_j = 2 sqrt(k / m) sin theta_j / 2 $
  です（$omega_j^2 = (k \/ m) dot 4 sin^2 (theta_j \/ 2)$）。
]

#definition(title: [定義　格子振動の基準振動])[
  同じ物体が等間隔に並び、隣どうしが同じばねでつながった列を格子（lattice）と呼び、その基準振動を#strong[格子振動の基準振動]と呼びます。

  その形は、$sin$ の中の角（位相）が隣どうしで $theta$ ずつずれた正弦関数で、$theta$ は両端の条件で決まります。
]

#exercise("E9-8", [これまでの結果と比べる],kind:[例題])[
両端固定、同じ質量とばねの列で、無次元の行列 $K$ が決める第 $j$ 番目の基準振動（$j=1,dots,N$）は、$theta_j=j pi\/(N+1)$、固有値 $4 sin^2(theta_j\/2)$、第 $n$ 成分 $sin(n theta_j)$ で表されます。

$N=2$ の2つの固有値と動きの比を求めましょう。次に $N=3$ で固有値をすべて求め、最小の固有値に対応する形を示しましょう。
]

#step(3, [基準振動の形を、図で見る])[
  図9.1は、$N = 6$ の基準振動の形です（ずれは実際には列の向きですが、見やすいように縦に描きました）。

  $j = 1$ では、6つのおもりが同じ向きにずれ、真ん中ほど大きくずれます。$j$ が大きくなるほど、向きの入れかわりが増え、$j = N$ では、隣どうしが逆向きになります。

  第7節確認問題7.3で見たように、向きの入れかわりが多いほど、ばねが大きく伸び縮みするので、角振動数が大きくなります。

  $j = N + 1$ とすると、$theta = pi$ で $x_n = sin n pi = 0$ となり、どのおもりも動きません。$j = N + 2$ は、$theta_(N + 2) = 2 pi - theta_N$ なので $sin n theta_(N + 2) = -sin n theta_N$ で、$j = N$ と同じ形です。

  こうして、#strong[基準振動は、ちょうど $N$ 個だけ]です。おもりの数だけ基準振動があるのは、第7節で見たとおりです。
]

#zu("9.1", fig91, [両端を固定した6つのおもりの列の基準振動（$j = 1$、$2$、$3$、$6$）。ずれ（実際は列の向き）を縦に描いた。破線は $sin n theta_j$ を $n$ の連続な関数として描いたもので、おもりの位置（$n = 1$〜$6$）でのその値がずれになる。$j$ が大きいほど、向きの入れかわりが多い。])

#part[分散関係]

#step(4, [角振動数は、波長で決まる])[
  おもりの間隔を $a$ とすると、$n$ 番目のおもりの位置は $n a$ です。基準振動の形 $sin n theta$ を、位置 $X = n a$ の関数とみると $sin(theta X \/ a)$ で、$X$ が $2 pi a \/ theta$ 進むごとに同じ形がくり返します。この長さ
  $ lambda = (2 pi a) / theta $
  が、基準振動の波長です。角振動数を、隣どうしの位相のずれ $theta = 2 pi a \/ lambda$ で書くと
  $ omega = 2 sqrt(k / m) sin theta / 2 = 2 sqrt(k / m) sin (pi a) / lambda $
  です（図9.2）。#strong[基準振動の角振動数は、波長だけで決まります]。おもりの数 $N$ や端の条件は、どの波長が許されるか（$theta_j$）を決めるだけです。

  - #strong[波長が長いとき]：$theta$ が小さいと $sin(theta \/ 2) approx theta \/ 2$ なので、$omega approx sqrt(k \/ m) theta$ です。角振動数は $theta$ に比例し、波長に反比例します。周期を $T = 2 pi \/ omega$ とすると
    $ lambda / T = (lambda omega) / (2 pi) approx (2 pi a) / theta dot (sqrt(k \/ m) theta) / (2 pi) = a sqrt(k / m) $
    で、波長によらない一定の値です。高校の物理では、$lambda \/ T$ は波の速さでした。
  - #strong[最も短い波長]：$theta = pi$（$lambda = 2 a$）は、隣どうしが同じ大きさで逆向きに動く形で、角振動数は最大の $2 sqrt(k \/ m)$ です（輪の列で $N$ が偶数のときに現れ、両端を固定した列では $theta_N$ が $pi$ に近づくだけです）。間隔 $a$ より細かい形は作れないので、これより短い波長も、これより大きい角振動数もありません。
]

#definition(title: [定義　分散関係])[
  基準振動（や波）の角振動数と、波長（またはそれを表す量）との関係を、#strong[分散関係]（dispersion relation）と呼びます。

  おもりの列では $omega = 2 sqrt(k \/ m) sin(theta \/ 2)$、$theta = 2 pi a \/ lambda$ です。「分散」は、高校の物理の「光の分散」と同じ意味です。
]

#readeq[
  - #strong[意味]：角振動数を決めるのは、おもりの数や端の条件ではなく、位相のずれ $theta$（つまり波長）です。端の条件は、どの $theta$ が許されるかを決めるだけです。
  - #strong[単位]：$theta$ は単位のない角（rad）で、$sqrt(k \/ m)$ の単位は 1/s なので、$omega$ は rad/s です。
  - #strong[確かめ]：$theta$ が小さいと $omega approx sqrt(k \/ m) theta$ で、角振動数は波長に反比例します。$theta$ を $2 pi - theta$ に変えても $sin^2(theta \/ 2)$ は同じなので、輪の列の $j$ と $N - j$ は同じ角振動数です（ステップ5）。
]

#zu("9.2", fig92, [おもりの列の分散関係。隣どうしの位相のずれ $theta$（$= 2 pi a \/ lambda$）に対する角振動数（青）。赤の点は、両端を固定した6つのおもりの基準振動。$theta$ が小さい（波長が長い）ところでは、破線の直線 $omega = sqrt(k \/ m) theta$ に近い。$theta = pi$（波長 $2 a$）で最大の $2 sqrt(k \/ m)$ になる。])

#part[輪のようにつながった列]

#step(5, [輪の列では、複素数の形が基準振動になる])[
  第3節の輪の上の3つのおもりを、$N$ 個に増やします。$N$ 番目のおもりと1番目のおもりもばねでつながっているので、運動方程式はステップ1と同じ形で、番号を輪のように数えます（$x_0 = x_N$、$x_(N + 1) = x_1$）。

  今度は、$x_n = upright(e)^(ii n theta)$ を入れてみます。$x_(n + 1) + x_(n - 1) = (upright(e)^(ii theta) + upright(e)^(-ii theta)) upright(e)^(ii n theta) = 2 cos theta dot x_n$ なので、ステップ2と同じく
  $ x_(n + 1) - 2 x_n + x_(n - 1) = -4 sin^2 (theta \/ 2) dot x_n $
  です。輪につながる条件 $x_(n + N) = x_n$ から $upright(e)^(ii N theta) = 1$ で
  $ theta_j = (2 pi j) / N quad (j = 0, 1, dots, N - 1) $
  です。分散関係はステップ4と同じです。

  - $j = 0$（$theta = 0$）：すべてのおもりがそろって動く $(1, 1, dots, 1)$ で、$omega = 0$ です。輪全体が回るだけです。
  - $j$ と $N - j$（$j != N \/ 2$）：$sin^2 (theta \/ 2)$ が同じなので、同じ角振動数をもち、縮退しています。$upright(e)^(ii n theta)$ と $upright(e)^(-ii n theta)$ の組で、足したり引いたりすると、実数の形 $cos n theta$ と $sin n theta$ になります。

  $N = 3$ では $theta_j = 0$、$120 degree$、$240 degree$ で、固有値 $4 sin^2 (theta_j \/ 2)$ は $0$、$3$、$3$ です。第3節の結果（0と、2重に縮退した3）と一致します。
]

#step(6, [輪の基準振動は、たがいに直交する])[
  $j$ 番目の形を $bold(e)_j = (upright(e)^(ii theta_j), upright(e)^(2 ii theta_j), dots, upright(e)^(N ii theta_j))$ とします。$j != l$ のとき、エルミート内積は、$r = upright(e)^(ii (theta_l - theta_j))$ とおくと
  $ chevron.l bold(e)_j, bold(e)_l chevron.r = sum_(n = 1)^N upright(e)^(-ii n theta_j) upright(e)^(ii n theta_l) = sum_(n = 1)^N r^n = r (1 - r^N) / (1 - r) $
  です。$r^N = upright(e)^(ii N (theta_l - theta_j)) = upright(e)^(2 pi ii (l - j)) = 1$ で、$r != 1$（$theta_l - theta_j$ は $2 pi$ の整数倍ではない）なので、これは0です。$j = l$ なら、$|upright(e)^(ii n theta_j)|^2 = 1$ を $N$ 個足して $N$ です。

  #strong[輪の $N$ 個の基準振動は、エルミート内積で直交します]。
]

#misread[
  「隣どうしの位相のずれ $theta$ をもっと大きくすれば、もっと短い波長の基準振動が作れる」は誤りです。

  おもりがあるのは $n = 1, 2, dots$ の位置だけなので、$theta$ と $2 pi - theta$、$theta + 2 pi$ は、おもりの位置では同じずれの形（または符号だけ違う形）を表します。

  ステップ3の $j = N + 2$ がその例です。おもりの列で意味のある波長は $2 a$ 以上で、それより細かい形は、間隔 $a$ の列では表せません。
]

#stuck[
  #qa(
    [輪の列で、$upright(e)^(ii n theta)$ は複素数なのに、ずれの形として使ってよいのですか。],
    [行列は実対称行列なので、実数の固有ベクトルも選べます。縮退した $j$ と $N - j$ の組を足し引きすると、$cos n theta_j$ と $sin n theta_j$ という実数の形が得られ、こちらを使っても同じことです。複素数の形は、計算（とくに直交の確かめ）が楽になるので使います。第3巻第7節の複素表示と同じ考え方で、実際のずれは、重ね合わせの実部です。],
  )
]

#summary[同じおもりの列の基準振動は、隣どうしの位相が $theta$ ずつずれた正弦関数の形で、角振動数は $omega = 2 sqrt(k \/ m) sin(theta \/ 2)$ と、波長で決まります（分散関係）。]

#part[確認問題]

#exercise("s9.1", [9.1])[
  両端を固定した $N$ 個のおもりの列で、$N = 4$ のとき、4つの基準振動の $theta_j$ と、角振動数が $sqrt(k \/ m)$ の何倍かを求めなさい。

  $sin 18 degree = 0.309$、$sin 36 degree = 0.588$、$sin 54 degree = 0.809$、$sin 72 degree = 0.951$ を使ってかまいません。
]

#exercise("s9.2", [9.2])[
  ステップ2の計算で、$x_n = cos n theta$ を入れても、$x_(n + 1) - 2 x_n + x_(n - 1) = -4 sin^2 (theta \/ 2) x_n$ が成り立つことを確かめなさい。それでも、両端を固定した列の基準振動に $cos n theta$ を使わないのはなぜですか。
]

#exercise("s9.3", [9.3])[
  輪のようにつながった4つのおもりの列について、次の問いに答えなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$theta_j$ と、角振動数が $sqrt(k \/ m)$ の何倍かを、すべての $j$ について求めなさい。縮退しているのはどれですか。],
    [(2)　実数の形で4つの基準振動を書き、どの2つもふつうの内積で直交していることを確かめなさい。],
    [(3)　$j = 1$ と $j = 3$ の複素数の形が、エルミート内積で直交することを確かめなさい。],
  )
]

#exercise("s9.4", [9.4])[
  原子の間隔が $a = 3.0 times 10^(-10) "m"$、$sqrt(k \/ m) = 1.0 times 10^(13) space "s"^(-1)$ の原子の列があるとします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　波長が長いときの $lambda \/ T$（ステップ4）を求めなさい。],
    [(2)　この列の基準振動の角振動数の最大値と、そのときの波長を求めなさい。],
  )
]

#deepdive[
  ステップ5の輪の列は、端のない長い列の、扱いやすい模型としてもよく使われます。原子が多いほど、端の条件は角振動数の並び方をほとんど変えないので、結晶の性質を調べるには、輪にして端をなくしても答えがほとんど変わらないからです。

  2種類の原子が交互に並ぶ列では、分散関係が2本に分かれ、そのあいだに、どの基準振動も現れない角振動数の範囲ができます。

  結晶の原子の振動を学ぶとき（第52巻第5節「格子振動」）に、この構造がふたたび現れます。輪の基準振動で形を分ける方法（離散フーリエ変換）は、第10巻第3節「複素フーリエ級数」で扱います。
]

#part[要点・関連節]

#clear-check(
  ([おもりの列の基準振動が正弦関数の形になることを示し、角振動数を求められる], [ステップ1〜3、格子振動の基準振動の定義、#study-ref("qE9-8")[例題「これまでの結果と比べる」]、図9.1、確認問題9.1・9.2]),
  ([分散関係を導き、波長が長いときと最も短いときのようすを説明できる], [ステップ4、分散関係の定義、図9.2、よくある誤解、確認問題9.4]),
  ([輪の列の基準振動を複素数の形で求め、その直交を確かめられる], [ステップ5・6、手が止まりやすいところ、確認問題9.3]),
)

#nextsec([第10節　連成系の強制振動])[
  ここまでは、外から力を加えない、おもりの列の自由な振動を調べました。最後の節では、連成振動する系を外から周期的な力でゆさぶると、基準振動の角振動数のところで共鳴が起こることを、基準座標を使って示します。
]
