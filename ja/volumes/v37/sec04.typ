#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図4.1：1~次元イジング模型の磁化m = sinh x / sqrt(sinh² x + e^(−4K))（x = βh、K = βJ）。
// K = 0（青、第2節のtanh）、K = 0.5（橙）、K = 1.5（緑）。どれも原点を通り、h = 0でm = 0。Kが大きいほど急に立ち上がる。
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.45
  let sy = 1.2
  let m(x, k) = calc.sinh(x) / calc.sqrt(calc.pow(calc.sinh(x), 2) + calc.exp(-4 * k))
  line((-2.25 * sx, 0), (2.35 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  line((0, -1.25 * sy), (0, 1.3 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((2.4 * sx, 0), anchor: "west", lab(size: 8pt)[$h slash (k_"B" T)$])
  content((0.08, 1.32 * sy), anchor: "south-west", lab(size: 8pt)[$m$])
  for k in (-2, -1, 1, 2) {
    line((k * sx, 0), (k * sx, -0.08), stroke: 0.5pt + c.sub)
    content((k * sx, -0.1), anchor: "north", lab(size: 8pt)[#k])
  }
  // 目盛りの「1」は軸の左、「−1」は軸の右に置き、点線は曲線が近づく側だけに引く（曲線・点線が字に重ならないように）
  for (v, t, s) in ((1, [1], -1), (-1, [$-1$], 1)) {
    line((0, v * sy), (s * 0.08, v * sy), stroke: 0.5pt + c.sub)
    content((s * 0.12, v * sy), anchor: if s < 0 { "east" } else { "west" }, lab(size: 8pt)[#t])
    line((0, v * sy), (-s * 2.2 * sx, v * sy), stroke: (paint: c.line, thickness: 0.5pt, dash: "dotted"))
  }
  // 白黒でも見分けられるよう、J = 0は破線、J = 1.5k_BTは一点鎖線にする
  let st = ((paint: c.blue, thickness: 1.2pt, dash: "dashed"), 1.2pt + c.orange, (paint: c.green, thickness: 1.2pt, dash: "dash-dotted"))
  fplot(x => m(x, 0), -2.2, 2.2, sx: sx, sy: sy, n: 120, stroke: st.at(0))
  fplot(x => m(x, 0.5), -2.2, 2.2, sx: sx, sy: sy, n: 160, stroke: st.at(1))
  fplot(x => m(x, 1.5), -2.2, 2.2, sx: sx, sy: sy, n: 240, stroke: st.at(2))
  for (k, (col, t)) in ((c.blue, [$J = 0$]), (c.orange, [$J = 0.5 k_"B" T$]), (c.green, [$J = 1.5 k_"B" T$])).enumerate() {
    let y = (0.8 - 0.27 * k) * sy
    line((-2.1 * sx, y), (-1.8 * sx, y), stroke: st.at(k))
    content((-1.75 * sx, y), anchor: "west", lab(size: 8pt, fill: col)[#t])
  }
})

// 図4.2：相関の長さ ξ = −1/ln tanh(J/k_BT)（青、縦は対数目盛り）と、低温の近似e^(2J/k_BT)/2（橙の破線）。
// 温度を下げると急に長くなるが、T > 0では有限。
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.75
  let sy = 0.6
  let xif(t) = -1 / calc.ln(calc.tanh(1 / t))
  let lg(v) = calc.log(v, base: 10)
  line((0, 0), (3.3 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  line((0, 0), (0, 4.4 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((3.35 * sx, 0), anchor: "west", lab(size: 8pt)[$k_"B" T slash J$])
  content((0.08, 4.45 * sy), anchor: "south-west", lab(size: 8pt)[$xi$（格子の間隔が単位）])
  for k in (1, 2, 3) {
    line((k * sx, 0), (k * sx, -0.08), stroke: 0.5pt + c.sub)
    content((k * sx, -0.1), anchor: "north", lab(size: 8pt)[#k])
  }
  for (e, t) in ((0, [1]), (1, [10]), (2, [100]), (3, [1000])) {
    line((0, (e + 0.5) * sy), (-0.08, (e + 0.5) * sy), stroke: 0.5pt + c.sub)
    content((-0.12, (e + 0.5) * sy), anchor: "east", lab(size: 8pt)[#t])
  }
  fplot(t => lg(xif(t)) + 0.5, 0.27, 3.1, sx: sx, sy: sy, n: 160, stroke: 1.2pt + c.blue)
  fplot(t => lg(calc.exp(2 / t) / 2) + 0.5, 0.27, 1.6, sx: sx, sy: sy, n: 120, stroke: (paint: c.orange, thickness: 1.0pt, dash: "dashed"))
  content((0.62 * sx, 2.9 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[低温の近似])
  content((1.75 * sx, 1.15 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$-1 slash ln tanh (J slash (k_"B" T))$])
})

#opener(no: 4, title: [1~次元イジング模型], subtitle: [2~行2~列の行列をかけ合わせて、鎖の分配関数を厳密に求める])

#goals(time: [80〜100分],
  [輪になった鎖の分配関数を、#strong[転送行列]の積のトレースとして書ける],
  [転送行列の固有値から、自由エネルギーと磁化を求め、磁場が0なら磁化が0になることを確かめられる],
  [2~つの磁気モーメントの向きの相関が、距離とともに指数関数的に小さくなることを示し、その長さを温度で表せる],
)

#prereq[第3節（イジング模型、1~次元の境）、第9巻第1・#box[2節]（固有値、対角化、トレース）、第2節（磁化）、第2巻第7節（双曲線関数）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第3節では、温度が0でない限り1~次元の鎖には境ができて、磁化が残らないと見積もりました。

この見積もりを確かめるため、鎖の分配関数を近似を使わずに計算します。

鎖に沿って隣どうしの組の重みを掛け、途中の向きについて和を取ります。この計算を2~行2~列の行列の積で表せます。

行列の固有値が、自由エネルギーも、磁化も、向きのそろい方が届く距離も決めます。

#recall(src: [第3節、第9巻第1・#box[2節]、第2節、第2巻第7節])[
  - イジング模型（第3節）：エネルギーは$E = -J sum sigma_i sigma_(i + 1) - h sum sigma_i$です。$h = 0$の1~次元の鎖では、$sigma_i sigma_(i + 1) = -1$（逆向き）になる確率が$1 slash (ee^(2 beta J) + 1)$でした。
  - 固有値と対角化（第9巻第1・#box[2節]）：固有値がすべて違う行列は$A = P D P^(-1)$と対角化でき、$A^N = P D^N P^(-1)$です。トレース（対角成分の和）は固有値の和で、$op("tr") A^N = lambda_1^N + lambda_2^N$です。
  - 磁化（第2節）：互いに影響しないとき、向きの平均は$tanh beta h$でした。
  - 双曲線関数（第2巻第7節）：$cosh x$、$sinh x$は$(ee^x plus.minus ee^(-x)) slash 2$（複号同順）、$tanh x = sinh x slash cosh x$で、$cosh^2 x - sinh^2 x = 1$です。
]

#part[行列の積で数える]

#step(1, [組ごとの因子に分ける])[
  $N$~個の磁気モーメントが輪になって並び、$sigma_(N + 1) = sigma_1$とします。$beta = 1 slash (k_"B" T)$として、ボルツマン因子を組ごとの因子の積に書きます。

  磁場の項$h sigma_i$は、両隣の組に半分ずつ分けます。
  $ ee^(-beta E) = product_(i = 1)^N cal(T)(sigma_i, sigma_(i + 1)), quad cal(T)(sigma, sigma') = exp(beta J sigma sigma' + (beta h) / 2 (sigma + sigma')) $
  $cal(T)(sigma, sigma')$は、$sigma$と$sigma'$がそれぞれ$plus.minus 1$をとる4~通りで決まるので、2~行2~列の行列にまとめられます（1行目と1列目が$+1$、2行目と2列目が$-1$。温度の$T$と区別して、筆記体で書きます）。
  $ cal(T) = mat(ee^(beta (J + h)), ee^(-beta J); ee^(-beta J), ee^(beta (J - h))) $
]

#step(2, [分配関数は、行列の積のトレース])[
  分配関数は、すべての$sigma_1, dots, sigma_N$についての和です。
  $ Z = sum_(sigma_1) dots sum_(sigma_N) cal(T)(sigma_1, sigma_2) cal(T)(sigma_2, sigma_3) dots cal(T)(sigma_N, sigma_1) $
  $sigma_2$についての和$sum_(sigma_2) cal(T)(sigma_1, sigma_2) cal(T)(sigma_2, sigma_3)$は、行列の積$cal(T)^2$の$(sigma_1, sigma_3)$成分です。順に和をとると、$cal(T)^N$の$(sigma_1, sigma_1)$成分が残り、最後に$sigma_1$について和をとると対角成分の和になります。

  したがって$Z = op("tr") cal(T)^N$です。
]

#definition(title: [定義　転送行列])[
  隣どうしの組のボルツマン因子$cal(T)(sigma, sigma')$を成分とする行列を、#strong[転送行列]（transfer matrix）と呼びます。

  $N$~個の輪の分配関数は、固有値を$lambda_1 > abs(lambda_2)$として
  $ Z = op("tr") cal(T)^N = lambda_1^N + lambda_2^N $
  です。
]

#step(3, [固有値と、自由エネルギー])[
  固有方程式$det(cal(T) - lambda I) = 0$は
  $ lambda^2 - 2 ee^(beta J) cosh (beta h) lambda + 2 sinh 2 beta J = 0 $
  です（$ee^(2 beta J) - ee^(-2 beta J) = 2 sinh 2 beta J$）。これを解くと
  $ lambda_(1, 2) = ee^(beta J) cosh beta h plus.minus sqrt(ee^(2 beta J) sinh^2 beta h + ee^(-2 beta J)) $
  です（根号の中は、上の式と$cosh^2 beta h - 1 = sinh^2 beta h$で整理した形）。根号の前の項は正なので$lambda_1 > abs(lambda_2)$で、$N$が大きいと
  $ Z = lambda_1^N (1 + (lambda_2 slash lambda_1)^N) approx lambda_1^N, quad F approx -N k_"B" T ln lambda_1 $
  です。以下では$N -> infinity$の極限で1つあたりの量を考えます。$h = 0$では$lambda_1 = 2 cosh beta J$で、$F slash N = -k_"B" T ln (2 cosh beta J)$は温度のなめらかな関数です。熱容量にも、とびや発散はありません。
]

#part[磁化と、相関の長さ]

#step(4, [磁化])[
  1つあたりの向きの平均は、$m = (1 slash N) partial ln Z slash partial (beta h) = partial ln lambda_1 slash partial (beta h)$です。$lambda_1$を微分して整理すると（確認問題4.2）
  $ m = (sinh beta h) / sqrt(sinh^2 beta h + ee^(-4 beta J)) $
  です（図4.1）。$J = 0$なら根号の中が$cosh^2 beta h$になり、$m = tanh beta h$で第2節にもどります。$h = 0$では、どんな$T > 0$でも$m = 0$です。1~次元では、磁場がなければ磁化は残りません。
]

#zu("4.1", fig41, [1~次元の鎖の磁化$m$。$J = 0$（青の破線）は第2節の$tanh beta h$。$J$が大きい（温度が低い）ほど、弱い磁場で急にそろうが、どの曲線も原点を通り、$h = 0$では$m = 0$。])

#step(5, [向きの相関])[
  $h = 0$の開いた鎖（両端がつながっていない鎖）では、$sigma_1$と組ごとの$tau_k = sigma_k sigma_(k + 1)$を決めると、すべての向きが決まり、エネルギー$-J sum tau_k$は$tau_k$ごとの和です。

  ボルツマン因子が$tau_k$ごとの因子の積なので、$tau_k$は互いに独立で、$tau_k = plus.minus 1$の確率は$ee^(plus.minus beta J)$に比例します（第3節の確認問題3.2）。

  その平均は$chevron.l tau chevron.r = tanh beta J$です。$sigma_i^2 = 1$なので、$r$だけ離れた2~つの向きの積は
  $ sigma_i sigma_(i + r) = tau_i tau_(i + 1) dots tau_(i + r - 1), quad chevron.l sigma_i sigma_(i + r) chevron.r = (tanh beta J)^r $
  です（独立な量の積の平均は、平均の積です）。$tanh beta J < 1$なので、相関は距離とともに指数関数的に小さくなります。
]

#readeq[
  - #strong[記号]：$xi = -1 slash ln tanh beta J$とおくと、$chevron.l sigma_i sigma_(i + r) chevron.r = ee^(-r slash xi)$です。$xi$を相関の長さと呼びます（第10節で、一般の場合に定義します）。
  - #strong[意味]：$xi$ほどの距離までは向きがそろいやすく、それより遠いと関係がなくなります（図4.2）。
  - #strong[確かめ]：低温では、$ee^(-2 beta J)$について1次まで展開すると$tanh beta J approx 1 - 2 ee^(-2 beta J)$で、$ln (1 - epsilon) approx -epsilon$から$xi approx ee^(2 beta J) slash 2$です（低温の近似）。$T -> 0$で$xi -> infinity$です。
]

#zu("4.2", fig42, [相関の長さ$xi = -1 slash ln tanh (J slash (k_"B" T))$（青、縦は対数目盛り）。低温では$ee^(2 J slash (k_"B" T)) slash 2$（橙の破線）に近づき、急に長くなるが、$T > 0$では有限にとどまる。])

#example("read-4",split:false,title: [低温の鎖の相関の長さ])[
  $k_"B" T = J$では$tanh 1 approx 0.762$なので、$xi = -1 slash ln 0.762 approx 3.7$です。$k_"B" T = J slash 4$では、低温の近似で$xi approx ee^8 slash 2 approx 1.5 times 10^3$です。鎖が$xi$よりずっと長ければ、全体の向きはそろいません。
]

#stuck[
  #qa(
    [ステップ1で、磁場の項を両隣の組に半分ずつ分けるのはなぜですか。],
    [どの$sigma_i$も、左と右の2~つの組に現れるので、半分ずつ入れると合わせて$beta h sigma_i$になります。こうすると$cal(T)$が対称な行列になり、対角化しやすくなります。],
  )
]

#misread[
  「図4.1で、$J$が大きいと、わずかな$h$で$m$がほぼ1になるのだから、$h = 0$でも磁化があるはず」は誤りです。

  曲線は急でも原点を通り、$h -> 0$で$m -> 0$です。
]

#summary[1~次元の分配関数は、転送行列の積のトレース$Z = op("tr") cal(T)^N$です。\ 磁場が0なら磁化は0で、相関は$(tanh beta J)^r$と小さくなります。]

#exercise("E4-0", [鎖の両端が同じ向きになる確率],kind:[例題])[
外場のない開いたイジング鎖に格子点が4つあります。隣り合う向き$sigma_i=plus.minus 1$の各組のエネルギーは$-J sigma_i sigma_(i+1)$で、$J>0$です。

$ee^(2J slash (k_"B" T))=3$の熱平衡で、両端が同じ向きの確率を求めてください。
]

#part[確認問題]

#exercise("s4.1", [4.1])[
  $beta J = 1$、$h = 0$の転送行列を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　固有値を求めなさい。],
    [(2)　4~つの輪の分配関数$op("tr") cal(T)^4$を求め、第3節の確認問題3.1の値とくらべなさい。],
  )
]

#exercise("s4.2", [4.2])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$lambda_1$を$beta h$で微分して、ステップ4の$m$の式を導きなさい。],
    [(2)　$h$が小さいとき、$m approx ee^(2 beta J) beta h$となることを示しなさい。$k_"B" T = J slash 2$では、互いに影響しない磁気モーメントにくらべて、何#sym.wj;倍そろいやすいですか。],
  )
]

#exercise("s4.3", [4.3])[
  $h = 0$の鎖で、$k_"B" T = J$とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　10だけ離れた2~つの向きの積の平均$chevron.l sigma_0 sigma_10 chevron.r$を求めなさい。],
    [(2)　$xi$が100になる温度を、$J slash k_"B"$で表しなさい（低温の近似を使ってよい）。],
  )
]

#deepdive[
  転送行列は、クラマースとワニエが1941年に2~次元の模型に使い、オンサーガーは1944年にこの方法で正方格子の模型を解きました。

  2~次元では、列の向きを並べた大きな行列の、最大の固有値を求める問題になります。第51巻第7節「経路積分」も同じ形の計算です。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([分配関数を、転送行列の積のトレースで書ける], [ステップ1・2、定義、確認問題3.1・4.1]),
  ([固有値から自由エネルギーと磁化を求め、$h = 0$で磁化が0になることを確かめられる], [ステップ3・4、図4.1、よくある誤解、確認問題4.2]),
  ([向きの相関が指数関数的に小さくなることを示し、相関の長さを温度で表せる], [ステップ5、式を読む、図4.2、#study-ref("read-4")[解説例「低温の鎖の相関の長さ」]、確認問題4.3]),
)

#nextsec([第5節　平均場近似])[
  2~次元や3~次元の模型を、隣の向きを平均で置きかえる近似で調べます。
]
]
