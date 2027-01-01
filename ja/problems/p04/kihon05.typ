#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題5.1・5.3・到達テスト4 は、投げる速さと角から、その後の運動を求める。ここは逆に、位置の記録（写真3枚）だけから、写した時間の間隔と速度を取り出す。差をとる式が、近似でなくちょうど成り立つことも示す。

// 図1：3枚の写真を1枚に重ねた図（1 m を 4 cm で描く）
#let fig-k05 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 3.6
  xy-axes(x0: 0, x1: 1.8, y0: 0, y1: 1.25, sx: s, sy: s, xt: (), yt: (), xl: [$x$（m）], yl: [$z$（m）])
  let ds = (paint: c.sub, thickness: 0.5pt, dash: "dashed")
  for (x, z) in ((0.80, 0.784), (1.60, 1.176)) {
    line((x * s, 0), (x * s, z * s), stroke: ds)
    line((0, z * s), (x * s, z * s), stroke: ds)
  }
  for (x, l) in ((0.80, [0.80]), (1.60, [1.60])) { content((x * s, -0.12), anchor: "north", lab(size: 8pt, l)) }
  for (z, l) in ((0.784, [0.784]), (1.176, [1.176])) { content((-0.12, z * s), anchor: "east", lab(size: 8pt, l)) }
  for (x, z, l) in ((0, 0, [1枚目]), (0.80, 0.784, [2枚目]), (1.60, 1.176, [3枚目])) {
    circle((x * s, z * s), radius: 0.11, fill: c.orange, stroke: none)
    content((x * s + 0.18, z * s + (if x == 0 { 0.16 } else { -0.1 })), anchor: if x == 0 { "south-west" } else { "north-west" }, lab(size: 8.5pt, l))
  }
})

#problem([5], level: "kihon", title: [3枚の写真から、時間の間隔と速度を読む], fuda: "4-5, 4-4", time: [15分])[
  飛んでいるボールを、同じ時間の間隔 $h$ で、続けて3枚写しました。水平に $x$ 軸、鉛直上向きに $z$ 軸をとり、1枚目のボールの位置を原点とすると、2枚目と3枚目の位置は図1のとおりです。カメラの設定を記録し忘れたので、$h$ はわかりません。空気の抵抗は無視し、重力の加速度の大きさを $g = 9.8 space "m/s"^2$ とします。

  #zu([1], fig-k05, [3枚の写真を重ねた図。ボールの位置は、1枚目が $(0, 0)$、2枚目が $(0.80, 0.784)$、3枚目が $(1.60, 1.176)$（単位は m）。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　重力だけを受けて飛ぶ物体の位置ベクトルは、$bold(g) = (0, -g)$ と定数のベクトル $bold(r)_0$、$bold(v)_0$ を使って $bold(r)(t) = bold(r)_0 + bold(v)_0 t + (1 \/ 2) bold(g) t^2$ と書けます。速度を $bold(v)(t)$ とするとき、次の2つの式が、どんな時刻 $t$ と間隔 $h$ でも、近似ではなくちょうど成り立つことを示しなさい。
      $ bold(r)(t + h) - 2 bold(r)(t) + bold(r)(t - h) = bold(g) h^2, quad (bold(r)(t + h) - bold(r)(t - h)) / (2 h) = bold(v)(t) $],
    [(2)　(1) の式を使って、間隔 $h$ と、2枚目を写した瞬間の速度を求めなさい。また、水平の位置だけからは $h$ が決まらない理由を説明しなさい。],
    [(3)　ボールが最高点に着くのは、2枚目の何秒後ですか。最高点の位置も求めなさい。],
  )
]
