#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：H/(I/2πa)。芯あり：(5/2)x（x ≤ 1/2）、(x + 1/x)/2（1/2 ≤ x ≤ 1）。芯なし：x。x = s/a
#let fig-h = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (6.0, 2.5)
  let st = (paint: c.sub, thickness: 0.5pt)
  rect((0, 0), (0.5 * sx, 1.4 * sy), fill: c.green-l, stroke: none)
  line((-0.15, 0), (1.15 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.15), (0, 1.5 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.15 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$s \/ a$])
  content((0, 1.5 * sy + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[$H \/ (I \/ 2 pi a)$])
  for (y, tx) in ((0.5, [$0.5$]), (1, [$1$]), (1.25, [$1.25$])) {
    line((-0.06, y * sy), (0.06, y * sy), stroke: st)
    content((-0.12, y * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[#tx])
  }
  for (x, tx) in ((0.5, [$0.5$]), (1, [$1$])) {
    line((x * sx, -0.06), (x * sx, 0.06), stroke: st)
    content((x * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[#tx])
  }
  line((0, 0.5 * sy), (0.5 * sx, 0.5 * sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  line((0, 1.25 * sy), (0.5 * sx, 1.25 * sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  line((0.5 * sx, 0), (0.5 * sx, 1.25 * sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  line((sx, 0), (sx, sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  line((0, 0), (sx, sy), stroke: (paint: c.orange, thickness: 1.4pt, dash: "dashed"))
  line((0, 0), (0.5 * sx, 1.25 * sy), stroke: (paint: c.blue, thickness: 1.5pt))
  curve(x => (x * sx, 0.5 * (x + 1 / x) * sy), 0.5, 1, n: 60, stroke: (paint: c.blue, thickness: 1.5pt))
  circle((0.5 * sx, 1.25 * sy), radius: 0.055, fill: c.blue, stroke: none)
  circle((0.5 * sx, 0.5 * sy), radius: 0.055, fill: c.orange, stroke: none)
  circle((sx, sy), radius: 0.055, fill: c.ink, stroke: none)
  content((0.66 * sx, 1.13 * sy), anchor: "south-west", lab(size: 8.5pt, fill: c.blue)[芯があるとき])
  content((0.68 * sx, 0.63 * sy), anchor: "north-west", lab(size: 8.5pt, fill: c.orange)[芯がないとき])
  content((0.25 * sx, 0.1), anchor: "south", lab(size: 8pt, fill: c.green)[芯])
})

#solution([9], level: "hyojun", title: [誘電体の芯を入れて充電する：磁場はどこで強まるか], aim: [境界条件で電場の分け方を決めてから、$partial bold(D) \/ partial t$ を円の内側で数えて $bold(H)$ を求めること。全体の電流が同じでも、集まり方で磁場が変わることを読むこと。], fuda: "22-3, 22-4, 22-8, 21-2", back: [第4節の $bold(E)$ の接線成分の連続、第3節の電束密度、第8節の分極電流と物質中のアンペール-マクスウェルの法則、第21巻第2節の極板のあいだの磁場])[
  #plan[
    まず電場を決めます。芯の側面は電場に平行なので、電場は芯の中でも外でも等しく、電束密度は芯の中だけ5倍です。極板の電荷の合計が割合 $I$ で増えることから、$upright(d) E \/ upright(d) t$ が決まります。

    次に、半径 $s$ の円で $bold(H)$ の循環をとります。極板のあいだに自由な電流はないので、円の内側の $partial bold(D) \/ partial t$ を足したものが循環になります。芯の中と外で、足し方を分けます。
  ]
  #solve[
    #strong[(1)]　芯の側面は、極板に垂直で、電場に平行です。電場の接線成分は境目でつながるので、側面のすぐ内側とすぐ外側の電場は等しくなります。どちらの部分でも、2枚の極板のポテンシャルの差は同じで、電場は一様なので、$E$ はどこでも同じです。

    電束密度は、芯の中で $5 epsilon_0 E$、真空の部分で $epsilon_0 E$ です。極板の上の自由な面電荷密度は、そこに接する部分の $D$ に等しいので、正の極板の電荷 $Q$ は、芯の断面積 $pi (a \/ 2)^2 = pi a^2 \/ 4$ と、残りの面積 $3 pi a^2 \/ 4$ を使って
    $ Q = 5 epsilon_0 E (pi a^2) / 4 + epsilon_0 E (3 pi a^2) / 4 = 2 pi epsilon_0 a^2 E $
    と書けます。$Q$ は割合 $I$ で増えるので、両辺を時間で微分すると $I = 2 pi epsilon_0 a^2 dif E \/ upright(d) t$ です。
    #kotae[芯の側面で $bold(E)$ の接線成分がつながるから。$upright(d) E \/ upright(d) t = I \/ (2 pi epsilon_0 a^2)$。]

    #strong[(2)]　極板のあいだで、軸を中心とする半径 $s$ の円を、極板に平行にとります。円を縁とする円板を通る自由な電流はないので、物質中のアンペール-マクスウェルの法則から、$H times 2 pi s$ は、円板の上で $partial D \/ partial t$ を足したものに等しくなります。

    #strong[芯の中]（$s <= a \/ 2$）　円板の上では、どこでも $partial D \/ partial t = 5 epsilon_0 dif E \/ upright(d) t = 5 I \/ (2 pi a^2)$ です。
    $ H times 2 pi s = (5 I) / (2 pi a^2) times pi s^2, quad "つまり" quad H = (5 I s) / (4 pi a^2) $

    #strong[芯の外]（$a \/ 2 <= s <= a$）　円板のうち、芯の断面 $pi a^2 \/ 4$ では $5 I \/ (2 pi a^2)$、残りの $pi s^2 - pi a^2 \/ 4$ では $I \/ (2 pi a^2)$ です。
    $ H times 2 pi s = (5 I) / (2 pi a^2) times (pi a^2) / 4 + I / (2 pi a^2) (pi s^2 - (pi a^2) / 4) = I / 2 + (I s^2) / (2 a^2) $
    両辺を $2 pi s$ で割ると、次のようになります。
    $ H = (I (a^2 + s^2)) / (4 pi a^2 s) $

    芯がないときは、$partial D \/ partial t$ はどこでも $I \/ (pi a^2)$ なので、$H times 2 pi s = I s^2 \/ a^2$ から $H = I s \/ (2 pi a^2)$ です。
    #kotae[芯の中 $H = 5 I s \/ (4 pi a^2)$、芯の外 $H = I (a^2 + s^2) \/ (4 pi a^2 s)$。芯がないときは $H = I s \/ (2 pi a^2)$。]

    #strong[(3)]　$x = s \/ a$ とおき、$I \/ (2 pi a)$ を単位にすると、芯の中は $5 x \/ 2$、芯の外は $(x + 1 \/ x) \/ 2$、芯がないときは $x$ です。

    目印になる値を調べます。$x = 1 \/ 2$ では、芯の中の式から $5 \/ 4$、芯の外の式からも $(1 \/ 2 + 2) \/ 2 = 5 \/ 4$ で、つながっています。$x = 1$ では1です。芯の外の式は、$x$ で微分すると $(1 - 1 \/ x^2) \/ 2$ で、$x < 1$ では負なので、縁に向かって減っていきます。描くと図2になります。

    芯がないときの $x = 1 \/ 2$ での値は $1 \/ 2$ なので、比は $(5 \/ 4) \/ (1 \/ 2) = 2.5$ です。
    #kotae[グラフは図2。芯の側面では $H = 5 I \/ (8 pi a)$ で、芯がないときの2.5倍。]

    #strong[(4)]　芯の分極は $P = (epsilon_upright(r) - 1) epsilon_0 E = 4 epsilon_0 E$ です。分極電流の密度 $partial P \/ partial t$ に芯の断面積をかけると
    $ 4 epsilon_0 (dif E) / (dif t) times (pi a^2) / 4 = 4 epsilon_0 times I / (2 pi epsilon_0 a^2) times (pi a^2) / 4 = I / 2 $
    です。芯の端の面の分極電荷は、正の極板に接する面で $-P$、負の極板に接する面で $+P$ の面密度です。面全体の電荷の大きさ $P times pi a^2 \/ 4$ が増える割合は、上の計算と同じ $I \/ 2$ です。分極電流が、正の極板の側から負の極板の側へ正の電荷を運び、両端の面に分極電荷をためていくのです。

    縁 $s = a$ の円の内側には、極板のあいだの $partial D \/ partial t$ がすべて入ります。その合計は、極板の電荷の増える割合なので、芯があってもなくても $I$ です。だから、縁の $H$ は同じ $I \/ (2 pi a)$ です。

    芯があると、同じ合計 $I$ が芯に集まります。芯の断面を通る分は、面積では全体の $1 \/ 4$ なのに、$5 I \/ (2 pi a^2) times pi a^2 \/ 4 = 5 I \/ 8$ です。芯がなければ $I \/ 4$ なので、芯の側面の円が囲む量は2.5倍になり、そこの $H$ も2.5倍になります。
    #kotae[合計は $I \/ 2$ で、端の面の分極電荷が増える割合と等しい。\ 縁の円が囲む $partial bold(D) \/ partial t$ の合計は、いつも $I$。芯があると、その $5 \/ 8$ が芯に集まるから。]
  ]
  #zu([2], fig-h, [極板のあいだの磁場の強さ。芯があるとき（青）は、芯の側面 $s = a \/ 2$ でいちばん大きく、縁では、芯がないとき（橙の破線）と同じ値になる。緑の地は芯の範囲。])
  #verify(
    unit: [$H = 5 I s \/ (4 pi a^2)$ は、A·m を m² で割ったものなので A/m です。$I \/ (2 pi epsilon_0 a^2)$ は、A を C/(V·m) と m² で割るので V/(m·s) で、電場が変わる割合の単位です。],
    limit: [芯の比誘電率を1にすると、$Q = pi epsilon_0 a^2 E$ となり、芯の中も外も $H = I s \/ (2 pi a^2)$ に戻ります。芯がないときの式です。],
    number: [芯の中の $partial bold(D) \/ partial t$ の合計 $5 I \/ 8$ と、芯の外の合計 $I \/ (2 pi a^2) times 3 pi a^2 \/ 4 = 3 I \/ 8$ を足すと $I$ で、導線の電流と合います。真空の分 $epsilon_0 partial E \/ partial t$ は、極板全体で $I \/ 2$ です。分極電流の $I \/ 2$ と合わせても、やはり $I$ になります。],
  )
  #pitfall[
    #slip([(1) で、芯の中と外で $D$ が等しいとする], [$bold(D)$ でつながるのは、境目に垂直な成分です。芯の側面では、場は境目に平行なので、つながるのは $bold(E)$ です。], [$partial bold(D) \/ partial t$ がどこでも同じになり、芯があっても磁場がまったく変わらないことになります。])
    #slip([(2) で、芯を入れても $upright(d) E \/ upright(d) t = I \/ (pi epsilon_0 a^2)$ のままだとする], [芯が入ると、同じ電場でも、極板にたまる電荷が2倍になります。電荷の増え方が $I$ で決まっているので、電場の増え方は半分です。], [縁で $H = I \/ (pi a)$ と、正しい値の2倍になります。導線のまわりの $H = I \/ (2 pi s)$ と、$s = a$ で合いません。])
    #slip([「芯の中の磁場は、$B = 5 mu_0 H$」とする], [比誘電率は、電場と電束密度の比です。磁化しない物質では $B = mu_0 H$ です。], [5 は単位のない数なので、単位を見ても気づけません。$bold(B) = mu_0 (bold(H) + bold(M))$ に戻り、磁化しない芯では $bold(M) = bold(0)$ であることを確かめます。])
  ]
  #further[
    同じ極板でも、芯のかわりに、比誘電率5の誘電体の輪を、縁の側（$a \/ 2 <= s <= a$）に入れたとすると、$partial bold(D) \/ partial t$ は外側に集まります。内側 $s = a \/ 2$ での $H$ は、誘電体がないときの $1 \/ 4$ 倍に弱まり、縁では、やはり $I \/ (2 pi a)$ のままです。磁場を決めるのは、円の内側をどれだけの $partial bold(D) \/ partial t$ が通るかです。
  ]
]
