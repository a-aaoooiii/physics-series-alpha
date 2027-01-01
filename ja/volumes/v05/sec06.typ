#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図6.1：長方形 a ≤ x ≤ b, c ≤ y ≤ d を 6 × 4 に分ける。1行（y を決めた行）と、その中の1つの小さな長方形
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let x0 = 0.6
  let y0 = 0.5
  let W = 4.2
  let H = 2.4
  let nx = 6
  let ny = 4
  let dx = W / nx
  let dy = H / ny
  line((-0.3, 0), (x0 + W + 0.7, 0), stroke: (paint: c.ink, thickness: 0.7pt), mark: (end: "stealth", fill: c.ink, scale: 0.45))
  line((0, -0.3), (0, y0 + H + 0.6), stroke: (paint: c.ink, thickness: 0.7pt), mark: (end: "stealth", fill: c.ink, scale: 0.45))
  content((x0 + W + 0.75, 0), anchor: "west", lab(size: 8.5pt)[$x$])
  content((0, y0 + H + 0.65), anchor: "south", lab(size: 8.5pt)[$y$])
  rect((x0, y0 + 2 * dy), (x0 + W, y0 + 3 * dy), fill: c.blue-l, stroke: none)
  rect((x0 + 3 * dx, y0 + 2 * dy), (x0 + 4 * dx, y0 + 3 * dy), fill: c.orange-l, stroke: (paint: c.orange, thickness: 1pt))
  for i in range(nx + 1) {
    line((x0 + i * dx, y0), (x0 + i * dx, y0 + H), stroke: (paint: c.sub, thickness: 0.5pt))
  }
  for j in range(ny + 1) {
    line((x0, y0 + j * dy), (x0 + W, y0 + j * dy), stroke: (paint: c.sub, thickness: 0.5pt))
  }
  for (xx, t) in ((x0, [$a$]), (x0 + W, [$b$])) {
    line((xx, -0.06), (xx, 0.06), stroke: (paint: c.ink, thickness: 0.6pt))
    content((xx, -0.1), anchor: "north", lab(size: 8.5pt)[#t])
  }
  for (yy, t) in ((y0, [$c$]), (y0 + H, [$d$])) {
    line((-0.06, yy), (0.06, yy), stroke: (paint: c.ink, thickness: 0.6pt))
    content((-0.1, yy), anchor: "east", lab(size: 8.5pt)[#t])
  }
  content((x0 + 3.5 * dx, y0 - 0.05), anchor: "north", lab(size: 8pt, fill: c.orange)[$Delta x$])
  content((x0 + W + 0.08, y0 + 2.5 * dy), anchor: "west", lab(size: 8pt, fill: c.blue)[$Delta y$])
})

// 図6.2：三角形 0 ≤ y ≤ x ≤ 1。縦の帯（x を決める）と横の帯（y を決める）
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let S = 2.8
  line((-0.3, 0), (S + 0.7, 0), stroke: (paint: c.ink, thickness: 0.7pt), mark: (end: "stealth", fill: c.ink, scale: 0.45))
  line((0, -0.3), (0, S + 0.6), stroke: (paint: c.ink, thickness: 0.7pt), mark: (end: "stealth", fill: c.ink, scale: 0.45))
  content((S + 0.75, 0), anchor: "west", lab(size: 8.5pt)[$x$])
  content((0, S + 0.65), anchor: "south", lab(size: 8.5pt)[$y$])
  line((0, 0), (S, 0), (S, S), close: true, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.8pt))
  let xv = 0.62 * S
  // 帯の端は、三角形の斜めの辺 y = x にそろえる
  line((xv - 0.06, 0), (xv + 0.06, 0), (xv + 0.06, xv + 0.06), (xv - 0.06, xv - 0.06), close: true, fill: c.blue, stroke: none)
  let yh = 0.28 * S
  line((yh - 0.06, yh - 0.06), (S, yh - 0.06), (S, yh + 0.06), (yh + 0.06, yh + 0.06), close: true, fill: c.orange, stroke: none)
  content((xv, -0.1), anchor: "north", lab(size: 8.5pt, fill: c.blue)[$x$])
  content((yh - 0.1, yh), anchor: "east", lab(size: 8.5pt, fill: c.orange)[$y$])
  content((S, -0.1), anchor: "north", lab(size: 8.5pt)[1])
  line((-0.06, S), (0.06, S), stroke: (paint: c.ink, thickness: 0.6pt))
  content((-0.1, S), anchor: "east", lab(size: 8.5pt)[1])
  content((-0.1, -0.1), anchor: "north-east", lab(size: 8.5pt)[O])
  content((0.42 * S, 0.5 * S), anchor: "south-east", lab(size: 8.5pt)[$y = x$])
})

// 図6.3：四面体 x, y, z ≥ 0, x + y + z ≤ 1。(x, y) を決めた柱は z = 0 から 1 − x − y まで
// 斜めの面は半透明にして、底面（灰色）が透けて見えるようにする。柱は面の上から描く。奥の辺（座標軸の上の辺）は破線
#let fig63 = cetz.canvas(length: 2.6cm, {
  import cetz.draw: *
  let P3(x, y, z) = (y - 0.5 * x, z - 0.35 * x)
  line(P3(1, 0, 0), P3(1.35, 0, 0), stroke: (paint: c.ink, thickness: 0.6pt), mark: (end: "stealth", fill: c.ink, scale: 0.4))
  line(P3(0, 1, 0), P3(0, 1.3, 0), stroke: (paint: c.ink, thickness: 0.6pt), mark: (end: "stealth", fill: c.ink, scale: 0.4))
  line(P3(0, 0, 1), P3(0, 0, 1.25), stroke: (paint: c.ink, thickness: 0.6pt), mark: (end: "stealth", fill: c.ink, scale: 0.4))
  content(P3(1.42, 0, 0), anchor: "north-east", lab(size: 8.5pt)[$x$])
  content(P3(0, 1.35, 0), anchor: "west", lab(size: 8.5pt)[$y$])
  content(P3(0, 0, 1.3), anchor: "south", lab(size: 8.5pt)[$z$])
  line(P3(0, 0, 0), P3(1, 0, 0), P3(0, 1, 0), close: true, fill: c.line, stroke: none)
  let px = 0.2
  let py = 0.45
  let top = P3(px, py, 1 - px - py)
  let foot = P3(px, py, 0)
  line(P3(1, 0, 0), P3(0, 1, 0), P3(0, 0, 1), close: true, fill: c.blue-l.transparentize(45%), stroke: (paint: c.blue, thickness: 0.8pt))
  line(foot, top, stroke: (paint: c.red, thickness: 1.6pt))
  circle(foot, radius: 0.02, fill: c.red, stroke: none)
  for e in ((P3(0, 0, 0), P3(1, 0, 0)), (P3(0, 0, 0), P3(0, 1, 0)), (P3(0, 0, 0), P3(0, 0, 1))) {
    line(..e, stroke: (paint: c.ink, thickness: 0.6pt, dash: "dashed"))
  }
  line(top, (0.74, 0.56), stroke: (paint: c.red, thickness: 0.5pt))
  content((0.76, 0.56), anchor: "west", lab(size: 8pt, fill: c.red)[$z = 1 - x - y$])
  line(foot, (0.74, -0.24), stroke: (paint: c.red, thickness: 0.5pt))
  content((0.76, -0.24), anchor: "west", lab(size: 8pt, fill: c.red)[$(x, y)$])
  content((P3(1, 0, 0).at(0) - 0.03, P3(1, 0, 0).at(1)), anchor: "east", lab(size: 8pt)[1])
  content((P3(0, 1, 0).at(0), P3(0, 1, 0).at(1) + 0.04), anchor: "south-west", lab(size: 8pt)[1])
  content((P3(0, 0, 1).at(0) - 0.04, P3(0, 0, 1).at(1)), anchor: "east", lab(size: 8pt)[1])
  content((-0.04, 0.03), anchor: "south-east", lab(size: 8pt)[O])
})

// 図6.4：極座標の格子（円は Δr = 0.9 ごと、半直線は 18° ごと）。
// 半径 r と r + Δr の円、角 φ と φ + Δφ の半直線で囲まれた小片（青）。内側の弧（赤）の長さが r Δφ
#let fig64 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R1 = 1.8
  let R2 = 2.7
  let a1 = 36deg
  let a2 = 54deg
  let pt(r, a) = (r * calc.cos(a), r * calc.sin(a))
  let N = 16
  let inner = range(N + 1).map(i => pt(R1, a1 + (a2 - a1) * i / N))
  let outer = range(N + 1).map(i => pt(R2, a2 - (a2 - a1) * i / N))
  line(..inner, ..outer, close: true, fill: c.blue-l, stroke: (paint: c.blue, thickness: 1pt))
  for r in (0.9, 1.8, 2.7, 3.6) {
    arc((0, 0), start: 0deg, stop: 90deg, radius: r, anchor: "origin", stroke: (paint: c.sub, thickness: 0.5pt))
  }
  for k in range(6) {
    line((0, 0), pt(3.6, 18deg * k), stroke: (paint: c.sub, thickness: 0.5pt))
  }
  line(..inner, stroke: (paint: c.red, thickness: 1.6pt))
  line((-0.3, 0), (4.1, 0), stroke: (paint: c.ink, thickness: 0.7pt), mark: (end: "stealth", fill: c.ink, scale: 0.45))
  line((0, -0.3), (0, 4.0), stroke: (paint: c.ink, thickness: 0.7pt), mark: (end: "stealth", fill: c.ink, scale: 0.45))
  content((4.15, 0), anchor: "west", lab(size: 8.5pt)[$x$])
  content((0, 4.05), anchor: "south", lab(size: 8.5pt)[$y$])
  content((-0.1, -0.1), anchor: "north-east", lab(size: 8.5pt)[O])
  arc((0, 0), start: 0deg, stop: 36deg, radius: 0.45, anchor: "origin", stroke: (paint: c.ink, thickness: 0.7pt))
  content(pt(0.58, 14deg), anchor: "west", lab(size: 8pt)[$phi$])
  arc((0, 0), start: 36deg, stop: 54deg, radius: 0.72, anchor: "origin", stroke: (paint: c.ink, thickness: 0.9pt))
  content(pt(0.8, 66deg), anchor: "south-west", box(fill: white, inset: 1pt, lab(size: 8pt)[$Delta phi$]))
  content(pt(1.62, 63deg), anchor: "east", box(fill: white, inset: 1pt, lab(size: 8pt, fill: c.red)[$r Delta phi$]))
  content((1.92, 1.2), anchor: "west", box(fill: white, inset: 1pt, lab(size: 8pt, fill: c.blue)[$Delta r$]))
})

#opener(no: 6, title: [重積分], subtitle: [平面や空間に広がった量を、細かく分けて足し合わせる])

#goals(time: [90〜110分],
  [#strong[重積分]の意味を説明し、長方形でない領域でも、範囲に注意して#strong[累次積分]（1つの変数ずつの積分）で計算できる],
  [空間の領域の上の#strong[体積積分]を、3回の累次積分で計算できる],
  [#strong[極座標]を使い、面積要素 $r dif r dif phi$ を小さな扇形の面積から導いて、円の上の積分に使える],
)

#prereq[第1巻第5節（定積分、微積分の基本定理）、第1巻第6節（置換積分）、第2巻第3節（弧度法）、第2巻第6節（極形式）、高校の数学「扇形の面積」（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

ここまでは、質点や、いくつかの質点の集まりを扱ってきました。じっさいの物体は、質量が連続的に広がっています。

たとえば、厚さが場所によって違う板の質量を求めるには、板を小さな部分に分け、それぞれの質量を足し合わせます。

第1巻第5節では、直線の上の区間を細かく分けて足し合わせ、定積分を作りました。この節では、同じ考えを、平面や空間の領域に広げます。

分ける向きが2つ（平面）や3つ（空間）になりますが、計算は、1つの変数ずつの定積分をくり返せば済みます。

最後に、円のような形に合った分け方として、極座標を導入します。

#recall(src: [第1巻第5・6節、第2巻第3・6節、高校の数学])[
  - 定積分（第1巻第5節）：区間 $a <= x <= b$ を $n$ 等分し、幅を $Delta x$、$k$ 番目の点を $x_k$ として、$integral_a^b f(x) dif x = lim_(n -> infinity) sum_(k=0)^(n-1) f(x_k) Delta x$ です。$F' = f$ となる $F$ を使うと、$integral_a^b f(x) dif x = F(b) - F(a)$ です（微積分の基本定理）。
  - 置換積分（第1巻第6節）：$u = g(x)$ とおくと、$integral_a^b f(g(x)) g'(x) dif x = integral_(g(a))^(g(b)) f(u) dif u$ です。
  - 弧度法（第2巻第3節）：角を「弧の長さ $div$ 半径」で表します（単位 rad）。1周は $2 pi$~rad です。
  - 扇形の面積（高校の数学）：半径 $r$、中心角 $theta$（rad）の扇形の面積は、円の面積 $pi r^2$ の $theta \/ (2 pi)$ 倍なので、$(1 \/ 2) r^2 theta$ です。
  - 極形式（第2巻第6節）：絶対値 $r$、偏角 $theta$ の複素数は、$r (cos theta + ii sin theta)$ と書けました。
]

#part[長方形の上の重積分]

#step(1, [板を小さな長方形に分けて足す])[
  横 2 m、縦 1 m の長方形の板を、$0 <= x <= 2$、$0 <= y <= 1$（単位は m）に置きます。板の 1 m² あたりの質量が、場所によって $sigma(x, y) = 1 + x y$（kg/m²）と変わるとします。

  板の質量を求めるために、$x$ の区間を $n$ 等分、$y$ の区間を $n$ 等分し、板を $n^2$ 個の小さな長方形に分けます。

  1つの面積は $Delta A = Delta x Delta y$ です。小さな長方形の中では $sigma$ はほとんど変わらないので、その質量は、左下の角の点 $(x_i, y_j) = (i Delta x, j Delta y)$ での値を使って $sigma(x_i, y_j) Delta x Delta y$ で近似できます。全部を足した
  $ sum_(j=0)^(n-1) sum_(i=0)^(n-1) sigma(x_i, y_j) Delta x Delta y $
  は板の質量の近似で、$n$ を大きくするほど本当の質量に近づきます。
]

#definition(title: [定義　重積分])[
  $x y$ 平面の長方形の領域 $D$ を、上のように $n^2$ 個の小さな長方形に分けます。関数 $f(x, y)$ について、和の極限
  $ integral.double_D f(x, y) dif A = lim_(n -> infinity) sum_(j=0)^(n-1) sum_(i=0)^(n-1) f(x_i, y_j) Delta x Delta y $
  を、$D$ の上の $f$ の#strong[重積分]（multiple integral）と呼びます。

  $dif A$ は小さな長方形の面積 $Delta A = Delta x Delta y$ の名残で、$dif x dif y$ とも書きます。2変数の重積分を2重積分とも呼びます。
]

定積分が「グラフと横軸のあいだの面積」だったように、$f >= 0$ のとき、重積分は「曲面 $z = f(x, y)$ と、$x y$ 平面の上の領域 $D$ のあいだの立体の体積」です。

小さな長方形を底面とする細い柱の体積 $f(x_i, y_j) Delta x Delta y$ を足しているからです。$f = 1$ なら、重積分は $D$ の面積そのものです。

#zu("6.1", fig61, [長方形 $a <= x <= b$、$c <= y <= d$ を小さな長方形に分ける。$y$ を決めた1行（青）の中で $x$ について足し、それを $y$ について足す。橙は1つの小さな長方形（面積 $Delta x Delta y$）。])

#step(2, [1行ずつ足す])[
  2~重の和は、足す順番を選べます。まず $y_j$ を決めて、その1行（図6.1の青）の中で $i$ について足すと、
  $ sum_(i=0)^(n-1) f(x_i, y_j) Delta x $
  は、$n$ を大きくすると、$y = y_j$ と決めたときの $x$ についての定積分 $integral_a^b f(x, y_j) dif x$ に近づきます。この値は $y_j$ によるので、$g(y_j)$ と書きます。

  次に、それに $Delta y$ をかけて $j$ について足した $sum_j g(y_j) Delta y$ は、$n$ を大きくすると $integral_c^d g(y) dif y$ に近づきます。

  こうして、重積分は、1つの変数ずつの定積分を2回くり返して計算できます。厳密には、2つの極限を1つずつとってよいことを確かめる必要があります。

  $f$ がなめらかに変わる関数なら、小さな長方形の中での $f$ の値の違いが、分け方を細かくすればいくらでも小さくなるので、そうしてよいことが示せます。
]

#definition(title: [定義　累次積分])[
  ほかの変数を決めて1つの変数について積分し、その結果を次の変数について積分する、という計算をくり返すことを、#strong[累次積分]（iterated integral）と呼びます。
  $ integral_c^d (integral_a^b f(x, y) dif x) dif y $
  のように書きます。かっこを省いて $integral_c^d integral_a^b f(x, y) dif x dif y$ とも書き、このときは内側の積分記号と $dif x$、外側の積分記号と $dif y$ が組になります。
]

#theorem(title: [重積分と累次積分])[
  $f(x, y)$ がなめらかに変わる関数なら、長方形 $D$：$a <= x <= b$、$c <= y <= d$ の上の重積分は、どちらの順の累次積分でも計算でき、同じ値になります。
  $ integral.double_D f dif A = integral_c^d (integral_a^b f(x, y) dif x) dif y = integral_a^b (integral_c^d f(x, y) dif y) dif x $
]

#example("read-13",title: [場所によって重さの違う板])[
  ステップ1の板の質量を求めます。先に $x$ で積分すると、内側の積分では $y$ を定数として扱い
  $ integral_0^2 (1 + x y) dif x = [x + 1 / 2 x^2 y]_(x=0)^2 = 2 + 2 y $
  です。これを $y$ で積分すると、$integral_0^1 (2 + 2 y) dif y = [2 y + y^2]_0^1 = 3$ で、質量は 3 kg です。先に $y$ で積分しても
  $ integral_0^2 (integral_0^1 (1 + x y) dif y) dif x = integral_0^2 (1 + x / 2) dif x = [x + x^2 / 4]_0^2 = 3 $
  で、同じ値になります。
]

#part[長方形でない領域]

$D$ が長方形でないときは、$D$ を囲む長方形をとり、$D$ の外では $f$ を0として、同じ和の極限で重積分を定めます。

0 にした $f$ は $D$ の境目でとぶことがありますが、境目がなめらかな曲線（三角形の辺のように、いくつかつないだものでもよい）なら、境目にかかる小さな長方形は、数がおよそ $n$ に比例し、1つの面積が $n^2$ に反比例します。

境目にかかる長方形について和をとると、その値は$1 \/ n$に比例して0に近づくので、積分の値は変わりません。ステップ2の考え方で $f$ の値の違いが小さくならないのは、この境目の長方形だけなので、$D$ の中で $f$ がなめらかに変わるなら、どちらの順の累次積分でも計算できます。

#step(3, [範囲が変わる累次積分])[
  三角形 $D$：$0 <= y <= x <= 1$ を考えます（図6.2）。$x$ を決めると、$D$ の中の点の $y$ は 0 から $x$ まで動きます（縦の帯）。

  そこで、内側で $y$ について 0 から $x$ まで積分し、外側で $x$ について 0 から 1 まで積分します。
  $ integral.double_D f dif A = integral_0^1 (integral_0^x f(x, y) dif y) dif x $
  順番を入れかえて、$y$ を先に決めると、$x$ は $y$ から 1 まで動きます（横の帯）。$y$ は 0 から 1 までなので
  $ integral.double_D f dif A = integral_0^1 (integral_y^1 f(x, y) dif x) dif y $
  です。内側の積分の範囲は外側の変数で変わり、外側の積分の範囲はただの数になります。たとえば $f = 1$ とすると、$integral_0^1 x dif x = 1 \/ 2$ で、三角形の面積が得られます。
]

#zu("6.2", fig62, [三角形 $0 <= y <= x <= 1$（灰色）。$x$ を決めると、$y$ は 0 から $x$ まで（青の縦の帯）。$y$ を決めると、$x$ は $y$ から 1 まで（橙の横の帯）。])

#example("read-14",title: [三角形の上の重積分])[
  三角形 $D$：$0 <= y <= x <= 1$ の上で、$f(x, y) = x y$ を積分します。$x$ を外側にすると
  $ integral_0^1 (integral_0^x x y dif y) dif x = integral_0^1 x dot x^2 / 2 dif x = [x^4 / 8]_0^1 = 1 / 8 $
  です。$y$ を外側にすると、内側は $integral_y^1 x y dif x = y (1 - y^2) \/ 2$ なので
  $ integral_0^1 (y - y^3) / 2 dif y = 1 / 2 (1 / 2 - 1 / 4) = 1 / 8 $
  で、同じ値になります。
]

#part[体積積分]

#step(4, [空間の領域を小さな直方体に分ける])[
  空間の領域 $V$ でも同じです。$V$ を、辺の長さが $Delta x$、$Delta y$、$Delta z$ の小さな直方体（体積 $Delta V = Delta x Delta y Delta z$）に分け、各直方体の1点での $f(x, y, z)$ の値と $Delta V$ の積を足して、分け方を細かくした極限をとります。

  計算は、3つの変数について1つずつ積分する累次積分でできます。
]

#definition(title: [定義　体積積分])[
  空間の領域 $V$ の上の重積分
  $ integral.triple_V f(x, y, z) dif V $
  を、#strong[体積積分]（volume integral）と呼びます。3重積分とも呼びます。

  $dif V$ は $dif x dif y dif z$ とも書きます。$f = 1$ なら $V$ の体積、$f$ が 1 m³ あたりの質量（密度）なら $V$ の中の質量です。
]

#example("read-15",title: [四面体の体積])[
  $x >= 0$、$y >= 0$、$z >= 0$、$x + y + z <= 1$ で表される四面体の体積を求めます（図6.3）。$(x, y)$ を決めると、$z$ は 0 から $1 - x - y$ まで動きます。

  底面の三角形の中で、$x$ を決めると $y$ は 0 から $1 - x$ まで、$x$ は 0 から 1 までです。

  いちばん内側の積分は $integral_0^(1 - x - y) dif z = 1 - x - y$ です。次の積分は
  $ integral_0^(1 - x) (1 - x - y) dif y = [(1 - x) y - y^2 / 2]_0^(1 - x) = (1 - x)^2 / 2 $
  で、最後の積分は
  $ integral_0^1 (1 - x)^2 / 2 dif x = [-(1 - x)^3 / 6]_0^1 = 1 / 6 $
  です。角錐の体積の公式「底面積 $times$ 高さ $div 3$」で計算した $(1 \/ 2) times 1 div 3 = 1 \/ 6$ と一致します。
]

#zu("6.3", fig63, [四面体 $x, y, z >= 0$、$x + y + z <= 1$（斜めの面は青、透かして描いた）。底面の三角形（灰色）の点 $(x, y)$ を決めると、その上の柱（赤）は $z = 0$ から斜めの面の $z = 1 - x - y$ まで。])

#misread[
  「累次積分の順番を入れかえるときは、範囲はそのままでよい」は誤りです。長方形でない領域では、順番を入れかえると範囲が変わります。

  ステップ3の三角形では、$integral_0^1 integral_0^x dots.c dif y dif x$ が $integral_0^1 integral_y^1 dots.c dif x dif y$ になります。入れかえるときは、まず領域の図をかいて、帯の向きを変えて読み直します。
]

#part[極座標]

#step(5, [距離と角で点を表す])[
  平面の点 P を、原点 O からの距離 $r$ と、$x$ 軸の正の向きから反時計回りに測った O から P への向きの角 $phi$ で表します。三角関数の定義から
  $ x = r cos phi, quad y = r sin phi $
  で、逆に $r = sqrt(x^2 + y^2)$ です。複素数の極形式で、絶対値と偏角を使ったのと同じ考えです。O 以外の点は、$r > 0$、$0 <= phi < 2 pi$ の組でただ1通りに表せます。
]

#definition(title: [定義　極座標])[
  平面の点を、原点からの距離 $r$ と、$x$ 軸から測った角 $phi$ の組 $(r, phi)$ で表すことを、#strong[極座標]（polar coordinates）と呼びます。

  $x = r cos phi$、$y = r sin phi$ です。
]

#step(6, [小さな扇形の面積])[
  円のような形の領域では、縦横の線よりも、O を中心とする円（$r$ が一定）と、O から出る半直線（$phi$ が一定）で分けるほうが、領域の形に合います（図6.4）。

  半径 $r$ と $r + Delta r$ の円、角 $phi$ と $phi + Delta phi$ の半直線で囲まれた小片の面積は、扇形の面積の差なので
  $ 1 / 2 (r + Delta r)^2 Delta phi - 1 / 2 r^2 Delta phi = r Delta r Delta phi + 1 / 2 (Delta r)^2 Delta phi $
  です。2つ目の項は1つ目の項の $Delta r \/ (2 r)$ 倍です。O のすぐ近くの小片では、この比は細かく分けても小さくなりません。

  けれども、2つ目の項を全部の小片で足すと、半径 $R$ の円なら、小片1つ分の $(1 \/ 2) (Delta r)^2 Delta phi$ に小片の数 $(R \/ Delta r) times (2 pi \/ Delta phi)$ をかけた $pi R Delta r$ で、$Delta r$ を小さくすると0に近づきます。

  そのため、和の極限では1つ目の項だけが残ります。小片は、たて $Delta r$、よこ $r Delta phi$（半径 $r$ の弧の長さ）の、ほぼ長方形とみなせます。
]

#zu("6.4", fig64, [極座標による分け方。半径 $r$ と $r + Delta r$ の円、角 $phi$ と $phi + Delta phi$ の半直線で囲まれた小片（青）は、たて $Delta r$、よこ $r Delta phi$（内側の弧、赤）のほぼ長方形で、面積は $r Delta r Delta phi$ に近い。])

#theorem(title: [極座標による重積分])[
  $f$ が平面の領域 $D$ でなめらかに変わるなら、$D$ の上の重積分は、極座標で
  $ integral.double_D f(x, y) dif A = integral.double_D f(r cos phi, r sin phi) r dif r dif phi $
  と計算できます。右辺は、$D$ の点を表す $r$ と $phi$ の範囲で累次積分にします。小さな部分の面積 $dif A$ を面積要素（area element）と呼び、極座標の面積要素は $dif A = r dif r dif phi$ です。
]

#readeq[
  - #strong[意味]：同じ $Delta r$、$Delta phi$ でも、O から遠い小片ほど面積が大きいので、$r$ がかかります。
  - #strong[符号]：$r >= 0$ なので、$Delta r$、$Delta phi$ を正にとれば、小片の面積 $r Delta r Delta phi$ は負になりません。
  - #strong[単位]：$phi$ は単位のない数なので、$r dif r dif phi$ の単位は $"m" times "m" = "m"^2$ で、面積の単位とそろいます。$dif r dif phi$ だけでは m で、面積になりません。
  - #strong[確かめ]：半径 $R$ の円の面積は、$r$ が 0 から $R$、$phi$ が 0 から $2 pi$ なので
    $ integral_0^(2 pi) (integral_0^R r dif r) dif phi = integral_0^(2 pi) R^2 / 2 dif phi = pi R^2 $
    で、よく知っている値と一致します。
]

#example("read-16",title: [半球の体積])[
  半径 $R$ の半球は、円 $x^2 + y^2 <= R^2$ の上の、曲面 $z = sqrt(R^2 - x^2 - y^2)$ の下の部分です。その体積は、円の上の重積分で、極座標では $sqrt(R^2 - r^2)$ を使って
  $ integral_0^(2 pi) (integral_0^R sqrt(R^2 - r^2) r dif r) dif phi $
  です。内側の積分は、$u = R^2 - r^2$ とおくと $dif u = -2 r dif r$ で、$r = 0$ のとき $u = R^2$、$r = R$ のとき $u = 0$ なので
  $ integral_0^R sqrt(R^2 - r^2) r dif r = 1 / 2 integral_0^(R^2) sqrt(u) dif u = 1 / 2 [2 / 3 u^(3 \/ 2)]_0^(R^2) = R^3 / 3 $
  です（1つ目の等号では、$r dif r = -(1 \/ 2) upright(d) u$ のマイナスを、積分の下端と上端の入れかえで消しました）。外側の積分で $2 pi$ 倍して、体積は $(2 \/ 3) pi R^3$ です。

  球の体積 $(4 \/ 3) pi R^3$ のちょうど半分になっています。
]

#stuck[
  #qa(
    [$dif A = upright(d) x dif y$ と $dif A = r dif r dif phi$ は、同じ面積なのに、なぜ形が違うのですか。],
    [分け方が違うからです。$dif x dif y$ は、縦横の線で分けた小さな長方形の面積です。$r dif r dif phi$ は、円と半直線で分けた小片の面積です。どちらの分け方でも、細かくした極限では同じ重積分になります。極座標で計算するときに $r$ をかけ忘れるのは、よくある間違いです。],
  )
]

#summary[重積分は小さな面積・体積ごとの値の和の極限で、累次積分で計算します。\ 極座標の面積要素は $dif A = r dif r dif phi$ です。]

#exercise("E6-0", [三角形の中にある質量],kind:[例題])[
1~m² あたりの質量が一定の $sigma$ で、$x>=0,y>=0,2x+y<=a$ の三角形を切り出します（$a>0$）。先に $y$ について積分して質量を求め、面積から確かめましょう。
]

#part[確認問題]

#exercise("s6.1", [6.1])[
  長方形 $D$：$0 <= x <= 3$、$0 <= y <= 2$ を考えます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$integral.double_D (x + 2 y) dif A$ を、$x$ を先に積分する順と、$y$ を先に積分する順の両方で計算し、一致することを確かめなさい。],
    [(2)　$integral.double_D x y^2 dif A$ が、$(integral_0^3 x dif x)(integral_0^2 y^2 dif y)$ に等しくなることを、累次積分から説明し、値を求めなさい。],
  )
]

#exercise("s6.2", [6.2])[
  2つの曲線 $y = x^2$ と $y = x$ で囲まれた領域 $D$（$0 <= x <= 1$ で、$x^2 <= y <= x$）を考えます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$D$ の面積を、$x$ を外側にした累次積分で求めなさい。],
    [(2)　$integral.double_D x dif A$ を求めなさい。],
    [(3)　$y$ を外側にするとき、$y$ を決めると $x$ はどこからどこまで動きますか。その累次積分で、(1) の面積を計算し直しなさい。],
  )
]

#exercise("s6.3", [6.3])[
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　1辺 $a$ の立方体 $0 <= x, y, z <= a$ の密度（1 m³ あたりの質量）が、高さとともに $rho = rho_0 (1 + z \/ a)$ と変わります。立方体の質量を $rho_0$ と $a$ で表しなさい。また、$rho_0 = 1.0 times 10^3$~kg/m³、$a = 0.20$~m のときの値を求めなさい。],
    [(2)　四面体 $V$ を $x,y,z>=0$、$x+y+z<=1$ で定めます。この中で、$integral.triple_V z dif V$ を求めなさい。],
  )
]

#exercise("s6.4", [6.4])[
  半径 $R$ の円板 $D$：$x^2 + y^2 <= R^2$ を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　円板の 1 m² あたりの質量が、中心からの距離 $r$ とともに $sigma = sigma_0 (1 - r \/ R)$ と変わります。円板の質量を求め、どこでも $sigma_0$ の円板の質量の何倍かを答えなさい。],
    [(2)　半径 $r$ と $r + Delta r$ の円、角 $phi$ と $phi + Delta phi$ の半直線で囲まれた小片の面積を、扇形の面積の差として求めなさい。$r = 2.0$~m、$Delta r = 0.10$~m、$Delta phi = 0.050$~rad のときの値を $r Delta r Delta phi$ と比べ、差が $r Delta r Delta phi$ の#box[#set text(cjk-latin-spacing: none);何%]かを答えなさい。],
  )
]

#deepdive[
  重積分と累次積分の定理には、$f$ がなめらかに変わるという条件がありました。この条件がないと、順番によって値が変わることがあります。

  たとえば正方形 $0 <= x, y <= 1$ の上の $f = (x^2 - y^2) \/ (x^2 + y^2)^2$ は、原点の近くで限りなく大きくなり、$y$ を先に積分すると $pi \/ 4$、$x$ を先に積分すると $-pi \/ 4$ になります。

  また、極座標は、$integral_(-infinity)^infinity upright(e)^(-x^2) dif x = sqrt(pi)$ という大事な積分を、平面全体の上の重積分に直して求めるのにも使います（第10巻第7節「ガウス関数と幅」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([重積分の意味を説明し、累次積分で計算できる], [ステップ1・2、重積分の定義、図6.1、累次積分の定義、定理「重積分と累次積分」、#study-ref("read-13")[解説例「場所によって重さの違う板」]、確認問題6.1]),
  ([長方形でない領域の重積分を、範囲に注意して計算できる], [ステップ3、図6.2、#study-ref("read-14")[解説例「三角形の上の重積分」]、よくある誤解、確認問題6.2]),
  ([体積積分を3回の累次積分で計算できる], [ステップ4、体積積分の定義、#study-ref("read-15")[解説例「四面体の体積」]、図6.3、確認問題6.3]),
  ([極座標の面積要素を導き、円の上の積分に使える], [ステップ5・6、極座標の定義、図6.4、定理「極座標による重積分」、式を読む、#study-ref("read-16")[解説例「半球の体積」]、手が止まりやすいところ、確認問題6.4]),
)

#nextsec([第7節　座標変換とヤコビアン])[
  極座標では、面積要素に $r$ がかかりました。次の節では、空間の座標（円筒座標と球座標）についても、小さな部分の体積を求めます。

  さらに、どんな座標の取りかえでも、面積や体積の倍率を偏微分から計算できる一般の方法を作ります。
]
]
