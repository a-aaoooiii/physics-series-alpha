#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第1節の例題「導線でつないだ2つの導体球」と確認問題1.2 は、2つの球を1回だけつないで電荷の比を求める。ここは、つなぐ操作をくり返した行き先を等比級数で求め、空洞の中からふれる方法とくらべて、ポテンシャルが上がり続ける理由と、エネルギーの出どころまで問う。

// 図1：(A) 遠く離したまま導線で外側につなぐ (B) 穴から入れて内側の壁にふれさせる
#let shell-hole(o) = {
  import cetz.draw: *
  let (x0, y0) = o
  let (r1, r2) = (1.0, 1.12)
  let (a0, a1) = (107deg, 433deg)
  let ps = ()
  for i in range(81) {
    let a = a0 + (a1 - a0) * i / 80
    ps.push((x0 + r2 * calc.cos(a), y0 + r2 * calc.sin(a)))
  }
  for i in range(81) {
    let a = a1 - (a1 - a0) * i / 80
    ps.push((x0 + r1 * calc.cos(a), y0 + r1 * calc.sin(a)))
  }
  line(..ps, close: true, fill: luma(215), stroke: (paint: c.ink, thickness: 0.7pt))
}
#let fig-touch-a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  shell-hole((0, 0))
  line((0, 0), (0.8, -0.6), stroke: (paint: c.sub, thickness: 0.6pt))
  content((0.3, -0.35), anchor: "north-east", lab[$R$])
  curve(t => (-1.12 - 2.35 * t, 0.16 * calc.sin(t * 360deg)), 0, 1, n: 40, stroke: (paint: c.green, thickness: 0.9pt))
  content((-2.3, -0.28), anchor: "north", lab(size: 8pt, fill: c.green)[細くて長い導線])
  circle((-3.7, 0), radius: 0.23, fill: c.red-l, stroke: (paint: c.red, thickness: 0.8pt))
  content((-3.7, 0.32), anchor: "south", lab(fill: c.red)[$q$])
  content((-3.7, -0.32), anchor: "north", lab[$r$])
})
#let fig-touch-b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  shell-hole((0, 0))
  line((0.38, 1.75), (-0.594, -0.126), stroke: (paint: c.sub, thickness: 1.6pt))
  circle((-0.7, -0.33), radius: 0.23, fill: c.red-l, stroke: (paint: c.red, thickness: 0.8pt))
  content((0.46, 1.62), anchor: "west", lab(size: 8pt, fill: c.sub)[絶縁された柄])
  content((-1.55, -0.95), anchor: "north", lab(size: 8pt)[壁にふれる])
  line((-1.5, -0.95), (-0.98, -0.45), stroke: (paint: c.sub, thickness: 0.5pt))
})

#problem([1], level: "hyojun", title: [外からふれる、中からふれる], fuda: "18-1, 18-2, 18-3, 2-5", time: [30分], types: ([説明],))[
  小さな穴のあいた、中が空の大きな導体球（半径 $R$、壁はうすい）が、絶縁された台の上にあります。はじめの電荷は0です。電荷を運ぶのは、絶縁された柄のついた小さな導体球（半径 $r$、$r < R$）です。小さな球は、毎回、大きな球から十分遠いところで、ポテンシャルが $V_0$（$V_0 > 0$）になるまで帯電させます。このときの小さな球の電荷を $q$ とします。

  次の2つの方法のどちらかで大きな球に電荷を移し、それをくり返します（図1）。
  - 方法A：小さな球を大きな球から遠く離したまま、細くて長い導線で大きな球の外側の表面とつなぐ。電荷が動かなくなったら、導線をはずす。
  - 方法B：小さな球を穴から空洞の中に入れ、内側の壁にふれさせてから、取り出す。
  導線の電荷と、穴があることの影響は無視します。ポテンシャルの基準は無限遠です。

  #zu([1], {
    set text(size: 9pt)
    grid(columns: 2, column-gutter: 16mm, row-gutter: 5pt, align: center + bottom,
      fig-touch-a, fig-touch-b,
      [方法A：遠く離したまま、外側とつなぐ], [方法B：中に入れて、内側の壁にふれる],
    )
  }, [大きな導体球（断面）に電荷を移す2つの方法。方法Aの2つの球は、実際にはずっと遠く離れている。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　方法Aを $n$ 回くり返したあとの大きな球の電荷 $Q_n$ を、$q$、$R$、$r$、$n$ で表しなさい。$n$ を大きくしていくと、大きな球のポテンシャルはいくらに近づきますか。その値になる理由も答えなさい。また、$R = 9 r$ のとき、電荷が行き先の値の9割をはじめてこえるのは何回目ですか（$log_10 0.90 = -0.0458$ とします）。],
    [(2)　方法Bを $n$ 回くり返したあとの、大きな球の電荷とポテンシャルを求めなさい。大きな球のポテンシャルが $V_0$ をこえたあとも電荷が移り続けるのはなぜか、説明しなさい。],
    [(3)　方法Bで、$R = 0.15$~m、$r = R \/ 9$、$V_0 = 1.0 times 10^4$~V とします。大きな球の表面の電場が、空気の放電の目安 $3.0 times 10^6$~V/m になるのは何回目ですか。また、$n$ 回目に、小さな球を遠くから空洞の中心まで運ぶのに要る仕事を、$q$、$R$、$n$ で表し、大きな球にたまった静電エネルギーがどこから来たかを説明しなさい。],
  )
]
