#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題4.1・4.3 と到達テスト2(3) は、平行板の板どうしの力と、板をゆっくり動かす仕事を求める。ここは、板をばねで支えたときのつり合いを調べ、ポテンシャルの差が一定か電荷が一定かで、つり合いの安定性がまったく変わることを示す。

// 図1：固定した板（下）と、ばねで支えた動く板（上）。破線は、ばねが自然の長さのときの板の位置
#let spring-v(x, y0, y1, n: 7, w: 0.13) = {
  import cetz.draw: *
  let e = 0.1
  let ps = ((x, y0), (x, y0 - e))
  let dy = (y0 - y1 - 2 * e) / n
  for i in range(n) {
    ps.push((x + (if calc.rem(i, 2) == 0 { w } else { -w }), y0 - e - dy * (i + 0.5)))
  }
  ps.push((x, y1 + e))
  ps.push((x, y1))
  line(..ps, stroke: (paint: c.green, thickness: 0.8pt))
}
#let fig-plate = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let d = 1.7
  let x = 0.45
  let ceil = 3.0
  line((-2.0, ceil), (2.0, ceil), stroke: (paint: c.ink, thickness: 0.9pt))
  for k in range(10) {
    line((-1.8 + 0.4 * k, ceil), (-1.65 + 0.4 * k, ceil + 0.16), stroke: (paint: c.sub, thickness: 0.4pt))
  }
  spring-v(-0.9, ceil, d - x + 0.12)
  spring-v(0.9, ceil, d - x + 0.12)
  content((1.15, 2.42), anchor: "west", lab(size: 8pt, fill: c.green)[ばね（合わせて $k$）])
  rect((-1.6, d - x), (1.6, d - x + 0.12), fill: c.red-l, stroke: (paint: c.red, thickness: 0.8pt))
  rect((-1.6, -0.12), (1.6, 0), fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.8pt))
  content((-1.7, d - x + 0.06), anchor: "east", lab(size: 8pt, fill: c.red)[動く板])
  content((-1.7, -0.06), anchor: "east", lab(size: 8pt, fill: c.blue)[固定した板])
  line((-1.6, d), (3.05, d), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line((1.6, d - x), (2.5, d - x), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  line((1.6, 0), (3.05, 0), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  arr((2.2, d), (2.2, d - x), color: c.orange, w: 1.0pt, s: 0.4)
  content((2.3, d - x / 2), anchor: "west", lab(fill: c.orange)[$x$])
  line((2.9, 0), (2.9, d), stroke: (paint: c.ink, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((3.0, d / 2), anchor: "west", lab[$d$])
})

#problem([4], level: "hyojun", title: [引き合う板とばね：どこで急に閉じるか], fuda: "18-3, 18-4, 3-11", time: [40分], types: ([作図], [説明]))[
  真空の中に、面積 $A$ の2枚の導体の板が、平行に向かい合っています。1枚は固定されています。もう1枚は、合わせてばね定数 $k$ のばねで支えられ、固定した板に近づいたり離れたりします（図1）。ばねが自然の長さのとき、板の間隔は $d$ です。動く板がそこから固定した板へ近づいた距離を $x$（$0 <= x < d$）とします。間隔は $x$ ではなく $d - x$ です。端の影響と重力は無視します。

  #zu([1], fig-plate, [ばねで支えた板と、固定した板。破線は、ばねが自然の長さのときの、動く板の位置。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　2枚の板を電池につなぎ、ポテンシャルの差を $V$ に保ちます。つり合いの位置 $x$ と $V^2$ の関係を求め、$V^2$ を $x$ の関数としてグラフに描きなさい。板がつり合っていられるいちばん大きな $V$ を $V_"c"$ とします。$V_"c"$ と、そのときの $x$ を求めなさい。],
    [(2)　$V$ を保ったまま板が動くときには、電池も仕事をします。電池の分も入れたエネルギーを
      $ W(x) = 1 / 2 k x^2 - (epsilon_0 A V^2) / (2 (d - x)) $
      とします。2つ目の項にマイナスがつく理由を説明し、$-upright(d) W \/ upright(d) x$ が、動く板にはたらく力の和になることを確かめなさい。また、$V < V_"c"$ のとき、2つあるつり合いの位置のそれぞれが、安定か不安定かを答えなさい。],
    [(3)　電池で板に $Q$ と $-Q$ の電荷を与えてから、電池を切り離します。つり合いの位置を求め、安定かどうかを調べなさい。(2) と違う結果になる理由を、力の変わり方で説明しなさい。],
    [(4)　$k = 1.0$~N/m、$d = 3.0$~μm、$A = 1.0 times 10^(-8) space "m"^2$（1辺 0.10 mm の正方形）のとき、$V_"c"$ を求めなさい（$sqrt(90) approx 9.5$、$epsilon_0 = 8.85 times 10^(-12)$~F/m とします）。$V$ を0からゆっくり上げて $V_"c"$ をわずかにこえると、板はどうなりますか。],
  )
]
