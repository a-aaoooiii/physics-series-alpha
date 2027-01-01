#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：例題「アトウッドの器械」は自由度1。確認問題7.1・7.2 の一定の量は、運動量か角運動量。ここは自由度2の滑車で、運動量でも角運動量でもない一般化運動量が一定になり、それを使うと式を1本解くだけで動きが決まる。

// 図1：天井に固定した滑車と、右の糸にぶら下がる動く滑車
#let fig-k07 = cetz.canvas(length: 0.82cm, {
  import cetz.draw: *
  let str = (paint: c.sub.darken(30%), thickness: 0.8pt)
  let R = 0.8
  let q = 0.5
  line((-1.7, 1.2), (1.9, 1.2), stroke: (paint: c.sub, thickness: 1.6pt))
  line((0, 1.2), (0, 0), stroke: (paint: c.sub, thickness: 0.8pt))
  circle((0, 0), radius: R, fill: white, stroke: (paint: c.sub.darken(30%), thickness: 0.9pt))
  circle((0, 0), radius: 0.05, fill: c.sub, stroke: none)
  line((-R, 0), (-R, -1.5), stroke: str)
  line((R, 0), (R, -1.55), stroke: str)
  circle((R, -1.55), radius: q, fill: white, stroke: (paint: c.sub.darken(30%), thickness: 0.9pt))
  circle((R, -1.55), radius: 0.05, fill: c.sub, stroke: none)
  line((R - q, -1.55), (R - q, -3.3), stroke: str)
  line((R + q, -1.55), (R + q, -2.7), stroke: str)
  rect((-R - 0.42, -2.25), (-R + 0.42, -1.5), fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.9pt))
  rect((R - q - 0.37, -3.95), (R - q + 0.37, -3.3), fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.9pt))
  rect((R + q - 0.24, -3.15), (R + q + 0.24, -2.7), fill: c.green-l, stroke: (paint: c.green, thickness: 0.9pt))
  content((-R, -1.875), anchor: "center", lab(size: 8.5pt, fill: c.blue)[$4 m$])
  content((R - q, -3.625), anchor: "center", lab(size: 8.5pt, fill: c.orange)[$3 m$])
  content((R + q, -2.925), anchor: "center", lab(size: 8.5pt, fill: c.green)[$m$])
  content((-R + 0.5, -2.3), anchor: "north-west", lab(size: 8.5pt, fill: c.blue)[A])
  content((R - q - 0.45, -3.9), anchor: "south-east", lab(size: 8.5pt, fill: c.orange)[B])
  content((R + q + 0.32, -2.925), anchor: "west", lab(size: 8.5pt, fill: c.green)[C])
  arr((-R - 0.75, -1.45), (-R - 0.75, -2.35), color: c.blue, w: 0.9pt)
  content((-R - 0.85, -1.9), anchor: "east", lab(size: 8pt, fill: c.blue)[$x$（床から見て）])
  // y：動く滑車から見て、B がはじめの位置から下がった長さ（x と同じく、増える向きだけを示す）
  arr((R - q + 0.62, -3.05), (R - q + 0.62, -3.95), color: c.orange, w: 0.9pt)
  content((R - q + 0.74, -3.55), anchor: "west", lab(size: 8pt, fill: c.orange)[$y$（動く滑車から見て）])
})

#problem([7], level: "kihon", title: [つり合っているのに動き出す滑車], fuda: "12-7, 5-1", time: [25分], types: ([説明],))[
  天井に固定した滑車に糸をかけ、一方の端におもり A（質量 $4 m$）、もう一方の端に、別の滑車（動く滑車）をつるします。動く滑車にも糸をかけ、両端におもり B（質量 $3 m$）と C（質量 $m$）をつるします（図1）。滑車と糸は軽く、滑車はなめらかに回り、糸はのびず、たるみません。おもりは鉛直にだけ動きます。

  #zu([1], fig-k07, [左は $4 m$、右は $3 m + m = 4 m$ で、重さは同じに見える。矢印は $x$、$y$ が増える向き。])

  はじめの位置から、A が下がった長さを $x$、動く滑車から見て B が下がった長さを $y$ とします。はじめの位置で $U = 0$ とします。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　A、B、C の下向きの速度を $dot(x)$、$dot(y)$ で表し、ラグランジアンが次の式になることを示しなさい。また、循環座標と、それに対応する一定の量を答えなさい。
      $ L = m (4 dot(x)^2 - 2 dot(x) dot(y) + 2 dot(y)^2) + 2 m g y $],
    [(2)　おもりを支えていた手を、静かにはなします。(1) の一定の量を使って $dot(x)$ と $dot(y)$ の関係を求め、さらに $y$ のラグランジュ方程式だけを使って、$dot.double(x)$ と $dot.double(y)$ を求めなさい。A は上がりますか、下がりますか。],
    [(3)　(1) の一定の量は、3つのおもりの下向きの運動量を、どのように組み合わせたものですか。また、下向きの運動量の和が一定ではないことを、式で確かめなさい。(1) の一定の量がある理由を、$x$ だけをずらしたときに3つのおもりがどう動くかで説明しなさい。],
    [(4)　下の糸の張力 $N_1$ と、上の糸の張力 $N_2$ を求めなさい。A が (2) のように動く理由を、$N_2$ の大きさを使って説明しなさい。],
  )
]
