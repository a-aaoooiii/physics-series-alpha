#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編 第9節の解の例は、波打った温度という決まった形の解。確認問題9.1 は、形を変えずに動く密度。ここは、解を求めず、はじめの形も決めずに、部分積分だけで、中心の動きと広がりの速さを出す。

// 図1：はじめの分布（3つの山の和）と、時間がたったあとの分布。山の1つずつが、広がりの2乗を同じだけふやして動く（式から描いた）
#let fig-ink = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // (中心, 広がりの2乗, 量)
  let hills = ((1.0, 0.03, 0.45), (1.75, 0.09, 0.7), (2.5, 0.03, 0.2))
  let n(x, dw, shift) = hills.map(h => h.at(2) / calc.sqrt(2 * calc.pi * (h.at(1) + dw)) * calc.exp(-calc.pow(x - h.at(0) - shift, 2) / (2 * (h.at(1) + dw)))).sum()
  let sy = 1.75
  line((-0.2, 0), (10.4, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.1), (0, 2.35), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((10.46, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 2.4), anchor: "south", lab(size: 8pt, fill: c.sub)[$n$])
  curve(x => (x, sy * n(x, 0, 0)), 0.05, 3.6, n: 160, stroke: (paint: c.blue, thickness: 1.2pt))
  curve(x => (x, sy * n(x, 0.4, 5.0)), 3.0, 10.0, n: 120, stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  content((2.35, 1.6), anchor: "west", lab(size: 8pt, fill: c.blue)[はじめ])
  content((7.4, 1.32), anchor: "west", lab(size: 8pt, fill: c.orange)[時間がたったあと])
  arr((4.0, 2.05), (5.3, 2.05), color: c.sub, w: 0.9pt)
  content((3.92, 2.05), anchor: "east", lab(size: 8pt, fill: c.sub)[水の流れ $u$])
})

#problem([10], level: "hyojun", title: [流れながら広がるインク：解かずに広がりを測る], fuda: "15-9, 1-6", time: [40分], types: ([長い計算],))[
  細いまっすぐな管の中を、水が一定の速さ $u$ で、$x$ 軸の正の向きに動いています。この水にインクが混ざっていて、時刻 $t$、位置 $x$ での、管の長さ 1 m あたりのインクの量を $n(x, t)$ とします。インクは、水に運ばれながら、濃いほうから薄いほうへも流れるので、$x$ の正の向きに1秒間に通る量は
  $ j = u n - D (partial n) / (partial x) $
  です（$D$ は正の定数）。インクは途中で増えたり消えたりしません。

  #zu([1], fig-ink, [インクの分布の例。水に運ばれて動きながら、広がっていく。])

  はじめの分布の形は、決まっていません（図1は一例です）。ただし、遠く（$x -> plus.minus infinity$）では、$n$ も $partial n \/ partial x$ も急に小さくなり、$x$ の何乗をかけても0に近づくとします。積分は、どれも $x$ の全体（$-infinity$ から $infinity$ まで）で行います。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　インクの合計 $N = integral n dif x$ が、時間とともに変わらないことを示しなさい。],
    [(2)　インクの中心 $X(t) = (1 \/ N) integral x n dif x$ が、速さ $u$ で動くことを示しなさい。],
    [(3)　広がりの大きさを、中心からのずれの2乗の平均
      $ W(t) = 1 / N integral (x - X)^2 n dif x $
      で表します。$dif W \/ upright(d) t$ を求め、$W(t)$ を $W(0)$ で表しなさい。],
    [(4)　$D = 5.0 times 10^(-10)$~m²/s とします。$sqrt(W)$ が 1.0 mm から 2.0 mm になるまでの時間を求めなさい。],
    [(5)　止まった水（$u = 0$）の中で、インクが3つの向きに広がる場合を考えます。1 m³ あたりのインクの量 $c(x, y, z, t)$ は $partial c \/ partial t = D nabla^2 c$ に従い、遠くでは同じように急に0に近づきます。インクの中心を原点とするとき、中心からの距離の2乗の平均 $(1 \/ N) integral r^2 c dif V$ は、時間 $t$ のあいだにどれだけふえますか（$N = integral c dif V$、積分は全空間）。],
  )
]
