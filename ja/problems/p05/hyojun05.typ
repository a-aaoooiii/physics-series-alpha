#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題5.2（穴に通したひも）は、半径を変えた2つの円運動をくらべる。第4巻の確認問題11.3 は F = −kr の解とエネルギーまで。ここは角運動量・面積速度・楕円の面積・1周の時間の4つを照らし合わせ、出発の速さを変えたときの道すじを読む。

// 図1：O に引かれる小物体の出発点と速度
#let fig-start = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 5.0
  line((-1.2, 0), (4.0, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.7), (0, 2.1), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$（m）])
  content((0, 2.16), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$（m）])
  circle((0, 0), radius: 0.06, fill: c.ink, stroke: none)
  content((-0.1, -0.1), anchor: "north-east", lab[O])
  circle((0.5 * s, 0), radius: 0.11, fill: c.orange, stroke: none)
  content((0.5 * s, -0.16), anchor: "north", lab(size: 8pt, fill: c.sub)[$0.50$])
  arr((0.5 * s, 0.11), (0.5 * s, 1.35), color: c.green, w: 1.2pt)
  content((0.5 * s + 0.1, 0.85), anchor: "west", lab(fill: c.green)[速度 $0.60$~m/s])
  arr((0.5 * s - 0.11, 0), (0.5 * s - 1.35, 0), color: c.red, w: 1.2pt)
  content((0.5 * s - 0.85, 0.16), anchor: "south", lab(fill: c.red)[$-k bold(r)$])
})

#problem([5], level: "hyojun", title: [ばねの力で引かれて、楕円をえがく], fuda: "5-5", time: [35分], types: ([作図],))[
  なめらかな水平面の上に原点 O をとり、面の上に $x$ 軸と $y$ 軸をとります。質量 $m$ の小物体が、水平の向きには、いつも O に向かう力だけを受けて動きます。力の大きさは O からの距離に比例し、O から小物体への位置ベクトルを $bold(r)$ とすると、$bold(F) = -k bold(r)$ と書けます。$m = 0.50$~kg、$k = 2.0$~N/m とします。

  小物体は、時刻0に点 $(0.50, 0)$ を、速度 $(0, 0.60)$ で通ります（位置の単位は m、速度の単位は m/s。図1）。

  #zu([1], fig-start, [時刻0の小物体。力（赤）はいつも O を向き、大きさは O からの距離に比例する。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　運動方程式を $x$ 成分と $y$ 成分に分けて解き、時刻 $t$ での位置を求めなさい。道すじが楕円になることを示して図に描き、1周にかかる時間を求めなさい。],
    [(2)　O のまわりの角運動量の大きさと面積速度を、時刻0の位置と速度から求めなさい。また、面積速度が「楕円の面積を1周の時間で割ったもの」に等しいことを確かめなさい。横と縦の半分の幅が $a$、$b$ の楕円の面積が $pi a b$ であることは使ってかまいません。],
    [(3)　道すじの上で O にいちばん近い点はどこですか。そこでの速さを角運動量の保存から求め、(1) の解から求めた速さと一致することを確かめなさい。],
    [(4)　出発点と速度の向きはそのままで、出発の速さ $v_0$ だけを変えます。道すじが円になる $v_0$ を求めなさい。$v_0$ をそれより大きくすると、O にいちばん近い点はどこになりますか。また、1周の時間は $v_0$ によって変わりますか。],
    [(5)　太陽のまわりを回る惑星の道すじも楕円ですが、太陽は楕円の中心からずれたところにあります。ここでの O は楕円の中心にあります。それでも、どちらの運動でも面積速度が一定になる理由を説明しなさい。],
  )
]
