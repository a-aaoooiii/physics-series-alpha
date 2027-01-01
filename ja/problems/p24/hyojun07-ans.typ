#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：χ = 0, π/2, π の |S|²/N²（M = 6、N = 12）。横軸は d sinθ/λ = φ/(2π)
#let fig-three = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.55
  let sy = 2.1
  let M = 6
  let st = (paint: c.sub, thickness: 0.5pt)
  let I(s, chi) = {
    let ph = 2 * calc.pi * s
    let sn = calc.sin(ph)
    let r = if calc.abs(sn) < 1e-6 { 1.0 } else { calc.pow(calc.sin(M * ph) / (M * sn), 2) }
    calc.pow(calc.cos((ph - chi) / 2), 2) * r
  }
  let panel(ox, chi, title) = {
    line((ox - 1.18 * sx, 0), (ox + 1.24 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.35))
    line((ox - 1.18 * sx, -0.0), (ox - 1.18 * sx, sy + 0.2), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.35))
    for (v, t) in ((-1, [$-1$]), (0, [$0$]), (1, [$1$])) {
      line((ox + v * sx, -0.05), (ox + v * sx, 0.05), stroke: st)
      content((ox + v * sx, -0.13), anchor: "north", lab(size: 8pt, fill: c.sub, t))
    }
    for v in (-0.5, 0.5) { line((ox + v * sx, -0.05), (ox + v * sx, 0.05), stroke: st) }
    line((ox - 1.18 * sx - 0.05, sy), (ox - 1.18 * sx + 0.05, sy), stroke: st)
    curve(s => (ox + s * sx, sy * I(s, chi)), -1.14, 1.14, n: 460, stroke: (paint: c.blue, thickness: 1.0pt))
    content((ox, sy + 0.35), anchor: "south", lab(size: 8.5pt, title))
  }
  panel(0, 0, [$chi = 0$])
  panel(4.1, calc.pi / 2, [$chi = pi \/ 2$])
  panel(8.2, calc.pi, [$chi = pi$])
  content((-1.18 * sx - 0.1, sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$N^2$])
  content((-1.18 * sx - 0.1, 0), anchor: "east", lab(size: 8pt, fill: c.sub)[$0$])
  content((4.1, -0.55), anchor: "north", lab(size: 8pt, fill: c.sub)[$d sin theta \/ lambda$])
})

#solution([7], level: "hyojun", title: [1本おきに細工をした格子], aim: [くり返しの単位（2本1組）を見つけて、等比級数で足すこと。位相をずらす細工が、光を消すのではなく、向きを分けなおすことを読むこと。], fuda: "24-5, 24-6, 2-7", back: [第5節のずらす性質とフーリエ変換、第6節の $N$ 本のスリットの和、第2巻第7節のオイラーの公式])[
  #plan[
    すき間は1本ごとには同じではありませんが、「膜のないすき間と、となりの膜のあるすき間」の2本を1組にすると、同じ組が間隔 $2 d$ で $M$ 個並んでいます。そこで、まず1組の中の和を作り、次に組どうしの和を等比級数で足します。答えは「1組の強さ」と「$M$ 組の並び」の積になります。線の位置は後ろの因子が、線の強さは前の因子が決めます。
  ]
  #solve[
    #strong[(1)]　$ell$ 番目の組（$ell = 0, 1, dots, M - 1$）には、番号 $2 ell$（膜なし）と $2 ell + 1$（膜あり）のすき間が入ります。1組の和は
    $ ee^(-ii 2 ell phi) + ee^(ii chi) ee^(-ii (2 ell + 1) phi) = ee^(-ii 2 ell phi) (1 + ee^(-ii (phi - chi))) $
    です。かっこの中は、どの組でも同じなので、外にくくり出せます。
    $ S = (1 + ee^(-ii (phi - chi))) sum_(ell = 0)^(M - 1) ee^(-ii 2 ell phi) $

    1つ目の因子は、$ee^(-ii (phi - chi) \/ 2)$ をくくり出すと、大きさが見えます。
    $ 1 + ee^(-ii (phi - chi)) = ee^(-ii (phi - chi) \/ 2) dot 2 cos((phi - chi) / 2) $
    絶対値の2乗は $4 cos^2 ((phi - chi) \/ 2)$ です。

    2つ目の因子は、公比 $ee^(-ii 2 phi)$ の等比級数です。$1 - ee^(-ii alpha)$ の大きさは $2 abs(sin(alpha \/ 2))$ なので
    $ abs(sum_(ell = 0)^(M - 1) ee^(-ii 2 ell phi))^2 = abs((1 - ee^(-ii 2 M phi)) / (1 - ee^(-ii 2 phi)))^2 = (sin^2 M phi) / (sin^2 phi) $
    です。2つをかけると、示す式になります。
    #kotae[2本1組の和 $1 + ee^(-ii (phi - chi))$ と、公比 $ee^(-ii 2 phi)$ の等比級数の積の大きさを2乗すると、示す式になる。]

    #strong[(2)]　$sin^2 M phi \/ sin^2 phi$ は、間隔 $2 d$ のすき間が $M$ 本並んだ格子と同じ形です。分母が0に近づく $phi = pi q$ では、どの組からの光も同じ位相（$ee^(-ii 2 ell pi q) = 1$）で重なり、値が $M^2$ になります。そのすぐとなりの $phi = pi q plus.minus pi \/ M$ で0になるので、$M$ が大きいほど鋭い線です。ほかの向きでは、組どうしがほとんど打ち消し合います。

    線の強度は、$phi = pi q$ を入れて
    $ abs(S)^2 = 4 M^2 cos^2 ((pi q - chi) / 2) = N^2 cos^2 ((pi q) / 2 - chi / 2) $
    です（$4 M^2 = (2 M)^2 = N^2$）。

    - $q$ が偶数（$q = 2 m$）のとき：$d sin theta = m lambda$ で、もとの格子の線と同じ向きです。$cos^2$ の中が $pi$ の整数倍だけずれても値は変わらないので、強度は $N^2 cos^2 (chi \/ 2)$ です。
    - $q$ が奇数（$q = 2 m + 1$）のとき：$d sin theta = (m + 1 \/ 2) lambda$ で、もとの線のちょうどまん中の向きです。$cos^2$ の中が $pi \/ 2$ だけずれるので、強度は $N^2 sin^2 (chi \/ 2)$ です。

    3つの場合の強度は、$chi = 0$ で $N^2$ と 0、$chi = pi \/ 2$ で $N^2 \/ 2$ ずつ、$chi = pi$ で 0 と $N^2$ です。描くと図2になります。$chi$ を大きくすると、もとの線が弱くなり、まん中に新しい線が育ちます。
    #kotae[組どうしの光が同じ位相でそろう向きが $phi = pi q$。強度は、$q$ が偶数の線（もとの線）で $N^2 cos^2 (chi \/ 2)$、奇数の線（まん中の線）で $N^2 sin^2 (chi \/ 2)$（図2）。]

    #strong[(3)]　$theta = 0$ では、どのすき間からの道のりも同じです。膜がなければ、すべての光が同じ位相でそろいます。$chi = pi$ の膜をつけると、膜のあるすき間の光は、電場の向きがちょうど逆になります。膜のある光とない光は同じ本数なので、となりどうしで打ち消し合い、まっすぐ進む光は残りません。

    膜の厚さを $s$ とします。膜の中の波長は $lambda_0 \/ n$ なので、膜の中には波が $n s \/ lambda_0$ 個入ります。膜を出る光の位相は、入る光より $2 pi n s \/ lambda_0$ だけ遅れます。膜のないすき間でも、光は同じ長さ $s$ だけ空気の中を進むので、位相は $2 pi s \/ lambda_0$ だけ遅れます。膜のために余分に遅れるのは、この2つの差です。
    $ chi = (2 pi (n - 1) s) / lambda_0 = pi quad "より" quad s = lambda_0 / (2 (n - 1)) = 600 / (2 times 0.5) = 600 "nm" $
    #kotae[膜のある光とない光が同じ本数ずつ、逆向きの電場で重なり、打ち消し合うから。厚さは 600 nm。]

    #strong[(4)]　奇数番をふさぐと、膜のないすき間だけが、間隔 $2 d$ で $M$ 本残ります。1組の和 $1 + ee^(-ii (phi - chi))$ が1に変わるので、$abs(S)^2 = sin^2 M phi \/ sin^2 phi$ です。$phi = pi q$ の線は、偶数でも奇数でも $M^2 = N^2 \/ 4$ です。

    膜のときの、2種類の線の強度の和は
    $ N^2 cos^2 chi / 2 + N^2 sin^2 chi / 2 = N^2 $
    で、$chi$ によりません。ふさいだときの和は $N^2 \/ 4 + N^2 \/ 4 = N^2 \/ 2$ です。

    線の鋭さを決める $sin^2 M phi \/ sin^2 phi$ は、どの場合も同じです。線の太さが同じなので、線が運ぶエネルギーは、強度に比例します。膜は光を弱めないので、格子を通るエネルギーは $chi$ によらず同じです。膜は、エネルギーを2種類の線のあいだで分けなおすだけです。

    一方、半分のすき間をふさぐと、通るエネルギーそのものが半分になります。残りの半分は、ふさいだところでさえぎられました。
    #kotae[どちらの線も $N^2 \/ 4$。膜は通る光のエネルギーを変えずに向きを分けなおすだけで、ふさぐと、半分の光がさえぎられるから。]
  ]
  #zu([2], fig-three, [$chi = 0$、$pi \/ 2$、$pi$ のときの $abs(S)^2$（$N = 12$ で描いた）。$d sin theta \/ lambda$ が整数のところがもとの線、まん中の $plus.minus 1 \/ 2$ のところが新しい線。])
  #verify(
    limit: [$chi = 0$ では、$sin^2 phi = 4 sin^2 (phi \/ 2) cos^2 (phi \/ 2)$ から $abs(S)^2 = sin^2 M phi \/ sin^2 (phi \/ 2)$ となり、$N = 2 M$ 本の格子の式 $sin^2 (N phi \/ 2) \/ sin^2 (phi \/ 2)$ にもどります。],
    number: [$N = 2$（$M = 1$）、$chi = pi$ では $abs(S)^2 = 4 sin^2 (phi \/ 2)$ です。$phi = 0$ で暗く、$phi = pi$ で明るい、明暗が入れかわった2つのスリットの縞です。],
    other: [$phi$ を1周期（$0$ から $2 pi$）で平均すると、$abs(S)^2$ は、違うすき間どうしの項が消えて、すき間の本数になります。膜では $chi$ によらず $N$、ふさぐと $N \/ 2$ で、(4) の「通るエネルギーが半分」と合います。],
  )
  #pitfall[
    #slip([半分をふさぐと、線の強度も半分の $N^2 \/ 2$ になるとする], [線の中では、電場がすき間の本数だけ足されます。本数が半分なら、電場が半分、強度は $1 \/ 4$ です。], [2種類の線の和が $N^2$ になり、光を半分さえぎったのに、エネルギーが減らないことになってしまいます。])
    #slip([膜の厚さを、$n s = lambda_0 \/ 2$ から $s = 200$~nm とする], [膜のないすき間でも、光は同じ長さの空気の中を進みます。比べるのは、その差 $(n - 1) s$ です。], [厚さ 200 nm では、位相の遅れは $pi \/ 3$ です。$theta = 0$ の光は $cos^2 (pi \/ 6) = 3 \/ 4$ も残り、消えません。])
  ]
  #further[
    ふつうの格子の1次の光は $sin theta = lambda \/ d$ の向きに出ます。$chi = pi$ の格子では、その半分の $sin theta = plus.minus lambda \/ (2 d)$ の2本の光が主になります。この2本をレンズで重ねると、間隔 $d$ の縞ができます。同じ細かさの縞を、半分の開きの光で作れるので、細かい模様を焼きつける技術に役立ちます。
  ]
]
