#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：到達テスト6(4)・確認問題2.3・4.1(3) は、z 軸の1つの穴のまわりの循環。ここは領域の形を5つ判定し、穴が2つのときの道の回り方を数えて、循環が0の道が1つあってもポテンシャルが作れるとは限らないことを見る。
// 目次案からの変更：目安を 15分→20分（領域を5つ判定するため）。

// 図1：2本の軸（紙面に垂直）と、4つの閉じた道。左：C1・C2・C3、右：8の字の C4
#let fig-k05 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let ax(x, n) = {
    circle((x, 0), radius: 0.1, fill: white, stroke: (paint: c.ink, thickness: 0.9pt))
    circle((x, 0), radius: 0.035, fill: c.ink, stroke: none)
    content((x, -0.16), anchor: "north", lab(size: 8pt)[軸#n])
  }
  let loop(cx, a, b, col, u) = {
    circle((cx, 0), radius: (a, b), stroke: (paint: col, thickness: 1.1pt))
    arr((cx + a * calc.cos(u - 6deg), b * calc.sin(u - 6deg)), (cx + a * calc.cos(u + 6deg), b * calc.sin(u + 6deg)), color: col, w: 1.1pt, s: 0.6)
  }
  group({
    loop(-0.95, 0.68, 0.72, c.blue, 90deg)
    loop(0.95, 0.68, 0.72, c.green, 90deg)
    loop(0, 2.35, 1.45, c.orange, 90deg)
    ax(-0.95, 1); ax(0.95, 2)
    content((-0.95, 0.85), anchor: "south", lab(fill: c.blue)[$C_1$])
    content((0.95, 0.85), anchor: "south", lab(fill: c.green)[$C_2$])
    content((0, 1.55), anchor: "south", lab(fill: c.orange)[$C_3$])
  })
  group({
    translate((5.9, 0))
    let g(u) = (-2.0 * calc.cos(u), -0.95 * calc.sin(2 * u))
    line(..range(121).map(i => g(i * 3deg)), close: true, stroke: (paint: c.purple, thickness: 1.1pt))
    for u in (0deg, 58deg, 122deg, 180deg, 238deg, 302deg) { arr(g(u - 3.5deg), g(u + 3.5deg), color: c.purple, w: 1.1pt, s: 0.6) }
    ax(-1.15, 1); ax(1.15, 2)
    content((0, 0.55), anchor: "south", lab(fill: c.purple)[$C_4$])
  })
})

#problem([5], level: "kihon", title: [縮められる道と、縮められない道], fuda: "16-4", time: [20分], types: ([説明],))[
  ひとつながりの領域で、その中のどんな閉じた道も、領域から出ずに少しずつ縮めて1点にできるとき、その領域は単連結だといいます。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　次の (a)〜(e) の領域が、単連結かどうかを答えなさい。単連結でないものは、縮められない道を1つ挙げなさい。単連結のものは、道をどう縮めればよいかを説明しなさい。
      - (a) 空間から、$z$ 軸を除いた領域
      - (b) 空間から、1つの点を除いた領域
      - (c) ドーナツの形をした物体の中
      - (d) 空間から、1つの円の円周を除いた領域
      - (e) 中心が同じで半径の違う2つの球面の、あいだの領域
    ],
    [(2)　$z$ 軸に平行な2本の直線を、軸1、軸2とします。軸1のまわりの渦の場を3倍したものと、軸2のまわりの渦の場を $-2$ 倍したものを足した場を $bold(E)$ とします（電場とは限りません）。「軸のまわりの渦の場」は、軸からの距離を $s$ として、大きさが $1 \/ s$、向きが軸を中心とする円にそって反時計回りの場です。軸の外で回転は0で、軸を反時計回りに1周する円の循環は $2 pi$ です（このことは使ってかまいません）。図1の4つの閉じた道 $C_1$〜$C_4$ にそった $bold(E)$ の循環を求めなさい。また、$C_1$ の循環が、軸1だけを囲むかぎり、道の形によらない理由を説明しなさい。],
    [(3)　軸1を反時計回りに2周し、続けて軸2を反時計回りに3周して、出発点にもどる道の循環を求めなさい。この結果から、「2本の軸を除いた領域の全体で、$bold(E) = -nabla phi$ となる関数 $phi$ がある」と言えますか。理由も答えなさい。],
  )
  #zu([1], fig-k05, [2本の軸（紙面に垂直。手前が $z$ 軸の正の向き）と、閉じた道。$C_1$ は軸1だけ、$C_2$ は軸2だけ、$C_3$ は両方を、反時計回りに囲む。8の字の道 $C_4$ は、軸1を反時計回り、軸2を時計回りに回る。])
]
