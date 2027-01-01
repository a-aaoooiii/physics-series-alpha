#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図4.1：単原子の理想気体（粒子N個）が温度Tの熱浴に触れているときの、エネルギーの確率（W(E)e^(−βE) ∝ E^(3N/2 − 1)e^(−βE)）。
// 横は平均 ⟨E⟩ = (3/2)Nk_BTを単位としたE、山の高さを1にそろえた。N = 10、100、1000。相対的な幅は √(2/(3N))。
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 3.4
  let sy = 2.3
  line((0, 0), (2.12 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  line((0, 0), (0, 1.2 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((2.16 * sx, 0), anchor: "west", lab(size: 8pt)[$E slash chevron.l E chevron.r$])
  content((0.06, 1.22 * sy), anchor: "south-west", lab(size: 8pt)[確率（山の高さを1にそろえた）])
  for (xv, t) in ((0.5, "0.5"), (1, "1"), (1.5, "1.5"), (2, "2")) {
    line((xv * sx, 0), (xv * sx, -0.08), stroke: 0.5pt + c.sub)
    content((xv * sx, -0.12), anchor: "north", lab(size: 8pt)[#t])
  }
  content((-0.1, -0.12), anchor: "north-east", lab(size: 8pt)[0])
  for (nn, col, d) in ((10, c.green, "dotted"), (100, c.orange, "dashed"), (1000, c.blue, none)) {
    let k = 1.5 * nn
    let u0 = (k - 1) / k
    fplot(u => calc.exp((k - 1) * calc.ln(u / u0) - k * (u - u0)), 0.01, 2.0, sx: sx, sy: sy, n: 400, stroke: (paint: col, thickness: 1.1pt, dash: d))
  }
  // 線の見本（左上のあいた所）
  for (i, (nn, col, d)) in ((1000, c.blue, none), (100, c.orange, "dashed"), (10, c.green, "dotted")).enumerate() {
    let yy = (1.02 - 0.16 * i) * sy
    line((0.08 * sx, yy), (0.26 * sx, yy), stroke: (paint: col, thickness: 1.1pt, dash: d))
    content((0.29 * sx, yy), anchor: "west", lab(size: 8pt, fill: col)[$N = #nn$])
  }
})

#opener(no: 4, title: [エネルギーのゆらぎ], subtitle: [温度が一定の系のエネルギーは、熱容量で決まる幅でゆらぐ])

#goals(time: [70〜90~分],
  [#strong[エネルギーのゆらぎ]$sigma_E$の2乗（分散）が$partial^2 ln Z slash partial beta^2$になることを導ける],
  [分散が熱容量で$k_"B" T^2 C_V$と書けること（#strong[ゆらぎと応答の関係]）を導き、熱容量が負にならない理由を説明できる],
  [相対的なゆらぎが$1 slash sqrt(N)$に比例して小さくなることを示し、大きな系ではカノニカル分布と第35巻の数え方が同じ結果を与える理由を説明できる],
)

#prereq[第1〜3節（カノニカル分布、分配関数、理想気体の分配関数）、第34巻第3・6節（分散と標準偏差、ガウス分布）、第33巻第5節（熱力学的安定性）]

#part[なぜこれが必要？]

熱浴に触れた系は、熱浴とエネルギーをやりとりしているので、エネルギーは一定ではなく、平均のまわりでゆらいでいます。

第35巻では、エネルギーの決まった孤立した系を考えて、同じ理想気体の結果を導きました。エネルギーのゆらぎが大きければ、2~つのやり方の結果は食い違うはずです。

この節では、ゆらぎの大きさを分配関数から求めます。すると、ゆらぎは熱容量で決まり、大きな系では平均にくらべて小さいことが分かります。

熱を加えたときの応答（熱容量）と、何もしないときのゆらぎが結びつくのは、統計力学の大事な考え方です。

#recall(src: [第1〜3節、第34巻第3・6節、第33巻第5節])[
  - 分配関数（第2節）：$Z = sum_i ee^(-beta E_i)$で、$P_i = ee^(-beta E_i) slash Z$、$chevron.l E chevron.r = -partial ln Z slash partial beta$です。
  - 山の頂上（第2節ステップ2・3）：エネルギーの値の確率$W(E) ee^(-beta E)$は、大きな系では、$partial S slash partial E = 1 slash T$となる頂上$E^*$（内部エネルギー$U$）に集まります。
  - 分散と標準偏差（第34巻第3・6節）：確率変数$X$の平均からのずれの2乗の平均が分散で、$sigma^2 = chevron.l X^2 chevron.r - chevron.l X chevron.r^2$と書けます。分散は0以上で、$sigma$が標準偏差です。ガウス分布$exp(-(x - chevron.l x chevron.r)^2 slash (2 sigma^2))$の分散は$sigma^2$です。
  - 理想気体（第3節）：$chevron.l E chevron.r = (3 slash 2) N k_"B" T$で、熱容量は$C_V = (3 slash 2) N k_"B"$です。
  - 熱力学的安定性（第33巻第5節）：安定な平衡では、熱容量$C_V$は正でした。
]

#part[ゆらぎを分配関数で書く]

#step(1, [2乗の平均も、$Z$の微分])[
  第2節ステップ1では、ボルツマン因子を$beta$で1~回微分して$chevron.l E chevron.r$を出しました。2~回微分すると$E_i^2 ee^(-beta E_i)$になるので
  $ chevron.l E^2 chevron.r = 1 / Z sum_i E_i^2 ee^(-beta E_i) = 1 / Z (partial^2 Z) / (partial beta^2) $
  です。一方、$ln Z$を$beta$で2~回微分すると
  $ (partial^2 ln Z) / (partial beta^2) = (partial) / (partial beta) (1 / Z (partial Z) / (partial beta)) = 1 / Z (partial^2 Z) / (partial beta^2) - (1 / Z (partial Z) / (partial beta))^2 = chevron.l E^2 chevron.r - chevron.l E chevron.r^2 $
  です。エネルギーの分散は、$ln Z$の2階微分です。
]

#step(2, [分散は、熱容量で決まる])[
  $chevron.l E chevron.r = -partial ln Z slash partial beta$なので、分散は$-partial chevron.l E chevron.r slash partial beta$とも書けます。$beta = 1 slash (k_"B" T)$なので、$dif T slash upright(d) beta = -k_"B" T^2$です。体積一定の熱容量を$C_V = (partial chevron.l E chevron.r slash partial T)_V$とすると
  $ -(partial chevron.l E chevron.r) / (partial beta) = -(partial chevron.l E chevron.r) / (partial T) (dif T) / (dif beta) = k_"B" T^2 C_V $
  です。
]

#definition(title: [定義　エネルギーのゆらぎと、ゆらぎと応答の関係])[
  温度$T$の熱浴に触れた系のエネルギーの標準偏差$sigma_E$を、#strong[エネルギーのゆらぎ]（energy fluctuation）と呼びます。

  分散$sigma_E^2 = chevron.l E^2 chevron.r - chevron.l E chevron.r^2$は、体積一定の熱容量で
  $ sigma_E^2 = k_"B" T^2 C_V $
  と書けます。平衡でのゆらぎと、外から変えたときの応答を結ぶこの種の関係を、#strong[ゆらぎと応答の関係]（fluctuation-response relation）と呼びます。
]

#readeq[
  - #strong[意味]：$C_V$は、体積を固定して温度を少し上げたとき、単位温度あたりに平均エネルギーがどれだけ増えるかを表します。$sigma_E^2$は、何もしないときにエネルギーがどれだけ自然にゆらぐかです。この2~つが比例するというのが、この式の中身です。
  - #strong[符号]：分散は0以上なので、$C_V >= 0$です。熱浴と熱平衡にある系の熱容量は、負になれません。第33巻の安定性の条件が、ゆらぎから出てきました。
  - #strong[単位]：$k_"B" T^2 C_V$は$"J/K" times "K"^2 times "J/K" = "J"^2$で、エネルギーの2乗です。
  - #strong[確かめ]：エネルギー0か$epsilon$をとる要素1~つで、上にいる確率を$x$とします。$E$は確率$x$で$epsilon$、確率$1 - x$で0なので、分散は$epsilon^2 x (1 - x)$です。熱容量に$k_"B" T^2$をかけても、同じ値になります（確認問題4.1）。
]

#part[ゆらぎの大きさ]

#step(3, [相対的なゆらぎは$1 slash sqrt(N)$])[
  単原子の理想気体では、$C_V = (3 slash 2) N k_"B"$なので
  $ sigma_E = sqrt(k_"B" T^2 times 3 / 2 N k_"B") = k_"B" T sqrt((3 N) / 2), quad sigma_E / (chevron.l E chevron.r) = (k_"B" T sqrt(3 N slash 2)) / ((3 slash 2) N k_"B" T) = sqrt(2 / (3 N)) $
  です。一般に、$chevron.l E chevron.r$も$C_V$も粒子の数$N$に比例するので、$sigma_E$は$sqrt(N)$に、相対的なゆらぎ$sigma_E slash chevron.l E chevron.r$は$1 slash sqrt(N)$に比例します（図4.1）。
]

#zu("4.1", fig41, [温度$T$の熱浴に触れた単原子の理想気体（粒子$N$~個）のエネルギーの確率。横は平均$chevron.l E chevron.r$を単位とし、山の高さを1にそろえた。粒子が多いほど、平均のまわりに鋭く集まる。])

#example("read-4",split:false,title: [小さな箱の中のアルゴン])[
  300~K、$1.0 times 10^5$~Paのアルゴンを、1~辺1~μmの立方体で区切ります。中の原子の数は
  $ N = (P V) / (k_"B" T) = (1.0 times 10^5 times (1 times 10^(-6))^3) / (1.381 times 10^(-23) times 300) approx 2.4 times 10^7 $
  なので、相対的なゆらぎは$sqrt(2 slash (3 times 2.4 times 10^7)) approx 1.7 times 10^(-4)$です。1~辺10~nmにすると、$N$は$10^6$分の1の約24~個で、相対的なゆらぎは約0.17にもなります。

  小さな系では、エネルギーのゆらぎは目に見える大きさです。
]

#step(4, [山の形からも、同じ幅が出る])[
  エネルギーの確率$W(E) ee^(-beta E) = exp(S(E) slash k_"B" - beta E)$の対数を、山の頂上$E^*$のまわりで2次まで展開します。1次の項は頂上なので0で、2次の項は$(E - E^*)^2 slash 2$に2階微分をかけたものです。2階微分は、第1節ステップ3と同じ計算で
  $ 1 / k_"B" (partial^2 S) / (partial E^2) = -1 / (k_"B" T^2 C_V) $
  です。したがって、山はガウス分布の形$exp(-(E - E^*)^2 slash (2 k_"B" T^2 C_V))$で、分散は$k_"B" T^2 C_V$です。ステップ2の結果と一致します。
]

#step(5, [大きな系では、どちらで計算してもよい])[
  粒子の数が多いと、カノニカル分布のエネルギーは、ほとんど平均の値$U$に決まっています。そのため、エネルギーを$U$に固定した孤立した系（第35巻）で計算しても、温度$T$の熱浴に触れた系で計算しても、エネルギー・エントロピー・圧力などは、$N$に比例する大きさのところで一致します。

  違いは$ln N$の程度で（第2節ステップ3）、無視できます。実際の計算では、分配関数が積に分かれるカノニカル分布のほうが、ずっと楽です。
]

#stuck[
  #qa(
    [熱容量は熱を加えたときの応答なのに、何もしないときのゆらぎと結びつくのはなぜですか。],
    [どちらも、状態数$W(E)$がエネルギーとともにどう増えるか（$partial^2 S slash partial E^2$）で決まるからです。状態数の増え方が急に鈍る系ほど、熱を加えると温度が上がりやすく（$C_V$が小さく）、熱浴からエネルギーを受け取ったり返したりする幅も小さくなります。],
  )
  #qa(
    [第35巻の孤立した系では、エネルギーはゆらがないのではありませんか。],
    [そのとおりで、孤立した系全体のエネルギーは決まっています。ゆらぐのは、その一部分（熱浴に触れた系）のエネルギーです。カノニカル分布は、大きな孤立系の一部分を見ている、と考えればつながります。],
  )
]

#misread[
  「温度が一定なら、エネルギーも一定である」は誤りです。一定なのは熱浴の温度で、熱浴に触れた系のエネルギーは、標準偏差$sqrt(k_"B" T^2 C_V)$でゆらいでいます。

  大きな系では、平均にくらべてゆらぎがとても小さいので、一定に見えるだけです。
]

#summary[エネルギーの分散は$partial^2 ln Z slash partial beta^2 = k_"B" T^2 C_V$で、熱容量は負になれません。\ 相対的なゆらぎは$1 slash sqrt(N)$に比例し、大きな系ではほとんどゆらぎません。]

#exercise("E4-0", [熱容量をゆらぎから測る],kind:[例題])[
体積と粒子数を固定した試料が温度200~Kの熱浴と平衡にあります。エネルギーの標準偏差は$8.0 times 10^(-20)$~Jでした。

試料の定積熱容量を$k_"B"$の何#sym.wj;倍かで表してください。$k_"B"=1.38 times 10^(-23)$~J/Kとします。独立な同じ試料を4つ合わせると標準偏差は何#sym.wj;倍になりますか。
]

#part[確認問題]

#exercise("s4.1", [4.1])[
  エネルギー0か$epsilon$をとる、区別できる要素$N$~個の系が、温度$T$の熱浴に触れています。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$ln Z$を$beta$で2~回微分して、エネルギーの分散を求めなさい。それが$k_"B" T^2 C_V$と等しいことを確かめなさい。],
    [(2)　$N = 100$、$k_"B" T = epsilon$のとき、エネルギーの平均と標準偏差を求めなさい。],
  )
]

#exercise("s4.2", [4.2])[
  確認問題1.1・2.1の系（エネルギー$0$、$epsilon$、$2 epsilon$）で、$k_"B" T = epsilon$とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　確率から直接、$chevron.l E^2 chevron.r$とエネルギーの分散を求めなさい。],
    [(2)　確認問題2.1の$chevron.l E chevron.r$を$T$で微分して熱容量を求め、$k_"B" T^2 C_V$が(1)の分散と一致することを確かめなさい。],
  )
]

#exercise("s4.3", [4.3])[
  エネルギーが$chevron.l E chevron.r = a N k_"B" T$（$a$は正の定数）で与えられる系を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　相対的なゆらぎ$sigma_E slash chevron.l E chevron.r$を求めなさい。],
    [(2)　$1.0 times 10^5$~Pa、300~Kの空気（2~原子分子で$a = 5 slash 2$）を、1~辺0.10~μmの立方体で区切ったとき、中のエネルギーの相対的なゆらぎを求めなさい。],
    [(3)　熱浴に触れた系の熱容量が負にならない理由と、大きな系ではカノニカル分布と第35巻の数え方が同じ結果を与える理由を、それぞれ1〜2文で説明しなさい。],
  )
]

#deepdive[
  ゆらぎと応答の関係は、磁化のゆらぎと磁化率、密度のゆらぎと圧縮率など、多くの組で成り立ちます。

  相転移の近くでは応答が大きくなるので、ゆらぎも大きくなります（第37巻第10節「ゆらぎと普遍性」）。

  一方、重力で集まった星は、エネルギーを失うと温度が上がり、熱容量が負のようにふるまいます。そうした系は熱浴と熱平衡になれず、カノニカル分布は使えません（第58巻第3節「ビリアル定理」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([エネルギーの分散を$ln Z$の2階微分で書ける], [ステップ1、確認問題4.1・4.2]),
  ([分散が$k_"B" T^2 C_V$であることを導き、熱容量が負にならない理由を説明できる], [ステップ2・4、定義、式を読む、手が止まりやすいところ、確認問題4.3]),
  ([相対的なゆらぎが$1 slash sqrt(N)$に比例することを示し、大きな系での一致を説明できる], [ステップ3・5、図4.1、#study-ref("read-4")[解説例「小さな箱の中のアルゴン」]、よくある誤解、確認問題4.3]),
)

#nextsec([第5節　等分配則])[
  古典的な系では、エネルギーの式にある2乗の項1~つごとに、平均$k_"B" T slash 2$のエネルギーが分配されることを示します。
]
]
