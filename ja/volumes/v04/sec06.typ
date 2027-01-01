#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図6.1：山の高さ h = 100 − 0.001x² − 0.002y² の等高線（5 m ごと）。点 (60, 40) と、x の向き・y の向きに動く2本の直線
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.02
  line((-160 * s, 0), (165 * s, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -112 * s), (0, 118 * s), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((165 * s, 0), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$x$])
  content((0, 118 * s), anchor: "south", lab(size: 8.5pt, fill: c.sub)[$y$])
  for hv in (95, 90, 85, 80) {
    let a = calc.sqrt(1000 * (100 - hv))
    let b = a / calc.sqrt(2)
    line(..range(0, 73).map(i => { let th = 360deg * i / 72; (a * calc.cos(th) * s, b * calc.sin(th) * s) }), stroke: (paint: c.blue, thickness: 0.7pt))
    // 8pt にすると 80 と 85 の数字がほとんど接するので、85 と 95 を軸の上に置く
    let up = hv == 95 or hv == 85
    content((-a * s + 0.03, if up { 0.03 } else { -0.03 }), anchor: if up { "south-west" } else { "north-west" }, lab(size: 8pt, fill: c.blue)[#hv])
  }
  let P = (60 * s, 40 * s)
  line((-150 * s, 40 * s), (150 * s, 40 * s), stroke: (paint: c.red, thickness: 1.1pt, dash: "dashed"))
  line((60 * s, -106 * s), (60 * s, 112 * s), stroke: (paint: c.green, thickness: 1.1pt, dash: "dashed"))
  circle(P, radius: 0.06, fill: c.ink, stroke: none)
  content((P.at(0) + 0.06, P.at(1) + 0.04), anchor: "south-west", box(fill: white, inset: 1pt, lab(size: 8pt)[$(60, 40)$]))
  content((150 * s, 40 * s), anchor: "west", lab(size: 8pt, fill: c.red)[$y = 40$ で切る])
  content((60 * s, -106 * s), anchor: "north", lab(size: 8pt, fill: c.green)[$x = 60$ で切る])
})

// 図6.2：y = 40 で切った断面 h(x, 40) = 96.8 − 0.001x² と、x = 60 での接線（傾き ∂h/∂x = −0.12）。縦軸は 70 m から
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy, h0) = (0.032, 0.13, 70)
  xy-axes(x0: -5, x1: 155, y0: 0, y1: 31, sx: sx, sy: sy, xt: (30, 60, 90, 120), yt: (), xl: [$x$], yl: [$h(x, 40)$])
  for v in (70, 80, 90, 100) {
    line((-0.06, (v - h0) * sy), (0.06, (v - h0) * sy), stroke: (paint: c.sub, thickness: 0.5pt))
    content((-0.12, (v - h0) * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#v$])
  }
  fplot(x => 96.8 - 0.001 * x * x - h0, 0, 150, sx: sx, sy: sy, stroke: (paint: c.red, thickness: 1.3pt))
  fplot(x => 93.2 - 0.12 * (x - 60) - h0, 10, 115, sx: sx, sy: sy, stroke: (paint: c.ink, thickness: 0.9pt, dash: "dashed"))
  circle((60 * sx, (93.2 - h0) * sy), radius: 0.06, fill: c.ink, stroke: none)
  content((63 * sx, (93.2 - h0) * sy + 0.12), anchor: "south-west", lab(size: 8pt)[傾き $partial h \/ partial x = -0.12$])
})

#opener(no: 6, title: [偏微分], subtitle: [たくさんの変数のうち、1つだけを動かして微分する])

#goals(time: [70〜90分],
  [場所で決まる量を#strong[多変数関数]として表し、等高線で読める],
  [#strong[偏微分]を計算し、その意味を、グラフを切った断面の傾きで説明できる],
  [2回の偏微分の順序を入れかえてよいこと（#strong[偏微分の順序交換]）を、成り立つ条件とともに示せる],
)

#prereq[第1巻第2節（導関数）、第1巻第3節（積の微分、合成関数の微分）、第1巻第5節（微積分の基本定理）、第2巻第1節（1次の近似、積分でずれの上限を見積もる方法）、第2巻第3節（三角関数の微分）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

山の地図を見ると、場所ごとに高さが決まっています。高さは、東西の位置 $x$ と南北の位置 $y$ の2つで決まる量です。

部屋の温度は、$x$・$y$・$z$ の3つで決まります。第1巻第10節では、直線の上のポテンシャルエネルギー $U(x)$ を微分して、力 $F = -upright(d) U \/ upright(d) x$ を求めました。

空間では、ポテンシャルエネルギーは3つの変数の関数 $U(x, y, z)$ になります。そこから力を求めるには、多くの変数をもつ関数の微分が必要です。

この節では、まず1つの変数だけを動かし、ほかの変数を止めて微分する、偏微分を導入します。山の上で、東へ歩いたときの坂の傾きと、北へ歩いたときの坂の傾きを、別々に求めるようなものです。

#recall(src: [第1巻第2・3・5節、第2巻第1節])[
  - 導関数（第1巻第2・3節）：$f'(x) = lim_(h -> 0) (f(x + h) - f(x)) \/ h$ は、グラフの点 $(x, f(x))$ での接線の傾きです。積の微分 $(f g)' = f' g + f g'$ と、合成関数の微分 $(f(g(x)))' = f'(g(x)) g'(x)$ も使います。
  - 微積分の基本定理（第1巻第5節）：$g$ の導関数がなめらかに変わるなら、$g(b) - g(a) = integral_a^b g'(u) dif u$ です。
  - 積分で上限を見積もる（第2巻第1節ステップ3）：幅 $|h|$ の区間のどこでも、被積分関数が $-M$ と $M$ のあいだにあれば、その区間での積分は $-M |h|$ と $M |h|$ のあいだにあります。
]

#part[多変数関数と偏微分]

#step(1, [場所で決まる量])[
  平面の点 $(x, y)$ ごとに、1つの数 $f(x, y)$ が決まっているとします。たとえば、山の高さを $h(x, y) = 100 - 0.001 x^2 - 0.002 y^2$ とすると（$x$ は東向き、$y$ は北向きの位置で、$x$、$y$、$h$ の単位は m）、点 $(60, 40)$ の高さは $100 - 3.6 - 3.2 = 93.2$~m です。

  同じ高さの点をつないだ線を、等高線と呼びます（図6.1）。この山の等高線は、$0.001 x^2 + 0.002 y^2 = 100 - h$ の楕円です。
]

#definition(title: [定義　多変数関数])[
  2つ以上の変数の組 $(x, y)$ や $(x, y, z)$ に対して、1つの数を決める関数を、#strong[多変数関数]（function of several variables）と呼びます。

  $f(x, y)$ のグラフは、高さ $z = f(x, y)$ の曲面です。
]

#zu("6.1", fig61, [山の高さ $h = 100 - 0.001 x^2 - 0.002 y^2$ の等高線（数は高さ、m）。点 $(60, 40)$ を通り、$y = 40$ のまま $x$ だけを動かす直線（赤）と、$x = 60$ のまま $y$ だけを動かす直線（緑）。])

#step(2, [1つの変数だけを動かす])[
  点 $(60, 40)$ から、$y = 40$ のまま $x$ だけを動かすと（図6.1の赤の直線に沿って東西に歩くと）、高さは $h(x, 40) = 96.8 - 0.001 x^2$ で、$x$ だけの関数です（図6.2）。

  この関数を $x$ で微分した $-0.002 x$ の、$x = 60$ での値 $-0.12$ が、東へ歩くときの坂の傾きです。東へ 1 m 進むと、およそ 0.12 m 下がります。

  同じように、$x = 60$ のまま $y$ だけを動かすと、$h(60, y) = 96.4 - 0.002 y^2$ で、北へ歩くときの傾きは $-0.004 y$ の $y = 40$ での値 $-0.16$ です。
]

#zu("6.2", fig62, [$y = 40$ で切った断面の高さ $h(x, 40) = 96.8 - 0.001 x^2$（赤。縦軸は 70 m から）。$x = 60$ での接線（破線）の傾き $-0.12$ が、偏微分 $partial h \/ partial x$ の値。])

#definition(title: [定義　偏微分])[
  多変数関数 $f(x, y)$ で、$y$ を止めたまま $x$ だけで微分した
  $ (partial f) / (partial x) (x, y) = lim_(h -> 0) (f(x + h, y) - f(x, y)) / h $
  を、$f$ の $x$ についての#strong[偏微分]（partial derivative）と呼びます（$h$ は0に近づける小さな数で、山の高さの $h$ とは別のものです）。

  $partial f \/ partial y$ も同じように、$x$ を止めて $y$ だけで微分したものです。変数が3つ以上でも同じで、1つの変数以外をすべて止めて微分します。
]

#readeq[
  - #strong[意味]：$partial f \/ partial x$ は、$x$ の向きに少し動いたときの $f$ の変わる割合です。グラフの曲面を、$y$ が一定の平面で切った断面の傾きです。
  - #strong[符号]：正なら、$x$ を増やすと $f$ が増えます。山の例の $(60, 40)$ では、どちらの偏微分も負で、東へも北へも下り坂です。
  - #strong[単位]：$f$ の単位を $x$ の単位で割ったものです。高さ（m）を距離（m）で微分した坂の傾きは、単位のない数です。
  - #strong[確かめ]：$f$ が $x$ だけの関数なら、$partial f \/ partial x$ はふつうの導関数 $upright(d) f \/ upright(d) x$ で、$partial f \/ partial y = 0$ です。
]

計算では、止めた変数を定数と思って、第1巻の微分の決まりをそのまま使います。たとえば $f(x, y) = x^2 y + sin (x y)$ なら、$y$ を定数とみて $x$ で、$x$ を定数とみて $y$ で微分すると
$ (partial f) / (partial x) = 2 x y + y cos (x y), quad (partial f) / (partial y) = x^2 + x cos (x y) $
です。ここで $sin (x y)$ には合成関数の微分を使い、中の関数 $x y$ を $x$ で偏微分すると $y$、$y$ で偏微分すると $x$ が出ます。

#part[2回の偏微分と、順序の交換]

#step(3, [偏微分を2回する])[
  偏微分 $partial f \/ partial x$ も、また $x$ と $y$ の関数なので、もう1回偏微分できます。$x$ で2回なら $partial^2 f \/ partial x^2$、$x$ で微分してから $y$ で微分したものを
  $ (partial^2 f) / (partial y partial x) = partial / (partial y) ((partial f) / (partial x)) $
  と書きます（右の変数から先に微分します）。上の $f = x^2 y + sin (x y)$ では
  $ (partial^2 f) / (partial y partial x) = 2 x + cos (x y) - x y sin (x y), quad (partial^2 f) / (partial x partial y) = 2 x + cos (x y) - x y sin (x y) $
  で、順番を変えても同じになりました。これは偶然ではありません。
]

#theorem(title: [偏微分の順序交換])[
  $f(x, y)$ の偏微分 $partial f \/ partial x$、$partial f \/ partial y$ と、2回の偏微分 $partial^2 f \/ partial y partial x$、$partial^2 f \/ partial x partial y$ が、どれもなめらかに変わる（少し動けば少ししか変わらない）関数なら
  $ (partial^2 f) / (partial y partial x) = (partial^2 f) / (partial x partial y) $
  です。
]

#step(4, [「差の差」で示す])[
  小さな数 $h$、$k$ を使って、長方形の4つの角での値を組み合わせた「差の差」
  $ Delta = f(x + h, y + k) - f(x + h, y) - f(x, y + k) + f(x, y) $
  を考えます。これを2通りに読みます。

  1つ目は、$g(u) = f(u, y + k) - f(u, y)$ とおくと、$Delta = g(x + h) - g(x)$ です。基本定理を2回使うと
  $ Delta = integral_x^(x + h) ((partial f) / (partial x) (u, y + k) - (partial f) / (partial x) (u, y)) dif u = integral_x^(x + h) (integral_y^(y + k) (partial^2 f) / (partial y partial x) (u, v) dif v) dif u $
  です。ここで基本定理を2回使えるのは、$partial f \/ partial x$ と $partial^2 f \/ partial y partial x$ がどちらもなめらかに変わるからです。点 $(x, y)$ での値を $A = (partial^2 f \/ partial y partial x)(x, y)$ とおきます。

  定数 $A$ を同じ範囲で積分すると $h k A$ になるので、引き算すると
  $ Delta - h k A = integral_x^(x + h) (integral_y^(y + k) ((partial^2 f) / (partial y partial x) (u, v) - A) dif v) dif u $
  です。$partial^2 f \/ partial y partial x$ はなめらかに変わるので、小さな長方形の中では、かっこの中の差の大きさは、ある小さな数 $epsilon$ 以下です。

  第2巻第1節の見積もりを使うと、内側の積分の大きさは $epsilon |k|$ 以下で、それを外側で積分した $Delta - h k A$ の大きさは $epsilon |h k|$ 以下です。

  $h k$ で割ると、$Delta \/ (h k)$ と $A$ の差は $epsilon$ 以下です。$h$、$k$ を0に近づけると $epsilon$ も0に近づくので
  $ Delta / (h k) -> (partial^2 f) / (partial y partial x) (x, y) $
  です。2つ目は、$G(v) = f(x + h, v) - f(x, v)$ とおくと $Delta = G(y + k) - G(y)$ で、同じ議論で $Delta \/ (h k) -> (partial^2 f \/ partial x partial y)(x, y)$ です。同じ $Delta \/ (h k)$ の近づく先なので、2つは等しくなります。
]

#definition(title: [定義　偏微分の順序交換])[
  定理の条件のもとで、2回の偏微分の順番を入れかえてよいことを、#strong[偏微分の順序交換]（interchange of the order of partial differentiation）と呼びます。

  3つ以上の変数や、3回以上の偏微分でも、偏微分がなめらかに変わるなら、順番は入れかえられます。
]

#misread[
  「$partial f \/ partial x$ は、$x$ だけの関数」は誤りです。$y$ を止めて計算しましたが、止めた値ごとに結果が違うので、$partial f \/ partial x$ も $x$ と $y$ の関数です。

  山の例の $partial h \/ partial y = -0.004 y$ は、$x$ を含みませんが、それは山の形が特別だからです。
]

#stuck[
  #qa(
    [記号 $partial$ と $upright(d)$ は、どう使い分けるのですか。],
    [1つの変数だけの関数を微分するときは $upright(d) f \/ upright(d) x$、変数がいくつもあって、そのうち1つで微分するときは $partial f \/ partial x$ と書きます。$partial$ を見たら「ほかの変数は止めている」と読みます。$partial$ は「ラウンド・ディー」や「パーシャル」などと読みます。],
  )
]

#summary[偏微分 $partial f \/ partial x$ は、ほかの変数を止めて $x$ だけで微分したもので、断面の傾きです。\ 2回の偏微分がなめらかなら、微分の順番を入れかえても同じです。]

#exercise("E6-0", [偏微分で何を固定するか],kind:[例題])[
$f(x,y)=x^2 y$ です。点 $(2,3)$ で、$y$ を固定して $x$ を変えたときと、$y=x+1$ を保って $x$ を変えたときの、$x$ あたりの変化率を比べてください。
]

#part[確認問題]

#exercise("s6.1", [6.1])[
  $f(x, y) = x^3 y^2 - 2 x y + y$ とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$partial f \/ partial x$ と $partial f \/ partial y$ を求めなさい。],
    [(2)　$partial^2 f \/ partial x^2$、$partial^2 f \/ partial y^2$、$partial^2 f \/ partial y partial x$、$partial^2 f \/ partial x partial y$ を求め、順序交換が成り立つことを確かめなさい。],
  )
]

#exercise("s6.2", [6.2])[
  平らな金属の板の上の温度が、$T(x, y) = 20 + 3 x - x^2 + 0.5 x y$（℃）で表されています（$x$、$y$ は板の上の位置で、単位は cm）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　点 $(1, 2)$ での $partial T \/ partial x$ と $partial T \/ partial y$ を、単位をつけて求めなさい。],
    [(2)　点 $(1, 2)$ から $x$ の向きに 0.1 cm 動いたときの温度の変化を、(1) の結果を使って見積もり、実際の変化と比べなさい。],
    [(3)　点 $(1, 2)$ と同じ温度の点の集まり（等温線）を表す式を書きなさい。],
  )
]

#exercise("s6.3", [6.3])[
  原点からの距離を $r = sqrt(x^2 + y^2 + z^2)$ とし、$f(x, y, z) = 1 \/ r$ とします（$r != 0$）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$partial r \/ partial x = x \/ r$ を示し、$partial f \/ partial x = -x \/ r^3$ を導きなさい。],
    [(2)　(1) の $partial f \/ partial x$ をもう1回 $x$ で微分して、$partial^2 f \/ partial x^2 = -1 \/ r^3 + 3 x^2 \/ r^5$ を示しなさい。$y$・$z$ についても同じ形になることから、$partial^2 f \/ partial x^2 + partial^2 f \/ partial y^2 + partial^2 f \/ partial z^2 = 0$ を確かめなさい。],
  )
]

#exercise("s6.4", [6.4])[
  ステップ4の「差の差」$Delta$ について答えなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$f(x, y) = X(x) Y(y)$ のように、$x$ だけの関数と $y$ だけの関数の積のとき、$Delta$ が、$X$ の差 $X(x + h) - X(x)$ と $Y$ の差 $Y(y + k) - Y(y)$ の積になることを示しなさい。また、$f = x^2 y^3$、点 $(1, 1)$、$h = k = 0.01$ のときの $Delta \/ (h k)$ を計算し、$partial^2 f \/ partial y partial x$ の値と比べなさい。],
    [(2)　ステップ4の1つ目の読み方で、定理の条件（偏微分がなめらかに変わること）を使ったところを2つ挙げ、それぞれ、どの関数がなめらかに変わることを使ったかを答えなさい。],
  )
]

#deepdive[
  確認問題6.3 の $partial^2 f \/ partial x^2 + partial^2 f \/ partial y^2 + partial^2 f \/ partial z^2$ は、ラプラシアンと呼ばれ、電場や重力の場の性質を調べるときの中心になります。

  それは第15巻第8節「ラプラシアン」で扱います。偏微分の順序交換は、この巻では、力がポテンシャルエネルギーから導けるかどうかを判定するのに使います（第10節「保存力とポテンシャル」）。

  なお、2回の偏微分がなめらかでないと、順番で値が変わる関数もあります。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([多変数関数を、等高線とグラフの断面で読める], [ステップ1、多変数関数の定義、図6.1、確認問題6.2(3)]),
  ([偏微分を計算し、断面の傾きとして説明できる], [ステップ2、偏微分の定義、図6.2、式を読む、確認問題6.1(1)・6.2(1)(2)・6.3(1)]),
  ([2回の偏微分を計算し、順序を入れかえてよいことを条件とともに示せる], [ステップ3・4、定理「偏微分の順序交換」、確認問題6.1(2)・6.3(2)・6.4]),
)

#nextsec([第7節　全微分と連鎖律])[
  偏微分は、1つの向きに動いたときの変化の割合でした。では、$x$ と $y$ を同時に少しずつ動かすと、$f$ はどれだけ変わるでしょうか。

  次の節では、第2巻の1次の近似を多変数関数に広げ、2つの量に誤差があるときの誤差の見積もりや、動く点の上での値の変わり方を求めます。
]
]
