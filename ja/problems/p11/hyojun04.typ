#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編のステップ1・確認問題10.2(2)・到達テスト8(1) は、膜の運動方程式を立て、膜を進む平面波の速さを求める。ステップ1〜3・確認問題6.1 の変数分離法は弦だけ。ここは4辺を固定した膜の基準振動を求め、振動数の同じ2つの基準振動を重ねると、動かない線が変わることを調べる。

// 図1：正方形の膜の (1, 2) と (2, 1)。破線は、いつも動かない線
#let fig-modes = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let w = 2.3
  let sq(ox) = {
    line((ox, 0), (ox + w + 0.45, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.35))
    line((ox, 0), (ox, w + 0.45), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.35))
    content((ox + w + 0.5, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
    content((ox, w + 0.5), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
    content((ox - 0.08, -0.08), anchor: "north-east", lab(size: 8pt, fill: c.sub)[$0$])
    content((ox + w, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[$L$])
    content((ox - 0.1, w), anchor: "east", lab(size: 8pt, fill: c.sub)[$L$])
  }
  rect((0, 0), (w, w / 2), fill: c.blue-l, stroke: none)
  rect((0, 0), (w, w), stroke: (paint: c.ink, thickness: 1.1pt))
  sq(0)
  line((0, w / 2), (w, w / 2), stroke: (paint: c.red, thickness: 1.1pt, dash: "dashed"))
  content((w / 2, w / 4), lab(size: 11pt, fill: c.blue)[$+$])
  content((w / 2, 3 * w / 4), lab(size: 11pt, fill: c.blue)[$-$])
  content((w / 2, -0.5), anchor: "north", lab(size: 8.5pt)[$(1, 2)$])
  let ox = 5.4
  rect((ox, 0), (ox + w / 2, w), fill: c.blue-l, stroke: none)
  rect((ox, 0), (ox + w, w), stroke: (paint: c.ink, thickness: 1.1pt))
  sq(ox)
  line((ox + w / 2, 0), (ox + w / 2, w), stroke: (paint: c.red, thickness: 1.1pt, dash: "dashed"))
  content((ox + w / 4, w / 2), lab(size: 11pt, fill: c.blue)[$+$])
  content((ox + 3 * w / 4, w / 2), lab(size: 11pt, fill: c.blue)[$-$])
  content((ox + w / 2, -0.5), anchor: "north", lab(size: 8.5pt)[$(2, 1)$])
})

#problem([4], level: "hyojun", title: [四角い膜の、動かない線], fuda: "11-5, 11-6, 11-10, 9-3", time: [45分], types: ([作図], [説明]))[
  ぴんと張った、1辺 $L$ の正方形の膜（$0 <= x <= L$、$0 <= y <= L$）があり、4つの辺はどこも動かないように固定されています。膜の面に垂直なずれ $u(x, y, t)$ は、波の速さを $v$ として、2次元の波動方程式
  $ (partial^2 u) / (partial t^2) = v^2 ((partial^2 u) / (partial x^2) + (partial^2 u) / (partial y^2)) $
  に従います。図1は、(1) で求める基準振動のうちの2つの、ある瞬間のようすです。

  #zu([1], fig-modes, [(1) の基準振動 $(1, 2)$ と $(2, 1)$ の、ある瞬間のずれの符号。赤の破線は、いつも動かない線。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$u = X(x) Y(y) q(t)$ の形の解を探して、基準振動が
      $ sin (m pi x) / L sin (n pi y) / L cos(omega_(m n) t - phi) quad (m, n = 1, 2, 3, dots) $
      の形（とその定数倍）で、振動数が $f_(m n) = (v \/ (2 L)) sqrt(m^2 + n^2)$ であることを示しなさい。これを基準振動 $(m, n)$ と呼びます。],
    [(2)　$(1, 1)$ の振動数が 100~Hz のとき、低いほうから5つの振動数を求めなさい（$sqrt(5) approx 2.24$、$sqrt(10) approx 3.16$、$sqrt(26) approx 5.10$）。両端を固定した弦と比べて、この膜をたたいた音の高さがはっきり聞こえにくい理由を説明しなさい。],
    [(3)　$(1, 2)$ と $(2, 1)$ では、膜のふちのほかに、いつも動かない線が1本ずつあります（図1）。2つは振動数が同じなので、同じ振幅と位相で足しても引いても、形を保ったまま振動します。差 $(1, 2) - (2, 1)$ の動かない線が、対角線 $y = x$ であることを示しなさい。和 $(1, 2) + (2, 1)$ と、和 $(1, 3) + (3, 1)$ についても、動かない線の式を求め、3つとも図に描きなさい。$sin 3 theta = 3 sin theta - 4 sin^3 theta$ を使ってかまいません。],
    [(4)　(2) の膜（$(1, 1)$ の振動数が 100~Hz）を、対角線 $y = x$ で切って、直角二等辺三角形の膜にし、3つの辺を固定します。張り方は変えません。いちばん低い振動数はいくらになりますか。理由とともに答えなさい。],
  )
]
