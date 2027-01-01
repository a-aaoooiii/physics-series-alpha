#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題4.1 は、1つの辺だけに sin の値がある。確認問題4.2(3) は、上下が ±V0 の中心の値を対称性から答える。ここは向かい合う2辺に同じ sin を与え、原点をまん中にとって cosh を選ぶ。1辺ずつの解の和と一致することと、まん中の線が「断熱した辺」と同じであることを読む。

// 図1：まん中に x 軸をとった長方形。上下の辺の値 V0 sin(πx/a) を、辺の外側に山の形で描く
#let fig-k04 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (W, B) = (4.2, 1.15)
  rect((0, -B), (W, B), fill: c.blue-l, stroke: none)
  let st = (paint: c.sub, thickness: 0.5pt)
  // 上下の辺の値（山の形）
  curve(t => (t * W, B + 0.5 * calc.sin(calc.pi * t)), 0, 1, n: 60, stroke: (paint: c.red, thickness: 0.8pt, dash: "dashed"))
  curve(t => (t * W, -B - 0.5 * calc.sin(calc.pi * t)), 0, 1, n: 60, stroke: (paint: c.red, thickness: 0.8pt, dash: "dashed"))
  line((0, B), (W, B), stroke: (paint: c.red, thickness: 2pt))
  line((0, -B), (W, -B), stroke: (paint: c.red, thickness: 2pt))
  line((0, -B), (0, B), stroke: (paint: c.blue, thickness: 2pt))
  line((W, -B), (W, B), stroke: (paint: c.blue, thickness: 2pt))
  line((-0.25, 0), (W + 0.9, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((W + 0.96, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  line((0, -B - 0.75), (0, B + 0.95), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, B + 1.0), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  content((W / 2, B + 0.58), anchor: "south", lab(size: 8pt, fill: c.red)[$u = V_0 sin(pi x \/ a)$])
  content((W / 2, -B - 0.58), anchor: "north", lab(size: 8pt, fill: c.red)[$u = V_0 sin(pi x \/ a)$])
  content((-0.12, 0.5), anchor: "east", lab(size: 8pt, fill: c.blue)[$u = 0$])
  content((W + 0.12, 0.5), anchor: "west", lab(size: 8pt, fill: c.blue)[$u = 0$])
  content((-0.12, B), anchor: "east", lab(size: 8pt, fill: c.sub)[$b$])
  content((-0.12, -B), anchor: "east", lab(size: 8pt, fill: c.sub)[$-b$])
  content((W + 0.12, -0.08), anchor: "north-west", lab(size: 8pt, fill: c.sub)[$a$])
  content((-0.1, -0.08), anchor: "north-east", lab(size: 8pt, fill: c.sub)[O])
  circle((W / 2, 0), radius: 0.05, fill: c.ink, stroke: none)
  content((W / 2, 0.08), anchor: "south", lab(size: 8pt)[中心])
})

#problem([4], level: "kihon", title: [向かい合う2辺に、同じ模様], fuda: "26-4", time: [20分], types: ([説明],))[
  長方形 $0 <= x <= a$、$-b <= y <= b$ の中で、静電ポテンシャル $u(x, y)$ がラプラス方程式を満たします。左右の辺では $u = 0$、上の辺 $y = b$ と下の辺 $y = -b$ では、どちらも $u = V_0 sin(pi x \/ a)$ です（図1）。

  #zu([1], fig-k04, [$x$ 軸を長方形のまん中にとる。赤の破線は、上下の辺の値の形。])

  $sinh$ の加法定理
  $ sinh(p plus.minus q) = sinh p cosh q plus.minus cosh p sinh q $
  は、使ってかまいません。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　変数分離で $u(x, y)$ を求めなさい。$y$ の部分には、$cosh$ と $sinh$ のどちらが残りますか。その理由も、上下の対称から説明しなさい。],
    [(2)　今度は、上の辺だけに $V_0 sin(pi x \/ a)$ があり、残りの3辺が0の解と、下の辺だけに $V_0 sin(pi x \/ a)$ があり、残りの3辺が0の解を、それぞれ $sinh$ を使って書きなさい。2つの和が、(1) の解と一致することを示しなさい。],
    [(3)　$b = a \/ 2$ の正方形で、中心の値は $V_0$ の何倍ですか（3けた。$ee^(pi \/ 2) approx 4.81$ とします）。また、$u$ を薄い板の温度と見て、上半分 $0 <= y <= b$ だけを切り出します。(1) の解は、この小さな板の下の辺 $y = 0$ をどうしたときの温度になっていますか。],
  )
]
