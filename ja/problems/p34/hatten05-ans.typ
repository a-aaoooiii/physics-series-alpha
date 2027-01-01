#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：大きさ1、でたらめな位相の複素数を 40 個つないだ例（位相は乱数で作った。検算で、和の大きさを確かめる）
#let phases = (4.384, 1.972, 0.762, 2.033, 5.851, 4.962, 0.063, 1.25, 1.842, 5.928, 2.535, 1.142, 5.406, 5.699, 1.896, 2.232, 4.735, 1.686, 4.96, 2.833, 4.066, 5.624, 0.184, 2.167, 4.84, 3.777, 0.699, 5.593, 6.095, 0.087, 2.737, 2.192, 5.655, 0.261, 5.372, 1.404, 0.562, 2.919, 1.848, 3.515)
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let q = 0.5
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-1.0, 0), (4.6, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.7), (0, 2.35), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4.66, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[実部])
  content((0, 2.41), anchor: "south", lab(size: 8pt, fill: c.sub)[虚部])
  let p = (0.0, 0.0)
  for f in phases {
    let p2 = (p.at(0) + q * calc.cos(f), p.at(1) + q * calc.sin(f))
    line(p, p2, stroke: (paint: c.sub, thickness: 0.8pt), mark: (end: "stealth", fill: c.sub, scale: 0.3))
    p = p2
  }
  arr((0, 0), p, color: c.orange, w: 1.8pt, s: 0.7)
  content((p.at(0) - 0.05, p.at(1) + 0.12), anchor: "south-east", lab(size: 8.5pt, fill: c.orange)[和])
})

// 図2：M 枚重ねた明るさ w（平均を1）の確率密度。M = 1：e^{−w}、2：4we^{−2w}、10：10¹⁰w⁹e^{−10w}/9!
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.4
  let sy = 2.1
  let st = (paint: c.sub, thickness: 0.5pt)
  let g10(w) = if w <= 0 { 0 } else { calc.exp(10 * calc.ln(10) + 9 * calc.ln(w) - 10 * w - calc.ln(362880)) }
  line((-0.12, 0), (3.7 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.12), (0, 1.5 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.7 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[明るさ])
  content((0, 1.5 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[確率密度（平均を1として）])
  for k in (1, 2, 3) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[#if k == 1 [平均] else [平均の #k 倍]])
  }
  line((-0.06, sy), (0.06, sy), stroke: st)
  content((-0.12, sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$1$])
  line((sx, 0), (sx, 1.35 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  curve(w => (w * sx, calc.exp(-w) * sy), 0, 3.55, n: 90, stroke: (paint: c.blue, thickness: 1.5pt))
  curve(w => (w * sx, 4 * w * calc.exp(-2 * w) * sy), 0, 3.55, n: 120, stroke: (paint: c.orange, thickness: 1.4pt, dash: "dashed"))
  curve(w => (w * sx, g10(w) * sy), 0, 3.0, n: 160, stroke: (paint: c.green, thickness: 1.4pt, dash: "densely-dotted"))
  content((0.1 * sx, 1.02 * sy), anchor: "south-west", lab(size: 8.5pt, fill: c.blue)[1枚])
  content((2.05 * sx, 0.24 * sy), anchor: "west", lab(size: 8.5pt, fill: c.orange)[2枚])
  content((1.32 * sx, 0.95 * sy), anchor: "west", lab(size: 8.5pt, fill: c.green)[10枚])
})

#solution([5], level: "hatten", title: [すりガラスを通した光の、明暗のつぶ], aim: [でたらめな位相の波の和を、平面のランダムウォークと見ること。2つの成分が独立かどうかを、組の特性関数で確かめ、「2乗の大きさ」の分布まで進むこと。], fuda: "34-3, 34-7, 34-8, 24-4", back: [第3節の独立な和の分散、第7節の特性関数と中心極限定理、第8節のランダムウォーク、第2節の確率変数の取りかえ。第24巻の光の干渉（複素振幅の和）])[
  #plan[
    複素振幅の和の実部と虚部は、平面の上を、同じ歩幅で、でたらめな向きに $N$ 歩進んだ先の座標です。強度は、出発点からの距離の2乗に比例します。

    実部も虚部もガウス分布に近づきますが、距離の分布を求めるには、2つが独立かどうかも要ります。そこで、2つの組の特性関数を1度に計算します。積に分かれれば独立です。あとは、極座標で距離の分布に直します。
  ]
  #solve[
    #strong[(1)]　#strong[平面の歩みと見る]　$j$ 番目の波の位相を $phi_j$ とします。複素振幅の和は、共通の係数を除いて $sum_j ee^(ii phi_j)$ です。実部と虚部を $sqrt(N)$ で割って
    $ X = 1 / sqrt(N) sum_(j = 1)^N cos phi_j, quad Y = 1 / sqrt(N) sum_(j = 1)^N sin phi_j $
    とおきます（図1）。和の絶対値の2乗は $N (X^2 + Y^2)$ です。波が1つだけなら絶対値の2乗は1で、強度は $I_1$ なので、比例の係数は $I_1$ です。
    $ I = N I_1 (X^2 + Y^2) $

    #zu([1], fig1, [大きさが同じで、位相がでたらめな波を 40 個足した1つの例。灰色の矢印が1つ1つの波、橙の矢印が和。和の大きさの2乗が、強度を決める。])

    #strong[1つの波の平均]　位相は0から $2 pi$ まで一様なので、$cos phi$ も $sin phi$ も期待値は0です。2乗の期待値はどちらも $1 \/ 2$、積 $cos phi sin phi = (1 \/ 2) sin 2 phi$ の期待値は0です。独立な和の分散は足し算なので
    $ chevron.l X^2 chevron.r = chevron.l Y^2 chevron.r = 1 / N times N / 2 = 1 / 2 $
    で、$chevron.l X^2 + Y^2 chevron.r = 1$ です。したがって、強度の期待値は $macron(I) = N I_1$ で、$I = macron(I) (X^2 + Y^2)$ と書けます。

    #strong[組の特性関数]　位相は互いに独立なので、和の指数関数の期待値は、1つの波の期待値の $N$ 乗です。
    $ chevron.l ee^(ii (k_1 X + k_2 Y)) chevron.r = lr(chevron.l exp((ii (k_1 cos phi + k_2 sin phi)) / sqrt(N)) chevron.r)^N $
    中の指数関数を2次まで展開します。1次の項の期待値は0です。2次の項の期待値は、上の平均から
    $ -1 / (2 N) chevron.l (k_1 cos phi + k_2 sin phi)^2 chevron.r = -1 / (2 N) (k_1^2 / 2 + k_2^2 / 2) = -(k_1^2 + k_2^2) / (4 N) $
    です。$N$ 乗して $N$ を大きくすると、指数関数になります。
    $ (1 - (k_1^2 + k_2^2) / (4 N) + dots.c)^N -> ee^(-(k_1^2 + k_2^2) \/ 4) = ee^(-k_1^2 \/ 4) ee^(-k_2^2 \/ 4) $

    右辺は、$k_1$ だけの関数と $k_2$ だけの関数の積です。$ee^(-k^2 \/ 4)$ は、平均0、分散 $1 \/ 2$ のガウス分布の特性関数 $ee^(-sigma^2 k^2 \/ 2)$ です。独立な2つのガウス分布の組なら、特性関数はちょうどこの積になります。組の特性関数から分布は1つに決まるので、$N$ が大きいとき、$X$ と $Y$ は独立なガウス分布にしたがいます。
    $ p(x, y) = 1 / sqrt(pi) ee^(-x^2) times 1 / sqrt(pi) ee^(-y^2) = 1 / pi ee^(-(x^2 + y^2)) $

    #strong[距離の2乗の分布]　強度が $I$ より大きくなる確率を求めます。原点からの距離を $rho$ とすると、これは $rho^2 > I \/ macron(I)$ となる確率です。半径 $rho$、幅 $dif rho$ の輪の面積 $2 pi rho dif rho$ を使い、$w = rho^2$ と置換します。
    $ P = integral_(sqrt(I \/ macron(I)))^infinity 1 / pi ee^(-rho^2) 2 pi rho dif rho = integral_(I \/ macron(I))^infinity ee^(-w) dif w = ee^(-I \/ macron(I)) $
    強度がある値より大きい確率が指数関数なので、強度は、期待値 $macron(I)$ の指数分布にしたがいます。

    #kotae[$macron(I) = N I_1$。確率密度関数は $(1 \/ macron(I)) ee^(-I \/ macron(I))$（$I >= 0$）で、指数分布になる。]

    #strong[(2)]　でたらめな1点の確率は、壁の面積の割合と同じです。$I > x macron(I)$ となる確率は $ee^(-x)$ なので、次のようになります。
    $ P(I < macron(I) / 10) = 1 - ee^(-0.1) approx 0.095, quad P(I > 5 macron(I)) = ee^(-5) approx 0.0067 $

    #strong[むらが薄まらない理由]　指数分布では、標準偏差は期待値と等しく、$sigma_I = macron(I) = N I_1$ です。$N$ を増やすと、平均の明るさも、むらの大きさも、同じ $N$ 倍になります。比はいつも1です。

    $N$ 個の強度を足すのなら、むらは $1 \/ sqrt(N)$ に比例して薄まるはずです。ここで足しているのは、強度ではなく、平均が0の複素振幅です。その和は、行き先の決まらないランダムウォークの終点で、原点の近くに戻ってくることも、遠くまで行くこともあります。強度は、その距離の2乗なので、期待値と同じくらいばらつきます。

    #kotae[$1 \/ 10$ より暗いところは 9.5%、5倍より明るいところは 0.67%。\ 標準偏差は、いつも期待値 $N I_1$ と等しい。$N$ を増やすと、平均もむらも同じ割合で大きくなるので、薄まらない。]

    #strong[(3)]　#strong[$M$ 枚重ねる]　今度は、独立な強度どうしの足し算です。$M$ 枚の和の期待値は $M macron(I)$、分散は $M macron(I)^2$ なので、標準偏差と平均の比は
    $ (sqrt(M) macron(I)) / (M macron(I)) = 1 / sqrt(M) $
    です。0.05 にするには、$M = 1 \/ 0.05^2 = 400$ 枚が要ります。

    #strong[2枚の和の分布]　2枚の強度の和を $S = I + I'$ とします。$I$ がある値のとき、$I' = S - I$ なので、$S$ の確率密度関数は、2つの確率密度の積を $I$ について0から $S$ まで足したものです。
    $ p(S) = integral_0^S 1 / macron(I) ee^(-I \/ macron(I)) dot 1 / macron(I) ee^(-(S - I) \/ macron(I)) dif I = S / macron(I)^2 ee^(-S \/ macron(I)) $
    指数の部分が $I$ によらないので、積分は幅 $S$ をかけるだけです。

    写真の平均の明るさは $2 macron(I)$ なので、その $1 \/ 10$ より暗いのは $S < 0.2 macron(I)$ のところです。$s = S \/ macron(I)$ と置換し、部分積分を使います。
    $ integral_0^0.2 s ee^(-s) dif s = [-(s + 1) ee^(-s)]_0^0.2 = 1 - 1.2 ee^(-0.2) approx 1 - 1.2 times 0.8187 approx 0.018 $
    9.5% から 1.8% へ、ほぼ5分の1に減りました。2枚とも暗くなければ、重ねたところは暗くならないからです（図2）。

    #zu([2], fig2, [重ねた枚数と、写真の明るさの分布。1枚では真っ暗なところがいちばん多いが、2枚でほとんどなくなり、枚数を増やすと平均のまわりに集まる。])

    #kotae[400 枚。2枚重ねただけで、平均の $1 \/ 10$ より暗いところは 9.5% から 1.8% に減る。]
  ]
  #verify(
    unit: [確率密度関数 $(1 \/ macron(I)) ee^(-I \/ macron(I))$ は、1 ÷（強度）の単位です。強度の幅をかけると、単位のない確率になります。],
    limit: [位相がすべてそろっていれば、和の大きさは $N$ で、強度は $N^2 I_1 = N macron(I)$ です。でたらめな位相での期待値 $N I_1$ の、さらに $N$ 倍です。$M = 1$ とすると、(3) の比は1で、(2) に戻ります。],
    number: [2枚の和の分布を確かめます。$s ee^(-s)$ を0から $infinity$ まで積分すると1、$s$ をかけて積分すると2で、期待値は $2 macron(I)$ です。小さい $s$ では $s ee^(-s) approx s$ なので、0.2 までの積分は $0.2^2 \/ 2 = 0.02$ くらいで、1.8% と同じ大きさです。],
  )
  #pitfall[
    #slip([(1) で、「たくさんの波の和だから、中心極限定理で、強度 $I$ がガウス分布になる」とする], [ガウス分布に近づくのは、足し合わせた複素振幅の実部と虚部です。強度は、その2乗の和です。], [期待値も標準偏差も $macron(I)$ のガウス分布なら、強度が負になる確率が 16% もあることになります。])
    #slip([(1) で、「$X$ と $Y$ の共分散は0だから、独立である」とする], [独立なら共分散は0ですが、逆は成り立ちません。波が1つなら、$cos phi$ と $sin phi$ は、共分散は0でも、$cos^2 phi + sin^2 phi = 1$ なので独立ではありません。], [同じ答えになるので、結果からは気づけません。理由を「共分散が0」で終わらせていないかを見直します。$N$ が大きいときに独立になるのは、組の特性関数が積に分かれるからです。])
    #slip([(3) で、2枚とも $1 \/ 10$ より暗い確率 $0.095^2 approx 0.9$% を答える], [問われているのは、2枚の合計です。1枚が平均の 0.15 倍、もう1枚が 0.03 倍でも、合計は平均の $1 \/ 10$ より暗くなります。], [2枚の強度を縦と横にとって図にすると、正しい範囲は斜めの線の下の三角形です。2枚とも暗い範囲は、その中の正方形で、面積は半分しかありません。])
  ]
  #further[
    $N$ が有限なら、強度は $N macron(I)$ をこえられません。指数分布のすそはどこまでも続くので、$macron(I)$ の $N$ 倍に近い、とても明るい側では、この近似は合わなくなります。

    ふつうの電球の光では、位相の組み合わせが、目に見えないほど短い時間で次々に変わります。$M$ がとても大きい写真を見ているのと同じなので、つぶは見えません。
  ]
]
