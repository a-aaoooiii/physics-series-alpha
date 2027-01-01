#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：j と P の両対数グラフ。横 10⁻³〜10⁵ Pa（1けた 1.0 cm）、縦 10⁻²〜10³ W/m²（1けた 0.8 cm）。水平線 364、比例の線 83.3 P
#let fig-k08 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.05
  let sy = 0.8
  let X(p) = (calc.log(p) + 3) * sx
  let Y(j) = (calc.log(j) + 2) * sy
  let st = (paint: c.sub, thickness: 0.5pt)
  for k in range(1, 9) { line((k * sx, 0), (k * sx, 5 * sy), stroke: 0.3pt + c.line) }
  for k in range(1, 6) { line((0, k * sy), (8 * sx, k * sy), stroke: 0.3pt + c.line) }
  line((0, 0), (8 * sx + 0.35, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 5 * sy + 0.35), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((8 * sx + 0.4, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$P$（Pa）])
  content((0, 5 * sy + 0.4), anchor: "south", lab(size: 8pt, fill: c.sub)[$j$（W/m²）])
  for (k, t) in ((0, $10^(-3)$), (1, $10^(-2)$), (2, $10^(-1)$), (3, $1$), (4, $10$), (5, $10^2$), (6, $10^3$), (7, $10^4$), (8, $10^5$)) {
    content((k * sx, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  for (k, t) in ((0, $10^(-2)$), (1, $10^(-1)$), (2, $1$), (3, $10$), (4, $10^2$), (5, $10^3$)) {
    content((-0.1, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub, t))
  }
  let j1 = 0.026 * 70 / 0.005
  let g = 83.35
  let pc = j1 / g
  let dash = (thickness: 0.9pt, dash: "dashed")
  line((X(0.05), Y(j1)), (X(pc), Y(j1)), stroke: (paint: c.orange, ..dash))
  line((X(pc), Y(j1)), (X(1e5), Y(j1)), stroke: 1.4pt + c.orange)
  line((X(1e-3), Y(g * 1e-3)), (X(pc), Y(j1)), stroke: 1.4pt + c.blue)
  line((X(pc), Y(j1)), (X(12), Y(g * 12)), stroke: (paint: c.blue, ..dash))
  // (1) の圧力 1.36 Pa
  line((X(1.36), 0), (X(1.36), 5 * sy), stroke: (paint: c.green, thickness: 0.9pt, dash: "dotted"))
  content((X(1.36) + 0.08, 0.45), anchor: "west", box(fill: white, inset: 1pt, lab(size: 8pt, fill: c.green)[$ell = L$（1.4 Pa）]))
  circle((X(pc), Y(j1)), radius: 0.08, fill: white, stroke: 1pt + c.ink)
  content((X(pc) + 0.15, Y(j1) - 0.12), anchor: "north-west", box(fill: white, inset: 1pt, lab(size: 8pt)[交点 4.4 Pa]))
  circle((X(0.01), Y(g * 0.01)), radius: 0.07, fill: c.blue, stroke: none)
  content((X(0.01) + 0.12, Y(g * 0.01) - 0.08), anchor: "north-west", box(fill: white, inset: 1pt, lab(size: 8pt, fill: c.blue)[0.83]))
  content((X(2e3), Y(j1) + 0.06), anchor: "south", box(fill: white, inset: 1pt, lab(size: 8pt, fill: c.orange)[$P$ によらない（$3.6 times 10^2$）]))
  content((X(0.07), Y(12)), anchor: "south-east", box(fill: white, inset: 1pt, lab(size: 8pt, fill: c.blue)[$P$ に比例]))
})

#solution([8], level: "kihon", title: [魔法びんの空気は、どこまでぬけば熱が伝わりにくくなるか], aim: [平均自由行程とすき間の大小で、熱の運ばれ方が切りかわることを、2本の直線で読むこと。], fuda: "36-7, 36-8", back: [第7節の壁に当たる分子の流束、第8節の平均自由行程と、熱伝導率が圧力によらないこと])[
  #plan[まず、平均自由行程とすき間が等しくなる圧力を求めて、境目の目安にします。それより圧力がずっと高ければ、分子は途中で何度もぶつかり、熱伝導率を使って計算できます。ずっと低ければ、分子は壁から壁へ直接飛ぶので、運ぶ分子の数と、1個が運ぶ熱をかけます。両対数のグラフでは、一定の量は水平な線、$P$ に比例する量は傾き1の線です。]
  #solve[
    #strong[(1)]　$ell = L$ とおくと、$(6.8 "mm") \/ (P "/Pa") = 5.0$~mm です。
    $ P = 6.8 / 5.0 "Pa" approx 1.4 "Pa" $
    #kotae[1.4 Pa（大気圧のおよそ7万分の1）。]

    #strong[(2)]　高い圧力では、温度は壁から壁へまっすぐ変わり、勾配は $Delta T \/ L$ です。熱伝導率をかけます。
    $ j = kappa (Delta T) / L = (0.026 times 70) / (5.0 times 10^(-3)) space "W/m"^2 approx 3.6 times 10^2 space "W/m"^2 $

    0.010 Pa では $ell = 6.8 "mm" \/ 0.010 = 680$~mm です。すき間の 5.0 mm よりずっと長いので、分子はほかの分子にほとんどぶつかりません。壁 1 m² に1秒に当たる分子の数は
    $ Phi = 0.010 / sqrt(2 pi times 4.65 times 10^(-26) times 4.14 times 10^(-21)) space "m"^(-2) space "s"^(-1) approx 2.9 times 10^20 space "m"^(-2) space "s"^(-1) $
    です。1個につき $3 k_upright(B) Delta T$ の熱が運ばれるので、かけ合わせます（係数が、気体の中の平均 $(5 \/ 2) k_upright(B) T$ より大きいのは、速い分子ほど壁によく当たるからです）。
    $ j = 3 k_upright(B) Delta T thin Phi = 3 times 1.381 times 10^(-23) times 70 times 2.875 times 10^20 space "W/m"^2 approx 0.83 space "W/m"^2 $
    ここで $Phi$ は、丸める前の値を使いました。
    #kotae[高い圧力では $3.6 times 10^2 space "W/m"^2$（$P$ によらない）、0.010 Pa では $0.83 space "W/m"^2$。]

    #strong[(3)]　高い圧力の側は、$P$ によらず一定なので、水平な線です。低い圧力の側では、$Phi$ が $P$ に比例するので、$j$ も $P$ に比例します。0.010 Pa で $0.83 space "W/m"^2$ だったので、$j = 83 space "W/m"^2 times (P "/Pa")$ です。両対数のグラフでは、$P$ が10倍になるごとに $j$ も10倍になる、傾き1の直線になります（図1）。
    #zu([1], fig-k08, [熱の流れ $j$ と圧力 $P$ の両対数グラフ。実線が、それぞれの式を使ってよい側で、破線は、使えない側へのばした線。青い点は 0.010 Pa の値。])

    2本が交わるのは、2つの $j$ が等しいところです。
    $ P = (3.64 times 10^2) / 83.4 "Pa" approx 4.4 "Pa" $
    (1) の 1.4 Pa とは3倍ほど違いますが、横軸の8けたの幅からみれば、ほとんど同じところです。熱の運ばれ方は、平均自由行程がすき間と同じくらいになるあたりで切りかわります。本当の $j$ は、このあたりで角がとれて、2本の線より少し下を、なめらかにつながります。
    #kotae[水平な線と、傾き1の線になる。交点は 4.4 Pa で、(1) の 1.4 Pa と同じ程度。]

    #strong[(4)]　大気圧の半分は $5.0 times 10^4$~Pa で、まだ水平な線の上です。分子の数は半分になりますが、平均自由行程が2倍にのびて、1個の分子が2倍遠くから熱を運ぶようになります。2つが打ち消し合うので、逃げる熱は変わりません。

    $j$ を100分の1の $3.6 space "W/m"^2$ にするには、$P$ に比例する線の上まで下げなければなりません。
    $ P = 3.64 / 83.4 "Pa" approx 0.044 "Pa" $
    大気圧の、およそ230万分の1です。
    #kotae[半分ぬいても、平均自由行程が2倍になって打ち消し合い、$j$ は変わらない。\ 100分の1にするには、0.044 Pa まで下げる。]
  ]
  #verify(
    unit: [$3 k_upright(B) Delta T thin Phi$ の単位は $"J" dot "m"^(-2) dot "s"^(-1) = "W/m"^2$、$kappa Delta T \/ L$ の単位は $"W/(m·K)" dot "K/m" = "W/m"^2$ で、そろっています。],
    limit: [$P$ を0に近づけると、低い圧力の式の $j$ は0に近づきます。運ぶ分子がなくなるからです。高い圧力の式は、$P$ を0にしても $3.6 times 10^2 space "W/m"^2$ のままなので、そこでは使えないことがわかります。],
  )
  #pitfall[
    #slip([(2) で、0.010 Pa でも $kappa = 0.026$~W/(m·K) を使い、$3.6 times 10^2 space "W/m"^2$ とする], [熱伝導率が圧力によらないのは、分子が途中で何度もぶつかるときだけです。平均自由行程がすき間より長いと、分子が運べる距離は $L$ で頭打ちになります。], [正しい値の 0.83 の、440倍ほどです。これでは、空気をどれだけぬいても、断熱性は上がらないことになります。])
    #slip([(4) で、「100分の1にするには、圧力も100分の1の $1.0 times 10^3$~Pa にすればよい」とする], [比例の線が使えるのは、4 Pa ほどより低い側だけです。], [(3) のグラフで $1.0 times 10^3$~Pa を見ると、まだ水平な線の上で、$j$ は大気圧のときと同じです。])
  ]
  #further[低い圧力の側の $j = 3 k_upright(B) Delta T thin Phi$ には、すき間 $L$ が入っていません。十分に空気をぬいた魔法びんでは、すき間を広げても、伝わる熱は減りません。反対に、大気圧の空気のままなら、$j$ は $1 \/ L$ に比例するので、すき間を広げるほど熱は伝わりにくくなります（空気の対流が起こらないあいだだけの話です）。]
]
