#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：(a) 錐の断面。側面では r が面にそう。底面では r の z 成分が h。(b) 面の接点 T と、面の上の点 Q
#let fig-k04a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let H = 2.5
  // (a)
  let (xl, xr) = (-1.0, 1.7)
  line((0, 0), (xl, H), (xr, H), close: true, fill: c.gray-l, stroke: (paint: c.ink, thickness: 1.1pt))
  let q = 0.62
  let Q = (xr * q, H * q)
  arr((0, 0), Q, color: c.orange, w: 1.6pt)
  let L = calc.sqrt(xr * xr + H * H)
  let n = (H / L, -xr / L)
  arr(Q, (Q.at(0) + 0.95 * n.at(0), Q.at(1) + 0.95 * n.at(1)), color: c.blue, w: 1.2pt)
  content((Q.at(0) + 0.95 * n.at(0) + 0.08, Q.at(1) + 0.95 * n.at(1)), anchor: "west", lab(fill: c.blue)[$hat(bold(n))$])
  // 直角の印
  let u = (-xr / L * 0.16, -H / L * 0.16)
  let w = (n.at(0) * 0.16, n.at(1) * 0.16)
  line((Q.at(0) + u.at(0), Q.at(1) + u.at(1)), (Q.at(0) + u.at(0) + w.at(0), Q.at(1) + u.at(1) + w.at(1)), (Q.at(0) + w.at(0), Q.at(1) + w.at(1)), stroke: (paint: c.sub, thickness: 0.6pt))
  let P = (-0.55, H)
  arr((0, 0), P, color: c.orange, w: 1.6pt)
  arr(P, (P.at(0), H + 0.8), color: c.blue, w: 1.2pt)
  content((P.at(0) + 0.1, H + 0.62), anchor: "west", lab(fill: c.blue)[$hat(bold(n)) = bold(e)_z$])
  content((-0.18, 1.55), anchor: "west", lab(fill: c.orange)[$bold(r)$])
  content((0.78, 0.72), anchor: "west", lab(fill: c.orange)[$bold(r)$])
  circle((0, 0), radius: 0.055, fill: c.ink, stroke: none)
  content((-0.1, -0.05), anchor: "north-east", lab[O])
  line((-1.45, 0.02), (-1.45, H - 0.02), stroke: (paint: c.sub, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((-1.55, H / 2), anchor: "east", lab(fill: c.sub)[$h$])
  content((0.3, -0.55), anchor: "north", lab[(a) 錐の断面])
  // (b)
  let o = (6.4, 1.05)
  let rr = 1.05
  circle(o, radius: rr, fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"))
  let pt(d, a) = (o.at(0) + d * calc.cos(a), o.at(1) + d * calc.sin(a))
  // 面の線：接点 T の向きは 55°
  let a0 = 55deg
  let T = pt(rr, a0)
  let tv = (-calc.sin(a0), calc.cos(a0))
  let on(s) = (T.at(0) + s * tv.at(0), T.at(1) + s * tv.at(1))
  line(on(-1.7), on(1.35), stroke: (paint: c.ink, thickness: 1.2pt))
  arr(o, on(-1.05), color: c.orange, w: 1.6pt)
  line(o, T, stroke: (paint: c.green, thickness: 1.2pt))
  arr(on(-1.05), (on(-1.05).at(0) + 0.8 * calc.cos(a0), on(-1.05).at(1) + 0.8 * calc.sin(a0)), color: c.blue, w: 1.2pt)
  content((on(-1.05).at(0) + 0.8 * calc.cos(a0) + 0.08, on(-1.05).at(1) + 0.8 * calc.sin(a0)), anchor: "west", lab(fill: c.blue)[$hat(bold(n))$])
  circle(T, radius: 0.055, fill: c.ink, stroke: none)
  content((T.at(0) + 0.1, T.at(1) + 0.08), anchor: "south-west", lab[T])
  content((on(-1.05).at(0) - 0.02, on(-1.05).at(1) - 0.1), anchor: "north", lab[Q])
  content((pt(0.62, a0).at(0) - 0.08, pt(0.62, a0).at(1) + 0.05), anchor: "south-east", lab(fill: c.green)[$rho$])
  content((pt(0.75, 8deg).at(0), pt(0.75, 8deg).at(1) - 0.12), anchor: "north", lab(fill: c.orange)[$bold(r)$])
  circle(o, radius: 0.055, fill: c.ink, stroke: none)
  content((o.at(0) - 0.1, o.at(1) - 0.05), anchor: "north-east", lab[O])
  content((o.at(0) + 0.1, -0.55), anchor: "north", lab[(b) 球に接する面])
})

#solution([4], level: "kihon", title: [錐の体積に 1/3 がつくわけ], aim: [発散が一定の場を選んで、体積を面の流束だけから求めること。「面に垂直な成分」が一定になる理由を、図形で言えること。], fuda: "15-4", back: [第4節のガウスの定理、$bold(A) = (x, y, z)$ と球の例題])[
  #plan[$bold(A) = bold(r)$ の発散はどこでも3なので、体積積分は $3 V$ になります。残るのは、面の上の $bold(r) dot hat(bold(n))$ です。これは位置ベクトルの、面に垂直な成分、つまり「原点から、その面を含む平面までの距離」です。平らな面の上では一定なので、面積をかけるだけで流束が求まります。]
  #solve[
    #strong[(1)]　発散は
    $ op("div") bold(A) = (partial x) / (partial x) + (partial y) / (partial y) + (partial z) / (partial z) = 3 $
    で、どこでも3です。$bold(A)$ はどこでもなめらかなので、ガウスの定理が使えて
    $ Phi_S = integral_V (op("div") bold(A)) dif V = 3 V $
    となります。両辺を3で割ると $V = Phi_S \/ 3$ です。
    #kotae[$op("div") bold(r) = 3$ なので $Phi_S = 3 V$、つまり $V = Phi_S \/ 3$。]

    #strong[(2)]　側面は、原点から底面の縁へ引いた線分が集まった面です。側面の点では、位置ベクトル $bold(r)$ は、その点を通る線分にそっています（図2(a)）。つまり、$bold(r)$ は側面に接しているので、側面の法線とは垂直です。だから $bold(r) dot hat(bold(n)) = 0$ で、側面の流束は0です。

    底面では、外向きの法線は $hat(bold(n)) = bold(e)_z$ なので、$bold(r) dot hat(bold(n)) = z = h$ です。底面のどの点でも同じ値なので、流束は、面積をかけて $h B$ です。合わせて $Phi_S = h B$ となり、(1) から
    $ V = (B h) / 3 $
    です。底面の形はどこにも使っていないので、円でも四角形でも、どんな形でも成り立ちます。
    #kotae[側面では0、底面では $h$。$Phi_S = B h$ なので $V = B h \/ 3$。]

    #zu([2], fig-k04a, [(a) 錐の断面。側面では $bold(r)$ が面にそい、底面では $bold(r)$ の、面に垂直な成分がどこでも $h$ になる。(b) 球に接する面。面の上のどの点 Q でも、$bold(r)$ の、面に垂直な成分は $rho$。])

    #strong[(3)]　1つの面をとり、球との接点を T とします。球の半径 OT は、接する面に垂直で、外を向いています。だから、T の位置ベクトルは $rho hat(bold(n))$ です。面の上のほかの点 Q は、T から面にそって動いた点なので、$hat(bold(n))$ の向きの成分は T と同じです（図2(b)）。したがって、面のどこでも
    $ bold(r) dot hat(bold(n)) = rho $
    です。どの面でも同じ値なので、正味の流束は、$rho$ に表面積をかけた $Phi_S = rho S_0$ です。(1) から $V = rho S_0 \/ 3$ となります。

    立方体で確かめます。1辺は $2 rho$ なので、表面積は $6 times (2 rho)^2 = 24 rho^2$ です。これを式に入れると、体積は $rho times 24 rho^2 \/ 3 = 8 rho^3$ となり、「1辺の3乗」の $(2 rho)^3$ と一致します。
    #kotae[$V = rho S_0 \/ 3$。立方体では $S_0 = 24 rho^2$ で、$V = 8 rho^3 = (2 rho)^3$ と合う。]

    #strong[(4)]　場 $(x, y, 0)$ の発散は $1 + 1 + 0 = 2$ なので、三角柱の体積を $V$ とすると、正味の流束は $2 V$ です。次に、面ごとの流束を調べます。
    - 上と下の三角形の面：法線は $plus.minus bold(e)_z$ で、場に $z$ 成分がないので0。
    - 原点を通る2辺の上に立つ2つの側面：場 $(x, y, 0)$ は、$z$ 軸から水平に、面にそって向かうので、法線と垂直で0。
    - 底辺の上に立つ側面：面積は $b c$。場の、面に垂直な成分は、$z$ 軸からこの面までの距離 $h$ に等しく、一定なので、流束は $h times b c$。

    合わせて $2 V = b h c$ です。$V$ は「三角形の面積 $times c$」なので、両辺を $2 c$ で割ると、三角形の面積は $b h \/ 2$ になります。

    $1 \/ 3$ の3は、$bold(r) = (x, y, z)$ の発散 $1 + 1 + 1$ で、位置ベクトルが広がる向きの数です。平面の図形では、広がる向きが $x$ と $y$ の2つなので、$1 + 1 = 2$ から $1 \/ 2$ になります。
    #kotae[$2 V = b h c$ から、面積は $b h \/ 2$。3と2は、位置ベクトルの発散、つまり、広がる向きの数。]
  ]
  #verify(
    limit: [(3) で、面の数を増やして球に近づけると、$S_0$ は $4 pi rho^2$ に近づき、$V = rho times 4 pi rho^2 \/ 3 = 4 pi rho^3 \/ 3$ になります。球の体積の公式に戻ります。],
    number: [立方体を、中心を頂点とする6つの四角錐に分けます。1つの四角錐は、底面積 $4 rho^2$、高さ $rho$ なので、(2) から体積は $4 rho^3 \/ 3$ です。6つで $8 rho^3$ となり、(3) と一致します。],
  )
  #pitfall[
    - 底面の流束を、位置ベクトルの大きさ $|bold(r)|$ を足して求める→足すのは、面に垂直な成分だけです。→高さ $h$、底面の半径 $h$ の円錐で計算すると、$h$ のところが、縁に近づくほど $sqrt(2) h$ まで大きくなり、体積が正しい値の約1.2倍になります。高校で知っている円錐の体積 $pi h^3 \/ 3$ と合わないので、気づけます。
    - 原点が立体の外にあるときも、すべての面の流束を正に数える→原点の側を向く面では、$bold(r) dot hat(bold(n))$ は負です。→立方体 $1 <= x <= 2$、$0 <= y <= 1$、$0 <= z <= 1$ では、面の流束は $x = 2$ で2、$x = 1$ で $-1$、$y = 1$ と $z = 1$ で1ずつ、残りは0です。合計3から $V = 1$ になります。$-1$ を $+1$ とすると、体積が $5 \/ 3$ になるので、気づけます。
  ]
  #further[(1) の式は、立体の体積を、表面を測るだけで求められることを表しています。平面の図形でも、縁を1周する計算だけで面積が求まります。その式は、第16巻第3節「ストークスの定理」に出てくるグリーンの定理から導けます。]
]
