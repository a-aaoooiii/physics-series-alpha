#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第11節の例題と確認問題11.1は、一定の力を1回だけ加える。ここは力の向きが入れかわり続けるときの、くり返す速度を、区間ごとの解と級数の2通りで求め、2つの答えの比べ合いから双曲線関数の和の式を出す。

// 図1：時間 T ごとに向きが入れかわる力（周期 2T の四角い波）
#let fig-force = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let sx = 1.75
  let sy = 0.62
  line((-1.25 * sx, 0), (3.35 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.3 * sy), (0, 1.65 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.35 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$])
  content((0, 1.65 * sy + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[$F(t)$])
  for (k, s) in ((-1, -1), (0, 1), (1, -1), (2, 1)) {
    line((k * sx, s * sy), ((k + 1) * sx, s * sy), stroke: (paint: c.red, thickness: 1.4pt))
  }
  for k in (-1, 0, 1, 2, 3) {
    line((k * sx, -sy), (k * sx, sy), stroke: (paint: c.red, thickness: 0.5pt, dash: "dotted"))
  }
  for (k, t) in ((-1, [$-T$]), (1, [$T$]), (2, [$2 T$]), (3, [$3 T$])) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx + 0.07, -0.1), anchor: "north-west", lab(size: 8pt, fill: c.sub, t))
  }
  content((-0.08, sy), anchor: "east", lab(size: 8pt, fill: c.red)[$F_0$])
  content((0.08, -sy), anchor: "west", lab(size: 8pt, fill: c.red)[$-F_0$])
})

#problem([1], level: "hyojun", title: [向きが入れかわる力で押される物体], fuda: "10-2, 10-3, 10-4, 3-4", time: [40分], types: ([長い計算], [作図]))[
  なめらかな水平面の上にある質量 $m$ の物体が、速度 $v$（右向きを正とします）に比例する抵抗力 $-b v$（$b > 0$）を受けます。この物体に、大きさ $F_0$ の力を、時間 $T$ ごとに向きを入れかえながら加え続けます。力 $F(t)$ は、$0 < t < T$ で $F_0$、$T < t < 2 T$ で $-F_0$ で、これを周期 $2 T$ でくり返します（図1）。運動方程式は、時刻 $t$ での微分を $'$ と書いて
  $ m v' + b v = F(t) $
  です。以下では $tau = m \/ b$、$V = F_0 \/ b$、$omega_n = n pi \/ T$ と書きます。

  #zu([1], fig-force, [時間 $T$ ごとに向きが入れかわる力 $F(t)$。])

  はじめの速度がいくらでも、十分に長い時間がたつと、物体の速度は、力と同じ周期 $2 T$ でくり返すようになります。このときの速度を $v(t)$ とします（時刻の原点は、図1のように、力が右向きに変わる瞬間にとり直します）。$v(t + T) = -v(t)$ が成り立つことは、使ってかまいません。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$0 < t < T$ の $v(t)$ を、運動方程式を解いて求めなさい。また、$v(T)$ を、双曲線関数 $tanh$ を使って表しなさい。],
    [(2)　今度は、$F(t)$ をフーリエ級数で表し、それを使って $v(t)$ のフーリエ級数を求めなさい。],
    [(3)　$t = T$ での値を (1) と (2) で比べて、$z > 0$ の $tanh z$ を、奇数 $n$ についての限りない和で表しなさい。さらに、$z$ を0に近づけて、$1 + 1 \/ 3^2 + 1 \/ 5^2 + dots.c$ の値を求めなさい。],
    [(4)　$T$ が $tau$ よりずっと長いときと、ずっと短いときについて、$v(t)$ の1周期分のグラフの概形を描き、最大の値をそれぞれ答えなさい。力 $F$ の値は飛ぶのに、$v$ の値が飛ばないことを、$F$ と $v$ のフーリエ係数が $n$ とともに小さくなる速さで説明しなさい。],
  )
]
