#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：y = x（灰の点線）と y = d tanh(xd/σ²)。d = 0.7σ（橙の破線）と d = 1.5σ（青の実線）。長さは σ が単位。
#let fig-k06a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.25
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-2.3 * s, 0), (2.35 * s, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.95 * s), (0, 2.05 * s), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.4 * s, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 2.1 * s), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  line((-1.85 * s, -1.85 * s), (1.85 * s, 1.85 * s), stroke: (paint: c.ink, thickness: 0.8pt, dash: "dotted"))
  let t(d) = x => d * calc.tanh(x * d)
  fplot(t(0.7), -2.2, 2.2, sx: s, sy: s, stroke: (paint: c.orange, thickness: 1.3pt, dash: "dashed"))
  fplot(t(1.5), -2.2, 2.2, sx: s, sy: s, stroke: (paint: c.blue, thickness: 1.4pt))
  let x0 = 1.5
  for _ in range(40) { x0 = 1.5 * calc.tanh(1.5 * x0) }
  circle((0, 0), radius: 0.07, fill: c.ink, stroke: none)
  for q in (x0, -x0) {
    circle((q * s, q * s), radius: 0.07, fill: c.blue, stroke: none)
    line((q * s, 0), (q * s, q * s), stroke: (paint: c.blue, thickness: 0.6pt, dash: "dotted"))
  }
  content((x0 * s, -0.1), anchor: "north", lab(size: 8pt, fill: c.blue)[$x_0$])
  content((-x0 * s, 0.1), anchor: "south", lab(size: 8pt, fill: c.blue)[$-x_0$])
  content((1.88 * s, 1.88 * s), anchor: "south", lab(size: 8pt)[$y = x$])
  content((2.25 * s, 1.5 * s), anchor: "west", lab(size: 8pt, fill: c.blue)[$d = 1.5 sigma$])
  content((2.25 * s, 0.64 * s), anchor: "west", lab(size: 8pt, fill: c.orange)[$d = 0.7 sigma$])
})

// 図2：3つの p(x)。縦軸は g(0) を単位にとる。x は σ が単位。
#let k06-p(d) = x => (calc.exp(-(x - d) * (x - d) / 2) + calc.exp(-(x + d) * (x + d) / 2)) / 2
#let fig-k06b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.05
  let sy = 3.6
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-4.8 * sx, 0), (4.9 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 1.12 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4.95 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 1.14 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[$p(x) div g(0)$])
  for (k, t) in ((-4, [$-4 sigma$]), (-2, [$-2 sigma$]), (0, [0]), (2, [$2 sigma$]), (4, [$4 sigma$])) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  for (y, t) in ((0.5, [0.5]), (1, [1])) {
    line((-0.06, y * sy), (0.06, y * sy), stroke: st)
    content((-0.1, y * sy), anchor: "east", lab(size: 8pt, fill: c.sub, t))
  }
  fplot(k06-p(0.5), -4.6, 4.6, sx: sx, sy: sy, n: 140, stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  fplot(k06-p(1), -4.6, 4.6, sx: sx, sy: sy, n: 140, stroke: (paint: c.green, thickness: 1.2pt, dash: "dash-dotted"))
  fplot(k06-p(2), -4.6, 4.6, sx: sx, sy: sy, n: 140, stroke: (paint: c.blue, thickness: 1.4pt))
  content((0.85 * sx, 0.8 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$d = 0.5 sigma$（山は1つ）])
  content((1.6 * sx, 0.61 * sy), anchor: "west", lab(size: 8pt, fill: c.green)[$d = sigma$（頂上が平ら）])
  content((3.0 * sx, 0.42 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$d = 2 sigma$（山は2つ）])
})

#solution([6], level: "kihon", title: [2つの山は、いつ1つに見えるか], aim: [混ぜた分布の広がりを「中心のずれ」と「それぞれの幅」に分け、山の数が変わる境目を、グラフの交点で見つけること。], fuda: "34-3, 34-6", back: [第34巻第3節の独立な和の分散、第34巻第6節のガウス分布、第2巻第7節の双曲線関数])[
  #plan[(1) では、混ぜた分布の $chevron.l x^2 chevron.r$ が、2つの分布の $chevron.l x^2 chevron.r$ の平均になることを使います。(2) では、指数を展開すると、左右の違いが $ee^(plus.minus x d \/ sigma^2)$ だけに出るので、$cosh$ にまとまります。交点の数は、原点での傾きを比べて数えます。]
  #solve[
    #strong[(1)]　$p(x)$ は $x = 0$ について左右対称なので、平均は0です。

    $g(x - d)$ は平均 $d$、分散 $sigma^2$ のガウス分布です。2乗の期待値は（分散）＋（平均の2乗）なので、$sigma^2 + d^2$ です。$g(x + d)$ でも、平均が $-d$ になるだけで、同じ $sigma^2 + d^2$ です。$p(x)$ は2つの半分ずつの和なので
    $ integral_(-infinity)^infinity x^2 p(x) dif x = 1 / 2 (sigma^2 + d^2) + 1 / 2 (sigma^2 + d^2) = sigma^2 + d^2 $
    で、平均が0なので、これが分散です。

    $C + E$ と見ます。$C$ が $d$ のとき、$C + E$ は $g(x - d)$ にしたがい、$-d$ のときは $g(x + d)$ にしたがいます。どちらも確率 $1 \/ 2$ なので、$C + E$ の確率密度関数は $p(x)$ です。$C$ の平均は0、分散は $chevron.l C^2 chevron.r = d^2$ です。独立な和では分散が足し算になるので、$d^2 + sigma^2$ となり、一致します。
    #kotae[平均0、分散 $sigma^2 + d^2$。$C$ の分散 $d^2$ と $E$ の分散 $sigma^2$ の和とも一致する。]

    #strong[(2)]　指数の中を展開すると
    $ -(x minus.plus d)^2 / (2 sigma^2) = -x^2 / (2 sigma^2) - d^2 / (2 sigma^2) plus.minus (x d) / sigma^2 $
    です。上の符号が $g(x - d)$、下の符号が $g(x + d)$ です。はじめの2つの項は共通なので、くくり出します。残りは $(ee^(x d \/ sigma^2) + ee^(-x d \/ sigma^2)) \/ 2 = cosh (x d \/ sigma^2)$ です。
    $ p(x) = g(x) ee^(-d^2 \/ (2 sigma^2)) cosh (x d) / sigma^2 $
    $g'(x) = -(x \/ sigma^2) g(x)$ と、$cosh u$ の導関数が $sinh u$ であることを使って微分し、$p(x)$ でくくると
    $ p'(x) = p(x) (-x / sigma^2 + d / sigma^2 tanh (x d) / sigma^2) = p(x) / sigma^2 (d tanh (x d) / sigma^2 - x) $
    です。$p(x) > 0$ なので、$p'(x) = 0$ となるのは $x = d tanh(x d \/ sigma^2)$ のときです。

    $x = 0$ はいつも解です。曲線 $y = d tanh(x d \/ sigma^2)$ の傾きは、原点で $d^2 \/ sigma^2$ で、$x > 0$ では、$x$ が増えるほど小さくなります。
    - $d <= sigma$ のとき：原点での傾きが1以下で、その先はもっと小さくなります。そのため、$x > 0$ では、曲線はずっと直線 $y = x$ の下にあります。$p'(x) < 0$ なので、山は $x = 0$ の1つだけです。
    - $d > sigma$ のとき：原点での傾きが1より大きいので、はじめ、曲線は直線の上に出ます。曲線の高さは $d$ をこえないので、いつか直線の下に入ります。傾きは減る一方なので、交わるのは1回だけです。その点を $x_0$ とすると、$p'$ は $0 < x < x_0$ で正、$x > x_0$ で負です。左右対称なので、山は $plus.minus x_0$ の2つで、$x = 0$ は谷になります（図1）。
    #kotae[$p'(x) = (p(x) \/ sigma^2)(d tanh(x d \/ sigma^2) - x)$。\ 原点での傾き $d^2 \/ sigma^2$ が1をこえる $d > sigma$ のときだけ、交点が3つになり、山が2つになる。]

    #zu([1], fig-k06a, [$y = x$（点線）と $y = d tanh(x d \/ sigma^2)$。$d = 0.7 sigma$（橙の破線）では原点でしか交わらない。$d = 1.5 sigma$（青の実線）では3点で交わり、$plus.minus x_0$ が山の位置になる。])

    #strong[(3)]　$x = 0$ での高さは、(2) の式から $p(0) = g(0) ee^(-d^2 \/ (2 sigma^2))$ で、問題文の値はこれを計算したものです。$d = 0.5 sigma$ は $x = 0$ に1つの山、$d = sigma$ も1つの山ですが、境目なので頂上が平らです。$d = 2 sigma$ では、もとの2つの中心の近くに、高さ 0.50 の山が2つあります（図2）。どの曲線も、$x$ 軸とのあいだの面積は同じ（1）なので、広がるほど低くなります。
    #kotae[図2。$d = 0.5 sigma$ と $sigma$ は山が1つ、$2 sigma$ は山が2つ。]

    #zu([2], fig-k06b, [$d = 0.5 sigma$（橙の破線）、$d = sigma$（緑の一点鎖線）、$d = 2 sigma$（青の実線）の $p(x)$。縦軸は、1つのガウス分布の頂上の高さ $g(0)$ を1とする。])

    #strong[(4)]　和の平均は $d + (-d) = 0$、独立なので分散は $sigma^2 + sigma^2 = 2 sigma^2$ です。分散に $d$ が入らないので、$d$ をいくら大きくしても、和の分布は、0を中心とする標準偏差 $sqrt(2) sigma$ の1つの山のままです。

    #strong[足す]ときは、毎回、両方の量から値を1つずつとり、2つを足して1つの値にします。中心のずれ $d$ と $-d$ は、毎回打ち消し合います。#strong[混ぜる]ときは、毎回、どちらか片方だけを半々の確率で選び、そこから値を1つとります。$d$ の近くの値と $-d$ の近くの値が、別々の結果として残ります。足し合わされるのは値ではなく、確率密度関数のほうです。だから、$d$ が大きいと山が2つに分かれ、分散にも $d^2$ が残ります。
    #kotae[和は平均0、分散 $2 sigma^2$。\ 足すときは2つの値を毎回足すので中心のずれが消え、混ぜるときは毎回どちらか一方の値なので、中心のずれが山の位置として残る。]
  ]
  #verify(
    limit: [$d -> 0$ では、$p(x)$ は $g(x)$ そのものになり、分散も $sigma^2$ に戻ります。$d$ が $sigma$ よりずっと大きいと、$tanh$ はほとんど1なので、$x_0 approx d$ で、2つの山はもとの中心の位置にあります。],
    number: [$d = 2 sigma$ で $x = 2 sigma$ とすると、$d tanh(x d \/ sigma^2) = 2 sigma tanh 4 approx 1.999 sigma$ です。$x$ とほぼ等しいので、山が $x approx 2.0 sigma$ にあることと合います。],
  )
  #pitfall[
    #slip([$d > 0$ なら、中心が2つあるのだから、山もいつも2つとする], [すそが重なったところを足すと、まん中が盛り上がります。], [$d = 0.5 sigma$ では、$x = 0$ の高さが $0.88 g(0)$ で、もとの中心 $x = 0.5 sigma$ での高さ約 $0.80 g(0)$ より高くなります。])
    #slip([混ぜた分布の分散も $sigma^2$ のままとする], [分散は、混ぜた全体の平均0からのずれで決まります。それぞれの中心が $d$ だけ離れている分が加わります。], [$d = 2 sigma$ のグラフは、標準偏差 $sigma$ のガウス分布より、ずっと広がっています。標準偏差は $sqrt(5) sigma approx 2.2 sigma$ です。])
  ]
  #further[$x = d tanh(x d \/ sigma^2)$ のように、右辺にも $x$ が入った式の解の数が、傾きが1をこえるところで1個から3個に変わるしくみは、磁石の性質が温度で切りかわるところでも現れます（第37巻第5節「平均場近似」）。]
]
