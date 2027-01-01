#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題7.2 は同じ場面で、体重計が人を押す力 N を数で求める。ここは人・体重計（質量あり）・床・地球のあいだの力をすべて描き分け、作用反作用の組と、運動方程式から決まる関係を区別して、体重計の表示がどの法則の組み合わせで決まるかを説明する。
// 設計書からの変更：目安を 10分→15分（体重計の質量を入れ、床が体重計を押す力まで問うため）。

// 図1：エレベーターの床に体重計、その上に人。エレベーターは上向きの加速度 a で上がる
#let fig-k06 = cetz.canvas(length: 0.8cm, {
  import cetz.draw: *
  // エレベーターの箱とつり綱
  rect((0, 0), (3.4, 3.3), stroke: (paint: c.sub, thickness: 0.8pt))
  line((1.7, 3.3), (1.7, 3.9), stroke: (paint: c.sub, thickness: 0.8pt))
  line((0, 0), (3.4, 0), stroke: (paint: c.ink, thickness: 1.6pt))
  content((3.5, 0.0), anchor: "west", lab(fill: c.sub)[床])
  // 体重計
  rect((0.95, 0), (2.45, 0.26), fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.8pt), radius: 1.5pt)
  // 人（からだと頭）
  rect((1.38, 0.26), (2.02, 1.95), fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.9pt), radius: 3pt)
  circle((1.7, 2.3), radius: 0.3, fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.9pt))
  // 札
  line((2.3, 0.13), (3.0, 0.62), stroke: (paint: c.sub, thickness: 0.5pt))
  content((3.5, 0.75), anchor: "west", lab[体重計（質量 $M$）])
  line((2.02, 1.4), (3.0, 1.55), stroke: (paint: c.sub, thickness: 0.5pt))
  content((3.5, 1.62), anchor: "west", lab[人（質量 $m$）])
  // 加速度の矢印と、正の向き
  arr((-0.55, 1.1), (-0.55, 2.4), color: c.blue, w: 1.1pt)
  content((-0.7, 1.75), anchor: "east", lab(fill: c.blue)[加速度 $a$])
  content((-0.7, 1.25), anchor: "east", lab(fill: c.sub)[（上向き）])
})

#problem([6], level: "kihon", title: [力の組を見分ける：加速するエレベーターの中の人], display: [力の組を見分ける：\ 加速するエレベーターの中の人], fuda: "1-7", time: [15分], types: ([作図], [説明]))[
  エレベーターの床に質量 $M$ の体重計を置き、その上に質量 $m$ の人が乗っています（図1）。エレベーターは、上向きに一定の大きさ $a$ の加速度で加速しながら上がっていて、人と体重計は、エレベーターと一緒に動きます。体重計は、上に乗ったものが体重計を押す力の大きさを表示するものとします。重力加速度の大きさを $g$ とし、鉛直上向きを正の向きとします。

  #zu([1], fig-k06, [エレベーターの床の上の体重計と人。エレベーターは、上向きの加速度 $a$ で上がっている。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　人にはたらく力と、体重計にはたらく力を、物体ごとに分けて図に描きなさい。それぞれの力が「何が何におよぼす力か」も書きなさい。],
    [(2)　(1) で挙げた力のそれぞれについて、作用と反作用の組になる相手の力を答えなさい（相手の力は、床や地球にはたらくこともあります）。],
    [(3)　体重計の表示を、$m$、$g$、$a$ で表しなさい。途中で、作用反作用の法則を使ったところと、運動方程式を使ったところを区別して書きなさい。また、床が体重計を押す力の大きさを求めなさい。$a = 0.98 space "m/s"^2$、$g = 9.8 space "m/s"^2$ のとき、体重計の表示は、エレベーターが止まっているときの何倍ですか。],
  )
]
