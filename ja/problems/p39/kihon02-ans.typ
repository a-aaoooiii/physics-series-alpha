#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：ln I（I は nA で測った数）を a に対して描く。点は (0.50, 2.30)、(0.60, 0)、(0.70, −2.30)。直線の傾きは −23.0 /nm。
#let fig-k02a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let X(a) = (a - 0.44) * 18
  let sy = 0.55
  line((0, 0), (X(0.77), 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((X(0.775), 0), anchor: "west", lab(size: 8pt)[$a$（nm）])
  line((0, -3.0 * sy), (0, 3.2 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((0, 3.3 * sy), anchor: "south", lab(size: 8pt)[$ln I$])
  for (v, t) in ((2.3, [$2.30$]), (0, [$0$]), (-2.3, [$-2.30$])) {
    line((0, v * sy), (-0.08, v * sy), stroke: 0.5pt + c.sub)
    content((-0.12, v * sy), anchor: "east", lab(size: 8pt)[#t])
  }
  line((X(0.48), 2.3 * 1.2 * sy), (X(0.72), -2.3 * 1.2 * sy), stroke: 1.3pt + c.blue)
  for (a, y, t) in ((0.5, 2.3, [$0.50$]), (0.6, 0, [$0.60$]), (0.7, -2.3, [$0.70$])) {
    circle((X(a), y * sy), radius: 0.07, fill: c.ink, stroke: none)
    line((X(a), 0), (X(a), y * sy), stroke: (paint: c.line, thickness: 0.5pt, dash: "dotted"))
  }
  content((X(0.5), -0.12), anchor: "north", lab(size: 8pt)[$0.50$])
  content((X(0.6) - 0.1, -0.12), anchor: "north-east", lab(size: 8pt)[$0.60$])
  content((X(0.7), 0.12), anchor: "south", lab(size: 8pt)[$0.70$])
  // 傾きの三角形
  line((X(0.5), 2.3 * sy), (X(0.6), 2.3 * sy), (X(0.6), 0), stroke: (paint: c.orange, thickness: 0.8pt, dash: "dashed"))
  content((X(0.55), 2.3 * sy + 0.08), anchor: "south", lab(size: 8pt, fill: c.orange)[$0.10$~nm])
  content((X(0.6) + 0.1, 1.15 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$2.30$ 下がる])
})

#solution([2], level: "kihon", title: [すき間を変えて、壁の高さを測る], aim: [透過率の指数関数を対数で直線に直し、傾きから壁の高さを読むこと。同じ傾きから、針が原子を見分けられる理由を説明すること。], fuda: "39-2", back: [第2節のトンネル効果の、厚い壁の式])[
  #plan[電流は、$a$ によらない数と $ee^(-2 kappa a)$ の積です。対数をとると、$a$ の1次式になります。前の数がわからなくても、傾きだけで $kappa$ が決まります。$kappa$ がわかれば、(2) も (3) も「厚さが少し変わると電流が何倍になるか」の問いなので、$ee^(-2 kappa Delta a)$ だけで答えられます。]
  #solve[
    #strong[(1)]　電流 10、1.0、0.10 の自然対数は、順に $2.30$、$0$、$-2.30$ です。3つの点は、図2 のように一直線に並びます。
    #zu([2], fig-k02a, [電流の自然対数を、すき間の幅に対して描いたグラフ。0.10 nm 広がるごとに 2.30 下がる。])
    電流が透過率に比例するときの比例定数を $B$ とすると、$I = B T$ の対数は
    $ ln I = ln ((16 B E (V_0 - E)) / V_0^2) - 2 kappa a $
    です。1つめの項は、すき間の幅によりません。だから、$a$ に対するグラフは、傾き $-2 kappa$ の直線です。

    図2 では、0.10 nm 広がるごとに 2.30 下がるので
    $ 2 kappa = 2.30 / (0.10 "nm") = 23.0 space "nm"^(-1), quad kappa = 11.5 space "nm"^(-1) $
    です。$kappa$ の定義を2乗して $V_0 - E = (ℏ^2 \/ (2 m)) kappa^2$ と直し、値を入れると、次のようになります。
    $ V_0 - E = 0.0381 times 11.5^2 "eV" approx 5.0 "eV" $
    #kotae[グラフは図2。前の係数が $a$ によらないので直線になる。\ 傾きは $-2 kappa = -23.0 space "nm"^(-1)$ で、$kappa = 11.5 space "nm"^(-1)$、$V_0 - E approx 5.0$~eV。]

    #strong[(2)]　表面が $Delta a$ だけ高いと、すき間が $Delta a$ せまくなり、電流は $ee^(2 kappa Delta a)$ 倍になります。これが 1.1 倍になるのは
    $ 2 kappa Delta a = ln 1.1 quad "より" quad Delta a = 0.095 / (23.0 space "nm"^(-1)) approx 0.004 "nm" $
    のときです。原子の大きさ（0.1〜0.3 nm）の数十分の1の高さまで、見分けられます。
    #kotae[約 0.004 nm。]

    #strong[(3)]　B までのすき間は、A までより 0.20 nm 広いので、電流は $ee^(-2 kappa times 0.20 "nm")$ 倍です。0.10 nm ごとに $1 \/ 10$ になるので、0.20 nm では
    $ 1 / 10 times 1 / 10 = 1 / 100 $
    です。となりの原子でさえ 1% しか流れず、もっと奥の原子では、さらに小さくなります。

    つまり、針の先が丸くても、電流のほとんどは、いちばん先の原子 A の1個を通ります。針全体の太さではなく、原子1個の太さで表面をなぞることになるので、表面の原子を1個ずつ見分けられます。
    #kotae[約 $1 \/ 100$ 倍。電流のほとんどが、いちばん先の原子1個を通るから。]
  ]
  #verify(
    unit: [$ℏ^2 \/ (2 m)$ の単位は $"eV·nm"^2$、$kappa^2$ の単位は $"nm"^(-2)$ なので、積は eV になります。],
    number: [金属から電子を1つ引き出すのに要るエネルギー（仕事関数）は数 eV です。5.0 eV は、もっともらしい値です。また、いちばんせまい 0.50 nm でも $kappa a = 5.75$ で、$ee^(-2 kappa a) approx 10^(-5)$ はとても小さく、厚い壁の式を使ってかまいません。],
  )
  #pitfall[
    #slip([傾きを $-kappa$ と読む], [波動関数は $ee^(-kappa a)$ で減りますが、電流は確率に比例するので、その2乗の $ee^(-2 kappa a)$ で減ります。], [$kappa = 23.0 space "nm"^(-1)$ となり、$V_0 - E$ が4倍の約 20 eV になります。数 eV の仕事関数とくらべると、大きすぎます。])
    #slip([縦軸に常用対数をとったまま、傾きを $-2 kappa$ とおく], [$ee^(-2 kappa a)$ の指数がそのまま傾きになるのは、自然対数のときだけです。], [$kappa = 5.0 space "nm"^(-1)$ となり、0.10 nm 広げたときの電流は $ee^(-1.0) approx 0.37$ 倍です。測った $1 \/ 10$ 倍に戻りません。])
  ]
  #further[かける電圧が大きくなると、壁は四角ではなく、傾いた形になります。四角くない壁では、$kappa$ が場所によって変わるので、$kappa a$ のかわりに $kappa$ の積分を使います。その式は、第43巻第10節「WKB近似の応用」で導きます。]
]
