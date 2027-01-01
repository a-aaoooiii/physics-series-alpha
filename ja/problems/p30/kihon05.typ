#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題2.3・3.3(2) は2つの物体がくっついて重くなる衝突、確認問題4.2・到達テスト4 は2つの粒子の不変質量。ここは衝突のない、同じ粒子の集まりが、そろって走るときと輪を回るときで、集まりの質量が違うことを比べ、熱い気体の質量につなげる。

// 図1：(a) そろって走る群れ、(b) 輪に広がって回る群れ
#let fig-k05 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let ball(p) = circle(p, radius: 0.1, fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.8pt))
  for (i, j) in ((0, 0.35), (0.75, -0.3), (1.5, 0.3), (2.25, -0.35), (3.0, 0.1)) {
    ball((i, j))
    arr((i + 0.13, j), (i + 0.62, j), color: c.orange, w: 1pt, s: 0.4)
  }
  content((1.75, -1.25), anchor: "north", lab(size: 8.5pt)[(a) そろって走る])
  let ox = 7.0
  let R = 0.95
  circle((ox, 0), radius: R, stroke: (paint: c.line, thickness: 0.7pt, dash: "dashed"))
  for k in range(8) {
    let t = k * 45deg
    let (px, py) = (ox + R * calc.cos(t), R * calc.sin(t))
    ball((px, py))
    arr((px - 0.13 * calc.sin(t), py + 0.13 * calc.cos(t)), (px - 0.6 * calc.sin(t), py + 0.6 * calc.cos(t)), color: c.orange, w: 1pt, s: 0.4)
  }
  content((ox, -1.25), anchor: "north", lab(size: 8.5pt)[(b) 輪に広がって回る])
})

#problem([5], level: "kihon", title: [走ると重くなるのは、何の質量か], fuda: "30-3, 30-4, 17-7", time: [15分], types: ([見積もり], [説明]))[
  たくさんの陽子が、光に近い速さで走っています。数は $3.0 times 10^14$ 個です。実験室で測ったエネルギーは、どの陽子も、静止エネルギーを含めて 7.0 TeV（1 TeV は $10^12$~eV）です。陽子の質量は 938 MeV$\/c^2$、kg で表すと $1.67 times 10^(-27)$~kg です。$c = 3.0 times 10^8$~m/s、$1 "eV" = 1.60 times 10^(-19)$~J とします。陽子どうしの力のポテンシャルエネルギーは無視します。次の2つの走り方を比べます（図1）。

  #zu([1], fig-k05, [同じ数の陽子の、2つの走り方。(b) では、陽子が輪に一様に広がって、同じ向きに回り続けている。])
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　陽子1個のローレンツ因子 $gamma_u$ を求めなさい。また、走っている陽子1個の質量は、止まっているときの何倍ですか。],
    [(2)　(a) では、すべての陽子が同じ向きに同じ速度で走っています。この集まりの不変質量を kg で求め、陽子が全部止まっているときと比べなさい。],
    [(3)　(b) では、輪が止まって見える実験室で、ある時刻の陽子の4元運動量をすべて足します。陽子を曲げる磁石のエネルギーと運動量は数えません。この集まりの不変質量を kg で求め、陽子が全部止まっているときの何倍かを答えなさい。],
    [(4)　陽子の数も速さも同じなのに、(2) と (3) で集まりの質量が違うのは、なぜですか。同じ考え方で、容器の中の同じ気体でも、熱いときのほうが質量が大きい理由を説明しなさい。],
  )
]
