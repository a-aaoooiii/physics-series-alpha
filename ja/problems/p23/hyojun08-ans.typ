#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：n = A + B/λ² − Cλ²（青の破線）と n_g = A + 3B/λ² + Cλ²（橙）。横軸 0.9〜1.8 μm、縦軸 1.440〜1.465
#let fig-ng = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (A, B, C) = (1.450, 0.00289, 0.00300)
  let sx = 9.0
  let sy = 150
  let X(l) = (l - 0.85) * sx
  let Y(v) = (v - 1.440) * sy
  let st = (paint: c.sub, thickness: 0.5pt)
  let n(l) = A + B / (l * l) - C * l * l
  let g(l) = A + 3 * B / (l * l) + C * l * l
  line((-0.1, 0), (X(1.85), 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.1), (0, Y(1.466)), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((X(1.85) + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$lambda$（μm）])
  content((0, Y(1.466) + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[屈折率・群屈折率])
  for (l, tx) in ((0.9, [0.9]), (1.1, [1.1]), (1.3038, [1.30]), (1.55, [1.55]), (1.8, [1.8])) {
    line((X(l), -0.06), (X(l), 0.06), stroke: st)
    content((X(l), -0.12), anchor: "north", lab(size: 8pt)[#tx])
  }
  for (v, tx) in ((1.440, [1.440]), (1.445, [1.445]), (1.450, [1.450]), (1.455, [1.455]), (1.460, [1.460])) {
    line((-0.06, Y(v)), (0.06, Y(v)), stroke: st)
    content((-0.12, Y(v)), anchor: "east", lab(size: 8pt, fill: c.sub)[#tx])
  }
  let lm = calc.pow(3 * B / C, 0.25)
  line((X(lm), 0), (X(lm), Y(g(lm))), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  line((X(1.55), 0), (X(1.55), Y(g(1.55))), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  curve(l => (X(l), Y(n(l))), 0.9, 1.8, n: 120, stroke: (paint: c.blue, thickness: 1.4pt, dash: "dashed"))
  curve(l => (X(l), Y(g(l))), 0.9, 1.8, n: 120, stroke: (paint: c.orange, thickness: 1.5pt))
  circle((X(lm), Y(g(lm))), radius: 0.07, fill: c.red, stroke: none)
  circle((X(1.55), Y(g(1.55))), radius: 0.06, fill: c.ink, stroke: none)
  content((X(lm), Y(g(lm)) + 0.14), anchor: "south", lab(size: 8pt, fill: c.red)[いちばん小さい（傾き0）])
  content((X(1.02), Y(g(1.02)) - 0.12), anchor: "north-east", lab(size: 8.5pt, fill: c.orange)[$n_"g"$])
  content((X(1.02), Y(n(1.02)) + 0.1), anchor: "south-west", lab(size: 8.5pt, fill: c.blue)[$n$])
})

#solution([8], level: "hyojun", title: [パルスが広がらない波長を探す], aim: [2つの共鳴をもつ模型から屈折率の簡単な式を作り、群屈折率の値と傾きが、パルスの速さと広がりを別々に決めることを、数で確かめること。], fuda: "23-6, 23-7", back: [第6節のローレンツ模型、第7節の群屈折率とパルスの広がり、第2巻第1節の1次の近似、第2巻第4節のテイラー展開])[
  #plan[
    角振動数の比を波長の比に直して、小さい量で展開します。紫外線の共鳴では $lambda_upright(u) \/ lambda$、赤外線の共鳴では $lambda \/ lambda_upright(i)$ が小さい量です。

    到着時刻の差は、群屈折率の差で決まります。波長の差が小さいときは、まず傾き（1階微分）を見ます。傾きが0のところでは、次の2階微分の項が残ります。
  ]
  #solve[
    #strong[(1)]　$omega = 2 pi c \/ lambda$ なので、$omega \/ omega_0$ は、共鳴の波長と $lambda$ の比に等しくなります。紫外線の共鳴では $lambda_upright(u) \/ lambda$、赤外線の共鳴では $lambda_upright(i) \/ lambda$ です。
    $ n^2 = 1 + S_upright(u) / (1 - lambda_upright(u)^2 \/ lambda^2) + S_upright(i) / (1 - lambda_upright(i)^2 \/ lambda^2) $

    1つ目の分数では $lambda_upright(u)^2 \/ lambda^2$ が小さいので、1次の近似 $1 \/ (1 - x) approx 1 + x$ を使います。2つ目の分数では $lambda_upright(i)^2 \/ lambda^2$ が1よりずっと大きいので、分母の1を無視できます。
    $ S_upright(u) / (1 - lambda_upright(u)^2 \/ lambda^2) approx S_upright(u) + (S_upright(u) lambda_upright(u)^2) / lambda^2, quad S_upright(i) / (1 - lambda_upright(i)^2 \/ lambda^2) approx -(S_upright(i) lambda^2) / lambda_upright(i)^2 $

    $A = sqrt(1 + S_upright(u))$ とおくと
    $ n^2 approx A^2 + (S_upright(u) lambda_upright(u)^2) / lambda^2 - (S_upright(i) lambda^2) / lambda_upright(i)^2 $
    です。後ろの2つの項は $A^2$ よりずっと小さいので、まとめて $h$ と書くと、1次の近似 $sqrt(A^2 + h) approx A + h \/ (2 A)$ が使えて
    $ n approx A + (S_upright(u) lambda_upright(u)^2) / (2 A) times 1 / lambda^2 - S_upright(i) / (2 A lambda_upright(i)^2) times lambda^2 $
    です。これが求める形です。

    符号の理由を考えます。このガラスを通る光の角振動数は、紫外線の共鳴より低いので、そちらの粒子（電子）は、電場の力の向きにそのまま動き、比誘電率を増やします。増える量は、波長が短くて共鳴に近いほど大きくなります。

    一方、赤外線の共鳴よりは高いので、そちらの粒子（重いイオン）は力の変化に遅れ、力と逆の向きに動きます。このため比誘電率を減らし、減る量は、波長が長くて共鳴に近いほど大きくなります。
    #kotae[$A = sqrt(1 + S_upright(u))$、$B = S_upright(u) lambda_upright(u)^2 \/ (2 A)$、$C = S_upright(i) \/ (2 A lambda_upright(i)^2)$。光の角振動数は、紫外線の共鳴より低く、赤外線の共鳴より高いので、2つの粒子の動く向きが逆になる。]

    #strong[(2)]　$upright(d) n \/ upright(d) lambda = -2 B \/ lambda^3 - 2 C lambda$ なので
    $ n_"g" = A + B / lambda^2 - C lambda^2 + (2 B) / lambda^2 + 2 C lambda^2 = A + (3 B) / lambda^2 + C lambda^2 $
    です。いちばん小さくなる波長は、微分が0になるところです。
    $ (dif n_"g") / (dif lambda) = -(6 B) / lambda^3 + 2 C lambda = 0, quad "つまり" quad lambda_upright(m)^4 = (3 B) / C $
    微分は、$lambda < lambda_upright(m)$ で負、$lambda > lambda_upright(m)$ で正なので、たしかに最小です。

    数を入れると $lambda_upright(m)^4 = 3 times 2.89 \/ 3.00 = 2.89$ です。$2.89 = 1.7^2$ なので、$lambda_upright(m)^2 = 1.7 space "μm"^2$、$lambda_upright(m) = sqrt(1.7) approx 1.30$~μm です。2つの項はそれぞれ
    $ (3 B) / lambda_upright(m)^2 = (3 times 2.89 times 10^(-3)) / 1.7 = 0.0051, quad C lambda_upright(m)^2 = 3.00 times 10^(-3) times 1.7 = 0.0051 $
    なので、群屈折率は $1.450 + 0.0051 + 0.0051 = 1.4602$ です。

    グラフを描くために、いくつかの波長で値を計算します。
    #align(center, table(columns: 6, align: center, inset: (x: 9pt, y: 5pt), stroke: 0.5pt + c.sub,
      [$lambda$（μm）], [0.9], [1.1], [1.30], [1.55], [1.8],
      [$n$], [1.4511], [1.4488], [1.4466], [1.4440], [1.4412],
      [$n_"g"$], [1.4631], [1.4608], [1.4602], [1.4608], [1.4624],
    ))
    $n$ は波長とともに減り続けます（正常分散）。$n_"g"$ は、1.30 μm を底とする浅い谷になります（図1）。
    #kotae[$n_"g" = A + 3 B \/ lambda^2 + C lambda^2$、$lambda_upright(m) = (3 B \/ C)^(1 \/ 4) approx 1.30$~μm、$n_"g" (lambda_upright(m)) = 1.4602$。グラフは図1。]

    #zu([1], fig-ng, [屈折率 $n$（青の破線）と群屈折率 $n_"g"$（橙）。$n_"g"$ は 1.30 μm でいちばん小さく、そこでは傾きが0。])

    #strong[(3)]　2つの光の到着時刻の差は、群屈折率の差を $Delta n_"g"$ として、$(L \/ c) abs(Delta n_"g")$ です。波長の差 1 nm、つまり $1.0 times 10^(-3)$~μm はとても小さいので、$Delta n_"g"$ は、1次の近似で（$n_"g"$ の傾き）×（波長の差）とします。

    1.55 μm では、傾きの2つの項は
    $ -(6 times 2.89 times 10^(-3)) / 3.72 approx -4.66 times 10^(-3), quad 2 times 3.00 times 10^(-3) times 1.55 = 9.30 times 10^(-3) $
    で、足すと約 $4.6 times 10^(-3) space "μm"^(-1)$ です。$Delta n_"g" approx 4.6 times 10^(-6)$ なので
    $ Delta t = (1.0 times 10^3) / (3.00 times 10^8) times 4.6 times 10^(-6) approx 1.5 times 10^(-11) "s" $
    で、約 15 ps です。傾きが正なので、波長の長いほうが遅れて着きます。

    一方の波長が $lambda_upright(m)$ のときは、そこでの傾きが0なので、$lambda_upright(m)$ のまわりのテイラー展開の2次の項を使います。2階微分は、$lambda_upright(m)^4 = 3 B \/ C$ を入れて
    $ (18 B) / lambda_upright(m)^4 + 2 C = 6 C + 2 C = 8 C = 0.024 space "μm"^(-2) $
    です。2次の項は
    $ Delta n_"g" approx 1 / 2 times 0.024 times (1.0 times 10^(-3))^2 = 1.2 times 10^(-8) $
    で、時刻の差は
    $ Delta t = (1.0 times 10^3) / (3.00 times 10^8) times 1.2 times 10^(-8) = 4.0 times 10^(-14) "s" $
    です。0.04 ps で、1.55 μm のときの約400分の1です。
    #kotae[1.55 μm では約 15 ps。1.30 μm では1次の項が消え、2次の項の約 0.04 ps だけが残る。]

    #strong[(4)]　正しくありません。1.30 μm のパルスが 1 km を進む時間と、真空の場合の時間は
    $ (1.0 times 10^3 times 1.4602) / (3.00 times 10^8) approx 4.87 times 10^(-6) "s", quad (1.0 times 10^3) / (3.00 times 10^8) approx 3.33 times 10^(-6) "s" $
    です。ガラスの中では約 1.5 μs 遅れます。(3) の 0.04 ps とは、比べものにならない大きさです。

    パルスの速さ $c \/ n_"g"$ は、$n_"g"$ のグラフの高さ（値）で決まります。広がりは、パルスに含まれる少しずつ違う波長の光が、そろって着くかどうかなので、グラフの傾きで決まります。1.30 μm では傾きが0なので、近くの波長の光が同じ速さで進み、広がりません。しかし高さは 1.4602 で、真空の1よりずっと大きいので、そろって遅く進みます。

    この式が使える範囲では、1.30 μm の光がいちばん速いのも事実です。ただし、広がらないのは、いちばん速いからではなく、傾きが0だからです。かりに $n_"g"$ のグラフに山があれば、その頂上の波長は、近くの波長の中でいちばん遅いのに、やはり広がりません。
    #kotae[正しくない。1 km で、真空より約 1.5 μs 遅れる。速さは $n_"g"$ のグラフの高さで、広がりは傾きで決まる。]
  ]
  #verify(
    unit: [$B \/ lambda^2$ は μm² を μm² で割り、$C lambda^2$ は $"μm"^(-2)$ に μm² をかけるので、どちらも単位のない数です。$3 B \/ C$ は μm⁴ で、$lambda_upright(m)^4$ と合います。],
    limit: [赤外線の共鳴がなければ（$C -> 0$）、$n_"g" = A + 3 B \/ lambda^2$ で、波長とともに減り続けます。$lambda_upright(m)$ は限りなく大きくなり、広がらない波長はなくなります。2つの共鳴にはさまれていることが大切です。],
    number: [$lambda_upright(m)$ から 1.55 μm まで 0.25 μm 動かすと、$n_"g"$ は 1.4602 から 1.4608 へ、約 0.0006 増えます。傾きは0から $4.6 times 10^(-3) space "μm"^(-1)$ まで増えるので、その平均の約 $2.3 times 10^(-3)$ に 0.25 をかけた値と、ほぼ合います。],
  )
  #pitfall[
    #slip([赤外線の共鳴の項も $S_upright(i) (1 + lambda_upright(i)^2 \/ lambda^2)$ と展開する], [$1 \/ (1 - x) approx 1 + x$ は、$x$ が小さいときの近似です。ここでは $lambda_upright(i)^2 \/ lambda^2$ が1よりずっと大きいので、使えません。], [2つの項がどちらも $+1 \/ lambda^2$ の形になり、$n_"g"$ に最小がなくなります。(2) で波長が求められません。])
    #slip([$n$ の傾きが0の波長を探す], [パルスの到着時刻を決めるのは $n_"g"$ です。$n$ の傾きは、位相の進む速さが波長でどう違うかを表します。], [$-2 B \/ lambda^3 - 2 C lambda$ は、どの波長でも負で、0になりません。])
    #slip([1.30 μm では、到着時刻の差がちょうど0だと考える], [0になるのは1次の項だけです。], [$n_"g"$ のグラフの底は平らではなく、谷の形です。波長が 10 nm 違えば、差は 100 倍の約 4 ps になります。])
  ]
  #further[
    簡単な式なので、通信用の光ファイバーで測った値（1.55 μm で、1 km・1 nm あたり 17 ps ほど）とは少し違います。それでも、広がりがほとんど消える波長が 1.3 μm のあたりにあることは、本物の石英ガラスと合っています。進むにつれて広がる波のかたまりには、第38巻第10節「運動量表示と波束」で、粒子の波としてもう一度出会います。
  ]
]
