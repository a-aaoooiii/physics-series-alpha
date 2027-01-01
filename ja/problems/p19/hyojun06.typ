#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の確認問題5.1 は、同じ向きの2つの円電流の間隔を2階微分から決める。ここは、1つの円電流が小さなコイルを引く力の最大の場所から出発し、同じグラフの重ね合わせで、一様な磁場と、傾きが一様な磁場の両方を説明する。同じ向きのまん中の磁場の値は確認問題5.1(3) にあるので問わず、値を問うのは逆向きだけにする。

// 図1：円電流（大）と、同じ軸の上の小さなコイル。軸は横向き。右ななめ手前から見た形で、輪の左半分が手前
#let fig-coils = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let ring(t) = (0.32 * calc.cos(t), 0.95 * calc.sin(t))
  // 奥の半分（右）→ 軸 → 手前の半分（左）の順に描く
  curve(ring, -90deg, 90deg, stroke: (paint: c.orange.lighten(35%), thickness: 1.1pt))
  line((-1.6, 0), (5.5, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((5.56, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
  curve(ring, 90deg, 270deg, stroke: (paint: c.orange, thickness: 1.9pt))
  arr((-0.32, 0.12), (-0.32, -0.22), color: c.orange, w: 1.9pt)
  content((-0.42, -0.45), anchor: "east", lab(fill: c.orange)[電流 $I$])
  line((0, 0), (0, 0.95), stroke: (paint: c.ink, thickness: 0.5pt, dash: "dashed"))
  content((-0.03, 0.42), anchor: "east", lab(size: 8pt)[$R$])
  content((0.04, -0.06), anchor: "north-west", lab(size: 8pt)[$0$])
  circle((2.4, 0), radius: (0.06, 0.2), stroke: (paint: c.blue, thickness: 1.3pt))
  content((2.3, 0.28), anchor: "south-west", lab(fill: c.blue)[小さなコイル])
  arr((2.4, 0), (3.2, 0), color: c.blue, w: 1.1pt)
  content((2.6, -0.1), anchor: "north-west", lab(fill: c.blue)[磁気モーメント $m$])
  line((0, -1.05), (2.4, -1.05), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((1.2, -1.0), anchor: "south", lab(size: 8pt)[$z$])
  line((2.4, -0.25), (2.4, -1.12), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
})

#problem([6], level: "hyojun", title: [いちばん強く引かれる場所], fuda: "19-5, 19-10", time: [35分], types: ([作図], [説明]))[
  半径 $R$ の円電流 $I$ の軸を $z$ 軸とし、円の中心を原点とします。軸の上に、半径が $R$ よりずっと小さいコイル（磁気モーメントの大きさ $m$）を、同じ軸で置き、電流も同じ向きに回します（図1）。どちらの電流も一定に保ちます。磁気モーメントが軸の向きの小さなコイルは、軸の上で $F_z = m thin upright(d) B_z \/ upright(d) z$ の力を受けます（使ってかまいません）。

  #zu([1], fig-coils, [円電流と小さなコイル。輪は左半分（太い線）が手前。青の矢印は磁気モーメントの向き。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　小さなコイルが $z$ の位置で受ける力の大きさと向きを求めなさい。],
    [(2)　$z > 0$ で、力がいちばん強くなる場所と、そのときの力の大きさを求めなさい。円電流が半径 0.10 m、巻き数×電流が 200 A のコイルで、$m = 0.20$~A·m² のときの値も求めなさい（$mu_0 = 4 pi times 10^(-7) space "N/A"^2$、$sqrt(5) = 2.236$）。],
    [(3)　軸の上の磁場 $B_z$ のグラフと、その傾き $upright(d) B_z \/ upright(d) z$ のグラフを、横軸の $z$ をそろえて縦に並べて描きなさい（$-2 R <= z <= 2 R$）。力がいちばん強い場所は、$B_z$ のグラフではどんな場所ですか。],
    [(4)　同じ円電流を2つ、同じ軸の $z = -R \/ 2$ と $z = R \/ 2$ に置き、電流を逆向きに流します。まん中（$z = 0$）の磁場と、その傾きの大きさを求めなさい。まん中の近くは「傾きがほぼ一定の磁場」になりますが、電流を同じ向きにすると「ほぼ一様な磁場」に変わります。それぞれの理由を、(3) のグラフの重ね合わせで説明しなさい。],
  )
]
