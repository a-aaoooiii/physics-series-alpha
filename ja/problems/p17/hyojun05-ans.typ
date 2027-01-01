#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：E(r) と φ(r)。横軸 r/R、縦軸は E/E0 と φ/(E0 R)。A は橙の実線、B は青の破線、外は共通（灰）
#let ax(x1, y1, sx, sy, xt, yt, xl, yl) = {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.1, 0), (x1 * sx + 0.3, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.1), (0, y1 * sy + 0.3), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((x1 * sx + 0.36, 0), anchor: "west", lab(size: 8pt, fill: c.sub, xl))
  content((0, y1 * sy + 0.36), anchor: "south", lab(size: 8pt, fill: c.sub, yl))
  for (v, t) in xt {
    line((v * sx, -0.06), (v * sx, 0.06), stroke: st)
    content((v * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  for (v, t) in yt {
    line((-0.06, v * sy), (0.06, v * sy), stroke: st)
    content((-0.12, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub, t))
  }
}
#let stA = (paint: c.orange, thickness: 1.4pt)
#let stB = (paint: c.blue, thickness: 1.2pt, dash: "dashed")
#let stO = (paint: c.ink, thickness: 1.2pt)
#let fig-E = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (2.1, 2.3)
  ax(2, 1.05, sx, sy, ((1, [$R$]), (2, [$2 R$])), ((1, [$E_0$]),), [$r$], [$E$])
  line((sx, 0), (sx, sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  line((0, sy), (sx, sy), stroke: stA)
  line((0, 0), (sx, sy), stroke: stB)
  fplot(t => 1 / (t * t), 1, 2, sx: sx, sy: sy, stroke: stO)
  content((0.9, sy + 0.08), anchor: "south", lab(fill: c.orange)[球 A])
  content((1.25, 1.15), anchor: "north-west", lab(fill: c.blue)[球 B])
  content((3.0, 1.35), anchor: "west", lab[外は同じ])
})
#let fig-phi = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (2.1, 1.25)
  ax(2, 2.05, sx, sy, ((1, [$R$]), (2, [$2 R$])), ((1, [$E_0 R$]), (1.5, [$1.5 E_0 R$]), (2, [$2 E_0 R$])), [$r$], [$phi$])
  line((sx, 0), (sx, sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  line((0, 2 * sy), (sx, sy), stroke: stA)
  fplot(t => (3 - t * t) / 2, 0, 1, sx: sx, sy: sy, stroke: stB)
  fplot(t => 1 / t, 1, 2, sx: sx, sy: sy, stroke: stO)
  content((0.75, 2.12), anchor: "south-west", lab(fill: c.orange)[球 A])
  content((0.55, 1.62), anchor: "north", lab(fill: c.blue)[球 B])
  content((3.0, 1.2), anchor: "west", lab[外は同じ])
})

// 図2：x-t グラフ。時間の単位 √(R/α)。A：放物線のつなぎ、B：余弦
#let fig-xt = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.45, 1.35)
  let r2 = calc.sqrt(2)
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.1, 0), (6.9 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.2 * sy), (0, 1.35 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((6.9 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$])
  content((0, 1.35 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$x$])
  for (v, t) in ((1, [$R$]), (-1, [$-R$])) {
    line((-0.06, v * sy), (0.06, v * sy), stroke: st)
    content((-0.12, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub, t))
  }
  let xa(t) = if t < r2 { 1 - t * t / 2 } else if t < 3 * r2 { -(1 - (t - 2 * r2) * (t - 2 * r2) / 2) } else { 1 - (t - 4 * r2) * (t - 4 * r2) / 2 }
  curve(t => (t * sx, xa(t) * sy), 0, 4 * r2, n: 160, stroke: stA)
  curve(t => (t * sx, calc.cos(t) * sy), 0, 2 * calc.pi, n: 160, stroke: stB)
  // 目印
  for (v, t, col, an, dy) in (
    (r2, [$sqrt(2 R \/ alpha)$], c.orange, "north-east", -0.1),
    (4 * r2, [$4 sqrt(2 R \/ alpha)$], c.orange, "north-east", -0.1),
    (calc.pi / 2, [$(pi \/ 2) sqrt(R \/ alpha)$], c.blue, "south-west", 0.1),
    (2 * calc.pi, [$2 pi sqrt(R \/ alpha)$], c.blue, "north", -0.1),
  ) {
    circle((v * sx, 0), radius: 0.05, fill: col, stroke: none)
    content((v * sx + (if an == "south-west" { 0.05 } else if an == "north-east" { -0.02 } else { 0.35 }), dy), anchor: an, lab(size: 8pt, fill: col, t))
  }
  line((4 * r2 * sx, 0), (4 * r2 * sx, sy), stroke: (paint: c.orange, thickness: 0.4pt, dash: "dotted"))
  line((2 * calc.pi * sx, 0), (2 * calc.pi * sx, sy), stroke: (paint: c.blue, thickness: 0.4pt, dash: "dotted"))
  content((4.35 * sx, -0.62 * sy), anchor: "west", lab(fill: c.blue)[球 B])
  content((1.72 * sx, -0.62 * sy), anchor: "east", lab(fill: c.orange)[球 A])
})

#solution([5], level: "hyojun", title: [どこでも同じ強さの電場をもつ球], aim: [電場を先に決めて、電荷密度・全電荷・ポテンシャルを作ること。一定の大きさの力による往復と単振動を、力の分布の違いから比べること。], fuda: "17-5, 17-6, 17-7, 3-5", back: [第5・6節の球対称な電場とガウスの法則、第7節のポテンシャル、第3巻第5節の単振動])[
  #plan[
    電場から電荷密度を求めるには、ガウスの法則の微分形（電荷密度は $epsilon_0$ と発散の積）を使います。球対称な場の発散の式を使うのが要点です。全電荷とポテンシャルは、積分形のガウスの法則と、電場の積分で求めます。運動のほうは、球 A では力の大きさが一定なので「一定の力のもとでの運動」、球 B では力が中心からの距離に比例するので「単振動」になります。
  ]
  #solve[
    #strong[(1)]　球対称な電場 $E(r) hat(bold(r))$ の発散は $(1 \/ r^2) dif (r^2 E) \/ upright(d) r$ です。$E(r) = E_0$ を入れて、$epsilon_0$ をかけます。
    $ rho = epsilon_0 / r^2 dif / (dif r) (r^2 E_0) = epsilon_0 / r^2 times 2 r E_0 = (2 epsilon_0 E_0) / r $
    全電荷は、球の表面のガウスの法則から求まります。表面には面電荷がないので、電場は表面のすぐ外でも $E_0$ です。流束は $E_0 times 4 pi R^2$ で、これが $Q \/ epsilon_0$ に等しいことから、$Q$ が決まります。
    $ Q = 4 pi epsilon_0 E_0 R^2 $

    中心の近くを調べます。半径 $r$ と $r + dif r$ の球面にはさまれた薄い殻の体積は $4 pi r^2 dif r$ なので、中の電荷は
    $ (2 epsilon_0 E_0) / r times 4 pi r^2 dif r = 8 pi epsilon_0 E_0 r dif r $
    です。$rho$ は $1 \/ r$ に比例して大きくなりますが、殻の体積が $r^2$ に比例してもっと速く小さくなります。だから、中心に近い殻ほど、中の電荷は少ないのです。$0$ から $R$ まで足すと $4 pi epsilon_0 E_0 R^2$ で、上の $Q$ と一致します。
    #kotae[$rho = 2 epsilon_0 E_0 \/ r$、$Q = 4 pi epsilon_0 E_0 R^2$。中心の近くでは、体積が $r^2$ に比例して小さくなり、$rho$ の増え方に勝つから。]

    #strong[(2)]　球の外の電場は、中心の点電荷 $Q$ と同じです。表面のポテンシャルは
    $ phi(R) = Q / (4 pi epsilon_0 R) = E_0 R $
    です。球の中へは、表面から $r$ まで、大きさ $E_0$ の電場に逆らって $R - r$ だけ進むので、ポテンシャルは $E_0 (R - r)$ だけ上がります。
    $ phi(r) = E_0 R + E_0 (R - r) = E_0 (2 R - r) $
    中心（$r -> 0$）では $2 E_0 R$ です。
    #kotae[$phi(r) = E_0 (2 R - r)$。中心の値は、表面の値 $E_0 R$ の2倍。]

    #strong[(3)]　球の外では、どちらも全電荷 $Q$ の点電荷と同じなので、$E = E_0 R^2 \/ r^2$、$phi = E_0 R^2 \/ r$ です。球の中は、次の違いに気をつけて描きます（図1）。
    - $E(r)$：球 A は高さ $E_0$ の水平な線、球 B は原点を通る直線です。どちらも $r = R$ で $E_0$ になり、外の曲線につながります。
    - $phi(r)$：球 A はまっすぐな線（傾き $-E_0$）で、中心で $2 E_0 R$ です。球 B は上に凸の放物線で、中心では傾きが0、高さは $1.5 E_0 R$ です。
    電場は $phi$ の傾きの $-1$ 倍です。$r = R$ で電場が跳ばないので、$phi$ のグラフも折れずに、なめらかに外へつながります。
    #kotae[図1のとおり。外では重なり、中では球 A の $E$ が一定、$phi$ がまっすぐな線になる。]

    #zu([1], {
      set text(size: 9pt)
      grid(columns: 2, column-gutter: 8mm, row-gutter: 5pt, align: center + bottom,
        fig-E, fig-phi,
        [(a) 電場の大きさ], [(b) ポテンシャル],
      )
    }, [球 A（橙の実線）と球 B（青の破線）。球の外（黒）では、2つは重なる。])

    #strong[(4)]　粒の電荷は負なので、力は電場と逆向き、つまり、いつも中心へ向かいます。大きさは、球 A の中のどこでも $q E_0$ なので、加速度の大きさは $alpha = q E_0 \/ m$ で一定です。

    静かに放してから距離 $R$ を進む時間を $t_1$ とすると、一定の加速度の運動なので
    $ R = 1 / 2 alpha t_1^2 quad "より" quad t_1 = sqrt((2 R) / alpha) $
    です。中心に着いたときの速さは $alpha t_1 = sqrt(2 alpha R)$ です。

    中心を通りすぎると、力の向きが逆になり、粒は同じ大きさ $alpha$ の割合で遅くなります。加速の時間をさかのぼるのと同じ動きなので、同じ時間 $t_1$ をかけて同じ距離 $R$ を進み、向かいの表面でちょうど止まります。そのあと、同じ動きで帰ってきます。1往復は、時間 $t_1$ の動きの4つぶんです。
    #kotae[中心まで $sqrt(2 R \/ alpha)$、1往復は $4 sqrt(2 R \/ alpha)$。]

    #strong[(5)]　球 B では、中心からの位置を $x$ とすると、力は $-q E_0 x \/ R$ です。運動方程式を $m$ で割ると
    $ (upright(d)^2 x) / (dif t^2) = -alpha / R x $
    で、これは角振動数 $omega = sqrt(alpha \/ R)$ の単振動です。1往復の時間は $2 pi \/ omega = 2 pi sqrt(R \/ alpha)$ なので、比は
    $ (4 sqrt(2 R \/ alpha)) / (2 pi sqrt(R \/ alpha)) = (2 sqrt(2)) / pi approx 0.90 $
    です。中心での速さは、球 A が (4) の $sqrt(2 alpha R)$、球 B が $omega R = sqrt(alpha R)$ なので、球 A は球 B の $sqrt(2)$ 倍です。

    放した瞬間の加速度は、どちらも $alpha$ です。球 B では、中心に近づくにつれて力が弱くなります。球 A では、中心の近くでも表面と同じ強さで引かれ続けるので、より速くなり、早く着きます。$x$-$t$ グラフは、球 A が4つの放物線のつなぎ、球 B が余弦です（図2）。
    #kotae[球 B の1往復は $2 pi sqrt(R \/ alpha)$ で、球 A はその $2 sqrt(2) \/ pi approx 0.90$ 倍。中心での速さは、球 A が $sqrt(2)$ 倍。]
  ]
  #zu([2], fig-xt, [表面（$x = R$）から静かに放した粒の位置。球 A（橙）は放物線のつなぎ、球 B（青の破線）は余弦。出だしの曲がり方は同じだが、球 A のほうが先に中心に着き、先にもどってくる。])
  #verify(
    unit: [$epsilon_0 E_0 \/ r$ は $("C"^2"/(N" dot "m"^2")") times ("N/C")\/"m"$ で、C/m³ です。$alpha$ は、力（N）を質量（kg）で割ったものなので m/s² で、$sqrt(R \/ alpha)$ は s です。],
    limit: [中心を囲む小さな球面の流束は $E_0 times 4 pi r^2$ で、$r -> 0$ で0になります。中心に点電荷が隠れていれば、流束は0になりません。$rho$ は大きくなっても、中心の1点に電荷がたまっているわけではないことが、これで確かめられます。],
    number: [中心での速さを、エネルギーで確かめます。粒のポテンシャルエネルギーは $-q phi$ なので、表面から中心までに減る量は、球 A で $q E_0 R$、球 B で $q E_0 R \/ 2$ です。$(1 \/ 2) m v^2$ と等しいとおくと $v = sqrt(2 alpha R)$ と $sqrt(alpha R)$ で、(4)(5) と合います。],
  )
  #pitfall[
    #slip([電場が一定だから $rho = 0$ とする], [「電場が一定なら電荷がない」のは、向きもそろった一様な電場のときです。外へ広がる向きの電場は、大きさが同じでも、外側の球面ほど面積が大きいので、流束が増えていきます。], [表面の流束は $4 pi R^2 E_0$ で0ではないので、中に電荷がないはずがありません。])
    #slip([ポテンシャルを $phi = -E_0 r$ とする], [中心を基準（0）にした式です。問題は無限遠が基準です。], [表面で $-E_0 R$ となり、外側の $E_0 R^2 \/ r$ とつながりません。正の電荷のまわりなのに負になるのも、おかしいところです。])
    #slip([(4) で、表面から向かいの表面までの $2 R$ を、ずっと同じ向きに加速するとして計算する], [中心をこえると、力の向きが逆になります。], [向かいの表面まで $2 sqrt(R \/ alpha)$ と短くなり、そこで速さがいちばん大きくなってしまいます。向かいの表面のポテンシャルは出発点と同じなので、速さは0のはずです。])
  ]
  #further[
    中心からの距離 $|x|$ だけを見ると、球 A の粒の動きは、高さ $R$ から落としたボールが、床で同じ速さではね返り続ける動きと同じです（重力の加速度が $alpha$、床が中心）。だから、振れる幅を変えると周期も変わります。中心から $R \/ 4$ のところで放すと、1往復の時間は半分になります。単振動の球 B では、どこで放しても1往復の時間は同じです。
  ]
]
