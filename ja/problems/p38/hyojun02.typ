#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第2節の図2.1（点の模擬）と確認問題2.3 は、縞の間隔や、片方のスリットを閉じたときの確率密度を扱う。ここは、当たった電子の数のばらつきと比べて、縞があると言えるまでに何個いるかを見積もる。

// 図1：縞1本分の確率密度（η = 0.6 で描く）。明るい側の半分 |x| < Δ/4 を塗る。破線は縞がないときの値 1/Δ
#let fig-half = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 6.4
  let sy = 1.15
  let e = 0.6
  let f(x) = 1 + e * calc.cos(2 * calc.pi * x)
  let fillpart(a, b, col) = line((a * sx, 0), ..range(0, 41).map(i => { let x = a + (b - a) * i / 40; (x * sx, f(x) * sy) }), (b * sx, 0), close: true, fill: col, stroke: none)
  fillpart(-0.25, 0.25, c.blue-l)
  fillpart(-0.5, -0.25, c.gray-l)
  fillpart(0.25, 0.5, c.gray-l)
  line((-0.58 * sx, 0), (0.6 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.61 * sx, 0), anchor: "west", lab(size: 8pt)[$x$])
  line((-0.5 * sx, sy), (0.5 * sx, sy), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"))
  content((0.51 * sx, sy), anchor: "west", lab(size: 8pt, fill: c.sub)[縞がないとき])
  line(..range(0, 121).map(i => { let x = -0.5 + i / 120; (x * sx, f(x) * sy) }), stroke: 1.4pt + c.blue)
  for (x, t) in ((-0.5, [$-Delta \/ 2$]), (-0.25, [$-Delta \/ 4$]), (0, [$0$]), (0.25, [$Delta \/ 4$]), (0.5, [$Delta \/ 2$])) {
    line((x * sx, 0), (x * sx, -0.07), stroke: 0.5pt + c.sub)
    content((x * sx, -0.13), anchor: "north", lab(size: 8pt)[#t])
  }
  for x in (-0.25, 0.25) { line((x * sx, 0), (x * sx, sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted")) }
  content((0, 0.55), anchor: "center", lab(fill: c.blue)[明るい側])
  content((-0.375 * sx, 0.28), anchor: "center", lab(size: 8pt)[暗い側])
  content((0.375 * sx, 0.28), anchor: "center", lab(size: 8pt)[暗い側])
})

#problem([2], level: "hyojun", title: [縞が見えてくるのは、電子が何個たまったときか], fuda: "38-2, 34-4", time: [30分], types: ([見積もり], [説明]))[
  2つのスリットに電子を1個ずつ通し、スクリーンに当たった位置を記録します。間隔 $Delta$ の縞の1本分（$-Delta \/ 2 <= x <= Delta \/ 2$）に当たった電子だけを見ると、その位置の確率密度は
  $ p(x) = 1 / Delta (1 + eta cos (2 pi x) / Delta) $
  です。$eta$（$0 < eta <= 1$）は縞の濃さを表します。縞がなければ、$p$ は一定の $1 \/ Delta$ です。

  $abs(x) < Delta \/ 4$ を「明るい側」、残りを「暗い側」と呼びます（図1）。縞1本分に当たった $n$ 個のうち、明るい側に当たった数から、暗い側に当たった数を引いたものを $D$ とします。1個ごとに独立に確率 $q$ で起こることが $n$ 個のうち $N$ 個で起こるとき、$N$ の期待値は $n q$、分散は $n q (1 - q)$ です。
  #zu([1], fig-half, [縞1本分の確率密度。横の幅 $Delta$ を、明るい側と暗い側に半分ずつ分ける。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　1個の電子が明るい側に当たる確率を、$eta$ で表しなさい。],
    [(2)　$D$ の期待値を $n$ と $eta$ で表しなさい。また、縞がないときの、$D$ の期待値と標準偏差を求めなさい。縞があるときの $D$ の期待値が、縞がないときのばらつき（標準偏差）の3倍に届いたら「縞が見えた」と言うことにします。何個より多く集めればよいですか。$eta$ で表しなさい。],
    [(3)　$eta = 1$ の縞が8本並び、どの縞にも同じ割合で電子が来ます。1本ずつ別々に判定するとき、8本とも縞が見えるには、全部で約何個の電子がいりますか。8本がどれも同じ形だとわかっていて、重ねて1本分とみて判定してよいなら、約何個ですか。$eta = 0.20$ のうすい縞なら、それぞれ何倍になりますか。],
    [(4)　「1個の電子が、うすい縞を1枚ずつスクリーンに作り、それが重なって濃い縞になる」という説明の、どこがおかしいかを述べなさい。また、数が増えると縞が見えてくる理由を、(2) の期待値と標準偏差の増え方から説明しなさい。],
  )
]
