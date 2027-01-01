#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：(a) 3本の複素振幅と差 B、(b) つなぐと閉じる、(c) 2乗した3本、(d) 逆向きの2本を2乗したもの。A = 1.15 cm
#let k01-pol(r, t) = (r * calc.cos(t), r * calc.sin(t))
#let k01-ax(x0, x1, y0, y1) = {
  import cetz.draw: *
  line((x0, 0), (x1, 0), stroke: (paint: c.sub, thickness: 0.4pt))
  line((0, y0), (0, y1), stroke: (paint: c.sub, thickness: 0.4pt))
}
#let fig-k01 = {
  let R = 1.15
  let pa = cetz.canvas(length: 1cm, {
    import cetz.draw: *
    k01-ax(-1.1, 2.3, -1.35, 1.35)
    let B = k01-pol(R * calc.sqrt(3), -30deg)
    line(k01-pol(R, 120deg), k01-pol(R, 0deg), stroke: (paint: c.red, thickness: 0.8pt, dash: "dashed"), mark: (end: "stealth", fill: c.red, scale: 0.45))
    arr((0, 0), k01-pol(R, 0deg), color: c.blue, w: 1.3pt, s: 0.6)
    arr((0, 0), k01-pol(R, 120deg), color: c.orange, w: 1.3pt, s: 0.6)
    arr((0, 0), k01-pol(R, 240deg), color: c.green, w: 1.3pt, s: 0.6)
    arr((0, 0), B, color: c.red, w: 1.3pt, s: 0.6)
    arc((0, 0), start: 0deg, stop: -30deg, radius: 0.72, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
    content((1.22, 0.04), anchor: "south-west", lab(fill: c.blue)[$A_0$])
    content(k01-pol(R + 0.08, 120deg), anchor: "south-east", lab(fill: c.orange)[$A_1$])
    content(k01-pol(R + 0.08, 240deg), anchor: "north-east", lab(fill: c.green)[$A_2$])
    content((B.at(0) + 0.04, B.at(1) + 0.02), anchor: "north-west", lab(fill: c.red)[$B$])
    content((1.0, -0.2), anchor: "west", lab(size: 8pt)[$pi \/ 6$])
  })
  let pb = cetz.canvas(length: 1cm, {
    import cetz.draw: *
    let p1 = (R, 0)
    let p2 = (R + R * calc.cos(120deg), R * calc.sin(120deg))
    arr((0, 0), p1, color: c.blue, w: 1.3pt, s: 0.6)
    arr(p1, p2, color: c.orange, w: 1.3pt, s: 0.6)
    arr(p2, (0, 0), color: c.green, w: 1.3pt, s: 0.6)
    content((R / 2, -0.08), anchor: "north", lab(fill: c.blue)[$A_0$])
    content((0.93, 0.56), anchor: "west", lab(fill: c.orange)[$A_1$])
    content((0.22, 0.56), anchor: "east", lab(fill: c.green)[$A_2$])
    rect((-0.2, -1.35), (1.35, 1.35), stroke: none)
  })
  let pc = cetz.canvas(length: 1cm, {
    import cetz.draw: *
    k01-ax(-1.0, 1.45, -1.35, 1.35)
    arr((0, 0), k01-pol(R, 0deg), color: c.blue, w: 1.3pt, s: 0.6)
    arr((0, 0), k01-pol(R, 240deg), color: c.orange, w: 1.3pt, s: 0.6)
    arr((0, 0), k01-pol(R, 120deg), color: c.green, w: 1.3pt, s: 0.6)
    content((1.0, 0.08), anchor: "south-west", lab(fill: c.blue)[$A_0^2$])
    content(k01-pol(R + 0.08, 240deg), anchor: "north-east", lab(fill: c.orange)[$A_1^2$])
    content(k01-pol(R + 0.08, 120deg), anchor: "south-east", lab(fill: c.green)[$A_2^2$])
  })
  let pd = cetz.canvas(length: 1cm, {
    import cetz.draw: *
    k01-ax(-0.5, 1.45, -1.35, 1.35)
    arr((0, 0.07), (R, 0.07), color: c.blue, w: 1.3pt, s: 0.6)
    arr((0, -0.07), (R, -0.07), color: c.orange, w: 1.3pt, s: 0.6)
    content((0.65, 0.16), anchor: "south", lab(fill: c.blue)[$A^2$])
    content((0.65, -0.16), anchor: "north", lab(fill: c.orange)[$(-A)^2$])
  })
  grid(columns: 4, column-gutter: 5mm, row-gutter: 4pt, align: center + bottom,
    pa, pb, pc, pd,
    text(size: 8.5pt)[(a) 3本と、差 $B$], text(size: 8.5pt)[(b) つなぐと閉じる], text(size: 8.5pt)[(c) 3本の2乗], text(size: 8.5pt)[(d) 2本の2乗])
}

#solution([1], level: "kihon", title: [3本の回る矢印：足す、引く、2乗する], aim: [交流の和・差・2乗を、複素平面の矢印の向きだけで見通すこと。], fuda: "25-1", back: [第1節の回る矢印と振動、1の3乗根])[
  #plan[位相の遅れは、複素振幅の偏角になります。3本の矢印は同じ速さで一緒に回るので、和も差も、$t = 0$ の向きで止めた図で考えれば足ります。(3) では、実部の2乗を $w^2$ の実部に書き直します。$w^2$ は、長さが2乗、偏角が2倍の矢印なので、また向きだけで足し算ができます。]
  #solve[
    #strong[(1)]　$cos(omega t - alpha)$ は、$ee^(ii alpha) ee^(-ii omega t) = ee^(-ii (omega t - alpha))$ の実部です。だから、$alpha = 2 pi k \/ 3$ として $A$ 倍すると、$A_k = A ee^(2 pi ii k \/ 3)$ です。書き下すと、次のようになります。
    $ A_0 = A, quad A_1 = A (-1 / 2 + sqrt(3) / 2 ii), quad A_2 = A (-1 / 2 - sqrt(3) / 2 ii) $
    どれも長さは $A$ で、偏角は $0$、$2 pi \/ 3$、$4 pi \/ 3$ です（図1(a)）。

    図では、3本の矢印を順につなぎます。向きが $120 degree$ ずつ左へ変わるので、同じ長さの3つの辺が正三角形を作り、出発点に戻ります（図1(b)）。だから和は0です。3本は一緒に回るので、三角形も形を変えずに回り、どの時刻でも閉じたままです。

    式では、実部どうし、虚部どうしを足すと、どちらも打ち消し合います。
    $ A_0 + A_1 + A_2 = A (1 - 1 / 2 - 1 / 2) + A (sqrt(3) / 2 - sqrt(3) / 2) ii = 0 $
    実部の和は、和の実部に等しいので、電圧の和も0です。
    $ V_0 + V_1 + V_2 = op("Re")[(A_0 + A_1 + A_2) ee^(-ii omega t)] = 0 $
    #kotae[$A_k = A ee^(2 pi ii k \/ 3)$（図1(a)）。3本をつなぐと正三角形に閉じ、$A_0 + A_1 + A_2 = 0$ なので、和はいつも0。]

    #zu([1], fig-k01, [(a) 3本の複素振幅と差 $B = A_0 - A_1$（赤の破線を、根元が原点に来るようにずらしたもの）。(b) 3本をつなぐと閉じる。(c) 2乗しても、3本は $120 degree$ ずつ離れる。(d) 逆向きの2本は、2乗すると同じ向きにそろう。])

    #strong[(2)]　差も、複素振幅の引き算です。
    $ B = A_0 - A_1 = A (3 / 2 - sqrt(3) / 2 ii) $
    長さは $A sqrt(9 \/ 4 + 3 \/ 4) = sqrt(3) A$ です。$sqrt(3) A$ でくくると
    $ B = sqrt(3) A (sqrt(3) / 2 - 1 / 2 ii) = sqrt(3) A ee^(-ii pi \/ 6) $
    となり、偏角は $-pi \/ 6$ です。図では、$A_1$ の先から $A_0$ の先へ向かう矢印です。$B ee^(-ii omega t)$ の実部をとると、$C = sqrt(3) A$、$alpha = -pi \/ 6$ で、次のようになります。
    $ V_0 (t) - V_1 (t) = sqrt(3) A cos(omega t + pi / 6) $
    #kotae[$B = sqrt(3) A ee^(-ii pi \/ 6)$、$V_0 - V_1 = sqrt(3) A cos(omega t + pi \/ 6)$。]

    #strong[(3)]　$w = p + ii q$（$p$、$q$ は実数）とおくと、$w^2 = p^2 - q^2 + 2 ii p q$、$abs(w)^2 = p^2 + q^2$ です。$abs(w)^2$ と $op("Re")(w^2)$ の半分ずつを足すと、$q^2$ が消えます。
    $ 1 / 2 (p^2 + q^2) + 1 / 2 (p^2 - q^2) = p^2 = (op("Re") w)^2 $

    この式を $w = A_k ee^(-ii omega t)$ に使います。$abs(w)^2 = A^2$ で、$w^2 = A_k^2 ee^(-2 ii omega t)$ なので、3つを足すと
    $ V_0^2 + V_1^2 + V_2^2 = 3 / 2 A^2 + 1 / 2 op("Re")[(A_0^2 + A_1^2 + A_2^2) ee^(-2 ii omega t)] $
    です。$A_k^2$ は、長さが $A^2$、偏角が $0$、$4 pi \/ 3$、$8 pi \/ 3$ の矢印です。$8 pi \/ 3$ は $2 pi \/ 3$ と同じ向きなので、2乗しても、3本はまた $120 degree$ ずつ離れて並びます（図1(c)）。だから $A_0^2 + A_1^2 + A_2^2 = 0$ で、時刻による項が消えます。
    #kotae[$V_0^2 + V_1^2 + V_2^2 = 3 A^2 \/ 2$（時刻によらない）。]

    #strong[(4)]　$cos(omega t - pi) = -cos omega t$ なので、2乗の和は $2 A^2 cos^2 omega t$ です。0と $2 A^2$ のあいだで脈打ちます。

    矢印で見ると、2つの複素振幅は $A$ と $-A$ です。2乗すると、偏角 $0$ と $pi$ がどちらも2倍になって $0$ と $2 pi$、つまり同じ向きになります（図1(d)）。逆向きだった2本が、2乗すると重なるので、$ee^(-2 ii omega t)$ の項が打ち消し合わずに残るのです。3本のときは、2乗しても3等分の向きに並ぶので、消えます。
    #kotae[$2 A^2 cos^2 omega t$。逆向きの2本は2乗すると同じ向きにそろい、打ち消し合わない。]
  ]
  #verify(
    limit: [2つの電圧の位相の差を $delta$ とすると、差の振幅は $A abs(1 - ee^(ii delta)) = 2 A sin(delta \/ 2)$（$0 <= delta <= pi$）です。$delta -> 0$ なら0、$delta = pi$（逆向き）なら $2 A$ で、$delta = 2 pi \/ 3$ のとき $sqrt(3) A$ になります。],
    number: [$omega t = pi \/ 2$ とすると、3つの値は $0$、$sqrt(3) A \/ 2$、$-sqrt(3) A \/ 2$ です。和は0、2乗の和は $3 A^2 \/ 4 + 3 A^2 \/ 4 = 3 A^2 \/ 2$ です。差 $V_0 - V_1$ は $-sqrt(3) A \/ 2$ で、(2) の式の $sqrt(3) A cos(2 pi \/ 3)$ と一致します。],
  )
  #pitfall[
    #slip([「遅れているから」と、$A_1$ の偏角を $-2 pi \/ 3$ にする], [矢印は時計回りに回ります。遅れている矢印は、まだ回りきっていないので、反時計回りの側、つまり偏角が正の側にあります。], [差が $sqrt(3) A cos(omega t - pi \/ 6)$ になります。$t = 0$ では正しい値と同じ $3 A \/ 2$ なので気づけません。$omega t = pi \/ 2$ で符号が反対の $+sqrt(3) A \/ 2$ になることで気づけます。])
    #slip([(3) で、矢印の長さの2乗を足して $3 A^2$ とする], [電圧は矢印の実部です。2乗するのは長さではなく、実部です。], [$t = 0$ の値は $A$、$-A \/ 2$、$-A \/ 2$ なので、2乗の和は $3 A^2 \/ 2$ です。])
  ]
  #further[同じ振幅で $2 pi \/ N$ ずつ遅れた $N$ 個の電圧でも、$N >= 3$ なら2乗の和は一定で、$N A^2 \/ 2$ です。2乗した矢印が、また等間隔に並んで打ち消し合うからで、$N = 2$ だけが例外です。同じ大きさの抵抗に3つの電圧を1つずつかけると、消費される電力の合計は脈打ちません。]
]
