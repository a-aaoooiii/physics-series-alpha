#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：複素振幅の矢印（1 mA = 0.2 cm）。I_L = 0.50 + 9.99i、I_C = −9.99i、I = 0.50（mA）。右は I_L の先に I_C をつないだ図の、横軸の近くの拡大
#let fig-phasor = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let k = 0.19
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-1.0, 0), (1.9, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -10.6 * k), (0, 11 * k), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.96, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[実軸])
  content((0, 11 * k + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[虚軸])
  for (y, tx) in ((5, [$5$~mA]), (-5, [$-5$~mA])) {
    line((-0.06, y * k), (0.06, y * k), stroke: st)
    content((-0.12, y * k), anchor: "east", lab(size: 8pt, fill: c.sub)[#tx])
  }
  arr((0, 0), (0.5 * k, 9.99 * k), color: c.blue, w: 1.4pt, s: 0.5)
  content((0.28, 7.5 * k), anchor: "west", lab(fill: c.blue)[$tilde(I)_L$（10 mA）])
  arr((0, 0), (0, -9.99 * k), color: c.orange, w: 1.4pt, s: 0.5)
  content((0.18, -7.5 * k), anchor: "west", lab(fill: c.orange)[$tilde(I)_C$（9.99 mA）])
  arr((0, 0), (0.5 * k + 0.02, 0), color: c.red, w: 1.6pt, s: 0.25)
  // 拡大図（1 mA = 3.2 cm）：I_L の先に I_C をつなぐと I になる
  let (ox, m) = (5.0, 3.2)
  let e = 0.5 * m
  circle((0.05, 0), radius: 0.2, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  rect((ox - 1.0, -0.75), (ox + e + 1.0, 1.35), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line((0.24, 0.07), (ox - 1.0, 0.8), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  line((ox - 0.85, 0), (ox + e + 0.85, 0), stroke: st)
  line((ox, -0.08), (ox, 1.25), stroke: st)
  line((ox, 0), (ox + 1.25 * 0.05, 1.25), stroke: (paint: c.blue, thickness: 1.4pt))
  content((ox - 0.12, 0.85), anchor: "east", lab(fill: c.blue)[$tilde(I)_L$])
  line((ox + e, 1.25), (ox + e, 0), stroke: (paint: c.orange, thickness: 1.4pt), mark: (end: "stealth", fill: c.orange, scale: 0.5))
  content((ox + e + 0.12, 0.85), anchor: "west", lab(fill: c.orange)[$tilde(I)_C$])
  arr((ox, 0), (ox + e, 0), color: c.red, w: 1.6pt, s: 0.5)
  content((ox + e / 2, -0.12), anchor: "north", lab(fill: c.red)[$tilde(I)$（0.50 mA）])
})

#solution([10], level: "hyojun", title: [並列につなぐと、共鳴で電流が最小になる], aim: [枝ごとの電流を複素振幅で求めて足し、並列の回路のインピーダンスを組み立てること。大きさと位相の違う電流の和を、複素平面の矢印で読むこと。], fuda: "20-7, 3-10", back: [第7節のインピーダンス、共鳴、平均の仕事率、第3巻第10節の複素表示の時間平均])[
  #plan[
    並列の回路では、2つの枝のどちらにも、電源の起電力がそのままかかります。枝ごとに電流の複素振幅を求め、足したものが電源の電流です。

    「位相がそろう」とは、$tilde(I)$ が実数になること、つまり $1 \/ Z$ の虚部が0になることです。まず $1 \/ (r - ii omega L)$ の分母を実数に直して、実部と虚部に分けます。
  ]
  #solve[
    #strong[(1)]　直列の RLC回路のインピーダンスは $R - ii omega L + ii \/ (omega C)$ でした。電源とコイルの枝でできる輪は、コンデンサーがない場合にあたるので、$cal(E)_0 = (r - ii omega L) tilde(I)_L$ です。電源とコンデンサーの枝でできる輪は、抵抗とコイルがない場合なので、$cal(E)_0 = (ii \/ (omega C)) tilde(I)_C$ です。$1 \/ ii = -ii$ に注意して、それぞれの電流について解きます。
    $ tilde(I)_L = cal(E)_0 / (r - ii omega L), quad tilde(I)_C = -ii omega C cal(E)_0 $

    枝分かれのところに電荷はたまらないので、電源の電流は、いつも2つの枝の電流の和 $I_L + I_C$ です。複素振幅でも同じ関係 $tilde(I) = tilde(I)_L + tilde(I)_C$ が成り立ちます。両辺を $cal(E)_0$ で割ると、左辺は $1 \/ Z$ なので
    $ 1 / Z = 1 / (r - ii omega L) - ii omega C $
    となり、示したい式になります。
    #kotae[枝の電流 $cal(E)_0 \/ (r - ii omega L)$ と $-ii omega C cal(E)_0$ を足し、$cal(E)_0$ で割る。]

    #strong[(2)]　第1項の分母と分子に $r + ii omega L$ をかけると、分母は $(r - ii omega L)(r + ii omega L) = r^2 + omega^2 L^2$ です。
    $ 1 / Z = r / (r^2 + omega^2 L^2) + ii ((omega L) / (r^2 + omega^2 L^2) - omega C) $
    位相がそろうのは、虚部が0のときです。かっこの中を $omega$ で割って0とおくと
    $ r^2 + omega^2 L^2 = L / C quad "より" quad omega^2 = 1 / (L C) - r^2 / L^2 $
    です。このとき $1 \/ Z$ に残るのは第1項だけで、その分母は $L \/ C$ なので
    $ 1 / Z = r / (L \/ C) = (r C) / L quad "より" quad Z = L / (r C) = (2.0 times 10^(-3)) / (5.0 times 0.20 times 10^(-6)) = 2.0 times 10^3 thin Omega $
    です。コイルの抵抗 $5.0 thin Omega$ の400倍もの大きさです。

    角振動数を求めます。$L C = 4.0 times 10^(-10) space "s"^2$ から、共鳴の角振動数の目安 $1 \/ sqrt(L C)$ は $5.0 times 10^4$~rad/s です。$r \/ L = 2.5 times 10^3$~rad/s は、その $1 \/ 20$ なので
    $ omega = 5.0 times 10^4 times sqrt(1 - 1 / 20^2) approx 5.0 times 10^4 times (1 - 1 / 800) $
    です（$sqrt(1 - x) approx 1 - x \/ 2$ を使いました）。ずれは $1 \/ 800 = 0.125$% で、約 0.1% です。
    #kotae[$omega = sqrt(1 \/ (L C) - r^2 \/ L^2)$、$Z = L \/ (r C) = 2.0 times 10^3 thin Omega$。\ $1 \/ sqrt(L C) = 5.0 times 10^4$~rad/s より約 0.1% だけ小さい。]

    #strong[(3)]　電源の電流は $tilde(I) = 1.0 \/ (2.0 times 10^3) = 0.50$~mA です。コイルの枝では、(2) で得た $r^2 + omega^2 L^2 = L \/ C = 1.0 times 10^4 thin Omega^2$ を使います。
    $ tilde(I)_L = (cal(E)_0 (r + ii omega L)) / (r^2 + omega^2 L^2) = 1.0 times (5.0 + 99.9 ii) / (1.0 times 10^4) = 0.50 + 9.99 ii "mA" $
    （$omega L = 4.994 times 10^4 times 2.0 times 10^(-3) approx 99.9 thin Omega$）。大きさは $cal(E)_0 \/ sqrt(L \/ C) = 1.0 \/ 100 = 10$~mA です。コンデンサーの枝では、次のようになります。
    $ tilde(I)_C = -ii omega C cal(E)_0 = -ii times 4.994 times 10^4 times 0.20 times 10^(-6) times 1.0 = -9.99 ii "mA" $
    2つの和は、たしかに 0.50 mA です（図2）。

    2つの枝の電流は、大きさがほとんど同じで、位相がほとんど $pi$ ずれています。コイルの枝を電流が下へ流れるとき、コンデンサーの枝では、ほとんど同じ大きさの電流が上へ流れています。大きな電流は、コイルとコンデンサーがつくる輪の中を回っているだけで、電源を通りません。コンデンサーとコイルが、エネルギーをやりとりしているのです。

    仕事率の平均を比べます。電源では $tilde(I)$ が実数なので（起電力の振幅）×（電流の振幅）の半分、コイルの抵抗では $(1 \/ 2) abs(tilde(I)_L)^2 r$ です。
    $ 1 / 2 times 1.0 times 0.50 times 10^(-3) = 0.25 "mW", quad 1 / 2 times (1.0 times 10^(-2))^2 times 5.0 = 0.25 "mW" $
    電源は、コイルの抵抗で熱になる分だけを補っています。
    #kotae[$tilde(I) = 0.50$~mA、$tilde(I)_L = 0.50 + 9.99 ii$~mA、$tilde(I)_C = -9.99 ii$~mA（図2）。\ 大きな電流は2つの部品のあいだを回るだけ。仕事率の平均は、どちらも 0.25 mW。]

    #zu([2], fig-phasor, [3つの電流の複素振幅（左）。$tilde(I)_L$（青）と $tilde(I)_C$（橙）はほとんど逆向きで、和の $tilde(I)$（赤）はとても小さい。右は中心の近くの拡大で、$tilde(I)_L$ の先に $tilde(I)_C$ をつなぐと、$tilde(I)$ の先に届く。])

    #strong[(4)]　直列のときは、$omega = 1 \/ sqrt(L C)$ でコイルの分とコンデンサーの分が打ち消し合い、インピーダンスは抵抗だけの $r = 5.0 thin Omega$ です。並列のときの値との積は
    $ r times L / (r C) = L / C = 5.0 times 2.0 times 10^3 = 1.0 times 10^4 thin Omega^2 $
    で、抵抗 $r$ が消えます。$r$ が小さいほど、直列の値は小さく、並列の値は大きくなります。

    直列の回路は、共鳴の近くでだけインピーダンスが小さいので、その角振動数の近くの電流だけをよく通します。並列の回路は、共鳴の近くでだけインピーダンスが大きいので、その角振動数の近くの電流だけを通しにくくします。
    #kotae[直列では $5.0 thin Omega$。並列の値との積は $r times L \/ (r C) = L \/ C$。\ 直列は「近くだけをよく通す」、並列は「近くだけを通しにくい」。]
  ]
  #verify(
    unit: [$L \/ C$ は（V·s/A）÷（A·s/V）= V²/A² で $Omega^2$ です。これを $r$（Ω）で割った $L \/ (r C)$ は Ω になります。$r \/ L$ は Ω/H = 1/s で、$omega$ と同じ単位です。],
    limit: [$r -> 0$ では、$omega -> 1 \/ sqrt(L C)$、$Z -> infinity$ です。抵抗のないコイルとコンデンサーは、一度振動を始めれば電源なしで振動し続けるので、電源は電流を流さなくてもよくなります。],
    number: [ほかの角振動数と比べます。共鳴の半分の $2.5 times 10^4$~rad/s では、コイルの枝が約 20 mA、コンデンサーの枝が 5.0 mA で、逆向きなので、電源の電流は約 15 mA です。2倍の $1.0 times 10^5$~rad/s でも約 15 mA です。(2) のときの 0.50 mA は、その約 $1 \/ 30$ しかありません。],
  )
  #pitfall[
    - (1) で、並列でもインピーダンスを足し算し、$Z = r - ii omega L + ii \/ (omega C)$ とする誤りです。それは直列の式です。並列では、同じ起電力がかかる枝の電流を足すので、$1 \/ Z$ が足し算になります。直列の式では、共鳴で $5.0 thin Omega$、電流が 200 mA となり、電流が小さくなりません。
    - (3) で、枝の電流の大きさを足して $10 + 9.99 approx 20$~mA を電源の電流とする誤りです。電流は位相が違うので、矢印として足します。電源の電流が 20 mA で位相がそろっているなら、仕事率の平均は 10 mW になり、抵抗の熱 0.25 mW と合いません。
    - (2) で、虚部を0とおくときに $r$ を無視して $omega = 1 \/ sqrt(L C)$ とする誤りです。この問題では 0.1% しか違わないので、数値からは気づけません。$r$ が大きくなって $r = sqrt(L \/ C) = 100 thin Omega$ になると、位相がそろう角振動数はなくなります。式の形で確かめることが大切です。
  ]
  #further[
    電流の大きさがいちばん小さくなる角振動数は、位相がそろう角振動数と、厳密には少しだけ違います（この回路では約 0.1%）。Q値 $omega L \/ r approx 20$ が大きいほど、2つは近づきます。枝の電流が電源の電流の約20倍になったのも、このQ値の倍率です。
  ]
]
