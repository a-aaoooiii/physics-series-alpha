#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図7.1：区間 [−1/2, 1/2] の一様分布をN個足した和を、標準偏差 √(N/12)で割ってそろえた確率密度（N = 1, 2, 3）と、
// 平均0・標準偏差1のガウス分布（灰色の破線）。
#let u1(s) = if calc.abs(s) <= 0.5 { 1.0 } else { 0.0 }
#let u2(s) = calc.max(1 - calc.abs(s), 0)
#let u3(s) = {
  let a = calc.abs(s)
  if a <= 0.5 { 0.75 - s * s } else if a <= 1.5 { (1.5 - a) * (1.5 - a) / 2 } else { 0.0 }
}
#let fig71 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.0
  let sy = 6.0
  line((-3.4 * sx, 0), (3.6 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  line((0, 0), (0, 0.52 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((3.62 * sx, 0), anchor: "west", lab(size: 8pt)[$z$])
  for zv in (-3, -2, -1, 1, 2, 3) {
    line((zv * sx, 0), (zv * sx, -0.08), stroke: 0.5pt + c.sub)
    content((zv * sx, -0.12), anchor: "north", lab(size: 8pt)[#zv])
  }
  fplot(z => calc.exp(-z * z / 2) / calc.sqrt(2 * calc.pi), -3.3, 3.3, sx: sx, sy: sy, n: 120, stroke: (paint: c.sub, thickness: 1.0pt, dash: "dashed"))
  let s1 = calc.sqrt(1 / 12)
  let s2 = calc.sqrt(2 / 12)
  let s3 = calc.sqrt(3 / 12)
  // N = 1（箱の形。縦の辺も描く）
  let zb = 0.5 / s1
  line((-3.3 * sx, 0), (-zb * sx, 0), (-zb * sx, s1 * sy), (zb * sx, s1 * sy), (zb * sx, 0), (3.3 * sx, 0), stroke: 1.1pt + c.green)
  fplot(z => s2 * u2(s2 * z), -3.3, 3.3, sx: sx, sy: sy, n: 140, stroke: (paint: c.orange, thickness: 1.1pt, dash: "dash-dotted"))
  fplot(z => s3 * u3(s3 * z), -3.3, 3.3, sx: sx, sy: sy, n: 140, stroke: 1.3pt + c.blue)
  content((1.85 * sx, 0.32 * sy), anchor: "west", lab(size: 8pt, fill: c.green)[$N = 1$])
  content((1.85 * sx, 0.25 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$N = 2$])
  content((1.85 * sx, 0.18 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$N = 3$])
  content((-3.3 * sx, 0.32 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[ガウス分布])
})

// 図7.2：半値半幅がどちらも1のローレンツ型の分布（橙）とガウス分布（青）。ローレンツ型は裾がずっと重い。
#let fig72 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.62
  let sy = 7.0
  let sg = 1 / calc.sqrt(2 * calc.ln(2))
  line((-5.6 * sx, 0), (5.9 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((5.95 * sx, 0), anchor: "west", lab(size: 8pt)[$x$])
  for xv in (-4, -2, 2, 4) {
    line((xv * sx, 0), (xv * sx, -0.08), stroke: 0.5pt + c.sub)
    content((xv * sx, -0.12), anchor: "north", lab(size: 8pt)[#xv])
  }
  content((0, -0.12), anchor: "north", lab(size: 8pt)[0])
  fplot(x => calc.exp(-x * x / (2 * sg * sg)) / (sg * calc.sqrt(2 * calc.pi)), -5.5, 5.5, sx: sx, sy: sy, n: 160, stroke: 1.3pt + c.blue)
  fplot(x => 1 / (calc.pi * (1 + x * x)), -5.5, 5.5, sx: sx, sy: sy, n: 160, stroke: (paint: c.orange, thickness: 1.3pt, dash: "dashed"))
  content((1.1 * sx, 0.44 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[ガウス分布])
  content((2.6 * sx, 0.1 * sy), anchor: "south-west", lab(size: 8pt, fill: c.orange)[ローレンツ型（裾が重い）])
})

#opener(no: 7, title: [中心極限定理], subtitle: [和の分布がガウス分布に近づく条件を調べる])

#goals(time: [80〜100~分],
  [#strong[特性関数]を定義し、独立な確率変数の和の特性関数が積になることを使える],
  [互いに独立で同じ分布に従い、分散が正で有限なら、標準化した和がガウス分布に近づくこと（#strong[中心極限定理]）を、特性関数から導ける],
  [2乗の期待値が発散するローレンツ型の分布では、和や平均がガウス分布に近づかないことを確かめられる],
)

#prereq[第3・5・6節（独立な和の期待値と分散、ポアソン分布、ガウス分布）、第2巻第2・3・5節（指数関数、逆正接、テイラー級数）、第25巻第5節（複素指数関数）、第10巻第5・7・9節（フーリエ変換、ガウス関数の変換、畳み込み）、第3巻第10節（共鳴の幅）。下の「思い出そう」で確認します。]

#part[なぜこれが必要？]

第6節では、二項分布で$N$が大きいとガウス分布で近似できることを見ました。二項分布の回数は、0か1をとる確率変数の和でした（第4節）。

では、0か1ではない、もっと別の分布の確率変数を足した場合にはどうなるでしょうか。測定値は、たくさんの小さな、互いに独立な乱れの和だと考えられ、実際によくガウス分布に従います。

この節では、そのわけを示し、それが成り立たない場合も調べます。

#recall(src: [第3・5・6節、第2巻第2・3・5節、第25巻第5節、第10巻第5・7・9節、第3巻第10節])[
  - 第5節のポアソン分布は$P(n)=ee^(-lambda) lambda^n slash n!$です。
  - 第2巻第3・5節より、逆正接の導関数は$1 slash (1+x^2)$で、$sin x=x-x^3 slash 6+dots.c$です。
  - 独立な確率変数（第3節）：$X$と$Y$が独立なら、$X$の関数と$Y$の関数の積の期待値は、それぞれの期待値の積です（$chevron.l X Y chevron.r = chevron.l X chevron.r chevron.l Y chevron.r$と同じ計算）。
  - 指数関数（第2巻第2節、第25巻第5節）：$x$が定数なら$(1 + x slash N)^N -> upright(e)^x$です。$upright(e)^z = sum_(n = 0)^infinity z^n slash n!$は、$z$が複素数でも成り立ちます。
  - フーリエ変換（第10巻第5節）：$tilde(f)(k) = integral f(x) upright(e)^(-ii k x) dif x$、$f(x) = integral tilde(f)(k) upright(e)^(ii k x) dif k slash (2 pi)$です。変換から、もとの関数はただ1つに決まります。
  - ガウス関数の変換（第10巻第7節）：$upright(e)^(-x^2 slash (2 sigma^2))$の変換は$sigma sqrt(2 pi) upright(e)^(-sigma^2 k^2 slash 2)$です。
  - 畳み込み（第10巻第9節）：$(f * h)(x) = integral f(x') h(x - x') dif x'$の変換は、$tilde(f)(k) tilde(h)(k)$です。
  - 共鳴の幅（第3巻第10節）：仕事率の平均$P_"max" slash (1 + ((omega_0^2 - omega^2) slash (gamma omega))^2)$は、$omega_0$の近くでは$1 slash (1 + (2 (omega - omega_0) slash gamma)^2)$の形で、半分の高さでの幅は$gamma$です。
]

#part[特性関数]

#step(1, [確率密度関数を、波に分ける])[
  確率変数$X$について、$upright(e)^(ii k X)$の期待値を考えます。
  $ chevron.l upright(e)^(ii k X) chevron.r = integral_(-infinity)^infinity p(x) upright(e)^(ii k x) dif x $
  です。これは、確率密度関数$p$のフーリエ変換$tilde(p)(k)$で、$k$を$-k$に置き換えたもの$tilde(p)(-k)$です（指数の符号が、フーリエ変換の約束と逆です）。

  $abs(upright(e)^(ii k x)) = 1$なので、どんな分布でも積分は有限で、$k = 0$では$chevron.l 1 chevron.r = 1$です。逆変換の式で$k$を$-k$に置き換えた$p(x) = integral phi(k) upright(e)^(-ii k x) dif k slash (2 pi)$で、$p(x)$はこの関数からただ1つに決まります。

  整数の値だけをとる確率変数では、$phi(k) = sum_n P(n) upright(e)^(ii k n)$が周期$2 pi$のフーリエ級数なので、$P(n)$はその係数としてただ1つに決まります。
]

#definition(title: [定義　特性関数])[
  確率変数$X$について
  $ phi(k) = chevron.l upright(e)^(ii k X) chevron.r $
  を、$X$の#strong[特性関数]（characteristic function）と呼びます。

  連続な確率変数では、確率密度関数のフーリエ変換で$k$を$-k$に置き換えたものです。
]

#step(2, [展開すると、期待値と分散が出てくる])[
  $upright(e)^(ii k X) = 1 + ii k X - k^2 X^2 slash 2 + dots.c$の期待値をとると、$chevron.l X chevron.r$と$chevron.l X^2 chevron.r$が有限なら
  $ phi(k) = 1 + ii k chevron.l X chevron.r - k^2 / 2 chevron.l X^2 chevron.r + (k^2 "より速く0に近づく項") $
  です。特に、平均が0、分散が$sigma^2$なら、$k$が小さいところで$phi(k) approx 1 - sigma^2 k^2 slash 2$です。

  ガウス分布（平均$mu$、分散$sigma^2$）では、$y = x - mu$とおいてガウス関数の変換を使うと（中心を移したガウス関数は偶関数なので、$k$の符号を変えても変換の値は同じです）
  $ phi(k) = upright(e)^(ii k mu) dot 1 / sqrt(2 pi sigma^2) dot sigma sqrt(2 pi) upright(e)^(-sigma^2 k^2 slash 2) = upright(e)^(ii k mu - sigma^2 k^2 slash 2) $
  です。
]

#step(3, [独立な和は、特性関数の積])[
  $X$と$Y$が独立なら、和の特性関数は
  $ phi_(X + Y)(k) = chevron.l upright(e)^(ii k X) upright(e)^(ii k Y) chevron.r = chevron.l upright(e)^(ii k X) chevron.r chevron.l upright(e)^(ii k Y) chevron.r = phi_X (k) phi_Y (k) $
  です。和の確率密度関数は、2つの確率密度関数の畳み込み$integral p_X (x) p_Y (s - x) dif x$です（$X = x$のとき、和が$s$になるには$Y = s - x$）。

  特性関数が積になるのは、畳み込み定理と同じことです。

  例えば、独立な2つのガウス分布の和の特性関数は$upright(e)^(ii k (mu_1 + mu_2) - (sigma_1^2 + sigma_2^2) k^2 slash 2)$で、和もまたガウス分布です。
]

#part[中心極限定理]

#step(4, [たくさん足して、そろえる])[
  互いに独立で、同じ分布（平均$mu$、分散$sigma^2$で$0<sigma^2<infinity$）の確率変数$X_1, dots, X_N$の和を$S_N$とします。和の平均$N mu$を引いて、標準偏差$sigma sqrt(N)$で割った
  $ Z_N = (S_N - N mu) / (sigma sqrt(N)) = 1 / sqrt(N) sum_(i = 1)^N Y_i, quad Y_i = (X_i - mu) / sigma $
  を考えます。このように平均を引いて標準偏差で割る操作を標準化と呼びます。$Y_i$は平均0、分散1です。$upright(e)^(ii k Z_N)$は$upright(e)^(ii (k slash sqrt(N)) Y_i)$の積なので、ステップ3から、$Z_N$の特性関数は$phi_Y (k slash sqrt(N))$の$N$乗です。ステップ2から
  $ phi_(Z_N)(k) = [phi_Y (k / sqrt(N))]^N = [1 - k^2 / (2 N) + (1 slash N "より速く0に近づく項")]^N $
  です。かっこの中を$1 + x_N slash N$と書くと、残りの項は$N$~倍しても0に近づくので、$x_N -> -k^2 slash 2$です。第2巻第2節の極限$(1 + x slash N)^N -> upright(e)^x$は、$x$に近づく$x_N$でも成り立つ（$N ln(1 + x_N slash N) -> x$）ので、$N -> infinity$で$upright(e)^(-k^2 slash 2)$に近づきます。これは、平均0、分散1のガウス分布の特性関数です。
]

#theorem(title: [中心極限定理])[
  $X_1, dots, X_N$が互いに独立で同じ分布に従い、平均が$mu$で#strong[分散が$0<sigma^2<infinity$]なら、$N$を大きくすると、$Z_N$の分布は平均0、分散1のガウス分布に近づき、和$S_N$の分布は平均$N mu$、分散$N sigma^2$のガウス分布で近似できます。

  これを、#strong[中心極限定理]（central limit theorem）と呼びます。
]

#readeq[
  - #strong[もとの形を忘れる]：標準化した和の分布は、もとの分布の形によらず同じ極限に近づきます。図7.1では、箱の形の一様分布でも、3~個足すとガウス分布に近くなっています。
  - #strong[導き方の範囲]：示したのは、$Z_N$の特性関数がガウス分布の特性関数に近づくことです。区間に入る確率も近づくことは、この巻では認めて使います。
]

#zu("7.1", fig71, [区間$[-1 slash 2, 1 slash 2]$の一様分布を$N$~個足した和を、平均0・標準偏差1にそろえた確率密度。$N = 3$で、すでにガウス分布（灰色の破線）に近い。])

#part[ガウス分布に近づかない例]

#step(5, [2乗の期待値が発散するローレンツ型の分布])[
  共鳴の山と同じ形の確率密度関数
  $ p(x) = frac(b,pi (x^2+b^2)) quad (b > 0) $
  を考えます。これを、ローレンツ型の分布（Lorentzian distribution）と呼びます。

  数学ではコーシー分布（Cauchy distribution）と呼ばれます。最大の半分になる$x$は$plus.minus b$です。

  $x^2 p(x)$は$x -> plus.minus infinity$で$b slash pi$に近づくので、$chevron.l X^2 chevron.r$の積分は発散します。さらに$abs(x) p(x)$の積分も発散するため、平均は存在せず、分散も定義できません（図7.2）。

  特性関数は$phi(k) = upright(e)^(-b abs(k))$です。逆向きに確かめると
  $ integral_(-infinity)^infinity upright(e)^(-b abs(k)) upright(e)^(-ii k x) (dif k) / (2 pi) = 1 / (2 pi) (1 / (b + ii x) + 1 / (b - ii x)) = frac(b,pi (x^2+b^2)) $
  で、たしかに$p(x)$に戻ります（$k > 0$と$k < 0$に分けて積分しました）。

  $N$~個の独立な和の特性関数は$upright(e)^(-N b abs(k))$で、$b$を$N b$に置き換えたローレンツ型です。和を$N$で割った平均の特性関数は、$k$を$k slash N$に置き換えて$upright(e)^(-b abs(k))$で、もとの分布と同じです。

  いくつ平均しても、分布は狭まらず、ガウス分布にもなりません。
]

#zu("7.2", fig72, [最大の半分になる幅をそろえた、ローレンツ型の分布（橙の破線）とガウス分布（青）。ローレンツ型は、山から離れたところで、ずっとゆっくり0に近づく。])

#stuck[
  #qa(
    [ローレンツ型の特性関数$upright(e)^(-b abs(k))$は、なぜステップ2の形にならないのですか。],
    [$k = 0$でとがっていて、$k$について1次の$-b abs(k)$で減るからです。$k^2$の項から始まるステップ2の展開には、分散が有限であることが必要でした。],
  )
  #qa(
    [同じ分布でなくても、中心極限定理は成り立ちますか。],
    [異なる分布でも、条件を追加すれば成り立つ場合があります。各項の分散が有限というだけでは十分ではありません。この巻では、同じ分布の場合だけを扱います。],
  )
]

#misread[
  「何でもたくさん足せば、ガウス分布になる」は誤りです。この節の定理は、互いに独立で同じ分布に従い、分散が正で有限のときに使えます。

  独立で同じローレンツ型の分布に従う場合は、和も平均もローレンツ型のままです。
]

#summary[特性関数$phi(k) = chevron.l upright(e)^(ii k X) chevron.r$は、独立な和では積になります。\ 互いに独立で同じ分布に従い、分散が正で有限なら、標準化した和の分布は標準ガウス分布に近づきます。]

#part[確認問題]

#exercise("s7.1", [7.1])[
  $X$が区間$[-a, a]$で一様に分布するとします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　特性関数が$phi(k) = sin (k a) slash (k a)$であることを示しなさい。],
    [(2)　$phi(k)$を$k$の2次まで展開し、分散が$a^2 slash 3$であることを確かめなさい。],
    [(3)　この分布に従う独立な$N$~個の和を標準化した$Z_N$（ステップ4）の特性関数を書き、$N -> infinity$で$upright(e)^(-k^2 slash 2)$に近づくことを確かめなさい。],
  )
]

#exercise("s7.2", [7.2])[
  平均$lambda$のポアソン分布$P(n) = lambda^n upright(e)^(-lambda) slash n!$（第5節）を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　特性関数が$phi(k) = exp(lambda (upright(e)^(ii k) - 1))$であることを示しなさい。],
    [(2)　平均$lambda_1$と$lambda_2$の独立なポアソン分布の和は、平均$lambda_1 + lambda_2$のポアソン分布であることを示しなさい。],
  )
]

#exercise("s7.3", [7.3])[
  ローレンツ型の分布$p(x) = (1 slash pi) b slash (x^2 + b^2)$について答えなさい。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$integral_(-L)^L x^2 p(x) dif x$を求め、$L -> infinity$で限りなく大きくなることを確かめなさい。],
    [(2)　この分布に従う測定値を$N$~個平均した値が、区間$[-b, b]$に入る確率を、特性関数を使って求めなさい。],
  )
]

#deepdive[
  中心極限定理は、乱数を使って積分を求める方法の誤差の見積もりにも使われます（第63巻第10節「モンテカルロ積分」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([特性関数を定義し、独立な和で積になることを使える], [ステップ1〜3、定義、第5節ステップ1、確認問題7.1・7.2]),
  ([中心極限定理を、特性関数から導ける], [ステップ4、定理、式を読む、図7.1、確認問題7.1(3)]),
  ([ローレンツ型の分布が、ガウス分布に近づかないことを確かめられる], [ステップ5、図7.2、第2巻第3節、確認問題7.3]),
)

#nextsec([第8節　ランダムウォーク])[
  でたらめに歩く粒子の位置の分布を求め、拡散方程式と結びつけます。
]
]
