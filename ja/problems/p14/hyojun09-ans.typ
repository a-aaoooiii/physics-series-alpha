#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：旗（小さな図形）を O のまわりに ε = 28° 回し、続けて A のまわりに −28° 回す。合わせると平行移動 (a(1−cos ε), a sin ε)
#let fig-turn = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let e = 28deg
  let a = 3.0
  let rot(P, C, t) = {
    let (dx, dy) = (P.at(0) - C.at(0), P.at(1) - C.at(1))
    (C.at(0) + dx * calc.cos(t) - dy * calc.sin(t), C.at(1) + dx * calc.sin(t) + dy * calc.cos(t))
  }
  let O = (0, 0)
  let A = (a, 0)
  let F = ((4.6, -0.55), (5.5, -0.55), (5.5, -0.2), (4.95, -0.2), (4.95, 0.35), (4.6, 0.35))
  let F1 = F.map(P => rot(P, O, e))
  let F2 = F1.map(P => rot(P, A, -e))
  line((-0.4, 0), (6.4, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((6.46, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  let g = F.at(0)
  let g1 = F1.at(0)
  let g2 = F2.at(0)
  // 半径
  line(O, g, stroke: (paint: c.green, thickness: 0.4pt, dash: "dotted"))
  line(O, g1, stroke: (paint: c.green, thickness: 0.4pt, dash: "dotted"))
  line(A, g1, stroke: (paint: c.purple, thickness: 0.4pt, dash: "dotted"))
  line(A, g2, stroke: (paint: c.purple, thickness: 0.4pt, dash: "dotted"))
  line(..F, close: true, fill: c.blue-l, stroke: (paint: c.blue, thickness: 1.0pt))
  line(..F1, close: true, fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  line(..F2, close: true, fill: c.orange-l, stroke: (paint: c.orange, thickness: 1.0pt))
  // 回転の弧
  let pol(P, C) = (calc.sqrt(calc.pow(P.at(0) - C.at(0), 2) + calc.pow(P.at(1) - C.at(1), 2)), calc.atan2(P.at(0) - C.at(0), P.at(1) - C.at(1)))
  let (r0, t0) = pol(g, O)
  arc(O, start: t0, stop: t0 + e, radius: 1.35, anchor: "origin", stroke: (paint: c.green, thickness: 1.0pt), mark: (end: "stealth", fill: c.green, scale: 0.45))
  content((1.42, 0.36), anchor: "west", lab(fill: c.green)[$epsilon$])
  let (r1, t1) = pol(g1, A)
  arc(A, start: t1, stop: t1 - e, radius: 1.0, anchor: "origin", stroke: (paint: c.purple, thickness: 1.0pt), mark: (end: "stealth", fill: c.purple, scale: 0.45))
  content((3.72, 1.0), anchor: "west", lab(fill: c.purple)[$-epsilon$])
  // 平行移動
  arr(F.at(1), F2.at(1), color: c.red, w: 1.2pt)
  content((F2.at(1).at(0) + 0.12, 0.35), anchor: "west", lab(fill: c.red)[約 $epsilon a$])
  circle(O, radius: 0.065, fill: c.green, stroke: none)
  circle(A, radius: 0.065, fill: c.purple, stroke: none)
  content((0, -0.14), anchor: "north", lab(fill: c.green)[O])
  content((a, -0.14), anchor: "north", lab(fill: c.purple)[A])
  content((4.5, -0.45), anchor: "east", lab(size: 8pt, fill: c.blue)[はじめ])
  content((F1.at(5).at(0) - 0.15, F1.at(5).at(1) + 0.05), anchor: "east", lab(size: 8pt, fill: c.sub)[O のまわりに回したあと])
  content((F2.at(2).at(0) + 0.1, F2.at(2).at(1) + 0.2), anchor: "west", lab(size: 8pt, fill: c.orange)[A のまわりに戻したあと])
})

#solution([9], level: "hyojun", title: [2つの中心をもつ力はあるか], aim: [保存量どうしの差と括弧から新しい保存量を作り、対称性が増えると力の形がどこまで決まるかを読むこと。], fuda: "14-4, 14-9, 13-2", back: [第4節のポアソンの定理、第9節の生成子と保存量、第13巻第2節の小さな回転])[
  #plan[
    保存量が2つあるときは、まず差をとります。$x p_y$ と $y p_x$ の項が打ち消し合えば、もっと単純な保存量が残ります。次に括弧をとると、ポアソンの定理から、さらに新しい保存量が見つかります。

    運動量が保存されるとわかれば、${p_x, H} = 0$ は $U$ についての条件になります。(3) では、同じ手順を、図形を回す操作で言い直します。
  ]
  #solve[
    #strong[(1)]　2つの角運動量の差をとると
    $ ell_z - ell'_z = x p_y - (x - a) p_y = a p_y $
    です。左辺は保存量どうしの差なので一定で、$a$ は0でない定数です。したがって、$p_y$ も、どんな運動でも保存されます。

    次に、${ell_z, p_y}$ を計算します。$p_y$ の偏微分で0でないのは $partial p_y \/ partial p_y = 1$ だけなので、括弧に残るのは $(partial ell_z \/ partial y)(partial p_y \/ partial p_y)$ の項です。$partial ell_z \/ partial y = -p_x$ から
    $ {ell_z, p_y} = -p_x $
    となります。$ell_z$ も $p_y$ も時刻をじかに含まない保存量なので、ポアソンの定理から、その括弧 $-p_x$ も保存量です。したがって、$p_x$ も保存されます。
    #kotae[$ell_z - ell'_z = a p_y$ から $p_y$ が、${ell_z, p_y} = -p_x$ から $p_x$ が保存される。]

    #strong[(2)]　$p_x$ がどんな運動でも保存されることは、${p_x, H} = 0$ が、相空間のどの点でも成り立つことです。$p_x$ と $H$ の括弧に残るのは、$-(partial p_x \/ partial p_x)(partial H \/ partial x)$ の項で
    $ {p_x, H} = -(partial H) / (partial x) = -(partial U) / (partial x) = 0, quad {p_y, H} = -(partial U) / (partial y) = 0 $
    です。はじめの位置はどこにでも選べるので、どの場所でも $U$ の2つの偏微分が0です。$U$ は $x$ の向きにも $y$ の向きにも変わらないので、どこでも同じ値です。力 $-nabla U$ は、どこでも0になります。

    つまり、違う2点のまわりの角運動量を両方とも保存するのは、力がはたらかないときだけです。力が0でない中心力の中心は、1つしかありません。
    #kotae[${p_x, H} = -partial U \/ partial x = 0$、${p_y, H} = -partial U \/ partial y = 0$ がどこでも成り立つので、\ $U$ は一定で、力は0。]

    #strong[(3)]　原点のまわりに小さな角 $epsilon$ だけ回すと、点 $(x, y)$ は $epsilon (-y, x)$ だけ動きます。A のまわりの $-epsilon$ の回転では、A から測った位置 $(x - a, y)$ を使い、動きは $-epsilon (-y, x - a)$ です。

    2つめの回転は、1つめで動いたあとの点に行います。けれども、その点のずれは $epsilon$ の1次なので、2つめの動きに入る影響は $epsilon^2$ の程度です。$epsilon$ の1次では、2つの動きを足すだけでよく
    $ epsilon (-y, x) - epsilon (-y, x - a) = (0, epsilon a) $
    となります。$x$ と $y$ が消えて、どの点も、$y$ の向きに同じ長さ $epsilon a$ だけ動きます。回して戻したので向きはもとのままで、残るのは#strong[平行移動]です（図2）。

    保存量は、$H$ を変えない変換を生み出します。$ell_z$ と $ell'_z$ が保存されるなら、O のまわりに回しても、A のまわりに回しても、$H$ は変わりません。それなら、2つを続けて行った $y$ の向きの平行移動でも、$H$ は変わりません。その変換を生み出すのが $ell_z - ell'_z = a p_y$ で、(1) の1行めと同じことです。

    $y$ の向きの平行移動と回転を組み合わせれば、ほかの向きの平行移動も作れます。これが ${ell_z, p_y} = -p_x$ の意味です。どこへずらしても変わらない $U$ は、一定です。
    #kotae[$y$ の向きに $epsilon a$ だけずらす平行移動。\ 2つの回転で $H$ が変わらなければ、この平行移動でも変わらない。]

    #zu([2], fig-turn, [O のまわりに $epsilon$ だけ回し（灰色）、続けて A のまわりに $-epsilon$ だけ回す（橙）。向きはもとに戻り、図形は、ほぼ $y$ の向きに $epsilon a$ だけずれる（角は大きく描いた）。])

    #strong[(4)]　中心力なので、$ell_z$ はいつも一定です。$ell'_z = ell_z - a p_y$ も一定になるのは、力の $y$ 成分がずっと0で、$p_y$ が変わらないときです。力は O と物体を結ぶ直線にそうので、力が0でないかぎり、物体は $x$ 軸の上にいなければなりません。答えは、直線 OA（$x$ 軸）の上だけを動く運動で、$ell_z = ell'_z = 0$ のままです。

    ポアソンの定理は、${p_y, H} = 0$ が、相空間の#strong[どの点でも]成り立つことを使っています。括弧の計算では、$q$ や $p$ を少しずらしたときの変わり方（偏微分）をとるからです。ところが、いまの ${p_y, H} = -partial U \/ partial y$ は、$x$ 軸から少しずれた点では0ではありません。だから、$-p_x$ が一定だとは言えません。実際、$p_x$ は、$x$ 軸にそう力で変わります。
    #kotae[直線 OA の上だけを動く運動。\ ${p_y, H} = 0$ が、相空間のどの点でも成り立つわけではないから。]
  ]
  #verify(
    unit: [$a p_y$ は m×kg·m/s で、角運動量の単位 kg·m²/s です。生み出す変換 $epsilon a$ は、単位のない角と長さの積で、長さの単位になります。],
    limit: [$a -> 0$ とすると、2つの点が重なって $ell_z - ell'_z = 0$ となり、新しい保存量は出てきません。中心が1つなら、力が0でなくてもかまわないことと合います。],
    number: [(3) で、O のまわりに $90 degree$、A のまわりに $-90 degree$ 回すと、原点は $(a, a)$ に、点 $(a, 0)$ は $(0, a)$ を経て $(2 a, a)$ に移ります。どちらも $(a, a)$ だけずれていて、大きな角でも、ぴったり平行移動です。],
  )
  #pitfall[
    - (1) で、${ell_z, p_y}$ を $p_y$ としてしまう誤りです。これでは新しい保存量が出ません。$y$ の向きの運動量は、回すと $x$ 成分をもつので、$p_x$ が出るはずです。
    - (2) で、${p_y, H} = 0$ だけから「力は0」とする誤りです。それで言えるのは $U$ が $y$ によらないことだけで、$x$ の向きの力は残ります。
    - (3) で、「$epsilon$ 回して $-epsilon$ 回すのだから、もとに戻る」とする誤りです。戻るのは図形の向きだけです。回す中心が違うと、位置は $epsilon a$ だけずれます。
  ]
  #further[
    空間の中で、O と A の両方に引力の中心があると、直線 OA を軸とする回転では何も変わらないので、その軸のまわりの角運動量だけは保存されます。2つの原子核に引かれる電子では、この量が、状態を区別する目印になります。
  ]
]
