#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図8.1：3つのランダムウォーク（100~歩。各歩は +1か −1。並びは乱数で1回だけ作って固定したもの）と、±√Nの線。
#let walks = (
  "+++-+--+++-----++-----++++++-++-+------+--+---------+-+------+--+-+++++-+++-+++-++--+++++++++--++++-",
  "+++++-+---+--+--+-++-++-+---+----+++-+++++-++++-+-++----+++--++++++++++++----++--++-++--++----+-++-+",
  "+-+---+++-+--++-++---+--+-+++--+++-+----+--------++---+++-++-++++--+--+-++-+-+-++-+--+--+-+-+-------",
)
#let fig81 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.068
  let sy = 0.105
  let yb = -22
  line((0, yb * sy), (106 * sx, yb * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  line((0, yb * sy), (0, 23 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  line((0, 0), (100 * sx, 0), stroke: 0.5pt + c.line)
  content((106.5 * sx, yb * sy), anchor: "west", lab(size: 8pt)[$N$])
  content((0.08, 23.2 * sy), anchor: "south-west", lab(size: 8pt)[$X_N slash a$])
  for nv in (0, 25, 50, 75, 100) {
    line((nv * sx, yb * sy), (nv * sx, yb * sy - 0.08), stroke: 0.5pt + c.sub)
    content((nv * sx, yb * sy - 0.12), anchor: "north", lab(size: 8pt)[#nv])
  }
  for yv in (-20, -10, 0, 10, 20) {
    line((0, yv * sy), (-0.08, yv * sy), stroke: 0.5pt + c.sub)
    content((-0.12, yv * sy), anchor: "east", lab(size: 8pt)[#yv])
  }
  fplot(n => calc.sqrt(n), 0, 100, sx: sx, sy: sy, stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  fplot(n => -calc.sqrt(n), 0, 100, sx: sx, sy: sy, stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  for (w, col) in walks.zip((c.blue, c.orange, c.green)) {
    let pos = 0
    let pts = ((0, 0),)
    let i = 0
    for ch in w.clusters() {
      i += 1
      pos += if ch == "+" { 1 } else { -1 }
      pts.push((i * sx, pos * sy))
    }
    line(..pts, stroke: 0.9pt + col)
  }
  content((101 * sx, 10.5 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[$+sqrt(N)$])
  content((101 * sx, -10.5 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[$-sqrt(N)$])
})

// 図8.2：N = 20~歩のあとの位置の分布（棒：二項分布から求めた確率）と、熱核（曲線、とりうる値の間隔2aをかけたもの）。
#let fig82 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.27
  let sy = 14.0
  let N = 20
  let P = calc.pow(0.5, N)
  let probs = ()
  for n in range(N + 1) {
    probs.push(P)
    P = P * (N - n) / (n + 1)
  }
  line((-22 * sx, 0), (23 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((23.3 * sx, 0), anchor: "west", lab(size: 8pt)[$X slash a$])
  for xv in (-20, -10, 0, 10, 20) {
    line((xv * sx, 0), (xv * sx, -0.08), stroke: 0.5pt + c.sub)
    content((xv * sx, -0.12), anchor: "north", lab(size: 8pt)[#xv])
  }
  for n in range(N + 1) {
    let xv = 2 * n - N
    rect(((xv - 0.7) * sx, 0), ((xv + 0.7) * sx, probs.at(n) * sy), fill: c.blue-l, stroke: 0.6pt + c.blue)
  }
  fplot(xv => 2 / calc.sqrt(2 * calc.pi * N) * calc.exp(-xv * xv / (2 * N)), -21, 21, sx: sx, sy: sy, n: 140, stroke: 1.2pt + c.orange)
  content((6.5 * sx, 0.16 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[熱核$times 2 a$])
  content((-21.5 * sx, 0.06 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[届くのは$plus.minus 20$まで])
})

#opener(no: 8, title: [ランダムウォーク], subtitle: [でたらめな歩みの広がりは、時間の平方根に比例する])

#goals(time: [70〜90~分],
  [1次元の#strong[ランダムウォーク]の位置の期待値と分散を求め、広がりが歩数の平方根に比例することを示せる],
  [歩数が多いとき、位置の分布が熱核になることを中心極限定理から導き、拡散係数を歩幅と時間で表せる],
  [1~歩ごとの確率の式から拡散方程式を導き、拡散で広がる距離と時間を見積もれる],
)

#prereq[第3・4・7節（独立な和の分散、二項分布、中心極限定理）、第2巻第4節（テイラー展開）、第15巻第9節（拡散方程式）、第26巻第3節（熱核）。下の「思い出そう」で確認します。]

#part[なぜこれが必要？]

水にたらしたインクは、かき混ぜなくても、ゆっくり広がっていきます。水の分子がインクの粒をでたらめな向きにたたき続けるので、粒はあちこちへ行ったり来たりしながら、少しずつ遠くへ移ります。

第15巻では、このような広がりを拡散方程式で、第26巻ではその解の熱核で表しました。この節では、でたらめな1~歩1~歩の積み重ねという、まったく別の出発点から、同じ結果を導きます。

#recall(src: [第3・4・7節、第2巻第4節、第15巻第9節、第26巻第3節])[
  - 独立な和（第3節）：互いに独立な確率変数の和の分散は、それぞれの分散の和です。
  - 二項分布（第4節）：$P(n) = binom(N, n) p^n q^(N - n)$（$q = 1 - p$）です。
  - 中心極限定理（第7節）：分散が有限で、独立に同じ分布に従う$N$~個の確率変数の和は、$N$が大きいと、平均$N mu$、分散$N sigma^2$のガウス分布で近似できます。
  - テイラー展開（第2巻第4節）：$f(x + h) approx f(x) + f'(x) h + f''(x) h^2 slash 2$です。
  - 拡散方程式（第15巻第9節）：$partial u slash partial t = D partial^2 u slash partial x^2$です。$D$（単位m²/s）は、熱の広がりでは熱拡散率と呼びました。
  - 熱核（第26巻第3節）：$G(x, t) = (1 slash sqrt(4 pi D t)) ee^(-x^2 slash (4 D t))$は、$t -> 0$で1~点に集まった量が、拡散方程式に従って広がる形です。
]

#part[でたらめに歩く]

#step(1, [1~歩ずつの和として書く])[
  直線の上の粒子が、時間$tau$ごとに1~歩進みます。1~歩は、確率$1 slash 2$で右へ$a$、確率$1 slash 2$で左へ$a$で、各歩は互いに独立です。

  $i$~歩目の変位を$s_i$（$+a$か$-a$）とすると、原点から歩き始めた粒子の$N$~歩のあとの位置は
  $ X_N = s_1 + s_2 + dots.c + s_N $
  です。$chevron.l s_i chevron.r = 0$、$chevron.l s_i^2 chevron.r = a^2$なので、第3節の定理から
  $ chevron.l X_N chevron.r = 0, quad chevron.l X_N^2 chevron.r = N a^2 $
  です。平均すると動きませんが、広がりの目安$sqrt(chevron.l X_N^2 chevron.r) = sqrt(N) a$は、歩数の平方根に比例して大きくなります（図8.1）。
]

#definition(title: [定義　ランダムウォーク])[
  1~歩ごとの変位が、互いに独立な確率変数で決まる歩みを、#strong[ランダムウォーク]（random walk）と呼びます。
]

#zu("8.1", fig81, [3つのランダムウォーク（各歩は$plus.minus a$）。破線は$plus.minus sqrt(N) a$で、広がりの目安。])

#readeq[
  - #strong[平方根で広がる]：100~歩歩いても、典型的には10~歩ぶんしか離れません。いつも同じ向きに歩けば$N a$進むのと比べると、ずっと遅い広がり方です。時間$t = N tau$で書くと、広がりは$sqrt(t)$に比例します。
  - #strong[分布]：右へ進んだ歩数を$n$とすると、$X_N = (2 n - N) a$で、$n$は$p = 1 slash 2$の二項分布に従います。届くのは$plus.minus N a$までです。
]

#part[熱核と拡散方程式]

#step(2, [たくさん歩くと、ガウス分布になる])[
  $s_i$は平均0、分散$a^2$の、独立で同じ分布の確率変数なので、中心極限定理から、$N$が大きいと$X_N$は平均0、分散$N a^2$のガウス分布に近づきます。

  時間$t = N tau$を使って分散を$N a^2 = 2 D t$と書くと
  $ D = a^2 / (2 tau) $
  です。この$D$を、粒子の広がりの#strong[拡散係数]（diffusion coefficient）と呼びます。$X_N$の分布は
  $ p(x, t) = 1 / sqrt(4 pi D t) exp(-x^2 / (4 D t)) $
  に近づきます。これは、第26巻の熱核そのものです。

  正確には、$X_N$は間隔$2 a$の飛び飛びの値しかとらず、幅$2 a$の区間に1つずつ入るので、1つの値をとる確率はおよそ$2 a p(x, t)$です（図8.2）。

  また、$X_N$は$plus.minus N a$より遠くへは行けませんが、熱核はどこでも正です。熱核のすそは、たくさんの歩みをならした近似から出てくるものです。
]

#theorem(title: [ランダムウォークと熱核])[
  左右に確率$1 slash 2$ずつ進む、歩幅$a$、時間間隔$tau$のランダムウォークの位置の分布は、歩数が多いとき、拡散係数$D = a^2 slash (2 tau)$の熱核$(1 slash sqrt(4 pi D t)) exp(-x^2 slash (4 D t))$に近づきます。

  位置の2乗の平均は$chevron.l X^2 chevron.r = 2 D t$です。
]

#zu("8.2", fig82, [20~歩のあとの位置の分布。棒は二項分布から求めた正確な確率、曲線は熱核に、とりうる値の間隔$2 a$を掛けたもの。])

#step(3, [1~歩ごとの式から、拡散方程式を作る])[
  時刻$t$に粒子が位置$x$にいる確率を$P(x, t)$とします。時刻$t + tau$に$x$にいるのは、直前に$x - a$にいて右へ進んだか、$x + a$にいて左へ進んだかのどちらかなので
  $ P(x, t + tau) = 1 / 2 P(x - a, t) + 1 / 2 P(x + a, t) $
  です。$tau$と$a$が小さく、とりうる点での$P$がなめらかにつながる（1つおきの点の0は除いて見る）として、両辺をテイラー展開すると、左辺は$P + tau partial P slash partial t$、右辺は
  $ 1 / 2 (P - a (partial P) / (partial x) + a^2 / 2 (partial^2 P) / (partial x^2)) + 1 / 2 (P + a (partial P) / (partial x) + a^2 / 2 (partial^2 P) / (partial x^2)) = P + a^2 / 2 (partial^2 P) / (partial x^2) $
  です。1次の項は打ち消し合います。両辺から$P$を引いて$tau$で割ると
  $ (partial P) / (partial t) = a^2 / (2 tau) (partial^2 P) / (partial x^2) = D (partial^2 P) / (partial x^2) $
  で、第15巻の拡散方程式です。$D$は、ステップ2と同じ$a^2 slash (2 tau)$です。
]

#readeq[
  - #strong[3次元]：3つの向きに独立に歩けば、それぞれの向きで$chevron.l X^2 chevron.r = 2 D t$なので、$chevron.l r^2 chevron.r = chevron.l X^2 + Y^2 + Z^2 chevron.r = 6 D t$です。
  - #strong[時間の見積もり]：距離$L$だけ広がるのにかかる時間は、およそ$L^2 slash D$です。距離を10~倍にすると、時間は100~倍かかります。
]

#example("read-8",split:false,title: [かき混ぜない紅茶の砂糖])[
  水の中の砂糖の分子の拡散係数は、およそ$5 times 10^(-10)$~m²/sです。1つの向きに1~cm広がるのにかかる時間は、$chevron.l X^2 chevron.r = 2 D t$から
  $ t = L^2 / (2 D) = (1 times 10^(-2))^2 / (2 times 5 times 10^(-10)) "s" = 1 times 10^5 "s" $
  で、1日以上かかります。一方、細胞の大きさの10~μmなら$t = 0.1$~sです。拡散は、短い距離では速く、長い距離ではとても遅い運び方です。
]

#stuck[
  #qa(
    [ステップ2で、$D$の定義の$2$はどこから来たのですか。],
    [拡散方程式の熱核の分散が$2 D t$になるように、$D$を決めたからです。ステップ3で拡散方程式を直接導いても、同じ$D = a^2 slash (2 tau)$が出てくるので、2つの見方は一致しています。],
  )
  #qa(
    [ステップ3のテイラー展開で、$tau$について2次の項を残さないのはなぜですか。],
    [$a^2$と$tau$が同じくらいの小ささ（$a^2 slash tau$が一定）で0に近づくとき、$tau^2$の項は$tau$や$a^2$の項よりずっと小さくなるからです。$a$の3次と4次の項も、同じ理由で残しません。],
  )
]

#misread[
  「時間を2~倍にすると、拡散で広がる距離も2~倍になる」は誤りです。広がりの目安は$sqrt(2 D t)$で、時間の平方根に比例するので、時間を2~倍にしても、距離は$sqrt(2) approx 1.4$~倍にしかなりません。
]

#summary[左右に等確率で独立に進むとき、$chevron.l X^2 chevron.r = N a^2 = 2 D t$で、広がりは$sqrt(t)$に比例します。\ 歩数が多いと、位置の分布を$D = a^2 slash (2 tau)$の熱核で近似できます。]

#exercise("E8-0", [粒子が動かない時間も数える],kind:[例題])[
細い管の中で粒子が0.50~秒ごとに確率0.2ずつで左右に2~μmずつ動き、確率0.6でその場にとどまります。

各回の動きは独立です。原点を出発して20~秒後の位置の標準偏差と拡散係数を求めてください。
]

#part[確認問題]

#exercise("s8.1", [8.1])[
  歩幅$a$のランダムウォークで、4~歩歩いたあとの位置$X_4$を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$X_4$のとりうる値と、それぞれの確率を求めなさい。],
    [(2)　(1)の分布から$chevron.l X_4^2 chevron.r$を計算し、$N a^2$と一致することを確かめなさい。],
    [(3)　1~歩（時間$tau$）ごとに、確率$1 slash 2$でその場にとどまり、確率$1 slash 4$ずつで左右へ$a$進む歩みでは、1~歩ごとの確率の式から導いた拡散方程式の$D$はいくらですか。1~歩の変位の分散から求めた$D$と比べなさい。],
  )
]

#exercise("s8.2", [8.2])[
  1~歩ごとに、確率$p$で右へ$a$、確率$q = 1 - p$で左へ$a$進むランダムウォークを考えます（$p > 1 slash 2$）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$N$~歩のあとの位置の期待値と分散を求めなさい。],
    [(2)　$p = 0.6$のとき、期待値のずれ$chevron.l X_N chevron.r$が、標準偏差の2~倍より大きくなるのは、$N$がいくつより大きいときですか。],
  )
]

#exercise("s8.3", [8.3])[
  水の中の砂糖の分子（拡散係数$5 times 10^(-10)$~m²/s）について答えなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　1~時間で、1方向に広がる距離の目安$sqrt(2 D t)$を求めなさい。],
    [(2)　3次元で考えて、$sqrt(chevron.l r^2 chevron.r)$が1~mmになるまでの時間を求めなさい。],
  )
]

#deepdive[
  液体の中の小さな粒が、まわりの分子にたたかれてでたらめに動くようすは、ブラウン運動と呼ばれます。

  その拡散係数が、温度と、粒が受ける抵抗とで決まる関係（アインシュタインの関係式）は、第36巻第8節「輸送とブラウン運動」で導きます。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([位置の期待値と分散を求め、広がりが$sqrt(N)$に比例することを示せる], [ステップ1、定義、図8.1、確認問題8.1・8.2]),
  ([位置の分布が熱核になることを導き、$D$を歩幅と時間で表せる], [ステップ2、定理、図8.2、確認問題8.1(3)]),
  ([拡散方程式を導き、拡散の距離と時間を見積もれる], [ステップ3、式を読む、#study-ref("read-8")[解説例「かき混ぜない紅茶の砂糖」]、確認問題8.1(3)・8.3]),
)

#nextsec([第9節　誤差の伝播])[
  測った量のばらつきが、それから計算した量にどう伝わるかを求めます。
]
]
