#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：深い水の波（vp = 2 vg）、N = 4 の場合。横に場所、上向きに時刻。帯が波束、斜めの線が1つ1つの山。
// 波長を1、群速度を1とする。波束は t − 4 ≤ x ≤ t、山 m は x = 2t − (m + 1/2)。
#let fig-k08a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let sx = 1.0
  let sy = 0.92
  let t0 = -0.5
  let t1 = 4.6
  let P(x, t) = (x * sx, t * sy)
  merge-path(fill: c.blue.lighten(88%), stroke: none, { line(P(t0 - 4, t0), P(t0, t0), P(t1, t1), P(t1 - 4, t1), close: true) })
  for m in range(0, 8) {
    let a = calc.max(m + 0.5 - 4, t0)
    let b = calc.min(m + 0.5, t1)
    if b <= a { continue }
    let col = if m < 4 { c.blue } else { c.orange }
    let hot = m >= 0 and m < 8
    line(P(2 * a - m - 0.5, a), P(2 * b - m - 0.5, b), stroke: if hot { (paint: col, thickness: 1.3pt, dash: if m < 4 { "solid" } else { "densely-dashed" }) } else { (paint: c.sub.lighten(30%), thickness: 0.6pt) })
  }
  // 観測者
  line(P(0, t0 - 0.1), P(0, t1 + 0.15), stroke: (paint: c.red, thickness: 1.0pt))
  content((0, (t1 + 0.2) * sy), anchor: "south", lab(size: 8pt, fill: c.red)[立っている点])
  for m in range(0, 8) { circle(P(0, (m + 0.5) / 2), radius: 0.075, fill: c.red, stroke: none) }
  // 写真をとる時刻
  line(P(-5.0, 0), P(4.9, 0), stroke: (paint: c.ink, thickness: 0.6pt, dash: "dotted"))
  content(P(-5.05, 0), anchor: "east", lab(size: 8pt, w: 2.3cm, al: right)[先頭が着いた\ 時刻（写真）])
  line(P(-5.0, 4), P(4.9, 4), stroke: (paint: c.ink, thickness: 0.6pt, dash: "dotted"))
  content(P(-5.05, 4), anchor: "east", lab(size: 8pt, w: 2.3cm, al: right)[最後が通り\ すぎた時刻])
  // 波束の先頭と最後
  content(P(2.75, 2.45), anchor: "north-west", lab(size: 8pt, fill: c.sub)[波束の先頭])
  content(P(-1.95, 2.35), anchor: "south-east", lab(size: 8pt, fill: c.sub)[波束の最後])
  arr(P(4.0, t0), P(5.0, t0), color: c.sub, w: 0.6pt, s: 0.4)
  content(P(5.05, t0), anchor: "west", lab(size: 8pt, fill: c.sub)[場所])
  arr(P(4.0, t0), P(4.0, t0 + 0.0001 + 0.9), color: c.sub, w: 0.6pt, s: 0.4)
  content(P(4.06, t0 + 0.95), anchor: "west", lab(size: 8pt, fill: c.sub)[時刻])
})

#solution([8], level: "kihon", title: [写真に写る山の数、目の前を通る山の数], aim: [位相速度と群速度の違いを、山の数の違いとして目に見える形でとらえること。], fuda: "11-9", back: [第9節の位相速度と群速度、波束])[
  #plan[目の前の1点では、山は決まった時間ごとに1つずつ来ます。この間隔を決めるのは、山の速さ $v_"p"$ です。一方、波束が通りすぎるのにかかる時間を決めるのは、波束の速さ $v_"g"$ です。数は（通りすぎる時間）÷（山が来る間隔）です。(3) は、波束といっしょに動く人から山がどう動いて見えるかを考えます。]
  #solve[
    #strong[(1)]　山は $lambda$ おきに並び、速さ $v_"p"$ で進むので、目の前には時間 $lambda \/ v_"p"$ ごとに山が1つ来ます。長さ $ell$ の波束は、速さ $v_"g"$ で進むので、通りすぎるのにかかる時間は $ell \/ v_"g"$ です。通る山の数は、この2つの割り算です。
    $ N' = (ell \/ v_"g") / (lambda \/ v_"p") = ell / lambda dot v_"p" / v_"g" = N v_"p" / v_"g" $
    #kotae[山は $lambda \/ v_"p"$ ごとに来て、波束は $ell \/ v_"g"$ かけて通るので、$N' = N v_"p" \/ v_"g"$。]

    #strong[(2)]　$v_"p" = omega \/ k$、$v_"g" = upright(d) omega \/ upright(d) k$ を計算して、比をとります。

    (a)　$v_"p" = v$、$v_"g" = v$ で、比は1です。$N' = 10$ です。

    (b)　$v_"p" = sqrt(g \/ k)$ です。$omega = sqrt(g) k^(1 \/ 2)$ を微分すると $v_"g" = (1 \/ 2) sqrt(g \/ k)$ なので、比は2です。$N' = 20$ です。

    (c)　$v_"p" = (2 Omega \/ k) sin(k a \/ 2)$、$v_"g" = a Omega cos(k a \/ 2)$ です。$k a \/ 2 = pi \/ 3$ を入れると、比は次のようになり、$N' approx 16.5$ です。
    $ v_"p" / v_"g" = 2 / (k a) dot (sin(pi \/ 3)) / (cos(pi \/ 3)) = 3 / pi times sqrt(3) approx 1.654 $

    (d)　$v_"p" = beta k$、$v_"g" = 2 beta k$ で、比は $1 \/ 2$ です。$N' = 5$ です。
    #kotae[(a) 10個、(b) 20個、(c) 約16.5個、(d) 5個。]

    #strong[(3)]　波束といっしょに速さ $v_"g"$ で動く人から見ると、山は速さ $v_"p" - v_"g"$ で動きます。

    #strong[(b) の深い水の波]では、$v_"p" = 2 v_"g"$ なので、山は波束の中を前へ進みます。先頭まで来た山は、そこで小さくなって消え、最後の部分では、新しい山が次々に生まれます。波束の先頭が目の前に来たとき、波束の中には、写真に写った10個の山があります。この10個が前へ抜けていくあいだに、最後の部分で新しい山が10個生まれ、その山も目の前を通ります。だから、数えると20個です（図1）。
    #zu([1], fig-k08a, [深い水の波を、$N = 4$ の場合に描いた。色の帯が波束、斜めの線が1つ1つの山。先頭が着いたときに波束の中にあった4個（青の実線）に、あとから最後の部分で生まれた4個（橙の破線）が加わり、立っている点は8個の山（赤い点）を数える。])

    #strong[(d) の曲げの波]では、$v_"p" = v_"g" \/ 2$ なので、波束といっしょに動く人から見ると、山は後ろへ下がります。新しい山は先頭で生まれ、最後の部分で消えます。写真に写った10個のうち、後ろ半分の5個は、目の前に着く前に、波束の最後の部分に追いつかれて消えます。先頭で生まれる山は、もう目の前を通りすぎた場所で生まれるので、数に入りません。だから、数えると5個です。
    #kotae[多い分（深い水）：波束の最後の部分で新しく生まれ、中を前へ進んで、目の前を通った。 \ 少ない分（曲げの波）：目の前に着く前に、波束の最後の部分に追いつかれて消えた。]
  ]
  #verify(
    limit: [分散がなければ $v_"p" = v_"g"$ で、山は波束といっしょに進みます。生まれる山も消える山もなく、$N' = N$ です。],
    other: [(3) の考え方で数を出してみます。波束が通りすぎる時間 $ell \/ v_"g"$ のあいだに、山は波束の中を、$(v_"p" - v_"g") ell \/ v_"g"$ だけ前へ動きます。これを $lambda$ で割った $N (v_"p" \/ v_"g" - 1)$ 個が、新しく生まれた山の数です。はじめの $N$ 個と足すと $N v_"p" \/ v_"g"$ で、(1) と一致します。負の値のときは、消えた山の数です。],
  )
  #pitfall[
    #slip([$N' = N v_"g" \/ v_"p"$ とする], [波束がおそいほど、通りすぎるのに時間がかかり、多くの山が目の前を通ります。$v_"g"$ は分母に来ます。], [極端な場合を考えます。$v_"g"$ がほとんど0なら、波束は目の前にとどまり、山はいつまでも通り続けるので、$N'$ は限りなく大きくなるはずです。この式では、逆に0に近づきます。(2) では、(b) が5個、(d) が20個と、入れかわった答えになります。])
    #slip([波束が通りすぎる時間を $ell \/ v_"p"$ とする], [長さ $ell$ のかたまりが動く速さは $v_"g"$ です。山の速さではありません。], [どの波でも $N' = N$ になり、(2) の4つの答えの区別がなくなります。(a) だけは正しい答えになるので、(a) では気づけません。])
  ]
  #further[$omega$ が $k^p$ に比例する波（$p$ は正の数）では、$v_"g" = p v_"p"$ なので、$N' = N \/ p$ です。深い水は $p = 1 \/ 2$、曲げの波は $p = 2$ にあたります。山の数を数えるだけで、時計がなくても、波の分散のしかたがわかるのです。]
]
