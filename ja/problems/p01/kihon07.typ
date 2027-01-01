#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：例題「押される2つの箱」・確認問題7.3・到達テスト6 は、外から押す（引く）力で、2つの物体が一緒に動く。ここは2台が内側の力（ロープ）だけで引き合い、引く力の時間変化がわからないまま、運動方程式を時刻で積分して、出会う位置が引き方によらないことを示す。

// 図1：なめらかな床の上の台車 A（人が乗る）と台車 B。1 m を 0.8 cm で描く（A と B の印のあいだが 8 m）
#let fig-k07 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let wheel(x) = circle((x, 0.13), radius: 0.13, fill: white, stroke: (paint: c.ink, thickness: 0.7pt))
  line((-0.6, 0), (8.3, 0), stroke: (paint: c.ink, thickness: 1pt))
  // 台車 A と人
  rect((0, 0.26), (1.4, 0.78), fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.9pt), radius: 2pt)
  wheel(0.3); wheel(1.1)
  rect((0.5, 0.78), (0.9, 1.72), fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.9pt), radius: 2pt)
  circle((0.7, 1.97), radius: 0.22, fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.9pt))
  // 台車 B
  rect((6.5, 0.26), (7.7, 0.72), fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.9pt), radius: 2pt)
  wheel(6.8); wheel(7.4)
  // ロープ（人の手から、B に立てた柱へ。水平に張る）
  line((6.62, 0.72), (6.62, 1.3), stroke: (paint: c.blue, thickness: 1.6pt))
  line((0.9, 1.2), (6.62, 1.2), stroke: (paint: c.ink, thickness: 0.8pt))
  content((3.6, 1.27), anchor: "south", lab[ロープ（軽い）])
  // 台車の札
  content((0.7, 2.3), anchor: "south", lab[A（人をふくめて 60 kg）])
  content((6.75, 0.82), anchor: "south-west", lab[B（20 kg）])
  // 位置の印と距離
  for (xx, tt) in ((0.7, [$x = 0$]), (7.1, [$x = 8$~m])) {
    line((xx, -0.08), (xx, -0.3), stroke: (paint: c.sub, thickness: 0.6pt))
    content((xx, -0.36), anchor: "north", lab(size: 8pt, fill: c.sub, tt))
  }
  arr((0.75, -1.0), (7.05, -1.0), color: c.sub, w: 0.6pt, s: 0.45)
  arr((7.05, -1.0), (0.75, -1.0), color: c.sub, w: 0.6pt, s: 0.45)
  line((0.7, -0.78), (0.7, -1.12), stroke: (paint: c.sub, thickness: 0.4pt))
  line((7.1, -0.78), (7.1, -1.12), stroke: (paint: c.sub, thickness: 0.4pt))
  content((3.9, -1.08), anchor: "north", lab(size: 8pt, fill: c.sub)[8 m])
  // 正の向き
  arr((5.6, 1.85), (7.0, 1.85), color: c.blue, w: 0.9pt)
  content((5.5, 1.85), anchor: "east", lab(fill: c.blue)[正の向き])
})

#problem([7], level: "kihon", title: [ロープでたぐり寄せる2台の台車：どこで出会うか], fuda: "1-7, 1-8", time: [15分], types: ([説明],))[
  なめらかな（摩擦のない）水平な床の上に、台車 A と台車 B が、8 m 離れて止まっています（図1）。A には人が乗っていて、人と A を合わせた質量は 60 kg、B の質量は 20 kg です。人は、B に結んで水平に張った軽い（質量を無視できる）ロープを、手でたぐり寄せるように引きます。引く強さは時刻とともに変わり、どう変わるかはわかりません。空気の抵抗は無視します。

  #zu([1], fig-k07, [なめらかな床の上の台車 A（人が乗っている）と台車 B。人は、B に結んだロープを引く。])

  A から B へ向かう向きを正とし、はじめの A の位置を原点、はじめの B の位置を $x = 8$~m とします。人と A をひとまとまりの物体と見て「A」と呼びます。A と B は、2台を結ぶ直線の上だけを動きます。ロープは軽いので、ロープが人を引く力と、ロープが B を引く力は、どちらも同じ大きさ $T(t)$ です（$T(t) >= 0$。このことは使ってかまいません）。質量は kg、位置は m、速度は m/s で測った数とします。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　A と B の加速度を $a_A$、$a_B$ として、A と B の運動方程式を、$T(t)$ を使って書きなさい。],
    [(2)　A と B の速度を $v_A$、$v_B$、位置を $x_A$、$x_B$ とします。$60 v_A + 20 v_B = 0$ がどの時刻でも成り立つことを示しなさい。さらに、$60 x_A + 20 x_B$ が時刻によらず一定であることを示しなさい。],
    [(3)　A と B が出会う位置と、それまでに A と B がそれぞれ動く距離を求めなさい。また、出会う位置が、人がどのように引いても（$T(t)$ がどんな形でも）変わらない理由を説明しなさい。],
  )
]
