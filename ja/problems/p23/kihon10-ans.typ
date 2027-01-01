#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：(a) n(λ) = 0.6 + 0.16/λ²（形を大げさに描いた模式図）と λ1 = 0.6 での接線。λ = 0 の切片は 0.6 + 3·0.16/λ1²。
//      (b) ω(k) = k − 0.18k²（原点からの直線の傾き ω/k が k とともに減る＝正常分散）と k1 = 1.4 での接線・原点からの直線
#let fig-k10 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let g = (paint: c.sub, thickness: 0.7pt, dash: "dotted")
  // (a)
  let (sx, sy) = (4.6, 1.75)
  let (A, B, l1) = (0.6, 0.16, 0.6)
  let n(l) = A + B / (l * l)
  let n1 = n(l1)
  let sl = -2 * B / (l1 * l1 * l1)
  let ng = n1 - l1 * sl
  line((-0.2, 0), (4.85, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.2), (0, 3.95), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4.9, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$lambda$])
  content((0, 4.0), anchor: "south", lab(size: 8pt, fill: c.sub)[$n$])
  curve(l => (l * sx, n(l) * sy), 0.38, 1.0, n: 80, stroke: (paint: c.blue, thickness: 1.4pt))
  line((0, ng * sy), (0.85 * sx, (n1 + sl * (0.85 - l1)) * sy), stroke: (paint: c.orange, thickness: 1.2pt))
  line((l1 * sx, 0), (l1 * sx, n1 * sy), (0, n1 * sy), stroke: g)
  circle((l1 * sx, n1 * sy), radius: 0.06, fill: c.ink, stroke: none)
  circle((0, ng * sy), radius: 0.06, fill: c.orange, stroke: none)
  content((-0.12, ng * sy), anchor: "east", lab(fill: c.orange)[$n_"g"$])
  content((-0.12, n1 * sy), anchor: "east", lab[$n(lambda_1)$])
  content((l1 * sx, -0.12), anchor: "north", lab(size: 8pt)[$lambda_1$])
  line((0.35, n1 * sy + 0.03), (0.35, (ng + 0.35 / sx * sl) * sy), stroke: (paint: c.red, thickness: 0.8pt), mark: (start: "stealth", end: "stealth", fill: c.red, scale: 0.35))
  content((0.45, n1 * sy + 0.1), anchor: "south-west", lab(size: 8pt, fill: c.red)[上がる分])
  content((0.4 * sx + 0.08, n(0.4) * sy + 0.1), anchor: "south-west", lab(fill: c.blue)[$n(lambda)$])
  content((0.85 * sx + 0.08, (n1 + sl * (0.85 - l1)) * sy + 0.04), anchor: "north-west", lab(size: 8pt, fill: c.orange)[接線])
  content((2.3, -0.75), anchor: "north", lab[(a)　屈折率と波長])
  // (b)
  group({
    translate((7.2, 0))
    let (kx, wy) = (2.2, 2.75)
    let w(k) = k - 0.18 * k * k
    let k1 = 1.4
    let w1 = w(k1)
    let vg = 1 - 0.36 * k1
    line((-0.2, 0), (4.85, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((0, -0.2), (0, 3.95), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((4.9, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$k$])
    content((0, 4.0), anchor: "south", lab(size: 8pt, fill: c.sub)[$omega$])
    line((0, 0), (1.78 * kx, 1.78 * w1 / k1 * wy), stroke: (paint: c.green, thickness: 1.1pt, dash: "dashed"))
    curve(k => (k * kx, w(k) * wy), 0, 2.0, n: 80, stroke: (paint: c.blue, thickness: 1.4pt))
    line((0.55 * kx, (w1 + vg * (0.55 - k1)) * wy), (2.05 * kx, (w1 + vg * (2.05 - k1)) * wy), stroke: (paint: c.orange, thickness: 1.2pt))
    circle((k1 * kx, w1 * wy), radius: 0.06, fill: c.ink, stroke: none)
    content((1.78 * kx - 0.1, 1.78 * w1 / k1 * wy + 0.06), anchor: "south", lab(size: 8pt, fill: c.green)[傾き $v_"p"$])
    content((0.62 * kx + 0.1, (w1 + vg * (0.62 - k1)) * wy + 0.16), anchor: "south-east", lab(size: 8pt, fill: c.orange)[傾き $v_"g"$])
    content((2.0 * kx + 0.06, w(2.0) * wy - 0.1), anchor: "north-west", lab(fill: c.blue)[$omega(k)$])
    content((2.3, -0.75), anchor: "north", lab[(b)　角振動数と波数])
  })
})

#solution([10], level: "kihon", title: [接線で読む群屈折率], aim: [微分の入った式を、グラフの接線として読むこと。式のない測定値から、群屈折率を見積もること。], fuda: "23-7, 1-2", back: [第7節の光の群速度と「波長で書く」、第1巻第2節の接線の傾き])[
  #plan[(1) は、接線の式を書いて $lambda = 0$ を入れます。(2) は、接線の傾きの代わりに、両どなりの点を結んだ直線の傾きを使います。

  (3) では、曲線の上の点と原点を結ぶ直線の傾きが $omega \/ k = c \/ n$ です。$n$ が変わると、この傾きがどう変わるかを追います。]
  #solve[
    #strong[(1)]　$lambda = lambda_1$ での傾きを $s = upright(d) n \/ upright(d) lambda$ とします。接線は、点 $(lambda_1, n(lambda_1))$ を通る傾き $s$ の直線なので、高さは
    $ n(lambda_1) + s (lambda - lambda_1) $
    です。$lambda = 0$ を入れると
    $ n(lambda_1) - lambda_1 s = n(lambda_1) - lambda_1 (upright(d) n) / (upright(d) lambda) $
    で、これは $lambda_1$ での群屈折率です（図1(a)）。

    正常分散では、曲線は右下がりで、$s < 0$ です。接線を左へたどると、縦軸に着くまで上がり続けるので、縦軸と交わる高さは $n(lambda_1)$ より上にあります。上がる分が、$n_"g"$ と $n$ の差です。
    #kotae[接線の $lambda = 0$ での高さは $n(lambda_1) - lambda_1 upright(d) n \/ upright(d) lambda = n_"g"$。\ 右下がりの接線は左へ行くほど高くなるので、$n_"g" > n$。]

    #zu([1], fig-k10, [どちらも、変わり方を大げさに描いた。(a) 接線（橙）が縦軸と交わる高さが、群屈折率。(b) 原点と結ぶ直線（緑の破線）の傾きが位相速度、接線（橙）の傾きが群速度。])

    #strong[(2)]　550 nm の両どなりは 500 nm と 600 nm です。2点を結ぶ直線の傾きは
    $ (1.3323 - 1.3360) / (600 - 500) = -3.7 times 10^(-5) space "nm"^(-1) $
    です。これを接線の傾きとみなすと、群屈折率は
    $ n_"g" = 1.3339 + 550 times 3.7 times 10^(-5) = 1.3339 + 0.02035 approx 1.354 $
    です。位相速度は $c \/ n$、群速度は $c \/ n_"g"$ なので、比は次のようになります。
    $ v_"g" / v_"p" = n / n_"g" = 1.3339 / 1.354 approx 0.985 $
    #kotae[傾きは $-3.7 times 10^(-5) space "nm"^(-1)$、群屈折率は 1.354。群速度は位相速度の 98.5%。]

    #strong[(3)]　曲線の上の点 $(k, omega)$ と原点を結ぶ直線の傾きが、位相速度 $omega \/ k = c \/ n$ です。その点での接線の傾きが、群速度 $upright(d) omega \/ upright(d) k$ です。

    正常分散では、$omega$ が大きいほど $n$ が大きいので、原点と結ぶ直線の傾き $c \/ n$ は、曲線を先へたどるほど小さくなります。だから曲線は、先へ行くほど寝てくる形です（図1(b)）。

    曲線の上の1点をとり、原点と結ぶ直線を引きます。その点より手前では、曲線の点と原点を結ぶ傾きがもっと大きいので、曲線は直線より上にあります。その点より先では、曲線は直線より下にあります。曲線は、この点で直線を上から下へ横切るので、接線は直線より寝ています。つまり、群速度は位相速度より小さくなります。
    #kotae[位相速度は原点と結ぶ直線の傾き、群速度は接線の傾き。\ 曲線は、原点と結ぶ直線を上から下へ横切るので、接線の傾きのほうが小さい。]
  ]
  #verify(
    limit: [分散がなければ、$n(lambda)$ は水平な直線で、接線も同じ高さで縦軸と交わり、$n_"g" = n$ です。$omega$ と $k$ のグラフは原点を通る直線になり、接線と重なるので、群速度と位相速度は等しくなります。],
    number: [(2) の傾きを片側だけで見積もると、500〜550 nm で $-4.2 times 10^(-5) space "nm"^(-1)$、550〜600 nm で $-3.2 times 10^(-5) space "nm"^(-1)$ です。550 nm での接線の傾きは、この2つのあいだにあるはずで、使った値はちょうど平均です。屈折率の最後のけたの読みが 0.00005 ずれると、群屈折率は、最大で 0.0006 ほど変わります。],
  )
  #pitfall[
    - 測った範囲だけの、500 nm から始まるグラフを描き、接線がグラフの左端と交わる高さを群屈折率とする→読むのは $lambda = 0$ での高さです。→この読み方だと $1.3339 + 50 times 3.7 times 10^(-5) approx 1.336$ となります。500 nm の屈折率とほとんど同じ値で、グラフをどこから描き始めるかで答えが変わってしまうので、気づけます。
    - $n_"g" = n + lambda upright(d) n \/ upright(d) lambda$ と、符号をまちがえる→プラスになるのは、$omega$ で微分する形 $n + omega upright(d) n \/ upright(d) omega$ です。→群屈折率が 1.314 になり、正常分散なのに群速度が位相速度より大きくなるので、気づけます。
  ]
  #further[$n(lambda)$ の曲線がまっすぐに見えるところ（曲がる向きが入れかわるところ）では、波長を少し変えても接線が動かず、群屈折率が変わりません。いろいろな波長の成分が同じ速さで進むので、パルスが広がりにくくなります。通信用の光ファイバーで大事な波長です。]
]
