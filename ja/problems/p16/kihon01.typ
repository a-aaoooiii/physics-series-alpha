#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：例題「流線がまっすぐでも、循環がある」・確認問題1.2(2)・3.3 は、ずれの流れの循環を計算する。第2節の本文は、羽根車の2本の腕の角速度をずれの流れのまま求める。ここは、流れを「回転」と「伸び縮み」の和に分けて描き、もとの循環と羽根車の回転が、回転の分だけで決まることを説明する。
// 目次案からの変更：目安を 15分→20分（8点の矢印を2つの場について描くため）。

// 図1：ずれの流れ (y, 0)。8点の矢印（長さは 0.5 倍）と、原点の羽根車。1 目盛り 1.5 cm
#let fig-k01 = cetz.canvas(length: 1.45cm, {
  import cetz.draw: *
  for yy in (-1, 1) {
    line((-1.75, yy), (1.75, yy), stroke: (paint: c.line, thickness: 0.6pt, dash: "dashed"))
  }
  axes2(r: 1.55)
  // 羽根車
  line((-0.24, 0), (0.24, 0), stroke: (paint: c.ink, thickness: 1.5pt))
  line((0, -0.24), (0, 0.24), stroke: (paint: c.ink, thickness: 1.5pt))
  circle((0, 0), radius: 0.045, fill: white, stroke: (paint: c.ink, thickness: 0.8pt))
  content((-0.3, 0.12), anchor: "south-east", lab(size: 8pt)[羽根車])
  for (x, y) in ((1, 0), (-1, 0), (0, 1), (0, -1), (1, 1), (1, -1), (-1, 1), (-1, -1)) {
    if y != 0 { arr((x, y), (x + 0.5 * y, y), color: c.orange, w: 1.2pt) }
    circle((x, y), radius: 0.045, fill: c.ink, stroke: none)
  }
  content((1.06, 0.08), anchor: "south-west", lab(size: 8pt, fill: c.sub)[$(1, 0)$])
  content((0.06, 1.1), anchor: "south-west", lab(size: 8pt, fill: c.sub)[$(0, 1)$])
  content((1.0, 1.1), anchor: "south-west", lab(size: 8pt, fill: c.sub)[$(1, 1)$])
  content((-1.8, 1), anchor: "east", lab(size: 8pt, fill: c.orange)[速さ $a$])
  content((-1.8, -1), anchor: "east", lab(size: 8pt, fill: c.orange)[速さ $a$])
})

#problem([1], level: "kihon", title: [ずれの流れを、2つの流れに分ける], fuda: "16-1, 16-2", time: [20分], types: ([作図], [説明]))[
  水面の流れの速度が、$bold(E) = (a y, 0, 0)$ で表されるとします（図1）。$bold(E)$ は電場ではなく水の速度で、$a$ は正の定数（単位は 1/s）、座標の単位は m です。水は $x$ 軸に平行にまっすぐ流れ、$y$ が大きいほど速く流れます。この流れを、次の2つの流れの和とみます。
  $ bold(E) = bold(E)_upright(A) + bold(E)_upright(B), quad bold(E)_upright(A) = a / 2 (y, -x, 0), quad bold(E)_upright(B) = a / 2 (y, x, 0) $
  #zu([1], fig-k01, [ずれの流れ $(a y, 0, 0)$。原点のまわりの8点（黒い点）での速度を矢印（橙）で描いた。$x$ 軸の上では水は止まっている。原点に、小さな羽根車が置いてある。])
  羽根車は、長さの等しい2本の腕を直角に組んだ小さな十字で、$z$ 軸に平行な軸のまわりに自由に回ります。腕の1本ずつは、「両端の流れの速度の差の、腕に垂直な成分」を腕の長さで割った角速度で、流れに回されます。羽根車は、この2本の角速度の平均で回ります（反時計回りを正とします）。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　図1の8点 $(plus.minus 1, 0)$、$(0, plus.minus 1)$、$(plus.minus 1, plus.minus 1)$ に、$bold(E)_upright(A)$ の矢印と、$bold(E)_upright(B)$ の矢印を、それぞれ別の図に描きなさい。2つの流れがどんな動きかを、それぞれ言葉で説明しなさい。],
    [(2)　$op("rot") bold(E)_upright(A)$ を求めなさい。また、$bold(E)_upright(B) = nabla f$ となる関数 $f$ を1つ見つけなさい。それを使って、$x y$ 平面のどんな閉じた道でも、もとの流れ $bold(E)$ の循環が、$bold(E)_upright(A)$ の循環に等しいことを説明しなさい。],
    [(3)　原点に置いた羽根車の、$x$ 軸の向きの腕と $y$ 軸の向きの腕は、$bold(E)_upright(A)$ と $bold(E)_upright(B)$ から、それぞれどんな角速度で回されますか。もとの流れの流線がまっすぐなのに羽根車が回る理由を、その結果から説明しなさい。],
  )
]
