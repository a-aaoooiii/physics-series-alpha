#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第4節は、鎖の熱容量に「とびや発散はない」と言うだけで、曲線は出していない。第7節の例題は平均場近似のとび 3k_B/2 を求める。第35巻 第8節（式を読む、確認問題8.3）は、2準位系の山の位置と高さを微分で求める。ここは鎖の熱容量の曲線を出し、2準位系と同じ式だと見抜いて、山は準位の差の読みかえだけで求め、平均場近似の予言と並べて描き、山と相転移の違いを説明する。

// 図1：平均場近似（z = 2）が予言する熱容量。x = artanh m を先に決めて m = tanh x、T = 2m/x（J/k_B が単位）、
// c/k_B = m²(1 − m²)/τ²/(1 − (1 − m²)/τ)（τ = T/T_c）で描く。検算 check_p37_kihon.py と同じ式。
// x を 12 から 0.02 まで、低温側にも点が並ぶようにとる（m を等間隔にとると、低温側で折れ線になる）
#let mf-pts = range(0, 121).map(i => {
  let x = 12 * calc.pow(1 - 0.96 * i / 120, 2)
  let m = calc.tanh(x)
  let tau = m / x
  let q = 1 / calc.pow(calc.cosh(x), 2)
  (2 * tau, m * m * q / (tau * tau) / (1 - q / tau))
})
#let fig-k04 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.75, 1.9)
  xy-axes(x0: 0, x1: 4, y0: 0, y1: 1.5, sx: sx, sy: sy, xt: (1, 2, 3, 4), yt: (0.5, 1, 1.5), xl: [$k_upright(B) T \/ J$], yl: [1個あたりの熱容量（$k_upright(B)$ が単位）])
  content((-0.12, -0.14), anchor: "north-east", lab(size: 8pt, fill: c.sub)[$0$])
  line(..mf-pts.map(((x, y)) => (x * sx, y * sy)), (2 * sx, 1.5 * sy), stroke: (paint: c.orange, thickness: 1.3pt, dash: "dashed"))
  line((2 * sx, 1.5 * sy), (2 * sx, 0), stroke: (paint: c.orange, thickness: 0.7pt, dash: "dotted"))
  line((2 * sx, 0), (4 * sx, 0), stroke: (paint: c.orange, thickness: 1.6pt, dash: "dashed"))
  content((2.08 * sx, 1.2 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[平均場近似（隣の数2）])
})

#problem([4], level: "kihon", title: [山があっても、相転移ではない], fuda: "37-4, 37-7, 35-8", time: [15分], types: ([作図], [説明]))[
  隣どうしの組のエネルギーが $-J sigma_i sigma_(i + 1)$（$J > 0$）の、磁場のない長い鎖を考えます。磁気モーメントは $N$ 個で、両端の効果は無視します。$K = J \/ (k_upright(B) T)$ とおくと、自由エネルギーは $F = -N k_upright(B) T ln (2 cosh K)$ です（これは厳密な結果で、使ってかまいません）。図1は、同じ鎖を平均場近似で扱ったときに予言される熱容量です。$k_upright(B) T = 2 J$ まで増え、そこで $(3 \/ 2) k_upright(B)$ から0へとびます。

  #zu([1], fig-k04, [長い鎖の熱容量の、平均場近似による予言。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　1個あたりのエネルギーの平均 $u$ と熱容量 $c$ を、厳密な $F$ から求め、$K$ で表しなさい。また、エネルギーが $-J$ と $+J$ の2つの状態をとる、独立な要素の集まりでも、1個あたり同じ $u$ と $c$ になることを示し、鎖の何が「独立な要素」に当たるかを答えなさい。],
    [(2)　エネルギーの差が $epsilon$ の2つの状態をとる、独立な要素の集まりでは、1個あたりの熱容量は $k_upright(B) T = 0.417 epsilon$ で最大になり、最大の値は $0.44 k_upright(B)$ です（使ってかまいません）。このことから、鎖の $c$ が最大になる温度と、そのときの $c$ を求めなさい。さらに、3つの温度 $k_upright(B) T = J \/ 2$、$J$、$2 J$ での $c$ も計算し、鎖の熱容量を図1に描き入れなさい。$cosh 2 = 3.76$、$cosh 1 = 1.54$、$cosh 0.5 = 1.13$ とします。],
    [(3)　「熱容量に山があるのだから、この温度で相転移が起きている」という意見は、なぜ誤りですか。磁気モーメントの数 $N$ を増やしたとき、1個あたりの熱容量の山がどうなるかにふれて、説明しなさい。],
  )
]
