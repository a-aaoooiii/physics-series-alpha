#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：I/I0 = exp[−s/(1 + 4u²)]、u = (ω − ω0)/γ（−8〜8）。s = 0.20（緑の点線）、26 ln2（青）、104 ln2（橙の破線）。
// 半分になる点は u = ±2.5 と ±√103/2 = ±5.07
#let fig-line = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.6
  let H = 3.0
  let st = (paint: c.sub, thickness: 0.5pt)
  let ln2 = calc.ln(2)
  let f(s) = u => (u * sx, H * calc.exp(-s / (1 + 4 * u * u)))
  line((-8.3 * sx, 0), (8.5 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((-8.3 * sx, 0), (-8.3 * sx, H + 0.45), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((8.6 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$(omega - omega_0) \/ gamma$])
  content((-8.3 * sx, H + 0.5), anchor: "south", lab(size: 8pt, fill: c.sub)[$I \/ I_0$])
  for k in (-5, -2.5, 0, 2.5, 5) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.12), anchor: "north", lab(size: 8pt)[$#k$])
  }
  for (v, tx) in ((0.5, [0.5]), (1, [1])) {
    line((-8.3 * sx - 0.06, v * H), (-8.3 * sx + 0.06, v * H), stroke: st)
    content((-8.3 * sx - 0.12, v * H), anchor: "east", lab(size: 8pt, fill: c.sub)[#tx])
  }
  line((-8.3 * sx, H), (8.2 * sx, H), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  curve(f(0.20), -8, 8, n: 200, stroke: (paint: c.green, thickness: 1.3pt, dash: "densely-dotted"))
  curve(f(104 * ln2), -8, 8, n: 240, stroke: (paint: c.orange, thickness: 1.4pt, dash: "dashed"))
  curve(f(26 * ln2), -8, 8, n: 240, stroke: (paint: c.blue, thickness: 1.4pt))
  let w2 = calc.sqrt(103) / 2
  let dm(col) = (start: "stealth", end: "stealth", fill: col, scale: 0.4)
  line((-2.5 * sx, 0.5 * H), (2.5 * sx, 0.5 * H), stroke: (paint: c.blue, thickness: 0.7pt), mark: dm(c.blue))
  content((0, 0.5 * H + 0.06), anchor: "south", lab(size: 8pt, fill: c.blue)[幅 $5 gamma$])
  // 幅 10γ は、曲線の半分の高さから下へおろして示す
  for sg in (-1, 1) { line((sg * w2 * sx, 0.5 * H), (sg * w2 * sx, 0.27 * H), stroke: (paint: c.orange, thickness: 0.5pt, dash: "dotted")) }
  line((-w2 * sx, 0.27 * H), (w2 * sx, 0.27 * H), stroke: (paint: c.orange, thickness: 0.7pt), mark: dm(c.orange))
  content((0, 0.27 * H + 0.05), anchor: "south", lab(size: 8pt, fill: c.orange)[約 $10 gamma$])
  content((0, H + 0.08), anchor: "south", lab(size: 8pt, fill: c.green)[$s = 0.20$])
  content((8.2 * sx, 0.92 * H), anchor: "west", lab(size: 8pt, fill: c.blue)[$s = 26 ln 2$])
  content((8.2 * sx, 0.74 * H), anchor: "west", lab(size: 8pt, fill: c.orange)[$s = 104 ln 2$])
})

#solution([7], level: "hyojun", title: [濃い気体では、暗い線が太くなる], aim: [共鳴の近くの吸収から、通りぬけた光の強度の形を求めること。吸収が弱いときと強いときで、暗い線の深さと幅の決まり方が違うことを読むこと。], fuda: "23-6", back: [第6節の「共鳴の近く」と複素屈折率の虚部、第3巻第10節の共鳴の幅、第2巻第2節の自然対数])[
  #plan[
    共鳴の近くでは $omega_0^2 - omega^2$ を簡単にできます。$kappa$ を $X$ で表して、強度の減り方の式に入れます。

    強度は、$kappa$ の山の形そのものではなく、それを指数関数の肩にのせた形です。吸収が弱ければ、くぼみは $kappa$ の山と同じ形です。吸収が強いと、中心はほとんど0まで落ちて、それ以上は深くなれません。
  ]
  #solve[
    #strong[(1)]　共鳴の近くでは、$omega + omega_0$ をほぼ $2 omega_0$ とみなせます。$omega - omega_0 = gamma X \/ 2$ も使うと
    $ omega_0^2 - omega^2 = -(omega + omega_0)(omega - omega_0) approx -2 omega_0 times (gamma X) / 2 = -omega_0 gamma X $
    です。また、$gamma omega approx gamma omega_0$ とします。電気感受率は
    $ chi_upright(e) approx omega_upright(p)^2 / (-omega_0 gamma X - ii omega_0 gamma) = omega_upright(p)^2 / (omega_0 gamma) times (-1) / (X + ii) = omega_upright(p)^2 / (omega_0 gamma) times (-X + ii) / (X^2 + 1) $
    です（最後は、分母と分子に $X - ii$ をかけました）。虚部の半分をとると
    $ kappa approx omega_upright(p)^2 / (2 omega_0 gamma) times 1 / (1 + X^2) $
    です。$k_0 approx omega_0 \/ c$ なので、指数は
    $ 2 kappa k_0 ell = 2 times omega_upright(p)^2 / (2 omega_0 gamma) times 1 / (1 + X^2) times (omega_0 ell) / c = (omega_upright(p)^2 ell) / (c gamma) times 1 / (1 + X^2) = s / (1 + X^2) $
    となり、$I \/ I_0 = ee^(-2 kappa k_0 ell)$ から、問題文の式になります。
    #kotae[$2 kappa k_0 ell = s \/ (1 + X^2)$、$s = omega_upright(p)^2 ell \/ (c gamma)$ なので、$I \/ I_0 = exp[-s \/ (1 + X^2)]$。]

    #strong[(2)]　$s$ が1よりずっと小さいとき、指数も小さいので、1次の近似 $ee^(-x) approx 1 - x$ が使えます。
    $ 1 - I / I_0 approx s / (1 + X^2) $
    いちばん深いのは $X = 0$（$omega = omega_0$）で、深さは $s$ です。深さが半分になるのは $1 + X^2 = 2$、つまり $X = plus.minus 1$ のときです。$omega = omega_0 plus.minus gamma \/ 2$ なので、間隔は $gamma$ です。

    面積は、$dif omega = (gamma \/ 2) dif X$ なので
    $ integral (1 - I / I_0) dif omega approx gamma / 2 integral_(-infinity)^infinity s / (1 + X^2) dif X = (pi gamma s) / 2 $
    です。$s = omega_upright(p)^2 ell \/ (c gamma)$ を入れると $pi omega_upright(p)^2 ell \/ (2 c)$ で、$gamma$ は打ち消し合います。$omega_upright(p)^2$ は $N$ に比例するので、面積も $N$ に比例します。長さ $ell$ がわかっていれば、くぼみの面積を測るだけで、$gamma$ を知らなくても $N$ が求まります。
    #kotae[深さ $s$、間隔 $gamma$、面積 $pi gamma s \/ 2$。面積は $N$ に比例する。]

    #strong[(3)]　$I = I_0 \/ 2$ になる $X$ を求めます。両辺の自然対数をとると
    $ s / (1 + X^2) = ln 2, quad X = plus.minus sqrt(s / (ln 2) - 1) $
    です。$s > ln 2$ なら2つの点があります。そのあいだで $I$ は $I_0 \/ 2$ 以下です。$omega$ の幅は、$X$ の幅の $gamma \/ 2$ 倍なので
    $ "幅" = gamma / 2 times 2 sqrt(s / (ln 2) - 1) = gamma sqrt(s / (ln 2) - 1) $
    です。$s = 26 ln 2$ では $gamma sqrt(25) = 5 gamma$ です。中心の強度は次のとおりで、ほとんど真っ暗です。
    $ I / I_0 = ee^(-26 ln 2) = 2^(-26) approx 1.5 times 10^(-8) $

    長さを見積もります。$omega_upright(p)^2$ は
    $ omega_upright(p)^2 = (1.0 times 10^17 times (1.60 times 10^(-19))^2) / (8.85 times 10^(-12) times 9.11 times 10^(-31)) approx 3.2 times 10^20 space "s"^(-2) $
    です。$s = omega_upright(p)^2 ell \/ (c gamma)$ を $ell$ について解くと
    $ ell = (s c gamma) / omega_upright(p)^2 = (18 times 3.00 times 10^8 times 1.0 times 10^8) / (3.2 times 10^20) approx 1.7 times 10^(-3) "m" $
    です。1 m³ あたり $10^17$ 個は、ふつうの空気の数億分の1の薄さですが、たった 1.7 mm で中心は真っ暗になります。
    #kotae[幅は $gamma sqrt(s \/ ln 2 - 1)$。$s = 26 ln 2$ で $5 gamma$、中心は $2^(-26) approx 1.5 times 10^(-8)$ 倍。長さは約 1.7 mm。]

    #strong[(4)]　$s$ は $N$ に比例するので、$N$ を4倍にすると $s = 104 ln 2$ です。幅は
    $ gamma sqrt(104 - 1) = gamma sqrt(103) approx 10 gamma $
    です。密度を4倍にしたのに、幅は約2倍にしかなりません。$s$ が $ln 2$ よりずっと大きければ、ルートの中の1を無視できて、幅は $gamma sqrt(s \/ ln 2)$ です。幅は $sqrt(N)$ に比例して増えます。

    グラフは図1です。$s = 0.20$ では、深さが約 0.18 の浅いくぼみです。$s = 26 ln 2$ では、中心の強度がすでにほぼ0です。光は、全部なくなればそれ以上は減れないので、原子を増やしても、中心は深くなりません。

    原子を増やすと光がさらに弱まるのは、共鳴から少し離れたところです。そこでは、1個の原子が光を弱めるはたらきは小さいのですが、まだ光が残っています。中心から離れると、このはたらきは $1 \/ X^2$ に比例して弱まります。原子を4倍にすると、2倍離れたところで、前と同じだけ光が減ります。そのため、幅は密度の平方根に比例します。
    #kotae[約 $10 gamma$（2倍）。濃いとき、幅は $sqrt(N)$ に比例する。中心の光はもう残っていないので深くならず、離れたところの光が減って太くなる（図1）。]

    #zu([1], fig-line, [暗い線の形。$s = 0.20$（緑の点線）、$26 ln 2$（青）、$104 ln 2$（橙の破線）。両矢印は、強度が半分以下になる幅。])
  ]
  #verify(
    unit: [$omega_upright(p)^2 ell \/ (c gamma)$ は（1/s²）×（m）÷（m/s × 1/s）で、単位のない数です。幅は $gamma$ と同じ 1/s です。],
    limit: [$s -> ln 2$ では幅が0になります。このとき、中心の強度がちょうど半分だからです。$s < ln 2$ の浅い線では、半分まで減るところがありません。],
    number: [共鳴の近くという条件を確かめます。目に見える光の $omega_0$ は $3 times 10^15$~rad/s ほどです。いちばん太い $10 gamma = 1.0 times 10^9 space "s"^(-1)$ でも、その $3 times 10^(-7)$ 倍しかないので、$omega + omega_0 approx 2 omega_0$ とおいてかまいません。],
  )
  #pitfall[
    #slip([暗い線の幅は、いつも共鳴の幅 $gamma$ だと考える], [$kappa$ の山の幅は、いつも $gamma$ です。しかし、強度は $kappa$ を指数関数の肩にのせたものなので、吸収が強いと形が変わります。], [$s = 26 ln 2$ のとき、共鳴から $gamma \/ 2$ だけ離れたところ（$X = 1$）の強度を求めると、入る光の $2^(-13) approx 1.2 times 10^(-4)$ 倍です。半分どころか、まだ真っ暗です。])
    #slip([$s$ が大きいときも、$I \/ I_0 approx 1 - s \/ (1 + X^2)$ を使う], [1次の近似は、指数が1よりずっと小さいときだけのものです。], [中心で $1 - 18 = -17$ となり、強度が負になります。幅を求めると約 $5.9 gamma$ と、もっともらしい値が出てしまうので、中心の値で確かめます。])
    #slip([密度を4倍にすると、幅も4倍になると考える], [$N$ に比例して増えるのは $s$ です。幅は $s$ の平方根で決まります。], [図1で、4倍の $20 gamma$ なら、$(omega - omega_0) \/ gamma = 10$ で半分になるはずです。$104 ln 2$ の式では、そこはもう約 0.84 倍まで戻っています。])
  ]
  #further[
    星の光の中にも、暗い線がたくさんあります。線の幅と深さから、星の表面の気体に、どの原子がどれだけあるかを読みとります。実際の気体では原子が動いているので、線の形にはその影響も入ります。幅を決めるしくみは、第55巻第9節「スペクトル線の幅」で扱います。
  ]
]
