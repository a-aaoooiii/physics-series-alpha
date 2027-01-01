#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ──────────────────────────────────────────────
// 図4.2：不確かさのちがう4点（x = 1, 2, 3, 4、y = 2.0, 4.1, 5.9, 7.0、σ = 0.1, 0.1, 0.1, 0.5）。
// 重みつき最小2乗法の直線 y = 1.917x + 0.155（青）と、重みをつけない直線 y = 1.68x + 0.55（灰の破線）。
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.3
  let sy = 0.55
  xy-axes(x0: 0, x1: 4.6, y0: 0, y1: 9, sx: sx, sy: sy, xt: (1, 2, 3, 4), yt: (2, 4, 6, 8), xl: [$x$], yl: [$y$])
  fplot(x => 1.68 * x + 0.55, 0.3, 4.5, sx: sx, sy: sy, n: 2, stroke: (paint: c.sub, thickness: 0.9pt, dash: "dashed"))
  fplot(x => 1.9171 * x + 0.1549, 0.3, 4.5, sx: sx, sy: sy, n: 2, stroke: 1pt + c.blue)
  for (x, y, s) in ((1, 2.0, 0.1), (2, 4.1, 0.1), (3, 5.9, 0.1), (4, 7.0, 0.5)) {
    line((x * sx, (y - s) * sy), (x * sx, (y + s) * sy), stroke: 0.7pt + c.ink)
    line((x * sx - 0.06, (y - s) * sy), (x * sx + 0.06, (y - s) * sy), stroke: 0.7pt + c.ink)
    line((x * sx - 0.06, (y + s) * sy), (x * sx + 0.06, (y + s) * sy), stroke: 0.7pt + c.ink)
    circle((x * sx, y * sy), radius: 0.06, fill: c.red, stroke: none)
  }
  content((4.3 * sx, 9.0 * sy), anchor: "east", lab(size: 7.5pt, fill: c.blue)[重みつき])
  content((4.6 * sx, 8.05 * sy), anchor: "west", lab(size: 7.5pt, fill: c.sub)[重みなし])
})

// 図4.1：2つの測定 9.79 ± 0.02 と 9.83 ± 0.04 の重みつき平均。χ²(μ) は放物線で、最小は μ = 9.798（χ² = 0.80）、
// 最小から 1 だけ大きくなる μ = 9.798 ± 0.018 が、平均の不確かさの幅。
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let m0 = 9.798
  let W = 3125.0
  let chisq(m) = 0.8 + W * (m - m0) * (m - m0)
  let sx = 60.0
  let sy = 0.9
  let X(m) = (m - 9.74) * sx
  line((X(9.74), 0), (X(9.86), 0), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 5.4 * sy), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  for (v, s) in ((9.76, "9.76"), (9.78, "9.78"), (9.80, "9.80"), (9.82, "9.82"), (9.84, "9.84")) {
    line((X(v), 0), (X(v), -0.07), stroke: 0.5pt + c.sub)
    content((X(v), -0.1), anchor: "north", lab(size: 7.5pt)[#s])
  }
  for k in (1, 2, 3, 4, 5) {
    line((0, k * sy), (-0.07, k * sy), stroke: 0.5pt + c.sub)
    content((-0.1, k * sy), anchor: "east", lab(size: 7.5pt)[#str(k)])
  }
  content((X(9.86) + 0.1, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$mu$])
  content((0, 5.5 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[$chi^2$])
  let pts = range(0, 81).map(i => {
    let m = m0 - 0.0372 + 0.0744 * i / 80
    (X(m), chisq(m) * sy)
  })
  line(..pts, stroke: 1pt + c.blue)
  line((X(9.74), 1.8 * sy), (X(9.86), 1.8 * sy), stroke: (paint: c.red, thickness: 0.6pt, dash: "dashed"))
  line((X(9.74), 0.8 * sy), (X(9.86), 0.8 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  for m in (m0 - 0.0179, m0 + 0.0179) {
    line((X(m), 0), (X(m), 1.8 * sy), stroke: (paint: c.red, thickness: 0.6pt, dash: "dotted"))
  }
  content((X(9.86), 1.8 * sy + 0.1), anchor: "south-east", lab(size: 8pt, fill: c.red)[最小値 + 1])
  content((X(m0), 0.25), anchor: "south", lab(size: 7.5pt, fill: c.red)[$plus.minus sigma_mu$])
})

#opener(no: 4, title: [データの当てはめ], subtitle: [不確かさを重みにして、いちばんありそうな定数を決める])

#goals(time: [80〜100分],
  [ずれがガウス分布にしたがうとき、#strong[最尤法]が、ずれを不確かさで割って2#sym.wj;乗した和（#strong[カイ2#sym.wj;乗]）を最小にすることと同じになることを導ける],
  [点ごとの不確かさを重みにする#strong[重みつき最小2乗法]で直線を当てはめ、傾きと切片の不確かさと共分散を求められる],
  [カイ2#sym.wj;乗と自由度から、当てはまりのよしあしと、不確かさの見積もりの妥当さを判断できる],
)

#prereq[#box[第34巻第6節]・#box[第9節]・#box[第10節]（ガウス分布、共分散、最小2乗法）、#box[第63巻第1〜3節]（不確かさ、図3.1）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第3節]の図3.1では、どの点も同じ重みで直線を当てはめました。けれども、測った点の不確かさは、点ごとにちがうことがよくあります。

ずっと精密な点と、不確かさの大きい点を同じに扱うのは、もったいない使い方です。また、当てはめた傾きや切片がどれだけ確かか、そもそも直線という模型が合っているのかも知りたいところです。

この節では、「いちばんありそうな定数を選ぶ」という考え方から当てはめ方を導き、この3~つに答えます。

#recall(src: [#box[第34巻第6節]・#box[第9節]・#box[第10節]])[
  - ガウス分布（#box[第34巻第6節]）：平均$mu$、標準偏差$sigma$のガウス分布の確率密度は$p(x) = exp(-(x - mu)^2 slash (2 sigma^2)) slash sqrt(2 pi sigma^2)$です。
  - 最小2乗法（#box[第34巻第10節]）：どの点も同じ標準偏差$sigma$のとき、縦のずれの2#sym.wj;乗の和を最小にする直線の傾き$a$と切片$b$の標準偏差は$sigma_a = sigma sqrt(N slash Delta)$、$sigma_b = sigma sqrt(S_(x x) slash Delta)$（$Delta = N S_(x x) - S_x^2$）でした。
  - 共分散（#box[第34巻第9節]）：$sigma_(X Y) = chevron.l (X - mu_X)(Y - mu_Y) chevron.r$で、誤差の伝播の式には、独立でないとき$2 f_x f_y sigma_(X Y)$の項が入りました。1#sym.wj;次式$sum c_i Y_i$の分散は、$Y_i$が独立なら$sum c_i^2 sigma_i^2$です。
]

#part[いちばんありそうな定数]

#step(1, [尤度])[
  $x_i$で測った値$y_i$（$i = 1, dots, N$）が、定数$theta$をふくむ模型$f(x; theta)$のまわりに、互いに独立に、標準偏差$sigma_i$のガウス分布でばらつくとします。

  この測定の結果$y_1, dots, y_N$が得られる確率密度は
  $ L(theta) = product_(i = 1)^N 1 / sqrt(2 pi sigma_i^2) exp(-(y_i - f(x_i; theta))^2 / (2 sigma_i^2)) $
  です。データを決まったものとみて、$theta$の関数と見たとき、$L(theta)$を尤度（ゆうど、likelihood）と呼びます。

  $L$が大きい$theta$ほど、いま手にしているデータを出しやすい、ありそうな定数です。
]

#definition(title: [定義　最尤法])[
  尤度$L(theta)$をいちばん大きくする$theta$を、模型の定数の見積もりとする方法を、#strong[最尤法]（さいゆうほう、maximum likelihood method）と呼びます。
]

#step(2, [カイ2#sym.wj;乗を最小にする])[
  $L$の対数をとって（積の対数は対数の和）$-2$をかけると
  $ -2 ln L = sum_(i = 1)^N ((y_i - f(x_i; theta)) / sigma_i)^2 + sum_(i = 1)^N ln (2 pi sigma_i^2) $
  です。右辺の2~つめの和は$theta$によらないので、$L$を最大にすることは、1~つめの和を最小にすることと同じです。
]

#definition(title: [定義　カイ2#sym.wj;乗])[
  測った値と模型のずれを、それぞれの不確かさで割って2#sym.wj;乗し、足した量
  $ chi^2 = sum_(i = 1)^N ((y_i - f(x_i; theta)) / sigma_i)^2 $
  を、#strong[カイ2#sym.wj;乗]（chi-squared）と呼びます。
]

#theorem(title: [定理　最尤法と最小2乗法])[
  ずれが互いに独立なガウス分布にしたがい、標準偏差$sigma_i$が$theta$によらないとき、最尤法の見積もりは、カイ2#sym.wj;乗を最小にする$theta$です。

  どの点も同じ$sigma$なら、#box[第34巻]の最小2乗法と同じになります。
]

#step(3, [重みつき平均])[
  いちばん簡単な模型は、定数$f = mu$です。同じ量を不確かさのちがう方法で測った$y_i plus.minus sigma_i$をまとめるときにあたります。

  重み$w_i = 1 slash sigma_i^2$を使うと、$chi^2 = sum w_i (y_i - mu)^2$を$mu$で微分して0とおいて
  $ hat(mu) = (sum w_i y_i) / (sum w_i), quad sigma_mu = 1 / sqrt(sum w_i) $
  です（$hat(mu)$のハットは、データから見積もった値の印です）。$sigma_mu$は、$hat(mu)$が$y_i$の1#sym.wj;次式（係数$w_i slash sum w_i$）なので、$sigma_mu^2 = sum (w_i slash sum w_i)^2 sigma_i^2 = 1 slash sum w_i$から出ます。

  不確かさの小さい測定ほど、2#sym.wj;乗に反比例して重く数えられます。
]

#example("read-4",split:false,title: [2~つの測定をまとめる])[
  重力加速度の2~つの測定$9.79 plus.minus 0.02$と$9.83 plus.minus 0.04$（単位は$"m/s"^2$）をまとめます。重みは$1 slash 0.02^2 = 2500$と$1 slash 0.04^2 = 625$なので
  $ hat(mu) = (2500 times 9.79 + 625 times 9.83) / 3125 approx 9.798, quad sigma_mu = 1 / sqrt(3125) approx 0.018 $
  で、結果は$(9.798 plus.minus 0.018) space "m/s"^2$です。どちらの測定より不確かさが小さくなります。$chi^2$を$mu$の関数としてかくと、最小値0.80の放物線で、最小値から1だけ大きくなる$mu$が$hat(mu) plus.minus sigma_mu$です（図4.1）。

  $chi^2 = chi^2_"最小" + (mu - hat(mu))^2 sum w_i$だからです。
]

#zu("4.1", fig41, [2~つの測定の重みつき平均。$chi^2(mu)$（青）は放物線で、最小になる$mu = 9.798$が見積もり。最小値から1だけ大きくなる2#sym.wj;点（赤）が$hat(mu) plus.minus sigma_mu$で、不確かさは$sigma_mu = 0.018$。])

#part[直線の当てはめ]

#step(4, [重みつきの直線])[
  直線$f = a x + b$では、$chi^2 = sum w_i (y_i - a x_i - b)^2$を$a$と$b$で偏微分して0とおきます。重みつきの和を$S = sum w_i$、$S_x = sum w_i x_i$、$S_(x x) = sum w_i x_i^2$、$S_y = sum w_i y_i$、$S_(x y) = sum w_i x_i y_i$と書くと、#box[第34巻]の式の$N$を$S$に、和を重みつきの和にかえて、次のようになります。
  $ a = (S S_(x y) - S_x S_y) / Delta, quad b = (S_(x x) S_y - S_x S_(x y)) / Delta, quad Delta = S S_(x x) - S_x^2 $
]

#definition(title: [定義　重みつき最小2乗法])[
  点ごとの不確かさ$sigma_i$から重み$w_i = 1 slash sigma_i^2$を決め、$chi^2 = sum w_i (y_i - f(x_i))^2$を最小にするように模型の定数を決める方法を、#strong[重みつき最小2乗法]（weighted least squares）と呼びます。
]

#step(5, [傾きと切片の不確かさと共分散])[
  $a$と$b$は、どちらも$y_i$の1#sym.wj;次式です。$a = sum c_i y_i$の係数は$c_i = w_i (S x_i - S_x) slash Delta$なので、思い出そうの式から
  $ sigma_a^2 = sum c_i^2 sigma_i^2 = 1 / Delta^2 sum w_i (S x_i - S_x)^2 = (S (S S_(x x) - S_x^2)) / Delta^2 = S / Delta $
  です。$b = sum d_i y_i$とすると、共分散は$y_i$が独立なので同じ$i$の積だけが残り、$sigma_(a b) = sum c_i d_i sigma_i^2$です。$sigma_b^2$も同じように計算すると、次の定理になります。
]

#theorem(title: [定理　重みつきの直線の不確かさ])[
  重みつき最小2乗法の傾き$a$と切片$b$の分散と共分散は
  $ sigma_a^2 = S / Delta, quad sigma_b^2 = S_(x x) / Delta, quad sigma_(a b) = -S_x / Delta $
  です。どの点も同じ$sigma$（$w_i = 1 slash sigma^2$）なら、#box[第34巻]の$sigma_a$、$sigma_b$に戻ります。
]

#readeq[
  - #strong[共分散の符号]：$x_i$がどれも正なら$S_x > 0$で、$sigma_(a b) < 0$です。点の集まりの重心を通る直線の傾きを大きくすると、切片は下がるからです。
  - #strong[直線から値を読むとき]：$x$での$y = a x + b$の不確かさは、誤差の伝播から$u(y)^2 = x^2 sigma_a^2 + sigma_b^2 + 2 x sigma_(a b)$で、共分散の項を落とすとまちがえます。
]

#example("read-5",split:false,title: [不確かさのちがう4#sym.wj;点に直線を当てはめる])[
  $x = 1, 2, 3, 4$で$y = 2.0, 4.1, 5.9, 7.0$を測り、不確かさは$sigma = 0.1, 0.1, 0.1, 0.5$でした。重みは$100, 100, 100, 4$で、$S = 304$、$S_x = 616$、$S_(x x) = 1464$、$S_y = 1228$、$S_(x y) = 2902$、$Delta = 65600$です。
  $ a = (304 times 2902 - 616 times 1228) / 65600 approx 1.917, quad b = (1464 times 1228 - 616 times 2902) / 65600 approx 0.155 $
  不確かさは$sigma_a = sqrt(304 slash 65600) approx 0.068$、$sigma_b = sqrt(1464 slash 65600) approx 0.149$です。重みをつけないと、不確かさの大きい4#sym.wj;点目に引きずられて、傾きが1.68になります（図4.2）。
]

#zu("4.2", fig42, [不確かさのちがう4#sym.wj;点への当てはめ。重みつき最小2乗法の直線（青）は、精密な3#sym.wj;点にそって引かれる。重みをつけない直線（灰の破線）は、不確かさの大きい4#sym.wj;点目に引きずられる。])

#part[当てはまりのよしあし]

#step(6, [カイ2#sym.wj;乗の大きさ])[
  模型が正しく、不確かさ$sigma_i$の見積もりも正しければ、カイ2#sym.wj;乗の各項は平均すると1くらいです。

  ただし、定数を当てはめると、そのぶん模型がデータに近づくので、$chi^2$の平均は、点の数$N$から当てはめた定数の数$m$を引いた自由度$nu = N - m$になります（ばらつきの標準偏差は約$sqrt(2 nu)$。どちらも、この巻では証明しません）。

  そこで、$chi^2 slash nu$が1にくらべてどうかを見ます。
  - $chi^2 slash nu$が1よりずっと大きい：模型がちがうか、不確かさを小さく見積もりすぎています。
  - $chi^2 slash nu$が1よりずっと小さい：不確かさを大きく見積もりすぎています。
  #study-ref("read-5")[解説例「不確かさのちがう4#sym.wj;点に直線を当てはめる」]では$chi^2 approx 4.46$、$nu = 4 - 2 = 2$で、$chi^2 slash nu approx 2.2$です。#h(1.2pt)$sqrt(2 nu) = 2$のばらつきを考えると、偶然でも起こりうる大きさで、直線の模型を捨てる理由にはなりません。
]

#stuck[
  #qa(
    [自由度は、なぜ当てはめた定数の数だけ減るのですか。],
    [たとえば2#sym.wj;点に直線を当てはめると、直線は2#sym.wj;点をちょうど通り、$chi^2 = 0$になります。定数を1~つ当てはめるごとに、ずれに1~つの条件（偏微分が0）がかかるので、ずれが自由に動ける数が1~つずつ減ります。#box[第34巻]で、平均からのずれの2#sym.wj;乗の和を$N - 1$で割ったのと同じ理由です。],
  )
]

#misread[
  カイ2乗が小さいほどデータによく合うとは限りません。$chi^2$が自由度よりずっと小さいときは、測定の不確かさを大きく見積もりすぎていないか確かめます。過大な値を使うと、求めた定数の不確かさも大きく見積もってしまいます。

  模型と不確かさの両方が正しければ、$chi^2 slash nu$は1くらいになります。
]

#summary[ガウス分布のずれでは、最尤法はカイ2#sym.wj;乗の最小化で、重みは$1 slash sigma_i^2$です。\ 直線の傾きと切片の分散は$S slash Delta$、$S_(x x) slash Delta$で、$chi^2 slash nu approx 1$が目安です。]

#exercise("E4-0", [2つの時計で測った時間],kind:[例題])[
同じ時間を独立な2つの時計で測ると、50~sと55~sでした。標準不確かさは順に1~sと2~sで、誤差は平均0のガウス分布に従います。

重みつき最小2乗法で時間とその標準不確かさを求めてください。
]

#part[確認問題]

#exercise("s4.1", [4.1])[
  同じ量を3~つの方法で測って、$10.2 plus.minus 0.1$、$10.5 plus.minus 0.2$、$10.0 plus.minus 0.3$を得ました。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　重みつき平均とその不確かさを求めなさい。],
    [(2)　$chi^2$と自由度を求め、3~つの測定がたがいに矛盾しないかを判断しなさい。],
    [(3)　ふつうの平均（重みなし）とくらべ、どちらを結果とすべきかを説明しなさい。],
  )
]

#exercise("s4.2", [4.2])[
  最尤法を、いろいろな場合に使います。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$N$~個の独立な測定値$y_i$が平均$mu$、標準偏差$sigma$の同じガウス分布に従います。尤度$L(mu)$から出発して、$mu$の最尤推定値が算術平均に一致することを示しなさい。],
    [(2)　（1）で、$chi^2(mu)$が最小値から1だけ大きくなる$mu$を求め、$hat(mu)$からのずれが$sigma slash sqrt(N)$になることを確かめなさい。],
    [(3)　原子核の崩壊までの時間$t$が、確率密度$p(t) = ee^(-t slash tau) slash tau$にしたがいます。$N$~個の原子核で時間$t_1, dots, t_N$を測ったとき、$tau$の最尤法の見積もりを求めなさい。],
  )
]

#exercise("s4.3", [4.3])[
  $x = 0, 1, 2$で$y = 1.0, 2.9, 5.2$を測り、不確かさは$sigma = 0.1, 0.1, 0.2$でした。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　重みつき最小2乗法で、直線の傾き$a$と切片$b$を求めなさい。],
    [(2)　$sigma_a$、$sigma_b$、$sigma_(a b)$と、$chi^2$を求めなさい。$chi^2$と自由度から、直線の模型と不確かさの見積もりが妥当かを判断しなさい。],
    [(3)　$x = 3$での$y$の値と不確かさを求めなさい。共分散の項を落とすと、不確かさはいくらになりますか。],
  )
]

#deepdive[
  最小2乗法は、1805~年にルジャンドルが発表し、1809~年にガウスが、ずれのガウス分布と結びつけて論じました。

  模型が定数について1#sym.wj;次式でない場合（$y = A ee^(-x slash lambda)$など）は、$chi^2$の最小を数値計算でくり返し探します。また、$x_i$にも不確かさがあるときは、それも$chi^2$にふくめる方法があります。

  カイ2#sym.wj;乗の分布の形（自由度$nu$ごとに決まる）を使えば、「これだけ大きな$chi^2$が偶然に出る確率」を数で示せます。
]

#block(width:100%,breakable:false)[
#part[要点・関連節]

#clear-check(
  ([最尤法が、ガウス分布のずれではカイ2#sym.wj;乗の最小化と同じになることを導ける], [ステップ1・2、定義（最尤法・カイ2#sym.wj;乗）、定理（最尤法と最小2乗法）、確認問題4.2]),
  ([重みつき最小2乗法で直線を当てはめ、不確かさと共分散を求められる], [ステップ3〜5、定義（重みつき最小2乗法）、定理（重みつきの直線の不確かさ）、式を読む、#study-ref("read-5")[解説例「不確かさのちがう4#sym.wj;点に直線を当てはめる」]、図4.1・4.2、確認問題4.1・4.3]),
  ([カイ2#sym.wj;乗と自由度から当てはまりのよしあしを判断できる], [ステップ6、手が止まりやすいところ、よくある誤解、確認問題4.1(2)・4.3(2)]),
)

#nextsec([第5節　数値計算の基本])[
  ここからは、計算機で物理を調べる方法に進みます。計算機の中の数は、有限のけた数でしか表せません。

  次の節では、その表し方と、計算のたびに生じる丸め誤差、そしてそれが大きくなってしまう場合を見ます。
]
]
