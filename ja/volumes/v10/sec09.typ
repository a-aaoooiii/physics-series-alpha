#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図9.1：上は r(x')（青）と、ずらして折り返した r(x − x')（橙の破線、x = 0.4a）。重なり（灰の網）の長さが (r * r)(x)。下は結果の三角形
#let fig91 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let sx = 2.4
  let sy = 0.9
  let y0 = 2.0
  let xx = 0.4
  // 上
  line((-1.25 * sx, y0), (1.5 * sx, y0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.53 * sx, y0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x'$])
  rect((sx * (xx - 0.5), y0), (sx * 0.5, y0 + sy), fill: c.gray-l, stroke: none)
  line((-0.5 * sx, y0), (-0.5 * sx, y0 + sy), (0.5 * sx, y0 + sy), (0.5 * sx, y0), stroke: (paint: c.blue, thickness: 1.2pt))
  line(((xx - 0.5) * sx, y0), ((xx - 0.5) * sx, y0 + sy * 0.97), ((xx + 0.5) * sx, y0 + sy * 0.97), ((xx + 0.5) * sx, y0), stroke: (paint: c.orange, thickness: 1.0pt, dash: "dashed"))
  content((-0.5 * sx, y0 - 0.06), anchor: "north", lab(size: 8pt, fill: c.blue)[$-a \/ 2$])
  content((0.5 * sx, y0 - 0.06), anchor: "north", lab(size: 8pt, fill: c.blue)[$a \/ 2$])
  content(((xx + 0.5) * sx + 0.05, y0 + 0.6 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$r(x - x')$])
  content((-0.5 * sx - 0.05, y0 + 0.6 * sy), anchor: "east", lab(size: 8pt, fill: c.blue)[$r(x')$])
  line((0, y0 - 0.05), (0, y0 + 0.05), stroke: st)
  // 下
  let sy2 = 0.9
  line((-1.25 * sx, 0), (1.5 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.1), (0, 1.25 * sy2), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.53 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 1.28 * sy2), anchor: "south", lab(size: 8pt, fill: c.sub)[$(r * r)(x)$])
  line((-1 * sx, 0), (0, sy2), (1 * sx, 0), stroke: (paint: c.blue, thickness: 1.2pt))
  content((-0.08, sy2 + 0.03), anchor: "south-east", lab(size: 8pt, fill: c.sub)[$a$])
  content((-1 * sx, -0.06), anchor: "north", lab(size: 8pt, fill: c.sub)[$-a$])
  content((1 * sx, -0.06), anchor: "north", lab(size: 8pt, fill: c.sub)[$a$])
  circle((xx * sx, (1 - xx) * sy2), radius: 0.06, fill: c.orange, stroke: none)
  line((xx * sx, 0), (xx * sx, (1 - xx) * sy2), stroke: (paint: c.orange, thickness: 0.5pt, dash: "dotted"))
  content((xx * sx, -0.06), anchor: "north", lab(size: 8pt, fill: c.orange)[$x$])
})

// 図9.2：g_1（青）を g_1 で畳み込むと g_√2（橙の破線）になる
#let gs9(x, s) = calc.exp(-x * x / (2 * s * s)) / (s * calc.sqrt(2 * calc.pi))
#let fig92 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.85
  let sy = 5.0
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-4.3 * sx, 0), (4.6 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.1), (0, 0.5 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4.65 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  for k in (-4, -2, 2, 4) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  fplot(x => gs9(x, 1), -4.2, 4.2, sx: sx, sy: sy, n: 200, stroke: (paint: c.blue, thickness: 1.1pt))
  fplot(x => gs9(x, calc.sqrt(2)), -4.2, 4.2, sx: sx, sy: sy, n: 200, stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
  content((1.1 * sx, 0.33 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$g_1$])
  content((2.0 * sx, 0.14 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$g_1 * g_1 = g_(sqrt(2))$])
})

#opener(no: 9, title: [畳み込み], subtitle: [点の応答を、入力の各点について重ね合わせる])

#goals(time: [80〜100分],
  [点の入力への応答を重ね合わせる計算として#strong[畳み込み]を定義し、簡単な関数の畳み込みを計算できる],
  [#strong[畳み込み定理]（畳み込みのフーリエ変換は、フーリエ変換の積）を導き、使える],
  [ぼやけを重ねると幅の2乗が足されることを、ガウス関数で示せる],
)

#prereq[第5〜8節（フーリエ変換とその性質、ガウス関数の変換、デルタ関数）、第5巻第6節（累次積分）、第1巻第6節（置換積分）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

望遠鏡で遠くの星を見ると、星は本当は点なのに、像は小さくぼやけた円になります。どんな装置も、1点から来た光を、決まった形に少し広げてしまうからです。

星が2つ並んでいれば、像は2つのぼやけの和です。広がった天体なら、天体の各点のぼやけを、明るさの重みをつけて全部足したものが像になります。

この「点の入力への応答を、入力の各点について重ね合わせる」計算を、畳み込みと呼びます。ぼやけた像から、もとの形を推し量るには、畳み込みがどんな操作なのかを知る必要があります。

この節では、畳み込みのフーリエ変換が、変換どうしのただのかけ算になることを示します。ぼやけは、波数ごとに決まった数をかける操作だったのです。

同じ考え方は、時間の世界では、力に対する振動子の応答（第11節）になります。

#recall(src: [第5〜8節、第5巻第6節、第1巻第6節])[
  - デルタ関数（第8節）：$integral f(x') delta(x - x') dif x' = f(x)$ です（$delta$ は偶関数なので、$delta(x - x') = delta(x' - x)$）。どんな関数も各点$x'$に細い山を並べたものとみなせます。それぞれの山にかける重みは$f(x')$です。
  - フーリエ変換と性質（第5〜7節）：$tilde(f)(k) = integral f upright(e)^(-ii k x) dif x$ です。$f(x - x_0)$ の変換は $upright(e)^(-ii k x_0) tilde(f)(k)$ です。面積1のガウス関数 $g_sigma$ の変換は $upright(e)^(-sigma^2 k^2 \/ 2)$、幅 $a$ の四角い山（$|x| < a \/ 2$ で1）の変換は $2 sin(k a \/ 2) \/ k$ です。
  - 累次積分（第5巻第6節）：$x$ と $y$ の両方について積分するとき、被積分関数がなめらかなら、どちらの変数を先に積分しても同じ値になります。範囲が無限大まであるときも、被積分関数の大きさの重積分が有限なら入れかえてよいことが知られています（この巻では証明しません）。
  - 置換積分（第1巻第6節）：置換すると、$dif x$ も積分区間も書き直します。
]

#part[点の応答を重ね合わせる]

#step(1, [ぼやけの重ね合わせ])[
  ある装置が、位置 $x'$ にある強さ1の点の入力を、$h(x - x')$ という形にぼかして出力するとします。点の位置が変わっても、ぼやけの形は同じで、位置だけがずれる、という装置です。

  さらに、入力を足せば出力も足され、入力を何倍かすれば出力も何倍かになる（線形な装置）とします。

  入力 $f(x)$ は、デルタ関数を使って、各点 $x'$ にある強さ $f(x') dif x'$ の点の入力の重ね合わせ
  $ f(x) = integral_(-infinity)^infinity f(x') delta(x - x') dif x' $
  と書けます。それぞれの点の入力が $f(x') h(x - x') dif x'$ に変わり、線形なので、出力はその和
  $ g(x) = integral_(-infinity)^infinity f(x') h(x - x') dif x' $
  です。
]

#definition(title: [定義　畳み込み])[
  2つの関数 $f$ と $h$ から
  $ (f * h)(x) = integral_(-infinity)^infinity f(x') h(x - x') dif x' $
  を作ることを、#strong[畳み込み]（convolution）と呼びます。
]

#readeq[
  - #strong[意味]：位置 $x$ での出力は、まわりの入力 $f(x')$ を、重み $h(x - x')$ で足し合わせたものです。$h$ が幅のある山なら、$x$ のまわりの $f$ の重みつきの平均になり、$f$ の細かい形がならされます。
  - #strong[入れかえ]：$u = x - x'$ と置換すると、$(f * h)(x) = integral h(u) f(x - u) dif u = (h * f)(x)$ です。畳み込みは、順番を入れかえても同じです。
  - #strong[単位]：$(f * h)$ の単位は、$f$ の単位と $h$ の単位と $x$ の単位の積です。
  - #strong[確かめ]：$h = delta$（ぼやけのない装置）なら、$(f * delta)(x) = integral f(x') delta(x - x') dif x' = f(x)$ で、入力がそのまま出てきます。
]

#step(2, [四角い山どうしの畳み込み])[
  幅 $a$ の四角い山 $r(x)$（$|x| < a \/ 2$ で1、ほかで0）どうしの畳み込みを計算します。
  $ (r * r)(x) = integral_(-infinity)^infinity r(x') r(x - x') dif x' $
  $x'$ の関数として見ると、$r(x')$ は区間 $-a \/ 2 < x' < a \/ 2$ で1です。$r(x - x')$ は、$|x - x'| < a \/ 2$ のとき、つまり区間 $x - a \/ 2 < x' < x + a \/ 2$ で1です。

  被積分関数は、2つの区間が重なったところでだけ1で、ほかでは0なので、積分は重なりの長さです（図9.1の上）。
  - $0 <= x < a$ なら、重なりは $x - a \/ 2 < x' < a \/ 2$ で、長さは $a - x$ です。
  - $-a < x < 0$ なら、重なりは $-a \/ 2 < x' < x + a \/ 2$ で、長さは $a + x$ です。
  - $|x| >= a$ なら、重なりはなく、0です。
  まとめると、$|x| < a$ で $(r * r)(x) = a - |x|$、ほかで0の三角形の山です（図9.1の下）。角のある四角い山が、ならされて、なだらかな三角形になりました。
]

#zu("9.1", fig91, [上：$r(x')$（青）と、$x' = 0$ について折り返して $x$ だけ右へずらした $r(x - x')$（橙の破線、$x = 0.4 a$ の場合）。重なり（灰色）の長さ $a - x$ が、畳み込みの値。下：$x$ を動かして得られる三角形の山 $(r * r)(x) = a - |x|$。])

#part[畳み込み定理]

#step(3, [畳み込みのフーリエ変換])[
  $f * h$ のフーリエ変換は
  $ integral_(-infinity)^infinity upright(e)^(-ii k x) [integral_(-infinity)^infinity f(x') h(x - x') dif x'] dif x $
  です。$integral |f| dif x$ と $integral |h| dif x$ が有限なら、被積分関数の大きさの重積分も（先に $x$ で積分すると $integral |f| dif x' times integral |h| dif x$ なので）有限で、積分の順番を入れかえられます。先に $x$ で積分すると
  $ integral_(-infinity)^infinity f(x') [integral_(-infinity)^infinity h(x - x') upright(e)^(-ii k x) dif x] dif x' $
  です。中の積分は、$h$ を $x'$ だけずらした関数の変換なので、$upright(e)^(-ii k x') tilde(h)(k)$ です。$tilde(h)(k)$ は $x'$ を含まないので外に出せて
  $ tilde(h)(k) integral_(-infinity)^infinity f(x') upright(e)^(-ii k x') dif x' = tilde(f)(k) tilde(h)(k) $
  です。
]

#theorem(title: [定理　畳み込み定理])[
  $integral |f| dif x$ と $integral |h| dif x$ が有限なら、畳み込みのフーリエ変換は、フーリエ変換の積です。
  $ f * h quad "の変換は" quad tilde(f)(k) tilde(h)(k) $
  これを#strong[畳み込み定理]（convolution theorem）と呼びます。逆に、積 $f h$ の変換は、$(1 \/ 2 pi)(tilde(f) * tilde(h))$ です（ステップ4）。
]

#readeq[
  - #strong[意味]：ぼかす操作は、波数 $k$ の成分ごとに、数 $tilde(h)(k)$ をかける操作です。ぼやけの山 $h$ が幅 $w$ なら、$tilde(h)(k)$ は $|k|$ が $1 \/ w$ くらいをこえると小さくなるので（幅の反比例関係）、波長の短い（細かい）成分ほど弱められます。
  - #strong[確かめ]：$h = delta$ なら $tilde(h) = 1$ で、どの成分も変わりません。$k = 0$ では、$tilde(f)(0) tilde(h)(0)$ が畳み込みの面積で、$integral (f * h) dif x = (integral f dif x)(integral h dif x)$ です。
]

#example("read-18",title: [三角形の山の変換を、畳み込みで求める])[
  ステップ2の $r * r$ は、$|x| < a$ で $a - |x|$ の三角形の山でした。$r$ の変換は $2 sin(k a \/ 2) \/ k$ なので、畳み込み定理から、三角形の山の変換は
  $ ((2 sin (k a \/ 2)) / k)^2 = (4 sin^2 (k a \/ 2)) / k^2 $
  です。第5節確認問題5.1 では、$|x| < a$ で $1 - |x| \/ a$ の三角形の山の変換を、積分して $4 sin^2 (k a \/ 2) \/ (a k^2)$ と求めました。

  $a - |x|$ はその $a$ 倍なので、変換も $a$ 倍で、一致します。積分をしないで、変換が求まりました。
]

#step(4, [積の変換は、変換の畳み込み])[
  逆に、積 $f(x) h(x)$ の変換を考えます。$f$ を逆変換の式で $f(x) = integral tilde(f)(q) upright(e)^(ii q x) dif q \/ 2 pi$ と書いて、積分の順番を入れかえると
  $ integral_(-infinity)^infinity f(x) h(x) upright(e)^(-ii k x) dif x &= integral_(-infinity)^infinity tilde(f)(q) [integral_(-infinity)^infinity h(x) upright(e)^(-ii (k - q) x) dif x] (dif q) / (2 pi) \
    &= 1 / (2 pi) integral_(-infinity)^infinity tilde(f)(q) tilde(h)(k - q) dif q $
  です。中の積分は、$h$ の変換を $k - q$ で読んだ値です。右辺は、$tilde(f)$ と $tilde(h)$ の畳み込みを $2 pi$ で割ったものです。

  $x$ の世界の畳み込みは $k$ の世界の積に、$x$ の世界の積は $k$ の世界の畳み込みになります。
]

#part[ぼやけを重ねると]

#step(5, [ガウス関数どうしの畳み込み])[
  幅 $sigma_1$ と $sigma_2$ の、面積1のガウス関数を畳み込みます。畳み込み定理から、変換は
  $ upright(e)^(-sigma_1^2 k^2 \/ 2) upright(e)^(-sigma_2^2 k^2 \/ 2) = upright(e)^(-(sigma_1^2 + sigma_2^2) k^2 \/ 2) $
  です。これは、幅 $sigma = sqrt(sigma_1^2 + sigma_2^2)$ の、面積1のガウス関数の変換です。逆変換は1つに決まるので
  $ g_(sigma_1) * g_(sigma_2) = g_sigma, quad sigma^2 = sigma_1^2 + sigma_2^2 $
  です（図9.2）。ガウス関数のぼやけを2回重ねると、幅の2乗が足されます。レンズでぼやけた像を、さらにぼやける検出器で受けると、全体のぼやけの幅は、この式で決まります。
]

#zu("9.2", fig92, [面積1のガウス関数 $g_1$（青）と、それを $g_1$ で畳み込んだ $g_(sqrt(2))$（橙の破線）。ぼやけを重ねると、幅は $sqrt(1^2 + 1^2) = sqrt(2)$ 倍になる。])

#misread[
  「ぼやけを2回重ねると、幅は $sigma_1 + sigma_2$ になる」は、ガウス関数では誤りです。幅の2乗が足されて $sqrt(sigma_1^2 + sigma_2^2)$ になり、$sigma_1 + sigma_2$ より小さくなります。

  たとえば、$sigma_1 = 3$~μm と $sigma_2 = 4$~μm を重ねると、幅は $7$~μm ではなく $5$~μm です。
]

#stuck[
  #qa(
    [畳み込みの積分の区間が、うまく決められません。],
    [$x$ を1つ決めて、$x'$ の関数として、$f(x')$ と $h(x - x')$ のグラフを並べてかきます。$h(x - x')$ は、$h(x')$ のグラフを $x' = 0$ について左右に折り返し、$x$ だけ右へずらしたものです。2つのグラフがどちらも0でない区間が、積分の区間です。$x$ を動かすと区間の形が変わるので、ステップ2のように場合分けします。],
  )
]

#summary[畳み込み $(f * h)(x) = integral f(x') h(x - x') dif x'$ は、点の応答の重ね合わせで、変換は $tilde(f) tilde(h)$ です。ガウス関数のぼやけを重ねると、幅の2乗が足されます。]

#exercise("E9-0", [二重に写る像],kind:[例題])[
点を写すと $r(x)=(3 delta(x)+delta(x-d)) \/ 4$ になる装置で、形 $f(x)$ を写します。$d>0$ です。像 $g=f*r$ を積分記号を使わずに書きましょう。面積1の山を写すと、像の面積はいくつになりますか。
]

#part[確認問題]

#exercise("s9.1", [9.1])[
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$|x| < 1$ で1、ほかで0の関数 $r$ について、$r * r$ を求めなさい。],
    [(2)　一般に、$integral (f * h) dif x = (integral f dif x)(integral h dif x)$ を、積分の順番を入れかえて示しなさい。(1) の結果で確かめなさい。],
  )
]

#exercise("s9.2", [9.2])[
  $e(x) = theta(x) upright(e)^(-x)$（$x > 0$ で $upright(e)^(-x)$、$x < 0$ で0）とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$e * e$ を、定義の積分で求めなさい。],
    [(2)　$e$ の変換は $1 \/ (1 + ii k)$ です。畳み込み定理から $e * e$ の変換を書き、第6節の $x f(x)$ の性質で求めた $x e(x)$ の変換と一致することを確かめなさい。],
  )
]

#exercise("s9.3", [9.3])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　ガウス関数のぼやけを重ねると幅の2乗が足されることを、畳み込み定理で示しなさい。レンズによるぼやけが幅 0.30 mm、検出器によるぼやけが幅 0.40 mm のガウス関数のとき、全体のぼやけの幅を求めなさい。],
    [(2)　幅 $a$ のすき間を動かして明るさを測ると、測った値は、平均の明るさからのずれ $f(x)$ の、すき間の中での平均 $(f * r)(x) \/ a$ になります（$r$ は $|x| < a \/ 2$ で1、ほかで0。$a > 0$）。$f(x) = cos k_0 x$ のとき、測った値を求め、波長がすき間の幅 $a$ に等しい模様は、まったく見えなくなることを確かめなさい。],
  )
]

#exercise("s9.4", [9.4])[
  $upright(e)^(-x^2 \/ 2) cos k_0 x$ のフーリエ変換を、次の2つの方法で求め、一致することを確かめなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$cos k_0 x$ をオイラーの公式で書き、$upright(e)^(ii k_0 x)$ をかけると変換がずれる性質を使う。],
    [(2)　$cos k_0 x$ の変換が $pi [delta(k - k_0) + delta(k + k_0)]$ であることと、積の変換が変換の畳み込みになること（ステップ4）を使う。],
  )
]

#deepdive[
  ガウス関数の畳み込みで幅の2乗が足されることは、確率では、独立な誤差を足すと、ばらつきの2乗が足されるという性質にあたり、たくさん足すとガウス分布に近づく中心極限定理（第34巻第7節「中心極限定理」）につながります。

  熱が広がる拡散でも、広がりの2乗が時間に比例して増えます（第26巻第3節「無限に長い棒の拡散」）。

  光の回折では、すき間の形のフーリエ変換が明暗の模様を決め、模様どうしの重なり方に畳み込み定理が現れます（第24巻第5節「回折」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([畳み込みを点の応答の重ね合わせとして定義し、計算できる], [ステップ1・2、畳み込みの定義、式を読む、図9.1、手が止まりやすいところ、確認問題9.1・9.2]),
  ([畳み込み定理を導き、使える], [ステップ3・4、定理「畳み込み定理」、式を読む、#study-ref("read-18")[解説例「三角形の山の変換を、畳み込みで求める」]、確認問題9.2〜9.4]),
  ([ぼやけを重ねると幅の2乗が足されることを、ガウス関数で示せる], [ステップ5、図9.2、よくある誤解、確認問題9.3]),
)

#nextsec([第10節　時間と振動数])[
  ここまでは、主に位置 $x$ の関数を、波数 $k$ の成分に分けてきました。次の節では、時刻 $t$ の関数を、角振動数 $omega$ の成分に分けます。

  振動の複素表示 $upright(e)^(-ii omega t)$ に合わせて、指数の符号を逆にしたフーリエ変換を使い、音や光の「スペクトル」を考えます。
]
]
