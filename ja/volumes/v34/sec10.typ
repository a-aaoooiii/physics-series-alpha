#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図10.1：解説例の5つの測定点（縦の棒は ±σ = ±0.2）と、最小2乗法で引いた直線y = 1.99x + 0.05。
// 右に、点と直線の縦のずれ（残差）r_iを、縦を1あたり4~cmに引きのばして示す（破線は ±σ）。
#let data101 = ((1, 2.1), (2, 3.9), (3, 6.2), (4, 7.8), (5, 10.1))
#let fig101 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.0
  let sy = 0.42
  line((0, 0), (6.0 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  line((0, 0), (0, 11.8 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((6.05 * sx, 0), anchor: "west", lab(size: 8pt)[$x$])
  content((0.06, 11.9 * sy), anchor: "south-west", lab(size: 8pt)[$y$])
  for xv in (1, 2, 3, 4, 5) {
    line((xv * sx, 0), (xv * sx, -0.08), stroke: 0.5pt + c.sub)
    content((xv * sx, -0.12), anchor: "north", lab(size: 8pt)[#xv])
  }
  for yv in (2, 4, 6, 8, 10) {
    line((0, yv * sy), (-0.08, yv * sy), stroke: 0.5pt + c.sub)
    content((-0.12, yv * sy), anchor: "east", lab(size: 8pt)[#yv])
  }
  line((0.5 * sx, (1.99 * 0.5 + 0.05) * sy), (5.6 * sx, (1.99 * 5.6 + 0.05) * sy), stroke: 1.2pt + c.orange)
  for (xv, yv) in data101 {
    line((xv * sx, (yv - 0.2) * sy), (xv * sx, (yv + 0.2) * sy), stroke: 0.8pt + c.blue)
    line(((xv - 0.08) * sx, (yv - 0.2) * sy), ((xv + 0.08) * sx, (yv - 0.2) * sy), stroke: 0.8pt + c.blue)
    line(((xv - 0.08) * sx, (yv + 0.2) * sy), ((xv + 0.08) * sx, (yv + 0.2) * sy), stroke: 0.8pt + c.blue)
    circle((xv * sx, yv * sy), radius: 0.06, fill: c.blue, stroke: none)
  }
  content((3.3 * sx, 8.6 * sy), anchor: "east", lab(size: 8pt, fill: c.orange)[$y = 1.99 x + 0.05$])
  // 残差の図
  let ox = 7.6
  let oy = 2.5
  let sr = 4.0
  let px(xv) = ox + (xv - 0.5) * 0.8
  line((ox, oy), (ox + 4.3, oy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  line((ox, oy - 1.3), (ox, oy + 1.4), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((ox + 4.35, oy), anchor: "west", lab(size: 8pt)[$x$])
  content((ox + 0.06, oy + 1.45), anchor: "south-west", lab(size: 8pt)[残差$r_i$])
  for s in (1, -1) {
    line((ox, oy + s * 0.2 * sr), (ox + 4.0, oy + s * 0.2 * sr), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  }
  content((ox - 0.08, oy + 0.2 * sr), anchor: "east", lab(size: 8pt)[$+sigma$])
  content((ox - 0.08, oy - 0.2 * sr), anchor: "east", lab(size: 8pt)[$-sigma$])
  for (xv, yv) in data101 {
    let r = yv - (1.99 * xv + 0.05)
    line((px(xv), oy), (px(xv), oy + r * sr), stroke: 1.2pt + c.red)
    circle((px(xv), oy + r * sr), radius: 0.06, fill: c.blue, stroke: none)
    content((px(xv), oy - 1.12), anchor: "north", lab(size: 8pt)[#xv])
  }
})

#opener(no: 10, title: [最小2乗法], subtitle: [ずれの2乗の和を最も小さくする直線])

#goals(time: [80〜100~分],
  [ばらつきのある測定点に合う直線を、ずれの2乗の和を最小にする条件から求められる（#strong[最小2乗法]）],
  [求めた傾きと切片のばらつきを、誤差の伝播で求められる],
  [原点を通る直線や、変数を取り替えて直線にできる関係に、最小2乗法を使える],
)

#prereq[第3・9節（分散、誤差の伝播）、第4巻第6節（偏微分）、第8巻第6節（逆行列）。下の「思い出そう」で確認します。]

#part[なぜこれが必要？]

ばねにつるすおもりを変えて伸びを測ったり、電流を変えて電圧を測ったりすると、測定点はほぼ直線にのりますが、少しずつばらつきます。

どの直線を引けばよいでしょうか。目で引くと人によって違う直線になり、その傾きから求めるばね定数や抵抗が、どれだけ確かかも分かりません。

この節では、決まった手順で直線を決め、第9節の誤差の伝播を使って、傾きと切片のばらつきまで求めます。

#recall(src: [第3・9節、第4巻第6節、第8巻第6節])[
  - 誤差の伝播（第9節）：独立な$y_1, dots, y_N$（標準偏差$sigma_1, dots, sigma_N$）の1次式$sum_i c_i y_i$の分散は$sum_i c_i^2 sigma_i^2$です（1次式なので、近似ではなく等号）。
  - 偏微分（第4巻第6節）：ほかの変数を一定にして、1つの変数で微分します。なめらかな関数が最小になる点では、1つの変数だけを動かした断面でも最小なので、その傾きである偏微分はすべて0です。
  - 逆行列（第8巻第6節）：$p s - q r != 0$のとき、次のとおりです。
    $ mat(p, q; r, s)^(-1) = 1 / (p s - q r) mat(s, -q; -r, p) $
]

#part[最小2乗法]

#step(1, [縦のずれの2乗を足す])[
  $x$を変えて$y$を測った$N$~個の点$(x_1, y_1), dots, (x_N, y_N)$があります。$x_i$は正確に決められ、$y_i$だけが、互いに独立に、同じ標準偏差$sigma$でばらつくとします。

  直線$y = a x + b$からの縦のずれ（残差）は$r_i = y_i - (a x_i + b)$です。残差の2乗の和
  $ S(a, b) = sum_(i = 1)^N (y_i - a x_i - b)^2 $
  が最も小さくなるように、$a$と$b$を決めます（図10.1の右の、点から横軸までの縦の線の長さの2乗の和）。
]

#step(2, [偏微分を0にする])[
  $S$が最小の点では、$a$と$b$での偏微分が0です。
  $ (partial S) / (partial a) = -2 sum_i x_i (y_i - a x_i - b) = 0, quad (partial S) / (partial b) = -2 sum_i (y_i - a x_i - b) = 0 $
  和を、$S_x = sum x_i$、$S_(x x) = sum x_i^2$、$S_y = sum y_i$、$S_(x y) = sum x_i y_i$と書くと、2つの式は
  $ mat(S_(x x), S_x; S_x, N) vec(a, b) = vec(S_(x y), S_y) $
  です。$Delta = N S_(x x) - S_x^2$とおき、逆行列を掛けると
  $ a = (N S_(x y) - S_x S_y) / Delta, quad b = (S_(x x) S_y - S_x S_(x y)) / Delta $
  です。$x_i$がすべて同じでなければ$Delta > 0$で（確認問題10.3(1)）、解はただ1つです。この解から傾きと切片を$alpha$、$beta$だけ変えると、残差は$r_i - (alpha x_i + beta)$になります。

  2乗を展開したときの$-2 sum_i r_i (alpha x_i + beta)$は、上の2つの式（$sum_i x_i r_i = 0$、$sum_i r_i = 0$）から0なので
  $ S(a + alpha, b + beta) = S(a, b) + sum_i (alpha x_i + beta)^2 >= S(a, b) $
  です。$x_i$がすべて同じでなければ、等号は$alpha = beta = 0$のときだけなので、この解で$S$は最も小さくなります。
]

#definition(title: [定義　最小2乗法])[
  測定値とモデルの値のずれ（残差）の2乗の和が最小になるように、モデルの定数を決める方法を、#strong[最小2乗法]（method of least squares）と呼びます。
]

#readeq[
  - #strong[平均の点を通る]：$partial S slash partial b = 0$を$N$で割ると$overline(y) = a overline(x) + b$なので、直線は点$(overline(x), overline(y))$を通ります。$overline(x)$、$overline(y)$は$x_i$、$y_i$の平均です。
  - #strong[傾きの別の形]：1つ目の式は$S_(x y) = a S_(x x) + b S_x$です。これに$b = overline(y) - a overline(x)$を入れて整理すると
    $ a (S_(x x) - overline(x) S_x) = S_(x y) - overline(y) S_x $
    です。$S_x = N overline(x)$なので、左のかっこは$sum_i (x_i - overline(x))^2$、右辺は$sum_i (x_i - overline(x))(y_i - overline(y))$に等しく
    $ a = (sum_i (x_i - overline(x))(y_i - overline(y))) / (sum_i (x_i - overline(x))^2) $
    です。$Delta = N sum_i (x_i - overline(x))^2$も成り立ちます。
  - #strong[単位]：$Delta$は$x$の単位の2乗なので、$a$の単位は$y$の単位を$x$の単位で割ったもの、$b$の単位は$y$と同じです。
]

#part[傾きと切片のばらつき]

#step(3, [傾きは$y_i$の1次式])[
  $sum_i (x_i - overline(x)) = 0$なので、$a$の分子の$overline(y)$の項は消え
  $ a = sum_i c_i y_i, quad c_i = (x_i - overline(x)) / (sum_j (x_j - overline(x))^2) $
  と書けます。$a$は$y_i$の1次式なので、誤差の伝播の式から
  $ sigma_a^2 = sigma^2 sum_i c_i^2 = sigma^2 / (sum_i (x_i - overline(x))^2) = (N sigma^2) / Delta $
  です。$b = overline(y) - a overline(x) = sum_i (1 slash N - overline(x) c_i) y_i$も同じように計算すると、$sigma_b^2 = sigma^2 S_(x x) slash Delta$です（確認問題10.3(2)）。
]

#theorem(title: [傾きと切片のばらつき])[
  $y_i$が互いに独立に、同じ標準偏差$sigma$でばらつくとき、最小2乗法で求めた傾き$a$と切片$b$の標準偏差は
  $ sigma_a = sigma sqrt(N / Delta), quad sigma_b = sigma sqrt(S_(x x) / Delta) $
  です。$Delta = N S_(x x) - S_x^2$です。
]

#readeq[
  - #strong[点を増やすと]：$x$の範囲を変えずに点の数$N$を増やすと、$Delta$はおよそ$N^2$に比例して大きくなるので、$sigma_a$、$sigma_b$はおよそ$1 slash sqrt(N)$に比例して小さくなります。
  - #strong[$x$を広く]：$sigma_a^2 = sigma^2 slash sum_i (x_i - overline(x))^2$なので、$x$を広い範囲で変えて測るほど、傾きはよく決まります。
  - #strong[$sigma$を見積もる]：$sigma$が分からないときは、残差から$s^2 = sum_i r_i^2 slash (N - 2)$で見積もります。2つの定数を測定値に合わせた分、第9節の$N - 1$がここでは$N - 2$になります（この巻では証明しません）。
]

#example("read-10",split:false,title: [5つの点に直線を引く])[
  $x = 1, 2, 3, 4, 5$で$y = 2.1, 3.9, 6.2, 7.8, 10.1$を測りました。$y$のばらつきは$sigma = 0.2$です。和は$S_x = 15$、$S_(x x) = 55$、$S_y = 30.1$、$S_(x y) = 110.2$で、$Delta = 5 times 55 - 15^2 = 50$です。
  $ a = (5 times 110.2 - 15 times 30.1) / 50 = 1.99, quad b = (55 times 30.1 - 15 times 110.2) / 50 = 0.05 $
  ばらつきは
  $ sigma_a = 0.2 sqrt(5 / 50) approx 0.06, quad sigma_b = 0.2 sqrt(55 / 50) approx 0.21 $
  なので、$a = 1.99 plus.minus 0.06$、$b = 0.05 plus.minus 0.21$です。切片は、ばらつきの範囲で0と区別できません（図10.1）。
]

#zu("10.1", fig101, [#study-ref("read-10")[解説例「5つの点に直線を引く」]の測定点（縦の棒は$plus.minus sigma$）と、最小2乗法で引いた直線。右は残差$r_i$を縦に引きのばしたもので（破線は$plus.minus sigma$）、その2乗の和が最小になる。])

#part[いろいろな直線]

#step(4, [原点を通る直線と、取り替えて直線にする関係])[
  理論から$y = a x$（原点を通る）と分かっているときは、$S(a) = sum (y_i - a x_i)^2$を$a$で微分して0とおくと
  $ a = (sum_i x_i y_i) / (sum_i x_i^2), quad sigma_a = sigma / sqrt(sum_i x_i^2) $
  です（ばらつきは、ステップ3と同じく誤差の伝播から）。

  直線でない関係も、変数を取り替えて直線にできれば使えます。例えば、崩壊する原子核の数$n(t) = n_0 upright(e)^(-t slash tau)$（点の数$N$と区別して小文字で書きます）は、対数をとると$ln n = ln n_0 - t slash tau$で、$t$と$ln n$の関係は直線です。

  ただし、取り替えた量$ln n$のばらつきは、誤差の伝播から$sigma_n slash n$で、点ごとに違います。同じ$sigma$を仮定した式は、近似として使います。
]

#stuck[
  #qa(
    [なぜ、直線に垂直に測った距離ではなく、縦のずれを使うのですか。],
    [$x$は正確で、ばらつくのは$y$だけだと考えているからです。測定点が直線からずれたのは$y$がばらついたためなので、$y$の向きのずれを小さくします。],
  )
  #qa(
    [なぜ、ずれの絶対値の和ではなく、2乗の和なのですか。],
    [2乗の和なら、偏微分が1次式になり、ステップ2のように連立1次方程式で解けます。],
  )
]

#misread[
  「測定点を増やせば、残差は0に近づく」は誤りです。1つ1つの点は、いつも$sigma$ほどばらつくので、残差はおよそ$sigma$の大きさのまま残ります。

  点を増やして小さくなるのは、傾きと切片のばらつき$sigma_a$、$sigma_b$です。
]

#summary[残差の2乗の和を最小にする条件から、傾き$a$と切片$b$が決まります。\ そのばらつきは$sigma_a = sigma sqrt(N slash Delta)$、$sigma_b = sigma sqrt(S_(x x) slash Delta)$です。]

#exercise("E10-0", [電流計の零点のずれ],kind:[例題])[
基準電流$x$を$-1,0,1$~mAと変えると、電流計の表示$y$は順に$-0.8,0.3,1.1$~mAでした。基準電流の誤差は無視でき、表示の標準偏差はどれも同じです。

最小2乗法で$y=a x+b$を当てはめ、電流が流れていないときの表示を推定してください。
]

#part[確認問題]

#exercise("s10.1", [10.1])[
  原点を通る直線$y = a x$に、$x = 1, 2, 3$で測った$y = 2.0, 4.1, 5.9$（ばらつき$sigma = 0.1$）を合わせます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　傾き$a$を求めなさい。],
    [(2)　$a$の標準偏差を求めなさい。],
  )
]

#exercise("s10.2", [10.2])[
  $x = 0, 1, 2, 3$で$y = 1.0, 2.9, 5.1, 7.0$を測りました（ばらつき$sigma = 0.1$）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　最小2乗法で、傾き$a$と切片$b$を求めなさい。],
    [(2)　$a$と$b$の標準偏差を求めなさい。],
  )
]

#exercise("s10.3", [10.3])[
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$Delta = N sum_i (x_i - overline(x))^2$を示し、$x_i$がすべて同じでなければ$Delta > 0$であることを説明しなさい。],
    [(2)　$b = sum_i (1 slash N - overline(x) c_i) y_i$から、$sigma_b^2 = sigma^2 S_(x x) slash Delta$を導きなさい。],
    [(3)　崩壊していない原子核の数$n$が、$t = 0, 10, 20, 30$~sで1000、600、370、220でした。$ln n$を$t$の直線で当てはめて（ばらつきは同じとみなす）、平均寿命$tau$を見積もりなさい。],
  )
]

#deepdive[
  点ごとにばらつきが違うときは、ずれを$sigma_i$で割ってから2乗して足します（重みつきの最小2乗法）。

  2乗の和を最小にするのがよい理由は、第63巻第4節「データの当てはめ」で、最尤法（さいゆうほう）として扱います。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([最小2乗法で、測定点に合う直線を求められる], [ステップ1・2、定義、式を読む、#study-ref("read-10")[解説例「5つの点に直線を引く」]、図10.1、確認問題10.2]),
  ([傾きと切片のばらつきを、誤差の伝播で求められる], [ステップ3、定理、式を読む、確認問題10.2・10.3]),
  ([原点を通る直線や、取り替えて直線にする関係に使える], [ステップ4、確認問題10.1・10.3]),
)

#nextsec([第35巻　統計力学Ⅰ])[
  二項分布とスターリングの公式で状態を数え、エントロピーと温度の意味を導きます。
]
]
