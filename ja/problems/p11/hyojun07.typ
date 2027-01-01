#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の確認問題9.1 は、重力だけの深い水の波で、位相速度と群速度の比が一定になる場合。ここは、短い波で速くなる項が加わり、いちばんおそい波がある場合。流れの中で止まって見える波が2つあり、並ぶ側が群速度で決まる。

// 図1：流れる水の表面に、流れに直角にふれさせた細い棒（横から見た図）
#let fig-stream = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  rect((-4.6, -1.0), (4.6, 0), fill: c.blue-l, stroke: none)
  line((-4.6, 0), (4.6, 0), stroke: (paint: c.blue, thickness: 1.0pt))
  circle((0, 0.06), radius: 0.11, fill: c.orange, stroke: none)
  content((0.18, 0.2), anchor: "south-west", lab(size: 8.5pt, fill: c.orange)[細い棒（紙面に垂直）])
  for x in (-3.4, -0.7, 2.0) { arr((x, -0.32), (x + 1.3, -0.32), color: c.blue, w: 1.0pt) }
  content((-0.05, -0.5), anchor: "north", lab(size: 8.5pt, fill: c.blue)[流れの速さ $U$])
  content((-3.4, 0.2), anchor: "south", lab(size: 8.5pt)[上流側])
  content((3.9, 0.2), anchor: "south", lab(size: 8.5pt)[下流側])
})

#problem([7], level: "hyojun", title: [流れの中に立つさざ波], fuda: "11-4, 11-9", time: [40分], types: ([説明],))[
  ゆるい流れの水面に細い棒をふれさせると、棒の上流側と下流側に、波長の違う波が、岸から見て止まったまま並ぶことがあります（図1）。このわけを調べます。

  #zu([1], fig-stream, [流れる水を横から見た図。棒は、流れに直角に、水面にふれている。])

  水面の波には、重力と、水面を平らに保とうとする性質（表面張力）がはたらきます。波長に比べて十分に深い水では、角振動数 $omega$ と波数 $k$ の関係（分散関係）は
  $ omega^2 = g k + beta k^3 $
  です。$g = 9.8$~m/s² は重力加速度、$beta$ は水の性質で決まる定数で、$beta = 7.4 times 10^(-5)$~m³/s² とします。$sqrt(g \/ beta) approx 364$~rad/m、$(4 g beta)^(1 \/ 4) approx 0.232$~m/s を使ってかまいません。水の粘りけは無視します。

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$k_0 = sqrt(g \/ beta)$、$kappa = k \/ k_0$、$v_"min" = (4 g beta)^(1 \/ 4)$ とおくと、位相速度 $v_"p"$ が次の式で書けることを示しなさい。
      $ v_"p"^2 = v_"min"^2 / 2 (kappa + 1 / kappa) $
      また、位相速度がいちばん小さい波の、波長と速さを求めなさい。],
    [(2)　群速度 $v_"g"$ について、$v_"g" = v_"p" + k dif v_"p" \/ upright(d) k$ が成り立つことを示し、$v_"g" \/ v_"p"$ を $kappa$ の式で表しなさい。$kappa < 1$、$kappa = 1$、$kappa > 1$ のとき、$v_"g"$ と $v_"p"$ はどちらが大きいですか。],
    [(3)　一様な速さ $U = sqrt(5 \/ 4) thin v_"min" approx 0.26$~m/s の流れに、細い棒を、流れに直角に、水面にふれさせておきます。棒からは、流れに平行に、上流へ向かう波も下流へ向かう波も出ていきます。岸から見て、山の位置が動かない波の波長を、すべて求めなさい。],
    [(4)　(3) のそれぞれの波は、棒の上流側と下流側の、どちらに並びますか。波のかたまりが進む速さを使って説明しなさい。また、流れの速さが $v_"min"$ より小さいとき、このような波はどうなりますか。],
  )
]
