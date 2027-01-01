#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：S で見た輪。x の向きに 1/γ = 0.80 倍に縮む。下の辺は正、上の辺は負に帯電
#let fig-k02a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let w = 2.24
  let h = 2.8
  let st = (paint: c.sub, thickness: 0.5pt)
  rect((0, 0), (w, h), stroke: (paint: c.ink, thickness: 1.8pt))
  arr((0.72, 0), (1.52, 0), color: c.orange, w: 1.8pt, s: 0.7)
  arr((w, 0.95), (w, 1.85), color: c.orange, w: 1.8pt, s: 0.7)
  arr((1.52, h), (0.72, h), color: c.orange, w: 1.8pt, s: 0.7)
  arr((0, 1.85), (0, 0.95), color: c.orange, w: 1.8pt, s: 0.7)
  for k in range(5) {
    content((0.24 + 0.44 * k, -0.2), lab(size: 9pt, fill: c.red)[$+$])
    content((0.24 + 0.44 * k, h + 0.2), lab(size: 9pt, fill: c.blue)[$-$])
  }
  content((w / 2, -0.42), anchor: "north", lab(size: 8pt, fill: c.red)[$lambda = +5.0 times 10^(-9)$~C/m])
  content((w / 2, h + 0.42), anchor: "south", lab(size: 8pt, fill: c.blue)[$-5.0 times 10^(-9)$~C/m])
  content((w + 0.14, 2.35), anchor: "west", lab(size: 8pt)[中性])
  content((-0.14, 2.35), anchor: "east", lab(size: 8pt)[中性])
  arr((w / 2, 1.95), (w / 2, 0.85), color: c.green, w: 1.6pt, s: 0.7)
  content((w / 2 + 0.12, 1.4), anchor: "west", lab(size: 8.5pt, fill: c.green)[$bold(p)$])
  arr((w + 0.5, 1.3), (w + 1.7, 1.3), color: c.purple, w: 1.4pt, s: 0.7)
  content((w + 1.1, 1.12), anchor: "north", lab(size: 8pt, fill: c.purple)[$V = 0.60 c$])
  // 幅
  line((0, -1.0), (w, -1.0), stroke: st, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((w / 2, -1.06), anchor: "north", lab(size: 8pt, fill: c.sub)[4.0 cm])
  line((-1.15, 0), (-1.15, h), stroke: st, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((-1.22, h / 2), anchor: "east", lab(size: 8pt, fill: c.sub)[5.0 cm])
})

#solution([2], level: "kihon", title: [走る電流の輪：どこが帯電して見えるか], aim: [中性の導線でも、電流が運動の向きに流れる部分だけが帯電して見えることを、4元電流の変換から読みとること。], fuda: "31-1, 19-10", back: [第31巻第1節の4元電流の変換、第19巻第10節の磁気モーメント])[
  #plan[線密度と電流は、$rho$ と $J_x$ を導線の断面で足したものです。$x$ の向きの辺では、断面は運動に垂直なので、面積が変わりません。だから、変換の式の $rho$、$J_x$ を、そのまま線密度と電流に置きかえられます。$y$ の向きの辺では、断面の $x$ の向きの幅が縮むことに気をつけます。]
  #solve[
    #strong[(1)]　$gamma = 1 \/ sqrt(1 - 0.36) = 1.25$ です。下の辺では、S′ での線密度は0、電流は $+I$ です。断面で足した変換の式 $c lambda = gamma (c times 0 + beta I)$ を $c$ で割ると
    $ lambda = (gamma beta I) / c = (gamma V I) / c^2 = (1.25 times 0.60 times 2.0) / (3.0 times 10^8) "C/m" = 5.0 times 10^(-9) "C/m" $
    です。上の辺では電流が $-I$ なので、$-5.0 times 10^(-9)$~C/m です。右と左の辺では、$rho' = 0$、$J'_x = 0$ なので $rho = 0$ で、中性のままです。

    S では、$x$ の向きの辺の長さは $a \/ gamma = 5.0 \/ 1.25 = 4.0$~cm に縮んでいます。下の辺の電荷は、線密度に、この長さをかけて
    $ lambda a / gamma = (V I a) / c^2 = 5.0 times 10^(-9) "C/m" times 0.040 "m" = 2.0 times 10^(-10) "C" $
    です。$gamma$ は打ち消しあいます。上の辺の電荷は $-2.0 times 10^(-10)$~C なので、合計は0です。
    #kotae[下の辺 $+5.0 times 10^(-9)$~C/m、上の辺 $-5.0 times 10^(-9)$~C/m、右と左の辺は0。\ 電荷は下の辺 $+2.0 times 10^(-10)$~C、上の辺 $-2.0 times 10^(-10)$~C、輪全体で0。]

    #strong[(2)]　図2のように、輪は $x$ の向きに縮み、下の辺は正、上の辺は負に帯電します。電流の向きは、S′ と同じ反時計回りです。
    #zu([2], fig-k02a, [S で見た輪。緑の矢印は (3) の電気双極子モーメント $bold(p)$ の向き。])

    下の辺の、S で止まった断面を通る電流は $J_x = gamma J'_x$ から $gamma I = 2.5$~A です。断面が追いこす電荷は、1秒あたり $lambda V = 5.0 times 10^(-9) times 1.8 times 10^8 = 0.90$~C です。引き算すると
    $ gamma I - lambda V = gamma I (1 - V^2 / c^2) = I / gamma = 1.6 "A" $
    です（$1 - V^2 \/ c^2 = 1 \/ gamma^2$ を使いました）。

    右の辺では、$J_y = J'_y$ は変わりません。断面の $x$ の向きの幅が $1 \/ gamma$ に縮むので、電流は $I \/ gamma = 1.6$~A です。右の辺は中性なので、断面が追いこす電荷はありません。

    2つの値は同じです。角へ流れこむ電荷と流れ出る電荷が等しいので、角に電荷はたまりません。上の辺と左の辺も、向きが逆になるだけで同じです。
    #kotae[図2。輪と一緒に動く断面では、下の辺も右の辺も $I \/ gamma = 1.6$~A で、角に電荷はたまらない。]

    #strong[(3)]　$+Q$ と $-Q$（$Q = V I a \/ c^2$）が、$y$ の向きに $b$ だけ離れています。電気双極子モーメントは、負の電荷から正の電荷へ向くので、上の辺から下の辺へ、つまり $-y$ の向きです。大きさは
    $ p = Q b = 2.0 times 10^(-10) "C" times 0.050 "m" = 1.0 times 10^(-11) "C" dot "m" $
    です。磁気モーメント $bold(m)$ は、反時計回りの電流なので $+z$ の向きです。$bold(V)$ は $+x$ の向きなので、$bold(V) times bold(m)$ は $bold(e)_x times bold(e)_z = -bold(e)_y$ から $-y$ の向きで、大きさは
    $ (V m) / c^2 = (V I a b) / c^2 = Q b $
    です。向きも大きさも $bold(p)$ と同じです。
    #kotae[$-y$ の向きに $1.0 times 10^(-11)$~C·m。大きさ $V I a b \/ c^2$、向き $bold(e)_x times bold(e)_z = -bold(e)_y$ で一致する。]
  ]
  #verify(
    unit: [$V I \/ c^2$ の単位は、m/s と A の積を m²/s² で割った A·s/m です。A·s は C なので、線密度の単位 C/m になります。],
    limit: [$V -> 0$ では、線密度も $bold(p)$ も0になり、中性の輪に戻ります。電荷の合計は、どの $V$ でも0です。電荷の量は慣性系によらないので、S′ で0なら S でも0でなければなりません。],
  )
  #pitfall[
    #slip([辺の電荷を、縮む前の長さで $lambda a = 2.5 times 10^(-10)$~C とする], [$lambda$ は S で測った線密度なので、長さも S で測った 4.0 cm を使います。], [(3) で $p$ が $1.25 times 10^(-11)$~C·m となり、$V I a b \/ c^2 = 1.0 times 10^(-11)$~C·m と合いません。])
    #slip([下の辺の 2.5 A と右の辺の 1.6 A を比べて、角に電荷がたまると考える], [2.5 A は、止まった断面を通る電流です。その中には、帯電した辺が輪ごと動く分 0.90 A が入っています。], [S′ では、どの角でも電流が 2.0 A でつながっていて、電荷はたまりません。1つの角の電荷は、S で見ても増えません。])
  ]
  #further[S′ では磁場だけがあり、電場はありません。S では $bold(E) = -bold(V) times bold(B)$ の電場が現れます。走る磁石のまわりに電場が見えるのは、このためです。その電場のもとの1つが、ここで見た両側の電荷です（もう1つは、輪が動くためにベクトルポテンシャルが時間とともに変わることです）。]
]
