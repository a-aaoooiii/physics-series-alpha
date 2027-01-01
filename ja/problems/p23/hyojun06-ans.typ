#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：ε_r = 2.25 + 3.51/(1 − q²)、q = ω/ω_i（0〜3）。縦軸 −9〜12。1 < q < 1.6 で負（色をつけた帯）
#let fig-eps = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.7
  let sy = 0.17
  let f(q) = 2.25 + 3.51 / (1 - q * q)
  let (lo, hi) = (-9, 13)
  let st = (paint: c.sub, thickness: 0.5pt)
  rect((1 * sx, lo * sy), (1.6 * sx, hi * sy), fill: c.orange-l, stroke: none)
  line((-0.1, 0), (3 * sx + 0.35, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, lo * sy), (0, hi * sy + 0.25), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3 * sx + 0.41, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$omega \/ omega_upright(i)$])
  content((0, hi * sy + 0.3), anchor: "south", lab(size: 8pt, fill: c.sub)[$epsilon_upright(r)$])
  line((0, 2.25 * sy), (3 * sx, 2.25 * sy), stroke: (paint: c.green, thickness: 0.7pt, dash: "dashed"))
  line((1 * sx, lo * sy), (1 * sx, hi * sy), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  // q1：f = 13 となる q、q2：f = −9 となる q
  let q1 = calc.sqrt(1 - 3.51 / (hi - 2.25))
  let q2 = calc.sqrt(1 - 3.51 / (lo - 2.25))
  curve(q => (q * sx, f(q) * sy), 0, q1, n: 120, stroke: (paint: c.blue, thickness: 1.4pt))
  curve(q => (q * sx, f(q) * sy), q2, 3, n: 160, stroke: (paint: c.blue, thickness: 1.4pt))
  for (k, tx) in ((1, [1]), (1.6, [1.6]), (2, [2]), (3, [3])) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx + (if k == 1 { -0.12 } else if k == 1.6 { 0.2 } else { 0 }), -0.12), anchor: "north", lab(size: 8pt)[#tx])
  }
  for (v, tx) in ((-5, [$-5$]), (5.76, [5.76]), (2.25, [2.25]), (10, [10])) {
    line((-0.06, v * sy), (0.06, v * sy), stroke: st)
    content((-0.12, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[#tx])
  }
  circle((1.25 * sx, f(1.25) * sy), radius: 0.06, fill: c.red, stroke: none)
  content((1.72 * sx, -3.99 * sy), anchor: "west", lab(size: 8pt, fill: c.red)[$omega = 1.25 omega_upright(i)$ で $-3.99$])
  line((1.25 * sx + 0.1, f(1.25) * sy), (1.7 * sx, -3.99 * sy), stroke: (paint: c.red, thickness: 0.5pt))
  content((1.3 * sx, hi * sy + 0.08), anchor: "south", lab(size: 8pt, fill: c.orange)[$epsilon_upright(r) < 0$])
  content((2.55 * sx, 2.25 * sy + 0.08), anchor: "south", lab(size: 8pt, fill: c.green)[電子の分だけ：2.25])
})

#solution([6], level: "hyojun", title: [目には透明、赤外線には不透明：塩の結晶], aim: [電子とイオンの2つの応答を足して比誘電率を作り、そのグラフから、光が通る範囲と、中へ進めない範囲を読むこと。進めない光がはね返されることを、電場と磁場の位相で説明すること。], fuda: "23-5, 23-6", back: [第6節のローレンツ模型と複素屈折率、第5節の物質中の電磁波の磁場、第22巻第3節の電気感受率と比誘電率])[
  #plan[
    運動方程式を解いて、1種類の粒子の応答の形を決めます。すると、比誘電率の中でわからないのは、電子の項とイオンの項の大きさだけです。イオンがついていけない「目に見える光」の値から電子の分を、時間によらない電場の値から残りのイオンの分を決めます。

    そのあとは、比誘電率の符号を見ます。正なら屈折率は実数で光が進み、負なら複素屈折率が虚数になって、光は進めません。
  ]
  #solve[
    #strong[(1)]　電場を $E(t) = op("Re")[tilde(E) ee^(-ii omega t)]$ とすると、ずれも同じ角振動数で振動します。複素振幅を $tilde(x)$ とすると、時刻での2回微分は $-omega^2$ をかけることなので
    $ (omega_0^2 - omega^2) tilde(x) = q / m tilde(E), quad tilde(x) = (q \/ m) / (omega_0^2 - omega^2) tilde(E) $
    です。1 m³ あたり $N$ 個の粒子があれば、分極の複素振幅は $N q tilde(x)$ で、これが $epsilon_0 chi tilde(E)$ に等しいので
    $ chi(omega) = (N q^2 \/ (epsilon_0 m)) / (omega_0^2 - omega^2) $
    です。$omega = 0$ では $chi(0) = N q^2 \/ (epsilon_0 m omega_0^2)$ です。分母と分子を $omega_0^2$ で割ると
    $ chi(omega) = chi(0) / (1 - (omega \/ omega_0)^2) $
    となります。電荷は2乗で入るので、正のイオンでも負のイオンでも同じ形です。

    比誘電率は、1に、電子の項とイオンの項を足したものです。$omega$ が $omega_upright(e)$ よりずっと低ければ、電子の項は $chi_"電子" (0)$ のままで変わりません。

    目に見える光では、$omega \/ omega_upright(i)$ がとても大きいので、イオンの項は0とみなせます。屈折率の2乗が比誘電率なので
    $ 1 + chi_"電子" (0) = 1.50^2 = 2.25, quad chi_"電子" (0) = 1.25 $
    です。時間によらない電場では、両方の項が残って
    $ 1 + 1.25 + chi_"イオン" (0) = 5.76, quad chi_"イオン" (0) = 3.51 $
    です。したがって、比誘電率は問題文の式になります。
    #kotae[強制振動の振幅が $1 \/ (omega_0^2 - omega^2)$ に比例するので、この形になる。電子の項は 1.25、イオンの項は 3.51。]

    #strong[(2)]　$y = omega \/ omega_upright(i)$ とおきます。
    - $y = 0$ では 5.76 です。$y$ が1に近づくと、分母が正のまま0に近づくので、限りなく大きくなります。
    - $y$ が1をこえると、分母は負です。すぐ上では負の大きな値で、$y$ とともに増えて0を横切ります。
    - $y$ がとても大きいと、2.25 に近づきます。
    0を横切るところは、$epsilon_upright(r) = 0$ から
    $ y^2 - 1 = 3.51 / 2.25 = 1.56, quad y^2 = 2.56, quad y = 1.6 $
    です。グラフは図1のようになり、負になるのは $1 < y < 1.6$ です。真空の中の波長は角振動数に反比例するので、$y = 1$ が 61 μm、$y = 1.6$ が $61 \/ 1.6 approx 38$~μm です。
    #kotae[グラフは図1。$1 < omega \/ omega_upright(i) < 1.6$ で負。波長では約 38 μm から 61 μm まで。]

    #zu([1], fig-eps, [塩の結晶の比誘電率。色をつけた範囲（$1 < omega \/ omega_upright(i) < 1.6$）で負になる。緑の破線は、イオンがついていけないときの値 2.25。$omega = omega_upright(i)$ のすぐ近くでは、抵抗を無視できないので、実際には無限大にはならない。])

    #strong[(3)]　$y = 1.25$ では $y^2 = 1.5625$ なので
    $ epsilon_upright(r) = 2.25 - 3.51 / 0.5625 = 2.25 - 6.24 = -3.99 $
    です。負の数の平方根は虚数で、$sqrt(-3.99) = ii sqrt(3.99)$ です。したがって $n = 0$、$kappa approx 2.0$ です。この光の真空の中の波長は、$61 \/ 1.25 = 48.8$~μm です。強度が $1 \/ ee$ になる距離は
    $ lambda_0 / (4 pi kappa) = 48.8 / (4 times 3.14 times 2.0) approx 1.9 "μm" $
    です。波長の25分の1ほどしか、中へ入れません。

    結晶の中では、電場も磁場も、奥へ向かって指数関数で弱まるだけで、波として進みません。

    磁場の位相は、ファラデーの法則から求めます。光が $z$ の向きに入り、電場が $x$ の向きのとき、法則は $partial E_x \/ partial z = -partial B_y \/ partial t$ です。どちらの場も $ee^(ii [(n + ii kappa) k_0 z - omega t])$ に比例するので（$k_0 = omega \/ c$）、$z$ での微分は $ii (n + ii kappa) k_0$ を、時刻での微分は $-ii omega$ をかけることです。複素振幅で書くと
    $ ii (n + ii kappa) k_0 tilde(E) = ii omega tilde(B), quad tilde(B) = (n + ii kappa) / c tilde(E) $
    です。いまは $n = 0$ なので、磁場の複素振幅は、電場の $ii kappa \/ c$ 倍です。$ii = ee^(ii pi \/ 2)$ なので、磁場の位相は電場から $pi \/ 2$ ずれています。

    電場が $cos omega t$ で振動すれば、磁場は $sin omega t$ で振動します。エネルギーの流れは $bold(E) times bold(B)$ に比例し、$cos omega t sin omega t$ の1周期の平均は0です。つまり、エネルギーは、結晶の表面の近くを出たり入ったりするだけで、平均すると中へ流れこみません。

    中へ流れず、吸収もされないので、入ってきた光のエネルギーは、すべてはね返されます。この範囲の赤外線にとって、結晶は鏡のようにふるまいます。
    #kotae[$epsilon_upright(r) = -3.99$、$kappa approx 2.0$、距離は約 1.9 μm。電場と磁場の位相が $pi \/ 2$ ずれ、流れの平均が0なので、光はすべてはね返される。]

    #strong[(4)]　$omega_upright(i)$ よりずっと低い振動数では $epsilon_upright(r) = 5.76$ なので、屈折率は $sqrt(5.76) = 2.4$ です。目に見える光では 1.50 です。

    低い振動数では、電子もイオンも電場についていき、両方が分極をつくります。目に見える光では、電場の向きが速く変わりすぎて、重いイオンはほとんど動けません。軽い電子だけがついていくので、分極が小さく、屈折率も小さくなります。

    共鳴の角振動数は、ばねの強さを質量で割ったものの平方根です。ばねの強さが同じくらいなら、質量が数万倍のイオンの共鳴は、電子の約200分の1の角振動数になります。電子の共鳴が紫外線に、イオンの共鳴が赤外線にあるのは、このためです。目に見える光は、2つの共鳴のあいだの、どちらの共鳴からも離れたところにあるので、結晶は目には透明に見えます。
    #kotae[低い振動数で 2.4、目に見える光で 1.50。低い振動数では電子とイオンの両方が、目に見える光では軽い電子だけがついていける。]
  ]
  #verify(
    unit: [$chi(0) = N q^2 \/ (epsilon_0 m omega_0^2)$ は、$N q^2 \/ (epsilon_0 m)$ の単位が 1/s² なので、単位のない数です。$lambda_0 \/ (4 pi kappa)$ は長さです。],
    limit: [イオンの項 3.51 を0とすると、$epsilon_upright(r)$ はいつも 2.25 で、負になる範囲がなくなります。鏡のようにふるまうのは、イオンの共鳴があるからです。],
    number: [目に見える波長 0.60 μm では、$omega \/ omega_upright(i) = 61 \/ 0.60 approx 100$ なので、イオンの項は $-3.51 \/ 10^4 approx -3.5 times 10^(-4)$ です。電子の項 1.25 に比べて、無視してよいことがわかります。],
  )
  #pitfall[
    #slip([イオンの項を $5.76 - 1 = 4.76$ とする], [時間によらない電場では、電子もずれています。1を引いた残りは、電子とイオンの両方の分です。], [式が $1 + 4.76 \/ [1 - (omega \/ omega_upright(i))^2]$ となり、目に見える光で $epsilon_upright(r) approx 1$、屈折率が 1.0 になります。1.50 と合いません。])
    #slip([$kappa$ を、平方根をとらずに 3.99 とする], [複素屈折率は比誘電率の平方根です。$(ii kappa)^2 = -kappa^2 = -3.99$ から $kappa$ を決めます。], [距離が約 0.97 μm と、半分になります。$kappa$ を2乗して 3.99 に戻るかを見ると気づけます。])
    #slip([中で強度が減るので、光は結晶に吸収されたと考える], [減り方が指数関数でも、抵抗がなければ、エネルギーを受けとるものがありません。], [抵抗のないばねにつながれたイオンに、電場がする仕事率の平均を計算すると0です。結晶が温まることはありません。])
  ]
  #further[
    塩の結晶に赤外線を当てて、何度もはね返させると、この範囲の波長は、ほかの波長よりずっと強く残ります。いろいろな波長の赤外線から、決まった範囲を取り出す方法になります。イオンの振動が、結晶の中を波として伝わるようすは、第52巻第5節「格子振動」で扱います。
  ]
]
