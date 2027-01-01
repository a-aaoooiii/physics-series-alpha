#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：横軸 1/T、縦軸 ln P の略図。傾きの差は実際より大きく描く（実際の比は 5.1 : 4.5）
#let fig9 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.15, 0), (8.6, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.15), (0, 4.75), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((8.66, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$1 \/ T$])
  content((0, 4.8), anchor: "south", lab(size: 8pt, fill: c.sub)[$ln P$])
  let (x3, y3) = (3.4, 3.4)
  let wat(x) = y3 - 0.22 * (x - x3)
  let ice(x) = y3 - 0.58 * (x - x3)
  let L(f, a, b, col, d, w) = line((a, f(a)), (b, f(b)), stroke: (paint: col, thickness: w, dash: d))
  L(wat, 0.5, x3, c.blue, "solid", 1.5pt)
  L(wat, x3, 8.3, c.blue, "dashed", 1.1pt)
  L(ice, 1.5, x3, c.orange, "dashed", 1.1pt)
  L(ice, x3, 8.3, c.orange, "solid", 1.5pt)
  // 三重点と 263 K
  line((x3, y3), (x3, 0), stroke: (paint: c.line, thickness: 0.6pt, dash: "dotted"))
  circle((x3, y3), radius: 0.08, fill: c.red, stroke: none)
  content((x3 + 0.08, y3 + 0.12), anchor: "south-west", lab(fill: c.red)[三重点])
  let xa = 6.7
  line((xa, wat(xa)), (xa, 0), stroke: (paint: c.line, thickness: 0.6pt, dash: "dotted"))
  line((xa, ice(xa)), (xa, wat(xa)), stroke: 2.4pt + c.green)
  circle((xa, wat(xa)), radius: 0.075, fill: c.blue, stroke: none)
  circle((xa, ice(xa)), radius: 0.075, fill: c.orange, stroke: none)
  content((xa + 0.05, wat(xa) + 0.12), anchor: "south-west", lab(fill: c.blue)[$P_"水"$])
  content((xa - 0.08, ice(xa) - 0.1), anchor: "north-east", lab(fill: c.orange)[$P_"氷"$])
  content((xa + 0.14, (wat(xa) + ice(xa)) / 2 + 0.02), anchor: "west", lab(size: 8pt, fill: c.green)[(3) の水蒸気])
  content((x3, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$1 \/ T_3$])
  content((xa, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$1 \/ (263 "K")$])
  content((0.5, 3.3), anchor: "north-west", lab(fill: c.blue)[液体の水と共存])
  content((2.1, ice(1.85) + 0.02), anchor: "south-west", lab(fill: c.orange)[氷と共存])
  // 向き
  content((1.6, 0.42), lab(size: 8pt, fill: c.sub)[（温度が高い側）])
  content((5.0, 0.42), lab(size: 8pt, fill: c.sub)[（温度が低い側）])
})

#solution([9], level: "kihon", title: [雲の中で、氷の粒は水滴を食べて育つ], aim: [2本の共存する線の上下から、同じ温度での3つの化学ポテンシャルの大小を読み、物質の移る向きを言い当てること。], fuda: "33-6, 33-7", back: [第6節の相平衡の条件と物質の移る向き、第7節の蒸気圧の式])[
  #plan[$1 \/ T$ で微分すると傾きが一定になるので、2本とも直線です。三重点では、氷・水・水蒸気が共存するので、2本はここで交わります。あとは傾きの大小だけで、上下が決まります。(3) では、圧力を上げると水蒸気の $mu$ が上がることを使って、3つの $mu$ を同じものさしに並べます。]
  #solve[
    #strong[(1)]　横軸の量を $u = 1 \/ T$ とおくと、$dif u = -upright(d) T \/ T^2$、つまり $dif T = -T^2 dif u$ です。与えられた式に入れると
    $ (dif (ln P)) / (dif u) = L / (R T^2) dot (-T^2) = -L / R $
    で、傾きが一定の直線になります。氷との線では $L$ は昇華熱、液体の水との線では蒸発熱です。三重点では3つの相が共存するので、2本の線は、三重点で交わります。

    昇華熱のほうが大きいので、氷との線のほうが、右下がりが急です。右へ行くほど温度が低いので、三重点より低い温度では、液体の水との線が上にあります（図1）。
    #zu([1], fig9, [水蒸気が、氷と共存する線（橙）と、液体の水と共存する線（青）。実線は、その温度で安定なほうの相との線、破線はその延長。傾きの差は、実際より大きく描いてある。])
    #kotae[傾きは $-L \/ R$。$L$ は、氷との線では昇華熱、液体の水との線では蒸発熱。\ 三重点より低い温度では、液体の水との線が上（$P_"水" > P_"氷"$）。]

    #strong[(2)]　三重点の圧力を $P_3$ とします。それぞれの直線の式は
    $ ln P_"水" / P_3 = -L_"蒸" / R (1 / T - 1 / T_3), quad ln P_"氷" / P_3 = -L_"昇" / R (1 / T - 1 / T_3) $
    です（$L_"蒸"$ は蒸発熱、$L_"昇"$ は昇華熱）。引き算すると $P_3$ が消え、潜熱は差だけが残ります。昇華熱は、融解熱と蒸発熱の和なので
    $ ln P_"水" / P_"氷" = (L_"昇" - L_"蒸") / R (1 / T - 1 / T_3) = L_"融" / R (1 / T - 1 / T_3) $
    で、融解熱だけで決まります。値を入れます。
    $ (6.0 times 10^3) / 8.314 times 1.414 times 10^(-4) approx 0.102, quad P_"水" / P_"氷" = ee^(0.102) approx 1.11 $
    #kotae[$P_"水" \/ P_"氷" = exp[(L_"融" \/ R)(1 \/ T - 1 \/ T_3)] approx 1.11$。]

    #strong[(3)]　温度は、どれも 263 K です。氷と水の体積を無視するので、$dif mu = v dif P$ から、氷と水滴の $mu$ は圧力によりません。氷の $mu$ は、圧力 $P_"氷"$ の水蒸気の $mu$ に等しく、水滴の $mu$ は、圧力 $P_"水"$ の水蒸気の $mu$ に等しい、というのが、共存する圧力の意味です。

    水蒸気の $mu$ は、圧力を上げると上がります。$P_"氷" < P < P_"水"$ なので、3つは次の順に並びます。
    $ mu_"氷" < mu_"水蒸気" < mu_"水滴" $
    温度が等しいとき、物質は $mu$ の高いほうから低いほうへ移ります。水滴からは水が蒸発し、氷の表面では水蒸気が氷になります。水滴は小さくなり、氷の粒は育ちます。水滴と氷が触れ合っていなくても、水蒸気を通って、水が移るのです。
    #kotae[$mu_"氷" < mu_"水蒸気" < mu_"水滴"$。水は、水滴から水蒸気へ、水蒸気から氷へ移る。\ 水滴は蒸発して小さくなり、氷の粒は育つ。]
  ]
  #verify(
    limit: [温度を三重点に近づけると、$1 \/ T - 1 \/ T_3$ が0に近づき、比は1に近づきます。0 ℃ のすぐ下では、氷の育ち方は遅くなります。],
    number: [水滴と氷の $mu$ の差を、2通りで計算します。水蒸気の圧力の比から求めると
      $ R T ln P_"水" / P_"氷" = 8.314 times 263 times 0.102 "J/mol" approx 2.2 times 10^2 "J/mol" $
      です。三重点で差が0であることと、傾きの差が融解熱で決まることから求めても
      $ L_"融" (1 - T / T_3) = 6.0 times 10^3 times 0.0372 "J/mol" approx 2.2 times 10^2 "J/mol" $
      で、一致します。],
  )
  #pitfall[
    #slip([(2) に、融解熱でなく蒸発熱を入れる], [比を決めるのは、2本の線の傾きの差です。蒸発熱を入れると、三重点の圧力と $P_"水"$ との比になります。], [指数が $0.77$ となり、比は約 2.1 です。2本の傾きは1割ほどしか違わないのに、2倍も開くのは大きすぎます。])
    #slip([(3) で「$-10$ ℃ なのだから、水滴はその場で凍るだけで、蒸発はしない」とする], [水滴のまわりの水蒸気の圧力が $P_"水"$ より低ければ、温度が 0 ℃ より低くても、水滴は蒸発します。], [水滴と水蒸気の $mu$ を比べます。$P < P_"水"$ なら、水蒸気のほうが低くなります。])
  ]
  #further[水滴だけの雲では、水蒸気の圧力は $P_"水"$ に落ち着きます。そこへ氷の粒が1つできると、氷にとっては1割ほど水蒸気が多すぎる状態なので、急に育って、重くなって落ちます。冷たい雲から雨や雪が降る道すじの1つです。]
]
