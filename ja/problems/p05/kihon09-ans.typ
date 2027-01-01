#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：円板の小さな部分（橙）と、3つの軸からの距離。左は板を真上から見た図（x 軸・y 軸は板の面の中、z 軸は手前向き）
#let fig-k09 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.9
  circle((0, 0), radius: R, fill: c.gray-l, stroke: (paint: c.ink, thickness: 1pt))
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-R - 0.35, 0), (R + 0.6, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -R - 0.35), (0, R + 0.5), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((R + 0.68, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, R + 0.56), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  let P = (1.25, 0.95)
  line((0, 0), P, stroke: (paint: c.green, thickness: 1.2pt))
  line((P.at(0), 0), P, stroke: (paint: c.red, thickness: 1.2pt, dash: "dashed"))
  line((0, P.at(1)), P, stroke: (paint: c.blue, thickness: 1.2pt, dash: "dotted"))
  circle((0, 0), radius: 0.1, fill: white, stroke: (paint: c.ink, thickness: 0.8pt))
  circle((0, 0), radius: 0.035, fill: c.ink, stroke: none)
  content((-0.12, -0.1), anchor: "north-east", lab(size: 8pt)[O])
  rect((P.at(0) - 0.09, P.at(1) - 0.09), (P.at(0) + 0.09, P.at(1) + 0.09), fill: c.orange, stroke: none)
  // 凡例（右）
  let x0 = 3.3
  let row(y, col, dash, body) = {
    line((x0, y), (x0 + 0.7, y), stroke: (paint: col, thickness: 1.2pt, dash: dash))
    content((x0 + 0.85, y), anchor: "west", lab(fill: col, body))
  }
  rect((x0 + 0.26, 1.11), (x0 + 0.44, 1.29), fill: c.orange, stroke: none)
  content((x0 + 0.85, 1.2), anchor: "west", lab(fill: c.orange)[小さな部分 $(x, y, 0)$])
  row(0.6, c.red, "dashed", [$x$ 軸からの距離 $abs(y)$])
  row(0.0, c.blue, "dotted", [$y$ 軸からの距離 $abs(x)$])
  row(-0.6, c.green, "solid", [$z$ 軸（手前向き）からの距離 $sqrt(x^2 + y^2)$])
})

#solution([9], level: "kihon", title: [対称性で軸を取りかえる：円板と球], aim: [慣性モーメントに出てくる「軸からの距離」を、軸ごとに正しく書くこと。対称性で等しくなる値を使って、積分を減らすこと。], fuda: "5-9", back: [第9節の慣性モーメントの定義、例題の一様な円板と一様な球])[
  #plan[慣性モーメントは「質量 $times$ 軸からの距離の2乗」の和です。3つの軸のそれぞれについて、軸からの距離の2乗を座標で書いて、足してみます。そのあと、対称性から等しいとわかる値（円板では $I_x = I_y$、球では $I_x = I_y = I_z$）を使うと、1つの和から1つの軸の値が決まります。]
  #solve[
    #strong[(1)]　点 $(x, y, 0)$ から、$x$ 軸までの距離は $abs(y)$、$y$ 軸までの距離は $abs(x)$、$z$ 軸までの距離は $sqrt(x^2 + y^2)$ です（図1）。面密度を $sigma$ とすると
    $ I_x = integral.double sigma y^2 dif A, quad I_y = integral.double sigma x^2 dif A, quad I_z = integral.double sigma (x^2 + y^2) dif A $
    です。3つ目の積分を2つの項に分けると、$I_y$ と $I_x$ の和になります。
    #kotae[距離は $abs(y)$、$abs(x)$、$sqrt(x^2 + y^2)$。2乗すると、3つ目は前の2つの和なので、$I_z = I_x + I_y$。]

    #zu([1], fig-k09, [$x y$ 平面の上の板を、$z$ 軸の正の側から見た図。小さな部分（橙）から3つの軸までの距離のあいだには、直角三角形の関係がある。])

    #strong[(2)]　円板を O のまわりに $90 degree$ 回すと、$x$ 軸の位置にあった直径が $y$ 軸に重なり、円板は自分自身にぴったり重なります。だから、$x$ 軸のまわりと $y$ 軸のまわりの値は等しく、$I_x = I_y$ です。(1) から $I_z = 2 I_x$ なので、次のようになります。
    $ I_x = 1 / 2 I_z = 1 / 2 times 1 / 2 M R^2 = 1 / 4 M R^2 $

    直接の積分では、$x$ 軸からの距離は $abs(y) = r abs(sin phi)$、面密度は $sigma = M \/ (pi R^2)$、面積要素は $r dif r dif phi$ です。
    $ I_x = sigma integral_0^(2 pi) (integral_0^R (r sin phi)^2 r dif r) dif phi = sigma times R^4 / 4 times pi = M / (pi R^2) times (pi R^4) / 4 = 1 / 4 M R^2 $
    #kotae[$I_x = (1 \/ 4) M R^2$。対称性から求めても、積分しても同じ。]

    #strong[(3)]　厚みのある物体では、点 $(x, y, z)$ から $x$ 軸までの距離の2乗は $y^2 + z^2$、$y$ 軸までは $x^2 + z^2$、$z$ 軸までは $x^2 + y^2$ です。$I_x + I_y$ には、$z^2$ の項が2回入ります。
    $ I_x + I_y = integral.triple_V rho (x^2 + y^2 + 2 z^2) dif V = I_z + 2 integral.triple_V rho z^2 dif V $
    薄い板では $z = 0$ なので最後の項が消えましたが、厚みがあると残ります。だから、$I_z = I_x + I_y$ は成り立ちません。

    3つの軸からの距離の2乗を足すと、$x^2$ も $y^2$ も $z^2$ も、ちょうど2回ずつ現れます。だから、その和は、どの点でも $2 r^2$ です。これに $rho dif V$ をかけて積分すると、示したい式になります。
    #kotae[厚みがあると $I_x$ と $I_y$ に $z^2$ の項が加わるから。3つの軸の距離の2乗の和は、どの点でも $2 r^2$ なので、$I_x + I_y + I_z = 2 integral.triple_V rho r^2 dif V$。]

    #strong[(4)]　球は、中心を通るどの軸のまわりにも同じ形なので $I_x = I_y = I_z$ です。この値を $I$ とすると、(3) の式の左辺は $3 I$ です。密度 $rho$ は一定なので
    $ 3 I = 2 rho integral_0^R r^2 times 4 pi r^2 dif r = 8 pi rho times R^5 / 5 $
    です。$rho = M \/ ((4 \/ 3) pi R^3) = 3 M \/ (4 pi R^3)$ を入れて、3で割ります。
    $ I = (8 pi R^5) / 15 times (3 M) / (4 pi R^3) = 2 / 5 M R^2 $
    #kotae[$I = (2 \/ 5) M R^2$。]
  ]
  #verify(
    unit: [$rho r^2 dif V$ の単位は $("kg/m"^3) times "m"^2 times "m"^3$、つまり kg·m² で、慣性モーメントの単位です。],
    other: [球を、$z$ 軸に垂直な薄い円板に切って足す方法でも求められます。高さ $z$ の円板の半径の2乗は $R^2 - z^2$、質量は $rho pi (R^2 - z^2) dif z$ なので、$z$ 軸のまわりの値は次のようになり、(4) の $8 pi rho R^5 \/ 15$ と一致します。
      $ integral_(-R)^R 1 / 2 rho pi (R^2 - z^2)^2 dif z = 1 / 2 rho pi times 16 / 15 R^5 = (8 pi rho R^5) / 15 $],
  )
  #pitfall[
    - 球にも $I_z = I_x + I_y$ を使う→これは厚みのない板だけの式です。→3つが等しい球では $I = 2 I$ となり、$I = 0$ という、ありえない答えになります。
    - 円板の直径のまわりも $(1 \/ 2) M R^2$ とする→直径のまわりでは、軸の近くにある部分が多く、垂直な軸のまわりより小さくなります。→(1) から $I_z = I_x + I_y = M R^2$ となって、はじめに与えられた $(1 \/ 2) M R^2$ と合いません。
  ]
  #further[厚みのある円柱（高さ $h$）で、重心を通り中心軸に垂直な軸のまわりの値は、(3) の $z^2$ の項が加わって $(1 \/ 4) M R^2 + (1 \/ 12) M h^2$ です。$h -> 0$ で円板の直径のまわりに、$R -> 0$ で細い棒に戻ります。軸の向きごとの値をまとめて扱う方法は、第13巻第7節「慣性テンソル」で学びます。]
]
