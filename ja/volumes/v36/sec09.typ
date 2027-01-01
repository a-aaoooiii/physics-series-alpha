#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図9.1：小さな系と、それを囲む大きな浴。系の壁は粒子も通す（破線）。全体は孤立していて、
// 系と浴のあいだをエネルギー（赤の両向き矢印）と粒子（緑の両向き矢印）が行き来する。点は粒子。
#let fig91 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  rect((0, 0), (7.2, 2.5), fill: c.orange-l, stroke: 1.4pt + c.ink)
  rect((2.5, 0.62), (4.7, 1.88), fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.9pt, dash: "dashed"))
  for (x, y) in ((0.5, 1.1), (1.0, 1.85), (1.3, 0.75), (2.0, 2.15), (5.25, 0.9), (5.8, 2.1), (6.3, 1.3), (6.8, 0.75), (4.9, 2.25), (6.6, 1.85), (2.2, 0.32), (0.9, 0.5)) {
    circle((x, y), radius: 0.05, fill: c.ink, stroke: none)
  }
  for (x, y) in ((2.7, 0.8), (2.75, 1.7), (4.5, 0.78), (4.5, 1.72)) {
    circle((x, y), radius: 0.05, fill: c.ink, stroke: none)
  }
  content((3.6, 1.5), anchor: "center", lab(size: 8pt, fill: c.blue)[系])
  content((3.6, 1.0), anchor: "center", lab(size: 8pt, fill: c.blue)[$i$：$E_i$、$N_i$])
  content((0.2, 2.32), anchor: "north-west", lab(size: 8pt, fill: c.orange)[浴（$T$、$mu$）])
  content((7.0, 0.18), anchor: "south-east", lab(size: 8pt, fill: c.orange)[$E_"全" - E_i$、$N_"全" - N_i$])
  line((1.6, 1.25), (2.4, 1.25), stroke: 0.9pt + c.red, mark: (start: ">", end: ">", fill: c.red, scale: 0.55))
  content((2.4, 1.4), anchor: "south-east", lab(size: 8pt, fill: c.red)[エネルギー])
  line((5.6, 1.25), (4.8, 1.25), stroke: 0.9pt + c.green, mark: (start: ">", end: ">", fill: c.green, scale: 0.55))
  content((4.8, 1.4), anchor: "south-west", lab(size: 8pt, fill: c.green)[粒子])
  content((3.6, -0.12), anchor: "north", lab(size: 8pt)[全体は孤立している（$E_"全"$、$N_"全"$は一定）])
})

// 図9.2：ポアソン分布P(N) = ⟨N⟩^N e^(−⟨N⟩)/N!。平均2（青）と平均20（橙）。縦の線の上の点が確率。
#let fig92 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.19
  let sy = 7.5
  line((0, 0), (35 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  line((0, 0), (0, 0.31 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((35.2 * sx, 0), anchor: "west", lab(size: 8pt)[$N$])
  content((0.06, 0.315 * sy), anchor: "south-west", lab(size: 8pt)[$P(N)$])
  for k in (10, 20, 30) {
    line((k * sx, 0), (k * sx, -0.08), stroke: 0.5pt + c.sub)
    content((k * sx, -0.12), anchor: "north", lab(size: 8pt)[#k])
  }
  content((-0.1, -0.12), anchor: "north-east", lab(size: 8pt)[0])
  for v in (0.1, 0.2) {
    line((0, v * sy), (-0.08, v * sy), stroke: 0.5pt + c.sub)
    content((-0.12, v * sy), anchor: "east", lab(size: 8pt)[#v])
  }
  for (lam, col) in ((2, c.blue), (20, c.orange)) {
    for k in range(0, 35) {
      let lf = range(1, k + 1).map(j => calc.ln(j)).sum(default: 0.0)
      let p = calc.exp(k * calc.ln(lam) - lam - lf)
      if p > 0.002 {
        line((k * sx, 0), (k * sx, p * sy), stroke: 0.9pt + col)
        circle((k * sx, p * sy), radius: 0.045, fill: col, stroke: none)
      }
    }
  }
  content((3.4 * sx, 0.27 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[平均2])
  content((22.5 * sx, 0.105 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[平均20])
})

// 図9.3：表面の席に分子がついている割合 θ = P/(P + P_0)（青）を、P/P_0の対数目盛りで描いた。
// 破線はPが小さいときの近似 θ ≈ P/P_0。P = P_0で θ = 1/2（点）。
#let fig93 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.3
  let sy = 2.2
  let x0 = -2.0
  line((0, 0), (4.3 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  line((0, 0), (0, 1.15 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((4.35 * sx, 0), anchor: "west", lab(size: 8pt)[$P slash P_0$])
  content((0.06, 1.17 * sy), anchor: "south-west", lab(size: 8pt)[$theta$])
  for (k, t) in ((0, [0.01]), (1, [0.1]), (2, [1]), (3, [10]), (4, [100])) {
    line((k * sx, 0), (k * sx, -0.08), stroke: 0.5pt + c.sub)
    content((k * sx, -0.12), anchor: "north", lab(size: 8pt)[#t])
  }
  for (v, t) in ((0.5, [0.5]), (1.0, [1])) {
    line((0, v * sy), (-0.08, v * sy), stroke: 0.5pt + c.sub)
    content((-0.12, v * sy), anchor: "east", lab(size: 8pt)[#t])
  }
  line((0, 1.0 * sy), (4.0 * sx, 1.0 * sy), stroke: (paint: c.line, thickness: 0.5pt, dash: "dotted"))
  // 近似 θ = P/P0（θ ≤ 1の範囲）
  line(..range(0, 41).map(j => {
    let u = j * 0.05
    (u * sx, calc.pow(10, u + x0) * sy)
  }), stroke: (paint: c.orange, thickness: 0.9pt, dash: "dashed"))
  line(..range(0, 81).map(j => {
    let u = j * 0.05
    (u * sx, 1 / (1 + calc.pow(10, -(u + x0))) * sy)
  }), stroke: 1.2pt + c.blue)
  circle((2 * sx, 0.5 * sy), radius: 0.06, fill: c.blue, stroke: none)
  content((2 * sx + 0.12, 0.47 * sy), anchor: "north-west", lab(size: 8pt, fill: c.blue)[$P = P_0$で$theta = 1 slash 2$])
  content((1.7 * sx, 0.66 * sy), anchor: "east", lab(size: 8pt, fill: c.orange)[$theta approx P slash P_0$])
})

#opener(no: 9, title: [グランドカノニカル分布], subtitle: [粒子も出入りする系の確率を、化学ポテンシャルで表す])

#goals(time: [80〜100~分],
  [熱と粒子をやりとりする系の確率が$ee^(-beta (E - mu N))$に比例すること（#strong[グランドカノニカル分布]）を導ける],
  [#strong[大分配関数]から、粒子の数の平均とゆらぎ、圧力を求められる],
  [理想気体の粒子の数がポアソン分布にしたがうことを示し、表面の席に分子がつく割合を求められる],
)

#prereq[第1〜4節（カノニカル分布、分配関数、理想気体の化学ポテンシャル、ゆらぎと応答の関係）、第33巻第1節（化学ポテンシャル、$U = T S - P V + mu n$）、第34巻第5節（ポアソン分布）、第2巻第5節（指数関数のテイラー級数）]

#part[なぜこれが必要？]

ここまでの系では、粒子の数が決まっていました。けれども、空気の中に考えた小さな部分には、分子がたえず出入りしていますし、固体の表面には、気体の分子がついたり離れたりしています。

粒子が出入りする系では、エネルギーだけでなく、粒子の数もゆらぎます。

第1節では、熱浴とエネルギーをやりとりする系の確率を、熱浴の温度で表しました。この節では、エネルギーと粒子をやりとりする系の確率を、温度と化学ポテンシャルで表します。

粒子の数を決めないので、計算がかえって簡単になることもあります。

#recall(src: [第1〜4節、第33巻第1節、第34巻第5節、第2巻第5節])[
  - カノニカル分布（第1節）：熱浴の状態数を$ln W_"浴" = S_"浴" slash k_"B"$として展開し、$partial S_"浴" slash partial E = 1 slash T$を使って、$P_i prop ee^(-beta E_i)$を得ました。
  - 化学ポテンシャル（第33巻第1節）：粒子1~個あたりの$mu$（第2節の記号）で書くと、$dif U = T dif S - P dif V + mu dif N$で、示量性から$U = T S - P V + mu N$です。
  - 理想気体（第3節）：$N$~個の分配関数は$Z_N = z^N slash N!$（$z$は粒子1~つの分配関数）で、化学ポテンシャルは$mu = -k_"B" T ln (z slash N)$です。
  - ゆらぎと応答の関係（第4節）：エネルギーの分散は$sigma_E^2 = k_"B" T^2 C_V$です。
  - ポアソン分布（第34巻第5節）：$P(n) = lambda^n ee^(-lambda) slash n!$で、期待値も分散も$lambda$です。
  - 指数関数のテイラー級数（第2巻第5節）：$ee^x = sum_(N = 0)^infinity x^N slash N!$です。
]

#part[粒子も出入りする系]

#step(1, [系と浴のあいだで、粒子も行き来する])[
  第1節の熱浴を、エネルギーだけでなく粒子も通す壁で、系とつなぎます（図9.1）。大きな物の側を、ここでも浴と呼びます。

  全体は孤立していて、エネルギー$E_"全"$と粒子の数$N_"全"$は一定です。

  系の微視状態$i$のエネルギーを$E_i$、粒子の数を$N_i$とします。浴のエネルギーは$E_"全" - E_i$、粒子の数は$N_"全" - N_i$なので、第1節と同じく、等重率の原理から
  $ P_i prop W_"浴" (E_"全" - E_i, N_"全" - N_i) $
  です。
]

#zu("9.1", fig91, [エネルギーと粒子の両方をやりとりする系（壁は破線）と、浴。全体は孤立していて、$E_"全"$と$N_"全"$は一定。])

#step(2, [浴のエントロピーを、2~つの変数で展開する])[
  浴は系よりずっと大きいので、$E_i$も$N_i$も小さく、対数を1次まで展開して
  $ ln W_"浴" approx (S_"浴" (E_"全", N_"全")) / k_"B" - E_i / k_"B" (partial S_"浴") / (partial E) - N_i / k_"B" (partial S_"浴") / (partial N) $
  です。$dif U = T dif S - P dif V + mu dif N$を$dif S$について解くと
  $ dif S = 1 / T dif U + P / T dif V - mu / T dif N $
  なので、$partial S_"浴" slash partial E = 1 slash T$、$partial S_"浴" slash partial N = -mu slash T$です（$T$と$mu$は浴の温度と化学ポテンシャル）。これを入れると、確率は次の形になります。
]

#definition(title: [定義　グランドカノニカル分布と大分配関数])[
  温度$T$、化学ポテンシャル$mu$の浴とエネルギーと粒子をやりとりする系が、微視状態$i$（エネルギー$E_i$、粒子の数$N_i$）にいる確率は
  $ P_i = ee^(-beta (E_i - mu N_i)) / Xi, quad Xi = sum_i ee^(-beta (E_i - mu N_i)) $
  です。この確率の分布を#strong[グランドカノニカル分布]（grand canonical distribution）、$Xi$を#strong[大分配関数]（grand partition function）と呼びます。

  和は、粒子の数がいろいろな値の微視状態すべてについてとります。
]

#readeq[
  - #strong[記号]：$Xi$は、ギリシャ文字のクシーの大文字です。粒子が$N$~個の微視状態だけの$ee^(-beta E_i)$の和は分配関数$Z_N$なので、$Xi = sum_(N = 0)^infinity ee^(beta mu N) Z_N$です。
  - #strong[意味]：温度がエネルギーの出入りを決めたように、化学ポテンシャルが粒子の出入りを決めます。$mu$が大きいほど、粒子の多い状態の確率が増えます。
  - #strong[符号]：第3節の#study-ref("read-3")[解説例「アルゴンの化学ポテンシャル」]のとおり、ふつうの気体では$mu < 0$なので、$ee^(beta mu) < 1$です。
  - #strong[確かめ]：粒子の数が決まっていれば、$ee^(beta mu N)$が分子と分母で打ち消し合い、カノニカル分布にもどります。
]

#step(3, [粒子の数の平均とゆらぎ])[
  $Xi$を$mu$で微分すると、各項から$beta N_i$が出るので（$T$と$V$は一定）
  $ chevron.l N chevron.r = sum_i N_i P_i = 1 / (beta Xi) (partial Xi) / (partial mu) = k_"B" T (partial ln Xi) / (partial mu) $
  です。$P_i$を$mu$で微分すると、分子から$beta N_i$、分母の$Xi$から（上の式で）$-beta chevron.l N chevron.r$が出て$partial P_i slash partial mu = beta (N_i - chevron.l N chevron.r) P_i$なので、もう1~回$mu$で微分すると
  $ (partial chevron.l N chevron.r) / (partial mu) = sum_i N_i beta (N_i - chevron.l N chevron.r) P_i = beta (chevron.l N^2 chevron.r - chevron.l N chevron.r^2) $
  です。粒子の数の分散は$sigma_N^2 = k_"B" T thin partial chevron.l N chevron.r slash partial mu$で、第4節のエネルギーのゆらぎと同じく、ゆらぎが応答で決まります。
]

#step(4, [山の頂上を残すと、圧力が出る])[
  第2節と同じく、状態数でまとめると$Xi = sum_(E, N) exp(S(E, N) slash k_"B" - beta (E - mu N))$です。大きな系では、和は頂上のまわりに鋭く集まり、頂上では系の温度と化学ポテンシャルが浴と等しくなります。

  頂上の項だけを残し、$E$と$N$を平衡の値$U$と$N$で書くと
  $ -k_"B" T ln Xi approx U - T S - mu N = -P V $
  です。最後の等号では、示量性から出る$U = T S - P V + mu N$を使いました。
]

#theorem(title: [大分配関数と熱力学])[
  大分配関数$Xi(T, V, mu)$から、次の量が求められます。
  $ chevron.l N chevron.r = k_"B" T (partial ln Xi) / (partial mu), quad sigma_N^2 = k_"B" T (partial chevron.l N chevron.r) / (partial mu), quad P V = k_"B" T ln Xi $
]

#part[理想気体と、表面の席]

#step(5, [理想気体の大分配関数])[
  第3節の$Z_N = z^N slash N!$を入れると、指数関数のテイラー級数から
  $ Xi = sum_(N = 0)^infinity frac((ee^(beta mu) z)^N,N!) = exp(ee^(beta mu) z) $
  です。$ln Xi = ee^(beta mu) z$を$mu$で微分すると$chevron.l N chevron.r = ee^(beta mu) z$で、$mu = -k_"B" T ln (z slash chevron.l N chevron.r)$は第3節と一致します。圧力は$P V = k_"B" T ln Xi = chevron.l N chevron.r k_"B" T$で、状態方程式です。

  粒子の数が$N$になる確率は、粒子が$N$~個の項を$Xi$で割って
  $ P(N) = (ee^(beta mu) z)^N / (N! thin Xi) = frac(chevron.l N chevron.r^N ee^(-chevron.l N chevron.r),N!) $
  で、期待値$chevron.l N chevron.r$のポアソン分布です（図9.2）。分散は$chevron.l N chevron.r$で、ステップ3の$k_"B" T thin partial chevron.l N chevron.r slash partial mu = chevron.l N chevron.r$と一致します。
]

#zu("9.2", fig92, [理想気体の中に考えた小さな部分の、粒子の数の分布（ポアソン分布）。平均2（青）と平均20（橙）。平均が大きいほど、平均にくらべた広がり$1 slash sqrt(chevron.l N chevron.r)$は小さい。])

#step(6, [表面の席に分子がつく])[
  固体の表面に、分子が1~つだけつくことのできる場所（席）が$M$~個あるとします。ついた分子のエネルギーを$-epsilon_0$とします（$epsilon_0 > 0$は、分子を引き離すのに要るエネルギーです）。

  ついた分子は動かず、ほかの状態はもたないとする、いちばん簡単な模型です。席どうしは影響し合わないので、大分配関数は席1~つの分の積で
  $ Xi = xi^M, quad xi = 1 + ee^(beta (epsilon_0 + mu)) $
  です（$xi$の1は空の席、第2項は分子がついた席）。分子がついている席の割合は
  $ theta = (chevron.l N chevron.r) / M = (k_"B" T) / M (partial ln Xi) / (partial mu) = 1 / (ee^(-beta (epsilon_0 + mu)) + 1) $
  です。浴は、まわりの気体です。気体を単原子の理想気体とみなすと、第3節の$z = V (2 pi m k_"B" T)^(3 slash 2) slash h^3$と$P = N k_"B" T slash V$から$ee^(beta mu) = N slash z = P h^3 slash (k_"B" T (2 pi m k_"B" T)^(3 slash 2))$です（$N$は気体の分子の数）。これを入れると
  $ theta = P / (P + P_0), quad P_0 = (k_"B" T (2 pi m k_"B" T)^(3 slash 2)) / h^3 ee^(-epsilon_0 slash (k_"B" T)) $
  です（図9.3）。
]

#zu("9.3", fig93, [表面の席に分子がついている割合$theta = P slash (P + P_0)$（青、横軸は対数目盛り）。圧力が低いうちは圧力に比例し（橙の破線）、$P = P_0$で半分の席が埋まり、高い圧力ではすべての席が埋まる。])

#example("read-10",split:false,title: [表面の席が埋まる割合])[
  $epsilon_0 = 0.50$~eV、分子の質量$m = 4.65 times 10^(-26)$~kg（28~u、$1 "u" = 1.661 times 10^(-27)$~kg）の模型で、300~Kの$P_0$を求めます（分子の回転などの内部の運動は考えません）。

  $k_"B" T = 4.14 times 10^(-21)$~Jなので
  $ (2 pi m k_"B" T)^(1 slash 2) / h = sqrt(2 pi times 4.65 times 10^(-26) times 4.14 times 10^(-21)) / (6.626 times 10^(-34)) space "m"^(-1) approx 5.25 times 10^10 space "m"^(-1) $
  です。その3乗に$k_"B" T$をかけると$6.0 times 10^11$~Paです。また
  $ epsilon_0 / (k_"B" T) = (0.50 times 1.602 times 10^(-19)) / (4.14 times 10^(-21)) approx 19.35 $
  なので、$P_0 approx 6.0 times 10^11 times ee^(-19.35)$~Pa $approx 2.4 times 10^3$~Paです。気体の圧力が1.0~kPaなら$theta = 1.0 slash (1.0 + 2.4) approx 0.29$、$1.013 times 10^5$~Paなら$theta approx 0.98$です。
]

#stuck[
  #qa(
    [$Xi = sum_N ee^(beta mu N) Z_N$の$N = 0$の項は、何ですか。],
    [粒子が1~つもない微視状態は1~つだけで、エネルギーは0なので、$Z_0 = 1$です。理想気体の$exp(ee^(beta mu) z)$を展開したときの最初の1が、この項です。],
  )
  #qa(
    [ステップ1の「粒子も通す壁」は、実際にはどんなものですか。],
    [壁がなくてもかまいません。気体の中に決まった体積の部分を考えるだけで、その部分には分子が出入りし、まわりの気体が浴になります。図9.2は、そのような部分の中の分子の数の分布です。],
  )
]

#misread[
  「グランドカノニカル分布で求めた量は、粒子の数を決めたカノニカル分布で求めた量と違う」は、大きな系では誤りです。

  粒子の数のゆらぎは、平均にくらべて$1 slash sqrt(chevron.l N chevron.r)$ほどで小さいので、どちらで計算しても同じ熱力学の量が得られます（第4節と同じです）。

  違いが出るのは、粒子の数のゆらぎそのもの（カノニカル分布では0）と、粒子の少ない小さな系を調べるときです。
]

#summary[粒子も出入りする系の確率は$ee^(-beta (E - mu N)) slash Xi$です（グランドカノニカル分布）。\ $chevron.l N chevron.r = k_"B" T thin partial ln Xi slash partial mu$、$P V = k_"B" T ln Xi$で、理想気体の粒子の数はポアソン分布です。]

#exercise("E9-0", [向きが2つある吸着分子],kind:[例題])[
表面の1つの席が温度$T$、化学ポテンシャル$mu$の気体と粒子を交換します。空席はエネルギー0の1状態です。

分子は最大1~個で、2つの向きのどちらでもエネルギーは$-epsilon$です。$beta=1 slash (k_"B" T)$とし、$ee^(beta (mu+epsilon))=2$のとき、席が埋まる確率と粒子数の分散を求めてください。
]

#part[確認問題]

#exercise("s9.1", [9.1])[
  エネルギー$epsilon$の1~つの状態に、浴（温度$T$、化学ポテンシャル$mu < epsilon$）から粒子が入ります。入った粒子どうしは影響し合わず、粒子が$N$~個入った微視状態は1~つで、エネルギーは$N epsilon$とします。

  $x = ee^(beta (epsilon - mu))$とおきます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　粒子が0~個か1~個しか入れないとき、$Xi$と$chevron.l N chevron.r$を$x$で表しなさい。],
    [(2)　粒子が何#sym.wj;個でも入れるとき、$Xi$と$chevron.l N chevron.r$を$x$で表しなさい。],
    [(3)　$x = 2$と$x = 20$のとき、(1)、(2)の$chevron.l N chevron.r$を、ボルツマン因子$1 slash x$とくらべなさい。],
  )
]

#exercise("s9.2", [9.2])[
  300~K、$1.013 times 10^5$~Paの空気（数密度$2.45 times 10^25 space "m"^(-3)$）を理想気体とみなし、その中に考えた立方体の部分の分子の数を調べます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　分子の数の標準偏差が、平均の1%になる立方体の1~辺を求めなさい。],
    [(2)　1~辺3.0~nmの立方体の中に、分子が0~個、1~個、2~個以上ある確率を求めなさい。],
    [(3)　(1)の立方体の圧力を、$P V = k_"B" T ln Xi$から求めなさい。],
  )
]

#exercise("s9.3", [9.3])[
  空席のエネルギーは0で、分子が1~個つくと$-epsilon_0$になります。分子は各席に1~個までで、席どうしは独立です。$epsilon_0 = 0.50$~eV、分子の質量は28~uです。300~Kでは$P_0 approx 2.4$~kPaで、$epsilon_0 slash k_"B" approx 5800$~Kです。気体を内部運動のない古典理想気体とし、席が埋まる確率を$theta = P slash (P + P_0)$とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　席1~つについた分子の数（0か1）の分散を、$sigma_N^2 = k_"B" T thin partial chevron.l N chevron.r slash partial mu$で求めると$theta (1 - theta)$になることを確かめなさい。],
    [(2)　気体の圧力を1.0~kPaに保ったまま、温度を300~Kから400~Kに上げます。$P_0$が何#sym.wj;倍になるかを求め、400~Kでの$theta$を求めなさい。],
    [(3)　席1~つを系、まわりの気体を浴とみなします。浴のエントロピーを1次まで展開して、席に分子がついている確率と空いている確率の比が$ee^(beta (epsilon_0 + mu))$になることを導きなさい。],
  )
]

#deepdive[
  ラングミュアは1918年、表面に気体がつく量を測り、$theta = P slash (P + P_0)$の形の式で表しました。化学では、ラングミュアの吸着等温式（Langmuir isotherm）と呼ばれます。

  確認問題9.1の2~つの$chevron.l N chevron.r$は、量子力学の粒子を数える第45巻第2節「フェルミ分布とボース分布」で、そのまま主役になります。

  粒子の数のゆらぎ$sigma_N^2 = k_"B" T thin partial chevron.l N chevron.r slash partial mu$は気体の縮みやすさと結びつき、液体と気体の区別がなくなる点の近くで大きくなります（第37巻第10節「ゆらぎと普遍性」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([グランドカノニカル分布を導ける], [ステップ1・2、図9.1、定義、式を読む、確認問題9.3]),
  ([大分配関数から、粒子の数の平均とゆらぎ、圧力を求められる], [ステップ3・4、定理、手が止まりやすいところ、確認問題9.1〜9.3]),
  ([理想気体の粒子の数がポアソン分布にしたがうことを示し、表面の席に分子がつく割合を求められる], [ステップ5・6、図9.2・9.3、#study-ref("read-10")[解説例「表面の席が埋まる割合」]、確認問題9.2、9.3]),
)

#nextsec([第37巻　相転移])[
  粒子どうしの相互作用を取り入れ、温度を下げると系全体がそろって秩序を作る相転移を、平均場近似と分配関数で調べます。この巻のカノニカル分布と分配関数が、そのまま道具になります。
]
]
