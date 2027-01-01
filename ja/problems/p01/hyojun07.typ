#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の例題「押される2つの箱」・確認問題7.3・到達テスト6は、摩擦のない床の上で、くっついた（糸でつないだ）2つの物体が一緒に動くときの押し合う力を扱う。ここは重ねた箱と板のあいだの静止摩擦の上限から、いっしょに動ける条件を求め、すべり出したあとの2つの運動を別々に積分して、ずれを追う。

// 図1：板と箱。前向き（右）に板を引く
#let fig-stack = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  line((-0.4, 0), (6.6, 0), stroke: (paint: c.sub, thickness: 0.8pt))
  for k in range(0, 14) {
    line((-0.3 + k * 0.5, 0), (-0.5 + k * 0.5, -0.18), stroke: (paint: c.sub, thickness: 0.4pt))
  }
  rect((0, 0.02), (5, 0.34), fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.9pt))
  content((3.3, 0.18), anchor: "center", lab(fill: c.blue)[板 $M = 3$~kg])
  rect((1.25, 0.34), (1.75, 0.84), fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.9pt))
  content((1.5, 0.92), anchor: "south", lab(fill: c.orange)[箱 $m = 1$~kg])
  arr((5, 0.18), (6.2, 0.18), color: c.red, w: 1.1pt)
  content((6.25, 0.3), anchor: "south-west", lab(fill: c.red)[$F$])
  // 距離 L（板の後ろの端から箱まで）
  line((0, 0.34), (0, 1.55), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  line((1.5, 1.38), (1.5, 1.55), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  line((0, 1.48), (1.5, 1.48), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((0.75, 1.55), anchor: "south", lab[$L$])
  arr((4.9, 1.2), (5.9, 1.2), color: c.sub, w: 0.7pt)
  content((4.85, 1.2), anchor: "east", lab(size: 8pt, fill: c.sub)[前（正の向き）])
})

#problem([7], level: "hyojun", title: [重ねた箱：いっしょに動くか、すべるか], fuda: "1-7, 1-8", time: [35分])[
  なめらかな床の上に質量 $M = 3$~kg の板を置き、その上に質量 $m = 1$~kg の小さな箱をのせます。箱は、板の後ろの端から $L = 0.49$~m のところにあります（小さいので、点とみなします）。時刻 $t = 0$ に、止まっている板を、前向きに一定の力 $F$ で引きはじめます（図1）。箱と板のあいだの摩擦は、高校の物理と同じく、次のようにはたらくとします（斜体の $N$ は、箱と板が押し合う力の大きさで、単位の N とは別のものです）。
  - 箱が板に対してすべっていないとき（静止摩擦）：大きさ $0.4 N$ まで、必要なだけはたらく。
  - 箱が板に対してすべっているとき（動摩擦）：大きさ $0.2 N$ で、板に対してすべる向きと逆向きにはたらく。
  床と板のあいだの摩擦は無視し、$g = 9.8 space "m/s"^2$、前向きを正とします。

  #zu([1], fig-stack, [なめらかな床の上の板と、その上の箱。板を前向きに一定の力 $F$ で引く。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　箱と板がいっしょに動くとき、加速度と、箱にはたらく摩擦力を $F$ で表しなさい。摩擦力はどちら向きですか。また、いっしょに動ける $F$ の上限を求めなさい。],
    [(2)　$F = 19.6$~N のとき、箱と板の加速度をそれぞれ求めなさい。],
    [(3)　(2) のとき、箱が板の後ろの端から落ちる時刻を求めなさい。また、それまでに、箱と板は床に対してそれぞれ何 m 進みますか。],
    [(4)　$F$ を (1) の上限からほんの少しだけ大きくすると、箱の加速度と板の加速度は、上限ちょうどのときと比べて、それぞれどう変わりますか。理由とともに説明しなさい。],
  )
]
