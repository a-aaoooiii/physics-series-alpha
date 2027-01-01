#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：導体球に生じる双極子と、正負それぞれが受ける力（q > 0）。近い側の負の電荷が受ける力のほうが大きい
#let fig-dip = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  circle((-3.2, 0), radius: 0.17, fill: c.red-l, stroke: (paint: c.red, thickness: 0.9pt))
  line((-3.29, 0), (-3.11, 0), stroke: (paint: c.red, thickness: 0.8pt))
  line((-3.2, -0.09), (-3.2, 0.09), stroke: (paint: c.red, thickness: 0.8pt))
  content((-3.2, 0.25), anchor: "south", lab(fill: c.red)[$q$])
  circle((0, 0), radius: 0.62, fill: luma(232), stroke: (paint: c.ink, thickness: 0.9pt))
  for y in (-0.25, 0, 0.25) {
    content((-0.47, y), anchor: "center", text(size: 8pt, fill: c.blue)[$-$])
    content((0.47, y), anchor: "center", text(size: 8pt, fill: c.red)[$+$])
  }
  arr((-0.66, 0), (-2.2, 0), color: c.blue, w: 1.5pt)
  arr((0.66, 0), (1.7, 0), color: c.red, w: 1.5pt)
  content((-1.45, 0.66), anchor: "south", lab(size: 8pt, fill: c.blue)[$q$ へ引かれる力（大きい）])
  content((1.8, 0), anchor: "west", lab(size: 8pt, fill: c.red)[遠ざける力（小さい）])
  line((-3.2, -0.3), (-3.2, -1.0), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  line((0, -0.65), (0, -1.0), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  line((-3.2, -0.9), (0, -0.9), stroke: (paint: c.ink, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((-1.6, -0.96), anchor: "north", lab[$a$])
})

#solution([8], level: "hyojun", title: [帯電したものは、なぜ小さな金属の球を引きよせるのか], display: [帯電したものは、なぜ\ 小さな金属の球を引きよせるのか], aim: [像の力の式を小さな量で展開し、双極子が受ける力と同じになることを確かめること。電場といっしょに変わる双極子のエネルギーに $1 \/ 2$ がつく理由を説明すること。], fuda: "18-5, 18-8, 17-10", back: [第5節の電荷0の孤立した導体球、第8節の生じる双極子と極の電場、第17巻第10節の電気双極子])[
  #plan[
    (1) は、$epsilon = R \/ a$ とおいて、1次の近似 $(1 + x)^n approx 1 + n x$ を使います。はじめの項どうしが打ち消し合うので、次の項まで残します。

    (2) は、近い側と遠い側で電場の強さが違うことに注目します。双極子の正と負の電荷が受ける力の差が、球全体にはたらく力です。(3) は、力を距離で積分するとき、$p$ も変わっていくことに気をつけます。
  ]
  #solve[
    #strong[(1)]　$epsilon = R \/ a$ とおくと、かっこの中の1つ目の項は
    $ a^2 / (a^2 - R^2)^2 = 1 / a^2 times 1 / (1 - epsilon^2)^2 approx 1 / a^2 (1 + 2 epsilon^2) $
    です（$epsilon^2$ について1次の近似 $(1 - epsilon^2)^(-2) approx 1 + 2 epsilon^2$ を使いました）。$1 \/ a^2$ を引くと、$2 epsilon^2 \/ a^2 = 2 R^2 \/ a^4$ が残ります。したがって、力は次のようになります。
    $ F approx -(q^2 R) / (4 pi epsilon_0 a) times (2 R^2) / a^4 = -(q^2 R^3) / (2 pi epsilon_0 a^5) $
    #kotae[$F approx -q^2 R^3 \/ (2 pi epsilon_0 a^5)$。距離の5乗に反比例する。]

    #strong[(2)]　$q$ から球へ向かう向きを正とします。球は小さいので、球の近くの $q$ の電場は、ほぼ一様で
    $ E(a) = q / (4 pi epsilon_0 a^2) $
    とみなせます。生じる双極子を、$plus.minus q_"d"$ の電荷が $delta$ だけ離れた組（$p = q_"d" delta$）とみなします。$q > 0$ なら、正の電荷は $q$ から遠い側、負の電荷は近い側にあります（図2）。力の和は、2つの場所の電場の差で決まり、次の式になります。
    $ F = q_"d" E(a + delta \/ 2) - q_"d" E(a - delta \/ 2) approx q_"d" delta (dif E) / (dif a) = p (dif E) / (dif a) $

    #zu([2], fig-dip, [$q > 0$ のときの、球に生じる双極子と、正と負の電荷が受ける力。電場は $q$ に近いほど強いので、近い側の負の電荷が引かれる力のほうが大きい。])

    $p = 4 pi epsilon_0 R^3 E$ と、$E$ を $a$ で微分した $-2 q \/ (4 pi epsilon_0 a^3)$ を入れると
    $ F = 4 pi epsilon_0 R^3 times q / (4 pi epsilon_0 a^2) times (-(2 q) / (4 pi epsilon_0 a^3)) = -(q^2 R^3) / (2 pi epsilon_0 a^5) $
    で、(1) と一致します。

    $E thin dif E \/ upright(d) a$ は、$E^2$ を $a$ で微分したものの半分なので、力は
    $ F = 2 pi epsilon_0 R^3 (dif (E^2)) / (dif a) $
    とも書けます。$q$ の符号を変えると、電場の向きも双極子の向きも逆になり、積の $E^2$ は変わりません。だから、$q$ の符号によらず、球は $E^2$ の大きい側、つまり $q$ のほうへ引かれます。

    一様な電場では、$E^2$ が場所によらないので、力は0です。双極子は生じますが、正と負の電荷が受ける力の大きさが等しく、打ち消し合います。
    #kotae[$F = p thin dif E \/ upright(d) a = -q^2 R^3 \/ (2 pi epsilon_0 a^5)$ で (1) と同じ。$E^2$ で決まるので $q$ の符号によらず、$E$ が一様なら0。]

    #strong[(3)]　ポテンシャルエネルギーは、力にマイナスをつけて、無限遠から $a$ まで積分したものです。無限遠では $E = 0$ なので、(2) の $E^2$ で書いた形を積分すると、次のようになります。
    $ U = -integral_infinity^a 2 pi epsilon_0 R^3 (dif (E^2)) / (dif a') dif a' = -2 pi epsilon_0 R^3 E^2 = -1 / 2 (4 pi epsilon_0 R^3 E) E = -1 / 2 p E $

    もし双極子がはじめから $p$ で、近づくあいだも変わらないなら、力 $p thin dif E \/ upright(d) a$ の $p$ は積分の外に出て、$U = -p E$ になります。ところが、この球の双極子は、電場が生じさせたものです。遠くでは0で、近づくにつれて、$E$ に比例して大きくなります。双極子が外の電場といっしょに変わるので、途中の力は、はじめから今の $p$ があったときより弱く、エネルギーは半分になるのです。

    別の見方もできます。$-p E$ は、できあがった双極子を電場の中に置いたときのエネルギーです。それに、球の中の正と負の電荷を引き離して双極子を作るためのエネルギー $+p E \/ 2$ を足すと、$-p E \/ 2$ になります。
    #kotae[$U = -2 pi epsilon_0 R^3 E^2 = -p E \/ 2$。$p$ が、$E$ といっしょに0から大きくなるから。]

    #strong[(4)]　球が落ちずに引き上げられるのは、引く力が重力以上のときです。引く力は $a$ が大きいほど弱いので、いちばん大きな $a$ では、2つの力が等しくなります。球の質量は $(4 \/ 3) pi R^3 rho$ なので
    $ (q^2 R^3) / (2 pi epsilon_0 a^5) = 4 / 3 pi R^3 rho g $
    です。両辺の $R^3$ が消えます。引く力も重力も、球の体積に比例しているからです。$a^5$ について解くと、次の式になります。
    $ a^5 = (3 q^2) / (8 pi^2 epsilon_0 rho g) $

    数を入れるときは、$1 \/ (8 pi^2 epsilon_0) = (1 \/ (2 pi)) times 1 \/ (4 pi epsilon_0)$ と書き直します。
    $ a^5 = (3 times 8.99 times 10^9 times (7.5 times 10^(-8))^2) / (2 pi times 1.0 times 10^2 times 9.8) approx 2.46 times 10^(-8) space "m"^5 $
    $1 "m" = 10^2 "cm"$ なので $1 space "m"^5 = 10^10 space "cm"^5$ で、これは $246 space "cm"^5$ です。$3^5 = 243$ なので、$a approx 3.0$~cm です。

    ここでの $q$ の電場は
    $ E = (8.99 times 10^9 times 7.5 times 10^(-8)) / (0.030)^2 approx 7.5 times 10^5 "V/m" $
    です。導体球の表面では、極の電場がいちばん強く、$3 E approx 2.2 times 10^6$~V/m です。放電の目安 $3 times 10^6$~V/m をこえません。
    #kotae[$a = (3 q^2 \/ (8 pi^2 epsilon_0 rho g))^(1 \/ 5)$ で、$R$ によらない。約 3.0 cm。表面の最大の電場は約 $2.2 times 10^6$~V/m で、目安より小さい。]
  ]
  #verify(
    unit: [$q^2 R^3 \/ (epsilon_0 a^5)$ は、$q^2 \/ epsilon_0$ を長さの2乗で割ったものなので N です。$q^2 \/ (epsilon_0 rho g)$ は、(N·m²) ÷ (N/m³) = m⁵ で、$a^5$ と合います。],
    limit: [$R$ を0に近づけると、力は $R^3$ に比例して0に近づきます。球の近くで電場が一様とみなせるほど $a$ が大きい、という条件とも合います。],
    number: [半径 2.0 mm の球なら、$a = 3.0$~cm で $R \/ a = 1 \/ 15$ です。展開する前の式で計算すると、(1) の近似の約1.007倍で、近似のずれは1%より小さくなります。],
  )
  #pitfall[
    #slip([エネルギーを $-p E$ として、これを微分して力を求める], [$p$ も $E$ といっしょに変わるので、エネルギーは $-p E \/ 2$ です。], [力が2倍になり、(1) と合いません。(4) では $a^5$ が2倍になり、約 3.5 cm になります。])
    #slip([接地した球の像 $-q R \/ a$ だけで、力を求める], [孤立した電荷0の球では、中心にもう1つの像 $+q R \/ a$ があり、引く力の大部分を打ち消します。], [力が $q^2 R \/ (4 pi epsilon_0 a^3)$ くらいになり、$R^3$ ではなく $R$ に比例します。(4) で $R$ が消えず、小さい球ほど遠くから引き上げられることになります。])
  ]
  #further[
    引き上げられた球は、帯電した物体にふれると、同じ符号の電荷を受けとり、こんどは反発して飛びのきます。電荷を自由に通さない紙片も、同じように引きよせられます。その中で何が起こっているかは、第22巻第1節「分極」で扱います。
  ]
]
