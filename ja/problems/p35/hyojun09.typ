#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編 第8節の2準位系は、上にいる要素の選び方が1種類。ここは、あいた場所と入ったすき間の2種類の選び方が同時に増えるので、低温の指数が半分になる。測定からエネルギーを読む手順と、割合が0にならない理由まで問う。

// 図1：きちんと並んだ原子（青）、あいた場所（点線の丸）、すき間に入った原子（橙）
#let fig-crystal = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 0.95
  let nx = 8
  let ny = 4
  let vac = ((2, 2), (5, 1), (6, 3))
  let int = ((0, 0), (3, 1), (5, 2))
  for i in range(nx) {
    for j in range(ny) {
      if (i, j) in vac {
        circle((i * a, j * a), radius: 0.24, fill: white, stroke: (paint: c.sub, thickness: 0.8pt, dash: "dotted"))
      } else {
        circle((i * a, j * a), radius: 0.24, fill: c.blue-l, stroke: 0.8pt + c.blue)
      }
    }
  }
  for (i, j) in int { circle(((i + 0.5) * a, (j + 0.5) * a), radius: 0.24, fill: c.orange-l, stroke: 1.0pt + c.orange) }
  let lx = (nx - 1) * a + 0.95
  circle((lx, 2.6), radius: 0.2, fill: c.blue-l, stroke: 0.8pt + c.blue)
  content((lx + 0.35, 2.6), anchor: "west", lab(size: 8.5pt)[並んでいる原子])
  circle((lx, 1.7), radius: 0.2, fill: white, stroke: (paint: c.sub, thickness: 0.8pt, dash: "dotted"))
  content((lx + 0.35, 1.7), anchor: "west", lab(size: 8.5pt)[あいた場所])
  circle((lx, 0.8), radius: 0.2, fill: c.orange-l, stroke: 1.0pt + c.orange)
  content((lx + 0.35, 0.8), anchor: "west", lab(size: 8.5pt)[すき間に入った原子])
})

#problem([9], level: "hyojun", title: [すき間へ逃げた原子], fuda: "35-1, 35-5, 35-8", time: [30分], types: ([見積もり], [説明]))[
  同じ種類の原子 $N$ 個が、$N$ か所の決まった場所にきちんと並んだ結晶があります。原子は、並びの場所を離れて、原子と原子のすき間へ移れます（図1）。すき間は全部で $N'$ か所あり、1か所に1個まで入れます。1個を移すのに要るエネルギーは $epsilon$ です。移った原子の数 $n$ は、$N$ や $N'$ よりずっと小さいとし、移った原子どうしや、あいた場所との影響は考えません。結晶の大きさと、原子の振動のしかたも変わらないとします。

  #zu([1], fig-crystal, [原子が3個移った結晶。あいた場所が3か所でき、すき間に入った原子が3個ある。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$n$ 個が移った巨視状態の状態数 $W$ を書き、$1 \/ T = partial S \/ partial E$ から、$n$、$N$、$N'$ と温度の関係を求めなさい。$n$ が $N$ と $N'$ よりずっと小さいことを使って、$n$ を温度の式で表しなさい。],
    [(2)　準位の差が $epsilon$ の2準位系では、低い温度で、上の準位にいる割合はおよそ $ee^(-epsilon \/ (k_upright(B) T))$ でした。(1) の結果とくらべて、指数がちがう理由を、状態数の増え方から説明しなさい。],
    [(3)　$N' = 4 N$、$epsilon \/ k_upright(B) = 1.2 times 10^4$~K の結晶で、600 K と 1200 K での $n \/ N$ を求めなさい（$ee^(-5) = 6.74 times 10^(-3)$、$ee^(-10) = 4.54 times 10^(-5)$）。また、別の結晶では、$n \/ N$ が 1000 K で 500 K の $3.0 times 10^3$ 倍でした。この結晶の $epsilon \/ k_upright(B)$ を求めなさい（$ln (3.0 times 10^3) = 8.0$）。],
    [(4)　$N$ がとても大きい結晶では、$epsilon$ がどんなに大きくても、$T > 0$ なら、割合 $n \/ N$ は0になりません。その理由を、$n -> 0$ での $partial S \/ partial n$ のふるまいから説明しなさい。],
  )
]
