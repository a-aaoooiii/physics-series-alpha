#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// ポアソン分布P(n) = λ^n e^(−λ)/n! を、P(n+1) = P(n) λ/(n + 1)で順に作る。
#let poisson-list(lam, nmax) = {
  let out = ()
  let P = calc.exp(-lam)
  for n in range(nmax + 1) {
    out.push(P)
    P = P * lam / (n + 1)
  }
  out
}

// 図5.1：λ = 1, 4, 10のポアソン分布（点を線で結んだもの）。λ が大きいほど右に移り、広がる。
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.36
  let sy = 7.5
  line((0, 0), (19.5 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  line((0, 0), (0, 0.42 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((19.6 * sx, 0), anchor: "west", lab(size: 8pt)[$n$])
  content((0.05, 0.43 * sy), anchor: "south-west", lab(size: 8pt)[$P(n)$])
  for n in (0, 5, 10, 15) {
    line((n * sx, 0), (n * sx, -0.08), stroke: 0.5pt + c.sub)
    content((n * sx, -0.12), anchor: "north", lab(size: 8pt)[#n])
  }
  for (y, t) in ((0.1, "0.1"), (0.2, "0.2"), (0.3, "0.3")) {
    line((0, y * sy), (-0.08, y * sy), stroke: 0.5pt + c.sub)
    content((-0.12, y * sy), anchor: "east", lab(size: 8pt)[#t])
  }
  for (lam, col, ds) in ((1, c.green, "dotted"), (4, c.orange, "dashed"), (10, c.blue, "dash-dotted")) {
    let l = poisson-list(lam, 19)
    line(..range(20).map(n => (n * sx, l.at(n) * sy)), stroke: (paint: col, thickness: 0.7pt, dash: ds))
    for n in range(20) { circle((n * sx, l.at(n) * sy), radius: 0.055, fill: col, stroke: none) }
  }
  content((1.4 * sx, 0.37 * sy), anchor: "west", lab(size: 8pt, fill: c.green)[$lambda = 1$])
  content((4.6 * sx, 0.22 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$lambda = 4$])
  content((11.4 * sx, 0.14 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$lambda = 10$])
})

#opener(no: 5, title: [ポアソン分布], subtitle: [めったに起こらない出来事を、たくさんの機会で数える])

#goals(time: [70〜90~分],
  [二項分布で$N -> infinity$、$p -> 0$（$N p$は一定）の極限をとり、#strong[ポアソン分布]を導ける],
  [ポアソン分布の期待値と分散がどちらも$lambda$であることを示し、検出回数の相対的なばらつきを見積もれる],
  [一定の割合で起こる出来事の数がポアソン分布になり、待ち時間が指数分布になることを説明できる],
)

#prereq[第2〜4節（指数分布、期待値と分散、二項分布）、第2巻第2・5節（$(1 + x slash N)^N -> upright(e)^x$、$upright(e)^x$のテイラー級数）。下の「思い出そう」で確認します。]

#part[なぜこれが必要？]

弱い放射線源のそばに検出器を置いて、1~秒ごとに数を数えます。線源には$10^20$~個ほどの原子核があり、各原子核が1~秒の間に独立に同じ小さな確率で崩壊するとすれば、数える数は二項分布に従うはずです。

けれども、$N = 10^20$の二項分布の式を計算するのは大変ですし、そもそも$N$も$p$も正確には分かりません。

分かるのは、1~秒あたりに平均いくつ数えるかだけです。じつは、それだけで分布が決まります。

#recall(src: [第2〜4節、第2巻第2・5節])[
  - 二項分布（第4節）：確率$p$の事象が独立な$N$~回の試行で$n$~回起こる確率は$P(n) = binom(N, n) p^n (1 - p)^(N - n)$で、期待値$N p$、分散$N p (1 - p)$です。
  - 指数分布（第2節）：$T > t$となる確率が$upright(e)^(-t slash tau)$のとき、$T$の確率密度関数は$(1 slash tau) upright(e)^(-t slash tau)$で、期待値は$tau$です（第3節）。
  - 指数関数（第2巻第2・5節）：$N -> infinity$で$(1 + x slash N)^N -> upright(e)^x$です。また、すべての$x$で$upright(e)^x = sum_(k = 0)^infinity x^k slash k!$です。
]

#part[二項分布の極限]

#step(1, [期待値をとめたまま、$N$を大きくする])[
  二項分布で、期待値$lambda = N p$を一定に保ったまま、$N -> infinity$、$p = lambda slash N -> 0$とします。$n$は決めておきます。

  まず、$binom(N, n) p^n$を書き換えると
  $ binom(N, n) p^n = (N (N - 1) dots.c (N - n + 1)) / (n!) (lambda / N)^n = lambda^n / (n!) dot 1 (1 - 1 / N) dots.c (1 - (n - 1) / N) $
  で、$N -> infinity$では最後のかっこの積が1に近づくので、$lambda^n slash n!$に近づきます。

  次に、$(1 - p)^(N - n) = (1 - lambda slash N)^N (1 - lambda slash N)^(-n)$です。第2巻の極限で$x = -lambda$とおくと、1つ目は$upright(e)^(-lambda)$に近づき、2つ目は1に近づきます。合わせると
  $ P(n) -> lambda^n / (n!) upright(e)^(-lambda) $
  です。$N$と$p$は消え、$lambda$だけが残りました。
]

#definition(title: [定義　ポアソン分布])[
  $lambda > 0$を定数として
  $ P(n) = lambda^n / (n!) upright(e)^(-lambda) quad (n = 0, 1, 2, dots) $
  で決まる分布を、#strong[ポアソン分布]（Poisson distribution）と呼びます。
]

#readeq[
  - #strong[和が1]：$upright(e)^x$のテイラー級数で$x = lambda$とおくと
    $ sum_(n = 0)^infinity lambda^n / (n!) = upright(e)^lambda $
    なので、$sum_n P(n) = upright(e)^(-lambda) upright(e)^lambda = 1$です。
  - #strong[使える場面]：独立に起こる出来事で、起こる機会がとても多く、1つの機会で起こる確率がとても小さいとき、数える数はポアソン分布に従います。分布は、期待値$lambda$だけで決まります。
  - #strong[形]：$lambda$が小さいと$n = 0$や1に山があり、$lambda$が大きくなると山は右に移って広がり、左右対称に近づきます（図5.1）。
]

#zu("5.1", fig51, [$lambda = 1, 4, 10$のポアソン分布（点を線で結んだもの）。$lambda$が大きいほど右に移って広がり、左右対称に近づく。])

#part[期待値と分散]

#step(2, [和をずらして計算する])[
  期待値は、$n = 0$の項が0なので、$n slash n! = 1 slash (n - 1)!$を使って
  $ chevron.l n chevron.r = sum_(n = 1)^infinity n lambda^n / (n!) upright(e)^(-lambda) = lambda sum_(n = 1)^infinity lambda^(n - 1) / ((n - 1)!) upright(e)^(-lambda) = lambda $
  です。最後の和は、$m = n - 1$とおくと分布の確率の和なので、1です。分散に使う$chevron.l n^2 chevron.r$は、$n^2 slash n! = n slash (n - 1)!$に$n$が残るので、$n^2 = n (n - 1) + n$と分けて求めます。

  $n (n - 1) slash n! = 1 slash (n - 2)!$を使うと、同じように$chevron.l n (n - 1) chevron.r = lambda^2$なので、分散は
  $ sigma^2 = chevron.l n^2 chevron.r - chevron.l n chevron.r^2 = chevron.l n (n - 1) chevron.r + chevron.l n chevron.r - chevron.l n chevron.r^2 = lambda^2 + lambda - lambda^2 = lambda $
  です。二項分布の分散$N p (1 - p) = lambda (1 - p)$で$p -> 0$とした値とも合います。
]

#theorem(title: [ポアソン分布の期待値と分散])[
  ポアソン分布の期待値と分散は、どちらも$lambda$です。
  $ chevron.l n chevron.r = lambda, quad sigma^2 = lambda, quad sigma = sqrt(lambda) $
]

#readeq[
  - #strong[検出回数のばらつき]：検出回数の期待値が$lambda$なら、ばらつきは$sqrt(lambda)$ほどです。1~回数えて$n$だったら、$n$を$lambda$の見積もりとし、ばらつきを$sqrt(n)$と見積もります。
  - #strong[相対的なばらつき]：$sigma slash lambda = 1 slash sqrt(lambda)$です。数を4~倍にふやすと、相対的なばらつきは半分になります。1%にするには、約$10^4$~個数える必要があります。
]

#part[時間の中で起こる出来事]

#step(3, [時間を細かく分ける])[
  ある出来事が、互いに独立に、単位時間あたり平均$r$~回の割合で起こるとします（放射線源からの粒子の飛来など）。

  時間$t$を$N$~個の短い区間（長さ$t slash N$）に分けます。区間が短ければ、1つの区間で2~回起こる確率は無視できるので、各区間で出来事が起こる確率は、回数の平均と同じ$r t slash N$です。

  これは$p = r t slash N$の二項分布で、$N -> infinity$とするとステップ1の極限そのものなので、時間$t$のうちに起こる回数は、$lambda = r t$のポアソン分布に従います。

  特に、時間$t$のうちに1~回も起こらない確率は$P(0) = upright(e)^(-r t)$です。これは、最初の出来事までの待ち時間$T$が$t$より長い確率なので、待ち時間は、$tau = 1 slash r$の指数分布に従います。平均の待ち時間は$1 slash r$です。
]

#example("read-6",split:false,title: [検出器の数え方])[
  放射線の検出器が、平均して1~秒に2.0~回の割合で粒子を数えるとします。1~秒の間に数える回数は$lambda = 2.0$のポアソン分布です。

  1~回も数えない確率は$upright(e)^(-2) approx 0.135$で、4~回以上数える確率は
  $ 1 - upright(e)^(-2) (1 + 2 + 2^2 / 2 + 2^3 / 6) = 1 - upright(e)^(-2) times 19 / 3 approx 1 - 0.857 = 0.143 $
  です。平均が2.0でも、およそ7~回に1~回は4~回以上数えます。
]

#stuck[
  #qa(
    [$p -> 0$なのに、なぜ起こる回数が0にならないのですか。],
    [$p$が小さくなる代わりに、機会の数$N$が大きくなり、期待値$N p = lambda$が一定に保たれているからです。どちらか一方だけを変えると、回数は0になるか、限りなく大きくなります。],
  )
  #qa(
    [ステップ3で、1つの区間で2~回起こる確率を無視してよいのはなぜですか。],
    [短い区間で2~回起こる確率は、およそ$(r t slash N)^2$に比例し、$N$~個の区間で合わせても$N (r t slash N)^2 = (r t)^2 slash N$ほどで、$N -> infinity$で0に近づくからです。],
  )
]

#misread[
  「検出回数$n$のばらつきは$plus.minus 1$」は誤りです。数えまちがいがなくても、数える数そのものがポアソン分布でばらつき、その標準偏差は$sqrt(lambda) approx sqrt(n)$です。

  100~個数えたら、ばらつきは$plus.minus 10$ほどです。
]

#summary[二項分布で$N p=lambda$を固定し、$N$を無限大に近づけると、$P(n) = lambda^n upright(e)^(-lambda) slash n!$になります。\ 期待値も分散も$lambda$です。割合$r$で起こるなら$lambda = r t$で、待ち時間は指数分布です。]

#exercise("E5-0", [星の光を待つ時間],kind:[例題])[
望遠鏡で光子を平均毎秒3~個検出します。検出は一定の割合で独立に起こり、検出数はポアソン分布に従います。

0.50~秒の露光で光子を1つも検出しない確率を求めてください。この確率を0.10以下にするには、何秒以上露光すればよいですか。
]

#part[確認問題]

#exercise("s5.1", [5.1])[
  ある検出器は、平均して1~分に3.0~回の割合で粒子を数えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　1~分間に1~回も数えない確率を求めなさい。],
    [(2)　1~分間に2~回以上数える確率を求めなさい。],
    [(3)　最初に数えるまでの待ち時間が1~分より長い確率を求め、(1)と比べなさい。],
  )
]

#exercise("s5.2", [5.2])[
  放射線源の強さを測るため、100~sの間数えたら400~回でした。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　1~秒あたりの割合と、そのばらつき（標準偏差）を見積もりなさい。],
    [(2)　割合の相対的なばらつきを1%にするには、およそ何秒数えればよいですか。],
  )
]

#exercise("s5.3", [5.3])[
  $N = 100$、$p = 0.02$の二項分布と、$lambda = 2$のポアソン分布を比べます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$n = 0$の確率を、それぞれ求めなさい。],
    [(2)　$n = 2$の確率を、それぞれ求めなさい。],
    [(3)　分散を、それぞれ求めなさい。ポアソン分布の分散は、和をずらして求めなさい。],
  )
]

#deepdive[
  レーザー光を1粒ずつ数えると、数はポアソン分布に従います。分散が平均と違う光は、第55巻第11節「光の量子性」で扱います。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([二項分布の極限からポアソン分布を導ける], [ステップ1、定義、図5.1、確認問題5.3]),
  ([期待値と分散が$lambda$で、ばらつきが$sqrt(lambda)$になることを示せる], [ステップ2、確認問題5.2]),
  ([回数と待ち時間の分布を説明できる], [ステップ3、#study-ref("read-6")[解説例「検出器の数え方」]、確認問題5.1]),
)

#nextsec([第6節　ガウス分布])[
  二項分布で$N$を大きくしたときの形を求め、ガウス分布を導きます。
]
]
