#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：左 = e_x を2つの向きに分ける、右 = それぞれの行き先をつなぐ
#let fig-k01a = cetz.canvas(length: 1.75cm, {
  import cetz.draw: *
  let ax(ox, x1) = {
    arr((ox - 0.45, 0), (ox + x1, 0), color: c.sub, w: 0.5pt, s: 0.45)
    arr((ox, -0.3), (ox, 1.3), color: c.sub, w: 0.5pt, s: 0.45)
    content((ox + x1 + 0.04, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
    content((ox, 1.33), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  }
  // 左
  ax(0, 1.55)
  arr((0, 0), (1, 0), color: c.ink, w: 1.8pt, s: 0.7)
  arr((0, 0), (2 / 3, 1 / 3), color: c.blue, w: 1.1pt)
  arr((2 / 3, 1 / 3), (1, 0), color: c.green, w: 1.1pt)
  content((0.42, 0.34), anchor: "south", box(fill: white, inset: 1pt, lab(fill: c.blue)[$(1 \/ 3)(2, 1)$]))
  content((0.9, 0.2), anchor: "south-west", lab(fill: c.green)[$-(1 \/ 3)(-1, 1)$])
  content((0.55, -0.07), anchor: "north", lab[$bold(e)_x$])
  // 右
  let o = 3.1
  ax(o, 1.75)
  arr((o, 0), (o + 1, 1), color: c.ink, w: 1.8pt, s: 0.7)
  arr((o, 0), (o + 4 / 3, 2 / 3), color: c.blue, w: 1.1pt)
  arr((o + 4 / 3, 2 / 3), (o + 1, 1), color: c.green, w: 1.1pt)
  content((o + 0.95, 0.4), anchor: "north-west", lab(fill: c.blue)[2倍])
  content((o + 1.24, 0.86), anchor: "south-west", lab(fill: c.green)[$-1$ 倍])
  content((o + 0.82, 1.06), anchor: "south", lab[$f(bold(e)_x) = (1, 1)$])
  // あいだの矢印
  arr((2.02, 0.55), (2.52, 0.55), color: c.sub, w: 0.9pt)
  content((2.27, 0.62), anchor: "south", lab(fill: c.sub)[$f$])
})

// 図3：(1, 0) に A を0〜5回かけた点。破線は (2, 1) の向きの直線
#let fig-k01b = cetz.canvas(length: 0.43cm, {
  import cetz.draw: *
  arr((-0.8, 0), (23.2, 0), color: c.sub, w: 0.5pt, s: 0.45)
  arr((0, -0.8), (0, 12.4), color: c.sub, w: 0.5pt, s: 0.45)
  content((23.3, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 12.5), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  for k in (5, 10, 15, 20) {
    line((k, -0.12), (k, 0.12), stroke: (paint: c.sub, thickness: 0.5pt))
    content((k, -0.25), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  for k in (5, 10) {
    line((-0.12, k), (0.12, k), stroke: (paint: c.sub, thickness: 0.5pt))
    content((-0.25, k), anchor: "east", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  line((0, 0), (23, 11.5), stroke: (paint: c.green, thickness: 0.8pt, dash: "dashed"))
  content((15.6, 8.1), anchor: "south-east", lab(fill: c.green)[$(2, 1)$ の向き])
  for (x, y) in ((1, 0), (1, 1), (3, 1), (5, 3), (11, 5), (21, 11)) {
    line((0, 0), (x, y), stroke: (paint: c.blue, thickness: 0.4pt))
  }
  for (x, y) in ((1, 0), (1, 1), (3, 1), (5, 3), (11, 5), (21, 11)) {
    circle((x, y), radius: 0.17, fill: c.blue, stroke: none)
  }
  content((1.1, 1.25), anchor: "south", lab(size: 8pt, fill: c.blue)[1回])
  content((3.25, 0.95), anchor: "west", lab(size: 8pt, fill: c.blue)[2回])
  content((4.8, 3.2), anchor: "south", lab(size: 8pt, fill: c.blue)[3回])
  content((11.2, 4.8), anchor: "north-west", lab(size: 8pt, fill: c.blue)[4回])
  content((20.8, 11.2), anchor: "south-east", lab(size: 8pt, fill: c.blue)[5回])
})

#solution([1], level: "kihon", title: [2つの矢印だけで、行列がわかる], aim: [固有ベクトルの行き先から行列を組み立て、くり返しかけたときに、絶対値の大きい固有値の向きが残ることを見ること。], fuda: "9-1", back: [第1節の固有値と固有ベクトルの意味、固有方程式])[
  #plan[行き先がもとのベクトルの数倍なら、それが固有ベクトルで、倍率が固有値です。行列の1列目は $bold(e)_x$ の行き先、2列目は $bold(e)_y$ の行き先なので、$bold(e)_x$、$bold(e)_y$ を2つの固有ベクトルに分ければ、行き先が求まります。(3) でも、出発点を2つの固有ベクトルに分けると、それぞれが何倍になっていくかだけの問題になります。]
  #solve[
    #strong[(1)]　図1で、$(2, 1)$ の行き先 $(4, 2)$ は、同じ直線の上にあって長さが2倍です。$(-1, 1)$ の行き先 $(1, -1)$ は、同じ直線の上で向きが反対になり、長さは変わりません。式で書くと
    $ f(2, 1) = 2 (2, 1), quad f(-1, 1) = -1 times (-1, 1) $
    です。2行2列の行列の固有方程式は2次方程式で、固有値は2つまでなので、これで全部です。
    #kotae[固有値2（固有ベクトル $(2, 1)$）と、固有値 $-1$（固有ベクトル $(-1, 1)$）。どちらも、行き先が同じ直線の上にあることからわかる。]

    #strong[(2)]　$bold(e)_x = a (2, 1) + b (-1, 1)$ とおくと、$x$ 成分と $y$ 成分から $2 a - b = 1$、$a + b = 0$ です。$b = -a$ を1つ目に入れて $3 a = 1$ なので、$a = 1 \/ 3$、$b = -1 \/ 3$ です。$bold(e)_y$ では $2 a - b = 0$、$a + b = 1$ で、$b = 2 a$ から $a = 1 \/ 3$、$b = 2 \/ 3$ です。
    $ bold(e)_x = 1 / 3 (2, 1) - 1 / 3 (-1, 1), quad bold(e)_y = 1 / 3 (2, 1) + 2 / 3 (-1, 1) $

    線形変換は和と数倍を保つので、行き先は、それぞれの部分の行き先の和です。
    $ f(bold(e)_x) = 1 / 3 (4, 2) - 1 / 3 (1, -1) = (1, 1), quad f(bold(e)_y) = 1 / 3 (4, 2) + 2 / 3 (1, -1) = (2, 0) $
    図2の左は $bold(e)_x$ を2つの矢印に分けたもの、右は、青の矢印を2倍、緑の矢印を $-1$ 倍してつなぎ直したものです。行き着く先は、たしかに $(1, 1)$ です。

    #zu([2], fig-k01a, [左：$bold(e)_x$ を、2つの固有ベクトルの向き（青と緑）に分ける。右：青を2倍、緑を $-1$ 倍してつなぐと、$f(bold(e)_x) = (1, 1)$ に着く。])

    $f(bold(e)_x)$ が1列目、$f(bold(e)_y)$ が2列目なので、$A$ と固有方程式は
    $ A = mat(1, 2; 1, 0), quad det(A - lambda I) = (1 - lambda)(-lambda) - 2 = lambda^2 - lambda - 2 = (lambda - 2)(lambda + 1) = 0 $
    で、解は $lambda = 2$ と $lambda = -1$ です。
    #kotae[$f(bold(e)_x) = (1, 1)$、$f(bold(e)_y) = (2, 0)$。$A$ は1行目が $(1, 2)$、2行目が $(1, 0)$ で、固有方程式の解は2と $-1$。]

    #strong[(3)]　$A$ をかけると、点 $(x, y)$ は $(x + 2 y, space x)$ に移ります。$(1, 0)$ から順に
    $ (1, 1), quad (3, 1), quad (5, 3), quad (11, 5), quad (21, 11) $
    です（図3）。点は、$(2, 1)$ の向きの直線の両側に、かわるがわる現れます。

    わけは、(2) の分け方を使うとわかります。$(2, 1)$ の部分は1回ごとに2倍、$(-1, 1)$ の部分は1回ごとに $-1$ 倍になるので、$n$ 回かけた点は
    $ 2^n / 3 (2, 1) - (-1)^n / 3 (-1, 1) $
    です。1つ目の部分は限りなく長くなりますが、2つ目の部分は向きが入れかわるだけで、長さは変わりません。長さの比で見ると、2つ目の部分は1回ごとに半分になるので、原点と点を結ぶ直線は、$(2, 1)$ の向きの直線に近づきます。

    #zu([3], fig-k01b, [$(1, 0)$ に $A$ をくり返しかけた点。緑の破線は $(2, 1)$ の向きの直線。点は破線の両側にかわるがわる現れ、破線からの距離はどれも同じ。])

    ほかの出発点も $a (2, 1) + b (-1, 1)$ と分けられ、$a != 0$ なら同じ理由で近づきます。近づかないのは $a = 0$ のとき、つまり $(-1, 1)$ の向きの直線の上から出発したときです。このときは、同じ直線の上を行ったり来たりするだけです。
    #kotae[$(2, 1)$ の向きの直線に近づく（固有値2の部分だけがのびていくから）。近づかないのは、原点を通る $(-1, 1)$ の向きの直線の上から出発したときだけ。]
  ]
  #verify(
    number: [点の $y \/ x$ は、順に $1$、$1 \/ 3$、$3 \/ 5$、$5 \/ 11$、$11 \/ 21$ で、$(2, 1)$ の $1 \/ 2$ をはさみながら近づきます（最後は約 0.524 です）。(3) の式で $n = 10$ とすると $(683, 341)$ で、$y \/ x approx 0.4993$ です。],
    other: [2行2列の固有方程式は、$lambda^2 - ("対角の成分の和") lambda + ("行列式") = 0$ の形です。解と係数の関係から、2つの固有値の和は対角の成分の和に、積は行列式に等しくなります。$A$ では $1 + 0 = 2 + (-1)$、$1 times 0 - 2 times 1 = 2 times (-1)$ で、どちらも合っています。],
  )
  #pitfall[
    #slip([行き先 $(1, 1)$、$(2, 0)$ を、行列の行に並べる], [$A bold(e)_x$ は $A$ の1列目です。行き先は列に並べます。], [行と列を入れかえても、固有方程式は同じ $lambda^2 - lambda - 2 = 0$ なので、固有値では気づけません。$(2, 1)$ にかけると $(3, 4)$ になり、$(4, 2)$ と合わないことで気づけます。])
    #slip([$(-1, 1)$ は向きが反対になるので、固有ベクトルではない], [固有ベクトルの条件は、同じ直線の上にとどまることです。向きが反対になるときは、固有値が負です。], [$f(-1, 1) = (1, -1)$ を「何倍か」で書いてみると、$-1$ 倍とわかります。])
  ]
  #further[くり返しかけるだけで、絶対値のいちばん大きい固有値の向きが取り出せます。大きな行列の固有値を計算機で求める方法の1つは、この考え方です（第63巻第9節「固有値の数値計算」）。]
]
