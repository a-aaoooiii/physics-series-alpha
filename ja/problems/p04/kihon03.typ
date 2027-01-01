#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：例題「空間の三角形の面積と、面に垂直な向き」（同じ置き方の3点 (1, 0, 0)、(0, 2, 0)、(0, 0, 3)）・確認問題3.1(3)・3.3(2) は、数値の三角形の面積と向き、四面体の体積を、成分の式で1つずつ求める。確認問題3.2(1) は、数値のベクトルで分配の決まりを練習する。ここは、成分の式を使わずに、基本ベクトルどうしの外積の和に分けて文字のまま出し、外積の成分が「座標の面に映した影の面積」であることを読み、直角のかどをもつ四面体の4つの面の面積の関係と、かどから斜めの面までの距離を、文字のまま2つの道で出す。

// 図1：直角のかど O をもつ四面体（x は手前、y は右、z は上。a : b : c = 3.0 : 3.6 : 2.4 で描く）。S は面の重心から
#let iso(x, y, z) = (y - 0.55 * x, z - 0.42 * x)
#let fig-k03 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (a, b, cc) = (3.0, 3.6, 2.4)
  let (O, A, B, C) = (iso(0, 0, 0), iso(a, 0, 0), iso(0, b, 0), iso(0, 0, cc))
  let ax(p, l, an) = {
    line(p.at(0), p.at(1), stroke: (paint: c.sub, thickness: 0.6pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content(p.at(1), anchor: an, lab(size: 8.5pt, fill: c.sub, l))
  }
  ax((A, iso(a + 0.8, 0, 0)), [$x$], "north-east")
  ax((B, iso(0, b + 0.8, 0)), [$y$], "north-west")
  ax((C, iso(0, 0, cc + 0.7)), [$z$], "south")
  line(A, B, C, close: true, fill: c.blue-l, stroke: (paint: c.blue, thickness: 1.2pt))
  let ds = (paint: c.sub, thickness: 0.8pt, dash: "dashed")
  line(O, A, stroke: ds)
  line(O, B, stroke: ds)
  line(O, C, stroke: ds)
  // S（面に垂直。図の中では、本当の向きを同じ見方で写したもの）
  let G = (a / 3, b / 3, cc / 3)
  let n = (b * cc, cc * a, a * b)
  let k = 0.26
  arr(iso(..G), iso(G.at(0) + k * n.at(0), G.at(1) + k * n.at(1), G.at(2) + k * n.at(2)), color: c.red, w: 1.5pt)
  let tip = iso(G.at(0) + k * n.at(0), G.at(1) + k * n.at(1), G.at(2) + k * n.at(2))
  content((tip.at(0) + 0.08, tip.at(1) - 0.05), anchor: "west", lab(size: 9pt, fill: c.red)[$bold(S)$])
  content((A.at(0) - 0.12, A.at(1) + 0.08), anchor: "east", lab[A $(a, 0, 0)$])
  content((B.at(0) + 0.05, B.at(1) + 0.12), anchor: "south-west", lab[B $(0, b, 0)$])
  content((C.at(0) - 0.12, C.at(1)), anchor: "east", lab[C $(0, 0, c)$])
  content((O.at(0) - 0.08, O.at(1) + 0.04), anchor: "south-east", lab[O])
})

#problem([3], level: "kihon", title: [三平方の定理の、面積版], fuda: "4-3", time: [20分])[
  $a$、$b$、$c$ を正の長さとします。3点 A$(a, 0, 0)$、B$(0, b, 0)$、C$(0, 0, c)$ と原点 O を頂点とする四面体を考えます（図1）。O は、3つの面が互いに垂直に集まる、直角のかどです。三角形 ABC の面を「斜めの面」と呼び、その面積を $S$ とします。

  斜めの面に垂直で、O から見て外を向き、大きさが面積 $S$ に等しいベクトルを $bold(S)$ と書くことにします。

  #zu([1], fig-k03, [直角のかど O をもつ四面体。破線は、斜めの面（青）の向こうに隠れた辺。$bold(S)$（赤）は、斜めの面に垂直で外を向く。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　O から A、B、C への矢印は、基本ベクトルを使って $a bold(e)_x$、$b bold(e)_y$、$c bold(e)_z$ と書けます。外積の成分の式を使わずに、分配の決まりと、基本ベクトルどうしの外積から、$bold(S) = (1 \/ 2)(b c, c a, a b)$ であることを示しなさい。],
    [(2)　O に集まる3つの面、三角形 OBC、OCA、OAB の面積を、それぞれ $S_1$、$S_2$、$S_3$ とします。$S^2 = S_1^2 + S_2^2 + S_3^2$ を示しなさい。また、この式が、ベクトルの大きさの式 $|bold(A)|^2 = A_x^2 + A_y^2 + A_z^2$ とどう対応しているかを、「斜めの面を座標の面に映した影」という言葉を使って説明しなさい。],
    [(3)　O から斜めの面までの距離を $h$ とします。$h$ を、次の2つの道で求めて、同じ式になることを確かめなさい。\ （ア）O から A への矢印の、$bold(S)$ の向きの成分\ （イ）四面体の体積を2通りに書いた $a b c \/ 6 = S h \/ 3$\ さらに、次の式を示しなさい。
      $ 1 / h^2 = 1 / a^2 + 1 / b^2 + 1 / c^2 $
      最後に、$a = 2$~cm、$b = 3$~cm、$c = 6$~cm のときの $S$ と $h$ を求めなさい（$sqrt(14) approx 3.74$）。],
  )
]
