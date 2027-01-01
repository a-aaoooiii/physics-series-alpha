#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：K と φ の関係。K = K最大 √(sin φ)（青、φ = 0 から）と K = K最大 √(1 + sin φ)（橙の破線、φ = −90° から）
#let fig-kphi = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.6 / 90
  let sy = 0.23
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-100 * sx, 0), (105 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.1), (0, 12.6 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((105 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$phi$])
  content((0, 12.6 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$K$（MeV）])
  for (k, tx) in ((-90, [$-90 degree$]), (-45, [$-45 degree$]), (45, [$45 degree$]), (90, [$90 degree$])) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[#tx])
  }
  line((90 * sx, 0), (90 * sx, 11.4 * sy), stroke: (paint: c.line, thickness: 0.7pt, dash: "dashed"))
  let km = 7.73
  curve(q => (q * q * sx, km * calc.sqrt(calc.sin(q * q * 1deg)) * sy), 0, calc.sqrt(90), n: 160, stroke: 1.6pt + c.blue)
  curve(q => ((q * q - 90) * sx, km * calc.sqrt(1 + calc.sin((q * q - 90) * 1deg)) * sy), 0, calc.sqrt(180), n: 160, stroke: (paint: c.orange, thickness: 1.4pt, dash: "dashed"))
  circle((90 * sx, km * sy), radius: 0.06, fill: c.blue, stroke: none)
  circle((90 * sx, km * calc.sqrt(2) * sy), radius: 0.06, fill: c.orange, stroke: none)
  content((90 * sx + 0.12, km * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[7.7 MeV])
  content((90 * sx + 0.12, km * calc.sqrt(2) * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[10.9 MeV])
  content((38 * sx, 5.4 * sy), anchor: "north-west", lab(size: 8pt, fill: c.blue)[$phi = 0$ から])
  content((-50 * sx, 5.6 * sy), anchor: "south-east", lab(size: 8pt, fill: c.orange)[$phi approx -90 degree$ から])
})

#solution([8], level: "hyojun", title: [同じ拍子で加速し続けると、いつ限界がくるか], aim: [1周ごとの小さなずれを微分方程式に直して解き、小さなずれがたまって限界を作ることを、周の数で説明すること。式が使える条件も確かめること。], fuda: "30-3, 30-5, 19-2", back: [第3節の運動エネルギー、第5節の磁場の中の円運動、第19巻第2節のサイクロトロン運動])[
  #plan[
    エネルギーが増えると $gamma_u$ が大きくなり、1周にかかる時間が延びます。電圧の拍子は変わらないので、陽子は少しずつ遅れます。

    1周ごとの「$K$ の増え方」と「$phi$ の増え方」を、それぞれ書きます。周の数を $n$ として、どちらも $n$ での微分とみなし、割り算すると $n$ が消えて、$K$ と $phi$ だけの微分方程式になります。変数を分けて積分すれば、限界が出ます。
  ]
  #solve[
    #strong[(1)]　陽子が1周する時間は、角振動数 $e B \/ (gamma_u m) = omega_0 \/ gamma_u$ から
    $ T = (2 pi) / (omega_0 \/ gamma_u) = (2 pi gamma_u) / omega_0 $
    です。このあいだに、電圧の位相は $omega_0 T = 2 pi gamma_u$ だけ進みます。ぴったりなら $2 pi$ のはずなので、陽子の遅れは
    $ 2 pi gamma_u - 2 pi = 2 pi (gamma_u - 1) = (2 pi K) / (m c^2) $
    だけ増えます。最後に、$K = (gamma_u - 1) m c^2$ を使いました。
    #kotae[1周の時間が $gamma_u$ 倍に延びるので、遅れは $2 pi (gamma_u - 1) = 2 pi K \/ (m c^2)$ 増える。]

    #strong[(2)]　回った周の数を $n$ とします。1周で $K$ は $2 e V cos phi$、$phi$ は $2 pi K \/ (m c^2)$ だけ変わります。変化が小さいので、微分とみなして
    $ (dif K) / (dif n) = 2 e V cos phi, quad (dif phi) / (dif n) = (2 pi K) / (m c^2) $
    と書けます。左の式を右の式で割ると、$n$ が消えます。
    $ (dif K) / (dif phi) = (e V m c^2) / (pi K) cos phi $
    両辺に $K$ をかけると、問題文の式です。

    $phi = 0$、$K = 0$ から積分します。左辺は $K dif K$、右辺は $cos phi dif phi$ の積分なので
    $ 1 / 2 K^2 = (e V m c^2) / pi sin phi $
    です。$phi$ が $90 degree$ をこえると $cos phi$ が負になり、すき間で引きもどされます。最大になるのは、$phi = 90 degree$ のときです。
    $ K_"最大" = sqrt((2 e V m c^2) / pi) $
    #kotae[2つの式を割って $n$ を消す。$K_"最大" = sqrt(2 e V m c^2 \/ pi)$（$phi = 90 degree$ のとき）。]

    #strong[(3)]　$phi = -90 degree$、$K = 0$ から積分すると
    $ 1 / 2 K^2 = (e V m c^2) / pi (sin phi - sin (-90 degree)) = (e V m c^2) / pi (sin phi + 1) $
    です。$phi = 90 degree$ では、かっこの中が2になります。$K^2$ が (2) の2倍なので、$K$ は $sqrt(2)$ 倍です。遅れが $90 degree$ に届くまでに、$180 degree$ 分の余裕ができるからです（図2）。

    ちょうど $-90 degree$ では、はじめに押す力が0なので、動き出せません。$90 degree$ 近くまで進めておくほど、最大値は $sqrt(2)$ 倍に近づきます。
    #zu([2], fig-kphi, [位相の遅れ $phi$ と運動エネルギー $K$（$V = 100$~kV の陽子）。$phi = 0$ から始めると（青）、$90 degree$ で 7.7 MeV。$-90 degree$ の近くから始めると（橙の破線）、遅れの余裕が2倍あり、10.9 MeV まで届く。])
    #kotae[$sqrt(2)$ 倍（に近づく）。]

    #strong[(4)]　$e V = 0.100$~MeV なので
    $ K_"最大" = sqrt((2 times 0.100 times 938) / pi) "MeV" = sqrt(59.7) "MeV" approx 7.7 "MeV" $
    で、(3) は $sqrt(2)$ 倍の約 10.9 MeV です。

    角振動数は $1 \/ gamma_u$ 倍です。$gamma_u - 1 = 7.7 \/ 938 approx 0.0082$ なので、下がるのは約0.8%です。1周の遅れは、$360 degree$ に $K \/ (m c^2)$ をかけた値です。
    $ 360 degree times 0.0082 approx 3.0 degree $
    #kotae[7.7 MeV と 10.9 MeV。角振動数は約0.8%下がり、1周の遅れは約 $3 degree$。]

    #strong[(5)]　周の数は、$dif n = m c^2 \/ (2 pi K) dif phi$ を積分して求めます。(2) の結果は $K = K_"最大" sqrt(sin phi)$ と書けるので
    $ n = (m c^2) / (2 pi K_"最大") integral_0^(pi \/ 2) (dif phi) / sqrt(sin phi) = (938 times 2.62) / (2 pi times 7.73) approx 51 $
    です。約50周します。

    1周の遅れは $3 degree$ までですが、遅れは毎周同じ向きなので、打ち消されずにたまります。50周ほどたまると $90 degree$ になり、陽子がすき間を通るときの電圧は0になります。そのあとは、押される代わりに引きもどされます。角振動数の1%に満たないずれでも、くり返しの数が多いと、限界を決めてしまうのです。
    #kotae[約50周。小さな遅れが同じ向きにたまり、合計が $90 degree$ になると、電圧が陽子を押さなくなるから。]

    #strong[(6)]　$K_"最大"$ は $sqrt(V)$ に比例するので、2倍にするには、電圧を4倍にします。電圧が高いと、少ない周の数でエネルギーをもらえるので、遅れがたまる前に加速できます。

    電圧を上げずに限界をこえるには、遅れがたまらないようにします。たとえば、陽子の角振動数が下がるのに合わせて、電圧の振動数を下げていきます。または、外側ほど磁場を強くして、$gamma_u$ が大きくなっても $e B \/ (gamma_u m)$ が変わらないようにします。

    電子では、(2) の式に数を入れると $sqrt(2 times 0.100 times 0.511 \/ pi) approx 0.18$~MeV です。ところが、すき間を2回通るだけで、もらうエネルギーは 0.2 MeV 近くになります。1周の変化が小さいという前提が成り立たないので、この式をそのまま使うことはできません。

    すき間を1回ずつ追ってみます。1回目で $K = 0.10$~MeV になります。次の半周での遅れは、$180 degree times 0.10 \/ 0.511 approx 35 degree$ です。2回目で約 0.18 MeV になり、次の半周で、さらに約 $64 degree$ 遅れます。遅れの合計が $90 degree$ をこえるので、3回目には、もう引きもどされます。電子は1周ほどで限界がきて、この方法では、ほとんど加速できません。
    #kotae[4倍。電圧の振動数を下げていく、または外側ほど磁場を強くする、など。\ 電子では1周の変化が大きすぎて、(2) の式は使えない（1周ほどで限界がくる）。]
  ]
  #verify(
    unit: [$e V m c^2$ は、エネルギーの2乗なので、$K_"最大"$ はエネルギーです。$phi$ には単位がないので、(2) の微分方程式の両辺は、どちらも J² です。],
    limit: [$c -> infinity$ とすると、1周の遅れ $2 pi K \/ (m c^2)$ は0になり、$K_"最大" -> infinity$ です。ニュートン力学では、回る角振動数が速さによらないので、限界はありません。],
    number: [もし毎周ピークで押されれば、7.7 MeV に届くのは $7.7 \/ 0.20 approx 39$ 周です。実際には、遅れるにつれて、もらうエネルギーが減るので、もっと多くの周が要ります。約50周は、もっともらしい値です。],
  )
  #pitfall[
    #slip([(1) で、1周の遅れを $2 pi (1 - 1 \/ gamma_u)$ とする], [それは、電圧が1回振動するあいだに、陽子が $2 pi$ に足りない角です。ここでは、陽子が1周するあいだに、電圧が余分に進む位相を数えます。], [この問題では $gamma_u - 1 approx 0.008$ なので、2つの差は1%ほどしかなく、数値では気づけません。$gamma_u$ が大きいと、大きく違います。])
    #slip([(2) で、1周にもらうエネルギーを $e V cos phi$ とする], [1周で、すき間を2回通ります。], [最大値が $1 \/ sqrt(2)$ 倍の約 5.5 MeV になります。])
    #slip([(5) で、周の数を $90 degree div 3 degree = 30$ 周とする], [$3 degree$ は、最後の1周の遅れです。はじめのころの遅れは、ずっと小さい値です。], [30周では、ピークで押され続けたとしても $30 times 0.20 = 6.0$~MeV で、7.7 MeV に届きません。])
  ]
  #further[
    電圧の振動数を下げていく方法では、陽子を、ひとかたまりずつ加速することになります。1つのかたまりの速さに振動数を合わせているあいだは、次の陽子を入れられないからです。大きな加速器では、さらに磁場も強くしていき、陽子を同じ半径の輪の上に保ったまま加速しています。
  ]
]
