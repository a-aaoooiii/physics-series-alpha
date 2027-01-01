#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 二項分布P(n) = C(N, n) p^n (1 − p)^(N − n)を、P(n+1) = P(n)(N − n)/(n + 1) × p/(1 − p)で順に作る。
#let binom-list(N, p) = {
  let out = ()
  let P = calc.pow(1 - p, N)
  for n in range(N + 1) {
    out.push(P)
    P = P * (N - n) / (n + 1) * p / (1 - p)
  }
  out
}

// 図4.1：N = 10の二項分布。p = 0.5（青）とp = 0.2（橙）。
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.56
  let sy = 8.0
  let a = binom-list(10, 0.5)
  let b = binom-list(10, 0.2)
  line((-0.5 * sx, 0), (11.0 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  line((-0.5 * sx, 0), (-0.5 * sx, 0.36 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((11.05 * sx, 0), anchor: "west", lab(size: 8pt)[$n$])
  content((-0.45 * sx, 0.37 * sy), anchor: "south-west", lab(size: 8pt)[$P(n)$])
  for n in range(11) {
    rect(((n - 0.38) * sx, 0), ((n - 0.02) * sx, a.at(n) * sy), fill: c.blue-l, stroke: 0.6pt + c.blue)
    rect(((n + 0.02) * sx, 0), ((n + 0.38) * sx, b.at(n) * sy), fill: c.orange-l, stroke: 0.6pt + c.orange)
    if calc.rem(n, 2) == 0 { content((n * sx, -0.08), anchor: "north", lab(size: 8pt)[#n]) }
  }
  for (y, t) in ((0.1, "0.1"), (0.2, "0.2"), (0.3, "0.3")) {
    line((-0.5 * sx, y * sy), (-0.5 * sx - 0.08, y * sy), stroke: 0.5pt + c.sub)
    content((-0.5 * sx - 0.12, y * sy), anchor: "east", lab(size: 8pt)[#t])
  }
  // 凡例の色だけでは白黒で区別できないので、それぞれの山の柱の上に直接書く
  content(((5 - 0.2) * sx, a.at(5) * sy + 0.08), anchor: "south", lab(size: 8pt, fill: c.blue)[$p = 0.5$])
  content(((2 + 0.2) * sx, b.at(2) * sy + 0.08), anchor: "south", lab(size: 8pt, fill: c.orange)[$p = 0.2$])
})

// 図4.2：p = 1/2の二項分布を、割合n/Nの確率密度（N × P(n)）として描く。Nが大きいほど、1/2のまわりに鋭く集まる。
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 6.0
  let sy = 0.125
  line((0, 0), (1.1 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  line((0, 0), (0, 27.5 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((1.12 * sx, 0), anchor: "west", lab(size: 8pt)[$n slash N$])
  content((0.05, 27.7 * sy), anchor: "south-west", lab(size: 8pt)[$N P(n)$])
  for (xv, t) in ((0, "0"), (0.5, "0.5"), (1, "1")) {
    line((xv * sx, 0), (xv * sx, -0.08), stroke: 0.5pt + c.sub)
    content((xv * sx, -0.12), anchor: "north", lab(size: 8pt)[#t])
  }
  for (N, col) in ((10, c.green), (100, c.orange), (1000, c.blue)) {
    let l = binom-list(N, 0.5)
    line(..range(N + 1).map(n => (n / N * sx, N * l.at(n) * sy)), stroke: 1.1pt + col)
  }
  content((0.58 * sx, 24 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$N = 1000$])
  content((0.6 * sx, 7.6 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$N = 100$])
  content((0.72 * sx, 3.3 * sy), anchor: "west", lab(size: 8pt, fill: c.green)[$N = 10$])
})

#opener(no: 4, title: [二項分布], subtitle: [独立な試行を繰り返したとき、ある結果が何回起こるか])

#goals(time: [70〜90~分],
  [独立な試行を$N$~回繰り返したとき、ある結果が$n$~回起こる確率（#strong[二項分布]）を導ける],
  [二項分布の期待値$N p$と分散$N p (1 - p)$を、独立な確率変数の和として求められる],
  [$N$が大きいと、相対的な広がりが$1 slash sqrt(N)$に比例して小さくなることを説明できる],
)

#prereq[第1・3節（独立、期待値、分散、独立な確率変数の和）、高校の数学で学ぶ組合せと二項定理。下の「思い出そう」で確認します。]

#part[なぜこれが必要？]

箱に入れた気体の分子のうち、左半分にいるのは何個でしょうか。$N$~個の放射性の原子核のうち、1~分間に崩壊するのは何個でしょうか。

どちらも、1つ1つは偶然で決まる同じ試行を、互いに独立に繰り返したとき、ある結果が何回起こるかという問いです。

この節で求める分布は、第5・6・8節のポアソン分布・ガウス分布・ランダムウォークの出発点になります。

#recall(src: [第1・3節、高校の数学])[
  - 独立（第1節）：独立な事象が全部起こる確率は、それぞれの確率の積です。
  - 期待値と分散（第3節）：$sigma^2 = chevron.l X^2 chevron.r - chevron.l X chevron.r^2$です。和の期待値は、いつも期待値の和です。分散は、互いに独立なら足し算になります。
  - 組合せ（高校の数学）：$N$~個から$n$~個を選ぶ選び方は$binom(N, n) = N! slash (n! (N - n)!)$~#box[通り]です。
  - 二項定理（高校の数学）：$(a + b)^N = sum_(n = 0)^N binom(N, n) a^n b^(N - n)$です。
]

#part[二項分布]

#step(1, [1つの並びの確率と、並びの数])[
  1~回の試行で、事象$A$が確率$p$で起こり、確率$q = 1 - p$で起こらないとします。この試行を、互いに独立に$N$~回繰り返します。

  例えば$N = 4$で、1~回目と3~回目だけに$A$が起こる並び「$A overline(A) A overline(A)$」（$overline(A)$は$A$が起こらないこと）の確率は、独立なので$p q p q = p^2 q^2$です。

  $A$がちょうど$n$~回起こる並びは、どれも同じ確率$p^n q^(N - n)$をもちます。そのような並びは、$N$~回のうちどの$n$~回で$A$が起こるかを選ぶ数だけあり、$binom(N, n)$~#box[通り]です。並びどうしは排反なので、確率を足して
  $ P(n) = binom(N, n) p^n q^(N - n) $
  です。
]

#definition(title: [定義　二項分布])[
  確率$p$で起こる事象が、独立な$N$~回の試行で起こる回数$n$の分布
  $ P(n) = binom(N, n) p^n (1 - p)^(N - n) quad (n = 0, 1, dots, N) $
  を、#strong[二項分布]（binomial distribution）と呼びます。
]

#readeq[
  - #strong[和が1]：二項定理で$a = p$、$b = q$とおくと、$sum_n P(n) = (p + q)^N = 1^N = 1$です。名前は、二項定理の項であることから来ています。
  - #strong[形]：$p = 1 slash 2$なら$n = N slash 2$について左右対称で、$p$が小さいと山が左に寄ります（図4.1）。
]

#zu("4.1", fig41, [$N = 10$の二項分布。$p = 0.5$では$n = 5$について左右対称、$p = 0.2$では山が$n = 2$に寄る。])

#part[期待値と分散]

#step(2, [1~回ごとの確率変数に分ける])[
  $i$~回目の試行で$A$が起これば1、起こらなければ0となる確率変数を$X_i$とします。起こった回数は、その和
  $ n = X_1 + X_2 + dots.c + X_N $
  です（回数は、第2節の約束と違い、確率変数としても小文字の$n$で書きます）。1つの$X_i$について、$chevron.l X_i chevron.r = 1 times p + 0 times q = p$で、$X_i^2 = X_i$なので$chevron.l X_i^2 chevron.r = p$、分散は$p - p^2 = p q$です。

  期待値は線形性から$N$~倍になり、$X_1, dots, X_N$は互いに独立なので、分散も第3節の定理から$N$~倍になります。
]

#theorem(title: [二項分布の期待値と分散])[
  二項分布の期待値と分散は
  $ chevron.l n chevron.r = N p, quad sigma^2 = N p (1 - p) $
  です。
]

#readeq[
  - #strong[相対的な広がり]：標準偏差と期待値の比は
    $ sigma / (chevron.l n chevron.r) = sqrt(N p q) / (N p) = sqrt(q / p) 1 / sqrt(N) $
    で、$N$が大きいほど$1 slash sqrt(N)$に比例して小さくなります。起こる回数の割合$n slash N$は、$N$を大きくすると$p$のまわりに鋭く集まります（図4.2）。図の縦軸$N P(n)$は、$P(n)$を$n slash N$の値の間隔$1 slash N$で割った確率密度です。
]

#zu("4.2", fig42, [$p = 1 slash 2$の二項分布を、割合$n slash N$の確率密度（$N P(n)$）として描いたもの。$N$が大きいほど、$1 slash 2$のまわりに鋭く集まる。])

#example("read-5",split:false,title: [箱の中の気体の分子])[
  箱の中の$N$~個の気体の分子が、互いに独立に、それぞれ確率$1 slash 2$で箱の左半分にいるとします。左半分にいる数$n$は、$p = 1 slash 2$の二項分布に従い
  $ chevron.l n chevron.r = N / 2, quad sigma = sqrt(N) / 2, quad sigma / (chevron.l n chevron.r) = 1 / sqrt(N) $
  です。$N = 100$なら、左半分の数は$50 plus.minus 5$ほどで、1割ほどばらつきます。$N = 10^20$（1気圧・室温で約4~cm³の気体）なら、相対的なばらつきは$10^(-10)$で、目に見えるほどの偏りは起こりません。

  全部の分子が左半分に集まる確率は$(1 slash 2)^N$で、$N = 100$でも$7.9 times 10^(-31)$です。
]

#stuck[
  #qa(
    [ステップ1で、なぜ並びの確率に$binom(N, n)$を掛けるのですか。],
    [「$n$~回起こる」という事象は、$A$の起こる回の位置が違う、いくつもの並びの集まりだからです。並びどうしは排反で、どの並びも同じ確率なので、確率に並びの数を掛けます。],
  )
  #qa(
    [ステップ2で、わざわざ$X_i$に分けるのはなぜですか。],
    [$sum_n n P(n)$を直接計算することもできますが（確認問題4.3）、和に分けると、1~回ぶんの期待値と分散を$N$~倍するだけで済むからです。],
  )
]

#misread[
  「$N$を大きくすると、ちょうど$N p$~回起こる確率は1に近づく」は誤りです。標準偏差$sqrt(N p q)$は$N$とともに大きくなり、確率はいくつもの値に分かれるので、$P(N p)$そのものはむしろ小さくなります（コインを100~回投げて、表がちょうど50~回の確率は約0.08）。

  1に近づくのは、割合$n slash N$が$p$のすぐ近くにある確率です。
]

#summary[独立な$N$~回の試行で$n$~回起こる確率は$P(n) = binom(N, n) p^n (1 - p)^(N - n)$です。\ 期待値は$N p$、分散は$N p (1 - p)$で、相対的な広がりは$1 slash sqrt(N)$に比例します。]

#exercise("E4-0", [通過を記録する4つの層],kind:[例題])[
荷電粒子が検出器の4~層を通過します。各層は互いに独立に確率0.8で通過を記録します。3~層以上が記録した粒子を採用するとき、採用する確率と、粒子1つあたりに記録する層の数の期待値を求めてください。
]

#part[確認問題]

#exercise("s4.1", [4.1])[
  コインを10~回投げます。表と裏は同じ確率で出るとします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　表がちょうど5~回出る確率を、1つの並びの確率と並びの数から求めなさい。],
    [(2)　表が8~回以上出る確率を求めなさい。],
  )
]

#exercise("s4.2", [4.2])[
  20~個の放射性の原子核が、互いに独立に、ある時間のうちにそれぞれ確率0.1で崩壊します。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　崩壊する数を、1~個ずつの原子核の「崩壊すれば1、しなければ0」の和とみて、期待値と標準偏差を求めなさい。],
    [(2)　1~個も崩壊しない確率と、ちょうど2~個が崩壊する確率を求めなさい。],
  )
]

#exercise("s4.3", [4.3])[
  二項定理$(p + q)^N = sum_(n = 0)^N binom(N, n) p^n q^(N - n)$で、$p$と$q$を別々の変数とみなします。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　両辺を$p$で微分してから$p$を掛け、$q = 1 - p$とおいて、$chevron.l n chevron.r = N p$を導きなさい。],
    [(2)　両辺を$p$で2~回微分する方法で$chevron.l n (n - 1) chevron.r$を求め、分散が$N p q$になることを確かめなさい。],
  )
]

#deepdive[
  結果が3つ以上に分かれる試行（気体の分子が箱のどの区画にいるか、など）では、二項係数が$N! slash (n_1 ! n_2 ! n_3 ! dots.c)$に広がります（多項分布。$n_1, n_2, dots$は区画ごとの数）。

  分子の並べ方をこのように数えて、エントロピーを求める統計力学の考え方は、第35巻第1節「微視状態と巨視状態」で、この節の二項分布から始まります。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([二項分布を導ける], [ステップ1、定義、式を読む、図4.1、確認問題4.1・4.2]),
  ([二項分布の期待値と分散を、独立な確率変数の和として求められる], [ステップ2、定理、手が止まりやすいところ、確認問題4.2・4.3]),
  ([相対的な広がりが$1 slash sqrt(N)$に比例して小さくなることを説明できる], [式を読む、図4.2、#study-ref("read-5")[解説例「箱の中の気体の分子」]、よくある誤解]),
)

#nextsec([第5節　ポアソン分布])[
  めったに起こらない出来事を、たくさんの機会で数えるときの分布を求めます。
]
]
