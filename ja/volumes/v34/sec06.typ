#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図6.1：n = 10のとき、ガンマ関数の積分の中身x^n e^(−x)を、山の高さn^n e^(−n)で割ったもの（青）と、
// 山のまわりの2次の近似e^(−(x−n)²/(2n))（橙の破線）。
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.26
  let sy = 2.4
  line((0, 0), (27 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  line((0, 0), (0, 1.25 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((27.2 * sx, 0), anchor: "west", lab(size: 8pt)[$x$])
  for xv in (0, 10, 20) {
    line((xv * sx, 0), (xv * sx, -0.08), stroke: 0.5pt + c.sub)
    content((xv * sx, -0.12), anchor: "north", lab(size: 8pt)[#xv])
  }
  line((0, 1 * sy), (-0.08, 1 * sy), stroke: 0.5pt + c.sub)
  content((-0.12, 1 * sy), anchor: "east", lab(size: 8pt)[1])
  fplot(x => calc.exp(10 * calc.ln(calc.max(x, 1e-9) / 10) - x + 10), 0.01, 26, sx: sx, sy: sy, n: 160, stroke: 1.3pt + c.blue)
  fplot(x => calc.exp(-(x - 10) * (x - 10) / 20), 0, 26, sx: sx, sy: sy, n: 160, stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
  content((15 * sx, 1.0 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[積分の中身])
  content((15 * sx, 0.76 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[2次の近似])
})

// 図6.2：ガウス分布。平均から ±σ の範囲に約68.3%、±2σ に約95.4%が入る。
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.05
  let sy = 6.0
  let g(z) = calc.exp(-z * z / 2) / calc.sqrt(2 * calc.pi)
  line((-2 * sx, 0), ..range(41).map(i => { let z = -2 + 4 * i / 40; (z * sx, g(z) * sy) }), (2 * sx, 0), close: true, fill: c.gray-l, stroke: none)
  line((-1 * sx, 0), ..range(21).map(i => { let z = -1 + 2 * i / 20; (z * sx, g(z) * sy) }), (1 * sx, 0), close: true, fill: c.blue-l, stroke: none)
  line((-3.6 * sx, 0), (3.8 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((3.82 * sx, 0), anchor: "west", lab(size: 8pt)[$x$])
  fplot(g, -3.5, 3.5, sx: sx, sy: sy, n: 120, stroke: 1.3pt + c.blue)
  for z in (-2, -1, 1, 2) { line((z * sx, 0), (z * sx, g(z) * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed")) }
  for (z, t) in ((-2, [$mu - 2 sigma$]), (-1, [$mu - sigma$]), (0, [$mu$]), (1, [$mu + sigma$]), (2, [$mu + 2 sigma$])) {
    line((z * sx, 0), (z * sx, -0.08), stroke: 0.5pt + c.sub)
    content((z * sx, -0.12), anchor: "north", lab(size: 8pt)[#t])
  }
  content((0, 0.12 * sy), lab(size: 8pt)[68.3%])
  content((2.2 * sx, 0.13 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$plus.minus 2 sigma$で95.4%])
})

#opener(no: 6, title: [ガウス分布], subtitle: [二項分布を遠くから見ると、つり鐘の形になる])

#goals(time: [80〜100~分],
  [ガンマ関数の積分から#strong[スターリングの公式]を導き、その精度を確かめられる],
  [二項分布で$N$が大きいとき、山の近くを2次まで展開して#strong[ガウス分布]を導ける],
  [ガウス分布の期待値・分散と、平均から$plus.minus sigma$、$plus.minus 2 sigma$の範囲に入る確率を使える],
)

#prereq[第3・4節（期待値と分散、二項分布）、第2巻第4節（テイラー展開）、第10巻第7節（ガウス積分、ガンマ関数）。下の「思い出そう」で確認します。]

#part[なぜこれが必要？]

二項分布で$N$が大きくなると、$N!$のような大きな数の計算が必要になり、そのままでは扱いにくくなります。

一方、第4節の図4.2を見ると、$N$が大きいときの二項分布は、なめらかなつり鐘の形をしています。

この節では、まず大きな数の階乗を近似する式を作り、それを使って、つり鐘の形を式で表します。この形は、測定値のばらつきをはじめ、物理のあらゆるところに現れます。

#recall(src: [第3・4節、第2巻第4節、第10巻第7節])[
  - 二項分布（第4節）：$P(n) = binom(N, n) p^n q^(N - n)$（$q = 1 - p$）で、期待値は$N p$、分散は$N p q$です。
  - テイラー展開（第2巻第4節）：$f(x) approx f(a) + f'(a) (x - a) + f''(a) (x - a)^2 slash 2$です。
  - ガウス積分（第10巻第7節）：$a > 0$で$integral_(-infinity)^infinity upright(e)^(-a x^2) dif x = sqrt(pi slash a)$です。
  - ガンマ関数（第10巻第7節）：$Gamma(s) = integral_0^infinity x^(s - 1) upright(e)^(-x) dif x$で、0以上の整数$n$では$Gamma(n + 1) = n!$です。
]

#part[スターリングの公式]

#step(1, [階乗を、鋭い山の積分と見る])[
  $n! = Gamma(n + 1) = integral_0^infinity x^n upright(e)^(-x) dif x$です。積分の中身を$upright(e)^(f(x))$、$f(x) = n ln x - x$と書きます。$f'(x) = n slash x - 1$は$x = n$で0になり、そこで$f$は最大です。

  $f(n) = n ln n - n$、$f''(x) = -n slash x^2$から$f''(n) = -1 slash n$なので、$x - n$の2次までテイラー展開すると
  $ f(x) approx n ln n - n - (x - n)^2 / (2 n) $
  です。中身は、$x = n$のまわりの幅$sqrt(n)$ほどの山で、$n$が大きいと山の位置に比べて幅は狭くなります（図6.1）。
]

#zu("6.1", fig61, [$n = 10$のときの積分の中身（山の高さで割ったもの、青）と、山のまわりの2次の近似（橙の破線）。山の近くでよく合う。])

#step(2, [山の部分だけを積分する])[
  積分の値は山の近くだけでほぼ決まるので、中身を2次の近似で置き換え、積分の範囲を$-infinity$まで広げます（山から遠いところは、どちらでもほとんど0です）。

  ガウス積分で$a = 1 slash (2 n)$とおくと
  $ n! approx upright(e)^(n ln n - n) integral_(-infinity)^infinity upright(e)^(-(x - n)^2 slash (2 n)) dif x = n^n upright(e)^(-n) sqrt(2 pi n) $
  です。
]

#theorem(title: [スターリングの公式])[
  $n$が大きいとき
  $ n! approx sqrt(2 pi n) n^n upright(e)^(-n), quad ln n! approx n ln n - n + 1 / 2 ln (2 pi n) $
  です。これを、#strong[スターリングの公式]（Stirling's formula）と呼びます。

  $n$がとても大きいときは、さらに$ln n! approx n ln n - n$とすることもあります。ガンマ関数の積分から導いたので、$n$が整数でなくても、$Gamma(n + 1)$について同じ近似が成り立ちます。
]

#readeq[
  - #strong[精度]：$n = 10$では、$10! = 3628800$に対して、右辺は約$3.599 times 10^6$で、0.8%小さいだけです。ずれの割合は、およそ$1 slash (12 n)$です。
  - #strong[対数の形]：$n = 10^20$では、$n ln n - n approx 4.5 times 10^21$に対して$(1 slash 2) ln (2 pi n) approx 24$で、最後の項は無視できるほど小さくなります。
]

#part[ガウス分布]

#step(3, [二項分布の山の形])[
  二項分布で隣り合う確率の比は
  $ P(n + 1) / P(n) = binom(N, n + 1) / binom(N, n) p / q = (N - n) / (n + 1) p / q $
  です。$N$が大きく、山の近く（$n$も$N - n$も大きいところ）では、$n + 1 approx n$として
  $ ln P(n + 1) - ln P(n) approx ln (N - n) - ln n + ln (p slash q) $
  です。山の幅が1より十分広ければ、左辺の差を$ln P$の$n$についての導関数で近似できます。

  この近似では、導関数が0になる$n=N p$が山の頂上です。もう1~回微分すると、$-1 slash (N - n) - 1 slash n$で、$n = N p$では$-1 slash (N q) - 1 slash (N p) = -1 slash (N p q)$です。

  $ln P$を頂上のまわりで$n - N p$の2次までテイラー展開すると
  $ ln P(n) approx ln P(N p) - (n - N p)^2 / (2 N p q) $
  です。
]

#step(4, [全体の確率を1にする])[
  頂上の高さ$P(N p)$は、全体の確率が1であることから決まります。山の幅$sqrt(N p q)$が1よりずっと大きいとき、となり合う$n$の確率はほとんど同じなので、$n$についての和を積分に置き換えられます。

  ガウス積分で$a = 1 slash (2 N p q)$とおくと
  $ 1 = sum_n P(n) approx P(N p) integral_(-infinity)^infinity upright(e)^(-(n - N p)^2 slash (2 N p q)) dif n = P(N p) sqrt(2 pi N p q) $
  なので、$P(N p) approx 1 slash sqrt(2 pi N p q)$です。スターリングの公式で$P(N p)$を直接計算しても、同じ値になります（確認問題6.3）。
]

#definition(title: [定義　ガウス分布])[
  定数$mu$と$sigma > 0$を使った確率密度関数
  $ p(x) = 1 / sqrt(2 pi sigma^2) exp(-(x - mu)^2 / (2 sigma^2)) $
  で表される分布を、#strong[ガウス分布]（Gaussian distribution）、または正規分布と呼びます。$exp(u)$は$upright(e)^u$のことです。
]

#theorem(title: [二項分布のガウス近似])[
  $N p q$が大きいとき、二項分布は、山の近くで
  $ P(n) approx 1 / sqrt(2 pi N p q) exp(-(n - N p)^2 / (2 N p q)) $
  と近似できます。$mu = N p$、$sigma^2 = N p q$のガウス分布の、$x = n$での値です。
]

#step(5, [ガウス分布の期待値と分散])[
  ガウス積分から、$p(x)$の積分は1です。$p(x)$は$x = mu$について左右対称なので、期待値は$mu$です。

  分散は、$integral x^2 upright(e)^(-a x^2) dif x = sqrt(pi) slash (2 a^(3 slash 2))$（確認問題6.2）で$a = 1 slash (2 sigma^2)$とおくと、$sigma^2$になります（この積分は、第10巻第7節で求めたものです）。

  定義の$mu$と$sigma$は、そのまま期待値と標準偏差です。

  平均からのずれが$sigma$の何倍以内かの確率は、$sigma$によらない数になります。$p(x)$を数値で積分すると、$plus.minus sigma$の範囲に約68.3%、$plus.minus 2 sigma$に約95.4%、$plus.minus 3 sigma$に約99.7%が入ります（図6.2）。
]

#zu("6.2", fig62, [ガウス分布。平均から$plus.minus sigma$の範囲（青の部分）に約68.3%、$plus.minus 2 sigma$の範囲（青と灰色の部分）に約95.4%が入る。])

#example("read-7",split:false,title: [コインを100~回投げる])[
  $N = 100$、$p = q = 1 slash 2$では、$N p = 50$、$sigma = sqrt(25) = 5$です。表がちょうど50~回の確率は、ガウス近似で
  $ P(50) approx 1 / sqrt(2 pi times 25) approx 0.0798 $
  で、正しい値$binom(100, 50) slash 2^100 approx 0.0796$とよく合います。60~回（$2 sigma$ずれたところ）では、$0.0798 times upright(e)^(-2) approx 0.0108$で、正しい値0.0108と合います。

  表の回数は、およそ95%の確率で40~回から60~回の間に入ります。
]

#stuck[
  #qa(
    [ステップ4で、飛び飛びの$n$の和を、なぜ積分に置き換えてよいのですか。],
    [幅$sqrt(N p q)$が1よりずっと大きいと、$n$が1つ変わっても$P(n)$はほとんど変わらないので、和は、幅1の細い長方形の面積の和として、積分で近似できるからです。],
  )
  #qa(
    [ステップ3で、$n + 1 approx n$としてよいのはなぜですか。],
    [$n + 1$のままにしても、頂上が$N p$から$N p - q$へ1より小さくずれるだけで、そのずれは山の幅$sqrt(N p q)$に比べて無視できるからです。],
  )
]

#misread[
  「ばらつく量は、どれもガウス分布に従う」は誤りです。崩壊するまでの時間（指数分布）のように、ガウス分布でない分布はいくらでもあります。

  ガウス分布が現れるのは、たくさんの独立な量を足し合わせたときです。そのしくみを、次の節で調べます。
]

#summary[$n! approx sqrt(2 pi n) n^n upright(e)^(-n)$で、$N p$と$N q$がともに大きいとき、二項分布は$mu = N p$、$sigma^2 = N p q$のガウス分布に近づきます。\ ガウス分布では、$plus.minus sigma$に約68%、$plus.minus 2 sigma$に約95%が入ります。]

#part[確認問題]

#exercise("s6.1", [6.1])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$n = 5$のとき、$sqrt(2 pi n) n^n upright(e)^(-n)$を計算し、$5! = 120$と比べなさい。],
    [(2)　$ln 20! approx 42.34$です。$n ln n - n$と、$n ln n - n + (1 slash 2) ln (2 pi n)$のそれぞれで$n = 20$の値を計算し、比べなさい。],
  )
]

#exercise("s6.2", [6.2])[
  ガウス積分$integral_(-infinity)^infinity upright(e)^(-a x^2) dif x = sqrt(pi) a^(-1 slash 2)$（$a > 0$）を使います。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　両辺を$a$で微分して（積分記号下の微分）、$integral_(-infinity)^infinity x^2 upright(e)^(-a x^2) dif x$を求めなさい。],
    [(2)　(1)を使って、ガウス分布の分散が$sigma^2$であることを示しなさい。],
  )
]

#exercise("s6.3", [6.3])[
  コインを400~回投げます（$p = 1 slash 2$）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　表の回数の期待値と標準偏差を求め、ガウス近似で$P(200)$を見積もりなさい。],
    [(2)　スターリングの公式で$binom(400, 200) slash 2^400$を計算し、(1)と比べなさい。],
    [(3)　表の回数が180~回から220~回の間に入る確率は、およそいくらですか。],
  )
]

#deepdive[
  スターリングの公式の$ln N! approx N ln N - N$は、気体の状態の数の対数（エントロピー）を求めるのに欠かせません（第35巻第6節「理想気体を数える」）。

  山の頂上のまわりで2次まで展開して積分する方法は、大きなパラメータをもつ積分の近似として、物理のいろいろな場面で使われます。

  気体の分子の速度の1つの成分も、ガウス分布に従います（第36巻第7節「気体分子運動論」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([スターリングの公式を導き、精度を確かめられる], [ステップ1・2、図6.1、定理、式を読む、確認問題6.1]),
  ([二項分布からガウス分布を導ける], [ステップ3・4、定義、定理（ガウス近似）、手が止まりやすいところ、確認問題6.3]),
  ([ガウス分布の期待値・分散と、$plus.minus sigma$・$plus.minus 2 sigma$の確率を使える], [ステップ5、図6.2、#study-ref("read-7")[解説例「コインを100~回投げる」]、確認問題6.2・6.3]),
)

#nextsec([第7節　中心極限定理])[
  独立な確率変数をたくさん足すと、もとの分布によらずガウス分布に近づくことを示します。
]
]
