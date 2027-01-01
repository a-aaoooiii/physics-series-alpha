#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第3節 ステップ5・確認問題4.4 は、微分方程式 x″ = −ω²x の解の全体がベクトル空間（2次元）になることを扱う。ここは、ばねの列のつり合いから出る数列の漸化式で同じ構造を見つけ、基底の選び方で、力がどこまで届くかを読む。

// 図1：床ともつながれたおもりの列。上は、となりどうしのばね（k）、下は、床に固定した留め具とのばね（k/2）
#let fig-chain = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let zig(x0, x1, y, amp, n, col) = {
    let lead = 0.12
    let pts = ((x0, y), (x0 + lead, y))
    let w = (x1 - x0 - 2 * lead) / n
    for i in range(n) { pts.push((x0 + lead + (i + 0.5) * w, y + if calc.rem(i, 2) == 0 { amp } else { -amp })) }
    pts.push((x1 - lead, y))
    pts.push((x1, y))
    line(..pts, stroke: (paint: col, thickness: 0.8pt))
  }
  let dx = 2.25
  let w = 0.32
  // 床
  line((-1.75, -0.62), (3 * dx + 1.75, -0.62), stroke: (paint: c.sub, thickness: 0.8pt))
  for i in range(27) { line((-1.65 + i * 0.38, -0.62), (-1.82 + i * 0.38, -0.78), stroke: (paint: c.sub, thickness: 0.4pt)) }
  for n in range(4) {
    let x = n * dx
    // 床とのばね
    line((x - 1.3, -0.62), (x - 1.3, -0.12), stroke: (paint: c.ink, thickness: 1.6pt))
    zig(x - 1.3, x - 0.08, -0.32, 0.09, 8, c.orange)
    line((x - 0.08, -0.32), (x - 0.08, 0.05), stroke: (paint: c.orange, thickness: 0.8pt))
    // となりとのばね
    zig(x + w, x + if n < 3 { dx - w } else { 1.45 }, 0.33, 0.12, 10, c.blue)
    rect((x - w, 0.02), (x + w, 0.64), fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.8pt))
    content((x, 0.33), lab[#n])
  }
  content((3 * dx + 1.55, 0.33), anchor: "west", lab[…])
  arr((-1.25, 0.33), (-w - 0.03, 0.33), color: c.red, w: 1.3pt)
  content((-1.3, 0.33), anchor: "east", lab(fill: c.red)[手])
  content((dx / 2, 0.5), anchor: "south", lab(size: 8pt, fill: c.blue)[$k$])
  content((dx - 0.72, -0.21), anchor: "south", lab(size: 8pt, fill: c.orange)[$k \/ 2$])
  // ずれ
  arr((2 * dx, 0.86), (2 * dx + 0.62, 0.86), color: c.green, w: 1pt)
  line((2 * dx, 0.7), (2 * dx, 1.02), stroke: (paint: c.green, thickness: 0.7pt))
  content((2 * dx + 0.68, 0.88), anchor: "west", lab(size: 8pt, fill: c.green)[ずれ $u_2$])
})

#problem([2], level: "hyojun", title: [力は、ばねの列をどこまで届くか], fuda: "8-1, 8-3, 8-4", time: [35分], types: ([説明],))[
  なめらかな床の上に、おもり $0, 1, 2, dots$ が一直線に並んでいます。となりどうしのおもりは、ばね定数 $k$ の同じばねでつながれています。どのおもりも、床に固定した留め具とも、ばね定数 $k \/ 2$ のばねでつながれています（図1）。ばねはどれも列の向きに伸び縮みし、おもりがすべてもとの位置にあるとき、どのばねも自然の長さです。

  おもり0を手で押して、もとの位置から右へ $d$ だけずらして止めると、先のおもりも少しずつずれて、全体がつり合います。おもり $n$ のもとの位置からのずれを、右向きを正として $u_n$ とします（$u_0 = d$）。

  #zu([1], fig-chain, [床ともつながれたおもりの列。となりどうしのばね（青）はばね定数 $k$、床に固定した留め具とのばね（橙）はばね定数 $k \/ 2$。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　両どなりのあるおもり $n$ のつり合いから、$u_(n + 1) - (5 \/ 2) u_n + u_(n - 1) = 0$ を示しなさい。また、この式を $n = 1, 2, 3, dots$ のすべてで満たす数列 $(u_0, u_1, u_2, dots)$ の全体が、2次元のベクトル空間であることを示しなさい。],
    [(2)　(1) の式を満たす数列のうち、$u_n = r^n$（$r$ は0でない数）の形のものをすべて求めなさい。また、それらが (1) のベクトル空間の基底であることを示しなさい。],
    [(3)　おもり4を、もとの位置に固定します。$u_1$、$u_2$、$u_3$ を $d$ で表しなさい。],
    [(4)　固定するおもりを、ずっと先のおもり $N$ に変えます。$N$ を限りなく大きくすると、$u_n$ は $d \/ 2^n$ に近づくことを示しなさい。(2) の基底で見ると、片方の成分が0に近づきます。その理由を言葉で説明しなさい。(3) の $u_1$ は、$d \/ 2$ と何%違いますか。],
    [(5)　$u_n = d \/ 2^n$ のとき、手がおもり0を押す力を求めなさい。おもり $n$ とおもり $n + 1$ のあいだのばねが伝える力は、先へ1つ進むごとに何倍になりますか。減った分の力は、どこへ行きましたか。],
  )
]
