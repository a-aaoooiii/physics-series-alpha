#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題7.3(1) は中央をつまんだ弦のエネルギーを密度の積分だけで求め、2.3 は重力によるたるみを求める。ここは端から p の一般の点をつまむ指の力を張力のつり合いから出し、指の仕事とエネルギー密度の積分が一致することを確かめ、つまむ場所で硬さが変わることを読む。

// 図1：両端を固定した弦の x = p の点を、高さ h まで持ち上げた形（高さは大げさに描く）
#let fig-k02 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let L = 9.0
  let p = 2.7
  let h = 1.25
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, 0), (L, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  for (x0, x1) in ((-0.25, 0), (L, L + 0.25)) { rect((x0, -0.4), (x1, 0.4), fill: c.sub.lighten(60%), stroke: none) }
  line((0, 0), (p, h), (L, 0), stroke: (paint: c.blue, thickness: 1.4pt))
  circle((p, h), radius: 0.09, fill: c.orange, stroke: none)
  content((p, h + 0.14), anchor: "south", lab(size: 8pt, fill: c.orange)[指でつまんだ点])
  line((p, 0.05), (p, h - 0.12), stroke: st, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.3))
  content((p + 0.1, 0.5), anchor: "west", lab(size: 8pt, fill: c.sub)[$h$])
  for (a, b, l) in ((0, p, [$p$]), (p, L, [$L - p$])) {
    line((a + 0.03, -0.58), (b - 0.03, -0.58), stroke: st, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.3))
    content(((a + b) / 2, -0.66), anchor: "north", lab(size: 8pt, fill: c.sub, l))
  }
  for (x, l) in ((0, [$x = 0$]), (L, [$x = L$])) { content((x + (if x == 0 { -0.12 } else { 0.12 }), 0.46), anchor: "south", lab(size: 8pt, fill: c.sub, l)) }
  for x in (0, p, L) { line((x, -0.46), (x, -0.7), stroke: st) }
})

#problem([2], level: "kihon", title: [弦をつまむ指の力], fuda: "11-2, 11-7", time: [20分], types: ([説明],))[
  長さ $L$ の弦を、張力 $S$ で張り、両端を固定します。端から距離 $p$ の点を指でつまみ、弦に垂直な向きに、高さ $h$ までゆっくり持ち上げて止めます（図1）。$h$ は $p$ や $L - p$ よりずっと小さく、弦の傾きは小さいとします。張力の大きさは $S$ のまま変わらず、重力は無視できるとします。

  #zu([1], fig-k02, [端から $p$ の点を、高さ $h$ まで持ち上げた弦。高さは、見やすいように大げさに描いた。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　つまんだ点にはたらく力のつり合いから、指が弦を持ち上げる力 $F$ を、$S$、$L$、$p$、$h$ で表しなさい。],
    [(2)　高さを0から $h$ までゆっくり増やすとき、指がする仕事を求めなさい。次に、長さ1あたりのポテンシャルエネルギーが $(1 \/ 2) S (partial u \/ partial x)^2$ であることを使って、持ち上げた弦のエネルギーを求め、指の仕事と一致することを確かめなさい。],
    [(3)　$S = 80$~N、$L = 0.64$~m、$h = 4.0$~mm とします。中央（$p = L \/ 2$）と、端から $L \/ 5$ の点について、指の力と、弦のエネルギーを求めなさい。],
    [(4)　$F \/ h$ を、つまんだ点の「ばね定数」と見ます。この値がいちばん小さいのは、弦のどこをつまんだときですか。端に近いほど硬く感じる理由も、張力の向きを使って説明しなさい。],
  )
]
