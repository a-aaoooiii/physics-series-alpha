#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：例題「地球と火星」と確認問題6.2 は、離れた2つのできごとの順番や、同時になる系を求める。ここは斜めの光が当たるできごとの列を時空図の1本の線とみて、それが全部同時になる系で光がどこから来るか、振動数がどうなるかまで追う。

// 図1：スクリーンに斜めに当たる平面の光。sinθ = 0.60、進む向き (0.60, −0.80)、光の面の向き (0.80, 0.60)
#let fig-slant = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  line((-1.6, 0), (6.4, 0), stroke: 1.6pt + c.ink)
  for k in range(0, 16) { line((-1.5 + 0.52 * k, 0), (-1.68 + 0.52 * k, -0.16), stroke: (paint: c.sub, thickness: 0.4pt)) }
  content((6.5, 0), anchor: "west", lab(size: 8pt)[スクリーン（$x$ 軸）])
  // 光の面（いまと、少しあと）
  let L = 2.9
  line((0, 0), (0.8 * L, 0.6 * L), stroke: 1.8pt + c.orange)
  line((2.0, 0), (2.0 + 0.8 * L, 0.6 * L), stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  for f in (0.35, 0.85) {
    let (px, py) = (0.8 * L * f, 0.6 * L * f)
    arr((px, py), (px + 0.6 * 0.95, py - 0.8 * 0.95 * 1.0), color: c.orange, w: 1.0pt, s: 0.45)
  }
  content((0.8 * L + 0.02, 0.6 * L + 0.05), anchor: "south", lab(size: 8pt, fill: c.orange)[光のパルス])
  content((2.0 + 0.8 * L, 0.6 * L + 0.05), anchor: "south", lab(size: 8pt, fill: c.orange)[少しあと])
  arr((0.1, -0.42), (1.9, -0.42), color: c.red, w: 1.0pt)
  content((1.0, -0.58), anchor: "north", lab(size: 8pt, fill: c.red)[当たる場所が動く向き])
  // 法線と角
  line((-0.95, 0), (-0.95, 2.05), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  content((-0.95, 2.1), anchor: "south", lab(size: 8pt, fill: c.sub)[法線（$y$ の向き）])
  line((-0.95, 0), (-0.95 - 0.6 * 1.9, 0.8 * 1.9), stroke: (paint: c.orange, thickness: 0.8pt))
  arr((-0.95 - 0.6 * 1.9, 0.8 * 1.9), (-0.95 - 0.6 * 0.7, 0.8 * 0.7), color: c.orange, w: 0.8pt, s: 0.4)
  arc((-0.95, 0), start: 90deg, stop: 90deg + calc.asin(0.6), radius: 0.95, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((-1.27, 1.05), anchor: "south", lab[$theta$])
})

#problem([6], level: "hyojun", title: [斜めの光が、スクリーンの上を走る], fuda: "29-5, 29-6, 29-7", time: [30分], types: ([作図], [説明]))[
  慣性系 S に止まった広くて平らなスクリーンが、$y = 0$ の面にあります。薄い板のような平面の光のパルスが、$y > 0$ の側から、スクリーンの法線と角 $theta$ をなして当たります（図1）。$sin theta = 0.60$、$cos theta = 0.80$ で、光の速度は $(u_x, u_y) = (c sin theta, -c cos theta)$ です。パルスは、時刻0に $x = 0$ に当たります。

  #zu([1], fig-slant, [斜めに当たる光のパルス。光が当たる場所は、スクリーンの上を $+x$ の向きに動いていく。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　スクリーンの上で、光が当たる場所の動く速さは、$c$ の何倍ですか。それが $c$ をこえても、「物も信号も光より速くは進めない」ことに反しないわけを説明しなさい。],
    [(2)　$x$ 軸の上で 10 m 離れた2つの場所に、光が当たる2つのできごとの不変間隔を求め、時間的・空間的・光的のどれかを答えなさい。$x$ 軸の上の各点に光が当たるできごとの列を、S の時空図にかきなさい。それらがすべて同時になる慣性系 S′ の $beta$ と、S′ で測った2つのできごとの距離も求めなさい。],
    [(3)　S′ では、光はどの向きから来ますか。速度の合成の式で求め、(2) の結果と合うことを確かめなさい。],
    [(4)　パルスの代わりに、同じ向きに進む振動数 $f$ の平面波を当てます。S で、$n$ 番目の山が位置 $x$ に当たる時刻は $t = n \/ f + (x sin theta) \/ c$ です。S′ の原点に止まってスクリーンの前を走る人が受ける光の振動数を、受ける山の間隔から求めなさい。それをもとに、「スクリーンに斜めに当たる光は、どれも、走りながら正面から受けた光と同じものだ」という言い方の意味を説明しなさい。],
  )
]
