#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図3.1：同じ期待値μをもち、広がりの違う2つの分布。標準偏差 σ が広がりの目安。
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.0
  let sy = 3.2
  let g(x, s) = calc.exp(-x * x / (2 * s * s)) / (s * calc.sqrt(2 * calc.pi))
  line((-3.6 * sx, 0), (3.9 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((3.92 * sx, 0), anchor: "west", lab(size: 8pt)[$x$])
  fplot(x => g(x, 0.6), -3.4, 3.4, sx: sx, sy: sy, n: 120, stroke: 1.3pt + c.blue)
  fplot(x => g(x, 1.4), -3.4, 3.4, sx: sx, sy: sy, n: 120, stroke: 1.3pt + c.orange)
  line((0, 0), (0, 0.75 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  content((0, -0.1), anchor: "north", lab(size: 8pt)[$mu$])
  // σ の矢印
  let h1 = g(0.6, 0.6) * sy
  line((0, h1), (0.6 * sx, h1), stroke: 0.8pt + c.blue, mark: (end: ">", fill: c.blue, scale: 0.4))
  content((0.82 * sx, h1), anchor: "west", lab(size: 8pt, fill: c.blue)[$sigma$が小さい])
  let h2 = g(1.4, 1.4) * sy
  line((0, h2), (-1.4 * sx, h2), stroke: 0.8pt + c.orange, mark: (end: ">", fill: c.orange, scale: 0.4))
  content((-1.45 * sx, h2 + 0.05), anchor: "south-east", lab(size: 8pt, fill: c.orange)[$sigma$が大きい])
})

#opener(no: 3, title: [期待値と分散], subtitle: [分布の中心と広がりを、1つずつの数で表す])

#goals(time: [70〜90~分],
  [飛び飛びの値と連続な値の確率変数の#strong[期待値]を計算し、期待値の線形性を使える],
  [#strong[分散]と#strong[標準偏差]を定義し、$chevron.l X^2 chevron.r - chevron.l X chevron.r^2$で計算できる],
  [独立な確率変数の和の期待値と分散を求められる],
)

#prereq[第1・2節（独立、確率変数、確率密度関数）、第1巻第6節（部分積分）。下の「思い出そう」で確認します。]

#part[なぜこれが必要？]

分布は関数なので、そのまま扱うには情報が多すぎることがあります。たいていは、「だいたいどの値のあたりか」と「どれくらいばらつくか」が分かれば十分です。

前の節の崩壊するまでの時間なら、「平均するとどれだけ生きるか」が平均寿命です。同じ長さを何回も測ったときには、測った値の平均と、ばらつきの大きさを報告します。

この節では、分布の中心と広がりを表す数を作り、その計算の規則を調べます。

#recall(src: [第1・2節、第1巻第6節])[
  - 確率変数と分布（第2節）：値$x_k$をとる確率を$p_k = P(X = x_k)$と書くと、その和は1です。連続な確率変数では、確率密度関数$p(x)$の積分が確率で、全体の積分は1です。
  - 指数分布（第2節）：崩壊するまでの時間$T$の確率密度関数は$p(t) = (1 slash tau) upright(e)^(-t slash tau)$（$t >= 0$）です。
  - 独立（第1節）：$P(A inter B) = P(A) P(B)$が成り立つとき、$A$と$B$は独立です。
  - 部分積分（第1巻第6節）：$integral_a^b f g' dif x = [f g]_a^b - integral_a^b f' g dif x$です。
]

#part[期待値]

#step(1, [確率で重みをつけた平均])[
  サイコロを何回も投げて、出た目の平均をとります。$N$~回のうち目$k$が出る回数は、およそ$N slash 6$~回なので、平均は
  $ (1 times N slash 6 + 2 times N slash 6 + dots.c + 6 times N slash 6) / N = sum_(k = 1)^6 k times 1 / 6 = 3.5 $
  に近づきます。値に、その値をとる確率を掛けて足し合わせたものです。

  連続な確率変数では、せまい区間$[x, x + dif x]$に入る確率が$p(x) dif x$なので、和を積分に置き換えます。
]

#definition(title: [定義　期待値])[
  確率変数$X$の#strong[期待値]（expectation value）を
  $ chevron.l X chevron.r = sum_k x_k p_k quad "（飛び飛びの値）", quad chevron.l X chevron.r = integral_(-infinity)^infinity x p(x) dif x quad "（連続な値）" $
  と決めます（和や積分が絶対収束するとき）。平均とも呼び、$mu$と書くこともあります。$X$の関数$g(X)$の期待値は、$chevron.l g(X) chevron.r = sum_k g(x_k) p_k$や$integral g(x) p(x) dif x$です。
]

#readeq[
  - #strong[記号]：高校では$E(X)$と書きました。この巻では$chevron.l X chevron.r$と書きます。第3巻の時間平均や第8巻の内積にも同じかっこを使いましたが、この巻では期待値だけを表します。$mu$は第33巻の化学ポテンシャルとは別のものです。
  - #strong[実際にとる値とは限らない]：サイコロの期待値3.5は、1~回の結果としては出ません。たくさん繰り返したときの平均の値です。
]

#example("read-4",split:false,title: [平均寿命])[
  崩壊するまでの時間の期待値を求めます。部分積分で、$f = t$、$g = -upright(e)^(-t slash tau)$とおくと
  $ chevron.l T chevron.r = integral_0^infinity t dot 1 / tau upright(e)^(-t slash tau) dif t = [-t upright(e)^(-t slash tau)]_0^infinity + integral_0^infinity upright(e)^(-t slash tau) dif t = 0 + tau = tau $
  です。$t -> infinity$では$upright(e)^(-t slash tau)$が$t$のどんなべきより速く0に近づき、境界の項は0です。$tau$は、崩壊するまでの時間の平均なので、平均寿命と呼ばれます。

  半減期$tau ln 2 approx 0.69 tau$より長くなります。長く生きる少しの原子核が、平均を引き上げるからです。
]

#step(2, [期待値の線形性])[
  定数$a$、$b$で$chevron.l a X + b chevron.r = sum_k (a x_k + b) p_k = a sum_k x_k p_k + b sum_k p_k = a chevron.l X chevron.r + b$です。

  2つの確率変数$X$、$Y$の和の期待値も考えます。$X = x_i$かつ$Y = y_j$となる確率を$p_(i j)$とすると、$j$について足し合わせたものは$X = x_i$となる確率$P(X = x_i)$です。よって
  $ chevron.l X + Y chevron.r = sum_(i, j) (x_i + y_j) p_(i j) = sum_i x_i P(X = x_i) + sum_j y_j P(Y = y_j) = chevron.l X chevron.r + chevron.l Y chevron.r $
  です。この式は、$X$と$Y$が独立でなくても成り立ちます。連続な確率変数でも、$X$が$[x, x + dif x]$に、$Y$が$[y, y + dif y]$に入る確率を$p(x, y) dif x dif y$と書けば、和を2重の積分に置き換えて同じように示せます。
]

#part[分散と標準偏差]

#step(3, [平均からのずれの2乗を平均する])[
  分布の広がりを表すには、平均$mu = chevron.l X chevron.r$からのずれ$X - mu$の大きさを平均すればよさそうです。けれども、ずれそのものの平均は、線形性から$chevron.l X - mu chevron.r = mu - mu = 0$で、正と負が打ち消し合います。そこで、ずれの2乗を平均します（図3.1）。
]

#definition(title: [定義　分散と標準偏差])[
  確率変数$X$の平均$mu = chevron.l X chevron.r$からのずれの2乗の期待値
  $ sigma^2 = chevron.l (X - mu)^2 chevron.r $
  を#strong[分散]（variance）、その非負の平方根$sigma$を#strong[標準偏差]（standard deviation）と呼びます。

  どの確率変数のものかを示すときは、$sigma_X$のように書きます。
]

#zu("3.1", fig31, [期待値$mu$が同じで、広がりの違う2つの分布。標準偏差$sigma$が、広がりの目安になる。])

#step(4, [計算に便利な形])[
  $(X - mu)^2 = X^2 - 2 mu X + mu^2$の期待値を、線形性を使って求めると
  $ chevron.l X^2 chevron.r - 2 mu chevron.l X chevron.r + mu^2 = chevron.l X^2 chevron.r - mu^2 $
  なので
  $ sigma^2 = chevron.l X^2 chevron.r - chevron.l X chevron.r^2 $
  です。サイコロでは
  $ chevron.l X^2 chevron.r = (1 + 4 + 9 + 16 + 25 + 36) / 6 = 91 / 6, quad sigma^2 = 91 / 6 - 3.5^2 = 35 / 12 $
  で、$sigma approx 1.71$です。

  崩壊するまでの時間では、#study-ref("read-4")[解説例「平均寿命」]と同じ部分積分（$f = t^2$）と$chevron.l T chevron.r = tau$から
  $ chevron.l T^2 chevron.r = integral_0^infinity t^2 dot 1 / tau upright(e)^(-t slash tau) dif t = [-t^2 upright(e)^(-t slash tau)]_0^infinity + 2 integral_0^infinity t upright(e)^(-t slash tau) dif t = 0 + 2 tau chevron.l T chevron.r = 2 tau^2 $
  です。分散は$tau^2$、標準偏差は$sigma = tau$で、平均と同じ大きさだけばらつきます。
]

#readeq[
  - #strong[単位]：$sigma$の単位は$X$と同じです。分散の単位は、その2乗です。
  - #strong[定数倍とずらし]：$Y = a X + b$なら、$Y$の平均からのずれは$a (X - mu)$なので、$sigma_Y^2 = a^2 sigma_X^2$、$sigma_Y = abs(a) sigma_X$です。全体をずらしても（$b$）、広がりは変わりません。
  - #strong[0になるとき]：$sigma^2 = 0$になるのは、$X$が確率1で$mu$に等しいときだけです。
]

#part[独立な確率変数の和]

#step(5, [独立なら、分散は足し算])[
  $X$と$Y$が独立、つまりどの$i$、$j$でも$p_(i j) = P(X = x_i) P(Y = y_j)$（連続な値なら$p(x, y) = p_X (x) p_Y (y)$で、和は積分に変わります）なら
  $ chevron.l X Y chevron.r = sum_(i, j) x_i y_j P(X = x_i) P(Y = y_j) = chevron.l X chevron.r chevron.l Y chevron.r $
  です。和の分散は、平均を引いた$X' = X - mu_X$、$Y' = Y - mu_Y$を使って
  $ sigma_(X + Y)^2 = chevron.l (X' + Y')^2 chevron.r = chevron.l X'^2 chevron.r + 2 chevron.l X' Y' chevron.r + chevron.l Y'^2 chevron.r $
  です。$X'$と$Y'$は、値がずれるだけで確率は同じ$p_(i j)$なので、独立なら上と同じ計算で$chevron.l X' Y' chevron.r = chevron.l X' chevron.r chevron.l Y' chevron.r = 0 times 0 = 0$となり、真ん中の項が消えます。
]

#theorem(title: [独立な確率変数の和])[
  $X$と$Y$が独立なら
  $ chevron.l X Y chevron.r = chevron.l X chevron.r chevron.l Y chevron.r, quad sigma_(X + Y)^2 = sigma_X^2 + sigma_Y^2 $
  です。互いに独立で同じ分布（平均$mu$、分散$sigma^2$）の$N$~個の確率変数の和$S$では、$chevron.l S chevron.r = N mu$、$sigma_S = sqrt(N) sigma$です。
]

#readeq[
  - #strong[$sqrt(N)$で広がる]：$N$~個足すと、平均は（独立でなくても）$N$~倍ですが、広がりは$sqrt(N)$~倍にしかなりません。正と負のずれが、ある程度打ち消し合うからです。
  - #strong[平均をとると狭まる]：$S slash N$（$N$~個の平均）の標準偏差は$sqrt(N) sigma slash N = sigma slash sqrt(N)$です。たくさん平均するほど期待値に近づくので、第9節で測定値の平均に使います。
]

#stuck[
  #qa(
    [独立でないと、分散の足し算は本当に成り立たないのですか。],
    [成り立たないことがあります。極端な例として$Y = X$とすると、$X + Y = 2 X$で、分散は$4 sigma_X^2$です。$sigma_X^2 + sigma_Y^2 = 2 sigma_X^2$とは違います。真ん中の項$2 chevron.l X' Y' chevron.r$が残るからです。],
  )
  #qa(
    [なぜ、ずれの絶対値ではなく、2乗を平均するのですか。],
    [絶対値の平均も広がりの目安になりますが、2乗にすると、ステップ4やステップ5のように、展開して線形性を使った計算ができます。独立な和の分散が足し算になるのも、2乗を使うからです。],
  )
]

#misread[
  「$chevron.l X^2 chevron.r = chevron.l X chevron.r^2$」は誤りです。2つの差がちょうど分散で、$X$がばらつく限り正です。同じように、ふつうは$chevron.l g(X) chevron.r != g(chevron.l X chevron.r)$です。

  期待値と関数の順番は、1次式でないと入れかえられません。
]

#summary[期待値は$chevron.l X chevron.r = sum x_k p_k$や$integral x p(x) dif x$、分散は$sigma^2 = chevron.l X^2 chevron.r - chevron.l X chevron.r^2$です。\ 独立な確率変数の和では、分散が足し算になり、$N$~個の和の標準偏差は$sqrt(N) sigma$です。]

#part[確認問題]

#exercise("s3.1", [3.1])[
  $X$は$0 <= x <= L$で一様に分布する確率変数です（確率密度関数は$1 slash L$）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$chevron.l X chevron.r$、$chevron.l X^2 chevron.r$、分散、標準偏差を求めなさい。],
    [(2)　電圧を0.01~V刻みで表示する計器では、表示の値と本当の値の差が$-0.005$~Vから$0.005$~Vの間で一様に分布するとみなせます。この差の標準偏差を求めなさい。],
  )
]

#exercise("s3.2", [3.2])[
  2つのサイコロの目の和を$S$とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　定理を使って、$chevron.l S chevron.r$と$S$の分散を求めなさい。],
    [(2)　$S$の分布（$S = 2, 3, dots, 12$の確率）を書き出し、そこから直接$chevron.l S chevron.r$と分散を求めて、(1)と比べなさい。],
  )
]

#exercise("s3.3", [3.3])[
  平均$mu$、標準偏差$sigma$（$sigma > 0$）の確率変数$X$と、正の数$k$を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$sigma^2 = chevron.l (X - mu)^2 chevron.r$の和（または積分）を、$abs(X - mu) >= k sigma$となる部分だけに制限して小さく見積もり、$P(abs(X - mu) >= k sigma) <= 1 slash k^2$を示しなさい。],
    [(2)　$k = 2$のとき、指数分布で$P(abs(T - tau) >= 2 tau)$を求め、(1)の上限と比べなさい。],
  )
]

#deepdive[
  確認問題3.3の不等式（チェビシェフの不等式）を$N$~個の平均$S slash N$に使うと、どんな$epsilon > 0$でも、$N$を大きくすると$S slash N$が期待値から$epsilon$以上ずれる確率は0に近づきます（大数の法則）。

  期待値と分散の記号は、量子力学でも同じ形で使います（第38巻第9節「演算子と期待値」、第39巻第8節「不確定性関係」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([期待値を計算し、線形性を使える], [ステップ1・2、定義（期待値）、式を読む、#study-ref("read-4")[解説例「平均寿命」]、確認問題3.1・3.2]),
  ([分散と標準偏差を定義し、計算できる], [ステップ3・4、図3.1、定義、式を読む、よくある誤解、確認問題3.1・3.3]),
  ([独立な確率変数の和の期待値と分散を求められる], [ステップ5、定理、式を読む、手が止まりやすいところ、確認問題3.2]),
)

#nextsec([第4節　二項分布])[
  独立な試行を繰り返したとき、ある結果が何回起こるかの分布を求めます。
]
]
