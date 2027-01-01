#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図9.1：正方格子（z = 4）のイジング模型の自発磁化。青はヤンの厳密な式m_0 = (1 − sinh^(−4)(2J/k_BT))^(1/8)
// （k_BT_c ≈ 2.269J）、橙の破線は平均場近似m = tanh(4Jm/k_BT)（k_BT_c = 4J）。横はk_BT/J。
// どちらもmを変数にしてTを求めて描く：厳密はsinh(2J/k_BT) = (1 − m⁸)^(−1/4)、平均場はk_BT/J = 4m/artanh m。
#let fig91 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.3
  let sy = 2.8
  line((0, 0), (4.75 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  line((0, 0), (0, 1.15 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((4.78 * sx, 0), anchor: "west", lab(size: 8pt)[$k_"B" T slash J$])
  content((0.06, 1.16 * sy), anchor: "south-west", lab(size: 8pt)[$m_0$])
  for k in (1, 2, 3, 4) {
    line((k * sx, 0), (k * sx, -0.08), stroke: 0.5pt + c.sub)
    content((k * sx, -0.1), anchor: "north", lab(size: 8pt)[#k])
  }
  for (v, t) in ((0.5, [0.5]), (1.0, [1])) {
    line((0, v * sy), (-0.08, v * sy), stroke: 0.5pt + c.sub)
    content((-0.1, v * sy), anchor: "east", lab(size: 8pt)[#t])
  }
  let ash(s) = calc.ln(s + calc.sqrt(s * s + 1))
  let ex = range(0, 121).map(k => {
    let m = 0.99999 * k / 120
    let s = calc.pow(1 - calc.pow(m, 8), -0.25)
    (2 / ash(s) * sx, m * sy)
  })
  line((0, 0.99999 * sy), ..ex.rev(), stroke: 1.3pt + c.blue)
  let mf = range(1, 121).map(k => {
    let m = 0.99999 * k / 120
    (4 * m / (0.5 * calc.ln((1 + m) / (1 - m))) * sx, m * sy)
  })
  line((0, 0.99999 * sy), ..mf.rev(), (4 * sx, 0), stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  line((2.269 * sx, 0), (4.6 * sx, 0), stroke: 1.3pt + c.blue)
  content((2.1 * sx, 0.45 * sy), anchor: "east", lab(size: 8pt, fill: c.blue)[厳密])
  content((3.4 * sx, 0.9 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[平均場近似])
})

// 図9.2：アルゴンの共存曲線（Tegelerほか1999の状態方程式による値）を両対数でかいたもの。
// 横は −t = (T_c − T)/T_c、縦は(ρ_液 − ρ_気)/ρ_c（T_c = 150.687~K、ρ_c = 535.6~kg/m³）。
// 点：−t = 0.005, 0.01, 0.02, 0.05, 0.1, 0.2で0.552, 0.706, 0.906, 1.26, 1.613, 2.046。
// 緑は傾き1/3、橙は傾き1/2の直線（どちらも −t = 0.01の点を通る）。
#let fig92 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.3
  let sy = 2.6
  let lg(v) = calc.log(v, base: 10)
  let X(t) = (lg(t) + 2.5) * sx
  let Y(y) = (lg(y) + 0.5) * sy
  line((0, 0), (2.08 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  line((0, 0), (0, 1.08 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((2.1 * sx, 0), anchor: "west", lab(size: 8pt)[$(T_"c" - T) slash T_"c"$])
  content((0.06, 1.09 * sy), anchor: "south-west", lab(size: 8pt)[$(rho_"液" - rho_"気") slash rho_"c"$])
  for (v, t) in ((0.01, [0.01]), (0.1, [0.1])) {
    line((X(v), 0), (X(v), -0.08), stroke: 0.5pt + c.sub)
    content((X(v), -0.1), anchor: "north", lab(size: 8pt)[#t])
  }
  for (v, t) in ((0.5, [0.5]), (1.0, [1]), (2.0, [2])) {
    line((0, Y(v)), (-0.08, Y(v)), stroke: 0.5pt + c.sub)
    content((-0.1, Y(v)), anchor: "east", lab(size: 8pt)[#t])
  }
  line((X(0.004), Y(0.706 * calc.pow(0.4, 1 / 3))), (X(0.28), Y(0.706 * calc.pow(28, 1 / 3))), stroke: (paint: c.green, thickness: 1.0pt))
  line((X(0.004), Y(0.706 * calc.pow(0.4, 1 / 2))), (X(0.19), Y(0.706 * calc.pow(19, 1 / 2))), stroke: (paint: c.orange, thickness: 1.0pt, dash: "dashed"))
  for (t, y) in ((0.005, 0.552), (0.01, 0.706), (0.02, 0.906), (0.05, 1.26), (0.1, 1.613), (0.2, 2.046)) {
    circle((X(t), Y(y)), radius: 0.06, fill: c.blue, stroke: none)
  }
  content((X(0.08), Y(2.9)), anchor: "east", lab(size: 8pt, fill: c.orange)[傾き$1 slash 2$])
  content((X(0.3), Y(2.1)), anchor: "west", lab(size: 8pt, fill: c.green)[傾き$1 slash 3$])
  content((X(0.03), Y(0.62)), anchor: "west", lab(size: 8pt, fill: c.blue)[アルゴン])
})

#opener(no: 9, title: [臨界指数], subtitle: [臨界点のまわりのべきの指数は、平均場近似と実験でずれる])

#goals(time: [80〜100分],
  [臨界点のまわりで、秩序変数・磁化率・熱容量などがべきで変わることを、#strong[臨界指数]で表せる],
  [ランダウ理論の臨界指数を導き、2~次元イジング模型の厳密な値や、3~次元の物質の値と比べられる],
  [両対数のグラフの傾きから臨界指数を読みとり、指数のあいだの関係を確かめられる],
)

#prereq[第7節（ランダウ理論の予言）、第8節（2~次転移）、第5節（平均場近似の$T_"c"$）、第2巻第1・2・#box[7節]（1次の近似、自然対数、双曲線関数）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第7節のランダウ理論は、2~次転移の近くで、秩序変数が$(T_"c" - T)^(1 slash 2)$に比例して立ち上がり、磁化率が$abs(T - T_"c")^(-1)$に比例して発散すると予測しました。

この$1 slash 2$や$-1$のような指数は、細かい模型によらない数でした。

けれども、ランダウ理論も平均場近似も、ゆらぎを無視しています。実際の物質や、厳密に解ける模型では、指数はどうなっているでしょうか。

この節では、臨界点のまわりのべきの指数に名前をつけ、平均場近似の値と、厳密な値や実験の値を比べます。

#recall(src: [第7節、第8節、第5節、第2巻第2・#box[7節]])[
  - ランダウ理論の予言（第7節）：秩序変数と磁化率は、次の式でした。熱容量は$T_"c"$で$Delta c$だけとび、$T = T_"c"$では$m = (h slash (4 b))^(1 slash 3)$でした（確認問題7.2）。
    $ m_0 = sqrt((a_0 (T_"c" - T)) / (2 b)), quad chi = 1 / (2 a_0 (T - T_"c")) quad (T > T_"c"), quad chi = 1 / (4 a_0 (T_"c" - T)) quad (T < T_"c") $
  - 2~次転移（第8節）：1~階の微分は続き、2~階の微分がとぶか発散する転移です。
  - 平均場近似の$T_"c"$（第5節）：$k_"B" T_"c" = z J$で、正方格子（$z = 4$）では$4 J$です。
  - 自然対数（第2巻第2節）：$ln (x y) = ln x + ln y$、$ln x^p = p ln x$です。
  - 双曲線関数（第2巻第7節）：$(sinh x)' = cosh x$、$cosh^2 x - sinh^2 x = 1$で、$sinh x = (ee^x - ee^(-x)) slash 2$です。
]

#part[べきで変わる量]

#step(1, [臨界点からの近さを、単位のない数で表す])[
  $T_"c"$の近くのふるまいを比べるため、温度を
  $ t = (T - T_"c") / T_"c" $
  で表します。$t$には単位がなく、$T_"c"$の1%下は、どの物質でも$t = -0.01$です。ランダウ理論の結果は、$m_0 prop (-t)^(1 slash 2)$、$chi prop abs(t)^(-1)$と書けます。

  比例の係数は物質によりますが、指数は係数と別の情報で、臨界点のまわりのふるまいの型を表します。
]

#definition(title: [定義　臨界指数])[
  磁場0の臨界点の近くで、秩序変数、磁化率、1つあたりの熱容量が
  $ m_0 prop (-t)^beta quad (t < 0), quad chi prop abs(t)^(-gamma), quad c prop abs(t)^(-alpha) $
  と変わり、$t = 0$で磁場$h$への応答が$m prop h^(1 slash delta)$となるとき、指数$alpha$、$beta$、$gamma$、$delta$を#strong[臨界指数]（critical exponent）と呼びます。
]

#readeq[
  - #strong[記号]：$m_0$は秩序変数で、液体と気体では密度の差です。$c$は熱容量のうち、$T_"c"$でふるまいが変わる分です。指数の$beta$は、$beta = 1 slash (k_"B" T)$とは別のものです。
  - #strong[$alpha = 0$]：$abs(t)^0$は一定なので、$alpha = 0$は、熱容量がとぶ場合や、$-ln abs(t)$のようにべきより弱く発散する場合を表します。
  - #strong[符号]：どの指数も、ふつうは正になるように定義の式の符号を選んであります。$chi$と$c$は発散するので$-gamma$、$-alpha$と書きます。
]

#step(2, [両対数のグラフで指数を読む])[
  $y = A x^p$の両辺の自然対数をとると
  $ ln y = ln A + p ln x $
  なので、横に$ln x$、縦に$ln y$をとった両対数のグラフでは、傾き$p$の直線になります。2~つの点$(x_1, y_1)$、$(x_2, y_2)$からは
  $ p = (ln (y_2 slash y_1)) / (ln (x_2 slash x_1)) $
  で求まります。臨界指数は、$abs(t)$を横にとった両対数のグラフの傾きです。
]

#step(3, [ランダウ理論の臨界指数])[
  第7節の結果を、$t$で書き直します。$T_"c" - T = T_"c" (-t)$なので
  $ m_0 = sqrt((a_0 T_"c") / (2 b)) (-t)^(1 slash 2), quad chi = 1 / (2 a_0 T_"c") t^(-1) quad (t > 0) $
  です。$t < 0$でも$chi$は$abs(t)^(-1)$に比例します。熱容量は$T_"c"$でとぶだけで発散しないので$alpha = 0$、$T = T_"c"$の$m prop h^(1 slash 3)$から$delta = 3$です。まとめると
  $ alpha = 0, quad beta = 1 / 2, quad gamma = 1, quad delta = 3 $
  です。ランダウ理論の形になる系なら、模型によらずこの値です。
]

#part[厳密な値と実験の値]

#step(4, [2~次元イジング模型の厳密な値])[
  オンサーガーは1944年に、正方格子（$z = 4$）のイジング模型を、磁場0で厳密に解きました。$T_"c"$は$sinh (2 J slash (k_"B" T_"c")) = 1$で決まり（確認問題9.2）
  $ k_"B" T_"c" = (2 J) / (ln (1 + sqrt(2))) approx 2.27 J $
  です。平均場近似の$4 J$より4割ほど低く、ゆらぎが秩序をこわしやすいことを表しています。自発磁化は、ヤンが1952年に求めた
  $ m_0 = (1 - sinh^(-4) ((2 J) / (k_"B" T)))^(1 slash 8) $
  です（図9.1）。$K = J slash (k_"B" T)$とおくと、$T_"c"$の近くで$K approx K_"c" (1 - t)$です。$sinh 2 K$を$K_"c"$のまわりで1次まで展開すると、微分$2 cosh 2 K$と$cosh 2 K_"c" = sqrt(2)$から
  $ sinh 2 K approx 1 + 2 sqrt(2) K_"c" (-t), quad 1 - sinh^(-4) 2 K approx 8 sqrt(2) K_"c" (-t) approx 5.0 (-t) $
  です（2~つめは、1次の近似$(1 + x)^(-4) approx 1 - 4 x$から）。$m_0 approx (5.0 (-t))^(1 slash 8)$、つまり$beta = 1 slash 8$です。ほかの指数も厳密に知られていて、$alpha = 0$（熱容量は$-ln abs(t)$で発散）、$gamma = 7 slash 4$、$delta = 15$です。
]

#zu("9.1", fig91, [正方格子のイジング模型の自発磁化。厳密な値（青、$k_"B" T_"c" approx 2.27 J$）は、平均場近似（橙の破線、$k_"B" T_"c" = 4 J$）より低い温度で、ずっと急に0になる（$beta = 1 slash 8$）。])

#example("read-9",split:false,title: [$T_"c"$の1%下の自発磁化])[
  $T = 0.99 T_"c"$（$t = -0.01$）で比べます。2~次元の厳密な値は、ステップ4の近似の式から
  $ m_0 approx (5.0 times 0.01)^(1 slash 8) = 0.050^(0.125) approx 0.69 $
  です（ヤンの式のままでも0.69）。平均場近似は、第5節の$m_0 approx sqrt(3 (-t))$から
  $ m_0 approx sqrt(3 times 0.01) approx 0.17 $
  です。$T_"c"$のすぐ下でも、厳密な$m_0$は平均場近似の4~倍ほどあり、立ち上がり方がまったくちがいます。
]

#step(5, [3~次元の模型と、液体と気体])[
  3~次元のイジング模型は厳密には解けていませんが、数値計算で臨界指数がくわしく求められています。
  #align(center, table(columns: (auto, auto, auto, auto), align: (center, center, center, center), inset: (x: 8pt, y: 3.5pt), stroke: 0.5pt + c.sub,
    [], [平均場近似], [2~次元イジング（厳密）], [3~次元イジング（数値）],
    [$alpha$], [0（とび）], [0（対数で発散）], [0.110],
    [$beta$], [$1 slash 2$], [$1 slash 8$], [0.326],
    [$gamma$], [1], [$7 slash 4$], [1.237],
    [$delta$], [3], [15], [4.79],
  ))
  液体と気体の転移では、秩序変数は密度の差$rho_"液" - rho_"気"$です。図9.2はアルゴンの値で、傾きはおよそ0.36と、$1 slash 2$よりずっと小さく、$1 slash 3$に近い値です。

  グッゲンハイムは1945年に、ネオン、アルゴン、窒素、酸素などの共存曲線が、$T_"c"$と臨界密度$rho_"c"$で割ると1本の曲線にそろい、$(T_"c" - T)^(1 slash 3)$に近い形になることを示しました。

  $T_"c"$のごく近くのていねいな測定では、液体と気体の指数は、3~次元イジング模型の値と合います。
]

#zu("9.2", fig92, [アルゴンの共存する液体と気体の密度の差（両対数。$T_"c" = 150.7$~K、$rho_"c" = 536$~kg/m³。測定に合わせて作られた状態方程式の値）。点の並びの傾きは約0.36で、傾き$1 slash 2$（橙の破線）より$1 slash 3$（緑）に近い。])

#step(6, [指数のあいだの関係])[
  表の3~つの列で、次の2~つの関係を確かめます。
  $ alpha + 2 beta + gamma = 2, quad gamma = beta (delta - 1) $
  - 平均場近似：$0 + 1 + 1 = 2$、$(1 slash 2)(3 - 1) = 1$
  - 2~次元：$0 + 1 slash 4 + 7 slash 4 = 2$、$(1 slash 8)(15 - 1) = 7 slash 4$
  - 3~次元：$0.110 + 0.652 + 1.237 approx 2.00$、$0.326 times 3.79 approx 1.24$
  値はまったくちがうのに、どの列でも同じ関係が成り立ちます。この関係を#emph[スケーリング関係]（scaling relation）と呼びます。

  4~つの指数のうち、本当に独立なのは2~つだけだということです。
]

#stuck[
  #qa(
    [なぜ、平均場近似の指数はずれるのですか。],
    [$T_"c"$の近くでは、秩序変数が場所ごとに大きくゆらぎ、向きのそろったかたまりがどんどん大きくなります。平均場近似とランダウ理論は、どこでも同じ$m$とおいてゆらぎを無視したので、$T_"c"$の近くでずれます。ゆらぎの大きさは、第10節で調べます。],
  )
]

#misread[
  「熱容量の指数が$alpha = 0$なら、熱容量は$T_"c"$で何も変わらない」は誤りです。$alpha = 0$は、熱容量がとぶ場合（平均場近似）も、$-ln abs(t)$で発散する場合（2~次元イジング模型）も含みます。べきより弱い変化をまとめて0と書いています。
]

#summary[臨界点のまわりのべきの指数が臨界指数で、両対数のグラフの傾きで読めます。\ 平均場近似の値は2~次元・3~次元の値とずれますが、指数の関係は同じです。]

#part[確認問題]

#exercise("s9.1", [9.1])[
  ランダウ理論$f = f_0 + a_0 T_"c" t m^2 + b m^4 - h m$を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$t < 0$、$h = 0$の$m_0$と、$t > 0$と$t < 0$の$chi$を$t$で表し、$beta$と$gamma$を求めなさい。両側の$chi$の比も求めなさい。],
    [(2)　$t = 0$での$m$と$h$の関係から$delta$を求めなさい。],
    [(3)　$alpha = 0$として、$alpha + 2 beta + gamma = 2$と$gamma = beta (delta - 1)$を確かめなさい。],
  )
]

#exercise("s9.2", [9.2])[
  正方格子のイジング模型の厳密な結果を使います。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$sinh 2 K_"c" = 1$から$K_"c" = J slash (k_"B" T_"c") = ln (1 + sqrt(2)) slash 2$を導き、$k_"B" T_"c" slash J$を求めなさい。平均場近似の値との比も求めなさい。],
    [(2)　$cosh 2 K_"c" = sqrt(2)$を示しなさい。],
    [(3)　$T = 0.999 T_"c"$での$m_0$を、ステップ4の近似の式で求め、平均場近似の値とくらべなさい（$0.005^(1 slash 8) approx 0.52$）。],
  )
]

#exercise("s9.3", [9.3])[
  アルゴンの$(rho_"液" - rho_"気") slash rho_"c"$は、$-t = 0.010$で0.71、$-t = 0.10$で1.61です（図9.2）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　この2点から$beta$を求めなさい（$ln 2.27 approx 0.82$、$ln 10 approx 2.30$）。],
    [(2)　(1)の$beta$で、$-t = 0.001$の値を見積もりなさい（$10^(-0.36) approx 0.44$）。],
    [(3)　もし$beta = 1 slash 2$なら、$-t = 0.010$から$0.10$で値は何#sym.wj;倍になるはずですか。図9.2と比べなさい。],
  )
]

#deepdive[
  オンサーガーの厳密解は、相互作用だけから相転移が起こることを、分配関数を近似なしで計算して初めて示したものです。

  3~次元の値は、数値計算（第63巻第11節「メトロポリス法」）や、臨界点の対称性を使う方法でくわしく求められています。

  相関長を物差しにして系を粗く見直すカダノフの見方（第10節の深追い注意）から、スケーリング関係が成り立つわけが説明されます。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([臨界指数の定義を書き、ランダウ理論の値を導ける], [ステップ1・3、定義、式を読む、よくある誤解、確認問題9.1]),
  ([2~次元・3~次元の値と比べられる], [ステップ4・5、図9.1・9.2、#study-ref("read-9")[解説例「$T_"c"$の1%下の自発磁化」]、手が止まりやすいところ、確認問題9.2]),
  ([両対数の傾きから指数を読み、指数の関係を確かめられる], [ステップ2・6、図9.2、確認問題9.1・9.3]),
)

#nextsec([第10節　ゆらぎと普遍性])[
  離れた場所の秩序変数がどれだけ連動するかを調べ、臨界指数が物質によらない理由を考えます。
]
]
