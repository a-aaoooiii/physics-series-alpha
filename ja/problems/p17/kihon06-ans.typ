#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：静電ポテンシャル（E0 d = 1.0×10³ V を単位）。x < 0：x、0〜d：−(2x − x²)、d〜2d：−1、x > 2d：−1 − (x − 2)
#let fig-k06a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.9, 0.88)
  let st = (paint: c.sub, thickness: 0.5pt)
  rect((0, -2.35 * sy), (sx, 0.25 * sy), fill: c.blue-l, stroke: none)
  line((-1.25 * sx, 0), (3.35 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -2.35 * sy), (0, 0.55 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.4 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 0.6 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[$phi$])
  for (x, t) in ((-1, [$-d$]), (1, [$d$]), (2, [$2 d$]), (3, [$3 d$])) {
    line((x * sx, -0.06), (x * sx, 0.06), stroke: st)
    content((x * sx, 0.12), anchor: "south", lab(size: 8pt, fill: c.sub, t))
  }
  let g = (paint: c.blue, thickness: 1.5pt)
  line((-1.15 * sx, -1.15 * sy), (0, 0), stroke: g)
  fplot(x => -(2 * x - x * x), 0, 1, sx: sx, sy: sy, n: 40, stroke: g)
  line((sx, -sy), (2 * sx, -sy), (3.2 * sx, -2.2 * sy), stroke: g)
  for (x, y, t, an, dx, dy) in (
    (-1, -1, [$-1.0 times 10^3$~V], "north-west", 0.05, -0.1),
    (1, -1, [$-1.0 times 10^3$~V], "north", 0.55, -0.12),
    (3, -2, [$-2.0 times 10^3$~V], "east", -0.15, -0.05),
  ) {
    circle((x * sx, y * sy), radius: 0.06, fill: c.ink, stroke: none)
    content((x * sx + dx, y * sy + dy), anchor: an, lab(size: 8pt, t))
  }
  circle((2 * sx, -sy), radius: 0.06, fill: c.ink, stroke: none)
  circle((0, 0), radius: 0.06, fill: c.ink, stroke: none)
  content((2.1 * sx, -0.78 * sy), anchor: "west", lab(size: 8pt, fill: c.red)[折れる])
  content((-0.14, 0.17), anchor: "south-east", lab(size: 8pt, fill: c.red)[折れる])
  content((0.5 * sx, -2.12 * sy), lab(size: 8pt, fill: c.blue)[下に凸])
})

#solution([6], level: "kihon", title: [電場のグラフから、電荷を読みとる], aim: [電場の「跳び」から面電荷、「傾き」から広がった電荷、「面積」からポテンシャルの差を読みとること。], fuda: "17-5, 17-6, 17-7", back: [第5節の平面対称な電荷、第6節のガウスの法則の微分形と電場の跳び、第7節の静電ポテンシャル])[
  #plan[電場が $x$ 成分だけで、$x$ だけで決まるとき、ガウスの法則の微分形は $dif E_x \/ upright(d) x = rho \/ epsilon_0$ になります。グラフの傾きが、広がった電荷の密度を教えてくれます。グラフが跳ぶところには面電荷があり、跳びの大きさは $sigma \/ epsilon_0$ です。

  $phi$ のグラフは、傾きが $-E_x$ になるように描きます。$phi$ の変化は、$E_x$ のグラフの面積の $-1$ 倍です。]
  #solve[
    #strong[(1)]　左から順に読みます。跳ぶところでは「右側の値$-$左側の値」に、傾いたところでは傾きに、$epsilon_0$ をかけます。
    - $x = 0$ の面：跳びは $2 E_0 - (-E_0) = 3 E_0$ なので、面電荷密度は $3 epsilon_0 E_0$ です。
    - $0 < x < d$：傾きは $(0 - 2 E_0) \/ d = -2 E_0 \/ d$ なので、電荷密度は $-2 epsilon_0 E_0 \/ d$ です。どこでも同じ、負の値です。
    - $x = 2 d$ の面：跳びは $E_0 - 0 = E_0$ なので、面電荷密度は $epsilon_0 E_0$ です。

    ほかの場所では、傾きが0なので電荷はありません。$x = d$ では、グラフは折れているだけで跳んでいないので、面電荷はありません。

    数値は、$epsilon_0 E_0 = 8.85 times 10^(-7) space "C/m"^2$ をもとに計算すると
    $ 3 epsilon_0 E_0 = 2.7 times 10^(-6) space "C/m"^2, quad -(2 epsilon_0 E_0) / d = -1.8 times 10^(-4) space "C/m"^3 $
    となり、$x = 2 d$ の面は $8.9 times 10^(-7) space "C/m"^2$ です。
    #kotae[$x = 0$ の面に、面電荷 $3 epsilon_0 E_0 = 2.7 times 10^(-6) space "C/m"^2$。\ $0 < x < d$ に、一様に広がった電荷 $-2 epsilon_0 E_0 \/ d = -1.8 times 10^(-4) space "C/m"^3$。\ $x = 2 d$ の面に、面電荷 $epsilon_0 E_0 = 8.9 times 10^(-7) space "C/m"^2$。]

    #strong[(2)]　広がった電荷は、1 m² あたりでは、密度に厚さ $d$ をかけて $-2 epsilon_0 E_0$ です。すべて足すと、合計が求まります。
    $ 3 epsilon_0 E_0 - 2 epsilon_0 E_0 + epsilon_0 E_0 = 2 epsilon_0 E_0 $

    次に、断面積 $A$ の円柱を、$x$ 軸にそって、左の端の外（$x < 0$）から右の端の外（$x > 2 d$）まで置きます。側面では電場が面にそうので、流束は0です。右の面からは $E_0 A$ が出ていきます。左の面では、外向きが $x$ の負の向きで、電場も負の向きなので、やはり $E_0 A$ が出ていきます。

    正味の流束は $2 E_0 A$ で、ガウスの法則から、中の電荷は $2 epsilon_0 E_0 A$ です。円柱の中で電荷がどう並んでいるかは、使っていません。だから、両端の電場だけで合計がわかります。
    #kotae[両端の面を通る流束は、中の電荷の合計だけで決まる。合計は $2 epsilon_0 E_0$。]

    #strong[(3)]　$E_x = -upright(d) phi \/ upright(d) x$ なので、$phi$ のグラフの傾きは $-E_x$ です。
    - $x < 0$：傾きは $+E_0$ で一定です。右上がりの直線で、$x = 0$ で0になります。
    - $0 < x < d$：傾きは $-2 E_0$ から始まり、0へ近づきます。急に下がり始め、だんだんゆるやかになります。
    - $d < x < 2 d$：傾きが0なので、平らです。
    - $x > 2 d$：傾きは $-E_0$ で一定です。右下がりの直線です。

    $0 < x < d$ で下がる量は、$E_x$ のグラフの三角形の面積と同じで、値は次のとおりです。
    $ 1 / 2 times 2 E_0 times d = E_0 d = 1.0 times 10^5 times 1.0 times 10^(-2) = 1.0 times 10^3 "V" $
    だから、$x = d$ と $2 d$ では $-1.0 times 10^3$~V です。$2 d$ から $3 d$ までに、さらに $E_0 d$ だけ下がって、$x = 3 d$ では $-2.0 times 10^3$~V になります。左側の $x = -d$ では、$x = 0$ より $E_0 d$ だけ低い $-1.0 times 10^3$~V です。

    折れるのは、傾きが急に変わるところ、つまり面電荷のある $x = 0$ と $x = 2 d$ です。$x = d$ では傾きがどちら側から見ても0で、なめらかにつながります。
    #kotae[グラフは図2。$phi$ は $x = -d$、$d$、$2 d$ で $-1.0 times 10^3$~V、$3 d$ で $-2.0 times 10^3$~V。\ $x = 0$ と $2 d$ で折れ、$0 < x < d$ で曲がり、$d < x < 2 d$ で平ら。]
    #zu([2], fig-k06a, [静電ポテンシャル。面電荷のところで折れ、負の電荷のところ（うすい青）で下に凸に曲がる。])

    #strong[(4)]　陽子のポテンシャルエネルギーは $e phi$ です。$3 d$ から左へ進むと $phi$ は上がり、いちばん高いのは $x = 0$ の $phi = 0$ です。運動エネルギーは、$x = 0$ に着くまでに $e (phi(0) - phi(3 d))$ だけ減るので、これより大きければ、$x = 0$ をこえられます。
    $ e (0 - (-2.0 times 10^3 "V")) = 2.0 times 10^3 "eV" = 2.0 "keV" $
    $x = 0$ をこえると、$x < 0$ の電場は左向きなので、陽子は左へ押されて、そのまま遠ざかります。
    #kotae[2.0 keV より大きい運動エネルギー。]
  ]
  #verify(
    unit: [$epsilon_0 E_0$ は、C²/(N·m²) に N/C をかけたものなので C/m² で、面電荷密度の単位です。長さ $d$ で割ると C/m³ になります。],
    number: [数値でも足してみます。広がった電荷は、密度に厚さ 0.010 m をかけると、1 m² あたり $-1.77 times 10^(-6)$~C です。合計は
      $ (2.66 - 1.77 + 0.89) times 10^(-6) = 1.78 times 10^(-6) "C" $
      で、$2 epsilon_0 E_0 = 1.77 times 10^(-6)$~C と、丸めの範囲で合います。],
  )
  #pitfall[
    #slip([(1) で、$x = 0$ の面電荷を、右側の値だけを見て $2 epsilon_0 E_0$ とする], [面電荷が決めるのは、電場の値ではなく、両側の電場の差です。左側の $-E_0$ も数えます。], [合計が $2 - 2 + 1 = 1$ で $epsilon_0 E_0$ になり、両端の電場から求めた $2 epsilon_0 E_0$ と合いません。])
    #slip([(1) で、$0 < x < d$ は $E_x > 0$ だから、電荷も正とする], [電荷密度を決めるのは、電場の値ではなく傾きです。右下がりなので、電荷は負です。], [合計が $3 + 2 + 1 = 6$ で $6 epsilon_0 E_0$ になり、やはり $2 epsilon_0 E_0$ と合いません。])
    #slip([(3) で、$d < x < 2 d$ は電場が0だから $phi = 0$ とする], [電場が0のところで言えるのは、$phi$ が一定であることだけです。値は、となりとつながるように決まります。], [$x = d$ で $phi$ が $-1.0 times 10^3$~V から0へ跳んでしまいます。(4) の答えも、半分の 1.0 keV になります。])
  ]
  #further[両端の電場だけでは、$2 epsilon_0 E_0$ の面電荷が1枚あるだけの場合と見分けられません。ポテンシャルの差まで測ると、もう少しわかります。$phi(3 d) - phi(-d) = -E_0 d$ と同じ差をつくる1枚の面の位置は、$x = d \/ 2$ です。これは、電荷を重みにした、位置の平均 $(3 times 0 - 2 times d \/ 2 + 1 times 2 d) \/ 2$ と同じです。]
]
