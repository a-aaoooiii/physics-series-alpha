#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：(a) 同じ x に、腕の向きが2つある（θ と −θ）。(b) θ = 90° では、Q の速度も P の速度も水平で、棒となす角が同じ
#let fig-k01a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let k = 0.42
  let a = 3 * k
  let b = 5 * k
  let st = (paint: c.sub, thickness: 0.5pt)
  // (a)
  let th = 60deg
  let q = (a * calc.cos(th), a * calc.sin(th))
  let x = q.at(0) + calc.sqrt(b * b - q.at(1) * q.at(1))
  line((-a - 0.2, 0), (x + 0.9, 0), stroke: st)
  circle((0, 0), radius: a, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  line((0, 0), q, stroke: (paint: c.blue, thickness: 1.6pt))
  line(q, (x, 0), stroke: (paint: c.blue, thickness: 1pt))
  let q2 = (q.at(0), -q.at(1))
  line((0, 0), q2, stroke: (paint: c.orange, thickness: 1.6pt, dash: "dashed"))
  line(q2, (x, 0), stroke: (paint: c.orange, thickness: 1pt, dash: "dashed"))
  circle(q, radius: 0.07, fill: c.blue, stroke: none)
  circle(q2, radius: 0.07, fill: c.orange, stroke: none)
  circle((0, 0), radius: 0.06, fill: c.ink, stroke: none)
  circle((x, 0), radius: 0.09, fill: c.ink, stroke: none)
  content((q.at(0), q.at(1) + 0.12), anchor: "south", lab(size: 8pt, fill: c.blue)[腕の角 $theta$])
  content((q2.at(0), q2.at(1) - 0.12), anchor: "north", lab(size: 8pt, fill: c.orange)[腕の角 $-theta$])
  content((x + 0.12, 0.1), anchor: "south-west", lab(size: 8pt)[P])
  content((-0.08, -0.06), anchor: "north-east", lab(size: 8pt)[O])
  content((0.9, -2.15), anchor: "north", lab(size: 8pt, fill: c.sub)[(a) 同じ $x$ に、腕の向きが2つ])
  // (b)
  let ox = 7.0
  let xp = ox + 4 * k
  line((ox - a - 0.2, 0), (xp + 0.9, 0), stroke: st)
  circle((ox, 0), radius: a, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  line((ox, 0), (ox, a), stroke: (paint: c.blue, thickness: 1.6pt))
  line((ox, a), (xp, 0), stroke: (paint: c.sub.darken(30%), thickness: 1pt))
  arr((ox, a), (ox - 1.05, a), color: c.red, w: 1.2pt)
  arr((xp, 0), (xp - 1.05, 0), color: c.red, w: 1.2pt)
  circle((ox, a), radius: 0.07, fill: c.blue, stroke: none)
  circle((ox, 0), radius: 0.06, fill: c.ink, stroke: none)
  circle((xp, 0), radius: 0.09, fill: c.ink, stroke: none)
  content((ox + 0.1, a + 0.05), anchor: "south-west", lab(size: 8pt, fill: c.blue)[Q])
  content((xp + 0.12, 0.1), anchor: "south-west", lab(size: 8pt)[P])
  content((ox - 0.08, -0.06), anchor: "north-east", lab(size: 8pt)[O])
  content((ox - 0.75, a + 0.1), anchor: "south", lab(size: 8pt, fill: c.red)[$a dot(theta)$])
  content((xp - 0.6, -0.1), anchor: "north", lab(size: 8pt, fill: c.red)[$a dot(theta)$])
  content((ox + 0.4, -2.15), anchor: "north", lab(size: 8pt, fill: c.sub)[(b) $theta = 90 degree$ での2つの速度])
})

#solution([1], level: "kihon", title: [クランクとピストン：どの量なら座標になれるか], aim: [自由度と同じ数の量でも、配置と1対1に対応しなければ一般化座標になれないことを、位置と速度の両方から確かめること。], fuda: "12-1", back: [第1節の拘束と自由度、一般化座標の定義、時間微分と運動エネルギー])[
  #plan[座標の数から拘束の条件の数を引いて、自由度を数えます。$x$ は、腕の先 Q から P までの棒の長さが $b$ であることから決まります。(3) では、$x$ を1つ決めたときに腕の向きも1つに決まるか、$dot(x)$ を決めたときに腕の回る速さも決まるか、の2つを調べます。]
  #solve[
    #strong[(1)]　腕の長さ、棒の長さ、P が $x$ 軸の上にあることの3つが、拘束の条件です。
    $ x_upright(Q)^2 + y_upright(Q)^2 = a^2, quad (x_upright(P) - x_upright(Q))^2 + (y_upright(P) - y_upright(Q))^2 = b^2, quad y_upright(P) = 0 $
    どれも、ほかの2つからは導けないので、独立な条件は3本です。座標は4つなので、自由度は $4 - 3 = 1$ です。

    腕の角 $theta$ を決めると、Q は $(a cos theta, a sin theta)$ です。P は $(x, 0)$ なので、棒の長さの条件は
    $ (x - a cos theta)^2 + a^2 sin^2 theta = b^2 quad "より" quad x - a cos theta = plus.minus sqrt(b^2 - a^2 sin^2 theta) $
    です。$b > a$ なので $b^2 - a^2 sin^2 theta > a^2 - a^2 sin^2 theta = a^2 cos^2 theta$、つまり根号の値は $a abs(cos theta)$ より大きくなります。負の符号をとると $x < 0$ になってしまうので、$x > 0$ の側では正の符号です。
    $ x = a cos theta + sqrt(b^2 - a^2 sin^2 theta) $

    $a = 3.0$~cm、$b = 5.0$~cm では、$theta = 0$ で $3 + 5 = 8$、$theta = 90 degree$ で $sqrt(25 - 9) = 4$、$theta = 180 degree$ で $-3 + 5 = 2$（単位は cm）です。
    #kotae[自由度は1で、$x = a cos theta + sqrt(b^2 - a^2 sin^2 theta)$。\ $theta = 0$、$90 degree$、$180 degree$ で、$x = 8.0$~cm、4.0 cm、2.0 cm。]

    #strong[(2)]　$theta$ は時刻の関数なので、合成関数の微分を使います。根号の中 $b^2 - a^2 sin^2 theta$ を $t$ で微分すると $-2 a^2 sin theta cos theta dot dot(theta)$ で、根号の微分から、これに $1 \/ (2 sqrt(b^2 - a^2 sin^2 theta))$ がかかります。
    $ dot(x) = -a dot(theta) sin theta - (a^2 dot(theta) sin theta cos theta) / sqrt(b^2 - a^2 sin^2 theta) $
    共通の $-a dot(theta) sin theta$ でくくると、次の形です。
    $ dot(x) = -a dot(theta) sin theta (1 + (a cos theta) / sqrt(b^2 - a^2 sin^2 theta)) $
    腕と棒は軽いので、運動エネルギーをもつのは P だけで、$T$ は次のとおりです。
    $ T = 1 / 2 m dot(x)^2 = 1 / 2 m a^2 dot(theta)^2 sin^2 theta (1 + (a cos theta) / sqrt(b^2 - a^2 sin^2 theta))^2 $

    $theta = 90 degree$ では $sin theta = 1$、$cos theta = 0$ なので、かっこの中が1になり、$dot(x) = -a dot(theta)$ です。$b$ は残りません。

    速度の図でも確かめます（図2 (b)）。$theta = 90 degree$ のとき、Q は円のいちばん上にいるので、Q の速度は水平で、左向きに $a dot(theta)$ です。P の速度も、いつも水平です。2つの速度は平行なので、棒となす角も同じです。

    その角を $delta$ とすると、棒に沿った成分は、それぞれの速さに $cos delta$ をかけたものです。棒は鉛直ではない（$b > a$）ので $cos delta != 0$ で、成分が等しければ、速さも等しくなります。$b$ で変わるのは $delta$ だけなので、答えは $b$ によりません。
    #kotae[$dot(x) = -a dot(theta) sin theta (1 + a cos theta \/ sqrt(b^2 - a^2 sin^2 theta))$、$T = (1 \/ 2) m dot(x)^2$。\ $theta = 90 degree$ では2つの速度がどちらも水平で、$b$ によらず $dot(x) = -a dot(theta)$。]

    #zu([2], fig-k01a, [(a) 腕の角が $theta$ のときと $-theta$ のときで、P は同じ位置にいる。(b) $theta = 90 degree$ では、Q の速度も P の速度も水平で、棒となす角が等しい。])

    #strong[(3)]　位置から調べます。(1) の式は $cos theta$ と $sin^2 theta$ しか含まないので、$theta$ と $-theta$ で同じ $x$ になります。1つの $x$ に、腕が上にある配置と下にある配置の2つがあるのです（図2 (a)）。$x$ を決めても Q の位置が決まらないので、「すべての物体の位置を決める量」という一般化座標の条件を満たしません。

    次に、速度を調べます。$theta = 0$ と $theta = 180 degree$ では $sin theta = 0$ なので、腕がどんな速さで回っていても $dot(x) = 0$ です。$x$ と $dot(x)$ を知っても、腕が止まっているのか、速く回っているのかがわかりません。

    $theta$ を $0 < theta < 180 degree$ に限ると、$sin theta > 0$ です。(1) で見たとおり根号の値は $a abs(cos theta)$ より大きいので、(2) のかっこの中はいつも正です。したがって、$theta$ が増えると $x$ は減り続け、$theta$ と $x$ は1対1に対応します。この範囲の中だけの運動なら、$x$ も一般化座標に使えます（腕が下にある $180 degree < theta < 360 degree$ に限っても同じです）。
    #kotae[1つの $x$ に腕の向きが2つあり、$theta = 0$、$180 degree$ では、腕が回っても $dot(x) = 0$。\ $0 < theta < 180 degree$ に限れば、$x$ と $theta$ は1対1なので使える。]
  ]
  #verify(
    unit: [$a cos theta \/ sqrt(b^2 - a^2 sin^2 theta)$ は長さ÷長さで単位がなく、1に足せます。$a dot(theta)$ は m × (1/s) で、速度の単位です。],
    limit: [棒が腕よりずっと長い（$b$ が $a$ よりずっと大きい）と、根号の値はほぼ $b$ で、$x approx b + a cos theta$ です。棒がほとんど水平のままなので、P は Q の水平な動きをそのまままねます。],
    number: [$x$ のいちばん大きい値といちばん小さい値の差は $8 - 2 = 6$~cm で、腕の長さの2倍（円の直径）になっています。],
  )
  #pitfall[
    - 「$theta = 90 degree$ では、8 cm と 2 cm のまん中の 5 cm にいる」→棒が傾くぶん、P は O に近づきます。→$x = a cos theta + b$ とした誤りと同じで、$theta = 0$ と $180 degree$ では正しい値になるので、気づけるのは $90 degree$ の値だけです。O、Q、P がつくる直角三角形の辺は 3、4、5 です。
    - P の速度を、Q の水平な速度と同じ $-a dot(theta) sin theta$ とする→棒の傾きが変わる分が抜けています。→$90 degree$ では同じ値になるので、(2) の2通りの説明では気づけません。$theta = 60 degree$（$a = 3$、$b = 5$）で比べると、正しい値は $-3.5 dot(theta)$、誤った値は $-2.6 dot(theta)$ です。
  ]
  #further[$a = 3.0$~cm、$b = 5.0$~cm で腕を一定の角速度で回すと、P がいちばん速いのは $90 degree$ ではなく、手前の約 $65 degree$ です。速さは約 $3.5 dot(theta)$ で、$90 degree$ での $3.0 dot(theta)$ より2割近く速くなります。]
]
