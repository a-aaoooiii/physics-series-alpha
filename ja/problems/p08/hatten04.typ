#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第9節の確認問題9.3・到達テスト7(2) は、与えられた U がユニタリ行列であることを確かめて使う。ここは U を与えず、「どんな光を入れても強さの和が変わらない」ことだけから U の形と位相の差を導き、2枚のあいだに位相のずれを入れて、行き先が変わるしくみを調べる。

// 図1：2つの道と、同じ鏡2枚。あいだで道1の光だけ位相を φ 遅らせる
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let y1 = 1.1
  let y2 = 0
  arr((0, y1), (9.6, y1), color: c.blue, w: 1.1pt)
  arr((0, y2), (9.6, y2), color: c.orange, w: 1.1pt)
  for x in (2.0, 6.8) {
    rect((x, -0.4), (x + 1.0, y1 + 0.4), fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.8pt), radius: 2pt)
    content((x + 0.5, 0.72), lab(size: 8.5pt)[鏡])
    content((x + 0.5, 0.36), lab(size: 8.5pt)[$U$])
  }
  rect((4.4, y1 - 0.27), (5.4, y1 + 0.27), fill: white, stroke: (paint: c.blue, thickness: 0.8pt))
  content((4.9, y1), lab(size: 8.5pt, fill: c.blue)[$ee^(ii phi)$])
  content((4.9, y1 + 0.35), anchor: "south", lab(size: 8pt, fill: c.blue)[位相を遅らせる])
  content((-0.1, y1), anchor: "east", lab(size: 8.5pt, fill: c.blue)[道1])
  content((-0.1, y2), anchor: "east", lab(size: 8.5pt, fill: c.orange)[道2])
  content((9.7, y1), anchor: "west", lab(size: 8.5pt, fill: c.blue)[道1の出口])
  content((9.7, y2), anchor: "west", lab(size: 8.5pt, fill: c.orange)[道2の出口])
})

#problem([4], level: "hatten", title: [光を失わない鏡が、位相を決める], fuda: "8-2, 8-9, 3-7", time: [60分], types: ([説明],))[
  光が、2つの道1、道2を進みます。それぞれの道の光の振動を $op("Re") [a ee^(-ii omega t)]$、$op("Re") [b ee^(-ii omega t)]$ と書き、複素振幅の組を $bold(z) = (a, b)$ とします。光の強さは、複素振幅の絶対値の2乗に比例します。

  2つの道の光が鏡に当たると、一部は同じ道を、残りはもう一方の道を進み、複素振幅の組は $U bold(z)$ に変わります。$U$ は、2行2列の複素数の行列です。この鏡は光を吸わないので、強さの和は、#strong[どんな $bold(z)$ を入れても]変わりません。つまり、いつも $abs(U bold(z)) = abs(bold(z))$ です。

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　この条件だけから、どんな2つの組 $bold(z)$、$bold(w)$ でも、エルミート内積が $chevron.l U bold(z), U bold(w) chevron.r = chevron.l bold(z), bold(w) chevron.r$ となることを示しなさい。また、$U$ がユニタリ行列であることを示しなさい。],
    [(2)　2つの道に対して同じはたらきをする鏡では、次のように書けます（$p$ と $q$ は、0でない複素数）。
      $ U = mat(p, q; q, p) $
      $abs(p)^2 + abs(q)^2$ の値と、$p$ と $q$ の位相の差を求めなさい。また、強さを半分ずつに分ける鏡の行列を、$p$、$q$ がどちらも実数になるようには作れない理由を、式と、光を入れたときの強さの両方から説明しなさい。],
    [(3)　(2) の同じ鏡を2枚並べ、あいだで道1の光だけ、位相を $phi$ 遅らせます（複素振幅に $ee^(ii phi)$ をかけます。図1）。道1だけに光を入れたとき、入れた強さのうち、道2の出口に出る割合を、$abs(p)^2$、$abs(q)^2$、$phi$ で表しなさい。全部を道2の出口に出せるのは、どんな鏡で、$phi$ がいくらのときですか。$abs(p)^2 = 0.80$ の鏡では、最大で何%ですか。1枚目で分かれて2枚目で重なるだけなのに、$phi$ で行き先が変わる理由も説明しなさい。],
  )

  #zu([1], fig1, [2つの道と、同じ2枚の鏡。鏡のところで、それぞれの光の一部がもう一方の道へ移る。あいだで、道1の光だけ位相を遅らせる。])
]
