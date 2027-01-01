#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の確認問題1.3 は、両端の台で支えた板のつり合いを1回解く。到達テスト1(3) も止まった棒の1回のつり合い。ここは、支える2点（指）が動きながら、どちらの指がすべるかが静止摩擦と動摩擦で入れかわっていく過程を追い、出会う場所を等比数列の極限で決める。

// 図1：2本の指にのせた棒（1 cm = 0.2 m。a = 0.30 m、b = 0.50 m、棒の長さ 1.20 m の縮尺）
#let fig-fingers = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let dm = (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35)
  let thin = (paint: c.sub, thickness: 0.4pt, dash: "dotted")
  // 棒
  rect((-3, 0), (3, 0.16), fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.9pt))
  // 指
  for (x, nm) in ((-1.5, [左の指]), (2.5, [右の指])) {
    line((x - 0.17, -0.85), (x - 0.17, -0.17), stroke: (paint: c.ink, thickness: 0.8pt))
    line((x + 0.17, -0.85), (x + 0.17, -0.17), stroke: (paint: c.ink, thickness: 0.8pt))
    arc((x + 0.17, -0.17), start: 0deg, stop: 180deg, radius: 0.17, stroke: (paint: c.ink, thickness: 0.8pt))
    content((x, -0.95), anchor: "north", lab(size: 8pt)[#nm])
  }
  // 指を動かす向き
  arr((-1.2, -0.5), (-0.5, -0.5), color: c.blue, w: 1pt)
  arr((2.2, -0.5), (1.5, -0.5), color: c.blue, w: 1pt)
  // 重心と距離
  line((0, -0.2), (0, 0.75), stroke: thin)
  line((-1.5, 0.2), (-1.5, 0.75), stroke: thin)
  line((2.5, 0.2), (2.5, 0.75), stroke: thin)
  circle((0, 0.08), radius: 0.06, fill: c.ink, stroke: none)
  content((0, -0.24), anchor: "north", lab(size: 8pt)[重心 G])
  line((-1.5, 0.6), (0, 0.6), stroke: (paint: c.ink, thickness: 0.5pt), mark: dm)
  content((-0.75, 0.66), anchor: "south", lab[$a$])
  line((0, 0.6), (2.5, 0.6), stroke: (paint: c.ink, thickness: 0.5pt), mark: dm)
  content((1.25, 0.66), anchor: "south", lab[$b$])
})

#problem([1], level: "hyojun", title: [2本の指は、いつも重心の下で出会う], fuda: "7-1", time: [30分], types: ([説明],))[
  質量 $M$、長さ 1.20 m の一様な棒を、左右の人さし指の上に水平にのせます（図1）。棒の重心 G から左の指までの水平な距離を $a$、右の指までの距離を $b$ とします。はじめは $a = 0.30$~m、$b = 0.50$~m です。

  2本の指を同じ高さに保ったまま、ゆっくり近づけていきます。棒は水平のままで、動きは十分ゆっくりなので、どの瞬間も、棒にはたらく力とトルクはつり合っているとします。棒と指のあいだの静止摩擦係数は $mu = 0.50$、動摩擦係数は $mu' = 0.40$ で、左右の指で同じです。

  #zu([1], fig-fingers, [一様な棒を、左右の指で水平に支える。2本の指を、青い矢印の向きにゆっくり近づける。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　左の指と右の指が棒を支える垂直抗力の大きさ $N_"左"$、$N_"右"$ を、$M$、$g$、$a$、$b$ で表しなさい。また、はじめの $N_"左"$ と $N_"右"$ は、それぞれ $M g$ の何倍ですか。],
    [(2)　先に棒がすべり始めるのは、どちらの指の上ですか。理由とともに答えなさい。また、すべる指がもう一方の指に入れかわるのは、すべっている指と重心の距離がいくらになったときですか。],
    [(3)　そのあとも、すべる指は何度も入れかわります。入れかわる瞬間の、それまですべっていた指と重心の距離を、(2) の値も含めて、順に3つ求めなさい。2本の指は、最後にどこで出会いますか。],
    [(4)　こんどは、$a = 0.10$~m、$b = 0.12$~m のところから、2本の指をゆっくり広げていきます。すべる指は入れかわりますか。垂直抗力と摩擦力がどう変わるかを追って、説明しなさい。],
  )
]
