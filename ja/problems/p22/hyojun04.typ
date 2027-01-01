#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の第5節の手順4・5と例題「どれくらいの力か」は、板が引きこまれる力の大きさまで。ここはその力で板が行き来する運動を、エネルギー図と周期で調べ、電池を外したときの違いを問う。

// 図1：板（緑）が、極板（灰）の真ん中から右へ y だけずれている。極板の長さ L、間隔 d。電池につないだまま
#let fig-slab = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (L, h, y) = (4.6, 0.62, 1.15)
  let dm = (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35)
  rect((y, 0.03), (L + y, h - 0.03), fill: c.green-l, stroke: (paint: c.green, thickness: 0.9pt))
  rect((0, h), (L, h + 0.12), fill: c.sub, stroke: none)
  rect((0, -0.12), (L, 0), fill: c.sub, stroke: none)
  content((L / 2 + y + 0.62, h / 2), anchor: "west", lab(size: 8pt, fill: c.green)[誘電体の板])
  // 中心線
  line((L / 2, -0.45), (L / 2, h + 0.62), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line((L / 2 + y, -0.12), (L / 2 + y, h + 0.62), stroke: (paint: c.green, thickness: 0.5pt, dash: "dashed"))
  line((L / 2, h + 0.45), (L / 2 + y, h + 0.45), stroke: (paint: c.ink, thickness: 0.5pt), mark: dm)
  content((L / 2 + y / 2, h + 0.5), anchor: "south", lab[$y$])
  // L
  line((0, -0.62), (L, -0.62), stroke: (paint: c.ink, thickness: 0.5pt), mark: dm)
  line((0, -0.16), (0, -0.72), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  line((L, -0.16), (L, -0.72), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  content((L / 2, -0.67), anchor: "north", lab[$L$])
  // d
  line((L + y + 0.25, 0), (L + y + 0.25, h), stroke: (paint: c.ink, thickness: 0.5pt), mark: dm)
  content((L + y + 0.32, h / 2), anchor: "west", lab[$d$])
  // 電池
  line((0, h + 0.06), (-0.9, h + 0.06), (-0.9, h / 2 + 0.06), stroke: (paint: c.ink, thickness: 0.7pt))
  line((0, -0.06), (-0.9, -0.06), (-0.9, h / 2 - 0.06), stroke: (paint: c.ink, thickness: 0.7pt))
  line((-1.12, h / 2 + 0.06), (-0.68, h / 2 + 0.06), stroke: (paint: c.ink, thickness: 0.8pt))
  line((-1.0, h / 2 - 0.06), (-0.8, h / 2 - 0.06), stroke: (paint: c.ink, thickness: 1.6pt))
  content((-1.2, h / 2), anchor: "east", lab[$V$])
})

#problem([4], level: "hyojun", title: [板は、コンデンサーの中を行き来する], fuda: "22-5, 1-10", time: [35分], types: ([作図],))[
  長さ $L$、幅 $w$、間隔 $d$ の平行板コンデンサーを水平に置き、ポテンシャルの差 $V$ の電池につないだままにします。極板のあいだには、極板と同じ長さと幅で厚さ $d$、質量 $m$、比誘電率 $epsilon_upright(r)$ の誘電体の板があり、長さの向きになめらかに動けます。板の真ん中の、極板の真ん中からのずれを $y$ とします（図1、右向きを正）。板を $y = y_0$（$0 < y_0 < L$）まで引き出して、静かに放します。

  摩擦と空気の抵抗、端の効果は無視します。ポテンシャルの差が一定のとき、板が受ける $y$ の向きの力は、静電容量 $C(y)$ を使って $F = (V^2 \/ 2) dif C \/ upright(d) y$ と書けます（使ってよい）。

  #zu([1], fig-slab, [板（緑）が、極板（灰）の真ん中から右へ $y$ だけずれているところ。奥行きの幅は $w$。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　板が受ける力は、ずれの大きさによらず、いつも真ん中へ向かう一定の大きさであることを示し、その大きさ $F_0$ を求めなさい。],
    [(2)　「コンデンサーのエネルギー $C(y) V^2 \/ 2$ を、板のポテンシャルエネルギーとみればよい」という考えは誤りです。何が抜けているかを説明し、板のポテンシャルエネルギー $U(y)$ を、$U(0) = 0$ として求めなさい。また、エネルギー図を描いて、板が動く範囲と、いちばん大きな速さ $v_"max"$ を求めなさい。],
    [(3)　板が1往復する時間 $T$ を求めなさい。$y_0$ を4倍にすると、$T$ は何倍になりますか。また、$L = w = 0.20$~m、$d = 2.0$~mm、$V = 2.0 times 10^3$~V、$epsilon_upright(r) = 5$、$m = 0.14$~kg、$y_0 = 5.0$~cm として、$F_0$、$v_"max"$、$T$ の値を求めなさい（$epsilon_0 = 8.85 times 10^(-12)$~C/(V·m)）。],
    [(4)　(3) の数値で、板を放す瞬間に電池を外し、極板の電荷が変わらないようにします。板が真ん中を通るときの速さは、(3) の $v_"max"$ の何倍ですか（$sqrt(0.80) approx 0.89$）。その理由を、極板のポテンシャルの差の変わり方で説明しなさい。],
  )
]
