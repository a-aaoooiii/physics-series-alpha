#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題4.1 は与えられた式から量を読む。ここは式がなく、2点の振動の記録だけから、進む向きと速さの候補を数え上げ、答えが1つに決まらない理由と、決めるための条件を考える。

// 図1：点 A（青）と点 B（橙）のずれの時間変化。A の山は 0、20、40 ms、B の山は 5、25、45 ms
#let fig-k04 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let sx = 0.2 // 1 ms
  let am = 0.55
  for (y0, t0, col, name) in ((1.75, 0, c.blue, [点 A]), (0, 5, c.orange, [点 B])) {
    line((-4 * sx, y0), (50 * sx, y0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    curve(t => (t * sx, y0 + am * calc.cos(2 * calc.pi * (t - t0) / 20)), -4, 48, n: 260, stroke: (paint: col, thickness: 1.2pt))
    content((-4 * sx - 0.15, y0), anchor: "east", lab(size: 8.5pt, fill: col, name))
  }
  for t in (0, 20, 40) { line((t * sx, 1.75 + am), (t * sx, -0.8), stroke: (paint: c.blue, thickness: 0.5pt, dash: "dotted")) }
  for t in (5, 25, 45) { line((t * sx, am), (t * sx, -0.8), stroke: (paint: c.orange, thickness: 0.5pt, dash: "dotted")) }
  for t in (0, 20, 40) { content((t * sx, -0.85), anchor: "north", lab(size: 8pt, fill: c.blue)[$#t$]) }
  for t in (5, 25, 45) { content((t * sx, -0.85), anchor: "north", lab(size: 8pt, fill: c.orange)[$#t$]) }
  content((50 * sx + 0.05, -0.85), anchor: "north-west", lab(size: 8pt, fill: c.sub)[時刻（ms）])
})

#problem([4], level: "kihon", title: [2か所の記録から、波を言い当てる], fuda: "11-4", time: [20分], types: ([説明],))[
  $x$ 軸に沿って長く張られた弦を、振動数 50 Hz の正弦波が1つだけ伝わっています。はね返ってくる波はなく、右（$x$ が増える向き）と左のどちらへ進んでいるかは、わかっていません。点 A（$x = 0$）と点 B（$x = 0.30$~m）のずれを記録したところ、図1 のように、B の山は、A の山の 5.0 ms あとに現れました。

  #zu([1], fig-k04, [点 A と点 B のずれの記録。周期は 20 ms で、B の山は A の山の 5.0 ms あとに現れる。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　波が右へ進む場合と、左へ進む場合のそれぞれについて、この記録に合う波の速さを、大きいほうから3つずつ求めなさい。また、合う速さが限りなくある理由を説明しなさい。],
    [(2)　弦の張力は 36 N、線密度は 0.010 kg/m だとわかりました。波の進む向きと波長を求めなさい。],
    [(3)　波の速さを知らなくても、記録だけで向きを決められるように、「B の山が、A の山のあと半周期以内に現れたら右へ、A の山の前の半周期以内に現れたら左へ進む」という規則を作りました。波長が 1.2 m 以上のどの正弦波でも、この規則が正しい答えを出すようにするには、A と B の間隔を何 m より短くすればよいですか。理由を、A と B の位相の差を使って説明しなさい。],
  )
]
