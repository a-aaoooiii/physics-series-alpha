#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：z が一定の4つの面での B の向き（z 軸の正の側から見た図）。B の向きは (sin kz, cos kz)
#let fig-planes = {
  let panel(u, col) = cetz.canvas(length: 1cm, {
    import cetz.draw: *
    rect((-1, -1), (1, 1), fill: c.blue-l, stroke: (paint: c.line, thickness: 0.5pt))
    let (bx, by) = (calc.sin(u), calc.cos(u))
    for m in (-0.6, 0, 0.6) {
      // 流線（細い線）と、その上の矢印
      let q = (m * by, -m * bx)
      line((q.at(0) - 0.9 * bx, q.at(1) - 0.9 * by), (q.at(0) + 0.9 * bx, q.at(1) + 0.9 * by), stroke: (paint: c.orange, thickness: 0.5pt))
      arr((q.at(0) - 0.4 * bx, q.at(1) - 0.4 * by), (q.at(0) + 0.45 * bx, q.at(1) + 0.45 * by), color: c.orange, w: 1.4pt)
    }
  })
  set text(size: 9pt)
  grid(columns: 5, column-gutter: 6mm, row-gutter: 5pt, align: center + horizon,
    panel(0deg, c.orange), panel(90deg, c.orange), panel(180deg, c.orange), panel(270deg, c.orange),
    cetz.canvas(length: 1cm, {
      import cetz.draw: *
      let st = (paint: c.sub, thickness: 0.6pt)
      line((0, 0), (0.9, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
      line((0, 0), (0, 0.9), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
      content((0.96, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
      content((0, 0.96), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
    }),
    [$z = 0$], [$z = pi \/ (2 k)$], [$z = pi \/ k$], [$z = 3 pi \/ (2 k)$], [],
  )
}

// 図2：原点を中心とし、y 軸に垂直な小さな長方形（y 軸の正の側から見た図。右が z、上が x）
#let fig-loop = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (w, h) = (2.15, 0.9) // 半分の長さ：z の向き w、x の向き h
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-3.5, 0), (3.7, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.5), (0, 1.6), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.76, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
  content((0, 1.66), anchor: "south", lab(size: 8pt, fill: c.sub)[$x$])
  rect((-w, -h), (w, h), stroke: (paint: c.blue, thickness: 1.2pt))
  arr((w, 0.45), (w, 0.68), color: c.blue, w: 1.2pt)
  arr((-w, -0.45), (-w, -0.68), color: c.blue, w: 1.2pt)
  arr((0.75, h), (0.5, h), color: c.blue, w: 1.2pt)
  arr((-0.75, -h), (-0.5, -h), color: c.blue, w: 1.2pt)
  // B_x：右の辺で +x、左の辺で −x
  arr((w + 0.3, -0.4), (w + 0.3, 0.4), color: c.orange, w: 1.4pt)
  arr((-w - 0.3, 0.4), (-w - 0.3, -0.4), color: c.orange, w: 1.4pt)
  content((w + 0.42, 0.3), anchor: "west", lab(fill: c.orange)[$B_x > 0$])
  content((-w - 0.42, 0.3), anchor: "east", lab(fill: c.orange)[$B_x < 0$])
  // 原点の B は手前向き（y の正の向き）
  circle((0, 0), radius: 0.13, fill: white, stroke: (paint: c.orange, thickness: 1.1pt))
  circle((0, 0), radius: 0.045, fill: c.orange, stroke: none)
  content((0.18, 0.12), anchor: "south-west", lab(size: 8pt, fill: c.orange)[$bold(B)$（手前向き）])
  let dm = (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35)
  line((-w, -h - 0.22), (w, -h - 0.22), stroke: (paint: c.ink, thickness: 0.5pt), mark: dm)
  content((0.75, -h - 0.27), anchor: "north", lab(size: 8.5pt)[$Delta z$])
})

#solution([9], level: "hyojun", title: [回転が、自分自身と同じ向きの場], aim: [成分を書かずに、公式をつないで場の性質を引き出すこと。流線がまっすぐでも、となりの面との向きのちがいから、流線の向きを軸とする回転が生まれると読むこと。], fuda: "16-2, 16-7", back: [第2節の小さな長方形の循環と回転、第7節の回転の回転の公式、第4節の、回転の発散が0になること])[
  #plan[
    (1) と (4) は、成分を書かずに解けます。使うのは、回転の発散がいつも0になることと、次の公式です。
    $ op("rot") (op("rot") bold(B)) = nabla (op("div") bold(B)) - nabla^2 bold(B) $
    条件 $op("rot") bold(B) = k bold(B)$ の両辺の、発散や回転をとってみます。

    (3) では、$y$ 軸に垂直な長方形の4つの辺の線積分を調べます。場の $x$ 成分が、$z$ とともにどう変わるかが鍵です。
  ]
  #solve[
    #strong[(1)]　$bold(B) = (1 \/ k) op("rot") bold(B)$ の両辺の発散をとります。回転の発散は、いつも0です。
    $ op("div") bold(B) = 1 / k op("div") (op("rot") bold(B)) = 0 $

    次に、$op("rot") bold(B) = k bold(B)$ の両辺の回転をとります。$k$ は定数なので、右辺では条件をもう一度使えます。
    $ op("rot") (op("rot") bold(B)) = k op("rot") bold(B) = k^2 bold(B) $
    左辺を公式で書きかえると、発散が0なので、$nabla (op("div") bold(B))$ の項が消えて $-nabla^2 bold(B)$ だけが残ります。したがって $nabla^2 bold(B) = -k^2 bold(B)$ です。
    #kotae[回転の発散が0なので $op("div") bold(B) = 0$。もう1回回転をとると $-nabla^2 bold(B) = k^2 bold(B)$。]

    #strong[(2)]　$B_x = B_0 sin k z$、$B_y = B_0 cos k z$、$B_z = 0$ で、どれも $x$ と $y$ によりません。回転の成分で残るのは、$z$ での偏微分だけです。
    $ (op("rot") bold(B))_x = -(partial B_y) / (partial z) = k B_0 sin k z, quad (op("rot") bold(B))_y = (partial B_x) / (partial z) = k B_0 cos k z $
    $z$ 成分は0です。どの成分も、$bold(B)$ の成分の $k$ 倍になっています。

    向きは、4つの $z$ を入れて $(sin k z, cos k z)$ を調べます。$z = 0$ で $(0, 1)$、$pi \/ (2 k)$ で $(1, 0)$、$pi \/ k$ で $(0, -1)$、$3 pi \/ (2 k)$ で $(-1, 0)$ です。大きさは、どこでも $B_0$ です。
    #zu([1], fig-planes, [4つの面での $bold(B)$ の向き（橙）と流線。$z$ 軸の正の側から見た図。])
    #kotae[$op("rot") bold(B) = k B_0 (sin k z, cos k z, 0) = k bold(B)$。向きは順に $+y$、$+x$、$-y$、$-x$ で、$z$ が増えると時計回りに回っていく（図1）。]

    #strong[(3)]　原点での $bold(B)$ は $y$ 軸の正の向きです。そこで、原点を中心とし、$y$ 軸に垂直な、$z$ の向きの長さが $Delta z$、$x$ の向きの長さが $Delta x$ の長方形をとります。法線を $y$ 軸の正の向きにとると、縁は $z$ 軸から $x$ 軸へ回す向きにたどります（図2）。
    - $z = Delta z \/ 2$ の辺：$x$ の正の向きに進みます。$B_x = B_0 sin(k Delta z \/ 2) > 0$ なので、線積分は正です。
    - $z = -Delta z \/ 2$ の辺：$x$ の負の向きに進みます。$B_x = -B_0 sin(k Delta z \/ 2) < 0$ なので、線積分はやはり正です。
    - $z$ の向きに進む2つの辺：$B_z = 0$ なので、線積分は0です。
    合計は、$Delta z$ について1次の近似で、次のようになります。
    $ Gamma = 2 B_0 sin((k Delta z) / 2) Delta x approx k B_0 thin Delta z thin Delta x $

    #zu([2], fig-loop, [原点を中心とし、$y$ 軸に垂直な小さな長方形（青）。$y$ 軸の正の側から見た図で、右が $z$ 軸、上が $x$ 軸。左右の辺で、場の $x$ 成分（橙の矢印）の向きが逆になる。])

    面積 $Delta z thin Delta x$ で割ると $k B_0$ で、これが回転の $y$ 成分です。1つの面の中では流線はまっすぐで、向きも変わりません。けれども、$z$ が少し大きい面では場が $+x$ の側へ、少し小さい面では $-x$ の側へ傾いています。となりの面との、この向きのちがいが、流線を軸とする回転を作ります。
    #kotae[$z$ が少しちがう面では、場の $x$ 成分の符号が逆になる。そのため、流線に垂直な長方形の循環が $k B_0 thin Delta z thin Delta x$ となり、流線の向きの回転 $k B_0$ が出る。]

    #strong[(4)]　$bold(B)$ の回転をとります。$k$ は定数です。
    $ op("rot") bold(B) = op("rot") bold(B)_1 + 1 / k op("rot") (op("rot") bold(B)_1) $
    2つめの項に公式を使います。$op("div") bold(B)_1 = 0$ と $nabla^2 bold(B)_1 = -k^2 bold(B)_1$ から
    $ op("rot") (op("rot") bold(B)_1) = nabla (op("div") bold(B)_1) - nabla^2 bold(B)_1 = k^2 bold(B)_1 $
    です。これを戻し、$k$ でくくります。
    $ op("rot") bold(B) = op("rot") bold(B)_1 + k bold(B)_1 = k (bold(B)_1 + 1 / k op("rot") bold(B)_1) = k bold(B) $

    $bold(B)_1 = B_0 (0, cos k x, 0)$ では、$y$ 成分は $y$ によらないので発散は0です。$cos k x$ を $x$ で2回微分すると $-k^2$ 倍になるので、2つめの条件も満たします。回転で残るのは、$z$ 成分の $partial B_(1 y) \/ partial x = -k B_0 sin k x$ だけです。$1 \/ k$ をかけて足すと、作る場は次のとおりです。
    $ bold(B) = B_0 (0, cos k x, -sin k x) $
    この回転は、$y$ 成分が $-partial B_z \/ partial x = k B_0 cos k x$、$z$ 成分が $partial B_y \/ partial x = -k B_0 sin k x$ で、たしかに $k bold(B)$ です。
    #kotae[公式から $op("rot") (op("rot") bold(B)_1) = k^2 bold(B)_1$ となるので示せる。作った場は $bold(B) = B_0 (0, cos k x, -sin k x)$。]
  ]
  #verify(
    unit: [回転は、場の単位を m で割ったものです。$k$ が 1/m なので、$k bold(B)$ と単位がそろいます。(4) の $(1 \/ k) op("rot") bold(B)_1$ も、場と同じ単位に戻ります。],
    limit: [$k -> 0$ とすると、(2) の場は $B_0 (0, 1, 0)$ という一様な場に近づき、回転も0に近づきます。となりの面との向きのちがいがなくなるからです。],
    other: [(4) で作った場は、(2) の場を、向きを変えて置いたものです。$x$ が増えると、向きは $+y$ から $-z$ へ回り、$x$ 軸の正の側から見ると時計回りです。(2) の場も、$z$ 軸の正の側から見て時計回りに回っていました。],
  )
  #pitfall[
    #slip([(3) で、流線がまっすぐだから回転は0だとする], [回転は、流線の形ではなく、となりどうしの場のちがいで決まります。この場では、ちがいは面の中ではなく、面と面のあいだにあります。], [流線をふくむ $x y$ 平面の中の小さな長方形では、循環はたしかに0です。流線に垂直な長方形も調べないと、回転の3つの成分のうち1つしか見ていません。])
    #slip([(1) で、符号を落として $nabla^2 bold(B) = k^2 bold(B)$ とする], [回転の回転の公式では、ラプラシアンに負の符号がつきます。], [(2) の $sin k z$ を2回微分すると $-k^2 sin k z$ です。])
    #slip([(4) で、$bold(B)_1 - (1 \/ k) op("rot") bold(B)_1$ を作る], [回転をとると $op("rot") bold(B)_1 - k bold(B)_1$ となり、$k$ 倍ではなく $-k$ 倍です。], [例の $bold(B)_1$ では $B_0 (0, cos k x, sin k x)$ となります。$x$ 軸の正の側から見ると反時計回りで、(2) の場と回り方が逆です。])
  ]
  #further[
    条件 $op("rot") bold(B) = k bold(B)$ は、足し算で保たれます。(2) の場と (4) の場を足したものも、同じ条件を満たします。また、向きが回っていくこの形は、ある瞬間の円偏光の電場が、進む向きにそって並ぶようすと同じです（第23巻第3節「偏光」）。
  ]
]
