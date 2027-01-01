#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の例題「sinh の逆関数と、積分への応用」と確認問題7.4(2) は積分の計算だけで、双曲線関数が動きを表す例はない。ここは cosh で書ける運動を第2節の工夫で導き、かかる時間が出発点の ln でしか変わらないことを読む。

// 図1：机の端から垂れたロープ
#let fig-slide = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // 机
  rect((-4.6, -0.28), (0, 0), fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.8pt))
  rect((-3.9, -2.3), (-3.7, -0.28), fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.6pt))
  rect((-0.7, -2.3), (-0.5, -0.28), fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.6pt))
  content((-2.2, -2.3), anchor: "south", lab(size: 8pt, fill: c.sub)[（床は、ずっと下）])
  // ロープ
  let rp = (paint: c.orange, thickness: 2pt)
  line((-3.0, 0.09), (-0.12, 0.09), ..range(13).map(i => (-0.12 + 0.22 * calc.sin(i * 7.5deg), -0.13 + 0.22 * calc.cos(i * 7.5deg))), (0.1, -1.35), stroke: rp)
  // 曲がった管
  let tb = (paint: c.blue, thickness: 1.1pt)
  line((-0.42, 0.2), (-0.12, 0.2), ..range(13).map(i => (-0.12 + 0.33 * calc.sin(i * 7.5deg), -0.13 + 0.33 * calc.cos(i * 7.5deg))), (0.21, -0.42), stroke: tb)
  content((0.3, 0.12), anchor: "west", lab(size: 8pt, fill: c.blue)[曲がった管])
  content((-2.6, 0.2), anchor: "south", lab(fill: c.orange)[ロープ（長さ $L$、質量 $m$）])
  // x
  line((0.55, 0), (0.55, -1.35), stroke: (paint: c.ink, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  line((0.2, -1.35), (0.7, -1.35), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  content((0.65, -0.72), anchor: "west", lab[垂れた部分の長さ $x$])
  arr((0.1, -1.5), (0.1, -2.0), color: c.red, w: 1.0pt)
  content((0.2, -1.8), anchor: "west", lab(fill: c.red)[速さ $x'$])
})

#problem([9], level: "hyojun", title: [机の端からすべり落ちるロープ], fuda: "2-2, 2-4, 2-7, 1-10", time: [40分], types: ([説明],))[
  なめらかな机の上に、長さ $L$、質量 $m$ の一様なロープがまっすぐに置いてあり、机の端から長さ $x_0$（$0 < x_0 < L$）だけ垂れています。静かに手を離すと、ロープはすべり落ちはじめます。机の端には短い曲がった管があり、ロープの向きを変えるだけで、摩擦はありません（管の中の部分の長さは無視します）。ロープはのび縮みせず、どの部分も同じ速さで動きます。離してから時間 $t$ がたったときの、垂れた部分の長さを $x(t)$ とします（図1）。机はじゅうぶん高く、$x = L$ になるまで、ロープの先は床に届きません。$g$ は重力の加速度です。

  #zu([1], fig-slide, [机の端から垂れたロープ。垂れた部分の重さが、ロープ全体を引く。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$kappa = sqrt(g \/ L)$ とします。運動方程式から $x'' = kappa^2 x$ を示しなさい。また、力学的エネルギー保存則から $(x')^2 = kappa^2 (x^2 - x_0^2)$ を示しなさい。],
    [(2)　$p = x' + kappa x$、$q = x' - kappa x$ とおき、$p$ と $q$ がそれぞれ時間とともにどう変わるかを調べなさい。その結果から、$x(t) = x_0 cosh kappa t$ を導きなさい。],
    [(3)　ロープが全部机から落ちる（$x = L$ になる）までの時間 $T$ を、$kappa$、$L$、$x_0$ で表しなさい。また、$x_0$ が $L$ よりずっと小さいとき、$T approx (1 \/ kappa) ln (2 L \/ x_0)$ となることを示しなさい。$L = 2.45$~m、$g = 9.8 space "m/s"^2$ として、$x_0 = L \/ 10$ と $x_0 = L \/ 10^4$ のときの $T$ を求めなさい（$ln 2 approx 0.693$、$ln 10 approx 2.303$ とします）。],
    [(4)　離した直後は、ロープは一定の加速度 $g x_0 \/ L$ の運動をしているように見えることを、展開を使って示しなさい。それなら $x_0$ が小さいほど、落ちるまでの時間はとても長くなりそうです。ところが (3) では、$x_0$ を1000分の1にしても、時間は3倍ほどにしかなりません。その理由を説明しなさい。],
  )
]
