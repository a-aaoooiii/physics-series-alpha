#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図9.1：相関係数0、0.8、−0.8の分布（どちらも平均0、標準偏差1）から取り出した40~個ずつの点（乱数で1回だけ作って固定したもの）。
#let pts91 = (
  ((-0.79, 0.24), (-0.05, 0.05), (0.64, -0.04), (0.53, -0.95), (-0.75, -0.95), (1.99, -0.63), (-0.81, 0.53), (0.25, -0.68), (-0.02, -0.61), (0.9, 0.84), (0.87, 0.73), (1.19, 0.37), (-0.59, -0.01), (0.21, 0.03), (-1.96, -1.13), (0.71, -0.3), (-0.75, 0.32), (1.24, -0.78), (0.14, 1.3), (-0.48, 0.01), (-0.49, -1.57), (-1.06, -0.03), (0.03, -0.98), (-1.98, -0.15), (0.14, 0.55), (-1.68, -0.91), (2.04, -0.53), (-0.3, -0.98), (1.79, -1.47), (-0.58, -0.56), (-0.72, 0.31), (-1.67, -1.02), (0.1, -1.15), (-0.68, 1.27), (-0.66, -0.65), (-1.39, 0.21), (-0.66, -0.93), (-0.71, 0.52), (0.03, -0.28), (-0.01, -0.65)),
  ((-0.38, 0.21), (0.47, 0.2), (0.82, 0.41), (-0.18, -0.28), (0.0, 0.75), (1.64, 1.95), (0.01, 0.98), (0.02, 0.6), (-0.05, -0.04), (0.36, 0.99), (-0.44, -0.18), (-0.6, -0.82), (-1.35, -1.01), (0.26, 0.47), (0.67, 1.26), (-0.18, 0.76), (-0.4, -0.67), (-0.95, 0.09), (-1.54, 0.09), (1.16, 2.3), (0.17, 0.33), (-0.77, -0.74), (0.87, -0.58), (-1.45, -1.38), (0.41, 0.73), (1.31, 0.92), (0.08, -0.2), (0.41, 1.83), (0.99, 0.62), (0.31, -0.16), (-0.39, -0.02), (-0.4, 0.64), (-0.54, -0.56), (-0.47, -0.32), (1.89, 1.86), (0.52, 0.97), (-1.15, -0.33), (0.79, 0.47), (0.18, 0.14), (1.21, 2.0)),
  ((-0.62, -0.99), (0.61, -0.7), (-0.73, 1.4), (-1.56, 1.3), (0.1, 0.52), (0.15, 0.02), (0.56, -0.7), (0.03, 0.21), (0.59, -0.53), (-1.41, 1.1), (0.99, -0.99), (-0.23, 0.62), (-0.34, 0.53), (-0.21, -0.2), (-1.85, 1.98), (0.45, -1.17), (-0.79, 0.37), (0.67, 0.46), (-0.31, 0.2), (0.86, -1.01), (0.11, -0.64), (1.22, -1.72), (1.12, 0.2), (-1.11, 0.03), (0.58, -0.37), (-0.64, 0.81), (1.4, -1.09), (-0.19, 0.85), (-0.29, -0.02), (0.62, -0.53), (-0.46, 0.93), (-0.21, 0.26), (-0.97, 0.61), (0.39, -0.71), (-0.12, -0.55), (0.47, -1.63), (0.67, -0.28), (-0.93, 0.16), (-0.16, 0.11), (0.27, -0.44)),
)
#let fig91 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.52
  for (k, (title, data)) in (([$rho = 0$], pts91.at(0)), ([$rho = 0.8$], pts91.at(1)), ([$rho = -0.8$], pts91.at(2))).enumerate() {
    let ox = k * 3.4
    line((ox - 2.7 * s, 0), (ox + 2.8 * s, 0), stroke: 0.5pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.4))
    line((ox, -2.7 * s), (ox, 2.8 * s), stroke: 0.5pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.4))
    content((ox + 2.85 * s, 0), anchor: "west", lab(size: 8pt)[$X$])
    content((ox + 0.06, 2.85 * s), anchor: "south-west", lab(size: 8pt)[$Y$])
    for (x, y) in data { circle((ox + x * s, y * s), radius: 0.045, fill: c.blue, stroke: none) }
    content((ox, -2.95 * s), anchor: "north", lab(size: 8pt)[#title])
  }
})

// 図9.2：関数のグラフを接線で置きかえると、xのばらつき σ_xが、fのばらつき |f'| σ_xに移る。
#let fig92 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let f(x) = 0.35 * x * x + 0.3
  let x0 = 2.0
  let sl = 0.7 * x0
  line((0, 0), (4.2, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  line((0, 0), (0, 3.6), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((4.25, 0), anchor: "west", lab(size: 8pt)[$x$])
  content((0.06, 3.65), anchor: "south-west", lab(size: 8pt)[$f$])
  fplot(f, 0.2, 3.1, n: 80, stroke: 1.3pt + c.blue)
  line((x0 - 1.0, f(x0) - sl), (x0 + 1.0, f(x0) + sl), stroke: (paint: c.orange, thickness: 0.9pt, dash: "dashed"))
  let dx = 0.45
  rect((x0 - dx, 0), (x0 + dx, 0.12), fill: c.green-l, stroke: none)
  line((x0 - dx, 0.06), (x0 + dx, 0.06), stroke: 1.2pt + c.green)
  content((x0, -0.08), anchor: "north", lab(size: 8pt, fill: c.green)[$plus.minus sigma_x$])
  line((0.06, f(x0) - sl * dx), (0.06, f(x0) + sl * dx), stroke: 1.2pt + c.green)
  content((0.14, f(x0) + sl * dx + 0.05), anchor: "south-west", lab(size: 8pt, fill: c.green)[$plus.minus abs(f') sigma_x$])
  for xx in (x0 - dx, x0 + dx) {
    line((xx, 0), (xx, f(x0) + sl * (xx - x0)), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
    line((0, f(x0) + sl * (xx - x0)), (xx, f(x0) + sl * (xx - x0)), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  }
  circle((x0, f(x0)), radius: 0.05, fill: c.ink, stroke: none)
  content((x0 + 1.05, f(x0) + sl + 0.05), anchor: "south-west", lab(size: 8pt, fill: c.orange)[接線])
})

#opener(no: 9, title: [誤差の伝播], subtitle: [測った量のばらつきが、計算した量にどう伝わるか])

#goals(time: [70〜90~分],
  [#strong[共分散]と#strong[相関係数]を定義し、2つの確率変数の和の分散を、共分散を含めて求められる],
  [1次の近似から、測った量の関数のばらつきを求める#strong[誤差の伝播]の式を導き、使える],
  [同じ量を$N$~回測った平均のばらつきが$sigma slash sqrt(N)$になることを示し、ばらつきを見積もるとき$N - 1$で割る理由を説明できる],
)

#prereq[第3節（分散、独立な和）、第2巻第1節（1~次の近似）、第4巻第7節（全微分、多変数の1~次の近似）。下の「思い出そう」で確認します。]

#part[なぜこれが必要？]

振り子の長さ$L$と周期$T$を測って、重力加速度を$g = 4 pi^2 L slash T^2$で求めるとします。第4巻第7節では、ずれの大きさと向きが分かっているときに、全微分で$g$のずれを見積もりました。

けれども実際には、$L$も$T$も、測るたびに少しずつ違う値になります。そのばらつきは、計算した$g$にどれだけ伝わるのでしょうか。

また、$L$と$T$のどちらの測定精度を上げると、$g$のばらつきをより小さくできるでしょうか。実験の報告では、値と一緒に、そのばらつきを示す必要があります。この節では、そのための計算の規則を導きます。

#recall(src: [第3節、第2巻第1節、第4巻第7節])[
  - 分散（第3節）：$sigma^2 = chevron.l (X - mu)^2 chevron.r = chevron.l X^2 chevron.r - chevron.l X chevron.r^2$で、$Y = a X + b$なら$sigma_Y^2 = a^2 sigma_X^2$です。独立な確率変数の和の分散は、それぞれの分散の和です。
  - 1次の近似（第2巻第1節）：$x$が$a$に近いとき、$f(x) approx f(a) + f'(a) (x - a)$です。
  - 多変数の1次の近似（第4巻第7節）：点$(x, y)$が$(a, b)$に近いとき
    $ f(x, y) approx f(a, b) + f_x (x - a) + f_y (y - b) $
    です。$f_x = partial f slash partial x$、$f_y = partial f slash partial y$は$(a, b)$での値です（この節では、この略記を使います）。
]

#part[共分散]

#step(1, [独立でない2つの量の和])[
  2つの確率変数$X$、$Y$（平均$mu_X$、$mu_Y$）の和の分散を、第3節のステップ5と同じように展開すると
  $ sigma_(X + Y)^2 = sigma_X^2 + sigma_Y^2 + 2 chevron.l (X - mu_X)(Y - mu_Y) chevron.r $
  です。独立なら最後の項は0でしたが、独立でないときは残ります。この項に入る量は、$X$が平均より大きいときに$Y$も大きくなりやすいなら正、小さくなりやすいなら負になります（図9.1）。
]

#definition(title: [定義　共分散と相関係数])[
  2つの確率変数$X$、$Y$について
  $ sigma_(X Y) = chevron.l (X - mu_X)(Y - mu_Y) chevron.r = chevron.l X Y chevron.r - chevron.l X chevron.r chevron.l Y chevron.r $
  を、$X$と$Y$の#strong[共分散]（covariance）と呼びます。両方の標準偏差が正のとき、その積で割った$rho = sigma_(X Y) slash (sigma_X sigma_Y)$を、#strong[相関係数]（correlation coefficient）と呼びます（密度の$rho$とは別のものです）。
]

#zu("9.1", fig91, [相関係数が0、0.8、$-0.8$の分布（どれも平均0、標準偏差1）から取り出した40~個ずつの点。$rho > 0$では右上がり、$rho < 0$では右下がりに並ぶ。])

#readeq[
  - #strong[独立なら0]：$X$と$Y$が独立なら$chevron.l X Y chevron.r = chevron.l X chevron.r chevron.l Y chevron.r$なので、$sigma_(X Y) = 0$です。
  - #strong[単位]：$sigma_(X Y)$の単位は、$X$の単位と$Y$の単位の積です。$rho$は、単位のない数です。
  - #strong[1次式の分散]：$Z = a X + b Y$なら同じ展開で$sigma_Z^2 = a^2 sigma_X^2 + b^2 sigma_Y^2 + 2 a b sigma_(X Y)$です。
  - #strong[相関係数の範囲]：上の式で$a = 1 slash sigma_X$、$b = plus.minus 1 slash sigma_Y$とおくと、$X slash sigma_X plus.minus Y slash sigma_Y$の分散は$1 + 1 plus.minus 2 rho$です。分散は負になれないので$1 plus.minus rho >= 0$、つまり$-1 <= rho <= 1$です。$rho = plus.minus 1$は、$Y$が$X$の1次式で決まってしまう場合です。
]

#part[誤差の伝播]

#step(2, [ばらつきが小さければ、1次式とみなせる])[
  測った量$X$、$Y$から、関数$f(X, Y)$を計算します。$X$、$Y$のばらつきが小さく、その範囲で$f$が1次式とみなせるとします。多変数の1次の近似から
  $ f(X, Y) approx f(mu_X, mu_Y) + f_x (X - mu_X) + f_y (Y - mu_Y) $
  です（偏微分は$(mu_X, mu_Y)$での値）。右辺の1つ目の項は定数なので、$f$のばらつきは、残りの1次式のばらつきです。

  その分散は、式を読むの「1次式の分散」で$a = f_x$、$b = f_y$とおいたものです（図9.2）。
]

#theorem(title: [誤差の伝播])[
  $X$、$Y$のばらつきが小さいとき、$f(X, Y)$の分散は
  $ sigma_f^2 approx f_x^2 sigma_X^2 + f_y^2 sigma_Y^2 + 2 f_x f_y sigma_(X Y) $
  で、$X$と$Y$が独立なら、最後の項がなくなります。変数が3つ以上でも同じで、独立なら、変数ごとに偏微分の2乗と分散の積を足し合わせます。

  このようにして、測った量のばらつきから計算した量のばらつきを求めることを、#strong[誤差の伝播]（propagation of errors）と呼びます。
]

#zu("9.2", fig92, [グラフを接線で置き換えると、$x$のばらつき$sigma_x$は、$f$のばらつき$abs(f') sigma_x$に移る。])

#readeq[
  - #strong[2乗で足す]：独立な量から伝わるばらつきは、2乗して足してから平方根をとります。和なら$sigma_(X + Y) = sqrt(sigma_X^2 + sigma_Y^2)$で、$sigma_X + sigma_Y$より小さくなります。ずれが、ある程度打ち消し合うからです。
  - #strong[積と商は割合で]：$f = X^m Y^n$なら、平均の点で$f_x = m f slash mu_X$、$f_y = n f slash mu_Y$（$f$は$f(mu_X, mu_Y)$）なので、独立なら
    $ (sigma_f / f)^2 approx m^2 (sigma_X / mu_X)^2 + n^2 (sigma_Y / mu_Y)^2 $
    です。べきの絶対値が大きい量ほど、同じ相対誤差でも結果のばらつきが大きくなります。
  - #strong[使える範囲]：ばらつきの範囲で$f$が1次式とみなせることが必要です。$f = 1 slash X$で$X$が0に近いときのように、そうでない場合は使えません。
]

#example("read-9",split:false,title: [振り子で測った重力加速度])[
  振り子の長さが$L = 1.000 plus.minus 0.002$~m、周期が$T = 2.007 plus.minus 0.005$~s（$plus.minus$のあとは標準偏差）で、2つは独立に測りました。$g = 4 pi^2 L slash T^2 approx 9.801$~m/s²です。

  $g = 4 pi^2 L^1 T^(-2)$なので、積と商の式で$m = 1$、$n = -2$とおくと
  $ sigma_g / g approx sqrt((0.002 / 1.000)^2 + (2 times 0.005 / 2.007)^2) = sqrt(4.0 times 10^(-6) + 2.48 times 10^(-5)) approx 5.4 times 10^(-3) $
  なので、$sigma_g approx 0.05$~m/s²、$g = 9.80 plus.minus 0.05$~m/s²です。平方根の中の項を比べると、周期の項は長さの項の約6~倍です。両者の測定精度を同じ割合だけ改善できるなら、周期の精度を上げるほうが$g$のばらつきを小さくできます。
]

#part[平均をとる]

#step(3, [平均のばらつき])[
  同じ量を、互いに独立に$N$~回測った値$x_1, dots, x_N$が、どれも平均$mu$、標準偏差$sigma$の分布に従うとします。

  平均$overline(x) = (x_1 + dots.c + x_N) slash N$は、係数がすべて$1 slash N$の1次式なので、誤差の伝播の式（いまは1次式なので、近似ではなく等号です）から
  $ sigma_(overline(x))^2 = N times (1 / N)^2 sigma^2 = sigma^2 / N, quad sigma_(overline(x)) = sigma / sqrt(N) $
  です。100~回測って平均すると、ばらつきは$1 slash 10$になります。

  実際には、$sigma$も測った値から見積もります。そのときは、$overline(x)$からのずれの2乗の和を$N - 1$で割った$s^2 = sum (x_i - overline(x))^2 slash (N - 1)$を使います。

  $overline(x)$は測った値に合わせて決まるので、$overline(x)$からのずれは$mu$からのずれより少し小さく出ます。その分を補うのが$N - 1$です（確認問題9.3）。
]

#stuck[
  #qa(
    [なぜ、ばらつきをそのまま足さずに、2乗して足すのですか。],
    [独立な2つの量のずれは、同じ向きのことも逆向きのこともあり、平均すると打ち消し合う分があるからです。分散（2乗の平均）なら、第3節の定理どおり、ちょうど足し算になります。],
  )
  #qa(
    [#study-ref("read-9")[解説例「振り子で測った重力加速度」]の$L$や$T$の$plus.minus$は、1~回の測定のばらつきですか、平均のばらつきですか。],
    [ここでは、何回か測った平均のばらつき（ステップ3の$sigma slash sqrt(N)$）を書いています。どちらを使うかは、何を報告したいかで決まります。$g$の値の確かさを示すには、平均のばらつきを伝えます。],
  )
]

#misread[
  「2つの量の和のばらつきは、それぞれのばらつきの和$sigma_X + sigma_Y$である」は誤りです。独立なら$sqrt(sigma_X^2 + sigma_Y^2)$です。

  $sigma_X + sigma_Y$になるのは、相関係数が1で、ずれがいつも同じ向きにそろうときだけです。
]

#summary[独立でない量の和には共分散$sigma_(X Y)$が入り、$sigma_f^2 approx f_x^2 sigma_X^2 + f_y^2 sigma_Y^2 + 2 f_x f_y sigma_(X Y)$です。\ 独立な$N$~回の測定の平均のばらつきは、$sigma slash sqrt(N)$です。]

#part[確認問題]

#exercise("s9.1", [9.1])[
  $sigma_X = 3$、$sigma_Y = 4$の2つの確率変数について、$X + Y$と$X - Y$の標準偏差を求めなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$X$と$Y$が独立な場合。],
    [(2)　相関係数が$rho = 0.5$の場合。],
  )
]

#exercise("s9.2", [9.2])[
  質量$m = 2.00 plus.minus 0.02$~kg、速さ$v = 3.00 plus.minus 0.06$~m/s（独立）の物体の運動エネルギー$K = m v^2 slash 2$について答えなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$K$の値と、そのばらつきを求めなさい。],
    [(2)　$m$と$v$のどちらのばらつきが、$K$のばらつきをより大きくしていますか。],
  )
]

#exercise("s9.3", [9.3])[
  互いに独立で、どれも平均$mu$、分散$sigma^2$の分布に従う$x_1, dots, x_N$と、その平均$overline(x)$を考えます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$sum_i (x_i - overline(x))^2 = sum_i (x_i - mu)^2 - N (overline(x) - mu)^2$を示しなさい。],
    [(2)　(1)の期待値をとって、$chevron.l sum_i (x_i - overline(x))^2 chevron.r = (N - 1) sigma^2$を示しなさい。],
  )
]

#deepdive[
  実験の報告では、統計から見積もったばらつきと、計器の目盛りなど、測定値以外の情報から見積もったばらつきを、この節と同じ式でまとめます（第63巻第2節「不確かさの合成」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([共分散と相関係数を定義し、和の分散を求められる], [ステップ1、定義、図9.1、式を読む、確認問題9.1]),
  ([誤差の伝播の式を導き、使える], [ステップ2、定理、図9.2、式を読む、#study-ref("read-9")[解説例「振り子で測った重力加速度」]、確認問題9.2]),
  ([平均のばらつき$sigma slash sqrt(N)$を示し、$N - 1$で割る理由を説明できる], [ステップ3、確認問題9.3]),
)

#nextsec([第10節　最小2乗法])[
  ばらつきのある測定値に、最もよく合う直線を引く方法を導きます。
]
]
