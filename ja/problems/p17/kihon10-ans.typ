#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：正のイオン（左）と水分子。エネルギーがいちばん低い向き（酸素がイオンの側、p はイオンから遠ざかる向き）
#let fig-k10a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let b = 0.96
  let t = 52.25deg
  let O = (2.7, 0)
  circle((0, 0), radius: 0.3, fill: c.red-l, stroke: (paint: c.red, thickness: 1pt))
  content((0, 0), lab(fill: c.red)[$+e$])
  content((0, 0.38), anchor: "south", lab[正のイオン])
  for s in (1, -1) {
    let H = (O.at(0) + b * calc.cos(t), s * b * calc.sin(t))
    line(O, H, stroke: (paint: c.ink, thickness: 1.2pt))
    circle(H, radius: 0.19, fill: c.red-l, stroke: (paint: c.red, thickness: 0.9pt))
    content((H.at(0) + 0.27, H.at(1)), anchor: "west", lab[水素（$+$）])
  }
  circle(O, radius: 0.26, fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.9pt))
  content((O.at(0) + 0.1, 0.3), anchor: "south-east", lab[酸素（$-$）])
  arr((0.45, 0), (1.95, 0), color: c.orange, w: 1.1pt)
  content((1.2, -0.08), anchor: "north", lab(fill: c.orange)[電場 $bold(E)$])
  arr((3.05, 0), (4.35, 0), color: c.green, w: 1.5pt)
  content((4.42, 0), anchor: "west", lab(fill: c.green)[$bold(p)$])
})

#solution([10], level: "kihon", title: [水分子の2本の腕], aim: [双極子モーメントを「電荷 $times$ 位置ベクトル」のベクトルの和として扱い、分子の形で値が変わることを数で確かめること。], fuda: "17-10", back: [第10節の電荷の集まりの双極子モーメント、一様な電場の中の双極子のエネルギー])[
  #plan[双極子モーメントは $bold(p) = sum q_i bold(r)_i$ です。全電荷が0なので、原点はどこにとってもかまいません。まん中の原子を原点にとると、その電荷は消え、両側の2つだけを足せば済みます。(3) では、エネルギー $U = -bold(p) dot bold(E)$ を、同じ向きと逆向きで比べます。]
  #solve[
    #strong[(1)]　酸素を原点にとります。酸素の電荷は位置ベクトルが $bold(0)$ なので、和に入りません。残るのは2つの水素で、それぞれ、酸素から水素へ向かう長さ $delta b$ のベクトルです。

    2つのベクトルは、対称の軸の両側に、$104.5 degree \/ 2 = 52.25 degree$ ずつ開いています。軸に垂直な成分は打ち消し合い、軸の向きの成分 $delta b cos 52.25 degree$ が2つ残ります。
    $ p = 2 delta b cos 52.25 degree $
    これを $delta$ について解いて、数値を入れます。
    $ delta = p / (2 b cos 52.25 degree) = (6.2 times 10^(-30)) / (2 times 0.096 times 10^(-9) times 0.612) = 5.3 times 10^(-20) "C" $
    $e$ で割ると $5.3 times 10^(-20) \/ (1.60 times 10^(-19)) = 0.33$ です。向きは、酸素から、2つの水素のまん中へ向かう向きです。
    #kotae[$delta = 5.3 times 10^(-20)$~C で、$e$ の 0.33 倍。向きは、酸素から2つの水素のまん中へ。]

    #strong[(2)]　炭素を原点にとります。酸素1つの電荷の大きさを $q'$、炭素から酸素までの距離を $d$、2本の腕のあいだの角の半分を $theta$ とすると、(1) と同じ計算で $p = 2 q' d cos theta$ です。$q'$ も $d$ も0ではないので、$p = 0$ になるのは $cos theta = 0$、つまり $theta = 90 degree$ のときだけです。

    2本の腕のあいだの角は $180 degree$ で、3つの原子は、炭素をまん中にして、まっすぐに並んでいます。腕の向きがちょうど逆なので、ベクトルの和が0になるのです。

    水分子では、$p = 2 delta b cos theta$ が0ではないので、$theta$ は $90 degree$ ではありません。分子は、酸素のところで折れ曲がっています。
    #kotae[二酸化炭素は、炭素をまん中に、まっすぐ並ぶ。水分子は、折れ曲がっている。]

    #block[#set par(justify: false);#strong[(3)]　正のイオンの電場は、イオンから遠ざかる向きです。双極子のエネルギー $U = -bold(p) dot bold(E)$ は、$bold(p)$ が $bold(E)$ と同じ向きのとき、いちばん低くなります。$bold(p)$ は酸素から水素の側へ向かうので、酸素がイオンの側を向きます（図2）。負の酸素が、正のイオンに近づく向きです。]

    イオンの電場の大きさは、0.30 nm のところで
    $ E = (8.99 times 10^9 times 1.60 times 10^(-19)) / (0.30 times 10^(-9))^2 = 1.6 times 10^(10) "V/m" $
    です。エネルギーの大きさは $p E = 9.9 times 10^(-20)$~J で、$1.60 times 10^(-19)$~J/eV で割ると 0.62 eV です。同じ向きでは $-0.62$~eV、逆向きでは $+0.62$~eV なので、差は 1.2 eV です。

    この差は、ばらばらな動きのエネルギーの目安 0.03 eV の、約40倍です。ばらばらな動きでは、とてもひっくり返せないので、向きはそろったままだと言えます。
    #kotae[酸素がイオンの側。エネルギーは $-0.62$~eV で、逆向きとの差は 1.2 eV。\ 0.03 eV の約40倍なので、向きはそろったままだと言える。]
    #zu([2], fig-k10a, [エネルギーがいちばん低い向き。$bold(p)$ はイオンの電場 $bold(E)$ と同じ向きで、イオンから遠ざかる向きになる。])
  ]
  #verify(
    unit: [$p E$ は、C·m に N/C をかけるので N·m、つまり J です。],
    limit: [(1) の式 $p = 2 delta b cos theta$（$theta$ は開きの角の半分）で、$theta$ を $90 degree$ に近づけると $p$ は0に近づき、(2) のまっすぐな分子と合います。],
    number: [0.30 nm は、分子の大きさの3倍ほどしかないので、双極子とみなすのは目安です。(1) の3つの点電荷のまま、酸素と水素のまん中がイオンから 0.30 nm にあるとして計算すると、エネルギーは $-0.70$~eV です。目安とのずれは1割ほどで、結論は変わりません。],
  )
  #pitfall[
    #slip([(1) で、$p = 2 delta b$ として、腕の向きを考えない], [双極子モーメントはベクトルの和です。2本の腕は開いているので、軸の向きの成分だけが残ります。], [$delta$ が $3.2 times 10^(-20)$~C（$0.20 e$）になります。この式では、分子がどんな形でも $p$ が0にならず、(2) の二酸化炭素と合わないことで気づけます。])
    #slip([(3) で、「$bold(p)$ は正のイオンに引かれて、イオンのほうを向く」とする], [$bold(p)$ の矢印の先は、正の電荷の側です。正の電荷どうしは反発します。], [その向きでは、正の水素がイオンに近づき、エネルギーは $+0.62$~eV と、いちばん高くなります。])
  ]
  #further[向きのそろった水分子がイオンのまわりを取り囲むと、エネルギーが下がります。水に塩がよくとけるのは、これが大きな理由の1つです。たくさんの分子の双極子が電場の中でそろうと、物質全体が電気を帯びた面をもつようになります（第22巻第1節「分極」）。]
]
