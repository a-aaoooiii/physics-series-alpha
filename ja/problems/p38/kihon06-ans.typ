#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：正しい φ。k₁a = 10.5、k₂a = 4.5、κa = 2.218（x = 0・a・2a の条件をすべて満たす組）。
// 波長は 0.598a と 1.396a、振れ幅は B₁ = 1、B₂ = 1.416（B₂/B₁ は 1 と k₁/k₂ = 2.33 のあいだ）
#let fig-k06b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (2.9, 0.75)
  let st = (paint: c.sub, thickness: 0.5pt)
  let (k1, k2, ka) = (10.5, 4.5, 2.218070)
  let (p1, d1) = (calc.sin(k1), k1 * calc.cos(k1))
  let b2 = calc.sqrt(p1 * p1 + d1 * d1 / k2 / k2)
  let w(x) = p1 * calc.cos(k2 * (x - 1)) + d1 / k2 * calc.sin(k2 * (x - 1))
  for (x0, x1, b, col) in ((0, 1, 1, c.green), (1, 2, b2, c.orange)) {
    for sg in (1, -1) { line((x0 * sx, sg * b * sy), (x1 * sx, sg * b * sy), stroke: (paint: col, thickness: 0.7pt, dash: "dotted")) }
  }
  for v in (1, 2) { line((v * sx, -1.35), (v * sx, 1.35), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed")) }
  line((0, 0), (3.25 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.28 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  line((0, -1.35), (0, 1.35), stroke: 1.8pt + c.sub)
  for k in range(0, 12) { line((-0.16, -1.35 + k * 0.225), (0, -1.23 + k * 0.225), stroke: 0.4pt + c.sub) }
  curve(x => (x * sx, calc.sin(k1 * x) * sy), 0, 1, n: 120, stroke: 1.4pt + c.blue)
  curve(x => (x * sx, w(x) * sy), 1, 2, n: 80, stroke: 1.4pt + c.blue)
  curve(x => (x * sx, w(2) * calc.exp(-ka * (x - 2)) * sy), 2, 3.15, n: 60, stroke: 1.4pt + c.blue)
  for (v, t) in ((0, [0]), (1, [$a$]), (2, [$2 a$])) { content((v * sx, -1.42), anchor: "north", lab(size: 8pt, fill: c.sub, t)) }
  content((0.5 * sx, 1.42), anchor: "south", lab(size: 8pt, fill: c.green)[波長が短い])
  content((1.5 * sx, 1.42), anchor: "south", lab(size: 8pt, fill: c.orange)[波長が長く、振れ幅が大きい])
  content((2.32 * sx, 1.1), anchor: "west", lab(size: 8pt)[軸から離れる向きに\ 曲がりながら減る])
  content((-0.25, 1 * sy), anchor: "east", lab(size: 8pt, fill: c.green)[$B_1$])
  content((2.03 * sx, -b2 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$-B_2$])
})

#solution([6], level: "kihon", title: [4枚のスケッチの、どこがおかしいか], aim: [$E$ と $V$ の大小から曲がり方と波長を読み、境目での条件とあわせて、定常状態の形を解かずに描けるようになること。], fuda: "38-6, 38-7", back: [第6節の解の形の読み方、第7節の、壁での条件と $phi$、$phi'$ のつながり方])[
  #plan[見るところは3つです。壁では $phi = 0$ か。それぞれの場所で、曲がり方と波長が $V - E$ の符号と大きさに合っているか。$V$ が有限の境目で、$phi$ も $phi'$ もつながっているか。この3つを、左から順に確かめます。]
  #solve[
    #strong[(1)]　アは、$x = 0$ で $phi$ が0になっていません。無限に高い壁の中では $phi = 0$ です。$phi$ はとばずにつながるので、壁のところで $phi(0) = 0$ でなければなりません。

    イは、$a < x < 2 a$ の波長が、左より短くなっています。左の場所の波数を $k_1$、ここの波数を $k_2$ とすると、方程式から
    $ k_1 = sqrt(2 m E) / ℏ, quad k_2 = sqrt(2 m (E - V_1)) / ℏ $
    です。$k_2$ のほうが小さいので、波長 $2 pi \/ k_2$ は、左より長くなるはずです。

    ウは、$x > 2 a$ で軸のほうへ曲がり、有限の場所で0になっています。ここでは $V_2 > E$ なので、$phi''$ と $phi$ は同じ符号です。$phi > 0$ なら、グラフは下に凸で、軸から離れる向きに曲がります。遠くで0に近づく解は $ee^(-kappa x)$ の形で、どこまで行っても、ちょうど0にはなりません（軸に着いたところで折れているのも、曲がり方を誤ったためです）。

    エは、$x = a$ で折れています。$V$ はここで0から $V_1$ へとびますが、どちらも有限です。方程式の右辺が有限なので、$phi''$ も有限で、$phi'$ が急にとぶことはできません。$phi$ だけでなく、傾き $phi'$ もつながります。
    #kotae[ア：$x = 0$ で0でない（壁では $phi = 0$）。\ イ：$a < x < 2 a$ の波長が短い（運動エネルギーが小さいので、長いはず）。\ ウ：$x > 2 a$ で軸のほうへ曲がる（$E < V_2$ なので、軸から離れる向きに曲がるはず）。\ エ：$x = a$ で折れている（$V$ が有限なら、$phi'$ もつながるはず）。]

    #strong[(2)]　$x = 0$ から0で始まり、$0 < x < a$ では短い波長で、$a < x < 2 a$ では長い波長で振動します。$x = a$ と $x = 2 a$ は、折れずになめらかにつなぎます。$x > 2 a$ では、軸から離れる向きに曲がりながら、0に近づきます。

    #zu([2], fig-k06b, [正しい $phi$ の例。点線は、それぞれの場所の振れ幅。$x = a$ と $x = 2 a$ で、$phi$ も傾きもつながっている。])
    #kotae[図2。]

    #strong[(3)]　$phi = B sin(k x + delta)$ を微分すると $phi' = k B cos(k x + delta)$ なので
    $ phi^2 + (phi')^2 / k^2 = B^2 sin^2 (k x + delta) + B^2 cos^2 (k x + delta) = B^2 $
    です。右辺は $x$ によらないので、どの場所で計算しても同じです。

    $x = a$ では、$phi$ も $phi'$ もつながっています。だから、左の波でも右の波でも、同じ $phi$ と $phi'$ を使えます（$x = a$ での値を $phi_a$、$phi'_a$ と書きます）。
    $ B_1^2 = phi_a^2 + (phi'_a)^2 / k_1^2, quad B_2^2 = phi_a^2 + (phi'_a)^2 / k_2^2 $
    2つを引くと、$k_1 > k_2$ なので
    $ B_2^2 - B_1^2 = (phi'_a)^2 (1 / k_2^2 - 1 / k_1^2) >= 0 $
    で、$B_2 >= B_1$ です。次に、$B_1^2$ に $k_1^2 \/ k_2^2$ をかけてから、$B_2^2$ を引きます。$phi'_a$ の項が消えて
    $ k_1^2 / k_2^2 B_1^2 - B_2^2 = phi_a^2 (k_1^2 / k_2^2 - 1) >= 0 $
    なので、$B_2 <= (k_1 \/ k_2) B_1$ です。
    #kotae[$x = a$ で $phi$ と $phi'$ が共通なので、$B_2^2 - B_1^2 >= 0$ と $(k_1 \/ k_2)^2 B_1^2 - B_2^2 >= 0$ が成り立ち、$B_1 <= B_2 <= (k_1 \/ k_2) B_1$。]
  ]
  #verify(
    limit: [$V_1$ を0に近づけると、$k_2$ は $k_1$ に近づき、不等式の両端が $B_1$ になって、$B_2 = B_1$ です。段がなくなれば、1つの波がそのまま続くはずで、合っています。],
    number: [図2は、$k_1 a = 10.5$、$k_2 a = 4.5$、$B_1 = 1$ で描きました。左の波は $phi = sin k_1 x$ なので、$phi_a = sin 10.5 approx -0.88$、$phi'_a \/ k_1 = cos 10.5 approx -0.48$ です。2乗すると、およそ 0.77 と 0.23 なので
      $ B_2 approx sqrt(0.77 + 0.23 times (10.5 / 4.5)^2) approx 1.4 $
      です。1と $k_1 \/ k_2 approx 2.3$ のあいだに入っています。],
  )
  #pitfall[
    #slip([$V_1$ の場所は $V$ が高いので、振れ幅も小さくなるとする], [運動エネルギーが小さく、ゆっくり動くので、かえって見つかりやすくなります。], [$B_2 < B_1$ なら $B_2^2 - B_1^2$ が負ですが、(3) の右辺 $(phi'_a)^2 (1 \/ k_2^2 - 1 \/ k_1^2)$ は負になれません。])
    #slip([$x = 0$ でも $phi'$ がつながるはずだとして、壁から水平に描き始める], [$phi'$ がつながるのは、$V$ が有限の境目です。無限に高い壁では、傾きが急に変わります。], [$phi(0) = 0$ と $phi'(0) = 0$ の両方を求めると、(3) の式で $B_1 = 0$ となり、波がなくなってしまいます。])
  ]
  #further[#set par(justify: false);$B_2 = B_1$ になるのは、$x = a$ がちょうど波の山か谷（$phi'_a = 0$）のときで、$B_2 = (k_1 \/ k_2) B_1$ になるのは、ちょうど節（$phi_a = 0$）のときです。壁の高さが有限のとき、$E$ がどんな値に決まるかは、第39巻第3節「有限の深さの井戸」で計算します。]
]
