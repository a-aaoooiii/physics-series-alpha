#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：中心の電場。(a) A だけ (b) A と B（太い矢印が和で、長さは 2cos36° = 1.618 倍）(c) 5つとも（和は0）
#let penta(body) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.5
  let v(k) = (R * calc.cos(90deg - 72deg * k), R * calc.sin(90deg - 72deg * k))
  line(..range(5).map(v), close: true, stroke: (paint: c.line, thickness: 0.7pt))
  for k in range(5) { circle(v(k), radius: 0.07, fill: white, stroke: (paint: c.red, thickness: 0.8pt)) }
  body
  circle((0, 0), radius: 0.045, fill: c.ink, stroke: none)
})
#let L2 = 0.8
#let dir2(k, m) = (m * calc.cos(90deg - 72deg * k), m * calc.sin(90deg - 72deg * k))
#let fig-k02a = penta({
  import cetz.draw: *
  circle((0, 1.5), radius: 0.07, fill: c.red, stroke: (paint: c.red, thickness: 0.8pt))
  arr((0, 0), dir2(0, L2), color: c.orange, w: 1.4pt)
  content((-0.16, 1.62), anchor: "east", lab[A])
  content((0.1, 0.45), anchor: "west", lab(fill: c.orange)[$E_1$])
})
#let fig-k02b = penta({
  import cetz.draw: *
  let (a, b) = (dir2(0, L2), dir2(1, L2))
  let s = (a.at(0) + b.at(0), a.at(1) + b.at(1))
  circle((0, 1.5), radius: 0.07, fill: c.red, stroke: (paint: c.red, thickness: 0.8pt))
  circle(dir2(1, 1.5), radius: 0.07, fill: c.red, stroke: (paint: c.red, thickness: 0.8pt))
  line(a, s, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line(b, s, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  arr((0, 0), a, color: c.orange, w: 0.9pt)
  arr((0, 0), b, color: c.orange, w: 0.9pt)
  arr((0, 0), s, color: c.blue, w: 1.6pt)
  content((-0.16, 1.62), anchor: "east", lab[A])
  content((1.55, 0.5), anchor: "west", lab[B])
  content((-0.1, 0.45), anchor: "east", lab(fill: c.orange)[$E_1$])
  content((0.5, 0.02), anchor: "north", lab(fill: c.orange)[$E_1$])
})
#let fig-k02c = penta({
  import cetz.draw: *
  for k in range(5) {
    circle(dir2(k, 1.5), radius: 0.07, fill: c.red, stroke: (paint: c.red, thickness: 0.8pt))
    arr((0, 0), dir2(k, L2), color: c.orange, w: 0.9pt)
  }
})

#solution([2], level: "kihon", title: [正五角形から、1つだけ動かす], aim: [成分を足す前に、回しても変わらない並びから0を見つけ、「もとの並びとの違い」だけを計算すること。], fuda: "17-1, 17-2", back: [第1節の重ね合わせ、第2節の点電荷の電場])[
  #plan[5つそろった並びの電場は、(1) で0とわかります。だから (2) からあとは、5つの電場を足し直す必要はなく、「もとの並びから何が変わったか」だけを計算します。A の電荷を取り去ることは、A に $-q$ を重ねることと同じです。ずらすことは、A の電荷の電場が少し弱くなることです。]
  #solve[
    #strong[(1)]　O の電場を $bold(E)$ とします。どの電荷が O につくる電場も、五角形の平面の中を向くので、$bold(E)$ もこの平面の中のベクトルです。

    5つの電荷を O のまわりに $72 degree$ 回すと、どの電荷もとなりの頂点へ移ります。電荷はどれも同じ $q$ なので、並びは回す前とまったく同じです。並びが同じなら、O の電場も $bold(E)$ のままです。

    ところが、電荷を回すと、1つ1つの電荷がつくる電場も、その和も、いっしょに $72 degree$ 回ります。つまり $bold(E)$ は、$72 degree$ 回しても変わらないベクトルです。平面の中のベクトルで、$72 degree$ 回して自分と重なるのは、長さが0のものだけです。
    #kotae[並びは $72 degree$ 回しても変わらないので、$bold(E)$ も $72 degree$ 回して変わらない。そのようなベクトルは $bold(0)$ だけ。]

    #strong[(2)]　A の電荷 $q$ を取り去ることは、5つの電荷をそのままにして、A に電荷 $-q$ を重ねることと同じです（$q + (-q) = 0$）。5つの電荷がつくる電場は0なので、O に残るのは、A に重ねた $-q$ がつくる電場だけです。

    負の電荷の電場は電荷へ向かう向きで、O から A までの距離は $a$ です。したがって、電場は A（空いた頂点）へ向かい、大きさは $q \/ (4 pi epsilon_0 a^2)$ です。残った4つの電荷が、電荷のないほうへ O の試験電荷を押し出している、と読むこともできます。
    #kotae[空いた頂点 A へ向かう向きで、大きさは $q \/ (4 pi epsilon_0 a^2)$。]

    #strong[(3)]　B など4つの電荷がつくる電場は、(2) で求めたとおり、A へ向かって $q \/ (4 pi epsilon_0 a^2)$ です。A の電荷は O から $a + delta$ のところへ移るので、その電場は A から遠ざかる向きで、大きさは $q \/ (4 pi epsilon_0 (a + delta)^2)$ に弱まります。A へ向かう向きを正として足すと、O の電場は
    $ E_1 = q / (4 pi epsilon_0) (1 / a^2 - 1 / (a + delta)^2) $
    です。かっこの中の2つ目の項を、$delta \/ a$ の1次まで近似します。$a$ をくくり出し、$|x|$ が1よりずっと小さいときの $(1 + x)^n approx 1 + n x$ を、$x = delta \/ a$、$n = -2$ で使うと
    $ 1 / (a + delta)^2 = 1 / a^2 (1 + delta / a)^(-2) approx 1 / a^2 (1 - (2 delta) / a) $
    です。引き算すると $1 \/ a^2$ が打ち消し合い、$2 delta \/ a^3$ が残ります。
    $ E_1 approx (2 q delta) / (4 pi epsilon_0 a^3) $
    $E_1$ は正なので、向きは A へ向かう向きです。
    #kotae[ずらした頂点 A へ向かう向きで、大きさは $E_1 = 2 q delta \/ (4 pi epsilon_0 a^3)$。]

    #strong[(4)]　電荷を1つずらすごとに、もとの並びの電場（0）に、その頂点へ向かう大きさ $E_1$ の電場が加わります。いくつもずらしたときの電場は、このベクトルの和です（図2）。

    A と B をずらすと、A へ向かう $E_1$ と、B へ向かう $E_1$ が加わります。2つのなす角は $72 degree$ です。長さの等しい2つのベクトルの和は、まん中の向き（どちらからも $36 degree$）を向きます。それぞれのベクトルの、この向きの成分は $E_1 cos 36 degree$ なので、和の大きさは次のとおりです。
    $ 2 E_1 cos 36 degree = 2 times 0.809 E_1 = 1.62 E_1 $

    5つともずらすと、5つの頂点へ向かう、長さの等しい5本のベクトルが加わります。この5本の並びは、$72 degree$ 回しても変わらないので、(1) と同じ理由で、和は0です。

    5倍にならないのは、電場がベクトルだからです。5本の向きがばらばらで、大きさどうしを足すことはできません。5つともずらした並びは、少し大きい正五角形（中心から頂点まで $a + delta$）で、対称性がもとと同じなので、O の電場も0のままです。
    #kotae[A と B なら 1.62 倍、5つともなら0。\ 向きの違うベクトルの和なので、5倍にはならず、全部そろうと打ち消し合う。]
    #zu([2], {
      set text(size: 9pt)
      grid(columns: 3, column-gutter: 8mm, row-gutter: 5pt, align: center + bottom,
        fig-k02a, fig-k02b, fig-k02c,
        [(a) A だけ], [(b) A と B], [(c) 5つとも],
      )
    }, [ずらした電荷（赤く塗った丸）と、O に加わる電場（橙、どれも大きさ $E_1$）。(b) の青い矢印が和で、長さは橙の 1.62 倍。(c) では5本が打ち消し合う。])
  ]
  #verify(
    unit: [$E_1$ は、点電荷の電場 $q \/ (4 pi epsilon_0 a^2)$ に、単位のない $2 delta \/ a$ をかけた形なので、電場の単位になっています。],
    limit: [近似をする前の $E_1$ の式で、$delta$ を0に近づけると0に、$delta$ を限りなく大きくすると $q \/ (4 pi epsilon_0 a^2)$ に近づきます。A の電荷を限りなく遠くへ運ぶことは、取り去ることと同じなので、(2) に戻っています。],
    number: [$delta = 0.010 a$ とすると、かっこの中は $(1 - 1 \/ 1.0201) \/ a^2 = 0.0197 \/ a^2$ です。1次の近似の $0.0200 \/ a^2$ とのずれは、1.5%です。],
  )
  #pitfall[
    #slip([(2) で、「残った4つの電荷の電場を合わせて $4 q \/ (4 pi epsilon_0 a^2)$」とする], [4つの電場は、向きがばらばらです。大きさを足すことはできません。], [同じ考えでは、5つそろったときの電場は $5 q \/ (4 pi epsilon_0 a^2)$ になり、(1) の0と食い違います。])
    #slip([(3) で、$1 \/ (a + delta)^2 approx (1 \/ a^2)(1 - delta \/ a)$ とする], [$(1 + x)^n$ の1次の項は $n x$ です。2乗に反比例するので $n = -2$ で、係数の2が要ります。], [電場が半分の $q delta \/ (4 pi epsilon_0 a^3)$ になります。$delta = 0.010 a$ を近似なしの式に入れると、係数は $1.00$ ではなく $1.97$ なので、気づけます。])
  ]
  #further[A の電荷をずらすことは、もとの位置に $-q$、新しい位置に $+q$ を重ねることと同じです。これは、$p = q delta$ の電気双極子です。O は、双極子の軸の上の、距離およそ $a$ の点なので、電場は $2 p \/ (4 pi epsilon_0 a^3)$ で、(3) の答えと一致します。]
]
