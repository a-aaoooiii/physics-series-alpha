#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題11.1・11.3・11.4・到達テスト5(3)(4) は、与えられた U を微分して角振動数を出し、近似の範囲は3次の項と比べて見積もる。ここは左右から押される玉の U が1つの分数にまとまることを使い、微分で出した答えを等比級数で確かめ、4次の項との比から使える範囲を求め、引き寄せる力に変えたときを力の向きで読む。

// 図1：x = 0 と x = d に固定した物体のあいだの玉
#let fig-k10 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let d = 7.0
  line((-0.5, 0), (d + 0.5, 0), stroke: (paint: c.sub, thickness: 0.5pt))
  for x in (0, d) { circle((x, 0), radius: 0.26, fill: c.gray-l, stroke: (paint: c.ink, thickness: 1pt)) }
  let p = 2.6
  arr((p + 0.2, 0.0), (p + 1.55, 0.0), color: c.orange, w: 1.1pt)
  arr((p - 0.2, 0.0), (p - 0.68, 0.0), color: c.green, w: 1.1pt)
  circle((p, 0), radius: 0.2, fill: c.blue-l, stroke: (paint: c.blue, thickness: 1pt))
  content((p, 0.3), anchor: "south", lab(fill: c.blue)[玉])
  content((p + 0.95, 0.12), anchor: "south-west", lab(fill: c.orange)[左の物体から $alpha \/ x^2$])
  content((p - 0.3, -0.28), anchor: "north", lab(fill: c.green)[右の物体から $alpha \/ (d - x)^2$])
  for (x, t) in ((0, [$x = 0$]), (d, [$x = d$])) { content((x, -0.38), anchor: "north", lab(size: 8pt, fill: c.sub, t)) }
  for x in (0, d) { content((x, 0.36), anchor: "south", lab(size: 8pt, fill: c.sub)[固定]) }
})
#problem([10], level: "kihon", title: [2つの反発する物体のあいだで揺れる玉], fuda: "3-11, 2-5", time: [15分], types: ([説明],))[
  $x = 0$ と $x = d$ に、動かない物体が1つずつ固定されています。質量 $m$ の玉が、そのあいだの $0 < x < d$ を、2つを結ぶ直線の上だけで動きます（図1）。玉は、どちらの物体からも、距離の2乗に反比例する反発力を受けます。その大きさは、距離が $r$ のとき $alpha \/ r^2$ です（$alpha$ は正の定数）。玉のポテンシャルエネルギーは
  $ U(x) = alpha / x + alpha / (d - x) $
  です（使ってかまいません）。摩擦や重力は考えません。

  #zu([1], fig-k10, [固定した2つの物体のあいだの玉。左右から反発力を受ける。])
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　平衡点を求めて安定性を判定し、そのまわりの小さな振動の角振動数 $omega$ を、$U$ を微分して求めなさい。],
    [(2)　$x = d \/ 2 + xi$ とおくと、$U$ が
      $ U = (4 alpha \/ d) / (1 - 4 xi^2 \/ d^2) $
      と書けることを示しなさい。次に、$abs(q) < 1$ で $1 \/ (1 - q) = 1 + q + q^2 + dots.c$ となることを使って $U$ を $xi$ の4次まで展開し、(1) の $omega$ を確かめなさい。4次の項が2次の項の 1% 以下であるのは、$abs(xi)$ がどんな範囲のときですか。],
    [(3)　力の強さは同じままで、反発する力が、どちらも引き寄せる力に変わったとします。真ん中の平衡点は安定ですか。力の大きさと向きを使って言葉で説明し、小さなずれが時間とともにどう変わるかを答えなさい。],
  )
]
