#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題6.3 は、円筒座標で s^n cos nφ（n は正の整数）が調和関数であることを示す。ここは本編にない直交曲線座標を、小さな変位から作るところから始め、板の縁のまわりの温度を1つの座標だけで書いて、距離の平方根で決まる熱の流れを調べる。

// 図1：半平面の板を z 軸の正の側から見た図。点 P の極座標 (s, φ)
#let fig-plate = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-1.9, 0), (3.6, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.7), (0, 1.6), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.66, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 1.66), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  line((0, 0), (3.2, 0), stroke: (paint: c.blue, thickness: 3pt))
  content((1.9, -0.14), anchor: "north", lab(fill: c.blue)[板（温度 $T_0$）])
  let P = (-1.0, 1.05)
  line((0, 0), P, stroke: (paint: c.ink, thickness: 0.7pt))
  circle(P, radius: 0.05, fill: c.ink, stroke: none)
  content((-1.07, 1.08), anchor: "east", lab[P])
  content((-0.6, 0.45), anchor: "north-east", lab[$s$])
  curve(u => (0.4 * calc.cos(u), 0.4 * calc.sin(u)), 0deg, calc.atan2(-1.0, 1.05), n: 24, stroke: (paint: c.ink, thickness: 0.6pt))
  content((0.33, 0.33), anchor: "south-west", lab[$phi$])
  content((-0.1, -0.1), anchor: "north-east", lab(size: 8pt)[縁])
})

#problem([6], level: "hyojun", title: [うすい板の縁に、熱が集まる], fuda: "16-5, 16-6, 15-9", time: [40分], types: ([作図],))[
  うすく広い板が、半平面 $y = 0$、$x >= 0$ にあります。板の縁は $z$ 軸です（図1）。板は熱をよく伝え、どこでも温度 $T_0$ に保たれています。板のまわりは一様な物質で、温度 $T$ は場所によってちがいますが、時間と $z$ にはよりません。物質の中に熱を出すものはないので、板の外では $nabla^2 T = 0$ です。熱の流れの密度は $bold(j) = -kappa nabla T$ です（$kappa$ は熱伝導率で、正の定数）。

  板の厚さは無視し、縁の近くの、板の大きさよりずっと狭い範囲だけを考えます。

  #zu([1], fig-plate, [板を $z$ 軸の正の側から見た図。$s$ は縁からの距離、$phi$ は板の上の面から測った角（$0 <= phi <= 2 pi$）。])

  この形に合わせて、新しい座標 $(u, w, z)$ を次の式で決めます（$u$ はすべての実数、$w >= 0$）。
  $ x = (u^2 - w^2) / 2, quad y = u w, quad z = z $

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　縁を除いて、$(u, w, z)$ が直交曲線座標であることを示しなさい。スケール因子 $h_u$、$h_w$、$h_z$ を求め、$h_u$ と $h_w$ を、縁からの距離 $s$ で表しなさい。また、$bold(e)_u times bold(e)_w = bold(e)_z$ を確かめなさい。],
    [(2)　$C$ を正の定数とします。$T = T_0 + C w$ が、板の上で $T_0$ になり、板の外で $nabla^2 T = 0$ を満たすことを示しなさい。また、熱の流れの密度の大きさを $s$ で表しなさい。縁から 0.10 mm のところでは、10 mm のところの何倍ですか。],
    [(3)　$x y$ 平面の上で、$w$ が一定の線と、$u$ が一定の線は、それぞれどんな曲線ですか。何本かずつ描き、熱の流れる向きを書き加えなさい。],
    [(4)　$w = sqrt(2 s) sin(phi \/ 2)$ となることを示しなさい。また、縁に近づくと、熱の流れの密度は限りなく大きくなります。それでも、縁から距離 $L$ までの板の両面に入る熱（奥行き 1 m あたり、1秒あたり）は、有限の値になります。その値を求めなさい。],
  )
]
