#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：β = 0.80 の光（青）f/f0 = 0.60/(1 − 0.80 cosθ) と、v/c_s = 0.80 の音（橙の破線）f/f0 = 1/(1 − 0.80 cosθ)。
// 光の曲線は、どの向きでも音の曲線の 0.60 倍
#let fig-k09 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.04
  let sy = 1.15
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, sy), (180 * sx, sy), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  line((60 * sx, 0), (60 * sx, sy), stroke: (paint: c.blue, thickness: 0.6pt, dash: "dotted"))
  line((90 * sx, 0), (90 * sx, sy), stroke: (paint: c.orange, thickness: 0.6pt, dash: "dotted"))
  line((0, 0), (180 * sx + 0.4, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 3.45 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((180 * sx + 0.48, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$theta$])
  content((0, 3.5 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[$f \/ f_0$])
  for k in (0, 60, 90, 180) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k degree$])
  }
  for k in (1, 2, 3) {
    line((-0.06, k * sy), (0.06, k * sy), stroke: st)
    content((-0.12, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  fplot(d => 1 / (1 - 0.8 * calc.cos(d * 1deg)), 30, 180, sx: sx, sy: sy, n: 150, stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  fplot(d => 0.6 / (1 - 0.8 * calc.cos(d * 1deg)), 0, 180, sx: sx, sy: sy, n: 180, stroke: (paint: c.blue, thickness: 1.6pt))
  for (d, v) in ((0, 3), (60, 1), (90, 0.6), (180, 1 / 3)) { circle((d * sx, v * sy), radius: 0.07, fill: c.blue, stroke: none) }
  circle((90 * sx, sy), radius: 0.07, fill: white, stroke: (paint: c.orange, thickness: 1pt))
  content((62 * sx, 1.95 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[音（$v \/ c_upright(s) = 0.80$）])
  content((6 * sx, 0.55 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[光（$beta = 0.80$）])
  content((88 * sx, 0.6 * sy - 0.04), anchor: "north-east", lab(size: 8pt, fill: c.blue)[0.60])
  content((180 * sx + 0.12, 0.333 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$1 \/ 3$])
})

#solution([9], level: "kihon", title: [通りすぎる光の色は、いつ変わるか], aim: [ドップラー効果の式を、向きの関数としてグラフにし、「距離が縮む効果」と「時間の遅れ」の2つがつり合う向きを読みとること。], fuda: "29-7", back: [第7節の相対論的ドップラー効果、横ドップラー効果])[
  #plan[式の分母は、時間の遅れの $gamma$ と、近づき方で決まる $1 - beta cos theta$ の積です。$gamma$ は、向きによらず振動数を下げます。色がもとにもどるのは、近づいて振動数が上がる効果が、時間の遅れをちょうど打ち消すときです。音には $gamma$ がないので、そこだけが違います。]
  #solve[
    #strong[(1)]　$beta = 0.80$ では $1 \/ gamma = sqrt(1 - 0.64) = 0.60$ なので
    $ f / f_0 = 0.60 / (1 - 0.80 cos theta) $
    です。$cos theta$ に、$1$、$1 \/ 2$、0、$-1$ を順に入れると
    $ 0.60 / 0.20 = 3, quad 0.60 / 0.60 = 1, quad 0.60 / 1 = 0.60, quad 0.60 / 1.80 = 1 / 3 $
    です。$theta$ が大きくなるほど $cos theta$ は小さくなり、分母は大きくなるので、$f \/ f_0$ は減り続けます。グラフは、図1の青い曲線です。

    #zu([1], fig-k09, [光源の速度と、観測者へ向かう向きのなす角 $theta$ と、受け取る振動数。青は光（$beta = 0.80$）、橙の破線は、(3) の音で $v \/ c_upright(s) = 0.80$ としたもの。高さ1の点線と交わるのは、光では $60 degree$、音では $90 degree$。])
    #kotae[順に 3、1、0.60、$1 \/ 3$。グラフは、右へ行くほど下がる（図1の青）。]

    #strong[(2)]　$f = f_0$ となるのは、$gamma (1 - beta cos theta) = 1$ のときです。両辺を $gamma$ で割って $cos theta$ について解きます。
    $ 1 - beta cos theta = 1 / gamma, quad cos theta = (1 - 1 \/ gamma) / beta $
    光源が動いていれば $gamma > 1$ なので、分子は正です。したがって $cos theta > 0$ で、$theta$ は $90 degree$ より小さくなります。$beta = 0.80$ では $cos theta = 0.40 \/ 0.80 = 0.50$ で、(1) の $60 degree$ に戻ります。
    #kotae[$cos theta = (1 - 1 \/ gamma) \/ beta$。$gamma > 1$ なので $cos theta > 0$、つまり $90 degree$ より手前。]

    #strong[(3)]　音の式で $f = f_0$ となるのは $(v \/ c_upright(s)) cos theta = 0$ のとき、つまりちょうど $theta = 90 degree$ のときです。

    音源が真横にいるときに出た音では、続けて出た2つの山が進む距離は、変わりません。だから、音の高さはもとのままです。光でも、この「距離の変化」の効果は $90 degree$ で0になります。けれども光源の時計は、S では $gamma$ 倍ゆっくり進むので、山と山のあいだの時間が $gamma$ 倍に延びています。その分だけ、振動数は $f_0 \/ gamma$ に下がったままです。もとの色にもどすには、近づく効果で補う必要があるので、色が変わらない向きは $90 degree$ より手前に来ます。
    #kotae[音はちょうど $90 degree$。光では時間の遅れで振動数が $1 \/ gamma$ 倍に下がるので、近づく効果で補える、手前の向きでもとの色になる。]

    #strong[(4)]　$1 \/ gamma = sqrt(1 - beta^2) approx 1 - beta^2 \/ 2$ なので、(2) の式は
    $ cos theta approx (beta^2 \/ 2) / beta = beta / 2 $
    です。30 km/s では $beta = 3.0 times 10^4 \/ (3.0 times 10^8) = 1.0 times 10^(-4)$ なので、$cos theta approx 5.0 times 10^(-5)$ です。$90 degree$ からのずれを $delta$ とすると、$cos theta = sin delta$ です。小さい角では $sin delta approx delta$ なので、$delta approx 5.0 times 10^(-5)$~rad です。秒角に直すと $5.0 times 10^(-5) times 2.06 times 10^5 approx 10$ 秒角です。ふだんの速さでは、光でも、色が変わるのは真横と考えて、まず困りません。
    #kotae[$cos theta approx beta \/ 2$。30 km/s では $5.0 times 10^(-5)$~rad、およそ10秒角。]
  ]
  #verify(
    limit: [$beta -> 1$ とすると、$1 \/ gamma -> 0$ なので、(2) の $cos theta$ は1に近づきます。光に近い速さの光源は、ほぼまっすぐ向かってくるときのほかは、もとの色より赤く見えます。],
    other: [色が変わらない $60 degree$ の光は、光源の系ではどの向きに出たのでしょうか。S で測った光の速度の、光源が動く向きの成分は $c cos theta$ です。これに速度の合成（S から光源の系へ）を使い、$c$ で割ると
      $ cos theta' = (cos theta - beta) / (1 - beta cos theta) = (0.50 - 0.80) / (1 - 0.40) = -0.50 $
      で、$120 degree$ です。$60 degree$ と $120 degree$ は、$90 degree$ をはさんで対称です。色が変わらない光については、光源と観測者のどちらが動くと見ても、対等な立場になっています。],
  )
  #pitfall[
    #slip([光源がいちばん近くなる真横（$theta = 90 degree$）で、もとの色になるとする], [「近づくあいだは青く、遠ざかると赤い」という考え方には、時間の遅れが入っていません。], [(1) の値は $90 degree$ で 0.60 と、もう赤い側にずれています。])
    #slip([(2) で、振動数を下げる向きに $gamma$ をかけまちがえて、$f = gamma f_0 \/ (1 - beta cos theta)$ とする], [山の間隔が $gamma$ 倍に延びるので、振動数は $1 \/ gamma$ 倍です。], [$cos theta = (1 - gamma) \/ beta$ となり、$beta = 0.80$ では約 $-0.83$ と、色のもどる向きが真横のあとに来ます。真横で $f_0$ より青くなってしまうので、「動く時計は遅れる」と合いません。])
  ]
  #further[近づくか遠ざかるかで、光の振動数がわずかに変わることは、原子の動きを光でおさえるのに使えます。光に向かってくる原子ほど光をよく受け取るように、光の振動数を少しずらしておくのです。第55巻第10節「レーザー冷却」で扱います。]
]
