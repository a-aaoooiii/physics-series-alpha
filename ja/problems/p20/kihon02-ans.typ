#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：磁束（上）と起電力（下）。半径 3.0 cm の輪の中心の 8.0 cm 上で放した磁石（双極子）が自由落下するときの式から描く。
// z = 0.080 − 4.9 t²、Φ/Φ最大 = (1 + (z/0.030)²)^(−3/2)、ℰ = −100 dΦ/dt（Φ最大 = 3.0e-5 Wb）。t0 = 0.1278 s
#let k02-z(t) = 0.080 - 4.9 * t * t
#let k02-phi(t) = calc.pow(1 + calc.pow(k02-z(t) / 0.030, 2), -1.5)
#let k02-emf(t) = {
  let u = k02-z(t) / 0.030
  // dΦ/dt = Φ最大 · (−3u)(1+u²)^(−5/2) · (dz/dt)/0.030、dz/dt = −9.8 t
  -100 * 3.0e-5 * (-3 * u) * calc.pow(1 + u * u, -2.5) * (-9.8 * t) / 0.030
}
#let fig-k02a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.032 // 1 ms を 0.032 cm
  let T0 = 127.8
  let oy = 3.5 // 上のグラフの原点の高さ
  let st = (paint: c.sub, thickness: 0.5pt)
  // t0 の縦の線
  line((T0 * sx, -1.75), (T0 * sx, oy + 2.0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  // 上：磁束
  line((-0.2, oy), (240 * sx + 0.4, oy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, oy - 0.2), (0, oy + 2.1), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, oy + 2.16), anchor: "south", lab(size: 8pt, fill: c.sub)[$Phi$])
  content((240 * sx + 0.46, oy), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$])
  line((0, oy + 1.7), (T0 * sx, oy + 1.7), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  content((-0.12, oy + 1.7), anchor: "east", lab(size: 8pt)[$Phi_"最大"$])
  curve(t => (t * sx, oy + 1.7 * k02-phi(t / 1000)), 0, 240, n: 160, stroke: (paint: c.green, thickness: 1.2pt))
  // 下：起電力。0.10 V を 1.3 cm
  let sy = 13.0
  line(..range(0, 129).map(i => (T0 * i / 128 * sx, sy * k02-emf(T0 * i / 128 / 1000))), close: true, fill: c.blue-l, stroke: none)
  line(..range(0, 129).map(i => ((T0 + (240 - T0) * i / 128) * sx, sy * k02-emf((T0 + (240 - T0) * i / 128) / 1000))), (240 * sx, 0), close: true, fill: c.orange-l, stroke: none)
  line((-0.2, 0), (240 * sx + 0.4, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.7), (0, 1.8), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 1.86), anchor: "south", lab(size: 8pt, fill: c.sub)[$cal(E)$])
  content((240 * sx + 0.46, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$])
  curve(t => (t * sx, sy * k02-emf(t / 1000)), 0, 240, n: 200, stroke: (paint: c.blue, thickness: 1.2pt))
  content((T0 * sx + 0.08, -0.1), anchor: "north-west", lab(size: 8pt)[$t_0$])
  content((1.9, -1.0), anchor: "east", lab(size: 8pt, fill: c.blue)[1つめの山])
  content((5.95, 1.1), anchor: "west", lab(size: 8pt, fill: c.orange)[2つめの山（細くて高い）])
  content((T0 * sx - 0.52, -0.48), lab(size: 8pt, fill: c.blue)[面積])
  content((T0 * sx + 0.7, 0.42), lab(size: 8pt, fill: c.orange)[面積])
})

#solution([2], level: "kihon", title: [磁石が輪をくぐるときの、2つの山], aim: [起電力のグラフを、磁束のグラフの傾きとして描くこと。逆に、起電力のグラフの面積から、磁束の変化を読み取ること。], fuda: "20-2", back: [第2節のファラデーの法則、何回も巻いたコイルの起電力、流れた電荷の求め方])[
  #plan[100回巻きの輪の起電力は $cal(E) = -100 thin upright(d) Phi \/ upright(d) t$ なので、$cal(E)$ のグラフは、$Phi$ のグラフの傾きを、符号を変えて100倍したものです。まず $Phi$ のグラフ（1つの山）を考え、傾きを読んで $cal(E)$ を描きます。(2) は、逆に $cal(E)$ を時刻で積分して $Phi$ の変化に戻します。(3) では、磁石の速さが変わることに注目します。]
  #solve[
    #strong[(1)]　N 極を下にした小さな磁石の磁場は、N 極から下へ出て、まわりを通り、上から S 極へ入ります。磁石が輪から離れているとき、輪の内側は軸の近くなので、磁石が上にあっても下にあっても、磁場は下向きです。

    磁石が輪に近いときは、磁石のまわりを上向きに戻る磁場の一部も、輪の内側を通ります。それでも、残りは輪の外側を通って戻るので、差し引きすると、輪には下向きの磁束が残ります。だから、$Phi$ はいつも正です。

    $Phi$ は、磁石が近づくと増え、遠ざかると減ります。中心の上と下で同じ距離なら $Phi$ は等しいので、頂上は、中心を通る $t_0$ に来ます。グラフは1つの山です（図2の上）。

    $cal(E) = -100 thin upright(d) Phi \/ upright(d) t$ から、符号は次のように決まります。
    - $t_0$ の前：$Phi$ が増えるので $upright(d) Phi \/ upright(d) t > 0$ で、$cal(E) < 0$ です。
    - $t_0$：$Phi$ が最大で、グラフの傾きが0なので、$cal(E) = 0$ です。
    - $t_0$ の後：$Phi$ が減るので $upright(d) Phi \/ upright(d) t < 0$ で、$cal(E) > 0$ です。
    #kotae[グラフは図2。$t_0$ で $cal(E) = 0$（$Phi$ の傾きが0）。前は負、後は正。]

    #zu([2], fig-k02a, [磁束 $Phi$（上、緑）と起電力 $cal(E)$（下、青）。$Phi$ が最大になる時刻 $t_0$ に、$cal(E)$ は0を通って符号を変える。2つの山の面積（青の地と橙の地）は等しい。])

    #strong[(2)]　1つめの山の面積は、$Phi$ が0から最大値 $Phi_"最大"$ まで増えるあいだの、$cal(E)$ の大きさの積分です。このあいだ $cal(E)$ の大きさは $100 thin upright(d) Phi \/ upright(d) t$ なので
    $ integral_(0)^(t_0) abs(cal(E)) dif t = 100 integral_(0)^(t_0) (dif Phi) / (dif t) dif t = 100 Phi_"最大" $
    です。2つめの山では、$Phi$ が $Phi_"最大"$ から0まで減るので、同じ計算で、面積はやはり $100 Phi_"最大"$ です。どちらの面積も、途中の速さによらず、磁束の変化だけで決まります。

    1つめの山を三角形とみなすと、60 ms は 0.060 s なので、面積は次のとおりです。
    $ 1 / 2 times 0.060 times 0.10 = 3.0 times 10^(-3) "V" dot "s" $
    これが $100 Phi_"最大"$ に等しいので、100で割ると $Phi_"最大"$ が出ます（V·s は Wb と同じ単位です）。
    $ Phi_"最大" = (3.0 times 10^(-3)) / 100 = 3.0 times 10^(-5) "Wb" $
    2つめの山の高さを $h$ とすると、面積が等しいことから、$h$ が決まります。
    $ 1 / 2 times 0.050 times h = 3.0 times 10^(-3) quad "より" quad h = 0.12 "V" $
    #kotae[どちらの面積も $100 Phi_"最大"$ だから等しい。$Phi_"最大" = 3.0 times 10^(-5)$~Wb。\ 2つめの高さは 0.12 V。]

    #strong[(3)]　$Phi$ の値は、磁石の位置だけで決まります。中心の上と下で同じ距離なら $Phi$ も同じなので、磁石が近づくときに磁束が変わる道のりと、遠ざかるときに変わる道のりは、同じ長さです。ところが、磁石は落ちながら速くなるので、後のほうが、同じ道のりを短い時間で通ります。だから、2つめの山は幅がせまくなります。面積は同じなので、その分だけ高くなります。

    もっと高いところから落とすと、輪を通る速さが大きくなります。$Phi_"最大"$ は、磁石と輪だけで決まり、速さによらないので、山の面積は変わりません。同じ磁束の変化が短い時間に起こるので、2つの山はどちらも幅がせまく、高くなります。
    #kotae[磁石がだんだん速くなり、後のほうが短い時間で同じ磁束の変化が起こるから。\ 高いところから落とすと、面積は同じで、高さは増える。]
  ]
  #verify(
    unit: [V·s を巻き数（単位のない数）で割ると、V·s、つまり Wb です。磁束の単位と合っています。],
    number: [$Phi_"最大"$ を、輪の面積 $3.14 times 0.030^2 approx 2.8 times 10^(-3) space "m"^2$ で割ると、輪の中の磁場の平均は約 0.011 T です。小さな磁石の近くの磁場として、もっともらしい大きさです。また、8 cm 落ちた磁石の速さは $sqrt(2 times 9.8 times 0.080) approx 1.3$~m/s です。その 60 ms 前の速さは、これより $9.8 times 0.060 approx 0.6$~m/s だけ小さいので、平均は約 1.0 m/s で、1つめの山のあいだに落ちるのは 6 cm ほどです。これは輪の直径 6.0 cm と同じくらいで、山の幅ももっともらしい値です。],
  )
  #pitfall[
    - $Phi$ が最大のときに、$cal(E)$ も最大になると考える→起電力を決めるのは、磁束の大きさではなく、変わる割合です。→$t_0$ の前後で $Phi$ は増える側から減る側に変わるので、$cal(E)$ は $t_0$ で符号を変えるはずです。最大のままでは符号を変えられないことで気づけます。
    - (2) で、巻き数100で割るのを忘れる→$Phi_"最大" = 3.0 times 10^(-3)$~Wb になります。→2つめの高さは、面積だけで決まるので 0.12 V のままで、そこでは気づけません。輪の面積で割ると、磁場の平均が約 1.1 T と、小さな磁石にしては強すぎることで気づけます。
    - 三角形の面積を、底辺×高さとする→$Phi_"最大"$ が2倍の $6.0 times 10^(-5)$~Wb になります。→2つめの高さは 0.12 V のままなので、答えの数だけからは気づけません。面積を書いたところで、$1 \/ 2$ があるかを見直します。
  ]
  #further[起電力は、磁石の位置で決まる量 $upright(d) Phi \/ upright(d) z$ と、磁石の速さの積です。だから、2つの山の高さの比 $0.12 \/ 0.10 = 1.2$ は、およそ、2つの山の頂上での磁石の速さの比です。輪に抵抗をつないで電流を流すと、磁石は妨げる向きの力を受け、落ち方もグラフの形も変わります。]
]
