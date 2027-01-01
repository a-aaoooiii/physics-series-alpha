#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第4節のステップ1・2は、厚さのない面電荷について「ほかの電荷がつくる電場」を外と中の平均として求め、確認問題4.1・4.2はその式に数を入れる。ここは厚さのある層で ∫ρE dx を計算し、層の中の電荷の並び方によらないことを微分形で示して、持ち上げられる板の厚さを見積もる。

// 図1：導体の表面の電荷の層（厚さ t を大きく拡大した断面）。左が導体の中（E = 0）、右が外（E = σ/ε0）
#let fig-k06 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (t, h) = (2.2, 1.0)
  rect((-2.8, -h), (0, h), fill: luma(228), stroke: none)
  rect((0, -h), (t, h), fill: c.red-l, stroke: none)
  line((0, -h), (0, h), stroke: (paint: c.red, thickness: 0.7pt, dash: "dashed"))
  line((t, -h), (t, h), stroke: (paint: c.red, thickness: 0.7pt, dash: "dashed"))
  for (x, y) in ((0.3, 0.62), (0.75, -0.55), (0.95, 0.35), (1.25, -0.15), (1.5, 0.7), (1.62, -0.7), (1.9, 0.15), (0.4, -0.1), (2.0, -0.4)) {
    content((x, y), lab(size: 8pt, fill: c.red)[$+$])
  }
  content((-1.4, 0.45), lab(size: 8pt)[導体の中])
  content((-1.4, -0.1), lab[$E = 0$])
  content((t + 1.75, 0.72), lab(size: 8pt)[外])
  for y in (0.38, -0.3, -0.75) { arr((t + 0.12, y), (t + 1.1, y), color: c.orange, w: 1.1pt) }
  content((t + 1.3, 0.05), anchor: "west", lab(fill: c.orange)[$E = sigma \/ epsilon_0$])
  line((-2.9, -h - 0.25), (t + 3.2, -h - 0.25), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((t + 3.26, -h - 0.25), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  for (x, l) in ((0, [0]), (t, [$t$])) {
    line((x, -h - 0.31), (x, -h - 0.19), stroke: (paint: c.sub, thickness: 0.5pt))
    content((x, -h - 0.36), anchor: "north", lab(size: 8pt, fill: c.sub, l))
  }
  content((t / 2, h + 0.06), anchor: "south", lab(size: 8pt, fill: c.red)[電荷の層])
})

#problem([6], level: "kihon", title: [電荷の層に厚みがあっても、引っぱる力は同じ], fuda: "18-4, 17-6", time: [20分], types: ([見積もり], [説明]))[
  導体の表面の電荷は、実際には、厚さ0の面ではなく、とてもうすい層に広がっています。表面の小さな部分を拡大して、平らな層とみなします（図1）。面に垂直で外を向く $x$ 軸をとり、電荷は $0 <= x <= t$ の層の中だけにあり、電荷密度 $rho(x)$ は $x$ だけで変わるとします。面積あたりの電荷の合計は
  $ sigma = integral_0^t rho(x) dif x $
  です。電場は $x$ 軸の向きで、その成分 $E(x)$ は、導体の中（$x <= 0$）で0、外（$x >= t$）で $sigma \/ epsilon_0$ です。

  #zu([1], fig-k06, [導体の表面の電荷の層を拡大した断面。])

  層の電荷が受ける力は、面積あたり
  $ f = integral_0^t rho(x) E(x) dif x $
  です（層の電荷どうしの力は、作用反作用の法則で打ち消し合うので、$E$ に層自身の電場が入っていても、足した結果は変わりません）。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$rho$ が層の中で一様なとき、層の中の電場 $E(x)$ を求め、$f$ を $sigma$ で表しなさい。],
    [(2)　ガウスの法則の微分形（ここでは $rho = epsilon_0 dif E \/ upright(d) x$）を使って、$rho(x)$ がどんな形でも、$f$ が (1) と同じになることを示しなさい。また、$f$ が $sigma times sigma \/ epsilon_0$ ではなく、その半分になる理由を、言葉で説明しなさい。],
    [(3)　水平な金属の台に、広くて平らなアルミニウムの板をのせます。板は台に固定していません。台と板は1つの導体になり、電荷は板の上の面だけにあるとします。板のすぐ上の電場を、空気が放電を始める目安の $3.0 times 10^6$~V/m まで強くすると、厚さ何 mm までの板が浮き上がりますか。アルミニウムの密度を $2.7 times 10^3$~kg/m³、$g = 9.8 space "m/s"^2$、$epsilon_0 = 8.85 times 10^(-12)$~F/m とし、板のふちの効果は考えません。],
  )
]
