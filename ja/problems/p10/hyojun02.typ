#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題2.3・4.2は、与えられた関数の係数から級数の和を求める。第8節の例題は瞬間の力が1回だけ。ここは等間隔に並ぶ瞬間の力の成分を求め、運動方程式を通して高さの係数を出し、平均の高さの比べ合いから級数の和を出す。

// 図1：上は玉の高さ z(t)、下は床が玉におよぼす力（瞬間の力の列）
#let fig-bounce = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let sx = 2.1
  let sy = 1.15
  let y0 = 1.55
  line((-1.25 * sx, y0), (2.4 * sx, y0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, y0 - 0.1), (0, y0 + 1.35 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.4 * sx + 0.06, y0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$])
  content((0, y0 + 1.35 * sy + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[高さ $z(t)$])
  let hump(k, a, b) = curve(t => (t * sx, y0 + sy * 4 * (t - k) * (k + 1 - t)), a, b, n: 60, stroke: (paint: c.blue, thickness: 1.2pt))
  hump(-1, -1, 0)
  hump(0, 0, 1)
  hump(1, 1, 2)
  // 下：力
  line((-1.25 * sx, 0), (2.4 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.4 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$])
  for (k, t) in ((-1, [$-T$]), (0, [$0$]), (1, [$T$]), (2, [$2 T$])) {
    arr((k * sx, 0), (k * sx, 0.95), color: c.red, w: 1.3pt)
    line((k * sx, y0 - 0.05), (k * sx, y0 + 0.05), stroke: st)
    content((k * sx, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  content((0.12, 0.62), anchor: "west", lab(size: 8pt, fill: c.red)[床の力 $F(t)$])
})

#problem([2], level: "hyojun", title: [はね続ける玉と、床を押す力の成分], fuda: "10-2, 10-4, 10-8", time: [35分], types: ([説明],))[
  質量 $m$ の小さな玉が、水平な床の上で、まっすぐ上下にはね続けています（図1）。床との衝突は弾性衝突で、床は動かず、空気の抵抗はないものとします。玉は、時刻 $t = n T$（$n$ は整数）ごとに床に触れ、触れている時間は $T$ よりずっと短いとします。鉛直上向きを正とし、床からの高さを $z(t)$、床が玉におよぼす力を $F(t)$、重力加速度の大きさを $g$ とします。

  #zu([1], fig-bounce, [上：玉の高さ $z(t)$。下：床が玉におよぼす力 $F(t)$。床に触れる短い時間だけ、大きな力がはたらく。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　1回の衝突で床が玉に与える力積を求め、触れている時間を0とみなすと、力が次の式で書けることを示しなさい。
      $ F(t) = m g T sum_(n = -infinity)^infinity delta(t - n T) $
      また、$F$ の1周期の平均を求め、その値になる理由を、玉の運動量に注目して説明しなさい。],
    [(2)　(1) の $F(t)$ を周期 $T$ の関数とみて、フーリエ級数の定数の項と、$cos(2 pi n t \/ T)$、$sin(2 pi n t \/ T)$（$n >= 1$）の係数を求めなさい。係数は $n$ とともに小さくなりますか。また、$t = 0$ での部分和がどうなるかを調べ、この級数がどんな意味で $F$ を表しているのかを説明しなさい。],
    [(3)　$0 <= t <= T$ での高さは $z = (g \/ 2) t (T - t)$ です。運動方程式と (2) から、$z(t)$ のフーリエ級数の $cos(2 pi n t \/ T)$（$n >= 1$）の係数を求めなさい。次に、$z(0) = 0$ から $z$ の1周期の平均を級数で表し、直接の積分で求めた平均と比べて、$1 + 1 \/ 2^2 + 1 \/ 3^2 + dots.c$ の値を求めなさい。平均の高さは、いちばん高いところの何倍ですか。],
    [(4)　$m = 0.10$~kg、$T = 0.80$~s、$g = 9.8 space "m/s"^2$ とします。実際には、玉は時刻 $n T$ を中心とする $w = 8.0$~ms のあいだ床に触れ、そのあいだの力は一定で、力積は (1) と同じだとします。この力の大きさを求めなさい。また、$F$ の $cos(2 pi n t \/ T)$ の係数を $m$、$g$、$n$、$w$、$T$ で表し、初めて0になる $n$ と、その成分の振動数を求めなさい。触れる時間が短いほど、高い振動数の成分まで含まれる理由を説明しなさい。],
  )
]
