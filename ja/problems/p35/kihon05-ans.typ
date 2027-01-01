#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：S(E) のグラフ。横 1 cm が 50 kJ、縦 1 cm が 0.5 kJ/K
#let fig-k05 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1 / 50
  let sy = 2.0
  let S(e) = if e <= 100 { calc.ln((100 + e) / 100) } else if e <= 200 { 0.693147 + (e - 100) / 200 } else { 1.193147 + 2 * calc.ln((100 + e / 2) / 200) }
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.25, 0), (8.6, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.25), (0, 4.6), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((8.66, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$E$（kJ）])
  content((0, 4.65), anchor: "south", lab(size: 8pt, fill: c.sub)[$S$（kJ/K）])
  for e in (50, 100, 200, 400) {
    line((e * sx, 0), (e * sx, S(e) * sy), stroke: (paint: c.line, thickness: 0.6pt, dash: "dotted"))
    line((e * sx, -0.06), (e * sx, 0.06), stroke: st)
    content((e * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[#e])
  }
  for (v, t) in ((0.5, [0.5]), (1.0, [1.0]), (1.5, [1.5]), (2.0, [2.0])) {
    line((-0.06, v * sy), (0.06, v * sy), stroke: st)
    content((-0.12, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub, t))
  }
  curve(e => (e * sx, S(e) * sy), 0, 100, stroke: 1.4pt + c.blue)
  line((100 * sx, S(100) * sy), (200 * sx, S(200) * sy), stroke: 2.2pt + c.orange)
  curve(e => (e * sx, S(e) * sy), 200, 400, stroke: 1.4pt + c.red)
  for (e, t) in ((50, [0.405]), (100, [0.693]), (200, [1.193]), (400, [2.00])) {
    circle((e * sx, S(e) * sy), radius: 0.06, fill: c.ink, stroke: none)
    content((e * sx - 0.08, S(e) * sy + 0.07), anchor: "south-east", lab(size: 8pt, t))
  }
  content((1.25, 0.32), anchor: "north-west", lab(size: 8.5pt, fill: c.blue)[固体])
  content((3.15, 1.62), anchor: "north-west", lab(size: 8.5pt, fill: c.orange)[融けている途中（200 K）])
  content((6.1, 3.15), anchor: "north-west", lab(size: 8.5pt, fill: c.red)[液体])
})

// 図2：(3) と (4) の線分。固体の部分の曲がりを大げさに描いた模式図。横 1 cm が 25 kJ
#let fig-k05b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let X(e) = (e - 40) / 22
  let Y(e) = 2.3 + 0.38 * (X(e) - X(100)) - if e < 100 { 0.16 * calc.pow(X(100) - X(e), 2) } else { 0 }
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.2, 0), (7.7, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.2), (0, 4.0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((7.76, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$E$])
  content((0, 4.05), anchor: "south", lab(size: 8pt, fill: c.sub)[$S$])
  for e in (50, 100, 120, 150, 180) {
    line((X(e), 0), (X(e), Y(e)), stroke: (paint: c.line, thickness: 0.6pt, dash: "dotted"))
    content((X(e), -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[#e])
  }
  curve(e => (X(e), Y(e)), 44, 100, stroke: 1.4pt + c.blue)
  line((X(100), Y(100)), (X(196), Y(196)), stroke: 2.2pt + c.orange)
  // (4) の線分
  let a = (X(50), Y(50))
  let b = (X(150), Y(150))
  line(a, b, stroke: (paint: c.ink, thickness: 1pt, dash: "dashed"))
  let m = ((a.at(0) + b.at(0)) / 2, (a.at(1) + b.at(1)) / 2)
  for p in (a, b) { circle(p, radius: 0.07, fill: c.ink, stroke: none) }
  circle(m, radius: 0.07, fill: white, stroke: 1pt + c.ink)
  circle((X(100), Y(100)), radius: 0.07, fill: c.green, stroke: none)
  arr((m.at(0), m.at(1) + 0.09), (m.at(0), Y(100) - 0.09), color: c.green, w: 1.2pt, s: 0.4)
  content((m.at(0) - 0.05, Y(100) + 0.12), anchor: "south-east", lab(size: 8.5pt, fill: c.green)[終わり])
  content((m.at(0) + 0.12, m.at(1) - 0.1), anchor: "north-west", lab(size: 8.5pt)[中点（はじめの平均）])
  // (3) の2点
  for e in (120, 180) { circle((X(e), Y(e)), radius: 0.07, fill: c.red, stroke: none) }
  content((X(150) - 0.15, Y(150) + 0.42), anchor: "south-east", lab(size: 8.5pt, fill: c.red)[(3) の線分は、グラフに重なる])
})

#solution([5], level: "kihon", title: [$S$ と $E$ のグラフの、まっすぐなところ], aim: [$S$-$E$ グラフの傾きから温度を読み、2つの物を触れ合わせた終わりを、線分とグラフの上下で決めること。], fuda: "35-5, 33-7", back: [第5節の $1 \/ T = partial S \/ partial E$ と全体のエントロピーが最大になる条件、第33巻の潜熱])[
  #plan[温度は、グラフの傾きの逆数です。まっすぐなところでは傾きが一定なので、エネルギーを入れても温度が変わりません。触れ合わせる問題では、エネルギーが移るごとに $S$ の合計が増えるかどうかを、2つの傾きの差で調べます。]
  #solve[
    #strong[(1)]　式に入れると、$S(0) = ln 1 = 0$、$S(50) = ln 1.5 = 0.405$、$S(100) = ln 2 = 0.693$、$S(200) = 0.693 + 0.5 = 1.193$、$S(400) = 1.193 + 2 ln 1.5 approx 2.00$ です。単位は kJ/K で、グラフは図1のようになります。

    温度は $1 \/ T = upright(d) S \/ upright(d) E$ から求めます。3つの部分で、それぞれ微分します。
    $ 0 <= E <= 100 : & quad (dif S) / (dif E) = 1 / (100 + E), quad & T &= 100 + E \
      100 <= E <= 200 : & quad (dif S) / (dif E) = 1 / 200, quad & T &= 200 \
      200 <= E <= 400 : & quad (dif S) / (dif E) = 2 times (1 \/ 2) / (100 + E \/ 2), quad & T &= 100 + E / 2 $
    $E$ が kJ、$S$ が kJ/K なので、$T$ は K で出ます。
    #kotae[$S = 0, 0.405, 0.693, 1.193, 2.00$~kJ/K。グラフは図1。\ $E = 0, 50, 150, 400$ で、温度は 100 K、150 K、200 K、300 K。]

    #strong[(2)]　エネルギーを入れても、温度が 200 K のまま変わりません。固体が 200 K で融けているところです。融けきるまでに入る熱、つまり潜熱は、$200 - 100 = 100$~kJ です。そのあいだに $S$ は $1.193 - 0.693 = 0.500$~kJ/K 増えます。これは、入る熱100を温度200で割った値に等しく、「熱を温度で割ったものがエントロピーの増加」という関係のとおりです。
    #kotae[200 K で融けている。入る熱 100 kJ、エントロピーの増加 0.500 kJ/K、温度 200 K は、$0.500 = 100 \/ 200$ の関係。]
    #zu([1], fig-k05, [$S(E)$ のグラフ。融けている途中（橙）は、傾き $1 \/ 200$ のまっすぐな線になる。])

    #strong[(3)]　$E = 120$ も $E = 180$ も、まっすぐなところにあります。$E = 180$ のほうから $q$ だけエネルギーが移ると、片方の $S$ は $q \/ 200$ 増え、もう片方は $q \/ 200$ 減ります。2つともまっすぐなところにあるあいだは、合計は変わりません。

    $S$ の合計は $0.793 + 1.093 = 1.886$~kJ/K のままで、どちらへ移っても、増えも減りもしません。どちらの温度も 200 K で、はじめからつり合っているからです。エネルギーの多いほうから少ないほうへ流れる、ということは起こりません。なお、片方が全部固体、もう片方が全部液体になるところまで移ると、その先では合計が減ります。
    #kotae[2つともまっすぐなところにあるあいだは、$S$ の合計は変わらない。\ どちらも 200 K でつり合っていて、決まった向きの流れはない。]

    #strong[(4)]　$E = 50$ のほうを甲、$E = 150$ のほうを乙とします。甲は 150 K の固体、乙は 200 K で半分だけ融けています。温度の高い乙から甲へ、エネルギーが移ります。甲のエネルギーを $E_"甲"$ とすると、合計が200なので、乙は $200 - E_"甲"$ です。

    $E_"甲"$ が100より小さいあいだ、甲は固体で $T = 100 + E_"甲"$、乙はまだ融けている途中で 200 K です。$S$ の合計の増え方は
    $ (dif) / (dif E_"甲") (S_"甲" + S_"乙") = 1 / (100 + E_"甲") - 1 / 200 $
    で、$E_"甲" < 100$ では正です。$E_"甲" = 100$ で、ちょうど0になります。

    このとき乙のエネルギーも100です。これは、融けていた分が全部かたまって、200 K の固体になったところです。もしさらに移ると、乙が 200 K より冷たい固体になり、増え方は負に変わります。だから、ここで止まります。$S$ の増加は次のとおりです。
    $ Delta S = 2 times 0.693 - (0.405 + 0.943) = 1.386 - 1.348 = 0.038 $
    #kotae[どちらも $E = 100$~kJ、200 K の固体。$S$ の合計は 0.038 kJ/K 増える。]

    #strong[(5)]　エネルギーの合計が決まっているので、2つのエネルギーの平均も変わりません。2つの $S$ の平均は、2点を結ぶ線分の中点の高さです。同じ平均エネルギーのまま、2つが同じ状態になれば、$S$ の平均は、その真上か真下のグラフの高さになります。

    (4) では、固体の部分のグラフが上にふくらんでいるので、線分はグラフより下を通ります（図2）。中点からグラフまで上がる余地があり、その高さの2倍が $Delta S$ です。(3) では、2点がまっすぐな部分の上にあるので、線分がグラフに重なります。上がる余地がないので、何も起こりません。
    #zu([2], fig-k05b, [2点を結ぶ線分とグラフ。固体の部分（青）の曲がりは、見やすいように大げさに描いた。])
    #kotae[(4) は線分がグラフより下を通り、中点の真上のグラフまで $S$ が増える。\ (3) は線分がグラフに重なり、$S$ が増える余地がない。]
  ]
  #verify(
    number: [(4) を熱の収支で確かめます。甲は 150 K から 200 K まで温まるのに 50 kJ を受け取りました。乙は、融けていた半分がかたまるときに、潜熱の半分の 50 kJ を出しました。ちょうど合っています。],
    limit: [(4) で、甲のはじめのエネルギーを100に近づけると、2点とも 200 K になり、線分がまっすぐな部分に重なります。$Delta S$ は0に近づきます。],
  )
  #pitfall[
    #slip([温度を、傾きの逆数ではなく $E \/ S$ とする], [温度を決めるのは、エネルギーを少し増やしたときの $S$ の増え方です。原点からの割り算ではありません。], [$E = 150$ では $150 \/ 0.943 approx 159$~K になります。融けているあいだ温度が一定にならないので、おかしいとわかります。])
    #slip([(4) の終わりを、温度の平均の 175 K とする], [乙は、かたまりきるまで、温度を下げずにエネルギーを出します。], [175 K の固体は $E = 75$ なので、2つの合計が 150 kJ になり、はじめの 200 kJ と合いません。])
    #slip([(3) で、エネルギーの多い $E = 180$ から $E = 120$ へ熱が流れるとする], [流れの向きを決めるのは、エネルギーの量ではなく、傾き（温度）です。], [$S$ の合計を計算すると、移す前と後で同じ 1.886 kJ/K です。])
  ]
  #further[もしグラフに下へへこんだ部分があれば、そこでは線分がグラフより上を通ります。すると、2つが同じ状態でいるより、違う状態に分かれたほうが $S$ の合計が大きくなり、物は自分から2つの相に分かれます。分かれたあとの $S$ は、へこみの両側をつなぐまっすぐな線になります。まっすぐな部分が現れるしくみは、第37巻第8節「1次転移と2次転移」につながります。]
]
