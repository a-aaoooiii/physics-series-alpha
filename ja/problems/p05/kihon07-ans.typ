#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：半径を10等分したとき、それぞれの幅 0.10R の輪（殻）に入る割合。円板 k² − (k−1)² = 2k − 1（%）、球 (k³ − (k−1)³)/10（%）
#let fig-k07 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.0, 0.1)
  for g in (10, 20) { line((0, g * sy), (10 * sx, g * sy), stroke: (paint: c.line, thickness: 0.4pt)) }
  for k in range(1, 11) {
    let d = 2 * k - 1
    let b = (k * k * k - (k - 1) * (k - 1) * (k - 1)) / 10
    let x = (k - 1) * sx
    rect((x + 0.07, 0), (x + 0.49, d * sy), fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.8pt))
    rect((x + 0.51, 0), (x + 0.93, b * sy), fill: c.orange, stroke: (paint: c.orange, thickness: 0.8pt))
  }
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.1, 0), (10 * sx + 0.35, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 30.5 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((10 * sx + 0.42, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$r$])
  content((0, 30.5 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[割合（%）])
  for (k, t) in ((0, [0]), (5, [$0.5 R$]), (10, [$R$])) {
    line((k * sx, 0), (k * sx, -0.08), stroke: st)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  for g in (10, 20) { content((-0.1, g * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[#g]) }
  content((9 * sx + 0.28, 19 * sy - 0.06), anchor: "north", lab(fill: c.blue)[19])
  content((9 * sx + 0.72, 27.1 * sy + 0.05), anchor: "south", lab(fill: c.orange)[27.1])
  // 凡例
  rect((0.5, 2.55), (0.78, 2.75), fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.8pt))
  content((0.9, 2.65), anchor: "west", lab(fill: c.blue)[円板])
  rect((2.0, 2.55), (2.28, 2.75), fill: c.orange, stroke: (paint: c.orange, thickness: 0.8pt))
  content((2.4, 2.65), anchor: "west", lab(fill: c.orange)[球])
})

#solution([7], level: "kihon", title: [でたらめに選んだ点は、中心からどれくらい遠い？], aim: [面積要素の $r$、体積要素の $r^2$ が「外側ほど広い」ことを表すと読み、平均や割合の計算に使うこと。], fuda: "5-6, 5-7", back: [第6節の極座標の面積要素、第7節の球座標の体積要素])[
  #plan[決められたとおり、$r$ に面積要素（体積要素）をかけて積分し、全体の面積（体積）で割ります。$r$ だけの関数なので、角の積分は先に済みます。(2) と (3) は、半径 $r$ の円の面積が $pi r^2$、球の体積が $(4 \/ 3) pi r^3$ であることから、割合を面積や体積の比で求めます。]
  #solve[
    #strong[(1)]　円板では、$r$ に面積要素をかけた $r times r dif r dif phi$ を積分します。
    $ 1 / (pi R^2) integral_0^(2 pi) (integral_0^R r^2 dif r) dif phi = 1 / (pi R^2) times 2 pi times R^3 / 3 = 2 / 3 R $

    球では、$r$ に体積要素をかけた $r^3 sin theta dif r dif theta dif phi$ を積分します。角の積分は、$phi$ が $2 pi$、$theta$ が $integral_0^pi sin theta dif theta = 2$ なので、合わせて $4 pi$ です。
    $ 1 / ((4 \/ 3) pi R^3) times 4 pi integral_0^R r^3 dif r = 3 / (4 pi R^3) times pi R^4 = 3 / 4 R $

    もし、どの $r$ も同じ割合で選ばれるなら、平均は $R \/ 2$ です。けれども、面積要素には $r$ がかかっています。同じ幅 $dif r$ の輪でも、外側の輪ほど1周が長く、面積が大きいからです。そのため、点は外側に多く入り、平均は $R \/ 2$ より大きくなります。球では、同じ厚さの殻の体積が $r^2$ に比例し、外側への寄り方がもっと強くなります。
    #kotae[円板 $(2 \/ 3) R$、球 $(3 \/ 4) R$。外側の輪は $r$ に、殻は $r^2$ に比例して大きいので、点は外側に多く入る。]

    #strong[(2)]　縁から $0.10 R$ 以内に入らない点は、半径 $0.90 R$ の円（球）の内側にあります。その割合は、面積の比 $0.90^2$、体積の比 $0.90^3$ なので、1から引くと
    $ 1 - 0.90^2 = 0.19, quad 1 - 0.90^3 = 1 - 0.729 = 0.271 $
    です。半径の1割の幅に、円板では約2割、球では3割近くの点が入ります（図1のいちばん右の棒）。
    #kotae[円板 19%、球 27.1%。]

    #zu([1], fig-k07, [半径を $0.10 R$ ずつの幅に分けたとき、それぞれの輪（円板、青）と殻（球、橙）に点が入る割合。同じ幅でも、外側ほど多い。])

    #strong[(3)]　半径 $r_0$ の内側に入る割合は、円板では $(r_0 \/ R)^2$、球では $(r_0 \/ R)^3$ です。これを $1 \/ 2$ とおくと、$r_0 \/ R$ はそれぞれ $1 \/ sqrt(2)$ と $1 \/ 2^(1 \/ 3)$ です。
    $ r_0 = R / sqrt(2) approx 0.71 R quad "（円板）", quad r_0 = R / 2^(1 \/ 3) approx 0.79 R quad "（球）" $
    どの結果も、球のほうが外側に寄っています。
    #kotae[円板 $R \/ sqrt(2) approx 0.71 R$、球 $R \/ 2^(1 \/ 3) approx 0.79 R$。\ まとめ：でたらめに選んだ点は外側に多く、その寄り方は、平面の円板より空間の球のほうが強い。]
  ]
  #verify(
    unit: [$r$ の重積分の単位は $"m" times "m"^2 = "m"^3$、面積で割ると m です。球では $"m"^4$ を m³ で割って、やはり m で、どちらも距離になります。],
    number: [図1の円板の棒は、内側から 1、3、5、…、19% で、足すと100%です。棒のまん中の距離 $0.05 R$、$0.15 R$、…、$0.95 R$ に割合をかけて足すと、$0.665 R$ で、(1) の $(2 \/ 3) R$ に近い値になります。],
  )
  #pitfall[
    - 面積要素の $r$ を忘れて、$integral_0^(2 pi) (integral_0^R r dif r) dif phi$ を面積で割る→$dif r dif phi$ は面積ではありません。→結果は $pi R^2 \/ (pi R^2) = 1$ で、$R$ によらない、単位のない数になってしまいます。
    - (3) で「半分だから $r_0 = R \/ 2$」とする→半径が半分の円の面積は、全体の $1 \/ 4$ です（球の体積なら $1 \/ 8$）。→内側に入る割合が 25% と 12.5% にしかならず、半分になりません。
  ]
  #further[長さ $R$ の線分の上から選ぶと、端からの距離の平均は $R \/ 2$ です。線分 $1 \/ 2$、円板 $2 \/ 3$、球 $3 \/ 4$ と並べると、広がる向きの数を $n$ として $n \/ (n + 1)$ になっています。$n$ がとても大きい「球」では、ほとんどすべてが表面の近くにあります。この性質は、第35巻第6節「理想気体を数える」で役に立ちます。]
]
