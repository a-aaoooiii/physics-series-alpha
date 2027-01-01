#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第9節と確認問題9.2、到達テスト4(4)は、物体を直接押すときの振幅を求める。ここは支える床が動き、抵抗力も床との速度の差で決まる。揺れが弱まる範囲と、そこでは抵抗が悪いほうにはたらくことを読み、支えるばねを選ぶ。

// 図1：床の上に、ばねと抵抗力の装置で支えられた機械
#let fig-mount = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // 床
  rect((-1.9, -0.28), (1.9, 0), fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.8pt))
  content((-2.0, -0.14), anchor: "east", lab(size: 8pt, fill: c.sub)[床])
  // ばね
  let zz = ((-0.65, 0), (-0.65, 0.14))
  for i in range(7) { zz.push((-0.65 + (if calc.rem(i, 2) == 0 { 0.17 } else { -0.17 }), 0.2 + i * 0.11)) }
  zz.push((-0.65, 0.92)); zz.push((-0.65, 1.05))
  line(..zz, stroke: (paint: c.blue, thickness: 0.9pt))
  content((-0.92, 0.52), anchor: "east", lab(fill: c.blue)[ばね $k$])
  // 抵抗力の装置（筒とピストン）
  line((0.65, 0), (0.65, 0.3), stroke: (paint: c.green, thickness: 0.9pt))
  line((0.43, 0.82), (0.43, 0.3), (0.87, 0.3), (0.87, 0.82), stroke: (paint: c.green, thickness: 0.9pt))
  line((0.48, 0.55), (0.82, 0.55), stroke: (paint: c.green, thickness: 1.6pt))
  line((0.65, 0.55), (0.65, 1.05), stroke: (paint: c.green, thickness: 0.9pt))
  content((0.98, 0.52), anchor: "west", lab(fill: c.green)[抵抗 $b$])
  // 機械
  rect((-1.1, 1.05), (1.1, 1.8), fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.9pt))
  content((0, 1.42), anchor: "center", lab(fill: c.orange)[機械 $m$])
  // 変位の矢印
  arr((2.5, 1.42), (2.5, 2.0), color: c.red, w: 0.9pt)
  line((1.2, 1.42), (2.65, 1.42), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  content((2.6, 1.75), anchor: "west", lab(fill: c.red)[$x$])
  arr((2.5, -0.14), (2.5, 0.44), color: c.red, w: 0.9pt)
  line((1.95, -0.14), (2.65, -0.14), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  content((2.6, 0.19), anchor: "west", lab(fill: c.red)[$y = Y cos omega t$])
})

#problem([7], level: "hyojun", title: [揺れる床から、機械を守る], fuda: "3-5, 3-7, 3-9", time: [35分], types: ([作図], [説明]))[
  床が、角振動数 $omega$、振幅 $Y$ で上下に揺れています。質量 $m$ の機械を、床に立てた軽いばね（ばね定数 $k$）と、抵抗力を出す装置で支えます（図1）。床と機械の位置を、床が静かなときの位置からの上向きのずれ $y = Y cos omega t$ と $x$ で表します。ばねの力はばねの伸び縮み $x - y$ で、抵抗力は床から見た機械の速度 $x' - y'$ で決まり、機械の運動方程式は次のとおりです。
  $ m x'' = -k (x - y) - b (x' - y') $
  重力は、床が静かなときのばねの力とつり合っているので、この式には現れません。$omega_0 = sqrt(k \/ m)$、$gamma = b \/ m$ とします。

  #zu([1], fig-mount, [揺れる床の上に、ばねと抵抗力の装置で支えられた機械。$x$、$y$ は、床が静かなときの位置からの上向きのずれ。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　十分に時間がたったあとの機械の揺れを $x = op("Re") [X upright(e)^(-ii omega t)]$ とします。$X$ を求め、機械と床の振幅の比が $ (abs(X) / Y)^2 = (omega_0^4 + gamma^2 omega^2) / ((omega_0^2 - omega^2)^2 + gamma^2 omega^2) $ となることを示しなさい。],
    [(2)　機械の振幅が床の振幅と等しくなる $omega$（$> 0$）を求めなさい。また、それより速い揺れでは $abs(X) \/ Y$ が1より小さくなること、そこでは抵抗が強い（$gamma$ が大きい）ほど $abs(X) \/ Y$ が大きくなることを示しなさい。],
    [(3)　横軸を $omega \/ omega_0$（0から3まで）、縦軸を $abs(X) \/ Y$ として、$gamma = 0.2 omega_0$ と $gamma = omega_0$ の場合のグラフを、1枚に描きなさい。],
    [(4)　振動数 10 Hz の床の揺れを、$1 \/ 10$ に弱めて機械に伝えたいとします。抵抗が弱いとして $gamma$ を無視すると、$omega_0$ を $omega$ の何倍にすればよいですか。そのときの $omega_0 \/ (2 pi)$ と、機械をのせただけでばねが縮む長さを求めなさい（$g = 9.8 space "m/s"^2$、$pi^2 = 9.87$、$sqrt(11) = 3.32$）。\ このばねに $gamma = 0.2 omega_0$ の抵抗をつけると、比は約 0.12 と、少し悪くなります。床の揺れが、0から 10 Hz までゆっくり速くなっていくとして、それでも抵抗をつける理由を説明しなさい。],
  )
]
