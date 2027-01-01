#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題7.3 と到達テスト5(4) は、ローレンツ型の分布を与えて、平均の分布を特性関数で求める。ここは、でたらめな向きに飛ぶ粒子からその分布が生まれるところから始め、平均がよくならない理由を「N h より遠い跡が混ざる確率」で説明し、平均の代わりになる決め方のばらつきを二項分布から求める。

// 図1：斜めから見た場面。(x, y, z) を (x + 0.42y, z + 0.36y) に写す
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let P(x, y, z) = (x + 0.42 * y, z + 0.36 * y)
  let st = (paint: c.sub, thickness: 0.6pt)
  // フィルム
  line(P(-3.6, -1.5, 0), P(4.2, -1.5, 0), P(4.2, 1.9, 0), P(-3.6, 1.9, 0), close: true, fill: c.gray-l, stroke: st)
  // 軸
  line(P(-3.3, 0, 0), P(3.75, 0, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content(P(3.8, 0, 0), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$x$])
  line(P(-2.7, -1.4, 0), P(-2.7, 1.75, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((P(-2.7, 1.75, 0).at(0) + 0.05, P(-2.7, 1.75, 0).at(1) + 0.03), anchor: "south-west", lab(size: 8.5pt, fill: c.sub)[$y$])
  // 線源と真下
  let S = P(0, 0, 2.1)
  let O = P(0, 0, 0)
  line(S, O, stroke: (paint: c.ink, thickness: 0.7pt, dash: "dashed"))
  content((S.at(0) - 0.1, 1.15), anchor: "east", lab(size: 8.5pt)[$h$])
  content((O.at(0), O.at(1) - 0.1), anchor: "north", lab(size: 8.5pt)[$x_0$])
  // 飛ぶ粒子と跡
  for (x, y) in ((1.9, 0.9), (-1.5, -0.8), (3.0, 0.35), (-2.0, 1.2), (0.7, -0.9)) {
    line(S, P(x, y, 0), stroke: (paint: c.orange, thickness: 0.8pt))
    circle(P(x, y, 0), radius: 0.06, fill: c.red, stroke: none)
  }
  circle(O, radius: 0.045, fill: c.ink, stroke: none)
  circle(S, radius: 0.1, fill: c.orange, stroke: 0.6pt + c.ink)
  content((S.at(0) + 0.18, S.at(1) + 0.02), anchor: "west", lab(size: 8.5pt)[放射線源])
  // x 座標の読みとり
  line(P(1.9, 0.9, 0), P(1.9, 0, 0), stroke: (paint: c.red, thickness: 0.6pt, dash: "dotted"))
  content((P(1.9, 0, 0).at(0) + 0.02, P(1.9, 0, 0).at(1) - 0.09), anchor: "north", lab(size: 8pt, fill: c.red)[跡の $x$ 座標])
  content(P(3.35, 1.2, 0), anchor: "center", lab(size: 8pt, fill: c.sub)[フィルム])
})

#problem([1], level: "hatten", title: [平均では決まらない場所を、どう決めるか], fuda: "34-2, 34-4, 34-7, 34-9", time: [70分], types: ([説明],))[
  平らで広いフィルムの上、高さ $h$ のところに、小さな放射線源があります（図1）。粒子は、線源から、どの向きにも同じ確からしさで飛び出し、曲がらずにまっすぐ飛びます。フィルムに届いた粒子は、そこに跡を1つ残します。粒子の向きは互いに独立です。線源は点とみなし、フィルムは限りなく広いとみなします。

  高さ $h$ はわかっていますが、線源の真下の点の $x$ 座標 $x_0$ がわかりません。そこで、フィルムに残った $N$ 個の跡の、$x$ 座標だけを使って、$x_0$ を見積もります。

  #zu([1], fig1, [線源から飛び出した粒子が、フィルムに跡を残す。使うのは、跡の $x$ 座標だけ。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　1つの跡の $x$ 座標の確率密度関数 $p(x)$ を求めなさい。],
    [(2)　$N$ 個の跡の $x$ 座標の平均を、$x_0$ の見積もりとします。$N$ を増やすと、この見積もりが $x_0$ から $h$ より大きく外れる確率は、どう変わりますか。また、$N$ 個のうち少なくとも1個が、$x_0$ から $N h$ より遠くに落ちる確率を、$N$ が大きいときに求め、それを使って、はじめの答えの理由を説明しなさい。$ee^(-2 \/ pi) approx 0.53$ を使ってよいとします。],
    [(3)　今度は、それより右にある跡の数と、左にある跡の数が等しくなる位置を、$x_0$ の見積もりとします。$N$ が大きいとき、この見積もりの標準偏差を求めなさい。$h = 1.0$~cm のとき、標準偏差を 1 mm にするには、跡がおよそ何個要りますか（$pi^2 approx 9.87$）。同じ跡を使っているのに、(2) の決め方と結果が違う理由も説明しなさい。],
  )
]
