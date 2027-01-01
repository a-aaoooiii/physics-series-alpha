#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題1.1(1) は、棒でつないだ2つのおもりの自由度を数え、座標を選ぶ。ここは、自由度が1とわかったあとで、「座標にできる量」と「できない量」を、位置（1対1でない）と速度（腕が回っていてもピストンが止まる）の両方から見分ける。

// 図1：クランク（腕 OQ）と棒 QP、x 軸の上だけを動くピストン P。1 cm を 0.55 cm で描く（a = 3 cm、b = 5 cm）
#let fig-k01 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let k = 0.5
  let a = 3 * k
  let b = 5 * k
  let th = 52deg
  let q = (a * calc.cos(th), a * calc.sin(th))
  let x = q.at(0) + calc.sqrt(b * b - q.at(1) * q.at(1))
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-a - 0.4, 0), (8 * k + 1.5, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((8 * k + 1.55, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  circle((0, 0), radius: a, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  // ピストンの通り道（上下の壁）
  line((1.6 * k + 0.45, 0.42), (8 * k + 0.9, 0.42), stroke: (paint: c.sub, thickness: 1.1pt))
  line((1.6 * k + 0.45, -0.42), (8 * k + 0.9, -0.42), stroke: (paint: c.sub, thickness: 1.1pt))
  rect((x - 0.36, -0.36), (x + 0.36, 0.36), fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.8pt))
  line((0, 0), q, stroke: (paint: c.blue, thickness: 1.8pt))
  line(q, (x, 0), stroke: (paint: c.sub.darken(30%), thickness: 1.3pt))
  arc((0, 0), start: 0deg, stop: th, radius: 0.5, anchor: "origin", stroke: (paint: c.orange, thickness: 0.8pt))
  content((0.56, 0.26), anchor: "west", lab(size: 8.5pt, fill: c.orange)[$theta$])
  circle((0, 0), radius: 0.07, fill: c.ink, stroke: none)
  circle(q, radius: 0.08, fill: c.blue, stroke: none)
  circle((x, 0), radius: 0.07, fill: c.orange, stroke: none)
  content((-0.08, -0.08), anchor: "north-east", lab[O])
  content((q.at(0), q.at(1) + 0.12), anchor: "south", lab(fill: c.blue)[Q])
  content((x, -0.52), anchor: "north", lab(fill: c.orange)[P（質量 $m$）])
  content((q.at(0) * 0.5 - 0.1, q.at(1) * 0.5 + 0.06), anchor: "south-east", lab(fill: c.blue)[$a$])
  content(((q.at(0) + x) * 0.5 + 0.06, q.at(1) * 0.5 + 0.08), anchor: "south-west", lab[$b$])
})

#problem([1], level: "kihon", title: [クランクとピストン：どの量なら座標になれるか], fuda: "12-1", time: [20分], types: ([説明],))[
  図1のように、長さ $a$ の腕（クランク）が、原点 O のまわりを回ります。腕の先の点 Q と、$x$ 軸の上だけを動くピストン P（質量 $m$）を、長さ $b$ の棒でつなぎます。$b > a$ で、P はいつも $x > 0$ の側にあります。腕と棒は軽く（質量を無視でき）、1つの平面の中を動きます。P の大きさは考えません。

  #zu([1], fig-k01, [腕 OQ が回ると、棒 QP でつながれたピストン P が、$x$ 軸の上を行き来する。])

  腕が $x$ 軸の正の向きとなす角を $theta$（反時計回りが正）、P の $x$ 座標を $x$ とします。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　Q の座標 $(x_upright(Q), y_upright(Q))$ と P の座標 $(x_upright(P), y_upright(P))$ が満たす拘束の条件を書き、自由度を求めなさい。また、$x$ を $theta$ で表し、$a = 3.0$~cm、$b = 5.0$~cm のとき、$theta = 0$、$90 degree$、$180 degree$ での $x$ を求めなさい。],
    [(2)　$dot(x)$ を $theta$ と $dot(theta)$ で表し、P の運動エネルギー $T$ を書きなさい。また、$theta = 90 degree$ では、$b$ の長さによらず $dot(x) = -a dot(theta)$ になります。このことを、式からと、「棒の長さは変わらないので、Q と P の速度の、棒に沿った成分は等しい」ことからの、2通りで説明しなさい。],
    [(3)　腕が1回転するあいだを扱うとき、$x$ はこの系の一般化座標になれません。その理由を、位置（1つの $x$ に、腕の向きがいくつあるか）と、速度（$theta = 0$、$180 degree$ での $dot(x)$）の両方から説明しなさい。$theta$ をどんな範囲に限れば、$x$ を一般化座標にできますか。],
  )
]
