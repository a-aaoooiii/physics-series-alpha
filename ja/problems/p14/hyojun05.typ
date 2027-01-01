#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第8節の例題と確認問題8.1・8.3 は、単振動と箱の J を別々に、面積から直接求める。ここは、ばねと箱のあいだをつなぐ1つの谷で、座標だけの正準変換（確認問題5.2(1) の一般化）で運動を単振動に直し、J は周期から逆に決める。
// 巻のあいだの調整（SPEC/plans/coordination.md）：サイクロイドの針金は問題集 第12巻 標準1 に残し、ここは力を変えて、母関数と作用変数にしぼった。

// 図1：U = U0 tan²(πq/a)。横は q/a、縦は U/U0
#let fig-valley = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let (sx, sy) = (6.4, 0.62)
  let U(x) = calc.pow(calc.tan(x * calc.pi), 2)
  line((-0.62 * sx, 0), (0.64 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.1), (0, 4.9 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.64 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$q$])
  content((0, 4.9 * sy + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[$U(q)$])
  for s in (-1, 1) {
    line((s * 0.5 * sx, 0), (s * 0.5 * sx, 4.7 * sy), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  }
  curve(x => (x * sx, U(x) * sy), -0.3615, 0.3615, n: 160, stroke: (paint: c.blue, thickness: 1.3pt))
  line((-0.25 * sx, 0), (-0.25 * sx, sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  line((0.25 * sx, 0), (0.25 * sx, sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  line((-0.25 * sx, sy), (0.25 * sx, sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  content((0.08, sy + 0.05), anchor: "south-west", lab(size: 8pt)[$U_0$])
  for (x, tx) in ((-0.5, [$-a \/ 2$]), (-0.25, [$-a \/ 4$]), (0.25, [$a \/ 4$]), (0.5, [$a \/ 2$])) {
    line((x * sx, -0.06), (x * sx, 0.06), stroke: st)
    content((x * sx, -0.12), anchor: "north", lab(size: 8pt)[#tx])
  }
  content((0.5 * sx + 0.1, 3.6 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[管の端])
})

#problem([5], level: "hyojun", title: [ばねの谷から、箱の谷へ], fuda: "14-2, 14-5, 14-8", time: [40分], types: ([説明],))[
  長さ $a$ のまっすぐな管の中を、質量 $m$ の小さな玉がなめらかに動きます。玉は管の両端に近づくほど強く押し返され、管の中央から測った位置を $q$ とすると、ポテンシャルエネルギーは
  $ U(q) = U_0 tan^2 (pi q) / a quad (-a / 2 < q < a / 2) $
  です（$U_0$ は正の定数。図1）。中央の近くではばねの谷のように丸く、両端の近くでは箱の壁のように急に立ち上がります。ハミルトニアンは $H = p^2 \/ (2 m) + U(q)$ で、玉は $H = E > 0$ で往復しています。

  #zu([1], fig-valley, [管の中のポテンシャルエネルギー。$q = plus.minus a \/ 4$ で $U_0$ になり、両端で限りなく大きくなる。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　座標だけを $Q = f(q)$ に取りかえる変換（$f'(q) > 0$）は、母関数 $F_2 (q, P) = f(q) P$ で、いつも正準変換にできることを示しなさい。$Q = sin(pi q \/ a)$ のときの新しい運動量 $P$ を求めなさい。],
    [(2)　(1) の $Q$、$P$ で、新しいハミルトニアン $K$ を書きなさい。$dot(Q)$ の正準方程式と $K = E$ から $P$ を消して $dot(Q)^2$ を $Q$ の式で表し、$Q$ がぴったり単振動をすることを示して、その角振動数を求めなさい。],
    [(3)　往復の周期 $T$ と作用変数 $J(E)$ を求めなさい。$E$ が $U_0$ よりずっと小さいときと、ずっと大きいときに、$J$ は、それぞれどんな運動の作用変数に近づきますか。],
    [(4)　はじめ $E = 3 U_0$ で往復していた玉があります。$U$ の係数 $U_0$ を、往復の周期に比べてゆっくり4倍の $4 U_0$ にすると、玉のエネルギーはいくらになりますか。逆に、係数をゆっくり0に近づけていくと、エネルギーはいくらに近づきますか。エネルギーが増えたり減ったりする理由も答えなさい。],
  )
]
