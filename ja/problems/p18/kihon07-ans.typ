#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2(a)：q を中心とする1辺 2d の立方体。下の面が平面の上の正方形。(b) 真上から見た平面。正方形と、半径 d、√2 d、√3 d の円
#let k07-pr(p) = (p.at(1) * 1.2 - p.at(0) * 0.55, p.at(2) * 1.2 - p.at(0) * 0.38)
#let fig-k07a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let P = k07-pr
  line(P((-1.55, -1.7, 0)), P((-1.55, 1.7, 0)), P((1.55, 1.7, 0)), P((1.55, -1.7, 0)), close: true, fill: luma(236), stroke: (paint: c.sub, thickness: 0.6pt))
  line(P((-1, -1, 0)), P((-1, 1, 0)), P((1, 1, 0)), P((1, -1, 0)), close: true, fill: c.blue-l, stroke: (paint: c.blue, thickness: 1.1pt))
  let e = (paint: c.ink, thickness: 0.7pt)
  let dsh = (paint: c.sub, thickness: 0.6pt, dash: "dashed")
  line(P((1, -1, 0)), P((1, -1, 2)), P((1, 1, 2)), P((1, 1, 0)), stroke: e)
  line(P((1, 1, 2)), P((-1, 1, 2)), P((-1, 1, 0)), stroke: e)
  line(P((1, -1, 2)), P((-1, -1, 2)), P((-1, 1, 2)), stroke: e)
  line(P((-1, -1, 0)), P((-1, -1, 2)), stroke: dsh)
  for (sx, sy) in ((1, 1), (1, -1), (-1, 1), (-1, -1)) {
    line(P((0, 0, 1)), P((sx, sy, 0)), stroke: (paint: c.orange, thickness: 0.7pt))
  }
  circle(P((0, 0, 1)), radius: 0.09, fill: c.red, stroke: none)
  content(P((0, 0, 1)), anchor: "south", padding: 0.13, lab[$q$])
  content((0, -1.05), lab[(a) 1辺 $2 d$ の立方体])
  // (b)
  let o = (6.2, 0.95)
  let u = 0.9
  let ring(r, col, d) = circle(o, radius: r * u, stroke: (paint: col, thickness: 1pt, dash: d))
  rect((o.at(0) - u, o.at(1) - u), (o.at(0) + u, o.at(1) + u), fill: c.blue-l, stroke: (paint: c.blue, thickness: 1.1pt))
  ring(1, c.green, "dashed")
  ring(calc.sqrt(2), c.green, "dashed")
  ring(calc.sqrt(3), c.orange, none)
  circle(o, radius: 0.05, fill: c.sub, stroke: none)
  content((o.at(0), o.at(1) + 0.1), anchor: "south", lab(size: 8pt, fill: c.blue)[$1 \/ 3$])
  let tag(r, a, y, col, t) = {
    let p = (o.at(0) + r * u * calc.cos(a), o.at(1) + r * u * calc.sin(a))
    line(p, (o.at(0) + 2.0, y), stroke: (paint: col, thickness: 0.5pt))
    content((o.at(0) + 2.05, y), anchor: "west", lab(size: 8pt, fill: col, t))
  }
  tag(calc.sqrt(3), 38deg, 2.1, c.orange, [$sqrt(3) d$：0.500])
  tag(calc.sqrt(2), 10deg, 1.2, c.green, [$sqrt(2) d$：0.423])
  tag(1, -20deg, 0.45, c.green, [$d$：0.293])
  content((o.at(0), -1.05), lab[(b) 真上から見た平面（数は、電荷の割合）])
})

#solution([7], level: "kihon", title: [真下の正方形に集まる電荷], aim: [鏡像法の答えを、電場の流線の数として読み、面電荷密度を積分しなくても電荷を数えられるようにすること。], fuda: "18-5, 7-10", back: [第5節の接地した平面の像と表面に現れる電荷、第7巻第10節の立体角])[
  #plan[平面の上の点は、$q$ と見かけの電荷 $-q$ から同じ距離にあります。2つの電場を成分で足すと、面にそった成分は消え、法線成分は2倍になります。点電荷 $q$ の流束は、どの向きにも同じ割合で出ていくので、立体角に比例します。(2) では、正方形が立方体の1つの面になることを使います。]
  #solve[
    #strong[(1)]　平面の上の点を P とし、$q$ から P までの距離を $ell$ とします。P から $-q$ までの距離も $ell$ です。$q$ の電場は P で $q$ から遠ざかる向き、$-q$ の電場は P から $-q$ へ向かう向きで、大きさはどちらも $q \/ (4 pi epsilon_0 ell^2)$ です。

    $q$ は高さ $d$ にあるので、$q$ の電場の $z$ 成分は、大きさに $-d \/ ell$ をかけたものです。$-q$ は深さ $d$ にあるので、$-q$ の電場の $z$ 成分も、大きさに $-d \/ ell$ をかけたものです。2つを足すと
    $ E_z = -2 times q / (4 pi epsilon_0 ell^2) times d / ell $
    で、$q$ だけのときのちょうど2倍です。面にそった成分は逆向きなので、打ち消し合います。

    平面の一部分に現れる電荷は、面電荷密度 $epsilon_0 E_z$ を、その部分で足したものです。$E_z$ が $q$ だけの電場の2倍なので、この和の大きさは「$q$ だけの電場が、その部分を上から下へ通りぬける流束」の $2 epsilon_0$ 倍です。

    $q$ だけの電場は、どの向きにも同じ強さで広がり、全部の流束は $q \/ epsilon_0$ です。$q$ から見た立体角が $Omega$ の部分を通りぬける流束は、そのうちの $Omega \/ (4 pi)$ の割合です。電荷は、これに負の符号をつけて、次のようになります。
    $ -2 epsilon_0 times q / epsilon_0 times Omega / (4 pi) = -(q Omega) / (2 pi) $
    #kotae[2つの電場の法線成分は等しく、同じ向きなので2倍。\ 電荷は $-2 epsilon_0 times (q \/ epsilon_0) times Omega \/ (4 pi) = -q Omega \/ (2 pi)$。]

    #strong[(2)]　$q$ を中心とする、1辺 $2 d$ の立方体を考えます。$q$ から面までの距離は $d$ なので、下の面はちょうど平面 $z = 0$ の上にのり、問題の正方形と重なります（図2(a)）。

    立方体の6つの面は、中心から見るとどれも同じ形なので、すべての向きの立体角 $4 pi$ を6等分します。正方形の立体角は $4 pi \/ 6 = 2 pi \/ 3$ です。(1) の式に入れると、次のようになります。
    $ -q / (2 pi) times (2 pi) / 3 = -q / 3 $
    #kotae[$-q \/ 3$。]

    #zu([2], fig-k07a, [(a) $q$ を中心とする立方体。下の面が、平面の上の正方形になる。(b) 正方形と3つの円。数は、平面全体に現れる電荷 $-q$ のうち、その中に入る割合。])

    #strong[(3)]　$q$ の真下を中心とする円は、$q$ から見ると円錐の広がりに見えます。円の半径が $s$ なら、$tan theta = s \/ d$ です。円の中の電荷は
    $ -q / (2 pi) times 2 pi (1 - cos theta) = -q (1 - cos theta) $
    です。半分になるのは $cos theta = 1 \/ 2$、つまり $theta = 60 degree$ のときで、半径は $d tan 60 degree = sqrt(3) d$ です。

    正方形の内側に接する円の半径は $d$ で、$cos theta = d \/ sqrt(d^2 + d^2) = 1 \/ sqrt(2)$ です。頂点を通る円の半径は $sqrt(2) d$ で、$cos theta = d \/ sqrt(d^2 + 2 d^2) = 1 \/ sqrt(3)$ です。電荷の大きさは
    $ q (1 - 1 / sqrt(2)) approx 0.293 q, quad q (1 - 1 / sqrt(3)) approx 0.423 q $
    です。面電荷はどこでも同じ符号なので、正方形の電荷の大きさは、この2つのあいだにあるはずです。$1 \/ 3 approx 0.333$ は、たしかにあいだにあります。
    #kotae[半分が入る円の半径は $sqrt(3) d$（およそ $1.73 d$）。\ 内側の円は $-0.293 q$、外側の円は $-0.423 q$ で、$-q \/ 3$ はそのあいだ。]
  ]
  #verify(
    limit: [平面全体を、どこまでも広い円と見ると、$theta$ は $90 degree$ に近づき、立体角は $2 pi$（すべての向きの半分）になります。電荷は $-q times 2 pi \/ (2 pi) = -q$ で、平面に現れる電荷の合計と一致します。],
    other: [#set par(justify: false);$q$ の真下の小さな面積 $Delta S$ の立体角は $Delta S \/ d^2$ なので、電荷は $-q Delta S \/ (2 pi d^2)$、面電荷密度は $-q \/ (2 pi d^2)$ です。鏡像法で求めた面電荷密度 $-q d \/ (2 pi (s^2 + d^2)^(3 \/ 2))$ に $s = 0$ を入れた値と一致します。],
  )
  #pitfall[
    #slip([$q$ だけの電場で数えて、電荷を $-q Omega \/ (4 pi)$ とする], [平面の上の電場は、$q$ の分だけではありません。導体の表面に現れた電荷（見かけの電荷 $-q$）も、同じ大きさの法線成分をつくります。], [平面全体の電荷が $-q \/ 2$ になり、合計の $-q$ と合いません。(2) は $-q \/ 6$ になりますが、(3) の円の値もそろって半分になるので、円ではさむ確かめでは気づけません。])
    #slip([円の中の電荷に、正方形と円の面積の比 $4 \/ pi$ をかけて、正方形の電荷とする], [面電荷は一様ではなく、真下から離れるほどうすくなります。], [$0.293 times 4 \/ pi approx 0.373$ となり、$1 \/ 3$ より大きく出ます。この値も 0.293 と 0.423 のあいだにあるので、円ではさむ確かめでは気づけません。頂点を通る円から、面積の比 $2 \/ pi$ で同じように出すと、$0.423 times 2 \/ pi approx 0.269$ です。正方形の中に入っている円の 0.293 より小さくなるので、気づけます。])
  ]
  #further[使ったのは、「$q$ から正方形までの高さが、辺の半分に等しい」ことです。高さが違うと立方体にならず、この数え方は使えません。正方形の大きさをそのままにして、高さだけを0に近づけると、正方形の立体角は $2 pi$ に近づき、電荷のほとんどが正方形に集まります。]
]
