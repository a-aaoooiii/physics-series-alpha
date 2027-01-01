#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第3節 ステップ4・第8節 ステップ2 は、一様な円輪の軸の上で、軸の向きの成分だけを求める。ここは半分ずつ逆符号の円輪で、軸の上のどこでもポテンシャルが0なのに、軸に垂直な電場が残る。軸の上のポテンシャルだけでは電場の何がわからないかを問い、遠くで双極子の電場と一致させる。

// 図1：xy 平面の円輪（斜め上から見る。右が y の正の向き、手前が x の正の向き）。右半分 λ（赤）、左半分 −λ（青の二重でない太線）
#let fig-k08 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (rx, ry) = (1.45, 0.48)
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, -0.8), (0, 2.2), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 2.25), anchor: "south", lab(fill: c.sub)[$z$])
  line((-1.9, 0), (2.2, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.25, 0), anchor: "west", lab(fill: c.sub)[$y$])
  line((0.35, 0.78), (-0.42, -0.94), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((-0.46, -0.98), anchor: "north-east", lab(fill: c.sub)[$x$])
  let half(a0, a1, col) = line(..range(41).map(i => { let t = a0 + (a1 - a0) * i / 40; (rx * calc.cos(t), ry * calc.sin(t)) }), stroke: (paint: col, thickness: 2.2pt))
  // 斜めの x 軸が輪を横切る点（向き 90° と 270° のあたり）を境目にする
  half(-90deg - 12deg, 90deg - 12deg, c.red)
  half(90deg - 12deg, 270deg - 12deg, c.blue)
  content((1.15, -0.42), anchor: "north-west", lab(fill: c.red)[$lambda$])
  content((-1.15, -0.42), anchor: "north-east", lab(fill: c.blue)[$-lambda$])
  content((0.7, 0.03), anchor: "south", lab[$a$])
  circle((0, 1.5), radius: 0.05, fill: c.ink, stroke: none)
  content((0.1, 1.52), anchor: "west", lab[P$(0, 0, z)$])
})

#problem([8], level: "kihon", title: [半分ずつ逆符号に帯電した円輪], fuda: "17-8, 17-10", time: [15分], types: ([説明],))[
  $x y$ 平面に、原点を中心とする半径 $a$ の円輪があります。円輪の $y > 0$ の半分には線電荷密度 $lambda$（$lambda > 0$）、$y < 0$ の半分には線電荷密度 $-lambda$ の電荷が、どちらも一様に広がって固定されています（図1）。

  #zu([1], fig-k08, [半分ずつ逆符号に帯電した円輪（斜め上から見る）と、軸の上の点 P。])

  $z$ 軸の上の点 P$(0, 0, z)$ を考えます。静電ポテンシャル $phi$ の基準は無限遠です。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$z$ 軸の上のどこでも $phi = 0$ であることを、積分をせずに示しなさい。],
    [(2)　P の電場を、向きも含めて求めなさい。中心 $z = 0$ での大きさも答えなさい。],
    [(3)　この円輪の双極子モーメント $bold(p)$ を求めなさい。双極子から $bold(p)$ に垂直な向きへ、十分遠い距離 $z$ だけ離れた点の電場は、$bold(p)$ と逆向きで、大きさが $p \/ (4 pi epsilon_0 z^3)$ です。(2) の答えが、$z$ が $a$ よりずっと大きいところで、これと一致することを確かめなさい。],
    [(4)　(1) の「軸の上で $phi = 0$」だけから、電場についてわかるのは何ですか。円輪全体が一様に帯電しているときには、軸の上の $phi$ だけで電場が求まりました。この円輪ではそれだけで足りない理由を、説明しなさい。],
  )
]
