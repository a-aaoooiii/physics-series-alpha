#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題7.3はガンマ関数の値を1つずつ求める。ここはガウス積分と同じ手で、2つのガンマ関数の積の式を導き、4乗のポテンシャルエネルギーの周期（第3巻 第11節の深追い注意で触れただけの運動）を求める。

// 図1：自然の長さの2本のばねにつながれた物体（上から見た図）
#let fig-spring = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let spring(a, b, n: 9, amp: 0.11, lead: 0.28) = {
    let (dx, dy) = (b.at(0) - a.at(0), b.at(1) - a.at(1))
    let l = calc.sqrt(dx * dx + dy * dy)
    let (ux, uy) = (dx / l, dy / l)
    let P(s, h) = (a.at(0) + ux * s - uy * h, a.at(1) + uy * s + ux * h)
    let pts = (a, P(lead, 0))
    let w = (l - 2 * lead) / n
    for i in range(n) { pts.push(P(lead + w * (i + 0.5), if calc.rem(i, 2) == 0 { amp } else { -amp })) }
    pts.push(P(l - lead, 0))
    pts.push(b)
    line(..pts, stroke: (paint: c.blue, thickness: 0.8pt))
  }
  let L = 3.1
  let y = 0.95
  // 動く直線（溝）
  line((0, -1.45), (0, 1.75), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.1, 1.7), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  line((-L, 0), (L, 0), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  // 壁の留め具
  for s in (-1, 1) {
    rect((s * L, -0.45), (s * (L + 0.18), 0.45), fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.7pt))
  }
  spring((-L, 0), (-0.12, y))
  spring((L, 0), (0.12, y))
  circle((0, y), radius: 0.17, fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.9pt))
  content((0.24, y + 0.2), anchor: "west", lab(size: 8pt, fill: c.orange)[$m$])
  line((-0.35, 0), (-0.35, y - 0.12), stroke: (paint: c.red, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.red, scale: 0.35))
  content((-0.42, 0.3), anchor: "east", lab(size: 8pt, fill: c.red)[ずれ $x$])
  line((0, -0.35), (L, -0.35), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((L / 2, -0.4), anchor: "north", lab(size: 8pt)[自然の長さ $L$])
  content((-L + 0.75, 0.62), anchor: "south", lab(size: 8pt, fill: c.blue)[$k$])
  content((L - 0.75, 0.62), anchor: "south", lab(size: 8pt, fill: c.blue)[$k$])
})

#problem([5], level: "hyojun", title: [ガンマ関数の積と、4乗のポテンシャルの周期], fuda: "10-7, 5-6", time: [45分], types: ([長い計算],))[
  なめらかな水平面の上で、質量 $m$ の物体が、ばね定数 $k$、自然の長さ $L$ の同じ2本の軽いばねで、左右の壁につながれています（図1）。まん中にあるとき、ばねはどちらも自然の長さです。物体を、ばねと垂直な向きに動かします。

  #zu([1], fig-spring, [上から見た図。物体は、2本のばねと垂直な直線（破線）に沿って往復する。])

  物体が、まん中から $x$ だけずれると、ずれが $L$ よりずっと小さいとき、2本のばねはどちらも $x^2 \/ (2 L)$ だけのびます。したがって、ポテンシャルエネルギーは
  $ U(x) = 2 times 1 / 2 k (x^2 / (2 L))^2 = c x^4, quad c = k / (4 L^2) $
  とみなせます。物体は、まん中をはさんで、振れ幅 $A$ で往復します。この往復の周期 $T$ を求めます。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　ガンマ関数 $Gamma(s) = integral_0^infinity t^(s - 1) upright(e)^(-t) dif t$（$s > 0$）について、$Gamma(p) = 2 integral_0^infinity x^(2 p - 1) upright(e)^(-x^2) dif x$（$p > 0$）を示しなさい。さらに、$p > 0$、$q > 0$ のとき、次の式が成り立つことを示し、$p = q = 1 \/ 2$ とおいて $Gamma(1 \/ 2)$ の値を求めなさい。
      $ Gamma(p) Gamma(q) = 2 Gamma(p + q) integral_0^(pi \/ 2) cos^(2 p - 1) phi thin sin^(2 q - 1) phi dif phi $],
    [(2)　周期が次の式になることを示しなさい。
      $ T = 4 / A sqrt(m / (2 c)) integral_0^1 (dif u) / sqrt(1 - u^4) $],
    [(3)　(2) の積分を、(1) を使って $Gamma(1 \/ 4)$、$Gamma(3 \/ 4)$ で表し、$T$ を $m$、$c$、$A$ で表しなさい。$m = 0.20$~kg、$k = 80$~N/m、$L = 0.50$~m、$A = 0.10$~m のときの $T$ も求めなさい（$Gamma(1 \/ 4) approx 3.63$、$Gamma(3 \/ 4) approx 1.23$、$sqrt(pi) approx 1.77$、$2 sqrt(2) approx 2.83$）。],
    [(4)　振れ幅を2倍にすると、周期は何倍になりますか。ばねの長さの向きに動く単振動（$U = k x^2 \/ 2$）では、周期は振れ幅によりません。違いが生まれる理由を、力の大きさに注目して説明しなさい。],
  )
]
