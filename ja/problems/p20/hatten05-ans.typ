#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：複素平面でのインピーダンス Z の道すじ。ω < ω_c では半径 √(L/C) = 100 Ω の円の上を、100 から −100i まで動く。ω > ω_c では虚軸を下へ。
// 点：ω = 1.2e4 で 80 − 60i、ω_c = 2.0e4 で −100i、ω = 2.5e4 で −200i
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let k = 0.019
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.6, 0), (3.0, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -4.55), (0, 0.6), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[実部（$Omega$）])
  content((0, 0.66), anchor: "south", lab(size: 8pt, fill: c.sub)[虚部（$Omega$）])
  // 道すじ
  line(..range(61).map(i => { let t = -calc.pi / 2 * i / 60; (100 * k * calc.cos(t), 100 * k * calc.sin(t)) }), stroke: (paint: c.orange, thickness: 1.6pt))
  line((0, -100 * k), (0, -228 * k), stroke: (paint: c.blue, thickness: 1.6pt), mark: (end: "stealth", fill: c.blue, scale: 0.6))
  let tm = -0.62
  line((100 * k * calc.cos(-0.28), 100 * k * calc.sin(-0.28)), (100 * k * calc.cos(-0.34), 100 * k * calc.sin(-0.34)), stroke: (paint: c.orange, thickness: 1.6pt), mark: (end: "stealth", fill: c.orange, scale: 0.6))
  // 80 − 60i への矢印と補助線
  line((0, 0), (80 * k, -60 * k), stroke: (paint: c.ink, thickness: 0.9pt), mark: (end: "stealth", fill: c.ink, scale: 0.5))
  line((80 * k, 0), (80 * k, -60 * k), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  line((0, -60 * k), (80 * k, -60 * k), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  content((80 * k, 0.1), anchor: "south", lab(size: 8pt, fill: c.sub)[$80$])
  content((100 * k + 0.08, 0.1), anchor: "south-west", lab(size: 8pt, fill: c.sub)[$100$])
  for y in (-60, -100, -200) {
    line((-0.06, y * k), (0.06, y * k), stroke: st)
    content((-0.14, y * k), anchor: "east", lab(size: 8pt, fill: c.sub)[$#y$])
  }
  for p in ((100, 0), (80, -60), (0, -100), (0, -200)) { circle((p.at(0) * k, p.at(1) * k), radius: 0.065, fill: c.red, stroke: none) }
  content((100 * k + 0.1, -0.16), anchor: "north-west", lab(size: 8.5pt)[$omega = 0$])
  content((80 * k + 0.14, -60 * k - 0.05), anchor: "west", lab(size: 8.5pt)[$omega = 1.2 times 10^4$~rad/s])
  content((0.2, -100 * k - 0.12), anchor: "north-west", lab(size: 8.5pt)[$omega = omega_upright(c) = 2.0 times 10^4$~rad/s])
  content((0.2, -200 * k), anchor: "west", lab(size: 8.5pt)[$omega = 2.5 times 10^4$~rad/s])
})

#solution([5], level: "hatten", title: [コイルとコンデンサーのはしご], aim: [限りなく続くものを「1つ足しても変わらない」という式で解くこと。出てきた2つの解から、エネルギーの出入りを見て、起こるほうを選ぶこと。], fuda: "20-5, 20-6, 20-7, 9-9", back: [第5節の自己誘導とポテンシャルの差、第6節のコイルのエネルギー、第7節のインピーダンスと平均の仕事率、第9巻第9節の分散関係])[
  #plan[
    はしごの1段目を切り離すと、残りはもとと同じ、限りなく長いはしごです。そこで、残り全体をインピーダンス $Z$ の1つの部品とみて1段目につなぎ、全体もまた $Z$ だとおきます。自分自身を含む式ができ、$Z$ の2次方程式になります。

    2つの解のどちらになるかは、数式だけでは決まりません。はしごの中に電源はないので、電源が平均してエネルギーを受け取る側にはならないこと、電源から遠い段の電流が限りなく大きくはならないことから選びます。(2) は、1段ごとの電流の比を $Z$ で表して、大きさと偏角を読みます。
  ]
  #solve[
    #strong[(1)]　#strong[式を立てる]。1段目のコンデンサーの両端のポテンシャルの差（上の導線が高いときを正）の複素振幅を $tilde(V)$ とします。コンデンサーに流れこむ電流の複素振幅は $-ii omega C tilde(V)$、2段目から先（インピーダンス $Z$）に流れこむ電流は $tilde(V) \/ Z$ です。枝分かれのところに電荷はたまらないので、$tilde(I)_1$ はこの2つの和です。
    $ tilde(I)_1 = (1 / Z - ii omega C) tilde(V), quad "つまり" quad tilde(V) = Z / (1 - ii omega C Z) tilde(I)_1 $

    電源の起電力は、1段目のコイルの両端のポテンシャルの差と、このコンデンサーの両端のポテンシャルの差の和で、$cal(E)_0 = -ii omega L tilde(I)_1 + tilde(V)$ です。これを $tilde(I)_1$ で割ったものが全体のインピーダンスで、また $Z$ に等しいとおきます。
    $ Z = -ii omega L + Z / (1 - ii omega C Z) $

    #strong[解く]。$-ii omega L$ を左辺に移し、両辺に $1 - ii omega C Z$ をかけます。
    $ (Z + ii omega L)(1 - ii omega C Z) = Z $
    左辺を展開すると $Z - ii omega C Z^2 + ii omega L + omega^2 L C Z$ です。両辺から $Z$ を引き、$-ii omega C$ で割ると
    $ Z^2 + ii omega L Z - L / C = 0, quad "つまり" quad (Z + (ii omega L) / 2)^2 = L / C - (omega^2 L^2) / 4 $
    です。最後の形は、平方完成したものです。

    #strong[仕事率]。電源がする仕事率の平均は $abs(tilde(I)_1)^2 op("Re") Z \/ 2$ なので、$Z$ に実部があるかどうかを見ます。右辺が負なら、$Z + ii omega L \/ 2$ は純虚数で、$Z$ も純虚数になり、平均は0です。0でないのは右辺が正のとき、つまり
    $ omega < omega_upright(c), quad omega_upright(c) = 2 / sqrt(L C) $
    のときです。このとき2つの解の実部は $plus.minus sqrt(L \/ C - omega^2 L^2 \/ 4)$ です。はしごの中には電源がないので、電源が平均してエネルギーを受け取り続けることはありません。したがって実部は正で
    $ Z = sqrt(L / C - (omega^2 L^2) / 4) - (ii omega L) / 2 $
    です。大きさは $abs(Z)^2 = L \/ C$ で、$omega$ によりません（図2）。

    #strong[数値]。$sqrt(L \/ C) = 100 thin Omega$、$sqrt(L C) = 1.0 times 10^(-4)$~s なので、範囲の境目は $omega_upright(c) = 2.0 times 10^4$~rad/s です。$omega = 1.2 times 10^4$~rad/s はこの範囲の中で、$omega L \/ 2 = 60 thin Omega$ なので
    $ Z = sqrt(100^2 - 60^2) - 60 ii = 80 - 60 ii thin (Omega), quad abs(Z) = 100 thin Omega $
    です。電流の振幅は $10 \/ 100 = 0.10$~A、仕事率の平均は $0.10^2 times 80 \/ 2 = 0.40$~W です。

    #zu([2], fig2, [$omega$ を0から増やしたときの $Z$ の動き。$omega_upright(c)$ までは、半径 $sqrt(L \/ C) = 100 thin Omega$ の円の上を動く（橙）。$omega_upright(c)$ を超えると実部がなくなり、虚軸の上を下へ動く（青）。])

    #kotae[$Z = -ii omega L + Z \/ (1 - ii omega C Z)$。仕事率の平均が0でないのは $omega < 2 \/ sqrt(L C)$ のときで、\ $Z = sqrt(L \/ C - omega^2 L^2 \/ 4) - ii omega L \/ 2$。数値では $80 - 60 ii thin (Omega)$、0.10 A、0.40 W。]

    #strong[(2)]　#strong[1段ごとの比]。(1) の $tilde(V)$ を2通りに書きます。2段目から先を見れば $tilde(V) = Z tilde(I)_2$ です。電源の側から見れば、起電力 $cal(E)_0 = Z tilde(I)_1$ からコイルの分を引いた
    $ tilde(V) = cal(E)_0 + ii omega L tilde(I)_1 = (Z + ii omega L) tilde(I)_1 $
    です。2つを等しいとおくと、$tilde(I)_2 \/ tilde(I)_1$ が出ます。どの段から先を見ても同じ形のはしごなので、比は段によりません。
    $ rho = tilde(I)_(n + 1) / tilde(I)_n = (Z + ii omega L) / Z $

    #strong[$omega < omega_upright(c)$ のとき]。$A = sqrt(L \/ C - omega^2 L^2 \/ 4)$ とおくと
    $ rho = (A + ii omega L \/ 2) / (A - ii omega L \/ 2) $
    で、分子と分母はたがいに共役です。大きさが同じなので $abs(rho) = 1$ です。分子の偏角を $theta \/ 2$ とすると、分母の偏角は $-theta \/ 2$ なので、$rho = ee^(ii theta)$ です。分子の大きさは $sqrt(L \/ C)$ なので
    $ sin theta / 2 = (omega L \/ 2) / sqrt(L \/ C) = (omega sqrt(L C)) / 2, quad "つまり" quad omega = omega_upright(c) sin theta / 2 $
    です。ばねでつないだおもりの列の分散関係と、同じ形です。

    $n$ 段目の電流は $I_n = op("Re") [tilde(I)_1 ee^(ii ((n - 1) theta - omega t))]$ です。振幅はどの段でも同じで、1段進むごとに位相が $theta$ ずつ遅れます。電流の振動は、弱まらずに先へ伝わっていきます。

    $omega = 1.2 times 10^4$~rad/s は境目の 0.60 倍なので、$sin (theta \/ 2) = 0.60$ から、位相の遅れは $theta approx 74 degree$ です。

    #strong[$omega > omega_upright(c)$ のとき]。$D = sqrt(omega^2 L^2 \/ 4 - L \/ C)$ とおくと、2つの解は $Z = -ii (omega L \/ 2 plus.minus D)$ で、比は
    $ rho = (-ii (omega L \/ 2 plus.minus D) + ii omega L) / (-ii (omega L \/ 2 plus.minus D)) = -(omega L \/ 2 minus.plus D) / (omega L \/ 2 plus.minus D) $
    です。上の符号なら $abs(rho) < 1$、下の符号なら $abs(rho) > 1$ です。下の符号では、電源から遠い段ほど電流が限りなく大きくなってしまうので、起こるのは上の符号の
    $ Z = -ii ((omega L) / 2 + D), quad rho = -(omega L \/ 2 - D) / (omega L \/ 2 + D) $
    です。電流は1段ごとに向きが入れかわり、一定の割合で弱まります。電源の近くの段だけが振動し、先へは伝わりません。

    $omega = 2.5 times 10^4$~rad/s では $omega L \/ 2 = 125 thin Omega$ です。$D$ は
    $ D = sqrt(125^2 - 100^2) = 75 thin Omega $
    で、$Z = -200 ii thin (Omega)$、比は $rho = -50 \/ 200 = -1 \/ 4$ になります。

    #kotae[$omega < omega_upright(c)$：振幅は同じで、位相が1段ごとに $theta$ 遅れる（$omega = omega_upright(c) sin (theta \/ 2)$）。$1.2 times 10^4$~rad/s では約 $74 degree$。\ $omega > omega_upright(c)$：1段ごとに符号が変わり、一定の割合で弱まる。$2.5 times 10^4$~rad/s では $-1 \/ 4$ 倍。]

    #strong[(3)]　#strong[端の抵抗]。端の抵抗を $R$ とします。端から1段だけを見たインピーダンスは、(1) の式の右辺で、先の $Z$ を $R$ に替えたものです。$omega$ が小さいとして1次まで残すと、$1 \/ (1 - ii omega C R) approx 1 + ii omega C R$ なので
    $ -ii omega L + R / (1 - ii omega C R) approx R + ii omega (C R^2 - L) $
    です。1次の項が消えるのは $C R^2 = L$、つまり
    $ R = sqrt(L / C) = 100 thin Omega $
    のときです。このとき1段を足しても、1次までは $R$ のまま変わらず、何段足しても同じことがくり返されます。(1) の $Z$ も、$omega -> 0$ で $sqrt(L \/ C)$ に近づきます。電源から見ると、端に 100 $Omega$ をつないだはしごと、限りなく長いはしごは、振動数が低ければほとんど区別がつきません。

    #strong[伝わる時間]。振動数が低いとき、$sin (theta \/ 2) approx theta \/ 2$ から $theta approx omega sqrt(L C)$ です。位相が $theta$ 遅れることは、時刻が $theta \/ omega = sqrt(L C)$ だけ遅れることです。この遅れは $omega$ によらないので、いろいろな振動数を含むゆっくりした変化も、形を保って1段あたり
    $ sqrt(L C) = sqrt(1.0 times 10^(-2) times 1.0 times 10^(-6)) = 1.0 times 10^(-4) "s" $
    ずつ遅れて伝わります。100段では $1.0 times 10^(-2)$~s です。

    #strong[エネルギーのゆくえ]。振動数が低いとき、1段にたくわえられるエネルギーの平均を求めます。コイルの分は $L abs(tilde(I))^2 \/ 4$ です。コンデンサーのポテンシャルの差の振幅は $sqrt(L \/ C) abs(tilde(I))$ なので、その分は $C times (L \/ C) abs(tilde(I))^2 \/ 4$ で、これも $L abs(tilde(I))^2 \/ 4$ です。合わせて $L abs(tilde(I))^2 \/ 2$ になります。

    振動は、1段に $sqrt(L C)$ かけて、まだ振動していなかった先の段へ広がります。1秒あたりに新しく振動を始める段の数は $1 \/ sqrt(L C)$ なので、1秒あたりに要るエネルギーは
    $ 1 / sqrt(L C) times (L abs(tilde(I))^2) / 2 = 1 / 2 sqrt(L / C) abs(tilde(I))^2 $
    で、電源の仕事率の平均 $abs(tilde(I))^2 op("Re") Z \/ 2$ とちょうど同じです。はしごには終わりがないので、電源の仕事は、熱にならずに、先の段のコイルとコンデンサーへ、いつまでもたくわえられていきます。100段のはしごでは、端に届いた分が、抵抗 100 $Omega$ で熱になります。

    #kotae[$sqrt(L \/ C) = 100 thin Omega$。端には $1.0 times 10^(-2)$~s で届く。\ 電源の仕事は、新しく振動を始める先の段のコイルとコンデンサーに、次々とたくわえられていく。]
  ]
  #verify(
    unit: [H $=$ V·s/A、F $=$ A·s/V なので、$L \/ C$ の単位は V²/A² $=$ Ω²、$sqrt(L \/ C)$ の単位は Ω です。$omega L$ も $Omega$ で、$Z$ の式の項の単位はそろっています。$L C$ の単位は s² で、$sqrt(L C)$ は時間です。],
    limit: [$omega -> 0$ では $Z -> sqrt(L \/ C)$、$theta -> 0$ で、どの段もほとんどそろって振動します。$omega = omega_upright(c)$ では、範囲の中と外のどちらの式でも $Z = -ii sqrt(L \/ C)$、$rho = -1$ になり、つながります。$omega -> infinity$ では $Z -> -ii omega L$ で、1つ目のコイルだけが見えます。],
    number: [$Z = 80 - 60 ii$ を、もとの式の右辺に入れます。$omega L = 120 thin Omega$、$omega C = 0.012 thin Omega^(-1)$ なので、$1 - ii omega C Z = 0.28 - 0.96 ii$、$Z \/ (0.28 - 0.96 ii) = 80 + 60 ii$ です。$-120 ii$ を足すと $80 - 60 ii$ に戻ります。100段で端が 100 $Omega$ の場合を1段ずつ計算すると、$omega <= 1.0 times 10^3$~rad/s で、入口の $abs(Z)$ は 94〜106 $Omega$ に収まります。],
  )
  #pitfall[
    #slip([抵抗がないので、仕事率の平均はいつも0とする], [段の数が有限なら、そのとおりです。限りなく長いと、振動は端に届いてはね返ることがなく、エネルギーは先の段へ広がり続けます。], [$Z$ を純虚数とおくと、$omega < omega_upright(c)$ では2次方程式が成り立ちません（左辺の2乗が負、右辺が正になります）。])
    #slip([$omega > omega_upright(c)$ で、もう一方の解 $Z = -50 ii$ を選ぶ], [2次方程式は満たしますが、どちらの解が起こるかは、先の段まで見ないと決まりません。], [比が $-4$ になり、電流は4段先で256倍、10段先で約 $10^6$ 倍と、限りなく大きくなります。])
    #slip([$ee^(ii theta)$ がかかるので、先の段ほど位相が進むとする], [時間の変化を $ee^(-ii omega t)$ と書く約束では、偏角が大きいほど遅れます。], [先の段が先に振動を始めることになり、エネルギーを出している電源のほうが、あとから動くことになります。])
  ]
  #further[
    細い同軸ケーブルも、短く区切って見ると、このはしごと同じ形です。その端に $sqrt(L \/ C)$ の抵抗をつなぐと、信号がはね返りません。伝わる速さは、第23巻第1節「電磁波の波動方程式」で出てくる光の速さと結びついています。
  ]
]
