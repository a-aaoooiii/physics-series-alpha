#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第6節の例題（2つの温度）と確認問題6.1・6.2 は、微分方程式を与えて解を求める。ここは逆に、1日分の結果の行列 M から、続いて起こる変化の行列 A を求める。M の成分をそのまま「1日あたりの割合」と読めない理由も問う。

// 図1：行きと帰りの管でつながれた2つの水そう。水面の高さは同じで、幅が水の量（300 L と 200 L）に比例
#let fig-tanks = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let h = 1.5
  let tank(x0, w, col, name) = {
    rect((x0, 0), (x0 + w, h), fill: c.blue-l, stroke: none)
    line((x0, h + 0.3), (x0, 0), (x0 + w, 0), (x0 + w, h + 0.3), stroke: (paint: c.ink, thickness: 1pt))
    content((x0 + w / 2, h / 2), align(center, lab[#name]))
  }
  tank(0, 3.0, c.blue, [水そう A\ 300 L])
  tank(5.2, 2.0, c.blue, [水そう B\ 200 L])
  for y in (1.15, 0.35) {
    rect((3.0, y - 0.09), (5.2, y + 0.09), fill: white, stroke: (paint: c.sub, thickness: 0.6pt))
  }
  arr((3.5, 1.15), (4.7, 1.15), color: c.orange, w: 1.1pt)
  arr((4.7, 0.35), (3.5, 0.35), color: c.orange, w: 1.1pt)
  content((4.1, 1.3), anchor: "south", lab(size: 8pt, fill: c.orange)[流量 $f$])
  content((4.1, 0.2), anchor: "north", lab(size: 8pt, fill: c.orange)[流量 $f$])
})

#problem([2], level: "hyojun", title: [1日ごとの表から、続いて起こる変化を取り出す], fuda: "9-2, 9-6", time: [35分], types: ([説明],))[
  300 L の水が入った水そう A と、200 L の水が入った水そう B を、行きの管と帰りの管でつなぎ、同じ流量 $f$（L/日）で水を行き来させます（図1）。どちらの水そうも、いつもよくかき混ぜてあり、水の量は変わりません。A と B の中の色素の量を $a$、$b$（g）とし、$bold(x) = (a, b)$ と並べます。色素の量を1日ごとにはかって表にすると、$n$ 日目の $bold(x)$ を $bold(x)_n$ として、いつも
  $ bold(x)_(n + 1) = M bold(x)_n, quad M = mat(4 \/ 5, 3 \/ 10; 1 \/ 5, 7 \/ 10) $
  の関係があったとします。$ln 2 = 0.693$、$1 \/ sqrt(2) = 0.707$ を使ってかまいません。

  #zu([1], fig-tanks, [行きと帰りの管でつながれた2つの水そう。2本の管の流量は等しく、水の量は変わらない。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$M$ の固有値と固有ベクトルを求めなさい。はじめに色素がすべて A にあるとき、$n$ 日後に A にある色素の割合を求めなさい。また、長い時間がたったときの割合を答え、それが何を意味するかを説明しなさい。],
    [(2)　色素は、1日に1回ではなく、続けて移っています。そこで、$bold(x)' = A bold(x)$（$'$ は時刻での微分。時刻は日で測る）と表します。$A$ は時刻によらない2行2列の行列で、固有値は実数、固有ベクトルは $M$ と同じだとします。$upright(e)^A = M$（1日分の変化）となる $A$ を求め、$A = 2 (ln 2) (M - I)$ と書けることを示しなさい。],
    [(3)　流量 $f$ を求めなさい。また、「$M$ の2行1列が $1 \/ 5$ だから、A からは1日に $1 \/ 5$ の割合で色素が出ていく。流量は $300 times 1 \/ 5 = 60$~L/日だ」という考えは、なぜ正しくないのでしょうか。はじめに色素がすべて A にあるとき、半日で B に移っている割合を求め、それを使って説明しなさい。],
  )
]
