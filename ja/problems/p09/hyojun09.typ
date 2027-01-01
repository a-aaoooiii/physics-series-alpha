#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第9節 ステップ1・2と到達テスト7(1) は、両端を壁に固定した列。確認問題9.2 は cos(nθ) が固定した列に使えない理由。ここは壁につながない列で、端の外に仮のおもりを置いて形を決め、ばねの伸びに注目して、固定した列と同じ角振動数になる理由を示す。

// 図1：壁につながない N = 4 の列。端の外の仮のおもり（破線）と、ばねの伸び y1〜y3
#let fig-free = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let d = 1.95
  let r = 0.24
  let spring(x0, x1, st) = {
    let n = 8
    let pts = ((x0, 0), (x0 + 0.12, 0))
    for j in range(n) { pts.push((x0 + 0.12 + (x1 - x0 - 0.24) * (j + 0.5) / n, if calc.rem(j, 2) == 0 { 0.12 } else { -0.12 })) }
    pts.push((x1 - 0.12, 0))
    pts.push((x1, 0))
    line(..pts, stroke: st)
  }
  for i in range(1, 4) { spring(i * d + r, (i + 1) * d - r, (paint: c.ink, thickness: 0.7pt)) }
  for i in (0, 4) { spring(i * d + r, (i + 1) * d - r, (paint: c.line, thickness: 0.7pt)) }
  for i in range(1, 5) {
    circle((i * d, 0), radius: r, fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.9pt))
    content((i * d, 0), lab(size: 8.5pt, fill: c.blue)[#i])
    arr((i * d, 0.42), (i * d + 0.55, 0.42), color: c.red, w: 1.0pt)
    content((i * d + 0.2, 0.52), anchor: "south", lab(size: 8.5pt, fill: c.red)[$x_#i$])
  }
  for i in (0, 5) {
    circle((i * d, 0), radius: r, fill: white, stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
    content((i * d, 0), lab(size: 8.5pt, fill: c.sub)[#i])
  }
  for i in range(1, 4) { content(((i + 0.5) * d, -0.25), anchor: "north", lab(size: 8.5pt, fill: c.green)[伸び $y_#i$]) }
  content((0, -0.36), anchor: "north", lab(size: 8pt, fill: c.sub)[仮のおもり])
  content((5 * d, -0.36), anchor: "north", lab(size: 8pt, fill: c.sub)[仮のおもり])
})

#problem([9], level: "hyojun", title: [両端が自由な列と、壁につないだ列は双子], fuda: "9-9", time: [40分], types: ([説明],))[
  質量 $m$ の $N$ 個のおもりを、ばね定数 $k$ の $N - 1$ 本のばねで一直線につなぎ、なめらかで水平な台の上に置きます。壁にはつながないので、両端のおもりには、ばねが1本ずつしかついていません。つり合いの位置からのずれを $x_1$、…、$x_N$ とします。中のおもり（$n = 2, dots, N - 1$）の運動方程式は、次のとおりです。
  $ m x''_n = k (x_(n + 1) - 2 x_n + x_(n - 1)) $

  #zu([1], fig-free, [壁につながない $N = 4$ の列。破線の丸は、(1) で考える仮のおもり。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　端の外に、いつも $x_0 = x_1$、$x_(N + 1) = x_N$ となるように動く仮のおもりを考えます。こう決めると、両端のおもりの運動方程式も、中のおもりと同じ形に書けることを示しなさい。次に、$x_n = cos (n - 1 \/ 2) theta$ がこの列の基準振動の形になるような $theta$（$0 <= theta < pi$）を $N$ 個求め、角振動数を答えなさい。],
    [(2)　$N = 4$ のとき、$m omega^2 \/ k$ の値を4つ求めなさい。両端を壁に固定した3つのおもりの列の値 $2 - sqrt(2)$、$2$、$2 + sqrt(2)$ と比べて、気づくことを答えなさい。],
    [(3)　(2) で気づいたことが偶然でないことを、一般の $N$（$N >= 2$）で示します。ばねの伸び $y_n = x_(n + 1) - x_n$（$n = 1, dots, N - 1$）が従う運動方程式を求め、端の条件 $y_0 = 0$、$y_N = 0$ も確かめて、両端を壁に固定した $N - 1$ 個のおもりの列と比べなさい。],
    [(4)　壁につながない列だけにある $omega = 0$ の動きが、伸びの列に現れない理由を説明しなさい。また、(1) の形 $x_n = cos (n - 1 \/ 2) theta$ から伸び $y_n$ を計算し、(3) の列の基準振動の形になっていることを確かめなさい。],
  )
]
