#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図2.1：1/t のグラフの下の面積が ln x
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.3, 1.1)
  let f(t) = 1 / t
  let x1 = 3.0
  line((1 * sx, 0), ..range(41).map(i => { let t = 1 + (x1 - 1) * i / 40; (t * sx, f(t) * sy) }), (x1 * sx, 0), close: true, fill: c.blue-l, stroke: none)
  let x0 = 0.5
  line((x0 * sx, 0), ..range(21).map(i => { let t = x0 + (1 - x0) * i / 20; (t * sx, f(t) * sy) }), (1 * sx, 0), close: true, fill: c.orange-l, stroke: none)
  xy-axes(x1: 4.3, y1: 2.6, sx: sx, sy: sy, xt: (1, 2, 3, 4), yt: (1, 2), xl: [$t$], yl: [$1 \/ t$])
  fplot(f, 0.4, 4.2, sx: sx, sy: sy, n: 120, stroke: (paint: c.ink, thickness: 1.2pt))
  content((1.9 * sx, 0.28 * sy), lab(size: 8pt, fill: c.blue)[面積 $ln 3$])
  content((1.55 * sx, 1.75 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$x = 0.5$ のとき：$ln 0.5 = -$（この面積）])
  line((1.5 * sx, 1.75 * sy), (0.7 * sx, 0.9 * sy), stroke: (paint: c.orange, thickness: 0.5pt))
  for tq in (0.5, 1, 3) { line((tq * sx, 0), (tq * sx, f(tq) * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed")) }
})

// 図2.2：e^x と ln x は、直線 y = x について対称
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sc = 0.85
  xy-axes(x0: -2.4, x1: 4.2, y0: -2.4, y1: 4.2, sx: sc, sy: sc, xt: (-2, 1, 2, 3, 4), yt: (-2, 1, 2, 3, 4), xl: [$x$], yl: [$y$])
  line((-2.3 * sc, -2.3 * sc), (4.1 * sc, 4.1 * sc), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  fplot(x => calc.exp(x), -2.3, 1.4, sx: sc, sy: sc, stroke: (paint: c.red, thickness: 1.3pt))
  fplot(x => calc.ln(x), 0.1, 4.1, sx: sc, sy: sc, n: 120, stroke: (paint: c.blue, thickness: 1.3pt))
  content((1.42 * sc, calc.exp(1.42) * sc), anchor: "west", lab(fill: c.red)[$y = upright(e)^x$])
  content((4.1 * sc, calc.ln(4.1) * sc + 0.1), anchor: "south-west", lab(fill: c.blue)[$y = ln x$])
  content((3.6 * sc, 3.6 * sc + 0.1), anchor: "south-east", lab(size: 8pt, fill: c.sub)[$y = x$])
  circle((0, 1 * sc), radius: 0.06, fill: c.red, stroke: none)
  circle((1 * sc, 0), radius: 0.06, fill: c.blue, stroke: none)
})

#opener(no: 2, title: [指数関数と対数関数], subtitle: [自分自身を導関数にもつ関数])

#goals(time: [80〜100分],
  [#strong[自然対数]を $ln x = integral_1^x dif t \/ t$ で定義し、$ln (a b) = ln a + ln b$ と $(ln x)' = 1 \/ x$ を導ける],
  [#strong[指数関数]を自然対数の逆の関数として定義し、$(upright(e)^x)' = upright(e)^x$ と指数法則を導き、#strong[ネイピア数] $upright(e)$ を説明できる],
  [「変化の割合が量に比例する」量が $C upright(e)^(k t)$ の形に限られることを示し、半減期などの計算に使える],
)

#prereq[第1巻第2節（導関数の定義）、第1巻第3節（積の微分、合成関数の微分）、第1巻第5節（定積分、基本定理のその2、導関数が0の関数は定数）、第1巻第6節（置換積分）、高校の数学「指数と対数」「逆関数」、高校の物理「原子核の崩壊と半減期」（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第1巻では、$1 \/ t$ の原始関数だけが、多項式や分数のべきでは作れませんでした。ところが物理には、$1 \/ t$ を積分しなければならない場面がたくさんあります。

また、放射性の原子核の残りの数、熱いお茶と部屋の温度の差、高いところほど低くなる空気の圧力のように、「変化の割合が、その量そのものに比例する」現象もたくさんあります。

この2つは、実は同じ1つの関数の組でつながっています。この節では、$1 \/ t$ の積分から#strong[自然対数]を作り、その逆の関数として#strong[指数関数]を作ります。

高校では指数関数から対数関数を作りましたが、ここでは順番を逆にします。そうすると、どの性質も、第1巻の微分と積分に、高校の指数法則を少し足すだけで導けるからです。

#recall(src: [第1巻第3・5・6節、高校の数学・物理])[
  - 基本定理（その2）：$(dif \/ upright(d) x) integral_a^x f(t) dif t = f(x)$ です。
  - 積の微分は $(f g)' = f' g + f g'$ です。合成関数の微分は $(f(g(x)))' = f'(g(x)) dot g'(x)$ です。
  - 導関数が、ある区間のどこでも0の関数は、その区間で定数です（第1巻第5節のステップ4）。
  - 置換積分：$t = g(s)$ とおくと $dif t = g'(s) dif s$ で、積分区間も $s$ の値に直します。
  - 指数法則（高校）：$a > 0$ のとき、$a^m a^n = a^(m + n)$ と $(a^m)^n = a^(m n)$ が成り立ちます。対数の性質は $log_a (M N) = log_a M + log_a N$ です。
  - 逆関数（高校）：$y = f(x)$ を $x$ について解いて $x = g(y)$ となるとき、$x$ と $y$ を入れかえた $y = g(x)$ を、$f$ の逆関数と呼びます。逆関数のグラフは、もとのグラフを直線 $y = x$ について折り返したものです。
  - 半減期（高校の物理）：放射性の原子核の数が、はじめの半分になるまでの時間です。
]

#part[自然対数]

#definition(title: [定義　自然対数])[
  $x > 0$ に対して
  $ ln x = integral_1^x 1 / t dif t $
  を、#strong[自然対数]（natural logarithm）と呼びます。$x > 1$ なら、$1 \/ t$ のグラフの下の、$t = 1$ から $x$ までの面積です（図2.1）。
]

#zu("2.1", fig21, [$1 \/ t$ のグラフの下の、$t = 1$ から $t = x$ までの面積が $ln x$。$x = 3$ では、$t = 1$ から3までの右の部分。$x < 1$ では、積分の向きが逆になるので、$t = x$ から1までの左の部分の面積に負の符号をつけたものになる（図は $x = 0.5$）。])

定義から、次のことがわかります。

- $ln 1 = integral_1^1 (1 \/ t) dif t = 0$ です。
- 基本定理（その2）から、$(ln x)' = 1 \/ x$ です。導関数がいつも正なので、$ln x$ は増え続ける関数です。
- $0 < x < 1$ では、$ln x = - integral_x^1 (1 \/ t) dif t < 0$ です。

#step(1, [積が和になる])[
  $a, b > 0$ として、$ln (a b)$ を考えます。積分区間を $a$ で分けると
  $ ln (a b) = integral_1^a 1 / t dif t + integral_a^(a b) 1 / t dif t $
  です。2つ目の積分で $t = a s$ と置換すると、$dif t = a dif s$ で、$t = a$ のとき $s = 1$、$t = a b$ のとき $s = b$ なので
  $ integral_a^(a b) 1 / t dif t = integral_1^b 1 / (a s) a dif s = integral_1^b 1 / s dif s = ln b $
  です。したがって $ln (a b) = ln a + ln b$ です。
]

#theorem(title: [自然対数の性質])[
  $a, b > 0$、$r$ を有理数として
  $ ln (a b) = ln a + ln b, quad ln (1 / b) = - ln b, quad ln (a^r) = r ln a $
  です。
]

2つ目は、$ln b + ln (1 \/ b) = ln 1 = 0$ からです。3つ目は、自然数 $n$ なら積の性質をくり返して $ln (a^n) = n ln a$、負の整数なら2つ目と組み合わせて得られます。

$r = p \/ q$ なら、$q ln (a^(p \/ q)) = ln ((a^(p \/ q))^q) = ln (a^p) = p ln a$ から $ln (a^(p \/ q)) = (p \/ q) ln a$ です。

$ln 2$ は正の数（図2.1の $t = 1$ から2までの面積、およそ 0.693）なので、$ln (2^n) = n ln 2$ は $n$ を大きくするといくらでも大きくなり、$ln (2^(-n)) = -n ln 2$ はいくらでも小さく（負の向きに大きく）なります。

$ln x$ は微分できるので、グラフはとぎれずにつながっています。しかも増え続ける関数なので、$x$ を0から大きくしていくと、$ln x$ はすべての実数の値を、ちょうど1回ずつとります。

#part[ネイピア数と指数関数]

#definition(title: [定義　ネイピア数と指数関数])[
  $ln x = 1$ となる $x$ を#strong[ネイピア数]（Napier's constant）と呼び、$upright(e)$ と書きます（$upright(e) = 2.71828 dots$）。

  また、実数 $y$ に対して、$ln x = y$ となる $x$ をただ1つ決める関数を $exp y$ と書き、#strong[指数関数]（exponential function）と呼びます。指数関数は自然対数の逆関数です。
]

$r$ が有理数なら、$ln (upright(e)^r) = r ln upright(e) = r$ なので、$exp r = upright(e)^r$ です。つまり、高校で習った「$upright(e)$ の $r$ 乗」と、ここで定義した指数関数は、有理数のところで一致しています。

そこで、すべての実数 $y$ について $exp y$ を $upright(e)^y$ とも書きます。グラフは、$y = ln x$ のグラフを直線 $y = x$ について折り返したものです（図2.2）。

#step(2, [指数法則と導関数])[
  #strong[指数法則]：$upright(e)^a upright(e)^b$ の自然対数は、積の性質から $ln (upright(e)^a) + ln (upright(e)^b) = a + b$ です。自然対数の値が $a + b$ になる数はただ1つ、$upright(e)^(a + b)$ なので、$upright(e)^a upright(e)^b = upright(e)^(a + b)$ です。

  #strong[導関数]：$y = upright(e)^x$ とおくと、$ln y = x$ です。両辺を $x$ で微分します。左辺は合成関数の微分で $(1 \/ y)(dif y \/ upright(d) x)$、右辺は1なので
  $ (dif y) / (dif x) = y quad "つまり" quad (dif) / (dif x) upright(e)^x = upright(e)^x $
  です。ここでは、$upright(e)^x$ が微分できることを使いました。$ln x$ のグラフはどこでもなめらかで、接線の傾き $1 \/ x$ が0にならないので、直線 $y = x$ について折り返したグラフにも、どこでも垂直でない接線が引けます。
]

#zu("2.2", fig22, [$y = upright(e)^x$ と $y = ln x$ は、直線 $y = x$（破線）について対称。$upright(e)^0 = 1$ の点 $(0, 1)$ と、$ln 1 = 0$ の点 $(1, 0)$ を印で示した。])

#theorem(title: [指数関数の性質])[
  $ upright(e)^a upright(e)^b = upright(e)^(a + b), quad (dif) / (dif x) upright(e)^x = upright(e)^x, quad (dif) / (dif x) ln x = 1 / x $
  です。$a > 0$ の $x$ 乗を $a^x = upright(e)^(x ln a)$ と定めると、$(a^x)' = a^x ln a$ です。
]

$x$ が有理数なら、自然対数の性質から $ln (a^x) = x ln a$ なので、$upright(e)^(x ln a)$ は高校で習った $a^x$ と一致します。

最後の式は合成関数の微分からです。同じように、$x > 0$ と任意の実数 $r$ について $x^r = upright(e)^(r ln x)$ と定めると
$ (x^r)' = upright(e)^(r ln x) dot r / x = x^r dot r / x = r x^(r - 1) $
となり、第1巻で有理数の $r$ について導いた式が、$r = sqrt(2)$ のような無理数でも成り立ちます。

また、$x < 0$ では $(ln (-x))' = (1 \/ (-x)) dot (-1) = 1 \/ x$ です。$x > 0$ のときと合わせると、$x != 0$ で $integral (1 \/ x) dif x = ln |x| + C$ とまとめられます。

#misread[
  「$upright(e)^x$ を微分すると $x upright(e)^(x - 1)$」は誤りです。$x^n$ の微分の公式 $n x^(n - 1)$ は、底が変数で指数が定数のときの公式です。

  $upright(e)^x$ は、底が定数で指数が変数なので、別の関数です。正しくは $(upright(e)^x)' = upright(e)^x$ です。
]

#example("read-5",title: [$upright(e)$ を数で求める])[
  $(1 + 1 \/ n)^n$ の自然対数は $n ln (1 + 1 \/ n)$ です。$h = 1 \/ n$ とおくと
  $ n ln (1 + 1 / n) = (ln (1 + h) - ln 1) / h $
  で、$n -> infinity$（$h -> 0$）のとき、これは $ln x$ の $x = 1$ での導関数 $1 \/ 1 = 1$ に近づきます。$(1 + 1 \/ n)^n = upright(e)^(n ln (1 + 1 \/ n))$ と書け、指数関数はなめらかに変わるので、$(1 + 1 \/ n)^n$ は $upright(e)^1 = upright(e)$ に近づきます。

  実際、$n = 1, 10, 100, 1000$ では、2、2.5937、2.7048、2.7169 と、$upright(e) = 2.71828 dots$ に近づいていきます。
]

#part[変化の割合が量に比例する]

#step(3, [$C upright(e)^(k t)$ に限られることを示す])[
  ある量 $y(t)$ が、どの時刻でも
  $ (dif y) / (dif t) = k y quad (k "は定数") $
  を満たしているとします。$y(t) upright(e)^(-k t)$ を微分すると、積の微分と合成関数の微分から
  $ (dif) / (dif t) (y upright(e)^(-k t)) = (dif y) / (dif t) upright(e)^(-k t) - k y upright(e)^(-k t) = (k y - k y) upright(e)^(-k t) = 0 $
  です。導関数がどこでも0の関数は定数なので、$y upright(e)^(-k t) = y(0) upright(e)^0 = y(0)$、つまり
  $ y(t) = y(0) upright(e)^(k t) $
  です。逆に、この形の関数がもとの関係を満たすことは、微分すれば確かめられます。$t = 0$ での値 $y(0)$ を $C$ と書けば、$y(t) = C upright(e)^(k t)$ の形になります。
]

$y(0) > 0$ のとき、$k > 0$ なら $y$ は時間とともに増え続け（指数関数的な増加）、$k < 0$ なら0に近づいていきます（指数関数的な減衰）。

#readeq[
  - #strong[意味]：時間が $1 \/ abs(k)$ たつごとに、$y$ は $upright(e) approx 2.72$ 倍（$k > 0$）、または $1 \/ upright(e) approx 0.37$ 倍（$k < 0$）になります。増え方・減り方の割合が、いつも同じです。
  - #strong[符号]：$y$ の符号は $y(0)$ の符号のまま変わりません。$y(0) < 0$ で $k > 0$ なら、$y$ は負の向きに大きくなります。
  - #strong[単位]：指数 $k t$ は単位のない数でなければなりません。だから $k$ の単位は「1/時間」で、$y$ の単位は $y(0)$ と同じです。
  - #strong[確かめ]：$k = 0$ なら $y = y(0)$ で、変化しない量に戻ります。$t$ が小さいときは、第1節の1次の近似 $upright(e)^(k t) approx 1 + k t$ から $y approx y(0) + k y(0) t$ で、はじめの変化の割合 $k y(0)$ が、もとの関係 $dif y \/ upright(d) t = k y$ と合います。
]

#exercise("E2-4", [放射性の原子核の崩壊と半減期],kind:[例題])[
多数の原子核について、時刻 $t$ に残っている数の平均 $N(t)$ は $N'=-lambda N$ に従うとします。$lambda>0$ は崩壊の定数と呼ばれ、$N(0)=N_0>0$ とします。

$N(t)$ と、半分に減るまでの時間 $T_(1\/2)$ を求めましょう。半減期が 5730 年なら、11460 年後には初めの何倍が残りますか。
]

#stuck[
  #qa(
    [高校では、$2^x$ のような指数関数を先に作り、その逆関数として対数を作りました。なぜこの節では、対数を積分で定義したのですか。],
    [高校のやり方では、$x$ が有理数のときの $2^x$ を作り、そのあいだを「なめらかにつなぐ」ことで、無理数の $x$ でも $2^x$ を決めます。けれども、そのつなぎ方で本当に関数が決まり、微分できることを示すのは、とても手間がかかります。積分で $ln x$ を定義すると、導関数 $(ln x)' = 1 \/ x$ は基本定理から直接出て、積の性質も置換積分1回で示せます。そして、有理数のところでは高校の $upright(e)^r$ と一致することも確かめたので、2つのやり方は同じ関数を作っています。],
  )
]

#summary[$ln x = integral_1^x dif t \/ t$ で、$ln (a b) = ln a + ln b$ です。その逆関数が $upright(e)^x$ で、$(upright(e)^x)' = upright(e)^x$ です。\ $dif y \/ upright(d) t = k y$ を満たすのは $y = y(0) upright(e)^(k t)$ だけです。]

#part[確認問題]

#exercise("s2.1", [2.1])[
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　自然対数の定義の積分で $t = 1 \/ s$ と置換して、$ln (1 \/ b) = - ln b$ を示しなさい（$b > 0$）。また、これと積の性質から $ln (a \/ b) = ln a - ln b$ を示しなさい（$a > 0$）。],
    [(2)　次の関数を微分しなさい：$ln (1 + x^2)$、$upright(e)^(-x^2 \/ 2)$、$x upright(e)^(-x)$、$2^x$。],
    [(3)　次の積分を計算しなさい：$integral_1^upright(e) (1 \/ x) dif x$、$integral_0^1 x upright(e)^(x^2) dif x$、$integral_0^1 1 \/ (2 x + 1) dif x$。],
  )
]

#exercise("s2.2", [2.2])[
  半減期が 8.0 日の放射性の原子核が多数あります。残っている数の平均 $N(t)$ は $dif N \/ upright(d) t=-lambda N(t)$ に従います。$lambda>0$ は一定で、崩壊の定数と呼びます。$t$ は日で表します。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　崩壊の定数 $lambda$（単位 1/日）を求めなさい（$ln 2 = 0.693$ とする）。],
    [(2)　30 日後に残っている割合を、およその値で求めなさい（$2^(-0.75) approx 0.595$ とする）。],
    [(3)　はじめの 1% になるまでの日数を求めなさい（$ln 100 = 4.605$ とする）。],
  )
]

#exercise("s2.3", [2.3])[
  気温が高さによらず一定だと考えると、空気の圧力 $p$ は高さ $h$ とともに $dif p \/ upright(d) h = - p \/ H$ の関係で減ります（$H approx 8.0$~km）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　地上（$h = 0$）での圧力を $p_0$ とします。ステップ3と同じように $p(h) upright(e)^(h \/ H)$ を微分して、$p(h)$ を求めなさい。],
    [(2)　富士山の山頂（$h = 3.776$~km）での圧力は、地上の何倍ですか（$upright(e)^(-0.472) approx 0.624$ とする）。],
    [(3)　圧力が地上の半分になる高さを求めなさい。],
  )
]

#exercise("s2.4", [2.4])[
  $x$ を定数として、$(1 + x \/ n)^n$ を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　自然対数 $n ln (1 + x \/ n)$ が、$n -> infinity$ で $x$ に近づくことを示しなさい（$x != 0$ のとき、$h = x \/ n$ とおく）。],
    [(2)　(1) から、$(1 + x \/ n)^n$ は何に近づきますか。年利 100% の利息を、1年を $n$ 回に分けて少しずつ元金に組み入れるときの1年後の金額（元金の $(1 + 1 \/ n)^n$ 倍）と結びつけて説明しなさい。],
  )
]

#deepdive[
  ステップ3の $dif y \/ upright(d) t = k y$ のように、未知の関数とその導関数のあいだの関係を表した式を、微分方程式と呼びます。

  ステップ3では「$y upright(e)^(-k t)$ を微分すると0」という工夫で、解がただ1つに決まることまで示しました。いろいろな微分方程式の解き方は、第3巻第1節「微分方程式とは」から始めます。

  また、$upright(e)^x$ を $x$ のべきの無限の和で書く方法は、この巻の第4節と第5節で扱います。
]

#part[要点・関連節]

#clear-check(
  ([自然対数を積分で定義し、積の性質と導関数を導ける], [自然対数の定義、ステップ1、図2.1、確認問題2.1(1)]),
  ([指数関数を逆関数として定義し、指数法則と $(upright(e)^x)' = upright(e)^x$ を導ける], [ネイピア数と指数関数、ステップ2、図2.2、確認問題2.1(2)(3)]),
  ([$upright(e)$ が $(1 + 1 \/ n)^n$ の極限であることを説明できる], [#study-ref("read-5")[解説例「$upright(e)$ を数で求める」]、確認問題2.4]),
  ([変化の割合が量に比例する量が $C upright(e)^(k t)$ に限られることを示し、半減期などを計算できる], [ステップ3、#study-ref("qE2-4")[例題「放射性の原子核の崩壊と半減期」]、確認問題2.2・2.3]),
)

#nextsec([第3節　三角関数の微分])[
  指数関数が「増え続ける・減り続ける」変化を表すのに対し、三角関数は「くり返す」変化を表します。

  次の節では、$sin x$ と $cos x$ の導関数を、単位円の中の3つの図形の面積を比べることから導きます。
]
