#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第4節のステップ5・6と到達テスト4 は、−Δ の行列を対角化する（到達テスト4 と同じ −Δ の輪の固有値は、問題文で与える）。ここは、基底のケットの位相を選び直したときに、行列の何が変わり、何が変わらないかを分ける。+Δ の輪と、輪と1列の違いは本編にない。

// 図1：3つの井戸のつながり方。左は輪、右は1列。線は、行き来できる組
#let fig-k04 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let node(p, t) = {
    circle(p, radius: 0.3, fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.9pt))
    content(p, lab(size: 9pt)[#t])
  }
  let lk = (paint: c.ink, thickness: 1.0pt)
  let (p1, p2, p3) = ((0, 0), (2.4, 0), (1.2, 1.75))
  line(p1, p2, stroke: lk); line(p2, p3, stroke: lk); line(p3, p1, stroke: lk)
  node(p1, [1]); node(p2, [2]); node(p3, [3])
  content((1.2, -0.14), anchor: "north", lab(size: 8.5pt)[$H_(12)$])
  content((1.95, 1.0), anchor: "west", lab(size: 8.5pt)[$H_(23)$])
  content((0.45, 1.0), anchor: "east", lab(size: 8.5pt)[$H_(31)$])
  content((1.2, -0.75), anchor: "north", lab(size: 8.5pt, fill: c.sub)[輪])
  let ox = 5.0
  let (q1, q2, q3) = ((ox, 0.55), (ox + 1.9, 0.55), (ox + 3.8, 0.55))
  line(q1, q2, stroke: lk); line(q2, q3, stroke: lk)
  node(q1, [1]); node(q2, [2]); node(q3, [3])
  content((ox + 0.95, 0.63), anchor: "south", lab(size: 8.5pt)[$H_(12)$])
  content((ox + 2.85, 0.63), anchor: "south", lab(size: 8.5pt)[$H_(23)$])
  content((ox + 1.9, -0.75), anchor: "north", lab(size: 8.5pt, fill: c.sub)[1列（$H_(31) = 0$）])
})

#problem([4], level: "kihon", title: [行列の符号は、いつ消せるか], fuda: "40-4, 9-1", time: [20分], types: ([説明],))[
  薄い壁をはさんだ2つの井戸で、左にいる状態を $|"L" chevron.r$、右にいる状態を $|"R" chevron.r$（正規直交）とします。この基底で、ハミルトニアンの行列は
  $ H = mat(E_0, -Delta; -Delta, E_0) quad (Delta > 0) $
  で、固有値は $E_0 minus.plus Delta$、いちばん低い状態は $(|"L" chevron.r + |"R" chevron.r) \/ sqrt(2)$ です。対角でない成分のマイナスの符号に、どんな意味があるのかを調べます。(3) では、3つの井戸を図1のようにつなぎます。

  #zu([1], fig-k04, [3つの井戸のつながり方。線で結んだ井戸のあいだだけ、トンネル効果で行き来できる。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$|"R" chevron.r$ のかわりに $|"R"' chevron.r = -|"R" chevron.r$ を選び、基底 $|"L" chevron.r$、$|"R"' chevron.r$ で $hat(H)$ の行列を書きなさい。固有値も、いちばん低い状態も、もとの基底で求めたものと同じであることを示しなさい。],
    [(2)　一般に、正規直交基底 $|n chevron.r$ の1つ1つに位相をかけて、$|n' chevron.r = ee^(ii chi_n) |n chevron.r$（$chi_n$ は実数）と選び直します。新しい行列要素 $H'_(m n) = chevron.l m'|hat(H)|n' chevron.r$ を $H_(m n)$ で表しなさい。対角成分と、3つの積 $H_(12) H_(23) H_(31)$ は変わらないことを示しなさい。],
    [(3)　図1のように、3つの井戸を輪か1列につなぎます。対角成分は0で、つながっている組の行列要素は、すべて $-Delta$ か、すべて $+Delta$ のどちらかとします。輪で $-Delta$ のときの固有値は、$-2 Delta$、$Delta$、$Delta$ です（使ってかまいません）。残りの3つの場合の固有値を求めなさい。輪では、いちばん低い準位の縮退の数（独立な固有ケットの数）が、符号でどう変わりますか。1列では、なぜ符号が関係ないのですか。「測れるのは何の符号か」を、(2) を使って言葉でまとめなさい。],
  )
]
