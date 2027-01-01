#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図1.1：(a) 下に凸な関数 f(x) = 0.35x² + 0.3（青）と、x = 2 での接線（橙。傾き p = 1.4、縦軸との交点 −g(p) = −1.1）。
// (b) f1 = 0.35x²（青）と f2 = 0.35(x − 1.5)²（緑）に、同じ傾き p = 0.7 の接線を引く。接点の f の値はどちらも 0.35 だが、
// 縦軸との交点は −0.35 と −1.4 で違う。
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let sy = 0.8
  // (a)
  line((-0.6, 0), (3.3, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.55 * sy), (0, 3.7 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.36, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 3.75 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  fplot(x => 0.35 * x * x + 0.3, -0.5, 3.05, sy: sy, stroke: (paint: c.blue, thickness: 1.1pt))
  content((3.05, (0.35 * 3.05 * 3.05 + 0.3) * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$y = f(x)$])
  line((-0.25, (1.4 * -0.25 - 1.1) * sy), (3.0, (1.4 * 3.0 - 1.1) * sy), stroke: (paint: c.orange, thickness: 0.9pt))
  circle((2.0, 1.7 * sy), radius: 0.06, fill: c.blue, stroke: none)
  content((1.9, 1.75 * sy), anchor: "south-east", lab(size: 8pt, fill: c.ink)[接点 $(x, f(x))$])
  content((2.75, (1.4 * 2.75 - 1.1) * sy - 0.08), anchor: "north-west", lab(size: 8pt, fill: c.orange)[傾き $p$])
  circle((0, -1.1 * sy), radius: 0.06, fill: c.orange, stroke: none)
  line((0, -1.1 * sy), (0.55, -1.1 * sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  content((0.6, -1.1 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$-g(p)$])
  arr((-0.3, -0.06), (-0.3, -1.04 * sy), color: c.sub, w: 0.6pt, s: 0.4)
  content((-0.36, -0.55 * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$g(p)$])
  content((1.35, -1.95 * sy), anchor: "north", lab(size: 8.5pt)[(a) 接線と切片])
  // (b)
  let ox = 5.6
  line((ox - 0.6, 0), (ox + 3.9, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((ox, -1.55 * sy), (ox, 3.7 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((ox + 3.96, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((ox, 3.75 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  curve(x => (ox + x, 0.35 * x * x * sy), -0.4, 2.6, stroke: (paint: c.blue, thickness: 1.1pt))
  curve(x => (ox + x, 0.35 * (x - 1.5) * (x - 1.5) * sy), 0.3, 3.6, stroke: (paint: c.green, thickness: 1.1pt))
  content((ox + 2.6, 0.35 * 2.6 * 2.6 * sy), anchor: "south-east", lab(size: 8pt, fill: c.blue)[$f_1$])
  content((ox + 3.6, 0.35 * 2.1 * 2.1 * sy), anchor: "west", lab(size: 8pt, fill: c.green)[$f_2$])
  line((ox, -0.35 * sy), (ox + 3.3, (0.7 * 3.3 - 0.35) * sy), stroke: (paint: c.blue, thickness: 0.7pt, dash: "dashed"))
  line((ox, -1.4 * sy), (ox + 3.7, (0.7 * 3.7 - 1.4) * sy), stroke: (paint: c.green, thickness: 0.7pt, dash: "dashed"))
  circle((ox + 1.0, 0.35 * sy), radius: 0.06, fill: c.blue, stroke: none)
  circle((ox + 2.5, 0.35 * sy), radius: 0.06, fill: c.green, stroke: none)
  line((ox, 0.35 * sy), (ox + 2.5, 0.35 * sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  circle((ox, -0.35 * sy), radius: 0.05, fill: c.blue, stroke: none)
  circle((ox, -1.4 * sy), radius: 0.05, fill: c.green, stroke: none)
  content((ox - 0.08, -0.35 * sy), anchor: "east", lab(size: 8pt, fill: c.blue)[$-0.35$])
  content((ox - 0.08, -1.4 * sy), anchor: "east", lab(size: 8pt, fill: c.green)[$-1.4$])
  content((ox + 1.75, -1.95 * sy), anchor: "north", lab(size: 8.5pt)[(b) 同じ傾きの接線])
})

#opener(no: 1, title: [ルジャンドル変換], subtitle: [変数を、グラフの傾きに取りかえる])

#goals(time: [70〜90分],
  [$f'' > 0$ の関数 $f(x)$ について、傾き $p = f'(x)$ を新しい変数にした#strong[ルジャンドル変換] $g(p) = p x - f(x)$ を計算できる],
  [$g'(p) = x$ が成り立ち、もう1回変換するともとの $f$ に戻ることを、合成関数の微分と全微分で示せる],
  [多変数の関数の一部の変数だけを傾きに取りかえ、取りかえない変数での偏微分の符号が変わることを説明できる],
)

#prereq[第4巻第7節（全微分）、第1巻第3節（合成関数の微分）、第12巻第7節（一般化運動量）、第13巻第3・4節（エネルギー関数、質量行列）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第13巻第3節では、エネルギー関数 $h = sum_j dot(q)_j p_j - L$ を作りました。$h$ は、ラグランジアンと同じく、座標 $q_j$ と速度 $dot(q)_j$ で書いた量です。

ところが、保存される量として表に出てくるのは、速度よりも一般化運動量 $p_j$ のほうでした。循環座標があれば $p_j$ が一定になり、ネーターの定理の保存量も $p_j$ で書けました。

そこで、速度の代わりに $p_j$ を変数にして力学を書き直すことを考えます。

ところが、変数の取りかえには注意が要ります。たとえば $f(x) = x^2$ と $f(x) = (x - 1)^2$ は違う関数ですが、どちらも傾き $p = f'(x)$ を使って書くと、$x = p \/ 2$ と $x = 1 + p \/ 2$ を入れて、同じ $p^2 \/ 4$ になってしまいます。

$f$ の値を $p$ の関数として書いただけでは、もとの関数を取り戻せないのです。

この節では、情報を失わずに変数を傾きに取りかえる方法、#strong[ルジャンドル変換]を作ります。次の節では、これをラグランジアンの速度に使って、ハミルトニアンを作ります。

#recall(src: [第4巻第7節、第1巻第3節、第12巻第7節、第13巻第3・4節])[
  - 全微分（第4巻第7節）：$f(x, y)$ の全微分は $dif f = (partial f \/ partial x) dif x + (partial f \/ partial y) dif y$ です。逆に、ある関数の全微分が $dif f = A dif x + B dif y$ の形に書けたら、$y$ を止めて（$dif y = 0$ として）係数を比べると $partial f \/ partial x = A$、同じように $partial f \/ partial y = B$ です。
  - 合成関数の微分（第1巻第3節）：$x$ が $p$ の関数のとき、$upright(d) f(x(p)) \/ upright(d) p = f'(x) x'(p)$ です。
  - エネルギー関数（第13巻第3節）：$h = sum_j dot(q)_j p_j - L$ で、$p_j = partial L \/ partial dot(q)_j$ は一般化運動量（第12巻第7節）です。
  - 質量行列（第13巻第3・4節）：$T = (1 \/ 2) sum_(j, k) M_(j k) dot(q)_j dot(q)_k$（位置が時刻によらないときの運動エネルギー）の実対称な行列 $M$ の成分は、座標の関数です。第13巻第4節では、つり合いの点での値を質量行列と呼びましたが、この巻では座標の関数のままの $M$ も質量行列と呼びます。動いていれば $T > 0$ なので、$M$ は正定値（固有値がすべて正）です。
]

#part[傾きで関数を表す]

#step(1, [傾きを変数にする])[
  $f(x)$ の2階微分がいつも正（$f''(x) > 0$）だとします。グラフは下に凸で、傾き $p = f'(x)$ は $x$ とともに増え続けるので、傾き $p$ を決めれば、その傾きになる点の $x$ がただ1つに決まります。この $x$ を $x(p)$ と書きます。

  たとえば、速度 $v$ の関数 $f(v) = (1 \/ 2) m v^2$ では、傾きは $p = m v$ で、運動量です。逆に解くと $v(p) = p \/ m$ です。
]

#step(2, [値だけでは足りない、接線で表す])[
  「なぜこれが必要？」で見たように、$f(x(p))$ という $p$ の関数を作っても、もとの $f$ は取り戻せません。

  $f(x) = x^2$ と $f(x) = (x - 1)^2$ のように、グラフを横にずらしただけの関数は、どれも同じ $f(x(p))$ になるからです（図1.1(b)）。

  そこで、グラフの各点の値の代わりに、各点で引いた#strong[接線]を考えます。傾き $p$ の接線は、接点 $(x, f(x))$ を通るので
  $ y = f(x) + p (X - x) = p X - (p x - f(x)) $
  と書けます（$X$ は接線の上の点の横の座標）。接線は、傾き $p$ と、縦軸と交わる点の高さ $-(p x - f(x))$ で決まります。

  下に凸なグラフは、その接線をすべて集めると決まるので、傾きごとに交わる点の高さがわかれば、グラフを描き直せます（図1.1(a)）。
]

#zu("1.1", fig11, [(a) 下に凸な関数 $y = f(x)$（青）と、傾き $p$ の接線（橙）。接線が縦軸と交わる点の高さが $-g(p)$。(b) $f_1 = 0.35 x^2$（青）と $f_2 = 0.35 (x - 1.5)^2$（緑）に引いた、傾き $0.7$ の接線（破線）。接点での $f$ の値はどちらも $0.35$ だが、縦軸と交わる点は $-0.35$ と $-1.4$ で違う。])

#definition(title: [定義　ルジャンドル変換])[
  $f''(x) > 0$ の関数 $f(x)$ について、傾き $p = f'(x)$ を $x$ について解いたものを $x(p)$ とし
  $ g(p) = p x(p) - f(x(p)) $
  を、$f$ の#strong[ルジャンドル変換]（Legendre transform）と呼びます。$-g(p)$ は、傾き $p$ の接線が縦軸と交わる点の高さです。
]

#step(3, [$g$ の傾きは、もとの変数])[
  $g(p) = p x(p) - f(x(p))$ を $p$ で微分します。1つめの項は積の微分、2つめの項は合成関数の微分を使って
  $ g'(p) = x(p) + p x'(p) - f'(x) x'(p) = x + (p - f'(x)) x'(p) $
  です。$p = f'(x)$ なので、かっこの中は0で
  $ g'(p) = x $
  です。$f$ の傾きが $p$ だったのと同じように、$g$ の傾きは $x$ です。さらに $p = f'(x(p))$ の両辺を $p$ で微分すると $1 = f''(x) x'(p)$ なので、$g''(p) = x'(p) = 1 \/ f''(x) > 0$ で、$g$ も下に凸です。
]

#step(4, [もう1回変換すると、もとに戻る])[
  下に凸な $g(p)$ を、同じ規則で変換してみます。$g$ の傾きは $x$ なので、新しい変数は $x$ で、$p$ は $x = g'(p)$ を解いた $p = f'(x)$ です。変換した関数は
  $ x p - g(p) = x p - (p x - f(x)) = f(x) $
  です。もとの $f$ に戻りました。$f$ と $g$ は、次の対称な関係で結ばれています。
  $ f(x) + g(p) = p x, quad p = f'(x), quad x = g'(p) $
  変換で情報は失われず、どちらの関数からでも、もう一方を作れます。
]

#example("read-1",title: [運動エネルギーと指数関数])[
  $f(v) = (1 \/ 2) m v^2$ では、$p = m v$、$v = p \/ m$ なので
  $ g(p) = p dot p / m - 1 / 2 m (p / m)^2 = p^2 / (2 m) $
  で、運動エネルギーを運動量で書いた形です。$g'(p) = p \/ m = v$ になっています。

  $f(x) = upright(e)^x$ では、$p = upright(e)^x$（$p > 0$）、$x = ln p$ なので
  $ g(p) = p ln p - p $
  です。$g'(p) = ln p + 1 - 1 = ln p = x$ で、ステップ3と合っています。
]

#readeq[
  - #strong[意味]：$g(p) = p x - f$ は、傾き $p$ の接線が縦軸と交わる点の高さに、$-1$ をかけたものです。
  - #strong[符号]：$f$ と $g$ はどちらも下に凸で、変換を2回するともとに戻ります。
  - #strong[単位]：$g$ の単位は「$p$ の単位 × $x$ の単位」で、$f$ と同じです。$f = (1 \/ 2) m v^2$ なら、$p v$ も $g$ もエネルギーの単位です。
  - #strong[確かめ]：$f = (1 \/ 2) k x^2$ なら $g = p^2 \/ (2 k)$ で、係数 $k$ が $1 \/ k$ に入れかわります。もう1回変換すると、$(1 \/ 2) k x^2$ に戻ります。
]

#part[全微分で見る]

#step(5, [変数の取りかえを、全微分で書く])[
  $g = p x - f$ の全微分をとります。積 $p x$ の全微分は $p dif x + x dif p$ で、$f$ の全微分は $f'(x) dif x = p dif x$ なので
  $ dif g = p dif x + x dif p - p dif x = x dif p $
  です。$dif x$ の項がちょうど打ち消し合い、$g$ は $p$ だけで変わる関数になります。$f$ では $dif f = p dif x$ でしたが、$g$ では $dif g = x dif p$ で、$x$ と $p$ の役目が入れかわっています。

  この見方は、変数がいくつあっても同じように使えます。
]

#step(6, [取りかえない変数は、符号が変わる])[
  2つの変数の関数 $f(x, y)$ で、$x$ だけを傾き $p = partial f \/ partial x$ に取りかえ、$y$ はそのまま残すとします（$partial^2 f \/ partial x^2 > 0$）。$p$ と $y$ から $x$ を決め
  $ g(p, y) = p x - f(x, y) $
  とします。全微分は
  $ dif g = p dif x + x dif p - (partial f) / (partial x) dif x - (partial f) / (partial y) dif y = x dif p - (partial f) / (partial y) dif y $
  です。したがって
  $ (partial g) / (partial p) = x, quad (partial g) / (partial y) = -(partial f) / (partial y) $
  です。取りかえた変数では傾きがもとの変数になり、取りかえない変数 $y$ では、偏微分の符号が逆になります。

  ただし、左辺の $partial g \/ partial y$ は $p$ を止めた微分、右辺の $partial f \/ partial y$ は $x$ を止めた微分です。$p$ を止めて $y$ を動かすと $x$ も動きますが、$dif x$ の項は打ち消し合っているので、その分は残りません。
]

#theorem(title: [ルジャンドル変換の性質])[
  $f(x_1, dots, x_n, y)$ で、$x_1, dots, x_n$ を傾き $p_i = partial f \/ partial x_i$ に取りかえた
  $ g(p_1, dots, p_n, y) = sum_(i = 1)^n p_i x_i - f $
  について、次が成り立ちます。
  $ (partial g) / (partial p_i) = x_i, quad (partial g) / (partial y) = -(partial f) / (partial y) $
  ここで、$p_i$ から $x_i$ がただ1つに決まるとします（2階の偏微分 $partial^2 f \/ partial x_i partial x_j$ を並べた行列が、どこでも正定値ならそうなります。1変数の $f'' > 0$ にあたる条件です）。$g$ をもう1回変換すると、$f$ に戻ります。
]

#step(7, [力学では、速度を運動量に取りかえる])[
  ラグランジアン $L(q, dot(q))$ では、速度 $dot(q)$ を取りかえる変数、座標 $q$ を取りかえない変数とみます。

  取りかえたあとの変数は $p = partial L \/ partial dot(q)$ で、一般化運動量です。たとえば $L = (1 \/ 2) m dot(q)^2 - U(q)$ では、$p = m dot(q)$、$dot(q) = p \/ m$ なので
  $ p dot(q) - L = p^2 / m - 1 / 2 m (p / m)^2 + U(q) = p^2 / (2 m) + U(q) $
  です。これはエネルギー関数 $h$ を $p$ で書いたもので、$p$ で偏微分すると $p \/ m = dot(q)$、$q$ で偏微分すると $U'(q) = -partial L \/ partial q$ で、ステップ6のとおりです。

  位置が時刻によらず、$U$ が速度を含まなければ、$p_j = sum_k M_(j k) dot(q)_k$ は速度の1次式です。質量行列 $M$ が正定値なら、固有値がすべて正で、その積の $det M$ は0でない（第9巻第2節）ので、逆行列を使って、速度は運動量からただ1つに決まり、この変換がいつもできます。

  $L$ を速度で2回偏微分した行列が $M$ で、定理の条件にあたります。
]

#misread[
  「ルジャンドル変換は、$f(x)$ に $x = x(p)$ を代入して $p$ の関数にすること」は誤りです。代入しただけの $f(x(p))$ からは、もとの $f$ を取り戻せません（ステップ2）。

  ルジャンドル変換は $g = p x - f$ で、$p x$ の項があるので、$g'(p) = x$ となり、情報が失われません。
]

#stuck[
  #qa(
    [$f''$ が正でない関数は、変換できないのですか。],
    [傾きから $x$ がただ1つに決まることが大切です。$f'' < 0$ がいつも成り立つ（上に凸）なら、傾きは減り続けるので、同じように変換できます。$f(x) = x^3$ のように $f''$ の符号が変わる関数では、$p = 3 x^2$ となる $x$ が $p>0$ では2つあり、ただ1つに決まりません。$f$ が1次式なら、傾きはどこでも同じで、変換できません。],
  )
]

#summary[ルジャンドル変換 $g = p x - f$ は、変数 $x$ を傾き $p = f'(x)$ に取りかえます。\ $g'(p) = x$ で、取りかえない変数での偏微分は、符号が逆になります。]

#exercise("E1-0", [傾きが負のとき],kind:[例題])[
$x>0$ で $f(x)=-ln x$ とします。傾き $p$ を使ってルジャンドル変換 $g(p)$ を求め、$p$ がどんな値をとれるか答えてください。$g'(p)$ も確かめましょう。
]

#part[確認問題]

#exercise("s1.1", [1.1])[
  $x > 0$ で、$f(x) = x^4 \/ 4$ を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　傾き $p$ を $x$ で書き、$x$ を $p$ で表して、ルジャンドル変換 $g(p)$ を求めなさい。],
    [(2)　$g'(p) = x$ を確かめなさい。],
    [(3)　$g(p)$ をもう1回ルジャンドル変換して、$f(x)$ に戻ることを確かめなさい。],
  )
]

#exercise("s1.2", [1.2])[
  $f(x) = x^2 + 1$ を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　ルジャンドル変換 $g(p)$ を求めなさい。],
    [(2)　傾き $p = 4$ の接線の接点と、接線の式を求め、接線が縦軸と交わる点の高さが $-g(4)$ であることを確かめなさい。],
  )
]

#exercise("s1.3", [1.3])[
  速度 $v$ と座標 $q$ の関数 $f(v, q) = (1 \/ 2) m v^2 + beta q v - (1 \/ 2) k q^2$ を考えます（$m$、$beta$、$k$ は正の定数）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$v$ だけを傾き $p = partial f \/ partial v$ に取りかえ、$g(p, q) = p v - f$ を $p$ と $q$ で書きなさい。],
    [(2)　$g$ の全微分を $dif p$ と $dif q$ で書き、係数を読んで、$partial g \/ partial p = v$ と $partial g \/ partial q = -partial f \/ partial q$ を確かめなさい。],
  )
]

#deepdive[
  熱力学でも、同じ変換を使います。内部エネルギー $U$ をエントロピー $S$ の関数とみると、その傾きは温度 $T$ です。

  $S$ を $T$ に取りかえるルジャンドル変換を、符号をそろえて $F = U - T S$ と書いたものが、ヘルムホルツの自由エネルギーです（第33巻第2節「自由エネルギー」）。

  温度を一定に保つ実験では、$S$ より $T$ を変数にするほうが便利だからです。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([ルジャンドル変換 $g(p) = p x - f$ を計算できる], [ステップ1・2、図1.1、ルジャンドル変換の定義、#study-ref("read-1")[解説例「運動エネルギーと指数関数」]、確認問題1.1・1.2]),
  ([$g'(p) = x$ と、2回の変換でもとに戻ることを示せる], [ステップ3〜5、式を読む、よくある誤解、確認問題1.1]),
  ([取りかえない変数での偏微分の符号が変わることを説明できる], [ステップ6・7、定理「ルジャンドル変換の性質」、確認問題1.3]),
)

#nextsec([第2節　ハミルトニアンと正準方程式])[
  ラグランジアンの速度を運動量に取りかえると、エネルギー関数を運動量で書いた関数ができます。次の節では、これをハミルトニアンと呼び、座標と運動量についての1階の運動方程式（正準方程式）を導きます。
]
]
