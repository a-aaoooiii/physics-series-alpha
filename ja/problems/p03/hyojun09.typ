#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：例題「上向きに立てた振り子」と到達テスト6(3)は、支えがなく倒れるだけ。例題「2つの谷をもつポテンシャルエネルギー」は形の決まった U。ここは、ばねで支えて立っていられる条件と、倒れてしまう境目の角の両方を求め、「安定」の強さを周期と山の高さで比べる。

// 図1：ばねで支えた、上向きの棒
#let fig-rod = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let L = 2.3
  let th = 24deg
  let P = (L * calc.sin(th), L * calc.cos(th))
  // 床と支点
  line((-0.7, 0), (0.7, 0), stroke: (paint: c.sub, thickness: 0.8pt))
  for i in range(6) { line((-0.6 + i * 0.25, 0), (-0.72 + i * 0.25, -0.13), stroke: (paint: c.sub, thickness: 0.4pt)) }
  // 真上の点線
  line((0, 0), (0, 2.75), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  // ばね
  let xs = -2.0
  let zz = ((xs, P.at(1)), (xs + 0.25, P.at(1)))
  let n = 10
  let x1 = P.at(0) - 0.35
  let dx = (x1 - xs - 0.25) / n
  for i in range(n) { zz.push((xs + 0.25 + dx * (i + 0.5), P.at(1) + (if calc.rem(i, 2) == 0 { 0.14 } else { -0.14 }))) }
  zz.push((x1, P.at(1))); zz.push(P)
  line(..zz, stroke: (paint: c.blue, thickness: 0.9pt))
  content((-1.0, P.at(1) + 0.2), anchor: "south", lab(fill: c.blue)[ばね $k$])
  // 縦のレール
  line((xs - 0.55, 1.2), (xs - 0.55, 2.6), stroke: (paint: c.sub, thickness: 1.6pt))
  line((xs - 0.5, P.at(1)), (xs, P.at(1)), stroke: (paint: c.blue, thickness: 0.9pt))
  circle((xs - 0.48, P.at(1)), radius: 0.07, fill: white, stroke: (paint: c.sub, thickness: 0.9pt))
  content((xs - 0.68, 1.6), anchor: "east", lab(size: 8pt, fill: c.sub)[なめらかな\ 縦のレール])
  // 棒とおもり
  line((0, 0), P, stroke: (paint: c.ink, thickness: 1.6pt))
  circle((0, 0), radius: 0.06, fill: c.ink, stroke: none)
  circle(P, radius: 0.15, fill: c.orange-l, stroke: (paint: c.orange, thickness: 1pt))
  content((P.at(0) + 0.22, P.at(1) + 0.08), anchor: "west", lab(fill: c.orange)[おもり $m$])
  content((0.62, 1.0), anchor: "west", lab[長さ $ell$])
  // 角
  arc((0, 0.75), start: 90deg, stop: 90deg - th, radius: 0.75, stroke: (paint: c.red, thickness: 0.8pt))
  content((0.17, 0.86), anchor: "south", lab(fill: c.red)[$theta$])
})

#problem([9], level: "hyojun", title: [倒れる棒をばねで支える], fuda: "1-10, 3-6, 3-11", time: [40分], types: ([作図], [説明]))[
  長さ $ell$ の軽い棒の下の端を、なめらかに回る支点につけ、上の端に質量 $m$ のおもりをつけます。おもりを、ばね定数 $k$ の軽いばねで支えます（図1）。ばねのもう一方の端は縦のレールをなめらかに動くので、ばねはいつも水平です。棒が真上を向いたとき、ばねは自然の長さです。真上から測った棒の傾きを $theta$（右を正、$-90 degree < theta < 90 degree$）、重力の加速度を $g$ とします。おもりは、円の上を速さ $ell abs(theta')$ で動きます。

  #zu([1], fig-rod, [上向きの棒の先のおもりを、いつも水平なばねで支える。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　重力とばねのポテンシャルエネルギーの和 $U(theta)$ を求めなさい（高さは支点から測ります）。次に、力学的エネルギーが一定であることから、$theta$ が小さいときの運動方程式が $theta'' = -(k \/ m - g \/ ell) theta$ となることを示しなさい。],
    [(2)　棒が真上で立っていられる（少し傾けても戻る）条件を求めなさい。条件を満たすときの小さな揺れの角振動数と、満たさないとき（$k ell < m g$）のずれの増え方も答えなさい。],
    [(3)　$k ell > m g$ のとき、$theta = 0$ のほかにも平衡点があります。その角を $plus.minus theta_0$（$theta_0 > 0$）として $cos theta_0$ を求め、そこが不安定であることと、$U(theta_0) - U(0) = (1 \/ 2) k ell^2 (1 - cos theta_0)^2$ を示しなさい。また、$k ell = 2 m g$ と $k ell = m g \/ 2$ の場合の $U(theta)$ のグラフを描き、静かに離した棒が真上のまわりに戻ってくるのは、どんな角から離したときかを答えなさい。],
    [(4)　$ell = 1.0$~m（$2 pi sqrt(ell \/ g) = 2.0$~s）とします。$k ell = 2 m g$ と $k ell = 1.02 m g$ のそれぞれで、$theta_0$、小さな揺れの周期、$U(theta_0) - U(0) = m g H$ となる高さ $H$ を求め、$k ell = 1.02 m g$ の棒が「安定だが、もろい」と言える理由を説明しなさい。小さい角では $cos theta approx 1 - theta^2 \/ 2$ を使い、$1 \/ 1.02 = 0.9804$、$sqrt(0.0392) = 0.198$、$sqrt(0.02) = 0.141$、1 rad $= 57.3 degree$ とします。],
  )
]
