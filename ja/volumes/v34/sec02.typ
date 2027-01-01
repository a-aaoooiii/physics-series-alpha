#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図2.1：崩壊するまでの時間の分布。幅0.5τ の区間ごとの「確率 ÷ 幅」の柱と、確率密度関数(1/τ)e^(−t/τ)。
// 塗った部分の面積が、τ ≤ T ≤ 2τ となる確率。
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.45
  let sy = 2.6
  // 柱
  for i in range(8) {
    let t0 = 0.5 * i
    let t1 = t0 + 0.5
    let h = (calc.exp(-t0) - calc.exp(-t1)) / 0.5
    rect((t0 * sx, 0), (t1 * sx, h * sy), fill: c.gray-l, stroke: 0.5pt + c.sub)
  }
  // 塗る部分（τ ≤ t ≤ 2τ）
  line((1.0 * sx, 0), ..range(31).map(i => { let t = 1.0 + i / 30; (t * sx, calc.exp(-t) * sy) }), (2.0 * sx, 0), close: true, fill: c.blue-l, stroke: none)
  fplot(t => calc.exp(-t), 0, 4.2, sx: sx, sy: sy, stroke: 1.3pt + c.blue)
  line((0, 0), (4.5 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  line((0, 0), (0, 1.2 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((4.52 * sx, 0), anchor: "west", lab(size: 8pt)[$t$])
  content((0.05, 1.22 * sy), anchor: "south-west", lab(size: 8pt)[$p(t)$])
  for (t, s) in ((1, [$tau$]), (2, [$2 tau$]), (3, [$3 tau$]), (4, [$4 tau$])) {
    line((t * sx, 0), (t * sx, -0.08), stroke: 0.5pt + c.sub)
    content((t * sx, -0.12), anchor: "north", lab(size: 8pt)[#s])
  }
  line((0, 1.0 * sy), (-0.08, 1.0 * sy), stroke: 0.5pt + c.sub)
  content((-0.12, 1.0 * sy), anchor: "east", lab(size: 8pt)[$1 slash tau$])
  content((1.5 * sx, 0.12 * sy), lab(size: 8pt, fill: c.blue)[面積])
  content((1.05 * sx, 0.75 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$p(t) = (1 slash tau) upright(e)^(-t slash tau)$])
})

// 図2.2：でたらめな時刻に見た単振動の位置の確率密度p(x) = 1/(π√(A² − x²))。折り返し点 ±Aの近くで大きい。
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.2
  let sy = 2.0
  line((-1.35 * sx, 0), (1.45 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  line((0, 0), (0, 1.25 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((1.47 * sx, 0), anchor: "west", lab(size: 8pt)[$x$])
  content((0.05, 1.27 * sy), anchor: "south-west", lab(size: 8pt)[$p(x)$])
  let x1 = calc.sqrt(1 - calc.pow(1 / (calc.pi * 1.15), 2))
  fplot(x => 1 / (calc.pi * calc.sqrt(1 - x * x)), -x1, x1, sx: sx, sy: sy, n: 120, stroke: 1.3pt + c.blue)
  line((-1 * sx, 0), (-1 * sx, 1.2 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line((1 * sx, 0), (1 * sx, 1.2 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  content((-1 * sx, -0.08), anchor: "north", lab(size: 8pt)[$-A$])
  content((1 * sx, -0.08), anchor: "north", lab(size: 8pt)[$A$])
  content((0, -0.08), anchor: "north", lab(size: 8pt)[0])
  content((0.06, 1 / calc.pi * sy + 0.2), anchor: "south-west", lab(size: 8pt)[$1 slash (pi A)$])
  content((1.06 * sx, 0.9 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[折り返し点の近くに長くいる])
})

#opener(no: 2, title: [確率変数と分布], subtitle: [結果を数で表し、その数の出やすさを関数で書く])

#goals(time: [70〜90~分],
  [#strong[確率変数]とその分布を定義し、確率の和が1になることを使える],
  [#strong[確率密度関数]から、値がある範囲に入る確率を、積分で求められる],
  [確率変数を取り替えたときの確率密度関数を求められる],
)

#prereq[第1節（確率、条件付き確率）、第1巻第5・6節（定積分、置換積分）、第2巻第1〜3節（1~次の近似、指数関数、崩壊の式、逆三角関数）。下の「思い出そう」で確認します。]

#part[なぜこれが必要？]

物理で知りたい結果は、たいてい数です。原子核が崩壊するまでの時間、分子の速さ、測った長さ。そこで、試行の結果を数で表し、その数がどの値をどれだけとりやすいかを、関数で書きます。

崩壊するまでの時間のように、連続な値をとる量では、ちょうど1.000… 秒で崩壊する確率は0です。そのような量の確率を、どう表せばよいでしょうか。

#recall(src: [第1節、第1巻第5・6節、第2巻第1〜3節])[
  - 確率（第1節）：$0 <= P(A) <= 1$、$P(Omega) = 1$で、排反な事象の確率は足し合わせられます。$P(B)>0$なら条件付き確率は$P(A | B) = P(A inter B) slash P(B)$です。
  - 定積分（第1巻第5節）：$integral_a^b f(x) dif x$は、$f$のグラフと$x$軸ではさまれた部分の面積（符号つき）で、$f$の原始関数$F$を使って$F(b) - F(a)$です。逆に、$dif slash upright(d) x integral_a^x f(x') dif x' = f(x)$です。
  - 置換積分（第1巻第6節）：$x = x(y)$とおくと、$dif x = (dif x slash upright(d) y) dif y$として積分の変数を取り替えられます。
  - 1次の近似（第2巻第1節）：$h$が小さいとき、$f(a + h) approx f(a) + f'(a) h$です。
  - 崩壊の式（第2巻第2節）：放射性の原子核の数は$N(t) = N_0 upright(e)^(-lambda t)$で減ります。$lambda$は崩壊の定数で、半減期は$(ln 2) slash lambda$です。
  - 逆三角関数（第2巻第3節）：$abs(x) < a$で$integral dif x slash sqrt(a^2 - x^2) = arcsin (x slash a) + C$です。
]

#part[確率変数]

#step(1, [結果に数を割り当てる])[
  サイコロの目、3~個の原子核のうち崩壊した数（第1節の確認問題1.3）のように、試行の結果によって値が決まる数を考えます。

  このような数を、大文字で$X$のように書き、とる値を小文字で$x$と書きます。

  とりうる値が$x_1, x_2, dots$と飛び飛びなら、それぞれの値をとる確率$p_k = P(X = x_k)$の並びを、$X$の#strong[分布]と呼びます。

  $X = x_1$、$X = x_2$、… は互いに排反で、合わせると全事象なので
  $ sum_k p_k = 1 $
  です。確認問題1.3の崩壊した数なら、$x = 0, 1, 2, 3$の確率は$0.512$、$0.384$、$0.096$、$0.008$で、和は1です。
]

#definition(title: [定義　確率変数])[
  試行の結果ごとに1つの数が決まるとき、その数を#strong[確率変数]（random variable）と呼びます。

  確率変数$X$がそれぞれの値（または値の範囲）をとる確率の割り当て方を、$X$の#strong[分布]（distribution）と呼びます。
]

#part[確率密度関数]

#step(2, [区間に割り当てて、幅で割る])[
  崩壊までの時間$T$は連続な値をとるので、区間に入る確率を考えます。

  時間を幅$Delta t$の区間に分け、各区間に入る確率を幅で割った柱を描きます（図2.1の灰色の柱）。

  幅を狭めると、柱の上端は曲線$p(t)$に近づきます。

  柱の面積はその区間に入る確率です。幅を0に近づけると、面積の和は定積分
  $ P(a <= T <= b) = integral_a^b p(t) dif t $
  になります。
]

#zu("2.1", fig21, [崩壊するまでの時間の分布（$tau$はステップ3の平均寿命）。灰色の柱は、幅$0.5 tau$の区間に入る確率を幅で割ったもの。曲線が確率密度関数、塗った部分の面積が$tau <= T <= 2 tau$の確率。])

#definition(title: [定義　確率密度関数])[
  連続な値をとる確率変数$X$について、すべての$a <= b$で
  $ P(a <= X <= b) = integral_a^b p(x) dif x $
  となる関数$p(x)$を、$X$の#strong[確率密度関数]（probability density function）と呼びます。

  $p(x) >= 0$で、全体の確率が1なので$integral_(-infinity)^infinity p(x) dif x = 1$です。
]

#readeq[
  - #strong[小さな区間]：幅$Delta x$が十分小さければ、区間に入る確率は約$p(x) Delta x$です。$p(x)$そのものは確率ではなく、「単位幅あたりの確率」です。
  - #strong[単位]：$x$の単位がsなら、$p(x)$の単位は1/sです。単位幅あたりの確率なので、せまい区間に確率が集まると、$p(x)$は1より大きくもなります。
  - #strong[1~点の確率]：$a = b$とおくと積分は0なので、$P(X = a) = 0$です。$<=$と$<$のどちらで区間を書いても、確率は変わりません。
]

#step(3, [崩壊するまでの時間])[
  第2巻の崩壊の式から、1つの原子核が時刻$t$まで崩壊しない確率は$P(T>t)=upright(e)^(-lambda t)$です。

  $tau = 1 slash lambda$とおくと（$tau$を平均寿命と呼びます。その理由は第3節で見ます）
  $ P(t < T <= t + dif t) = upright(e)^(-t slash tau) - upright(e)^(-(t + dif t) slash tau) approx -((dif) / (dif t) upright(e)^(-t slash tau)) dif t = 1 / tau upright(e)^(-t slash tau) dif t $
  です（$approx$は$dif t$について1次の近似）。これが$p(t) dif t$なので、確率密度関数は
  $ p(t) = 1 / tau upright(e)^(-t slash tau) quad (t >= 0), quad p(t) = 0 quad (t < 0) $
  です。積分すると$integral_0^infinity (1 slash tau) upright(e)^(-t slash tau) dif t = [-upright(e)^(-t slash tau)]_0^infinity = 1$で、全体の確率は1です。この分布を#strong[指数分布]（exponential distribution）と呼びます。
]

#example("read-2",split:false,title: [半減期と、区間の確率])[
  $T <= t_(1 slash 2)$となる確率が$1 slash 2$になる時間$t_(1 slash 2)$を求めます。
  $ P(T <= t_(1 slash 2)) = integral_0^(t_(1 slash 2)) 1 / tau upright(e)^(-t slash tau) dif t = 1 - upright(e)^(-t_(1 slash 2) slash tau) = 1 / 2 $
  から、$t_(1 slash 2) = tau ln 2$です。第2巻の半減期$(ln 2) slash lambda$と同じです。また、$tau <= T <= 2 tau$となる確率（図2.1の塗った部分）は、$upright(e)^(-1) - upright(e)^(-2) approx 0.368 - 0.135 = 0.233$です。
]

#part[確率変数の取り替え]

#step(4, [取り替えても、確率は変わらない])[
  $X$の確率密度関数$p_X (x)$から、$Y = g(X)$の確率密度関数$p_Y (y)$を求めます。$g$は単調に増える関数とし、$y = g(x)$を$x$について解いたものを$x(y)$とします。

  $Y$がせまい区間$[y, y + dif y]$に入ることは、$X$が対応する区間$[x, x + dif x]$に入ることと同じ事象なので、確率は等しく
  $ p_Y (y) dif y = p_X (x) dif x, quad "つまり" quad p_Y (y) = p_X (x(y)) (dif x) / (dif y) $
  です。$g$が単調に減る関数なら、$dif x slash upright(d) y < 0$で、区間の向きが逆になるので、絶対値をつけます。
]

#theorem(title: [確率変数の取り替え])[
  $Y = g(X)$で、$g$が単調で逆関数が微分できる範囲では、$Y$の確率密度関数は
  $ p_Y (y) = p_X (x(y)) abs((dif x) / (dif y)) $
  です。$x(y)$は、$y = g(x)$を$x$について解いたものです。$g$が単調でないときは、$g$が単調な区間に分けてそれぞれこの式を使い、同じ$y$になる分を足し合わせます。
]

#example("read-3",split:false,title: [でたらめな時刻に見た単振動])[
  振幅$A$の単振動$x = A sin theta$（$theta = omega t$）を、でたらめな時刻に見たときの位置の確率密度関数を求めます。1周期のうち、$theta$が$-pi slash 2$から$pi slash 2$まで進む半周期で、$x$は$-A$から$A$まで1~回ずつ通ります。

  残りの半周期も同じ分布なので、$theta$がこの範囲で一様（確率密度$1 slash pi$）だとして考えます。$dif x slash upright(d) theta = A cos theta = sqrt(A^2 - x^2)$なので
  $ p(x) = 1 / pi abs((dif theta) / (dif x)) = 1 / (pi sqrt(A^2 - x^2)) quad (-A < x < A) $
  です（図2.2）。速さが0になる折り返し点の近くに長くいるので、そこで確率密度が大きくなります。

  $x = plus.minus A$で限りなく大きくなりますが、積分は$[arcsin (x slash A) slash pi]_(-A)^A = 1$で、有限です。
]

#zu("2.2", fig22, [でたらめな時刻に見た単振動の位置の確率密度関数。折り返し点$plus.minus A$に近いほど大きい。])

#stuck[
  #qa(
    [ステップ4で、$p_X$の$x$に$x(y)$を入れるだけではいけないのですか。],
    [それだけでは足りません。$p$は「単位幅あたりの確率」なので、$x$の幅と$y$の幅の比$abs(dif x slash upright(d) y)$を掛けて、幅の単位をそろえる必要があります。かけないと、全体の確率が1になりません。],
  )
  #qa(
    [崩壊の例で、まだ崩壊していない割合を、なぜ1つの原子核の確率と言いかえてよいのですか。],
    [たくさんの原子核が、互いに独立に同じ確率で崩壊するからです。第1節で見たように、独立な試行をたくさん繰り返すと、起こった割合は確率に近づきます。],
  )
]

#misread[
  「確率密度関数の値$p(x)$は、$X = x$となる確率である」は誤りです。連続な確率変数では、1つの値をとる確率は0です。

  $p(x)$は単位幅あたりの確率で、確率になるのは$p(x) dif x$や、区間での積分です。
]

#summary[確率密度関数$p(x)$は単位幅あたりの確率で、区間に入る確率は$integral_a^b p(x) dif x$です。\ 逆関数が微分できる単調な変換では、$p_Y (y) = p_X (x) abs(dif x slash upright(d) y)$になります。]

#exercise("E2-0", [円板の中心からの距離],kind:[例題])[
半径4~cmの円板に粒子が1つ当たります。円板内のどの領域でも、そこに当たる確率は面積に比例します。

中心から当たった点までの距離$R$の確率密度を求め、外周から1~cm以内に当たる確率を計算してください。
]

#part[確認問題]

#exercise("s2.1", [2.1])[
  確率変数$X$の確率密度関数が、$0 <= x <= 2$で$p(x) = C x^2$、それ以外で0です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　定数$C$を求めなさい。],
    [(2)　$X <= 1$となる確率と、$1 <= X <= 2$となる確率を求めなさい。],
  )
]

#exercise("s2.2", [2.2])[
  平均寿命$tau = 10$~sの原子核があります。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　10~sたっても崩壊していない確率を求めなさい。],
    [(2)　5~sから15~sの間に崩壊する確率を求めなさい。],
    [(3)　10~sたっても崩壊していないと分かったとき、さらに10~sたっても崩壊していない確率を求め、(1)と比べなさい。],
  )
]

#exercise("s2.3", [2.3])[
  $X$は$0 < x < 1$で一様に分布する（確率密度関数が1の）確率変数です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$Y = X^2$の確率密度関数を求めなさい。],
    [(2)　$Y = -tau ln X$（$tau > 0$）の確率密度関数を求め、どんな分布かを答えなさい。],
  )
]

#deepdive[
  確認問題2.3(2)は、一様な乱数から、指数分布に従う数を作る方法になっています。計算機でいろいろな分布の乱数を作って積分などを求める方法は、第63巻第10節「モンテカルロ積分」で扱います。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([確率変数と分布を定義し、確率の和が1になることを使える], [ステップ1、定義（確率変数）、確認問題2.1(1)]),
  ([確率密度関数から、区間に入る確率を求められる], [ステップ2・3、図2.1、定義、式を読む、#study-ref("read-2")[解説例「半減期と、区間の確率」]、確認問題2.1・2.2]),
  ([確率変数を取り替えたときの確率密度関数を求められる], [ステップ4、定理、#study-ref("read-3")[解説例「でたらめな時刻に見た単振動」]、図2.2、確認問題2.3]),
)

#nextsec([第3節　期待値と分散])[
  分布の中心と広がりを、それぞれ1つの数で表します。
]
]
