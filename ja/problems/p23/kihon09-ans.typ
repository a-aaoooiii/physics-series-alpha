#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：強度の自然対数と厚さ。緑 ln4 − z、赤 −z/4（z は mm）。交点 z = ln4/0.75 = 1.85、z = 5 での差 3.75 − ln4 = 2.36
#let fig-k09 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.25, 0.68)
  let l4 = calc.ln(4)
  let y0 = -5
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.2, y0 * sy), (6 * sx + 0.45, y0 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, y0 * sy - 0.2), (0, 2 * sy + 0.35), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((6 * sx + 0.5, y0 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$（mm）])
  content((0, 2 * sy + 0.42), anchor: "south", lab(size: 8pt, fill: c.sub)[強度の自然対数])
  for v in range(1, 7) {
    line((v * sx, y0 * sy - 0.06), (v * sx, y0 * sy + 0.06), stroke: st)
    content((v * sx, y0 * sy - 0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$#v$])
  }
  for v in range(-5, 3) {
    line((-0.06, v * sy), (0.06, v * sy), stroke: st)
    content((-0.14, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#v$])
  }
  fplot(z => l4 - z, 0, 6, sx: sx, sy: sy, n: 2, stroke: (paint: c.green, thickness: 1.4pt))
  fplot(z => -z / 4, 0, 6, sx: sx, sy: sy, n: 2, stroke: (paint: c.red, thickness: 1.4pt, dash: "dashed"))
  content((6 * sx + 0.1, (l4 - 6) * sy + 0.08), anchor: "west", lab(fill: c.green)[緑（傾き $-1$）])
  content((6 * sx + 0.1, -1.5 * sy), anchor: "west", lab(fill: c.red)[赤（傾き $-1 \/ 4$）])
  content((0.14, l4 * sy + 0.06), anchor: "south-west", lab(fill: c.green)[切片 $ln 4$])
  // 交点
  let zc = l4 / 0.75
  line((zc * sx, -zc / 4 * sy), (zc * sx, y0 * sy), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dotted"))
  circle((zc * sx, -zc / 4 * sy), radius: 0.06, fill: c.ink, stroke: none)
  content((zc * sx + 0.08, y0 * sy + 0.42), anchor: "west", lab[1.85 mm])
  content((zc * sx + 0.1, -zc / 4 * sy + 0.12), anchor: "south-west", lab[同じ強度])
  // z = 5 の差
  line((5 * sx, (l4 - 5) * sy), (5 * sx, -1.25 * sy), stroke: (paint: c.ink, thickness: 0.8pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.4))
  content((5 * sx - 0.1, -2.35 * sy), anchor: "east", lab[差 2.36])
})

#solution([9], level: "kihon", title: [厚さで色あいが変わる液体], aim: [指数関数で減る量を、対数のグラフの直線で比べること。直線の切片と傾きから、薄いときと厚いときの違いを読むこと。], fuda: "23-6, 2-2", back: [第6節の「屈折率の虚部は、振幅の減衰」、第2巻第2節の指数関数と自然対数])[
  #plan[強度は振幅の2乗に比例するので、$ee^(-2 kappa k_0 z)$ 倍になります。この指数が $-1$ になる距離が、問題文の 1.0 mm と 4.0 mm です。

  強度の自然対数をとると、指数関数が $z$ の1次式になり、グラフは直線です。2本の直線の交点や縦の差から、(2) と (3) が求まります。]
  #solve[
    #strong[(1)]　強度が $1 \/ ee$ になる距離を $L$ とすると、$2 kappa k_0 L = 1$ です。$k_0 = 2 pi \/ lambda_0$ を入れて $kappa$ について解きます。
    $ kappa = 1 / (2 k_0 L) = lambda_0 / (4 pi L) $
    緑と赤の値は、次のとおりです。
    $ kappa_"緑" = (530 times 10^(-9)) / (4 pi times 1.0 times 10^(-3)) approx 4.2 times 10^(-5), quad kappa_"赤" = (650 times 10^(-9)) / (4 pi times 4.0 times 10^(-3)) approx 1.3 times 10^(-5) $
    #kotae[緑で $4.2 times 10^(-5)$、赤で $1.3 times 10^(-5)$。]

    #strong[(2)]　$z$ を mm で測ると、強度は、緑が $4 ee^(-z)$、赤が $ee^(-z \/ 4)$ です。自然対数をとると
    $ ln (4 ee^(-z)) = ln 4 - z, quad ln (ee^(-z \/ 4)) = -z / 4 $
    で、どちらも直線です。緑は切片が $ln 4 approx 1.39$ で傾きが $-1$、赤は切片が0で傾きが $-1 \/ 4$ です（図1）。

    2本が交わるところでは $ln 4 - z = -z \/ 4$ なので、$0.75 z = ln 4$ です。$z$ について解くと、次のようになります。
    $ z = 1.39 / 0.75 approx 1.85 "mm" $
    #kotae[グラフは図1の2本の直線。同じ強度になる厚さは 1.85 mm。]

    #zu([1], fig-k09, [厚さと、強度の自然対数。緑（実線）は高いところから始まり、急に下がる。赤（破線）はゆるやかに下がる。$z = 5$~mm では、赤が 2.36 だけ上にある。])

    #strong[(3)]　比をとると、指数の部分がまとまります。
    $ ee^(-5.0 \/ 4) / (4 ee^(-5.0)) = 1 / 4 ee^(5.0 - 1.25) = 1 / 4 ee^(3.75) approx 42.5 / 4 approx 11 $
    図1の縦の差 $3.75 - 1.39 = 2.36$ は、この比の自然対数です。
    #kotae[約 11 倍。]

    #strong[(4)]　グラフが直線なので、同じ厚さを進むごとに、強度の自然対数が同じだけ下がります。これは、強度が同じ「割合」で減ることです。同じ「量」だけ減るのではありません。緑の光は、はじめの 1 mm で 4 から 1.47 へ、2.53 だけ減りますが、次の 1 mm では 0.54 までしか下がらず、減る量は 0.93 です。残っている光が弱いほど、減る量も小さくなります。

    色あいを決めるのは、2本の直線の上下です。薄いときは、切片の差が大きく影響します。入る光では緑が4倍強く、直線は緑が上から始まるので、色あいは緑に寄ります。厚さが増すと、傾きの差の影響が大きくなります。緑の直線のほうが急なので、1.85 mm で赤と交わり、その先では差が開き続けます。厚いところでは、赤だけが目立って残ります。
    #kotae[直線なので、同じ厚さごとに同じ割合で減る。残る光が少なくなると、減る量も少なくなる。\ 薄いときは切片の高い緑が上、厚いときは傾きのゆるい赤が上になる。]
  ]
  #verify(
    unit: [$lambda_0 \/ (4 pi L)$ は、長さを長さで割った、単位のない数です。複素屈折率の虚部として合っています。],
    limit: [$z -> 0$ では、赤と緑の強度の比は $1 \/ 4$ で、入る光の比に戻ります。$z$ が大きいと、比は $(1 \/ 4) ee^(0.75 z)$ と限りなく大きくなります。],
    number: [緑の強度は $z = 1.85$~mm で $4 ee^(-1.85) approx 0.63$、赤は $ee^(-0.46) approx 0.63$ で、等しくなっています。],
  )
  #pitfall[
    - (1) で、強度が振幅の2乗であることを忘れて、$kappa = lambda_0 \/ (2 pi L)$ とする→$ee^(-kappa k_0 z)$ は振幅の減り方です。→緑で $8.4 times 10^(-5)$ と、2倍になります。この値で距離 1.0 mm を進むと、強度は $1 \/ ee$ ではなく $1 \/ ee^2$ になるので、気づけます。(2) から先は $kappa$ を使わないので、そこでは気づけません。
    - (4) で、はじめの 1 mm で 4 のうち 2.53 減ったので、2 mm では 5.06 減ると考える→同じ量ずつ減るとしたグラフは、強度そのものを縦軸にした直線です。→2 mm で強度が負になるので、気づけます。
  ]
  #further[厚さで色あいが変わって見える液体は、実際にもあります（かぼちゃの種の油など）。目の感じやすさは色によって違うので、見た目の色が変わる厚さは、強度の等しくなる厚さと、ぴったり同じではありません。]
]
