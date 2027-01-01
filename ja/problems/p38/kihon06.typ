#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：図6.1・ステップ5 は、正しい図から波長と振れ幅を読む。ここは、まちがいが1か所ずつある4枚の図を、方程式と境界の条件の言葉で直し、正しい図を描く。振れ幅の比を上下からはさむ不等式は、本編にない。

// 図1：上はポテンシャル（0 < x < a で 0、a < x < 2a で V₁、x > 2a で V₂）。下の4枚は、a = 1、ℏ²/(2m) = 1 として V₁ = 90、V₂ = 115.17 で計算した。
// (ア) E = 107 で、右の遠くで0に近づく解を左へ延ばしたもの（x = 0 で0にならない）
// (イ) E = 93 の左の波と、x > 2a の減る波のあいだを、波数 14.143（正しくは √3 = 1.73）の短い波でつないだもの（x = a・2a で値も傾きもつながる）
// (ウ) E = 108 で、左からの解を x = 2a まで正しく延ばし、その先だけを、軸のほうへ曲がる波数 2.5 の波にして、軸に着いたところで止めたもの
// (エ) E = 99 で、左からの解と右からの解を、x = a で値だけそろえてつないだもの
#let k06-v1 = 90.0
#let k06-v2 = 115.1698
// 区間の左端での値 p と傾き d から、波数 k の波
#let k06-w(p, d, k, s) = p * calc.cos(k * s) + d / k * calc.sin(k * s)
#let k06-wd(p, d, k, s) = -p * k * calc.sin(k * s) + d * calc.cos(k * s)
// 右の遠くで0に近づく解（x = 2 で 1）を、x = 1、0 まで延ばした値と傾き
#let k06-right(e) = {
  let (k1, k2, ka) = (calc.sqrt(e), calc.sqrt(e - k06-v1), calc.sqrt(k06-v2 - e))
  let (p1, d1) = (k06-w(1, -ka, k2, -1), k06-wd(1, -ka, k2, -1))
  (k1: k1, k2: k2, ka: ka, p1: p1, d1: d1, p0: k06-w(p1, d1, k1, -1), d0: k06-wd(p1, d1, k1, -1))
}
#let k06-panel(ox, oy, name, f, end: 3.05) = {
  import cetz.draw: *
  let (sx, sy) = (1.85, 0.5)
  let st = (paint: c.sub, thickness: 0.5pt)
  for v in (1, 2) { line((ox + v * sx, oy - 0.9), (ox + v * sx, oy + 0.9), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed")) }
  line((ox, oy), (ox + 3.15 * sx, oy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((ox, oy - 0.9), (ox, oy + 0.9), stroke: 1.8pt + c.sub)
  for k in range(0, 8) { line((ox - 0.16, oy - 0.9 + k * 0.23), (ox, oy - 0.78 + k * 0.23), stroke: 0.4pt + c.sub) }
  for (v, t) in ((0, [0]), (1, [$a$]), (2, [$2 a$])) { content((ox + v * sx, oy - 0.96), anchor: "north", lab(size: 8pt, fill: c.sub, t)) }
  content((ox + 3.17 * sx, oy), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  let n = 260
  line(..range(0, n + 1).map(i => { let x = end * i / n; (ox + x * sx, oy + f(x) * sy) }), stroke: 1.3pt + c.blue)
  content((ox - 0.25, oy + 0.72), anchor: "east", lab(size: 9pt, name))
}
// 左の壁で0になる解（左の振れ幅を1）の、x = 1 での値と傾き
#let k06-left(e) = {
  let (k1, k2, ka) = (calc.sqrt(e), calc.sqrt(e - k06-v1), calc.sqrt(k06-v2 - e))
  (k1: k1, k2: k2, ka: ka, p1: calc.sin(k1), d1: k1 * calc.cos(k1))
}
#let fig-k06 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // ポテンシャル
  let (sx, ox, oy) = (1.85, 3.6, 3.35)
  let st = (paint: c.sub, thickness: 0.5pt)
  line((ox, oy), (ox + 3.15 * sx, oy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((ox, oy + 1.75), (ox, oy), (ox + sx, oy), (ox + sx, oy + 0.75), (ox + 2 * sx, oy + 0.75), (ox + 2 * sx, oy + 1.4), (ox + 3.05 * sx, oy + 1.4), stroke: 1.5pt + c.ink)
  for k in range(0, 7) { line((ox - 0.16, oy + k * 0.24), (ox, oy + 0.12 + k * 0.24), stroke: 0.4pt + c.sub) }
  line((ox, oy + 1.1), (ox + 3.05 * sx, oy + 1.1), stroke: (paint: c.orange, thickness: 1pt, dash: "dashed"))
  content((ox + 3.1 * sx, oy + 1.06), anchor: "west", lab(size: 8pt, fill: c.orange)[$E$])
  content((ox + 3.1 * sx, oy + 1.42), anchor: "west", lab(size: 8pt)[$V_2$])
  content((ox + 1.5 * sx, oy + 0.68), anchor: "north", lab(size: 8pt)[$V_1$])
  content((ox + 0.5 * sx, oy + 0.08), anchor: "south", lab(size: 8pt)[$V = 0$])
  for (v, t) in ((0, [0]), (1, [$a$]), (2, [$2 a$])) { content((ox + v * sx, oy - 0.08), anchor: "north", lab(size: 8pt, fill: c.sub, t)) }
  content((ox + 3.17 * sx, oy), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((ox - 0.25, oy + 1.5), anchor: "east", lab(size: 8pt)[$V(x)$])
  // (ア)
  let q = k06-right(107)
  let na = calc.sqrt(q.p1 * q.p1 + q.d1 * q.d1 / q.k1 / q.k1)
  k06-panel(0, 1.3, [ア], x => (if x <= 1 { k06-w(q.p0, q.d0, q.k1, x) } else if x <= 2 { k06-w(q.p1, q.d1, q.k2, x - 1) } else { calc.exp(-q.ka * (x - 2)) }) / na)
  // (イ)
  let g = k06-left(93)
  let qq = 14.143205
  k06-panel(7.5, 1.3, [イ], x => if x <= 1 { calc.sin(g.k1 * x) } else if x <= 2 { k06-w(g.p1, g.d1, qq, x - 1) } else { k06-w(g.p1, g.d1, qq, 1) * calc.exp(-g.ka * (x - 2)) })
  // (ウ)
  let h = k06-left(108)
  let (p2, d2) = (k06-w(h.p1, h.d1, h.k2, 1), k06-wd(h.p1, h.d1, h.k2, 1))
  let s0 = calc.atan(-p2 * 2.5 / d2).rad() / 2.5
  k06-panel(0, -1.4, [ウ], x => if x <= 1 { calc.sin(h.k1 * x) } else if x <= 2 { k06-w(h.p1, h.d1, h.k2, x - 1) } else if x <= 2 + s0 { k06-w(p2, d2, 2.5, x - 2) } else { 0 })
  // (エ)
  let r = k06-right(99)
  let cc = r.p1 / calc.sin(r.k1)
  k06-panel(7.5, -1.4, [エ], x => (if x <= 1 { cc * calc.sin(r.k1 * x) } else if x <= 2 { k06-w(r.p1, r.d1, r.k2, x - 1) } else { calc.exp(-r.ka * (x - 2)) }) / 1.6)
})

#problem([6], level: "kihon", title: [4枚のスケッチの、どこがおかしいか], fuda: "38-6, 38-7", time: [20分], types: ([作図], [説明]))[
  $x < 0$ には無限に高い壁があります。$0 < x < a$ では $V = 0$、$a < x < 2 a$ では $V = V_1$、$x > 2 a$ では $V = V_2$ です（$V_1$ と $V_2$ は有限で、$0 < V_1 < V_2$）。このポテンシャルの中の粒子の定常状態で、エネルギーが $V_1 < E < V_2$ のものを考えます。その $phi(x)$ を、4人がそれぞれスケッチしました（図1のア〜エ）。$E$ は、図ごとに違っていてもかまいません。ところが、どの図にも、1か所ずつまちがいがあります。

  #zu([1], fig-k06, [上：ポテンシャル $V(x)$ とエネルギー $E$。下：4枚の $phi(x)$ のスケッチ。どれも1か所ずつまちがっている。])

  $phi$ は、時間に依存しないシュレディンガー方程式を書きかえた
  $ (dif^2 phi) / (dif x^2) = (2 m) / ℏ^2 (V(x) - E) phi $
  を満たします。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　4枚のそれぞれについて、まちがっている場所と、その理由を答えなさい。],
    [(2)　正しい $phi$ の図を1枚描きなさい。波長は、$0 < x < a$ で $0.6 a$、$a < x < 2 a$ で $1.4 a$ くらいとします。],
    [(3)　$0 < x < a$ と $a < x < 2 a$ の波数を $k_1$、$k_2$、振れ幅を $B_1$、$B_2$ とします。波数 $k$ の波 $phi = B sin(k x + delta)$ では、どの場所でも $B^2 = phi^2 + (phi')^2 \/ k^2$ であることを示しなさい。これを $x = a$ で使って、$B_1 <= B_2 <= (k_1 \/ k_2) B_1$ を示しなさい。],
  )
]
