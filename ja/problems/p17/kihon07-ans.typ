#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：4つの球の E（Q/(4πε0R²) を単位）と φ（Q/(4πε0R) を単位）。u = r/R
#let sA = (paint: c.orange, thickness: 1.3pt)
#let sB = (paint: c.blue, thickness: 1.3pt, dash: "dashed")
#let sC = (paint: c.green, thickness: 1.8pt, dash: "dotted")
#let sD = (paint: c.red, thickness: 1.3pt, dash: "dash-dotted")
#let sO = (paint: c.ink, thickness: 1.6pt)
#let frame(sx, sy, ymax, yl, body) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  xy-axes(x0: 0, x1: 2, y0: 0, y1: ymax, sx: sx, sy: sy, yt: range(1, int(ymax) + 1), xl: [$r$], yl: yl)
  for (x, t) in ((0.5, [$R \/ 2$]), (1, [$R$]), (2, [$2 R$])) {
    line((x * sx, -0.06), (x * sx, 0.06), stroke: (paint: c.sub, thickness: 0.5pt))
    content((x * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  line((sx, 0), (sx, ymax * sy), stroke: (paint: c.line, thickness: 0.6pt))
  body
})
#let fig-k07e = {
  let (sx, sy) = (2.5, 0.92)
  frame(sx, sy, 5, [$E$], {
    import cetz.draw: *
    fplot(u => 1 / (u * u), 0.4472, 1, sx: sx, sy: sy, stroke: sA)
    fplot(u => u, 0, 1, sx: sx, sy: sy, stroke: sB)
    line((0, 0.03), (sx, 0.03), stroke: sC)
    fplot(u => 2 / (u * u), 0.6325, 1, sx: sx, sy: sy, stroke: sD)
    line((sx, sy), (sx, 2 * sy), stroke: (paint: c.red, thickness: 0.7pt, dash: "dotted"))
    line((sx, 0), (sx, sy), stroke: (paint: c.green, thickness: 0.7pt, dash: "dotted"))
    fplot(u => 1 / (u * u), 1, 2, sx: sx, sy: sy, stroke: sO)
    circle((0.5 * sx, 4 * sy), radius: 0.06, fill: c.orange, stroke: none)
    circle((0.5 * sx, 0.5 * sy), radius: 0.06, fill: c.blue, stroke: none)
    content((0.42 * sx, 4.45 * sy), anchor: "east", lab(fill: c.orange)[A])
    content((0.72 * sx, 4.5 * sy), anchor: "west", lab(fill: c.red)[D])
    content((0.6 * sx, 0.72 * sy), anchor: "south-east", lab(fill: c.blue)[B])
    content((0.8 * sx, 0.1 * sy), anchor: "south", lab(fill: c.green)[C])
    content((1.45 * sx, 0.75 * sy), anchor: "west", lab[4つとも同じ])
  })
}
#let fig-k07p = {
  let (sx, sy) = (2.5, 1.15)
  frame(sx, sy, 4, [$phi$], {
    import cetz.draw: *
    fplot(u => 1 / u, 0.25, 1, sx: sx, sy: sy, stroke: sA)
    fplot(u => (3 - u * u) / 2, 0, 1, sx: sx, sy: sy, stroke: sB)
    line((0, sy), (sx, sy), stroke: sC)
    fplot(u => 2 / u - 1, 0.4, 1, sx: sx, sy: sy, stroke: sD)
    fplot(u => 1 / u, 1, 2, sx: sx, sy: sy, stroke: sO)
    circle((0.5 * sx, 2 * sy), radius: 0.06, fill: c.orange, stroke: none)
    circle((0.5 * sx, 1.375 * sy), radius: 0.06, fill: c.blue, stroke: none)
    circle((0.5 * sx, 1 * sy), radius: 0.06, fill: c.green, stroke: none)
    circle((0.5 * sx, 3 * sy), radius: 0.06, fill: c.red, stroke: none)
    content((0.24 * sx, 3.4 * sy), anchor: "east", lab(fill: c.orange)[A])
    content((0.5 * sx, 3.5 * sy), anchor: "west", lab(fill: c.red)[D])
    content((0.12 * sx, 1.56 * sy), anchor: "south", lab(fill: c.blue)[B])
    content((0.25 * sx, 0.93 * sy), anchor: "north", lab(fill: c.green)[C])
    content((1.35 * sx, 0.9 * sy), anchor: "west", lab[4つとも同じ])
  })
}

#solution([7], level: "kihon", title: [外からは見分けられない4つの球], aim: [球対称な電荷の電場は内側の電荷だけで決まり、ポテンシャルはそれを外から積み重ねたものだと、並べて比べてつかむこと。], fuda: "17-5, 17-7", back: [第5節の球対称な電荷の電場、第7節の静電ポテンシャル])[
  #plan[どの球も球対称なので、電場は $E(r) = Q(r) \/ (4 pi epsilon_0 r^2)$ です。$Q(r)$ は、半径 $r$ の内側にある電荷です。まず、4つの球の $Q(r)$ を書きます。

  $phi$ は、外で同じ値 $Q \/ (4 pi epsilon_0 R)$（$r = R$）から始めて、中の電場を $r$ から $R$ まで積分して足します。]
  #solve[
    #strong[(1)]　4つとも球対称なので、電場は半径方向を向き、大きさは $r$ だけで決まります。半径 $r$ の球面にガウスの法則を使うと、$4 pi r^2 E(r)$ は、球面の中の電荷を $epsilon_0$ で割ったものです。$r > R$ なら、中の電荷はどれも $Q$（D では $2 Q - Q$）なので、電場は同じです。

    $phi$ は、無限遠からその点まで、電場を積分して求めます。$r > R$ の点までの道はずっと球の外にあり、そこでは電場が同じなので、$phi$ も同じです。
    #kotae[外では、内側の電荷がどれも $Q$ なので、電場も、それを積分した $phi$ も同じ。\ $E = Q \/ (4 pi epsilon_0 r^2)$、$phi = Q \/ (4 pi epsilon_0 r)$。]

    #strong[(2)]　$r = R \/ 2$ の内側にある電荷 $Q(r)$ は、A では $Q$、C では0、D では $2 Q$ です。B では、体積の比で $Q \/ 8$ です。電場は、$r^2 = R^2 \/ 4$ で割るので、$Q(r)$ の4倍になり、4、0.5、0、8 倍です。

    ポテンシャルは、$r = R$ での値（1倍）に、$R \/ 2$ から $R$ までの電場の積分を足します。単位をそろえるため $u = r \/ R$ とおくと、中の電場は、A が $1 \/ u^2$、B が $u$、C が0、D が $2 \/ u^2$ です。
    $ "A" &: quad 1 + integral_(1 \/ 2)^1 (dif u) / u^2 = 1 + (2 - 1) = 2 \
      "B" &: quad 1 + integral_(1 \/ 2)^1 u dif u = 1 + 1 / 2 (1 - 1 / 4) = 1.375 \
      "C" &: quad 1 + 0 = 1 \
      "D" &: quad 1 + integral_(1 \/ 2)^1 (2 dif u) / u^2 = 1 + 2 (2 - 1) = 3 $
    #kotae[#box(baseline: 45%, table(
      columns: 5, stroke: 0.4pt + c.line, inset: (x: 9pt, y: 5pt), align: center + horizon,
      [$r = R \/ 2$ で], [A], [B], [C], [D],
      [$E$（$Q \/ (4 pi epsilon_0 R^2)$ の）], [4 倍], [0.5 倍], [0], [8 倍],
      [$phi$（$Q \/ (4 pi epsilon_0 R)$ の）], [2 倍], [1.375 倍], [1 倍], [3 倍],
    ))]

    #strong[(3)]　$r = R$ のすぐ外では、どれも $E$ は1倍です。すぐ内側では、A と B は1倍、C は0、D は2倍です。だから、内側から外側へこえるときに跳ぶのは C と D だけです。
    $ "C" : quad +Q / (4 pi epsilon_0 R^2), quad quad "D" : quad -Q / (4 pi epsilon_0 R^2) $
    跳びは、球面の面電荷密度を $epsilon_0$ で割ったものと同じです。面電荷密度は、C では $Q \/ (4 pi R^2)$、D では $-Q \/ (4 pi R^2)$ で、符号も合っています。

    電場は有限なので、$phi$ はどの球でもつながっています。ただし、$phi$ の傾きは $-E$ なので、$E$ が跳ぶ C と D では、$phi$ のグラフが $r = R$ で折れます。
    #kotae[グラフは図2。跳ぶのは C（$+Q \/ (4 pi epsilon_0 R^2)$）と D（$-Q \/ (4 pi epsilon_0 R^2)$）。\ $phi$ は4つともつながり、C と D では $r = R$ で折れる。]
    #zu([2], {
      set text(size: 9pt)
      grid(columns: 2, column-gutter: 8mm, row-gutter: 5pt, align: center + bottom,
        fig-k07e, fig-k07p,
        [(a) 電場 $E$（単位 $Q \/ (4 pi epsilon_0 R^2)$）], [(b) ポテンシャル $phi$（単位 $Q \/ (4 pi epsilon_0 R)$）],
      )
    }, [4つの球の電場とポテンシャル。外（$r > R$、黒）ではすべて重なる。(a) の D は、$r = R \/ 2$ で8になり、図の枠の外にある。A と D の $phi$ は、中心に近づくと限りなく大きくなる。])

    #strong[(4)]　球対称な電荷の電場を決めるのは、測る点より内側にある電荷の合計だけです。外で測るかぎり、内側の電荷の合計はどれも $Q$ なので、どこで測っても、並び方の違いは電場に現れません。

    半径 $r < R$ の点へ入ると、内側の電荷は、A では $Q$、B では $Q r^3 \/ R^3$、C では0、D では $2 Q$ と、並び方で変わります。だから、中の電場を測れば、4つを見分けられます。
    #kotae[電場を決める「内側の電荷の合計」が、外ではどれも $Q$、中では4つとも違う。]
  ]
  #verify(
    limit: [(2) の積分の下の端を $1 \/ 2$ から $u$ に変えると、中の $phi$ は、A が $1 \/ u$ 倍、B が $(3 - u^2) \/ 2$ 倍、C が1倍、D が $2 \/ u - 1$ 倍です。$u$ を1に近づけると、4つとも1倍になり、外の値につながります。],
    number: [A、C、D は、中心に $q_0$、球面に $Q - q_0$ を置いた球です（$q_0$ は順に $Q$、0、$2 Q$）。2つがつくるポテンシャルを足すと、中の $phi$ は $q_0 \/ (4 pi epsilon_0 r) + (Q - q_0) \/ (4 pi epsilon_0 R)$ です。$r = R \/ 2$ では $1 + q_0 \/ Q$ 倍なので、順に 2、1、3 倍で、表と合います。],
  )
  #pitfall[
    #slip([(2) で、D の中の $phi$ を $2 Q \/ (4 pi epsilon_0 r)$ とする], [球面の $-Q$ も、中のポテンシャルに一定の値（$-1$ 倍）を足しています。電場には現れなくても、$phi$ には現れます。], [$r = R \/ 2$ で4倍、$r = R$ で2倍になり、外の1倍とつながりません。])
    #slip([(2) で、B の $phi$ を、内側の電荷だけで $Q(r) \/ (4 pi epsilon_0 r)$ とする], [内側の電荷だけで決まるのは電場です。ポテンシャルには、外側の層の電荷も足されます。], [$r = R \/ 2$ で 0.25 倍になり、外側の1倍より低くなります。電場は外向きなので、$phi$ は中ほど高いはずです。])
  ]
  #further[中に入れないものの中を知るには、もっと小さな粒子を打ちこんで、中の電場を通らせます。原子の中の電荷の並びも、$alpha$ 粒子を金の膜に打ちこみ、大きくはね返るものがあることから突き止められました。電荷が B のように広がっていたら、電場は中心に近いほど弱く、大きくははね返せません。]
]
