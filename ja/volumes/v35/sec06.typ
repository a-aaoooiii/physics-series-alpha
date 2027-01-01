#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図6.2（変数はfig61）：n次元の球で、半径rより内側にある体積の割合(r/R)^n。n = 3（緑）、30（橙）、300（青）。
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 6.0
  let sy = 2.2
  line((0, 0), (1.1 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  line((0, 0), (0, 1.15 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((1.12 * sx, 0), anchor: "west", lab(size: 8pt)[$r slash R$])
  content((0.06, 1.17 * sy), anchor: "south-west", lab(size: 8pt)[内側の体積の割合$(r slash R)^n$])
  for (xv, t) in ((0.5, "0.5"), (1, "1")) {
    line((xv * sx, 0), (xv * sx, -0.08), stroke: 0.5pt + c.sub)
    content((xv * sx, -0.12), anchor: "north", lab(size: 8pt)[#t])
  }
  content((-0.1, -0.12), anchor: "north-east", lab(size: 8pt)[0])
  for (yv, t) in ((0.5, "0.5"), (1, "1")) {
    line((0, yv * sy), (-0.08, yv * sy), stroke: 0.5pt + c.sub)
    content((-0.12, yv * sy), anchor: "east", lab(size: 8pt)[#t])
  }
  for (n, col) in ((3, c.green), (30, c.orange), (300, c.blue)) {
    fplot(x => calc.pow(x, n), 0.0, 1.0, sx: sx, sy: sy, n: 200, stroke: 1.1pt + col)
  }
  content((0.55 * sx, 0.3 * sy), anchor: "east", lab(size: 8pt, fill: c.green)[$n = 3$])
  content((0.92 * sx, 0.2 * sy), anchor: "east", lab(size: 8pt, fill: c.orange)[$n = 30$])
  content((1.02 * sx, 0.45 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$n = 300$])
})

// 図6.1（変数はfig62）：半径1のn次元の球の体積V_n (1) = π^(n/2)/Γ(n/2 + 1)（n = 1〜20）。Γ(n/2 + 1)は、ガンマ関数の漸化式 Γ(s + 1) = sΓ(s)と Γ(1) = 1、Γ(1/2) = √π から順に作る。
#let gamma-half(k) = {
  // Γ(k/2)（kは正の整数）
  let g = if calc.rem(k, 2) == 0 { 1.0 } else { calc.sqrt(calc.pi) }
  let s = if calc.rem(k, 2) == 0 { 1.0 } else { 0.5 }
  while s < k / 2 - 1e-9 { g = g * s; s = s + 1 }
  g
}
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.36
  let sy = 0.4
  line((0, 0), (21.2 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  line((0, 0), (0, 6.2 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((21.3 * sx, 0), anchor: "west", lab(size: 8pt)[$n$])
  content((0.06, 6.25 * sy), anchor: "south-west", lab(size: 8pt)[$V_n (1)$])
  for n in range(1, 21) {
    let v = calc.pow(calc.pi, n / 2) / gamma-half(n + 2)
    rect(((n - 0.35) * sx, 0), ((n + 0.35) * sx, v * sy), fill: c.blue-l, stroke: 0.6pt + c.blue)
    if calc.rem(n, 5) == 0 or n == 1 { content((n * sx, -0.1), anchor: "north", lab(size: 8pt)[#n]) }
  }
  for (yv, t) in ((2, "2"), (4, "4"), (6, "6")) {
    line((0, yv * sy), (-0.08, yv * sy), stroke: 0.5pt + c.sub)
    content((-0.12, yv * sy), anchor: "east", lab(size: 8pt)[#t])
  }
})

#opener(no: 6, title: [理想気体を数える], subtitle: [高次元の球の体積から、状態方程式とエントロピーを導く])

#goals(time: [80〜100分],
  [$n$~次元の球の体積$V_n (R) = pi^(n slash 2) R^n slash Gamma(n slash 2 + 1)$（#strong[高次元球の体積]）を、ガウス積分から導ける],
  [理想気体の状態数を求め、スターリングの公式で#strong[理想気体のエントロピー] $S(E, V, N)$を書ける],
  [エントロピーを微分して、$E = (3 slash 2) N k_"B" T$と状態方程式$P V = N k_"B" T$を導ける],
)

#prereq[第3〜5節（相空間での状態数、ボルツマンのエントロピー、統計力学的温度）、第34巻第6節（スターリングの公式）、第10巻第7節（ガウス積分、ガンマ関数）、第32巻第2・10節（理想気体、熱力学の基本関係式）]

#part[なぜこれが必要？]

第3節では、体積$V$の容器の中の$N$~個の気体の分子の状態数が、$V^N E^(3 N slash 2)$に比例することを、拡大の考えで示しました。

けれども、比例の定数が分からないままでは、エントロピーの値は求まりません。また、圧力は、まだ状態数から出てきていません。

この節では、運動量の空間の「$3 N$~次元の球」の体積を、ガウス積分とガンマ関数を使って正確に求めます。

そうして求めた状態数からエントロピーを作り、それを微分すると、理想気体の状態方程式$P V = N k_"B" T$が出てきます。

第32巻で実験から得た式を、分子の数え方だけから導くのが、この節の目標です。

#recall(src: [第3〜5節、第34巻第6節、第10巻第7節、第32巻第2・10節])[
  - 状態数と温度（第3〜5節）：状態数は、相空間の体積を$h^f$で割って数えます。$S = k_"B" ln W$、$1 slash T = (partial S slash partial E)_(V, N)$です。第3節ステップ4の近似で、殻の状態数の対数を累積状態数の対数で置き換えます。
  - スターリングの公式（第34巻第6節）：$s$が大きいとき
    $ ln Gamma(s + 1) approx s ln s - s $
    です（$s$が整数なら$Gamma(s + 1) = s!$）。ガンマ関数の積分の山から導いたので、$s$が整数でなくても使えます。
  - ガウス積分とガンマ関数（第10巻第7節）：$integral_(-infinity)^infinity ee^(-x^2) dif x = sqrt(pi)$です。$s > 0$で$Gamma(s) = integral_0^infinity x^(s - 1) ee^(-x) dif x$と決め、$Gamma(s + 1) = s Gamma(s)$、$Gamma(1) = 1$、$Gamma(1 slash 2) = sqrt(pi)$、正の整数$n$で$Gamma(n + 1) = n!$です。
  - 理想気体と基本関係式（第32巻第2・10節）：理想気体は$P V = n R T$にしたがいます。基本関係式$dif S = (1 slash T) dif U + (P slash T) dif V$から、$(partial S slash partial V)_U = P slash T$です。
]

#part[高次元の球の体積]

#step(1, [ガウス積分を2~通りに計算する])[
  $n$~次元の空間の、半径$R$の球$x_1^2 + dots + x_n^2 <= R^2$の体積を$V_n (R)$とします。球を$R$~倍に拡大した形なので、$V_n (R) = C_n R^n$と書けます（第3節ステップ4の考え）。

  $C_n$を求めるのに、$n$~次元の空間全体での次の積分を、2~通りに計算します。
  $ I = integral ee^(-(x_1^2 + dots.c + x_n^2)) dif x_1 dots.c dif x_n $

  1~つ目の計算：被積分関数は$ee^(-x_1^2) ee^(-x_2^2) dots.c ee^(-x_n^2)$と書け、$x_1$だけの関数、$x_2$だけの関数、…の積です。そのため、$I$はガウス積分を$n$~回かけたもので
  $ I = (sqrt(pi))^n = pi^(n slash 2) $
  です。

  2~つ目の計算：原点からの距離$r$ごとに、薄い殻に分けます。半径$r$と$r + dif r$のあいだの体積は$V_n (r + dif r) - V_n (r) = n C_n r^(n - 1) dif r$で、その中では被積分関数は$ee^(-r^2)$です。したがって
  $ I = integral_0^infinity ee^(-r^2) n C_n r^(n - 1) dif r $
  です。$t = r^2$（$dif t = 2 r dif r$）と置換すると、$r^(n - 1) dif r = t^((n - 1) slash 2) dif t slash (2 t^(1 slash 2)) = t^(n slash 2 - 1) dif t slash 2$なので
  $ I = (n C_n) / 2 integral_0^infinity t^(n slash 2 - 1) ee^(-t) dif t = (n C_n) / 2 Gamma(n / 2) = C_n Gamma(n / 2 + 1) $
  です（最後は$(n slash 2) Gamma(n slash 2) = Gamma(n slash 2 + 1)$）。2~つの$I$を等しいとおくと、$C_n$が決まります。
]

#theorem(title: [高次元球の体積])[
  $n$~次元の空間の、半径$R$の球の体積は
  $ V_n (R) = pi^(n slash 2) / Gamma(n slash 2 + 1) R^n $
  です。
]

#readeq[
  - #strong[確かめ]：$Gamma(3 slash 2) = sqrt(pi) slash 2$、$Gamma(2) = 1$、$Gamma(5 slash 2) = 3 sqrt(pi) slash 4$を使うと
    $ V_1 = (sqrt(pi) R) / (sqrt(pi) slash 2) = 2 R, quad V_2 = (pi R^2) / 1 = pi R^2, quad V_3 = (pi^(3 slash 2) R^3) / (3 sqrt(pi) slash 4) = 4 / 3 pi R^3 $
    で、線分の長さ、円の面積、球の体積になります。
  - #strong[大きな$n$]：分母の$Gamma(n slash 2 + 1)$は、分子の$pi^(n slash 2)$よりずっと速く大きくなります。半径1の球の体積は、$n = 5$でいちばん大きく、そのあとは0に近づきます（図6.1）。
]

#zu("6.1", fig62, [半径1の$n$~次元の球の体積$V_n (1) = pi^(n slash 2) slash Gamma(n slash 2 + 1)$。$n = 2$で$pi$、$n = 3$で$4 pi slash 3$と増え、$n = 5$の約5.26で最大になったあと、0に近づく。])

#step(2, [体積は、ほとんど表面の近くにある])[
  半径$R$の球のうち、半径$r$より内側の体積の割合は$(r slash R)^n$です（図6.2）。$n = 300$なら、$r = 0.99 R$より内側には$0.99^(300) approx 0.05$、つまり体積の5%しかありません。

  $n$が大きいと、球の体積の大部分は表面近くに集まります。例えば半径の外側1%にある体積の割合は$1-0.99^n$で、$n$とともに1に近づきます。
]

#zu("6.2", fig61, [$n$~次元の球の、半径$r$より内側にある体積の割合$(r slash R)^n$。$n$が大きいほど、体積は表面（$r = R$）の近くに集まる。])

#part[理想気体の状態数とエントロピー]

#step(3, [理想気体の状態数])[
  質量$m$の$N$~個の原子が、体積$V$の容器に入っています。原子どうしの力は考えず（理想気体）、エネルギーは運動エネルギーの和$sum_(i = 1)^(3 N) p_i^2 slash (2 m)$だけです（$p_i$は運動量の$3 N$~個の成分）。

  座標の積分は、原子ごとに容器の体積$V$なので、$V^N$です。運動量は、$sum p_i^2 <= 2 m E$の範囲、つまり$3 N$~次元の、半径$sqrt(2 m E)$の球の中です。

  自由度は$f = 3 N$なので、エネルギーが$E$以下の状態数は
  $ Omega(E, V, N) = 1 / h^(3 N) V^N V_(3 N) (sqrt(2 m E)) = V^N / h^(3 N) times (pi^(3 N slash 2) (2 m E)^(3 N slash 2)) / Gamma(3 N slash 2 + 1) = (V / h^3)^N (2 pi m E)^(3 N slash 2) / Gamma(3 N slash 2 + 1) $
  です。原子は区別できるとして数えています（区別できないとしたときの違いは、第7節で考えます）。
]

#step(4, [エントロピーを書く])[
  $S = k_"B" ln Omega$を計算します。分母には、スターリングの公式
  $ ln Gamma((3 N) / 2 + 1) approx (3 N) / 2 ln ((3 N) / 2) - (3 N) / 2 $
  を使うと
  $ S = N k_"B" [ln V + 3 / 2 ln (2 pi m E) - 3 ln h - 3 / 2 ln ((3 N) / 2) + 3 / 2] $
  です。2番目から4番目の項は
  $ 3 / 2 (ln (2 pi m E) - 2 ln h - ln ((3 N) / 2)) = 3 / 2 ln ((4 pi m E) / (3 N h^2)) $
  とまとめられるので
  $ S(E, V, N) = N k_"B" [ln V + 3 / 2 ln ((4 pi m E) / (3 N h^2)) + 3 / 2] $
  です。
]

#readeq[
  - #strong[意味]：粒子数を固定し、体積だけを2~倍にすると$N k_"B" ln 2$、エネルギーだけを2~倍にすると$(3 slash 2) N k_"B" ln 2$だけエントロピーが増えます。
  - #strong[単位]：$m E slash h^2$はkg·J/(J·s)² = kg/(J·s²) = 1/m²なので、2~つ目の$ln$の中の#box[$3 slash 2$乗]は1/m³です。1~つ目の$ln V$と1~つの$ln$にまとめると、$V$（m³）とかけ合わされて、中は単位のない数になります。
  - #strong[確かめ]：$h$は、$-3 N k_"B" ln h$という定数としてだけ入るので、粒子数を固定したときのエントロピーの差は変わりません。
]

#step(5, [温度と状態方程式])[
  エネルギーで微分すると
  $ 1 / T = ((partial S) / (partial E))_(V, N) = 3 / 2 (N k_"B") / E, quad "つまり" quad E = 3 / 2 N k_"B" T $
  です。体積で微分すると、第32巻の基本関係式$(partial S slash partial V)_E = P slash T$から
  $ P / T = ((partial S) / (partial V))_(E, N) = (N k_"B") / V, quad "つまり" quad P V = N k_"B" T $
  です。物質量を$n$とすると$N k_"B" = n N_"A" k_"B" = n R$なので、これは理想気体の状態方程式$P V = n R T$そのものです。
]

#readeq[
  - #strong[意味]：原子1~つあたりの平均のエネルギーは$(3 slash 2) k_"B" T$で、温度は原子の運動の激しさの目安になります。定積熱容量は$C_V = upright(d) E slash upright(d) T = (3 slash 2) N k_"B" = (3 slash 2) n R$で、ヘリウムやアルゴンのような単原子の気体の測定値（1~molあたり約12.5~J/K）と合います。
  - #strong[熱力学とくらべる]：$E = (3 slash 2) N k_"B" T$を$S$に入れると、$ln$の中の$4 pi m E slash (3 N h^2)$は$2 pi m k_"B" T slash h^2$になるので
    $ S = N k_"B" ln V + 3 / 2 N k_"B" ln T + med "定数" $
    です。第32巻第8節の$Delta S = C_V ln (T_2 slash T_1) + n R ln (V_2 slash V_1)$と一致します。
]

#example("read-7",split:false,title: [1~molのヘリウム])[
  体積$2.49 times 10^(-2)$~m³の容器にヘリウム1.0~molを入れます。300~Kでの圧力は
  $ P = (N k_"B" T) / V = (n R T) / V = (1.0 times 8.314 times 300) / (2.49 times 10^(-2)) "Pa" approx 1.0 times 10^5 "Pa" $
  です。全エネルギーは$E=(3 slash 2)n R T approx 3.7 times 10^3$~J、原子1つあたりのエネルギーは$(3 slash 2) k_"B" T approx 6.2 times 10^(-21)$~Jです。
]

#stuck[
  #qa(
    [圧力を、壁にぶつかる分子の力からではなく、エントロピーの微分で求めてよいのですか。],
    [はい。$(partial S slash partial V)_E = P slash T$は、熱力学の基本関係式で、どんな物質でも成り立ちます。状態数からエントロピーを作れば、圧力も求まります。分子が壁にぶつかるようすから同じ式を導く方法もあります（深追い注意）。],
  )
]

#misread[
  「理想気体のエネルギーは体積によらないので、エントロピーも体積によらない」は誤りです。原子が動ける場所の広さが状態数に$V^N$として入るので、エントロピーには$N k_"B" ln V$が入り、そこから圧力$P = N k_"B" T slash V$が出てきます。
]

#summary[$n$~次元の球の体積$pi^(n slash 2) R^n slash Gamma(n slash 2 + 1)$から、理想気体のエントロピーが求まります。\ それを微分すると、$E = (3 slash 2) N k_"B" T$と$P V = N k_"B" T$が出てきます。]

#part[確認問題]

#exercise("s6.1", [6.1])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　ステップ1の2~通りの計算を$n = 4$でたどって、$V_4 (R)$を求めなさい。],
    [(2)　$n = 3$、$300$、$3 times 10^4$の球で、半径$0.99 R$から$R$までの薄い殻に入っている体積の割合を求めなさい。],
  )
]

#exercise("s6.2", [6.2])[
  ヘリウム1.0~molを単原子理想気体とします。$R=8.314$~#box[J/(mol·K)]です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　体積を変えずに、温度を300~Kから600~Kに上げます。$S(E, V, N)$の式を使って、エントロピーの変化を求めなさい。],
    [(2)　温度を変えずに、体積を2~倍にします。エントロピーの変化を求め、第4節の真空への膨張の結果とくらべなさい。],
  )
]

#exercise("s6.3", [6.3])[
  面積$A$の平らな面の上だけを動ける$N$~個の原子（2~次元の理想気体）を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　エネルギーが$E$以下の状態数$Omega(E, A, N)$を、定理の式を使って求めなさい。],
    [(2)　スターリングの公式で$S$を書き、$1 slash T = partial S slash partial E$から$E$と$T$の関係を求め、圧力にあたる量$Pi = T (partial S slash partial A)_E$を求めなさい。$Pi$の単位は何ですか。],
  )
]

#deepdive[
  圧力を、壁にぶつかる分子の運動量の変化から求める方法は、第36巻第7節「気体分子運動論」で扱います。

  水素や窒素のような2原子分子の気体では、分子の回転や振動にもエネルギーが分配される温度域で、定積熱容量は$(3 slash 2)n R$より大きくなります（第36巻第6節「比熱」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([高次元球の体積を、ガウス積分から導ける], [ステップ1・2、定理、式を読む、図6.1・6.2、第10巻第7節、確認問題6.1]),
  ([理想気体の状態数を求め、スターリングの公式でエントロピーを書ける], [ステップ3・4、第34巻第6節、確認問題6.2]),
  ([エントロピーを微分して、$E = (3 slash 2) N k_"B" T$と$P V = N k_"B" T$を導ける], [ステップ5、第32巻第10節、#study-ref("read-7")[解説例「1~molのヘリウム」]、よくある誤解、確認問題6.3]),
)

#nextsec([第7節　ギブスのパラドックス])[
  この節のエントロピーの困ったところを、同じ種類の原子は区別できないとして数え直すことで直します。
]
]
