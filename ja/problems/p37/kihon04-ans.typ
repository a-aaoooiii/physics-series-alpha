#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：鎖の厳密な熱容量 K²/cosh²K（青）と、平均場近似の予言（橙の破線。図1 と同じ）
#let mf-pts = range(0, 121).map(i => {
  let x = 12 * calc.pow(1 - 0.96 * i / 120, 2)
  let m = calc.tanh(x)
  let tau = m / x
  let q = 1 / calc.pow(calc.cosh(x), 2)
  (2 * tau, m * m * q / (tau * tau) / (1 - q / tau))
})
#let fig-k04a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.75, 1.9)
  let cx(t) = calc.pow(1 / t / calc.cosh(1 / t), 2)
  xy-axes(x0: 0, x1: 4, y0: 0, y1: 1.5, sx: sx, sy: sy, xt: (1, 2, 3, 4), yt: (0.5, 1, 1.5), xl: [$k_upright(B) T \/ J$], yl: [1個あたりの熱容量（$k_upright(B)$ が単位）])
  content((-0.12, -0.14), anchor: "north-east", lab(size: 8pt, fill: c.sub)[$0$])
  line(..mf-pts.map(((x, y)) => (x * sx, y * sy)), (2 * sx, 1.5 * sy), stroke: (paint: c.orange, thickness: 1.0pt, dash: "dashed"))
  line((2 * sx, 1.5 * sy), (2 * sx, 0), stroke: (paint: c.orange, thickness: 0.7pt, dash: "dotted"))
  line((2 * sx, 0), (4 * sx, 0), stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  content((2.08 * sx, 1.2 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[平均場近似])
  line((0, 0), ..range(0, 141).map(i => { let t = 0.12 + 3.88 * i / 140; (t * sx, cx(t) * sy) }), stroke: 1.4pt + c.blue)
  for t in (0.5, 1, 2) { circle((t * sx, cx(t) * sy), radius: 0.06, fill: c.blue, stroke: none) }
  circle((sx / 1.2, 0.44 * sy), radius: 0.075, fill: white, stroke: 1pt + c.blue)
  content((2.5 * sx, 0.2 * sy), anchor: "south-west", lab(size: 8pt, fill: c.blue)[鎖の厳密な値 $K^2 \/ cosh^2 K$])
})

#solution([4], level: "kihon", title: [山があっても、相転移ではない], aim: [1次元の鎖の熱容量を求め、独立な2準位系の山と同じものだと見抜いて、相転移のとびや発散と区別すること。], fuda: "37-4, 37-7, 35-8", back: [第4節の鎖の自由エネルギー、第7節の平均場近似の熱容量のとび、第35巻の2準位系の熱容量])[
  #plan[$beta = 1 \/ (k_upright(B) T)$ として、エネルギーの平均は $partial (beta F) \/ partial beta$ で求まります。熱容量は、それを $T$ で微分したものです。2準位系とは、熱容量どうしではなく、エネルギーの平均どうしを比べると、計算が1回で済みます。(2) では、2準位系の結果を読みかえます。(3) では、自由エネルギーの形に $N$ がどう入っているかに注目します。]
  #solve[
    #strong[(1)]　$beta F = -N ln (2 cosh beta J)$ なので、1個あたりのエネルギーの平均は
    $ u = 1 / N (partial (beta F)) / (partial beta) = -J tanh beta J = -J tanh K $
    です。熱容量は $c = upright(d) u \/ upright(d) T$ です。$tanh K$ の導関数は $1 \/ cosh^2 K$、$K = J \/ (k_upright(B) T)$ の導関数は $dif K \/ upright(d) T = -K \/ T$ なので
    $ c = -J dot 1 / (cosh^2 K) dot (-K / T) = (J K) / (T cosh^2 K) = k_upright(B) K^2 / (cosh^2 K) $
    です（最後に $J \/ T = k_upright(B) K$ を使いました）。

    エネルギーが $-J$ と $+J$ の要素では、ボルツマン因子が $ee^K$ と $ee^(-K)$ なので、エネルギーの平均は
    $ (-J ee^K + J ee^(-K)) / (ee^K + ee^(-K)) = -J tanh K $
    です。どの温度でも $u$ が同じなら、$T$ で微分した $c$ も同じです。鎖の独立な要素は、隣どうしの組です。組がそろっていれば $-J$、逆向き（境）なら $+J$ で、磁場のない鎖では、どの組が境になるかは互いに独立です。
    #kotae[$u = -J tanh K$、$c = k_upright(B) K^2 \/ cosh^2 K$。\ 独立な要素は隣どうしの組で、そろう（$-J$）か境になる（$+J$）かの2準位系。]

    #strong[(2)]　(1) の独立な要素は、エネルギーが $-J$ と $+J$ なので、差は $epsilon = 2 J$ です。山の温度は
    $ k_upright(B) T = 0.417 times 2 J approx 0.83 J $
    です。山の高さは差によらないので、$c = 0.44 k_upright(B)$ です。

    (1) の式から直接求めても、同じ山が出ます。$c \/ k_upright(B) = K^2 \/ cosh^2 K$ を $K$ で微分すると
    $ (2 K) / (cosh^2 K) - (2 K^2 sinh K) / (cosh^3 K) = (2 K) / (cosh^2 K) (1 - K tanh K) $
    なので、山では $K tanh K = 1$ です。

    上の温度では $K = 1 \/ 0.834 approx 1.20$ です。$tanh 1.20 approx 0.834$ なので、かけるとたしかに1になります。高さは、$1 \/ cosh^2 K = 1 - tanh^2 K = 1 - 1 \/ K^2$ から
    $ c / k_upright(B) = K^2 (1 - 1 / K^2) = K^2 - 1 approx 0.44 $
    で、これも合います。

    ほかの点は、$K = 2$、1、0.5 を入れて
    $ 4 / 3.76^2 approx 0.28, quad 1 / 1.54^2 approx 0.42, quad 0.25 / 1.13^2 approx 0.20 $
    です。低温でも高温でも0に近づく、なだらかな山になります（図2）。平均場近似がとびを予言した $k_upright(B) T = 2 J$ では、何も起きていません。
    #kotae[$k_upright(B) T approx 0.83 J$ で最大の $0.44 k_upright(B)$。\ $k_upright(B) T = J \/ 2$、$J$、$2 J$ で $0.28 k_upright(B)$、$0.42 k_upright(B)$、$0.20 k_upright(B)$（図2）。]

    #strong[(3)]　相転移は、熱容量などが、ある温度でとんだり発散したりすることで見分けます。鎖の1個あたりの自由エネルギー $-k_upright(B) T ln (2 cosh K)$ は、$T > 0$ のどこでも、何回でも微分できるなめらかな関数です。そこから出る $c$ にも、とびや発散はありません。

    しかも、この式には $N$ が入っていません。$N$ を10倍にしても100倍にしても、1個あたりの山は、高さも幅もそのままです。(1) で見たとおり、熱を受け取っているのは独立な組1つ1つで、組の数が増えても、組どうしが力を合わせることはないからです。

    この山は、$k_upright(B) T$ が、組1つの境を作るエネルギー $2 J$ と同じくらいになったことだけを表しています。相転移なら、たくさんの磁気モーメントがいっせいに変わるので、$N$ を増やすほど変化が鋭くなり、$N -> infinity$ で、とびや発散になります。
    #kotae[1個あたりの熱容量は $N$ によらず、山は $N$ を増やしても鋭くならない。\ 独立な組が、それぞれの $2 J$ の差に応じて熱を受け取っているだけだから。]
  ]
  #zu([2], fig-k04a, [鎖の厳密な熱容量（青。白い丸が最大）と、平均場近似の予言（橙の破線）。])
  #verify(
    limit: [低温では $cosh K approx ee^K \/ 2$ なので、$c approx 4 k_upright(B) K^2 ee^(-2 K)$ です。境を1つ作るエネルギー $2 J$ に当たる因子 $ee^(-2 J \/ (k_upright(B) T))$ で小さくなります。高温では $c approx k_upright(B) K^2$ で、$1 \/ T^2$ に比例して0へ近づきます。],
    number: [山のところの相関の長さは、$-1 \/ ln tanh K$ に $tanh K = 1 \/ 1.20$ を入れて、$1 \/ ln 1.20 approx 5.5$ です。そろっているのは格子の間隔の5〜6倍までで、鎖全体ではありません。],
  )
  #pitfall[
    #slip([準位の差を $J$ として、山の位置を求める], [組のエネルギーは $-J$ から $+J$ へ変わるので、差は $2 J$ です。], [山が、半分の $0.42 J$ に来ます。ところが、(2) で計算した $c$ は、$J \/ 2$ の $0.28 k_upright(B)$ から $J$ の $0.42 k_upright(B)$ へ増えているので、山は $J \/ 2$ より上にあるはずです。山の高さは差によらず $0.44 k_upright(B)$ なので、高さでは気づけません。])
    #slip([平均場近似にとびがあるから、鎖でも $k_upright(B) T = 2 J$ の近くで何かが起こるはずだと考える], [平均場近似は隣の数だけを見て、1次元かどうかを見ていません。境がいくらでもできることを、数えていないのです。], [厳密な $c$ に $k_upright(B) T = 2 J$ を入れると $0.20 k_upright(B)$ で、その前後でなめらかに減っていくだけです。])
  ]
  #further[独立な要素の集まりなら、いつも相転移が起こらないのかというと、例外もあります。量子力学では、力を及ぼし合わない粒子でも、区別できないために、ある温度で大勢がいっせいに同じ状態へ入ることがあります。これは、第45巻第7節「ボース-アインシュタイン凝縮」で扱います。]
]
