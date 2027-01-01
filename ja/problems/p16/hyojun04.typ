#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題4.1(3) は、1本の渦の場を角の勾配で書き、軸を囲む循環が残る理由を問う。到達テスト6(4) も軸は1本。ここは逆向きの2本の渦で、単連結でない領域でもポテンシャルが作れる例を調べ、「見込む角」としてその形を求めて描く。

// 図1：A、B のまわりの角 α₁、α₂ と、点 P から線分 AB を見込む角 β
#let fig-angles = cetz.canvas(length: 1.15cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let (A, B, P) = ((-1.3, 0), (1.3, 0), (2.0, 2.1))
  line((-2.4, 0), (3.2, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.7), (0, 2.4), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.26, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 2.46), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  line(A, B, stroke: (paint: c.ink, thickness: 2pt))
  line(A, P, stroke: (paint: c.blue, thickness: 0.9pt))
  line(B, P, stroke: (paint: c.blue, thickness: 0.9pt))
  let a1 = calc.atan2(3.3, 2.1)
  let a2 = calc.atan2(0.7, 2.1)
  curve(u => (-1.3 + 0.55 * calc.cos(u), 0.55 * calc.sin(u)), 0deg, a1, n: 20, stroke: (paint: c.blue, thickness: 0.7pt))
  content((-0.68, 0.2), anchor: "west", lab(fill: c.blue)[$alpha_1$])
  curve(u => (1.3 + 0.4 * calc.cos(u), 0.4 * calc.sin(u)), 0deg, a2, n: 20, stroke: (paint: c.blue, thickness: 0.7pt))
  content((1.76, 0.24), anchor: "west", lab(fill: c.blue)[$alpha_2$])
  curve(u => (2.0 + 0.6 * calc.cos(u), 2.1 + 0.6 * calc.sin(u)), 180deg + a1, 180deg + a2, n: 20, stroke: (paint: c.red, thickness: 0.8pt))
  content((1.52, 1.52), anchor: "north-east", lab(fill: c.red)[$beta$])
  circle(P, radius: 0.05, fill: c.ink, stroke: none)
  content((2.08, 2.14), anchor: "west", lab[P])
  // 渦の向き
  for (p, g, nm, tx) in ((A, 1, [A], [$(-c, 0)$]), (B, -1, [B], [$(c, 0)$])) {
    circle(p, radius: 0.06, fill: c.orange, stroke: none)
    let f(u) = (p.at(0) + 0.3 * calc.cos(u), 0.3 * calc.sin(u))
    let (s, e) = if g > 0 { (200deg, 340deg) } else { (340deg, 200deg) }
    curve(f, s, e, n: 20, stroke: (paint: c.orange, thickness: 1pt))
    arr(f(e - g * 12deg), f(e), color: c.orange, w: 1pt, s: 0.5)
    content((p.at(0), -0.38), anchor: "north", lab(size: 8.5pt)[#nm #tx])
  }
})

#problem([4], level: "hyojun", title: [2本の渦と、線分を見込む角], fuda: "16-1, 16-4, 16-5", time: [40分], types: ([作図], [説明]))[
  $x y$ 平面の点 $upright(A) (-c, 0)$ と $upright(B) (c, 0)$（$c > 0$）を通り、$z$ 軸に平行な2本の軸を考えます。A から点 P へ向かう向きと、B から P へ向かう向きが、$x$ 軸の正の向きとなす角（反時計回りが正）を、それぞれ $alpha_1$、$alpha_2$ とします（図1）。2本の軸のまわりの、強さが同じで逆向きの渦を重ねた場
  $ bold(E) = kappa (nabla alpha_1 - nabla alpha_2) quad (kappa > 0) $
  を調べます。場は $z$ によらないので、$x y$ 平面の上で考えます。

  1本の軸のまわりの渦の場 $kappa nabla alpha_1$ について、次のことは使ってかまいません。軸からの距離が $rho$ の点での大きさは $kappa \/ rho$ で、向きは軸を中心とする円にそって反時計回りです。軸の外では回転が0で、軸を反時計回りに1周する循環は $2 pi kappa$ です。

  #zu([1], fig-angles, [A、B のまわりの角 $alpha_1$、$alpha_2$ と、点 P から線分 AB を見込む角 $beta$。橙の矢印は、2本の渦の回る向き。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　反時計回りに1周する道で、A だけを囲むもの、B だけを囲むもの、両方を囲むものについて、$bold(E)$ の循環を求めなさい。また、平面から線分 AB を除いた領域は単連結ではないのに、この領域の中のどの閉じた道でも循環が0になります。その理由を説明しなさい。],
    [(2)　(1) から、線分 AB を除いた領域には、$bold(E) = -nabla Phi$ となる $Phi$ があります。点 P から線分 AB を見込む角 $angle upright("APB")$ を $beta$（$0 <= beta <= pi$）とすると、$y > 0$ で $Phi = kappa beta$、$y < 0$ で $Phi = -kappa beta$ と書けることを示しなさい。線分 AB を上から下へ横切ると、$Phi$ の値はどれだけ変わりますか。],
    [(3)　$Phi$ が一定の線は、どんな曲線ですか。$Phi = plus.minus kappa pi \/ 3$、$plus.minus kappa pi \/ 2$、$plus.minus 2 kappa pi \/ 3$ の線を描き、$bold(E)$ の流線のおよそのようすと向きを書き加えなさい。原点での $bold(E)$ も求めなさい。],
    [(4)　原点から遠い点（極座標で $s$ が $c$ よりずっと大きい点）では、$Phi approx 2 c kappa sin phi \/ s$ となることを示し、$bold(E)$ の大きさを求めなさい。渦が1本だけのときと比べなさい。],
  )
]
