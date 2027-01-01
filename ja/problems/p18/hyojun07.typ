#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第7節のステップ3（直線の4重極）と確認問題7.1 は、4重極が遠くにつくるポテンシャルを求める。ここは逆に、4重極が外の電荷のポテンシャルから受けるエネルギーを、多変数のテイラー展開で求める。ラプラス方程式がどこで効くかと、分子の向きまで調べる。

// 図1：z 軸に沿った二酸化炭素の分子と、離れたイオン
#let fig-ion = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let al = 38deg
  let rr = 2.6
  line((0, -1.1), (0, 2.0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 2.05), anchor: "south", lab(fill: c.sub)[$z$])
  let P = (rr * calc.sin(al), rr * calc.cos(al))
  line((0, 0), P, stroke: (paint: c.ink, thickness: 0.7pt))
  content((P.at(0) * 0.62 + 0.12, P.at(1) * 0.62 - 0.1), anchor: "west", lab[$r$])
  curve(t => (0.95 * calc.sin(t * al), 0.95 * calc.cos(t * al)), 0, 1, n: 20, stroke: (paint: c.ink, thickness: 0.6pt))
  content((1.18 * calc.sin(al / 2), 1.18 * calc.cos(al / 2)), anchor: "center", lab[$alpha$])
  line((0, -0.62), (0, 0.62), stroke: (paint: c.ink, thickness: 2pt))
  for y in (-0.62, 0.62) {
    circle((0, y), radius: 0.2, fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.9pt))
    line((-0.08, y), (0.08, y), stroke: (paint: c.blue, thickness: 0.9pt))
  }
  circle((0, 0), radius: 0.2, fill: c.red-l, stroke: (paint: c.red, thickness: 0.9pt))
  line((-0.08, 0), (0.08, 0), stroke: (paint: c.red, thickness: 0.9pt))
  line((0, -0.08), (0, 0.08), stroke: (paint: c.red, thickness: 0.9pt))
  content((-0.3, 0.62), anchor: "east", lab(size: 8pt, fill: c.blue)[酸素])
  content((-0.3, 0), anchor: "east", lab(size: 8pt, fill: c.red)[炭素])
  content((-0.3, -0.62), anchor: "east", lab(size: 8pt, fill: c.blue)[酸素])
  circle(P, radius: 0.12, fill: c.orange, stroke: none)
  content((P.at(0) + 0.2, P.at(1)), anchor: "west", lab(size: 8pt, fill: c.orange)[イオン（電荷 $q'$）])
})

#problem([7], level: "hyojun", title: [外の電場の中の4重極], fuda: "18-6, 18-7, 13-4", time: [40分], types: ([長い計算],))[
  原点のまわりの小さな範囲に、電荷 $q_a$（$a = 1, 2, dots$）が、位置 $bold(r)_a$ に集まっています。$bold(r)_a$ の成分を $x_(a 1)$、$x_(a 2)$、$x_(a 3)$（順に $x$、$y$、$z$ 成分）、大きさを $r_a$ と書きます。全電荷 $sum_a q_a$ も、双極子モーメント $sum_a q_a bold(r)_a$ も0で、4重極モーメントは次の値です（$delta_(j k)$ は、$j = k$ なら1、$j != k$ なら0）。
  $ Q_(j k) = sum_a q_a (3 x_(a j) x_(a k) - r_a^2 delta_(j k)) $

  この集まりを、遠くに固定された電荷がつくるポテンシャル $phi$ の中に置きます。集まりの大きさは、$phi$ が目立って変わる距離よりずっと小さいとします。

  #zu([1], fig-ion, [(2)・(3) の場面。$z$ 軸に沿った二酸化炭素の分子と、離れたイオン。軸の上は $alpha = 0$、真横は $alpha = 90 degree$ にあたる。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　集まりのポテンシャルエネルギー $U = sum_a q_a phi(bold(r)_a)$ を、原点のまわりで、$bold(r)_a$ の成分について2次まで展開し、次の式を示しなさい（微分の値は原点でのもの）。$phi$ がラプラス方程式を満たすことをどこで使ったか、なぜ満たすのかも書きなさい。
      $ U approx 1 / 6 sum_(j, k) Q_(j k) (partial^2 phi) / (partial x_j partial x_k) $],
    [(2)　集まりが $z$ 軸のまわりに対称で、$Q_(z z) = Q_0$、$Q_(x x) = Q_(y y) = -Q_0 \/ 2$、ほかの成分は0とします。原点から距離 $r$、$z$ 軸からの角が $alpha$ の点に、電荷 $q'$ のイオンが固定されているとき（図1）、$U$ を (1) の式から求めなさい。次に、4重極が遠くの点 $bold(r)$ につくるポテンシャルの式
      $ phi_4 (bold(r)) = 1 / (8 pi epsilon_0 r^3) sum_(j, k) Q_(j k) hat(r)_j hat(r)_k $
      を使って、イオンのポテンシャルエネルギーを求め、一致することを確かめなさい（$hat(r)_j$ は、原点から $bold(r)$ へ向かう単位ベクトルの成分）。],
    [(3)　二酸化炭素の分子を、$Q_0 = -2.9 times 10^(-39) "C" dot "m"^2$ の、この形の4重極とみなします（両はしが負、まん中が正。両はしの原子は中心から 0.116 nm）。中心から 0.40 nm に、$q' = +e$ のイオンがあるとき、イオンが分子の軸の上にある場合と、真横にある場合の $U$ を、eV の単位で求めなさい。分子は、イオンに対してどちら向きになろうとしますか。イオンがあっても分子の中の電荷の配置は変わらないとし、$1 \/ (4 pi epsilon_0) = 8.99 times 10^9$~N·m²/C² とします。],
  )
]
