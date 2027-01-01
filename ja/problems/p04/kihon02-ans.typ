#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：始点をそろえた a と b。平行な部分（鏡に垂直な向き）だけが逆向きになる。a = (0.8, −0.6)、b = (0.8, 0.6) の 2.6 倍
#let fig-k02a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (px, py) = (2.4, 1.8)
  line((-0.5, 0), (3.6, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  let ds = (paint: c.sub, thickness: 0.5pt, dash: "dashed")
  line((px, -py), (0, -py), stroke: ds)
  line((px, py), (0, py), stroke: ds)
  line((px, -py), (px, py), stroke: ds)
  arr((0, 0), (px, 0), color: c.blue, w: 1.3pt)
  arr((0, 0), (0, -py), color: c.purple, w: 1.3pt)
  arr((0, 0), (0, py), color: c.purple, w: 1.3pt)
  arr((0, 0), (px, -py), color: c.orange, w: 1.4pt)
  arr((0, 0), (px, py), color: c.red, w: 1.4pt)
  content((px + 0.1, -py), anchor: "west", lab(fill: c.orange)[$bold(a) = bold(a)_parallel + bold(a)_perp$])
  content((px + 0.1, py), anchor: "west", lab(fill: c.red)[$bold(b) = -bold(a)_parallel + bold(a)_perp$])
  content((px + 0.1, 0.08), anchor: "south-west", lab(fill: c.blue)[$bold(a)_perp$])
  content((-0.1, -py / 2), anchor: "east", lab(fill: c.purple)[$bold(a)_parallel = (bold(a) dot hat(bold(n))) hat(bold(n))$])
  content((-0.1, py / 2), anchor: "east", lab(fill: c.purple)[$-bold(a)_parallel$])
})

#solution([2], level: "kihon", title: [3枚の鏡で、来たほうへもどる光], aim: [ベクトルを平行な部分と直交する部分に分け、片方だけを逆向きにする操作を、内積の式で書くこと。], fuda: "4-2", back: [第2節の、ある向きの成分と、直交する2つに分ける方法])[
  #plan[鏡に垂直な部分は、$hat(bold(n))$ に平行な部分のことです。内積で取り出して、その符号だけを変えます。軸に垂直な鏡なら、$hat(bold(n))$ が基本ベクトルなので、1つの成分の符号が変わるだけです。3枚で3つの成分がすべて逆になります。]
  #solve[
    #strong[(1)]　$bold(a)$ の $hat(bold(n))$ の向きの成分は $bold(a) dot hat(bold(n))$ なので、$bold(a)$ は、次の2つの部分の和に分けられます。
    $ bold(a)_parallel = (bold(a) dot hat(bold(n))) hat(bold(n)), quad bold(a)_perp = bold(a) - bold(a)_parallel $
    鏡に当たると、$bold(a)_parallel$ だけが $-bold(a)_parallel$ に変わるので（図2）、$bold(b)$ は次のようになります。
    $ bold(b) = bold(a)_perp - bold(a)_parallel = (bold(a) - bold(a)_parallel) - bold(a)_parallel = bold(a) - 2 (bold(a) dot hat(bold(n))) hat(bold(n)) $

    大きさは、$bold(b) dot bold(b)$ を展開して確かめます。$p = bold(a) dot hat(bold(n))$ と書くと、$hat(bold(n)) dot hat(bold(n)) = 1$ なので
    $ bold(b) dot bold(b) = (bold(a) - 2 p hat(bold(n))) dot (bold(a) - 2 p hat(bold(n))) = bold(a) dot bold(a) - 4 p^2 + 4 p^2 = |bold(a)|^2 $
    です。$|bold(a)| = 1$ なので、$|bold(b)| = 1$ です。
    #kotae[$bold(b) = bold(a)_perp - bold(a)_parallel = bold(a) - 2 (bold(a) dot hat(bold(n))) hat(bold(n))$。$bold(b) dot bold(b) = bold(a) dot bold(a) = 1$。]

    #strong[(2)]　$x$ 軸に垂直な鏡では $hat(bold(n)) = bold(e)_x$ で、$bold(a) dot bold(e)_x = a_x$ です。(1) の式から
    $ bold(b) = (a_x, a_y, a_z) - 2 a_x (1, 0, 0) = (-a_x, a_y, a_z) $
    で、$x$ 成分の符号だけが変わります。$y$ 軸に垂直な鏡では $y$ 成分だけ、$z$ 軸に垂直な鏡では $z$ 成分だけの符号が変わります。

    どの鏡も、ほかの2つの成分には手をつけません。だから、どの順番で当たっても、3つの成分の符号が1回ずつ変わり、最後は $(-a_x, -a_y, -a_z) = -bold(a)$ です。

    この計算では、$bold(a)$ がどの向きかを使っていません。どこから照らしても、3枚に1回ずつ当たった光は、来た向きのちょうど逆へ出ていきます。来たほうには照らした人がいるので、その人から見ると、反射板が明るく光ります。
    #kotae[1枚ごとに、対応する成分の符号だけが変わるので、順番によらず $-bold(a)$。\ $bold(a)$ がどの向きでも成り立つので、3枚に当たった光は、照らした人のほうへもどる。]

    #strong[(3)]　$x$ 成分と $y$ 成分の符号だけが変わるので、出ていく向きは $bold(b) = (-2, -1, 2) \/ 3$ です。いっぽう、$-bold(a) = (-2, -1, -2) \/ 3$ です。どちらも大きさは1なので、内積がそのまま $cos theta$ になります。
    $ cos theta = bold(b) dot (-bold(a)) = ((-2) times (-2) + (-1) times (-1) + 2 times (-2)) / 9 = 1 / 9 $
    $theta$ は約 $84 degree$ で、光は、来たほうとはまるで違う向きへ出ていきます。

    一般には、$bold(b) = (-a_x, -a_y, a_z)$ が $-bold(a) = (-a_x, -a_y, -a_z)$ に等しくなればよいので、$a_z = -a_z$、つまり $a_z = 0$ のときだけです。
    #kotae[$cos theta = 1 / 9$（$theta$ は約 $84 degree$）。2枚だけでもどるのは、$a_z = 0$ のとき\ （光が $z$ 軸に垂直な平面の中を進むとき）だけ。]
  ]
  #zu([2], fig-k02a, [$bold(a)$（橙）と $bold(b)$（赤）の始点をそろえた図。鏡に垂直な部分（紫）だけが逆向きになり、鏡に平行な部分（青）は変わらない。])
  #verify(
    limit: [光が鏡に平行に進むとき（$bold(a) dot hat(bold(n)) = 0$）は $bold(b) = bold(a)$ で、向きは変わりません。鏡にまっすぐ当たるとき（$bold(a) = -hat(bold(n))$）は $bold(b) = -hat(bold(n)) + 2 hat(bold(n)) = hat(bold(n))$ で、まっすぐはね返ります。],
    number: [(3) の光がもう1枚、$z$ 軸に垂直な鏡に当たると $(-2, -1, -2) \/ 3$ で、$-bold(a)$ と一致し、$cos theta = (4 + 1 + 4) \/ 9 = 1$ になります。],
  )
  #pitfall[
    - (1) の式の2を落として $bold(a) - (bold(a) dot hat(bold(n))) hat(bold(n))$ とする→これは $bold(a)_perp$ で、鏡に垂直な部分が消えただけです。もう1回引いて、はじめて逆向きになります。→(3) の光が $x$ 軸に垂直な鏡に当たると $(0, 1, 2) \/ 3$ となり、大きさが $sqrt(5) \/ 3 approx 0.75$ で、1でなくなるので気づけます。
    - 「2枚を直角に合わせた鏡でも、いつも来たほうへもどる」→紙の上に描いた図は、$a_z = 0$ の場合だけを見ています。→(3) のように、紙の面から飛び出す成分のある光で、$cos theta$ を計算すると1になりません。
  ]
  #further[(1) の式と $hat(bold(n))$ の内積をとると $bold(b) dot hat(bold(n)) = -bold(a) dot hat(bold(n))$ で、光が鏡に入る角と出る角が等しいことがわかります。なぜ光がこのように反射するのかは、第24巻第1節「反射と屈折の法則」で、電磁波の性質から導きます。]
]
