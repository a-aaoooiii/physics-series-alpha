#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第5節の本文と到達テスト4は、3つの原子とばね1種類。ここは4つの原子とばね2種類で、左右の対称性で4行4列の問題を2行2列2つに割り、知らないばね定数を消した関係式で、振動数どうしの関係を調べる。

// 図1：アセチレンの模型。4つの原子を3本のばねでつなぐ
#let fig-chain = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let zig(x0, x1, col, w) = {
    let n = 9
    let pts = ((x0, 0),)
    for i in range(1, n) {
      pts.push((x0 + (x1 - x0) * i / n, if calc.rem(i, 2) == 1 { 0.14 } else { -0.14 }))
    }
    pts.push((x1, 0))
    line(..pts, stroke: (paint: col, thickness: w))
  }
  let xs = (0.0, 2.3, 4.6, 6.9)
  zig(0.24, 1.96, c.green, 0.8pt)
  zig(2.64, 4.26, c.blue, 1.2pt)
  zig(4.94, 6.66, c.green, 0.8pt)
  content((1.1, 0.24), anchor: "south", lab(size: 8pt, fill: c.green)[$k_1$])
  content((3.45, 0.24), anchor: "south", lab(size: 8pt, fill: c.blue)[$k_2$])
  content((5.8, 0.24), anchor: "south", lab(size: 8pt, fill: c.green)[$k_1$])
  for (i, x) in xs.enumerate() {
    let heavy = i == 1 or i == 2
    circle((x, 0), radius: if heavy { 0.34 } else { 0.24 }, fill: if heavy { c.gray-l } else { white }, stroke: (paint: c.ink, thickness: 0.8pt))
    content((x, 0), anchor: "center", lab(size: 8.5pt)[#if heavy [C] else [H]])
    arr((x, -0.55), (x + 0.6, -0.55), color: c.red, w: 0.8pt)
    line((x, -0.45), (x, -0.65), stroke: (paint: c.red, thickness: 0.6pt))
    content((x + 0.3, -0.63), anchor: "north", lab(size: 8pt, fill: c.red)[$x_#(i + 1)$])
  }
})

#problem([4], level: "hyojun", title: [アセチレン：3つの振動数で、ばねの模型を試す], fuda: "13-4, 13-5", time: [40分], types: ([長い計算], [見積もり]))[
  アセチレン $upright(C)_2 upright(H)_2$ は、4つの原子が H、C、C、H の順に一直線に並んだ分子です。原子が、分子の軸の向きにだけ小さく動く振動を考えます。H の質量を $m_upright(H)$、C の質量を $m_upright(C)$ とし、結合を、となりの原子どうしをつなぐばねとみなします。ばね定数は、C と H の結合が $k_1$、C と C の結合が $k_2$ です（図1）。つり合いの位置からのずれを、左から順に $x_1$、$x_2$、$x_3$、$x_4$ とします（どれも右向きを正）。

  #zu([1], fig-chain, [アセチレンの模型。C と H の結合（緑）のばね定数は $k_1$、C と C の結合（青）のばね定数は $k_2$。つり合いの位置からのずれは、どれも右向きを正にとる。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　4つの原子の運動方程式を書きなさい。この分子は左右を入れかえても同じなので、基準振動の形を、「同じ向きの形」$(a, b, b, a)$ と「逆向きの形」$(a, b, -b, -a)$ の2種類に分けて探します。それぞれについて、$a$ と $b$ だけの、2つの方程式の組を導きなさい。],
    [(2)　同じ向きの形の角振動数をすべて求めなさい。0でないものを $omega_3$ とします。また、逆向きの形の2つの角振動数を $omega_1 > omega_2$ とするとき、$omega_1^2 + omega_2^2$ と $omega_1^2 omega_2^2$ を求めなさい。],
    [(3)　$k_1$ と $k_2$ を消して、$omega_1$、$omega_2$、$omega_3$ と質量だけの関係式を作りなさい。],
    [(4)　質量の比を $m_upright(H) : m_upright(C) = 1 : 12$ とします。また、角振動数 $omega_2$、$omega_3$ を振動数に直した値が、次のとおりだったとします。
      $ f_2 = 5.92 times 10^13 "Hz", quad f_3 = 9.86 times 10^13 "Hz" $
      これと (3) の関係式から、$omega_1$ にあたる振動数 $f_1$ を予想しなさい。次の計算は使ってかまいません：$5.92^2 = 35.0$、$9.86^2 = 97.2$、$10.1^2 = 102$。もし、$f_1$ が $10.1 times 10^13$~Hz だったとすると、この模型について、何が確かめられたといえますか。また、何はまだわかりませんか。],
  )
]
