#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の確認問題4.3は、+λ と −λ の2本の線電荷を足し合わせて、虚軸の上の静電ポテンシャルと原点の電場を求める。ここは同じ符号の N 本を1の N 乗根でまとめ、円の内と外で別々に展開して、中の電場の弱さを本数で見積もる。

// 図1：半径 a の円周を N 等分する点に並ぶ線電荷（図は N = 12）
#let fig-cage = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let r = 1.35
  let N = 12
  axes2(r: 1.75, pad: 0.1, xl: [$x$], yl: [$y$])
  circle((0, 0), radius: r, stroke: (paint: c.line, thickness: 0.8pt, dash: "dashed"))
  line((0, 0), (r * calc.cos(30deg), r * calc.sin(30deg)), stroke: (paint: c.sub, thickness: 0.6pt))
  line((0, 0), (r * calc.cos(60deg), r * calc.sin(60deg)), stroke: (paint: c.sub, thickness: 0.6pt))
  arc((0, 0), start: 30deg, stop: 60deg, radius: 0.62, anchor: "origin", stroke: (paint: c.sub, thickness: 0.6pt))
  line((0.62 * calc.cos(45deg), 0.62 * calc.sin(45deg)), (1.3, 1.4), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  content((1.32, 1.4), anchor: "south-west", lab(size: 8pt)[$2 pi \/ N$])
  for k in range(N) {
    let t = 360deg * k / N
    circle((r * calc.cos(t), r * calc.sin(t)), radius: 0.075, fill: c.red, stroke: none)
  }
  content((r + 0.1, -0.08), anchor: "north-west", lab(size: 8pt)[$a$])
  content((2.05, -0.95), anchor: "west", lab(fill: c.red)[線電荷 $lambda$（1本ずつ）])
  line((2.0, -0.95), (r * calc.cos(30deg) + 0.12, -r * calc.sin(30deg) - 0.05), stroke: (paint: c.red, thickness: 0.5pt))
})

#problem([1], level: "hyojun", title: [かごの中の電場は、なぜ小さいか], fuda: "25-1, 25-4, 25-9", time: [35分], types: ([見積もり], [説明]))[
  紙面に垂直な、長くまっすぐな線電荷が $N$ 本あります。紙面を複素平面とみると、線電荷は、原点を中心とする半径 $a$ の円周を $N$ 等分する点 $z_k = a ee^(2 pi ii k \/ N)$（$k = 0, 1, dots, N - 1$）を通ります（図1）。どの線電荷も、単位長さあたりの電荷は同じ $lambda$（$lambda > 0$）で、ほかに電荷はありません。

  点 $c$ を通る1本の線電荷の複素ポテンシャルは $Phi = -(lambda \/ 2 pi epsilon_0) log(z - c)$ です。電場は $E_x - ii E_y = -upright(d) Phi \/ upright(d) z$ から求まります。また、全部の電荷 $N lambda$ が原点の1本に集まったときの、半径 $a$ の円周の上での電場の大きさを
  $ E_0 = (N lambda) / (2 pi epsilon_0 a) $
  と書きます。

  #zu([1], fig-cage, [円周を $N$ 等分する点に、紙面に垂直な線電荷が並ぶ。図は $N = 12$ の場合。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　全体の複素ポテンシャルが $Phi = -(lambda \/ 2 pi epsilon_0) log(z^N - a^N)$ となり、電場が
      $ E_x - ii E_y = E_0 (a z^(N - 1)) / (z^N - a^N) $
      となることを示しなさい。],
    [(2)　$|z| > a$ と $|z| < a$ のそれぞれで、(1) の電場を $z$ のべきの級数に展開しなさい。遠くではどんな電場に近づきますか。また、円の内側で、中心の近くの電場がとても小さくなる理由を、1本ずつの電場の足し算から説明しなさい。],
    [(3)　$z = a \/ 2$ での電場の大きさは、$N = 12$ のとき $E_0$ の何倍ですか。また、電荷の合計 $N lambda$ を変えずに本数だけを変えるとき、$z = a \/ 2$ での電場を $E_0$ の1%以下にするには、少なくとも何本必要ですか。],
    [(4)　となりあう2本のちょうど真ん中の、円周の上の点 $z = a ee^(ii pi \/ N)$ での電場を求めなさい。電荷の合計を変えずに、円筒の面へなめらかに広げたときの、面のすぐ内側とすぐ外側の電場と比べなさい。],
  )
]
