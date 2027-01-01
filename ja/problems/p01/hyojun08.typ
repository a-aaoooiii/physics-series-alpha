#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の到達テスト8(3) は、引き伸ばしたばねから離した物体の途中の速さを、摩擦の仕事から求める。ここは、すべってきてばねに当たる物体の最大の縮みを2次方程式で求め、ばねの力と静止摩擦の上限を比べて、はね返るかどうかと、最後に止まる場所を決める。

// 図1：壁につけた緩衝器（ばね）に、箱が当たった瞬間
#let fig-bumper = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  line((-0.3, 0), (6.2, 0), stroke: (paint: c.sub, thickness: 0.8pt))
  for k in range(0, 13) {
    line((-0.2 + k * 0.5, 0), (-0.4 + k * 0.5, -0.18), stroke: (paint: c.sub, thickness: 0.4pt))
  }
  // 壁
  rect((6.0, 0), (6.25, 1.25), fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.8pt))
  // ばね（自然の長さ：先が x = 3.6）
  let zz = ((3.6, 0.42), (3.85, 0.42))
  for i in range(8) {
    let x0 = 3.85 + i * 0.25
    zz.push((x0 + 0.125, if calc.rem(i, 2) == 0 { 0.62 } else { 0.22 }))
  }
  zz.push((5.85, 0.42))
  zz.push((6.0, 0.42))
  line(..zz, stroke: (paint: c.blue, thickness: 0.9pt))
  line((3.6, 0.2), (3.6, 0.64), stroke: (paint: c.blue, thickness: 1.2pt))
  content((4.8, 0.74), anchor: "south", lab(fill: c.blue)[$k = 98$~N/m])
  // 箱
  rect((1.9, 0.02), (3.6, 0.82), fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.9pt))
  content((2.75, 0.42), anchor: "center", lab(fill: c.orange)[$m = 1$~kg])
  arr((2.25, 1.08), (3.25, 1.08), color: c.red, w: 1.0pt)
  content((2.2, 1.08), anchor: "east", lab(fill: c.red)[速さ $v_0$])
})

#problem([8], level: "hyojun", title: [ばねの緩衝器と摩擦：どこで止まり、はね返るか], fuda: "1-9, 1-10", time: [35分])[
  床の上をすべってきた質量 $m = 1$~kg の箱が、壁に取りつけた緩衝器（ぶつかったときの衝撃をやわらげる装置）の先に、速さ $v_0 = 4.2$~m/s で当たりました（図1）。緩衝器は、ばね定数 $k = 98$~N/m の軽いばねです。箱はばねにつながれておらず、ばねを押し縮めるだけです。箱と床のあいだの摩擦は、次のようにはたらくとします。
  - 箱がすべっているとき（動摩擦）：大きさ $0.25 m g$ の摩擦力が、すべる向きと逆向きにはたらく。
  - 箱が止まっているとき（静止摩擦）：大きさ $0.5 m g$ までの摩擦力が、必要なだけはたらく。
  $g = 9.8 space "m/s"^2$ とします。

  #zu([1], fig-bumper, [壁に取りつけたばね（緩衝器、ばね定数 $k$）の先に、箱が速さ $v_0$ で当たった瞬間。このとき、ばねは自然の長さ。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　ばねがいちばん縮んだときの縮み $d$ を求めなさい。],
    [(2)　いちばん縮んだ瞬間、箱は止まります。そのあと箱は、はね返りますか、そこで止まったままですか。理由とともに答えなさい。],
    [(3)　箱が最後に止まる位置を求めなさい。位置は、自然の長さのときのばねの先から測ること。],
    [(4)　当たる速さ $v_0$ がいくらより大きいと、箱ははね返りますか。],
  )
]
