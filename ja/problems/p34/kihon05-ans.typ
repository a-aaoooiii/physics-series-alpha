#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：n = 400 個/m² のときの p(r)。横軸 r（cm）、縦軸 p（1/cm）。n = 0.04 個/cm²
#let k05-p(r) = 2 * calc.pi * 0.04 * r * calc.exp(-calc.pi * 0.04 * r * r)
#let fig-k05 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.15
  let sy = 10
  let rm = 1 / calc.sqrt(2 * calc.pi * 0.04)
  xy-axes(x0: 0, x1: 7, y0: 0, y1: 0.33, sx: sx, sy: sy, xt: (1, 2, 3, 4, 5, 6, 7), yt: (0.1, 0.2, 0.3), xl: [$r$（cm）], yl: [$p(r)$（1/cm）])
  fplot(k05-p, 0, 7, sx: sx, sy: sy, n: 140, stroke: (paint: c.blue, thickness: 1.4pt))
  let ds(col) = (paint: col, thickness: 0.8pt, dash: "dotted")
  line((rm * sx, 0), (rm * sx, k05-p(rm) * sy), stroke: ds(c.blue))
  circle((rm * sx, k05-p(rm) * sy), radius: 0.06, fill: c.blue, stroke: none)
  line((2.5 * sx, 0), (2.5 * sx, k05-p(2.5) * sy), stroke: ds(c.red))
  circle((2.5 * sx, k05-p(2.5) * sy), radius: 0.06, fill: c.red, stroke: none)
  line((5 * sx, 0), (5 * sx, 0.12 * sy), stroke: ds(c.green))
  content((rm * sx, k05-p(rm) * sy + 0.1), anchor: "south", lab(size: 8pt, fill: c.blue)[最大（$1 \/ sqrt(2 pi n)$）])
  content((2.5 * sx + 0.14, k05-p(2.5) * sy + 0.04), anchor: "west", lab(size: 8pt, fill: c.red)[平均 $1 \/ (2 sqrt(n))$])
  content((4.75 * sx, 0.125 * sy), anchor: "south-west", lab(size: 8pt, fill: c.green)[碁盤の目の間隔 $1 \/ sqrt(n)$])
})

#solution([5], level: "kihon", title: [いちばん近い隣までの距離], aim: [「いちばん近い隣が $r$ より遠い」を「半径 $r$ の円の中に1つもない」と言いかえ、ポアソン分布から確率密度関数を作ること。], fuda: "34-2, 34-5", back: [第2節の確率密度関数、第5節のポアソン分布と、1回も起こらない確率 $ee^(-lambda)$])[
  #plan[最小の距離を直接あつかうのは難しいので、$R > r$ となる確率から始めます。これは、半径 $r$ の円の中にほかの跡が1つもない確率で、ポアソン分布の $P(0)$ です。$r$ から $r + dif r$ のあいだに入る確率は、その減り方なので、$r$ で微分すれば確率密度関数が出ます。]
  #solve[
    #strong[(1)]　$R > r$ となるのは、選んだ跡を中心とする半径 $r$ の円の中に、ほかの跡が1つもないときです。円の面積は $pi r^2$ なので、中の跡の数は期待値 $lambda = pi n r^2$ のポアソン分布にしたがいます。1つもない確率は $ee^(-lambda)$ なので
    $ P(R > r) = ee^(-pi n r^2) $
    です。$r < R <= r + dif r$ となる確率 $p(r) dif r$ は、$P(R > r)$ が $r$ から $r + dif r$ のあいだに減る分です。
    $ p(r) = -(dif) / (dif r) ee^(-pi n r^2) = 2 pi n r ee^(-pi n r^2) $
    #kotae[$P(R > r) = ee^(-pi n r^2)$ で、その減り方から $p(r) = 2 pi n r ee^(-pi n r^2)$。]

    #strong[(2)]　$r$ で微分すると
    $ (dif p) / (dif r) = 2 pi n ee^(-pi n r^2) (1 - 2 pi n r^2) $
    です。かっこの中は、$r$ が小さいと正、大きいと負で、$2 pi n r^2 = 1$ のところで0になります。よって、最大になるのは $r = 1 \/ sqrt(2 pi n)$ です。グラフは、$r = 0$ で0から出発して増え、ここで最大になり、あとは速く0に近づきます（図1）。
    #kotae[$r = 1 \/ sqrt(2 pi n)$ で最大。グラフは図1。]

    #zu([1], fig-k05, [$n = 400$ 個/m² のときの $p(r)$。最大は $r approx 2.0$~cm、平均は 2.5 cm で、碁盤の目に並べたときの間隔 5.0 cm よりずっと近い。])

    #strong[(3)]　$F(r) = P(R > r)$ と書くと、(1) から $p(r) = -F'(r)$ です。期待値の式に入れて、部分積分をします。
    $ chevron.l R chevron.r = integral_0^infinity r p(r) dif r = [-r F(r)]_0^infinity + integral_0^infinity F(r) dif r $
    1つ目の項は、$r = 0$ では $r$ が0なので0です。$r -> infinity$ でも、$F = ee^(-pi n r^2)$ が $r$ の増え方よりずっと速く0に近づくので、0です。残った積分に、与えられた式を $a = pi n$ として使います。
    $ chevron.l R chevron.r = integral_0^infinity ee^(-pi n r^2) dif r = 1 / 2 sqrt(pi / (pi n)) = 1 / (2 sqrt(n)) $
    #kotae[境界の項が0になるので $chevron.l R chevron.r = integral_0^infinity P(R > r) dif r = 1 \/ (2 sqrt(n))$。]

    #strong[(4)]　$n = 400$ 個/m² では $sqrt(n)$ が 20（1/m）なので、$1 \/ sqrt(n) = 0.050$~m、つまり 5.0 cm です。$p(r)$ が最大になる $r$ はその 0.40 倍で 2.0 cm、平均は半分で 2.5 cm です。

    碁盤の目のように並べると、1個の跡が1辺 $ell$ の正方形を1つずつ受け持ちます。$ell^2 = 1 \/ n$ なので、隣どうしの間隔は $ell = 1 \/ sqrt(n) = 5.0$~cm です。でたらめについた跡では、いちばん近い隣は、平均するとその半分の近さにいます。
    #kotae[最大は 2.0 cm、平均は 2.5 cm。碁盤の目の間隔 5.0 cm の半分。]

    #strong[(5)]　距離が $r$ から $r + dif r$ のあいだに隣がいるには、半径 $r$、幅 $dif r$ の輪の中に跡がなければなりません。輪の面積は $2 pi r dif r$ なので、輪の中に跡がある確率は $n times 2 pi r dif r$ です。$r$ が小さいほど輪が小さくなり、$r = 0$ では面積そのものが0になります。すぐ近くには、跡が入る場所がほとんどないのです。

    待ち時間では、輪にあたるのは、長さ $dif t$ の短い時間です。この長さは $t$ がいくつでも同じなので、$t$ が小さくても入りやすさは減りません。残るのは、「それまでに1回も起こっていない」確率 $ee^(-t \/ tau)$ だけで、これは $t = 0$ でいちばん大きくなります。
    #kotae[跡が入る輪の面積 $2 pi r dif r$ が、$r = 0$ で0になるから。時間では、短い時間の長さ $dif t$ が $t$ によらない。]
  ]
  #verify(
    unit: [$n$ の単位は $1\/"m"^2$ なので、$pi n r^2$ は単位のない数、$p(r)$ は $1\/"m"$ で、幅をかけると確率になります。$1 \/ sqrt(n)$ の単位は m です。],
    limit: [$n$ を4倍にすると、最大の位置も平均も半分になります。縦も横も半分に縮めた地面と見れば、跡の数が4倍で距離が半分なので、合っています。],
    number: [$r = 5.0$~cm を入れると、$P(R > r) = ee^(-pi) approx 0.043$ です。碁盤の目の間隔より遠くまで隣がいない跡は、4% ほどしかありません。],
  )
  #pitfall[
    #slip([1個の跡が面積 $1 \/ n$ を受け持つから、隣までの平均は $1 \/ sqrt(n) = 5.0$~cm とする], [きちんと並んでいる場合の間隔です。でたらめな跡には、かたまったところとすいたところができます。], [上の確かめのとおり、5.0 cm より遠い跡は 4% ほどです。平均が 5.0 cm になるはずがありません。])
    #slip([輪の面積を忘れて、$p(r)$ を $ee^(-pi n r^2)$ に比例するとする], [$ee^(-pi n r^2)$ は「$r$ までにいない」確率です。$r$ のところにいる確率 $2 pi n r dif r$ もかけます。], [$r = 0$ がいちばん多いことになり、(5) と合いません。])
    #slip([円の中に跡がある確率を $pi n r^2$ として、$P(R > r) = 1 - pi n r^2$ とする], [$pi n r^2$ は跡の数の期待値です。確率とみなせるのは、1よりずっと小さいときだけです。], [$r = 1 \/ sqrt(pi n) approx 2.8$~cm で0になり、それより大きい $r$ では負になってしまいます。])
  ]
  #further[直線の上に1 m あたり平均 $n$ 個なら、右と左のどちらかの近いほうまでの平均は $1 \/ (2 n)$、空間の中に 1 m³ あたり平均 $n$ 個なら、平均は約 $0.55 n^(-1 \/ 3)$ です。どの場合も、等間隔に並べたときの間隔の、およそ半分になります。]
]
