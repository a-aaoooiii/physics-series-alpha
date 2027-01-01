#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：反射した光の道すじ（θ = 27° の作図）。Q は軸との交点、F は OM の中点
#let fig-reflect = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 6.4
  let th = 27deg
  let M(a) = (R * calc.cos(a), R * calc.sin(a))
  let p = M(th)
  let q = (R / (2 * calc.cos(th)), 0)
  let f = (R / 2, 0)
  line((-0.4, 0), (R + 0.6, 0), stroke: (paint: c.sub, thickness: 0.5pt))
  line(..range(61).map(i => M(-19deg + 52deg * i / 60)), stroke: (paint: c.blue, thickness: 1.8pt))
  line((0, 0), p, stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"))
  // 光
  line((0.2, p.at(1)), p, stroke: (paint: c.orange, thickness: 1.2pt))
  arr((0.2, p.at(1)), (1.7, p.at(1)), color: c.orange, w: 1.2pt)
  // 反射した光：P → Q → F の面
  let dx = p.at(0) - q.at(0)
  let s = (p.at(0) - f.at(0)) / dx
  let e = (f.at(0), p.at(1) * (1 - s))
  let s2 = s + 0.12
  line(p, (p.at(0) - dx * s2, p.at(1) * (1 - s2)), stroke: (paint: c.red, thickness: 1.2pt))
  arr(p, (p.at(0) - dx * 0.5, p.at(1) * 0.5), color: c.red, w: 1.2pt)
  // F の面
  line((f.at(0), -1.15), (f.at(0), 0.85), stroke: (paint: c.green, thickness: 0.9pt, dash: "dashed"))
  content((f.at(0), 0.9), anchor: "south", lab(size: 8pt, fill: c.green)[F を通る面])
  line((f.at(0) - 0.16, 0), (f.at(0) - 0.16, e.at(1)), stroke: (paint: c.ink, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.3))
  content((f.at(0) - 0.24, e.at(1) / 2 - 0.05), anchor: "east", lab[$w$])
  // 角
  let ar(cx, cy, r, a0, a1) = line(..range(21).map(i => (cx + r * calc.cos(a0 + (a1 - a0) * i / 20), cy + r * calc.sin(a0 + (a1 - a0) * i / 20))), stroke: (paint: c.ink, thickness: 0.6pt))
  ar(0, 0, 0.8, 0deg, th)
  content((0.92, 0.2), anchor: "west", lab[$theta$])
  ar(p.at(0), p.at(1), 0.95, 180deg, 180deg + th)
  content((p.at(0) - 1.05, p.at(1) - 0.24), anchor: "east", lab[$theta$])
  ar(p.at(0), p.at(1), 0.8, 180deg + th, 180deg + 2 * th)
  content((p.at(0) - 0.82, p.at(1) - 0.72), anchor: "north-east", lab[$theta$])
  ar(q.at(0), 0, 0.45, 0deg, 2 * th)
  content((q.at(0) + 0.5, 0.25), anchor: "west", lab[$2 theta$])
  for (pt, nm, an, d) in ((p, [P], "south-west", (0.1, 0.02)), ((0, 0), [O], "north", (0, -0.1)), ((R, 0), [M], "north-west", (0.08, -0.06)), (q, [Q], "north-west", (0.04, -0.1)), (f, [F], "south-east", (-0.05, 0.05))) {
    circle(pt, radius: 0.05, fill: c.ink, stroke: none)
    content((pt.at(0) + d.at(0), pt.at(1) + d.at(1)), anchor: an, lab(nm))
  }
})

#solution([4], level: "hyojun", title: [球面の鏡は、光を1点に集めない], aim: [図形の関係を正確な式で書いてから、小さい量で展開すること。1つ目の項（焦点）の次の項が、どんな現象（ぼけ）を表すかを読むこと。], fuda: "2-1, 2-4, 2-8", back: [第1節の $(1 + x)^r$ の近似、第4節のテイラー展開、第8節の小角近似])[
  #plan[
    まず、角 $theta$ を使って、反射した光が軸と交わる点を正確に求めます。平行な線と反射の法則から、二等辺三角形が見つかります。

    次に、$cos theta$ を $y$ で書いて展開します。0次の項が焦点の位置で、その次に残る2次の項が、焦点からのずれです。ずれに光の傾きをかければ、面の上での広がりになります。
  ]
  #solve[
    #strong[(1)]　直線 OP について、入ってくる光と反対側に、同じ角だけ傾けた線を引くと、反射した光になります（図2）。

    #zu([2], fig-reflect, [反射した光（赤）の作図。P での2つの $theta$ が等しくなるように引く。光は Q で軸と交わり、F を通る面では、軸から $w$ だけ離れる。$theta$ は、見やすいように大きくかいてある。])

    入ってくる光は軸に平行なので、入ってくる光と OP のなす角は、OP と軸のなす角 $theta$ に等しくなります（平行線の錯角）。反射の法則から、$angle"OPQ"$ も $theta$ です。三角形 OPQ は、O と P での角がどちらも $theta$ なので、$"OQ" = "PQ"$ の二等辺三角形です。

    Q から OP に垂線を下ろすと、OP の中点に当たります。O からその中点までの長さは $R \/ 2$ で、これが $"OQ" cos theta$ に等しくなります。
    $ "OQ" cos theta = R / 2 quad "つまり" quad "OQ" = R / (2 cos theta) $
    #kotae[作図は図2。三角形 OPQ が、底辺 $R$、底角 $theta$ の二等辺三角形になるから。]

    #strong[(2)]　P は軸から $y$ だけ離れているので、$sin theta = y \/ R$ です。$cos theta = sqrt(1 - sin^2 theta)$ なので
    $ 1 / (cos theta) = (1 - y^2 / R^2)^(-1 \/ 2) approx 1 + y^2 / (2 R^2) $
    です（$(1 + x)^r approx 1 + r x$ で、$x = -y^2 \/ R^2$、$r = -1 \/ 2$ としました）。MQ は、$"OM" = R$ から OQ を引いたものです。
    $ "MQ" = R - R / (2 cos theta) approx R - R / 2 (1 + y^2 / (2 R^2)) = R / 2 - y^2 / (4 R) $

    $y$ が0に近い光は、M から $R \/ 2$ のところで軸と交わります。ここが焦点 F です。2次の項が負なので、軸から離れた光ほど、F より鏡に近いところで軸と交わります。光は1点には集まりません。
    #kotae[$"MQ" approx R \/ 2 - y^2 \/ (4 R)$。$"MF" = R \/ 2$ で、Q は F より鏡に近い側にある。]

    #strong[(3)]　(2) から、$"FQ" approx y^2 \/ (4 R)$ です。光は Q で軸を横切ったあと、FQ だけ進んで F を通る面に着きます。反射した光と軸のなす角は、三角形 OPQ の外角なので、$theta + theta = 2 theta$ です。したがって
    $ w = "FQ" tan 2 theta approx y^2 / (4 R) dot (2 y) / R = y^3 / (2 R^2) $
    となります。ここで、小角近似 $tan 2 theta approx 2 theta$ と $theta approx sin theta = y \/ R$ を使いました。

    数を入れます。$y^2 = 0.010 space "m"^2$、$y^3 = 1.0 times 10^(-3) space "m"^3$ なので
    $ "FQ" approx 0.010 / (4 times 2.0) = 1.25 times 10^(-3) "m", quad w approx (1.0 times 10^(-3)) / (2 times 2.0^2) = 1.25 times 10^(-4) "m" $
    です。1点に見えるはずの光が、半径 0.1 mm ほどの円に広がります。
    #kotae[$w approx y^3 \/ (2 R^2)$。$"FQ" approx 1.25$~mm、$w approx 0.125$~mm。]

    #strong[(4)]　$w$ は $y$ とともに大きくなるので、円の半径は $y = a$ の光で決まります。$w = a^3 \/ (2 R^2)$ を $a$ について解くと
    $ a^3 = 2 R^2 w = 2 times 4.0 times 8.0 times 10^(-6) = 64 times 10^(-6) space "m"^3 $
    で、$a = 4.0 times 10^(-2)$~m、つまり 4.0 cm です。

    $a$ を半分にすると、$w$ は $a^3$ に比例するので $1 \/ 8$ 倍です。鏡に当たる光の量は、半径 $a$ の円の面積 $pi a^2$ に比例するので $1 \/ 4$ 倍です。得をするのは像の鋭さで、ぼけが $1 \/ 8$ に減ります。損をするのは集まる光で、$1 \/ 4$ に減ります。暗い星を見るときのように、光をたくさん集めたい場面では、$a$ をどこまでも小さくすればよいわけではありません。
    #kotae[$a = 4.0$~cm。$w$ は $1 \/ 8$ 倍、光の量は $1 \/ 4$ 倍。ぼけは減るが、集まる光も減る。]
  ]
  #verify(
    unit: [$y^2 \/ (4 R)$ は m² を m で割って m、$y^3 \/ (2 R^2)$ は m³ を m² で割って m です。どちらも長さになっています。],
    limit: [$y -> 0$ では、FQ も $w$ も0に近づき、光は F に集まります。凹面鏡の焦点が、鏡から半径の半分のところにあるという、高校の物理の結果に戻ります。],
    number: [$y = 0.10$~m、$R = 2.0$~m では $sin theta = 0.05$ です。$"OQ" = R \/ (2 cos theta)$ を近似せずに計算すると、$"FQ" = 1.252$~mm、$w = "FQ" tan 2 theta = 0.126$~mm で、展開から出した 1.25 mm、0.125 mm とよく合います。],
  )
  #pitfall[
    - (2) で、$cos theta approx 1$ と1次までで止める誤りです。$"MQ" = R \/ 2$ となり、どの光も F に集まることになって、(3) の $w$ が0になってしまいます。$cos theta$ には1次の項がないので、違いを見るには2次の項が必要です。
    - (3) で、反射した光と軸のなす角を $theta$ とする誤りです。$w$ が $y^3 \/ (4 R^2)$ と半分になり、(4) の $a$ は約 5.0 cm になります。図2で、入ってくる光（軸に平行）から反射した光までの角が、$theta$ の2つ分であることを見て気づけます。
    - (4) で、光の量も $a^3$ に比例すると考える誤りです。光を受けるのは鏡の面なので、面積 $a^2$ に比例します。
  ]
  #further[
    平行な光を1点に集めるのは、放物線を軸のまわりに回した形の鏡です。放物線 $x = y^2 \/ (2 R)$ と円の違いは $y$ の4次の項 $y^4 \/ (8 R^3)$ からで、$y = 0.10$~m、$R = 2.0$~m では約 1.6 μm しかありません。それでも、光の道すじには、目に見える違いが出ます。いっぽう、$a$ を小さくしすぎると、こんどは光の波の性質によるぼけが大きくなります。こちらは第24巻第5節「回折」で扱います。
  ]
]
