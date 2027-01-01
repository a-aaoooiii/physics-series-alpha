#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：U(z)（z は nm、U は eV）。E0 = 0 は −0.36/z、E0 = 1.0 eV/nm は −0.36/z − z。山は (0.60, −1.2)
#let fig-u = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (2.6, 1.0)
  let st = (paint: c.sub, thickness: 0.5pt)
  rect((-0.9, -4.0 * sy), (0, 0.35), fill: luma(230), stroke: none)
  content((-0.45, -3.6 * sy), anchor: "center", lab(size: 8pt)[金属])
  line((0, 0), (3.15 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -4.0 * sy), (0, 0.45), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.15 * sx + 0.05, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$（nm）])
  content((0, 0.5), anchor: "south", lab(size: 8pt, fill: c.sub)[$U$（eV）])
  for k in (1, 2, 3) {
    line((k * sx, -0.05), (k * sx, 0.05), stroke: st)
    content((k * sx, 0.1), anchor: "south", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  for k in (-1, -2, -3) {
    line((-0.05, k * sy), (0.05, k * sy), stroke: st)
    content((-0.1, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  curve(z => (z * sx, -0.36 / z * sy), 0.093, 3.0, n: 140, stroke: (paint: c.blue, thickness: 1.1pt, dash: "dashed"))
  curve(z => (z * sx, -z * sy), 0, 3.0, n: 10, stroke: (paint: c.orange, thickness: 0.8pt, dash: "dotted"))
  curve(z => (z * sx, (-0.36 / z - z) * sy), 0.0955, 3.0, n: 160, stroke: (paint: c.ink, thickness: 1.5pt))
  circle((0.6 * sx, -1.2 * sy), radius: 0.06, fill: c.red, stroke: none)
  line((0.6 * sx, 0), (0.6 * sx, -1.2 * sy), (1.2 * sx, -1.2 * sy), stroke: (paint: c.red, thickness: 0.6pt, dash: "dotted"))
  line((1.12 * sx, -0.02), (1.12 * sx, -1.18 * sy), stroke: (paint: c.red, thickness: 0.8pt), mark: (start: "stealth", end: "stealth", fill: c.red, scale: 0.35))
  content((1.12 * sx + 0.08, -0.75 * sy), anchor: "west", lab(fill: c.red)[$Delta W$])
  content((0.6 * sx, 0.1), anchor: "south", lab(fill: c.red)[$z_1$])
  content((2.55 * sx, -0.24 * sy), anchor: "north", lab(size: 8pt, fill: c.blue)[$E_0 = 0$])
  content((1.72 * sx, -1.35 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$-e E_0 z$])
  content((1.55 * sx, -2.35 * sy), anchor: "east", lab(size: 8pt)[$E_0 > 0$])
})

#solution([6], level: "hyojun", title: [強い電場は、金属の壁を下げる], aim: [像から受ける力をポテンシャルエネルギーに直し、外からの電場の分と足してエネルギー図を読むこと。使った近似を信じてよい範囲を、数値から判断すること。], fuda: "18-5, 1-10", back: [第5節の接地した平面の像と点電荷にはたらく力、第1巻第10節のポテンシャルエネルギーとエネルギー図])[
  #plan[
    電子には、金属の表面に現れた電荷（像で表せます）の力と、外からの電場の力がはたらきます。それぞれの力を積分して、ポテンシャルエネルギーに直し、足します。

    金属に近いところでは $1 \/ z$ の項が、遠いところでは $z$ の項が勝つので、あいだに山ができます。山では $U$ の傾きが0です。(3)・(4) の計算は、eV と nm の単位のまま進めると、短くなります。
  ]
  #solve[
    #strong[(1)]　金属の平面に対して、電子の像は、表面から距離 $z$ だけ内側の点の $+e$ です。電子と像の距離は $2 z$ なので、電子は、金属へ向かう向き（$-z$ の向き）に
    $ e^2 / (4 pi epsilon_0 (2 z)^2) = e^2 / (16 pi epsilon_0 z^2) $
    の力を受けます。外からの電場の力は、$+z$ の向きに $e E_0$ です。一様な電場は、平らな金属の表面に垂直なので、表面を等ポテンシャルに保ったまま重ねられます。

    ポテンシャルエネルギーは、力にさからってする仕事です。表面の電荷の分は、無限遠から $z$ まで積分して
    $ -integral_infinity^z (-e^2 / (16 pi epsilon_0 z'^2)) dif z' = e^2 / (16 pi epsilon_0) [-1 / z']_infinity^z = -e^2 / (16 pi epsilon_0 z) $
    です。外からの電場の分は、金属の表面（$z = 0$）を0として測ります。電子が $z$ まで進むあいだに、一定の力 $e E_0$ は $e E_0 z$ の仕事をします。$U$ はその分だけ下がるので、$-e E_0 z$ です。足すと、問題文の式になります。

    像の電荷 $+e$ は、電子の場所に、ポテンシャル $e \/ (4 pi epsilon_0 times 2 z)$ をつくります。電子の電荷をかけると $-e^2 \/ (8 pi epsilon_0 z)$ で、1つ目の項はこの半分です。場をつくる相手（像、つまり金属の表面の電荷）が、電子といっしょに変わるからです。電子を遠くから運んでくるあいだ、像も遠くから近づいてきます。はじめから今の場所に像があったときより、途中の力は弱く、仕事は半分で済みます。

    外からの電場をつくる電荷は遠くにあって、電子を動かしても変わりません。相手が止まっていて変わらない外の場なので、2つ目の項には $1 \/ 2$ がつきません。
    #kotae[2つの力を積分して足すと、問題文の式になる。1つ目の項が半分なのは、像が電子といっしょに動くから。]

    #strong[(2)]　グラフは図2のとおりです。$E_0 = 0$ では、$U$ は $z$ とともに増えて、0に近づきます。$E_0 > 0$ では、遠くで $-e E_0 z$ の直線に沿って下がるので、あいだに山ができます。

    山の頂上では傾きが0です。
    $ (dif U) / (dif z) = e^2 / (16 pi epsilon_0 z^2) - e E_0 = 0 quad "より" quad z_1 = sqrt(e / (16 pi epsilon_0 E_0)) $

    #zu([2], fig-u, [電子のポテンシャルエネルギー。青の破線は $E_0 = 0$、黒の実線は $E_0 = 1.0 times 10^9$~V/m のとき。橙の点線は、外からの電場の分だけの直線。金属のすぐ近くでは、像の式は使えない（(4)）。])

    頂上では、$e^2 \/ (16 pi epsilon_0 z_1) = e E_0 z_1$ で、$U$ の2つの項が等しくなります。したがって
    $ U(z_1) = -2 e E_0 z_1 = -2 e E_0 sqrt(e / (16 pi epsilon_0 E_0)) = -e sqrt((e E_0) / (4 pi epsilon_0)) $
    です（$2 E_0$ を根号の中に入れると $4 E_0^2$ になります）。$E_0 = 0$ のときの遠くの値は0なので、下がる分はこの大きさです。
    $ Delta W = e sqrt((e E_0) / (4 pi epsilon_0)) $
    電場を4倍にすると、下がる分は2倍になります。
    #kotae[$z_1 = sqrt(e \/ (16 pi epsilon_0 E_0))$、$Delta W = e sqrt(e E_0 \/ (4 pi epsilon_0))$。]

    #strong[(3)]　$e^2 \/ (16 pi epsilon_0) = 1.44 \/ 4 = 0.36 "eV" dot "nm"$、$e E_0 = 1.0 "eV/nm"$ です。$z_1^2$ は、1つ目を2つ目で割ったものなので、次の値になります。
    $ z_1 = sqrt(0.36 / 1.0) = 0.60 "nm", quad Delta W = 2 e E_0 z_1 = 2 times 1.0 times 0.60 = 1.2 "eV" $

    半径 $R$ の孤立した導体球のポテンシャルを $V$ とすると、表面の電場は $V \/ R$ です。$R = 100 "nm" = 1.0 times 10^(-7) "m"$ なので
    $ V = E_0 R = 1.0 times 10^9 times 1.0 times 10^(-7) = 1.0 times 10^2 "V" $
    です。電場は針へ向かう向きなので、針のポテンシャルは負で、約 $-100$~V です。実際の針では、先の後ろに太い胴が続き、球のときより先の電場がずっと弱くなるので、この数倍のポテンシャルが要ります。
    #kotae[$z_1 = 0.60$~nm、$Delta W = 1.2$~eV。針のポテンシャルの大きさは約 100 V。]

    #strong[(4)]　金属の中には外からの電場が入らず、金属のポテンシャルは0のままです。だから、金属の中の電子のエネルギーは、電場をかけても $-4.5$~eV のままです。

    山の高さは $-Delta W$ なので、$Delta W = 4.5$~eV となる電場を求めます。(2) の式を2乗すると $(Delta W)^2 = e^2 \/ (4 pi epsilon_0) times e E_0$ なので
    $ e E_0 = 4.5^2 / 1.44 approx 14 "eV/nm", quad E_0 approx 1.4 times 10^10 "V/m" $
    です。山の頂上では $U$ の2つの項が等しいので、$Delta W = 2 times 0.36 \/ z_1$ です。これを $z_1$ について解きます。
    $ z_1 = 0.72 / 4.5 = 0.16 "nm" $

    これは、原子1個の大きさと同じくらいです。像の式は、金属の表面を、でこぼこのないなめらかな平面とみなして求めました。原子1個分の距離まで近づくと、原子の並びのでこぼこが無視できず、像の式は信用できません。

    それに、像の式は $z$ が0に近づくと限りなく低くなりますが、金属の中の電子のエネルギーは、有限の $-4.5$~eV です。したがって、$1.4 times 10^10$~V/m は、「$10^10$~V/m くらいの電場で壁がなくなる」という桁の目安として読むのがよいでしょう。
    #kotae[$E_0 approx 1.4 times 10^10$~V/m、$z_1 = 0.16$~nm。原子の大きさくらいの距離なので、桁の目安としてだけ信じてよい。]
  ]
  #verify(
    unit: [$e E_0$ は N = J/m、$e^2 \/ (4 pi epsilon_0)$ は J·m です。割ると m² になり、$z_1$ は長さです。かけると J² になり、$Delta W$ はエネルギーです。],
    limit: [$E_0$ を0に近づけると、$z_1$ は限りなく遠くなり、$Delta W$ は0に近づきます。電場がないときの、山のないグラフに戻ります。],
    number: [(3) の式で、山の両側の値を計算します。$U(0.50) = -0.72 - 0.50 = -1.22$~eV、$U(0.72) = -0.50 - 0.72 = -1.22$~eV で、どちらも $-1.20$~eV より低く、たしかに 0.60 nm が山です。],
  )
  #pitfall[
    #slip([1つ目の項を、半分にせず $-e^2 \/ (8 pi epsilon_0 z)$ とする], [像が止まったままなら、これで正しいのですが、像は電子といっしょに動きます。], [微分すると、力が $e^2 \/ (8 pi epsilon_0 z^2)$ となり、像から受けるクーロン力の2倍です。(3) の答えも、$z_1 approx 0.85$~nm、$Delta W approx 1.7$~eV と、どちらも $sqrt(2)$ 倍に大きくなります。])
    #slip([外からの電場の項を $+e E_0 z$ とする], [電子の電荷は負なので、力は電場と逆の $+z$ の向きです。力の向きに進むと、$U$ は下がります。], [$U$ が $z$ とともにずっと増えて、山ができません。強い電場ほど電子を取り出しにくいことになります。])
  ]
  #further[
    温めた金属から出る電子は、この山をこえて出ていきます。電場をかけて山を下げると、電子が出やすくなり、電子顕微鏡の電子の源などに使われています。電子を金属から取り出すのに要るエネルギーには、第38巻第1節「古典物理の破れ」で名前がつきます。
  ]
]
