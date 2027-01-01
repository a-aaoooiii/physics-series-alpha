#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：上下対称に折り返した cos(φ/2)（赤）と cos φ（青の破線）。0〜2π
#let fig-fold = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.15
  let sy = 1.15
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.25, 0), (2 * calc.pi * sx + 0.4, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2 * calc.pi * sx + 0.46, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$phi$])
  line((0, -1.05 * sy), (0, sy + 0.4), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, sy + 0.45), anchor: "south", lab(size: 8pt, fill: c.sub)[$Phi$])
  for (v, t) in ((1, [$1$]), (-1, [$-1$])) {
    line((-0.06, v * sy), (0.06, v * sy), stroke: st)
    content((-0.13, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub, t))
  }
  line((2 * calc.pi * sx, -0.06), (2 * calc.pi * sx, 0.06), stroke: st)
  content((2 * calc.pi * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$2 pi$])
  fplot(q => calc.cos(q), 0, 2 * calc.pi, sx: sx, sy: sy, n: 120, stroke: (paint: c.blue, thickness: 1.1pt, dash: "dashed"))
  curve(q => (q * sx, calc.abs(calc.cos(q / 2)) * sy), 0, 2 * calc.pi, n: 160, stroke: (paint: c.red, thickness: 1.4pt))
  circle((calc.pi * sx, 0), radius: 0.06, fill: c.red, stroke: none)
  content((calc.pi * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.red)[$phi = pi$：角ができる])
  content((calc.pi * sx, -sy - 0.08), anchor: "north", lab(size: 8pt, fill: c.blue)[$cos phi$：なめらか])
  content((0.85, sy + 0.05), anchor: "west", lab(size: 8pt, fill: c.red)[$cos(phi \/ 2)$ を折り返したもの])
})

#solution([6], level: "hyojun", title: [円の $cos m phi$ と、球の $P_l$ を並べる], aim: [級数解法を、答えを知っている式で使いこなすこと。整数が決まるしくみが、円と球で違うことを、解のふるまいから説明すること。], fuda: "26-5, 26-7", back: [第5節の「1周でもとに戻る」条件、第7節の級数解法とルジャンドル多項式])[
  #plan[
    (1) は、合成関数の微分で $phi$ の微分を $x$ の微分に置きかえます。(2) は、同じべきの係数をそろえて漸化式を作り、分子が0になる番号を探します。(3) の $Phi$ は、2乗すると $x$ の1次式になることを使うと、根号の微分が楽です。(4) では、関数の値でなく傾きに注目します。温度の傾きが跳ぶところでは、熱の流れも跳ぶからです。
  ]
  #solve[
    #strong[(1)]　$x = cos phi$ なので $dif x \/ upright(d) phi = -sin phi$ です。合成関数の微分で
    $ (dif Phi) / (dif phi) = -sin phi thin Phi' $
    です。もう1回 $phi$ で微分します。右辺は $sin phi$ と $Phi'$ の積で、どちらも $phi$ によるので、項が2つ出ます。
    $ (dif^2 Phi) / (dif phi^2) = -cos phi thin Phi' - sin phi (-sin phi thin Phi'') = sin^2 phi thin Phi'' - cos phi thin Phi' $
    $sin^2 phi = 1 - x^2$、$cos phi = x$ を入れると、角の式は
    $ (1 - x^2) Phi'' - x Phi' = -m^2 Phi $
    で、右辺を移すと示す式になります。ルジャンドル方程式と違うのは、$x Phi'$ の係数が2でなく1であることと、定数が $l(l + 1)$ でなく $m^2$ であることだけです。
    #kotae[合成関数の微分を2回使う。違いは、$x Phi'$ の係数が1（ルジャンドル方程式では2）で、定数が $m^2$ であること。]

    #strong[(2)]　級数を入れて、$x^k$ の係数を集めます。$Phi''$ からは $(k + 2)(k + 1) a_(k + 2)$、$-x^2 Phi''$ からは $-k(k - 1) a_k$、$-x Phi'$ からは $-k a_k$、$m^2 Phi$ からは $m^2 a_k$ が出ます。$k(k - 1) + k = k^2$ なので
    $ (k + 2)(k + 1) a_(k + 2) - (k^2 - m^2) a_k = 0 $
    です。したがって、漸化式は次のとおりです。
    $ a_(k + 2) = (k^2 - m^2) / ((k + 1)(k + 2)) a_k $
    $m$ が整数なら、$k = m$ で分子が0になり、$m$ と同じ偶奇の級数が $m$ 次で終わります。

    $m = 2$ では、偶数のべきを使います。
    $ a_2 = (0 - 4) / (1 times 2) a_0 = -2 a_0, quad a_4 = (4 - 4) / (3 times 4) a_2 = 0 $
    $Phi = a_0 (1 - 2 x^2)$ の $x = 1$ での値は $-a_0$ なので、$a_0 = -1$ とすると $Phi = 2 x^2 - 1$ です。

    $m = 3$ では、奇数のべきを使います。
    $ a_3 = (1 - 9) / (2 times 3) a_1 = -4 / 3 a_1, quad a_5 = (9 - 9) / (4 times 5) a_3 = 0 $
    $Phi = a_1 (x - (4 \/ 3) x^3)$ の $x = 1$ での値は $-a_1 \/ 3$ です。これを1にするのは $a_1 = -3$ で、$Phi = 4 x^3 - 3 x$ になります。

    $x = cos phi$ を入れると、2倍角と3倍角の公式そのものです。
    $ cos 2 phi = 2 cos^2 phi - 1, quad cos 3 phi = 4 cos^3 phi - 3 cos phi $
    $P_2$、$P_3$ と並べると、次のようになります。次数も偶奇も $x = 1$ での値も同じですが、係数が違います。
    #align(center, table(columns: 3, stroke: 0.4pt + c.line, inset: 6pt, align: center + horizon,
      [次数], [円の $cos m phi$], [球の $P_l$],
      [2], [$2 x^2 - 1$], [$(3 x^2 - 1) \/ 2$],
      [3], [$4 x^3 - 3 x$], [$(5 x^3 - 3 x) \/ 2$],
    ))
    #kotae[$a_(k + 2) = (k^2 - m^2) a_k \/ ((k + 1)(k + 2))$。$m = 2$ で $2 x^2 - 1$、$m = 3$ で $4 x^3 - 3 x$。$cos$ の2倍角・3倍角の公式と同じ。]

    #strong[(3)]　$Phi^2 = (1 + x) \/ 2$ の両辺を $x$ で微分すると $2 Phi Phi' = 1 \/ 2$ なので
    $ Phi' = 1 / (4 Phi), quad Phi'' = -(Phi') / (4 Phi^2) = -1 / (16 Phi^3) $
    です。$1 + x = 2 Phi^2$ なので、$1 - x^2 = (1 - x)(1 + x) = 2 (1 - x) Phi^2$ です。これを使うと、はじめの2項は
    $ (1 - x^2) Phi'' - x Phi' = -(1 - x) / (8 Phi) - (2 x) / (8 Phi) = -(1 + x) / (8 Phi) = -(2 Phi^2) / (8 Phi) = -Phi / 4 $
    です。$m^2 = 1 \/ 4$ なので、$m^2 Phi = Phi \/ 4$ を足すと0になり、式を満たします。

    $x = cos phi$ を入れると、$(1 + cos phi) \/ 2 = cos^2 (phi \/ 2)$（半角の公式）です。$0 <= phi <= pi$ では $cos(phi \/ 2) >= 0$ なので、$Phi = cos(phi \/ 2)$ です。$x = 1$（$phi = 0$）で1、$x = -1$（$phi = pi$）で0になり、両端で有限です。
    #kotae[式を満たす。$Phi = cos(phi \/ 2)$ で、$x = 1$ で1、$x = -1$ で0。どちらの端でも有限。]

    #strong[(4)]　上半分では $dif Phi \/ upright(d) phi = -(1 \/ 2) sin(phi \/ 2)$ で、$phi = pi$ では $-1 \/ 2$ です。下半分は折り返したものなので、傾きの符号が逆の $+1 \/ 2$ です。値はどちらから近づいても0でつながりますが、傾きは $-1 \/ 2$ から $+1 \/ 2$ へ跳びます（図1）。

    熱の流れは温度の傾きに比例し、温度の高いほうから低いほうへ向かいます。半直線の上の温度は0で、両側はそれより高いので、熱は上からも下からも半直線へ流れこみます。それでも温度が時刻によらないのですから、流れこんだ熱を取り去るもの、たとえば、半直線にそって 0~℃ に冷やした細い線がなければなりません。何もない板なら、傾きは跳ばず、この解は使えません。

    一般の $m$ では、上下対称な解は $cos m phi$ で、$phi = pi$ での傾きは、上側で $-m sin m pi$、下側で $+m sin m pi$ です。跳ばないのは $sin m pi = 0$、つまり $m$ が整数のときだけです。円で $m$ を整数に決めているのは、「両端で有限」ではなく、「1周して戻ったとき、値も傾きもつながる」という条件です。

    球では、有限という条件だけで足りました。違いは、端の近くの形にあります。球の $theta = pi$ のまわりでは、輪の長さが $sin theta$ に比例して短くなります。輪を通って軸に集まる熱が0でなければ、輪が短くなる分だけ傾きが急になり、温度は軸の上で限りなく大きくなります。だから、有限と決めれば、軸に源がないことも一緒に決まります。

    円の $phi = pi$ の近くには、このような短くなる輪がないので、源があっても温度は有限です。そのため、傾きの条件が別に要るのです。
    #kotae[傾きが $-1 \/ 2$ から $+1 \/ 2$ へ跳ぶので、熱を取り去る冷たい線が要る。\ $m$ を整数に決めるのは、1周したとき値も傾きもつながるという条件。]
  ]
  #zu([1], fig-fold, [上下対称に折り返した $cos(phi \/ 2)$（赤）と、$cos phi$（青の破線）。赤の曲線は、$phi = pi$ で値はつながるが、傾きが跳ぶ。])
  #verify(
    unit: [$x = cos phi$、$Phi$、$m$、係数 $a_k$ には、どれも単位がありません。(4) の温度は $U_0$ と同じ単位です。],
    limit: [$m -> 0$ では、漸化式の分子が $k = 0$ で0になり、偶数のべきの級数は定数1だけになります。$cos 0 = 1$ と合います。],
    number: [$phi = 60 degree$ では $x = 1 \/ 2$ です。$m = 3$ の多項式は $4 \/ 8 - 3 \/ 2 = -1$ で、$cos 180 degree = -1$ と合います。$P_3 (1 \/ 2) = -7 \/ 16$ とは違う値です。],
  )
  #pitfall[
    #slip([(1) で、$dif^2 Phi \/ upright(d) phi^2 = sin^2 phi thin Phi''$ とする], [$-sin phi thin Phi'$ の $sin phi$ も $phi$ の関数なので、積の微分が要ります。], [$-x Phi'$ の項がなくなります。$m = 1$ の解 $Phi = cos phi = x$ を入れると、左辺が $x$ になって0になりません。])
    #slip([球と同じように、「$x = plus.minus 1$ で有限だから $m$ は整数」と言う], [(3) の $m = 1 \/ 2$ の解は、級数が途中で終わらないのに、両端で有限です。], [整数でない例を1つ入れて、端の値を計算すると気づけます。])
    #slip([(4) で、$x$ での傾き $Phi'$ を温度の傾きとする], [熱の流れを決めるのは、場所についての傾き、つまり $phi$ での微分です。], [$Phi' = 1 \/ (4 Phi)$ は $x = -1$ で限りなく大きくなりますが、$dif x \/ upright(d) phi = -sin phi$ が0になるので、$phi$ での傾きは $-1 \/ 2$ です。])
  ]
  #further[
    円の多項式も、互いに直交します。$integral_0^pi cos m phi cos n phi dif phi = 0$（$m != n$）を $x$ で書くと、$1 \/ sqrt(1 - x^2)$ をかけた積分になります。$P_l$ の直交性には、この重みがありません。重みの形が方程式の係数から決まることは、第27巻第2節「スツルム-リウヴィル問題」で学びます。
  ]
]
