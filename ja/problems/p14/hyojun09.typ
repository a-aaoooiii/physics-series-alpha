#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：到達テスト4(5) と第9節の「よくある誤解」は、同じ原点のまわりの Lx、Ly から Lz の保存を出す。ここは、違う2点のまわりの角運動量から運動量の保存を作り、力が0であることまで進む。

// 図1：O と、x 軸の上の点 A(a, 0)。物体の位置と運動量
#let fig-two = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.6, 0), (4.8, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.5), (0, 2.3), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4.86, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 2.35), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  let P = (3.3, 1.45)
  let A = (2.3, 0)
  line((0, 0), P, stroke: (paint: c.green, thickness: 0.7pt, dash: "dashed"))
  line(A, P, stroke: (paint: c.purple, thickness: 0.7pt, dash: "dashed"))
  circle((0, 0), radius: 0.065, fill: c.green, stroke: none)
  circle(A, radius: 0.065, fill: c.purple, stroke: none)
  content((-0.1, -0.1), anchor: "north-east", lab(fill: c.green)[O])
  content((2.3, -0.12), anchor: "north", lab(fill: c.purple)[A$(a, 0)$])
  arr(P, (P.at(0) - 0.55, P.at(1) + 0.85), color: c.orange, w: 1.2pt)
  content((P.at(0) - 0.45, P.at(1) + 0.9), anchor: "west", lab(fill: c.orange)[$bold(p)$])
  circle(P, radius: 0.085, fill: c.blue, stroke: none)
  content((P.at(0) + 0.14, P.at(1) - 0.02), anchor: "west", lab(fill: c.blue)[物体 $(x, y)$])
})

#problem([9], level: "hyojun", title: [2つの中心をもつ力はあるか], fuda: "14-4, 14-9, 13-2", time: [35分], types: ([説明],))[
  中心力は、力の中心のまわりの角運動量を保存します。では、違う2点のまわりの角運動量を、両方とも保存する力はあるでしょうか。

  平面の上を、位置だけで決まるなめらかなポテンシャルエネルギー $U(x, y)$ のもとで、質量 $m$ の物体が動きます。ハミルトニアンは $H = (p_x^2 + p_y^2) \/ (2 m) + U(x, y)$ です。原点 O のまわりの角運動量と、$x$ 軸の上の点 A$(a, 0)$（$a > 0$）のまわりの角運動量は
  $ ell_z = x p_y - y p_x, quad ell'_z = (x - a) p_y - y p_x $
  です（図1。この「′」は微分ではありません）。

  #zu([1], fig-two, [2つの点 O と A のまわりで、同じ物体の角運動量を測る。])

  (1)〜(3) では、$ell_z$ と $ell'_z$ が、#strong[どんなはじめの状態から出発した運動でも]、両方とも保存されるとします。

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$p_y$ が保存されることを示しなさい。次に、${ell_z, p_y}$ を計算し、「2つの保存量のポアソン括弧も保存量である」というポアソンの定理を使って、$p_x$ も保存されることを示しなさい。],
    [(2)　$U$ がどこでも同じ値で、力が0であることを導きなさい。],
    [(3)　(1) を、対称性の言葉で言い直します。物体の位置を、O のまわりに小さな角 $epsilon$ だけ回し、続けて A のまわりに $-epsilon$ だけ回すと、$epsilon$ の1次で、どんな変換になりますか。計算と図で示し、(1) の結果と結んで説明しなさい。],
    [(4)　O を中心とする中心力がはたらいていて、力が0でなくても、ある特別な運動では、$ell_z$ と $ell'_z$ が両方とも一定になります。どんな運動ですか。その運動に (1) の議論が使えないのは、なぜですか。],
  )
]
