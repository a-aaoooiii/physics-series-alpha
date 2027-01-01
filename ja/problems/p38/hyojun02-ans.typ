#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：D の期待値 2ηn/π（η = 1）と、縞がないときのばらつき √n、その3倍。交点は n = (3π/2)² = 22.2
#let fig-cross = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.15
  let sy = 0.12
  line((0, 0), (43 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((43.5 * sx, 0), anchor: "west", lab(size: 8pt)[集めた数 $n$])
  line((0, 0), (0, 28 * sy), stroke: 0.6pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 28.5 * sy), anchor: "south", lab(size: 8pt)[$D$])
  for v in (10, 20, 30, 40) {
    line((v * sx, 0), (v * sx, -0.07), stroke: 0.5pt + c.sub)
    content((v * sx, -0.13), anchor: "north", lab(size: 8pt)[#v])
  }
  for v in (10, 20) {
    line((0, v * sy), (-0.07, v * sy), stroke: 0.5pt + c.sub)
    content((-0.12, v * sy), anchor: "east", lab(size: 8pt)[#v])
  }
  line(..range(0, 81).map(i => { let n = 40 * i / 80; (n * sx, calc.sqrt(n) * sy) }), (40 * sx, 0), close: true, fill: c.gray-l, stroke: none)
  fplot(n => calc.sqrt(n), 0, 40, sx: sx, sy: sy, n: 120, stroke: 0.9pt + c.sub)
  fplot(n => 3 * calc.sqrt(n), 0, 40, sx: sx, sy: sy, n: 120, stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
  line((0, 0), (40 * sx, 80 / calc.pi * sy), stroke: 1.4pt + c.blue)
  let n0 = calc.pow(1.5 * calc.pi, 2)
  circle((n0 * sx, 3 * calc.sqrt(n0) * sy), radius: 0.07, fill: c.ink, stroke: none)
  line((n0 * sx, 0), (n0 * sx, 3 * calc.sqrt(n0) * sy), stroke: (paint: c.ink, thickness: 0.5pt, dash: "dotted"))
  content((n0 * sx + 0.08, 0.95), anchor: "west", lab(size: 8pt)[約 22 個])
  content((40.6 * sx, 80 / calc.pi * sy + 0.08), anchor: "west", lab(size: 8pt, fill: c.blue)[縞があるときの期待値 $2 n \/ pi$])
  content((40.6 * sx, 3 * calc.sqrt(40) * sy - 0.1), anchor: "west", lab(size: 8pt, fill: c.orange)[ばらつきの3倍 $3 sqrt(n)$])
  content((40.6 * sx, calc.sqrt(40) * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[縞がないときのばらつき $sqrt(n)$])
})

#solution([2], level: "hyojun", title: [縞が見えてくるのは、電子が何個たまったときか], aim: [確率密度の積分から、数の期待値を出すこと。期待値を、でたらめなばらつきの大きさと比べて、必要な数を見積もること。], fuda: "38-2, 34-4", back: [第2節の確率解釈、第34巻第4節の二項分布])[
  #plan[
    「縞が見える」を、数で決められる形に直します。縞がなくても、明るい側と暗い側の数は、たまたま少しちがいます。そのばらつきより、縞による差のほうが十分に大きくなれば、縞があると言えます。

    まず確率密度を積分して、1個あたりの当たりやすさのちがいを求めます。あとは、期待値が $n$ に比例し、ばらつきが $sqrt(n)$ に比例することを使います。
  ]
  #solve[
    #strong[(1)]　明るい側に当たる確率 $q$ は、確率密度を $-Delta \/ 4$ から $Delta \/ 4$ まで積分したものです。
    $ q = 1 / Delta integral_(-Delta \/ 4)^(Delta \/ 4) (1 + eta cos (2 pi x) / Delta) dif x
      = 1 / Delta [x + (eta Delta) / (2 pi) sin (2 pi x) / Delta]_(-Delta \/ 4)^(Delta \/ 4) $
    両端で $sin$ は $1$ と $-1$ なので、かっこの中は $Delta \/ 2 + (eta Delta) \/ (2 pi) times 2$ です。
    $ q = 1 / 2 + eta / pi $
    $eta = 1$ なら約 0.82 です。いちばん濃い縞でも、5個に1個ほどは暗い側に当たります。
    #kotae[$1 \/ 2 + eta \/ pi$（$eta = 1$ で約 0.82）。]

    #strong[(2)]　明るい側の数を $N$ とすると、暗い側の数は $n - N$ なので、$D = N - (n - N) = 2 N - n$ です。$N$ の期待値は $n q$ なので、$D$ の期待値は次のようになります。
    $ chevron.l D chevron.r = 2 n q - n = 2 n (1 / 2 + eta / pi) - n = (2 eta) / pi n $

    縞がないときは $q = 1 \/ 2$ で、期待値は0です。$N$ の分散は $n \/ 4$、標準偏差は $sqrt(n) \/ 2$ です。$D = 2 N - n$ は $N$ の2倍に定数を足したものなので、標準偏差は2倍の $sqrt(n)$ になります。

    「縞が見えた」と言う条件は、$chevron.l D chevron.r >= 3 sqrt(n)$ です。両辺を $sqrt(n)$ で割って、2乗します。
    $ (2 eta) / pi sqrt(n) >= 3 quad "より" quad n >= ((3 pi) / (2 eta))^2 = (9 pi^2) / (4 eta^2) approx 22 / eta^2 $
    図2は、$eta = 1$ のときの2つの量の増え方です。期待値はまっすぐ増え、ばらつきはだんだんゆっくり増えるので、どこかで必ず追いこします。
    #zu([2], fig-cross, [$eta = 1$ のときの $D$ の期待値（青）と、縞がないときのばらつき（灰色）。約 22 個で、期待値がばらつきの3倍（橙の破線）に届く。])
    #kotae[$chevron.l D chevron.r = 2 eta n \/ pi$。縞がなければ、期待値0、標準偏差 $sqrt(n)$。約 $22 \/ eta^2$ 個より多く。]

    #strong[(3)]　$eta = 1$ では、縞1本に約 22 個がいります。8本を1本ずつ判定するなら、全部で
    $ 8 times (9 pi^2) / 4 approx 180 "個" $
    です。8本を重ねて1本分とみてよいなら、どの縞に当たった電子も同じ判定に使えるので、全部で約 22 個です。8本が同じ形だと知っていることには、8倍の電子にあたる値打ちがあるのです。

    $eta = 0.20$ では、必要な数は $1 \/ eta^2 = 25$ 倍です。1本ずつなら約 4400 個、重ねてよいなら約 560 個になります。縞の濃さが $1 \/ 5$ になると、必要な数は5倍ではなく25倍になります。
    #kotae[1本ずつなら約 180 個、重ねてよいなら約 22 個。$eta = 0.20$ では、どちらも25倍（約 4400 個と約 560 個）。]

    #strong[(4)]　1個の電子は、スクリーンの1つの点で、1個まるごと見つかります。うすい縞が1枚写るのではありません。1個だけでは、点が1つあるだけで、縞は少しも見えません。

    縞の形をしているのは、1個の電子がどこに当たりやすいかという確率の分布です。この分布は、はじめから決まっていて、電子を集めても濃くはなりません。電子を集めることは、分布を少しずつ描き出していくことです。

    集めはじめは、縞による差（$n$ に比例）よりも、でたらめなばらつき（$sqrt(n)$ に比例）のほうが目立ちます。差とばらつきの比は $(2 eta \/ pi) sqrt(n)$ で、$sqrt(n)$ に比例して大きくなります。だから、数が増えるほど、縞がばらつきの中から浮かび上がってきます。
    #kotae[1個の電子が残すのは1つの点で、うすい縞ではない。縞による差は $n$ に、ばらつきは $sqrt(n)$ に比例して増えるので、数が増えると縞が目立つ。]
  ]
  #verify(
    unit: [$p(x)$ の単位は 1/m で、$x$ で積分すると単位のない確率になります。$eta$ にも単位はなく、$22 \/ eta^2$ は個数になります。],
    limit: [$eta -> 0$（縞がない）では、必要な数が限りなく大きくなります。ない縞は、いくら集めても見えないので、もっともです。],
    number: [$eta = 1$、$n = 22$ では、明るい側の期待値は $22 times 0.82 approx 18$ 個、暗い側は約 4 個です。差は約 14 個で、ばらつき $sqrt(22) approx 4.7$ の3倍と同じくらいです。],
  )
  #pitfall[
    #slip([(2) で、$D$ のばらつきを $N$ の標準偏差 $sqrt(n) \/ 2$ のままにする], [$N$ が1個増えると、$n - N$ が1個減るので、$D$ は2だけ変わります。], [必要な数が $(3 pi \/ (4 eta))^2 approx 5.6 \/ eta^2$ と、4分の1になります。$n = 1$ で試すと、$D$ は $1$ か $-1$ で、標準偏差は $1 \/ 2$ ではなく $1$ です。])
    #slip([$eta$ が $1 \/ 5$ なので、必要な数は5倍と考える], [期待値は $eta$ に比例しますが、$n$ を増やしたときの比の増え方は $sqrt(n)$ です。5倍を補うには、$n$ が $5^2$ 倍いります。], [$eta = 0.20$、$n = 5 times 22 = 110$ とすると、期待値は約 14、ばらつきの3倍は約 31 で、届いていません。])
  ]
  #further[
    「ばらつきの3倍」は、この問題での約束です。ばらつきの2倍でよいことにすれば、必要な数は $4 \/ 9$ 倍に減りますが、縞がないのに「見えた」と言ってしまうまちがいが増えます。また、期待値がちょうど3倍に届いたときでも、1回の実験の $D$ はそのまわりにばらつくので、およそ半分の場合は3倍に届きません。確実に見たいときは、もう少し多めに集めます。
  ]
]
