#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：到達テスト1(2) は、同じ縞のフーリエ級数を求める（そこで求めるので、ここでは与える）。確認問題9.3(2) は、1つの cos の模様をすき間で平均する。ここは多くの成分をもつ白黒の縞をガウス関数でぼかし、どの成分が残るかを調べて、見分けられる限界の周期を見積もる。

// 図1：明るさ1と0の帯が並ぶ縞（上）と、その明るさ f(x)（下）
#let fig-stripe = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let p = 2.6
  let (xl, xr) = (-1.62 * p, 1.62 * p)
  // 縞
  rect((xl, 1.35), (xr, 1.85), fill: luma(110), stroke: none)
  for k in (-1, 0, 1) {
    rect(((k - 0.25) * p, 1.35), ((k + 0.25) * p, 1.85), fill: white, stroke: none)
  }
  rect((xl, 1.35), (xr, 1.85), fill: none, stroke: (paint: c.sub, thickness: 0.6pt))
  // 明るさ
  line((xl - 0.1, 0), (xr + 0.35, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.08), (0, 1.1), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((xr + 0.41, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((-0.08, 1.06), anchor: "east", lab(size: 8pt, fill: c.sub)[$f(x)$])
  let yb = 0.7
  let pts = ((xl, 0),)
  for k in (-1, 0, 1) {
    pts.push(((k - 0.25) * p, 0))
    pts.push(((k - 0.25) * p, yb))
    pts.push(((k + 0.25) * p, yb))
    pts.push(((k + 0.25) * p, 0))
  }
  pts.push((xr, 0))
  line(..pts, stroke: (paint: c.blue, thickness: 1.2pt))
  content((-0.25 * p - 0.08, yb), anchor: "east", lab(size: 8pt, fill: c.sub)[$1$])
  content((0, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$0$])
  content((-0.25 * p, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$-p \/ 4$])
  content((0.25 * p, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$p \/ 4$])
  line((0.25 * p, 1.02), (1.25 * p, 1.02), stroke: (paint: c.orange, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.orange, scale: 0.4))
  content((0.75 * p, 0.96), anchor: "north", lab(size: 8pt, fill: c.orange)[$p$])
})

#problem([3], level: "hyojun", title: [ぼやけた縞模様], fuda: "10-2, 10-7, 10-9", time: [40分], types: ([見積もり], [作図]))[
  明るさ1の帯と明るさ0の帯が、どちらも幅 $p \/ 2$ で交互に並ぶ縞模様があります（図1）。明るい帯の1つのまん中を $x = 0$ とし、縞の明るさを $f(x)$、$k_1 = 2 pi \/ p$ とします。この縞を、1点を幅 $sigma$ のガウス関数 $g_sigma (x) = upright(e)^(-x^2 \/ (2 sigma^2)) \/ (sigma sqrt(2 pi))$ の形にぼかす装置で見ると、像の明るさは $s(x) = (f * g_sigma)(x)$ になります。$g_sigma$ のフーリエ変換が $upright(e)^(-sigma^2 k^2 \/ 2)$ であることは、使ってかまいません。

  #zu([1], fig-stripe, [周期 $p$ の縞（上）と、その明るさ $f(x)$（下）。])

  縞の見えやすさを、次の「明暗の差の割合」$C$ で表します。
  $ C = ("像の明るさの最大" - "最小") / ("像の明るさの最大" + "最小") $
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$f(x)$ のフーリエ級数は、次のとおりです（使ってかまいません）。
      $ f(x) = 1 / 2 + 2 / pi (cos k_1 x - (cos 3 k_1 x) / 3 + (cos 5 k_1 x) / 5 - dots.c) $
      $cos k x$ をこの装置でぼかすと、形は変わらず、大きさだけが $upright(e)^(-sigma^2 k^2 \/ 2)$ 倍になることを示し、像 $s(x)$ のフーリエ級数を書きなさい。],
    [(2)　$k_1 sigma = 1$ のとき、$cos k_1 x$ と $cos 3 k_1 x$ の成分は、それぞれ何倍に弱まりますか。像はどんな形になりますか。$cos k_1 x$ の成分だけを残して $C$ を求め、ほかの成分を無視してよい理由を数で答えなさい（$upright(e)^(-1 \/ 2) approx 0.607$、$upright(e)^(-9 \/ 2) approx 0.0111$）。],
    [(3)　この装置では、レンズのぼやけ（幅 14 μm のガウス関数）に、検出器のぼやけ（幅 48 μm のガウス関数）が重なっています。$C$ が 0.05 より小さい縞は見分けられないとします。見分けられるいちばん細かい縞の周期 $p$ は、何 mm ですか（$2 ln (80 \/ pi) approx 6.47$、$sqrt(6.47) approx 2.54$）。],
    [(4)　(3) の装置で、$p = 2.0$~mm の縞を見ます。まん中の明るさ、帯の境目の明るさ、明るさが移り変わるところの幅がわかるように、像のグラフの概形を描きなさい。また、$cos n k_1 x$ の成分が、もとの半分以上の大きさで残るのは、$n$ がいくつまでですか（$sqrt(2 ln 2) approx 1.18$）。(2) で使った $C$ の式を、この縞に使ってはいけない理由も答えなさい。],
  )
]
