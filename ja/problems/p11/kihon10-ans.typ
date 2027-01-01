#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：3つ（青の実線）と2つ（橙の破線）のときの強さ。横軸 φ、縦軸 I / I0
#let fig-k10a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let sx = 1.5
  let sy = 0.42
  let tp = 2 * calc.pi
  line((-0.2, 0), (tp * sx + 0.5, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.1), (0, 9.9 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((tp * sx + 0.56, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$phi$])
  content((0, 10 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[$I \/ I_0$])
  line((0, 3 * sy), (tp * sx, 3 * sy), stroke: (paint: c.blue, thickness: 0.6pt, dash: "dotted"))
  line((0, 2 * sy), (tp * sx, 2 * sy), stroke: (paint: c.orange, thickness: 0.6pt, dash: "dotted"))
  curve(p => (p * sx, sy * 4 * calc.pow(calc.cos(p / 2), 2)), 0, tp, n: 200, stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
  curve(p => (p * sx, sy * calc.pow(1 + 2 * calc.cos(p), 2)), 0, tp, n: 300, stroke: (paint: c.blue, thickness: 1.4pt))
  for (p, l) in ((2 * calc.pi / 3, [$2 pi \/ 3$]), (calc.pi, [$pi$]), (4 * calc.pi / 3, [$4 pi \/ 3$]), (tp, [$2 pi$])) {
    line((p * sx, -0.06), (p * sx, 0.06), stroke: st)
    content((p * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, l))
  }
  content((0, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[0])
  for y in (1, 2, 3, 4, 9) {
    line((-0.06, y * sy), (0.06, y * sy), stroke: st)
    content((-0.12, y * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#y$])
  }
  content((1.0, 7.4 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[3つ])
  content((1.22 * sx, 4.0 * sy - 0.18), anchor: "south-west", lab(size: 8pt, fill: c.orange)[2つ])
  content((calc.pi * sx, 3 * sy + 0.05), anchor: "south", lab(size: 8pt, fill: c.blue)[3つの平均])
  content((calc.pi * sx, 2 * sy - 0.04), anchor: "north", lab(size: 8pt, fill: c.orange)[2つの平均])
})

#solution([10], level: "kihon", title: [3つのスピーカーで、向きを絞る], aim: [波源の数が増えても、複素振幅を足して2乗するという同じ手順で強さを求めること。強さの分布の変わり方を、エネルギーの並べかえとして読むこと。], fuda: "11-11", back: [第11節の重なった波の強さ、遠くで強め合う向き])[
  #plan[同じ角振動数の音なので、複素振幅を足し、その大きさの2乗を、1つだけのときと比べます。まん中のスピーカーの音を基準にすると、両側の音の位相は $+phi$ と $-phi$ で、和が実数になります。グラフは、$1 + 2 cos phi$ が0になる点と、$phi = 0$、$pi$ での値を押さえると描けます。]
  #solve[
    #strong[(1)]　まん中のスピーカーからの音の複素振幅を $A$ とします。両側のスピーカーからの音は、振幅が同じで、位相が $phi$ だけ進んだものと、遅れたものなので、$A ee^(ii phi)$ と $A ee^(-ii phi)$ です。和は
    $ A ee^(ii phi) + A + A ee^(-ii phi) = A (1 + 2 cos phi) $
    です（$ee^(ii phi) + ee^(-ii phi) = 2 cos phi$）。

    強さは、複素振幅の大きさの2乗に比例します。1つだけのとき $|A|^2$ にあたる強さが $I_0$ なので、$|A|^2 (1 + 2 cos phi)^2$ にあたる強さは $I = I_0 (1 + 2 cos phi)^2$ です。
    #kotae[複素振幅の和が $A (1 + 2 cos phi)$ なので、$I = I_0 (1 + 2 cos phi)^2$。]

    #strong[(2)]　$1 + 2 cos phi$ の値を追います。$phi = 0$ では3で、$phi$ が増えると減り、$cos phi = -1 \/ 2$、つまり $phi = 2 pi \/ 3$ で0になります。そのあと負になって、$phi = pi$ で $-1$、また増えて $phi = 4 pi \/ 3$ で0、$phi = 2 pi$ で3に戻ります。2乗すると、$phi = 0$ と $2 pi$ で $9 I_0$、$2 pi \/ 3$ と $4 pi \/ 3$ で0、そのあいだの $phi = pi$ に、高さ $I_0$ の小さな山ができます（図2）。

    2つのときの $4 I_0 cos^2 (phi \/ 2)$ は、$phi = 0$ と $2 pi$ で $4 I_0$、$phi = pi$ で0です。
    #zu([2], fig-k10a, [3つのスピーカー（青の実線）と2つのスピーカー（橙の破線）の強さ。点線は、$phi$ についての平均で、$3 I_0$ と $2 I_0$。])
    #kotae[3つ：最大は $phi = 0$、$2 pi$ で $9 I_0$、0になるのは $phi = 2 pi \/ 3$、$4 pi \/ 3$（$phi = pi$ に高さ $I_0$ の小さな山）。 \ 2つ：最大は $4 I_0$、0になるのは $phi = pi$。3つのほうが、山が高く、細い。]

    #strong[(3)]　2乗を開くと $(1 + 2 cos phi)^2 = 1 + 4 cos phi + 4 cos^2 phi$ です。1周期の平均は、$cos phi$ が0、$cos^2 phi$ が $1 \/ 2$ なので、$1 + 0 + 2 = 3$ で、平均の強さは $3 I_0$ です。3つの音の強さをただ足したものと同じです。

    $d$ が $lambda$ よりずっと長いと、向きを変えるにつれて $phi$ は何周期も変わり、強め合う向きと弱め合う向きが、細かく交互に並びます。そのため、すべての向きについて平均しても、強さはほぼ $3 I_0$ で、重ね合わせる前と変わりません。強め合う向きに、ほかの向きから、エネルギーが移っているのです。山が高い代わりに細く、$phi = 2 pi \/ 3$ から $4 pi \/ 3$ までの広い範囲では、強さは $I_0$ 以下しかありません。

    「ずっと長い」という条件は欠かせません。$d$ が $lambda$ よりずっと短いと、どの向きでも $phi$ は0に近く、弱め合う向きがありません。このときは、エネルギーが移ったのではなく、3つのスピーカーが出すエネルギーそのものが増えています。
    #kotae[平均は $3 I_0$。強め合う向きで増えた分は、弱め合う向きで $3 I_0$ より減った分が移ったもの（$d$ が $lambda$ よりずっと長いとき）。]

    #strong[(4)]　$d = lambda \/ 2$ では $phi = pi sin theta$ なので、$theta$ が $0 degree$ から $90 degree$ まで変わると、$phi$ は0から $pi$ まで変わります。この範囲で $I = 0$ になるのは $phi = 2 pi \/ 3$ だけなので、次の向きで音が消えます。
    $ pi sin theta = (2 pi) / 3 quad "より" quad sin theta = 2 / 3 approx 0.67, quad theta approx 42 degree $

    真横では $phi = pi$ です。2つのときは、2つの音がちょうど逆の位相で打ち消し合い、強さは0です。3つのときは、2つが打ち消し合っても1つ分が残るので、強さは $I_0$ です。
    #kotae[$sin theta = 2 \/ 3$ の、$theta approx 42 degree$ の向き。真横では、2つなら0、3つなら $I_0$。]
  ]
  #verify(
    limit: [3つの音の位相がそろう $phi = 0$ では、振幅が3倍なので、強さは $3^2 = 9$ 倍です。グラフのいちばん高い値と合います。],
    number: [$phi = pi \/ 2$ で、複素数の和を直接計算します。$ii + 1 + (-ii) = 1$ なので、強さは $I_0$ です。式からも $I_0 (1 + 2 times 0)^2 = I_0$ で、一致します。2つのときは $4 I_0 times 1 \/ 2 = 2 I_0$ で、正面から外れると、3つのほうが先に弱くなることがわかります。],
  )
  #pitfall[
    #slip([「3つの音だから、強め合う向きの強さは $3 I_0$」とする], [足すのは振幅です。強さは、足したあとの振幅の2乗なので、$3^2 = 9$ 倍です。$3 I_0$ は、$phi$ についての平均です。], [小問 (1) の式に $phi = 0$ を入れると $9 I_0$ になります。])
    #slip([3つのときも、隣どうしが逆の位相になる $phi = pi$ で音が消えるとする], [3つでは、2つが打ち消し合っても、残りの1つを打ち消すものがありません。3つが消えるのは、複素振幅の3本の矢印が正三角形になって閉じる $phi = 2 pi \/ 3$ のときです。], [$phi = pi$ を式に入れると $(1 - 2)^2 = 1$ で、$I_0$ が残ります。])
  ]
  #further[スピーカーの数を $N$ にふやすと、強め合う向きの強さは $N^2 I_0$ になり、山の幅は $1 \/ N$ くらいに細くなります。平均が $N I_0$ のままだからです。縦に長く並べたスピーカーが、音を上下に広げずに客席へ送るのは、このしくみです。光で同じことをする装置が、第24巻第6節「回折格子」です。]
]
