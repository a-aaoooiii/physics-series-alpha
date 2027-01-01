#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の確認問題3.1 は重力の中の気体、4.3 は体積を止めた系のゆらぎ。ここはピストンの高さも系の変数に入れ、体積のゆらぎ・状態方程式・定圧の熱容量を、1つの分配関数から出す。

// 図1：筒の中の気体と、上下するピストン
#let fig-piston = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (w, H, y) = (2.4, 3.3, 1.9)
  rect((0, 0), (w, y), fill: c.blue-l, stroke: none)
  line((0, H), (0, 0), (w, 0), (w, H), stroke: 1.6pt + c.ink)
  rect((0.04, y), (w - 0.04, y + 0.34), fill: c.orange-l, stroke: 0.9pt + c.orange)
  content((w / 2, y + 0.17), lab(size: 8pt, fill: c.orange)[質量 $M$])
  content((w / 2, 2.85), lab(size: 8pt, fill: c.sub)[真空])
  for (px, py, a) in ((0.4, 0.45, 40), (1.0, 1.25, 200), (1.75, 0.55, 110), (0.5, 1.5, -30), (2.0, 1.4, 250), (1.2, 0.35, 0), (1.45, 1.05, 60), (0.85, 0.8, 300)) {
    circle((px, py), radius: 0.055, fill: c.blue, stroke: none)
    arr((px, py), (px + 0.3 * calc.cos(a * 1deg), py + 0.3 * calc.sin(a * 1deg)), color: c.blue, w: 0.6pt, s: 0.3)
  }
  // 高さ
  line((w + 0.35, 0), (w + 0.35, y), stroke: 0.6pt + c.ink, mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.4))
  content((w + 0.45, y / 2), anchor: "west", lab[$y$])
  line((w + 0.1, y), (w + 0.55, y), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  // 上下のゆれ
  line((-0.35, y - 0.2), (-0.35, y + 0.55), stroke: 0.9pt + c.red, mark: (start: "stealth", end: "stealth", fill: c.red, scale: 0.4))
  content((-0.45, y + 0.17), anchor: "east", lab(size: 8pt, fill: c.red)[わずかに上下する])
  content((-0.45, 0.7), anchor: "east", lab(size: 8pt, fill: c.blue)[気体（原子 $N$ 個）])
  content((w + 0.75, y + 0.17), anchor: "west", lab(size: 8pt, fill: c.sub)[断面積 $A$])
})

#problem([4], level: "hyojun", title: [ピストンも、系に入れる], fuda: "36-2, 36-3, 36-4, 33-4", time: [40分], types: ([長い計算],))[
  断面積 $A$ の筒に、単原子の理想気体（質量 $m$ の原子 $N$ 個）を入れ、なめらかに上下する質量 $M$ のピストンでふたをします（図1）。ピストンの上は真空です。全体が温度 $T$ の熱浴に触れていて、ピストンは原子にたたかれて、わずかに上下しています。

  #zu([1], fig-piston, [気体とピストンを合わせて、1つの系とみる。体積 $V = A y$ は決まっておらず、ゆらいでいる。])

  気体だけでなく、ピストンも系に入れます。ピストンの高さを $y$（$0 < y < infinity$）、運動量を $p$、重力加速度を $g$ とすると、系のエネルギーは、原子の運動エネルギーの和と、$p^2 \/ (2 M) + M g y$ の和です。原子にはたらく重力は無視します。$n$ が0以上の整数、$c > 0$ のとき、$integral_0^infinity y^n ee^(-c y) dif y = n! \/ c^(n + 1)$ であることを使ってかまいません。

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　ピストンの高さの確率密度が $y^N ee^(-M g y \/ (k_upright(B) T))$ に比例することを示しなさい。いちばん起こりやすい高さと、高さの平均を求めなさい。$N$ が大きいとき、これが、圧力を $P = M g \/ A$ とした理想気体の状態方程式になることを確かめなさい。],
    [(2)　高さの相対的なゆらぎ $sigma_y \/ chevron.l y chevron.r$ を求めなさい。また、$N$ が大きいとき、体積の分散が $sigma_V^2 approx k_upright(B) T V kappa_T$ と書けることを示しなさい。$kappa_T = -(1 \/ V)(partial V \/ partial P)_T$ は等温圧縮率です。],
    [(3)　系の平均のエネルギーと熱容量を求めなさい。$N$ が大きいとき、体積を止めた気体の熱容量より $N k_upright(B)$ だけ大きくなることを示し、その分のエネルギーがどこへ行くのかを説明しなさい。],
    [(4)　$N = 24$ のときと、$N = 2.4 times 10^19$（300 K、約1気圧で、およそ 1 cm³）のときの、高さの相対的なゆらぎを求めなさい。あとの場合に、高さの平均が 1.0 cm なら、ピストンは何 m ゆれますか。原子の大きさ（約 $3 times 10^(-10)$~m）とくらべなさい。],
  )
]
