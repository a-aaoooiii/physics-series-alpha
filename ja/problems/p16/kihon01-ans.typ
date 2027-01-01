#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：(a) E_A = (y, −x)/2、(b) E_B = (y, x)/2。8点の矢印（a = 1 として、0.5 倍）
#let k01-panel(f, extra) = cetz.canvas(length: 1.3cm, {
  import cetz.draw: *
  extra
  axes2(r: 1.4, pad: 0.15)
  for (x, y) in ((1, 0), (-1, 0), (0, 1), (0, -1), (1, 1), (1, -1), (-1, 1), (-1, -1)) {
    let (u, v) = f(x, y)
    arr((x, y), (x + 0.5 * u, y + 0.5 * v), color: c.orange, w: 1.3pt)
    circle((x, y), radius: 0.045, fill: c.ink, stroke: none)
  }
})
#let fig-k01a = {
  set text(size: 9pt)
  let circles = {
    cetz.draw.circle((0, 0), radius: 1, stroke: (paint: c.blue, thickness: 0.6pt, dash: "dashed"))
    cetz.draw.circle((0, 0), radius: calc.sqrt(2), stroke: (paint: c.blue, thickness: 0.6pt, dash: "dashed"))
  }
  let diags = {
    cetz.draw.line((-1.4, -1.4), (1.4, 1.4), stroke: (paint: c.blue, thickness: 0.6pt, dash: "dashed"))
    cetz.draw.line((-1.4, 1.4), (1.4, -1.4), stroke: (paint: c.blue, thickness: 0.6pt, dash: "dashed"))
    cetz.draw.content((1.42, 1.36), anchor: "west", lab(size: 8pt, fill: c.blue)[$y = x$])
    cetz.draw.content((1.42, -1.36), anchor: "west", lab(size: 8pt, fill: c.blue)[$y = -x$])
  }
  grid(columns: 2, column-gutter: 12mm, row-gutter: 5pt, align: center + horizon,
    k01-panel((x, y) => (y / 2, -x / 2), circles), k01-panel((x, y) => (y / 2, x / 2), diags),
    [(a) $bold(E)_upright(A)$：回転], [(b) $bold(E)_upright(B)$：伸び縮み],
  )
}

#solution([1], level: "kihon", title: [ずれの流れを、2つの流れに分ける], aim: [流れを「回転」と「伸び縮み」の和に分け、循環も羽根車の回転も、回転の分だけで決まることをつかむこと。], fuda: "16-1, 16-2", back: [第1節の循環と勾配の場、第2節の回転と羽根車])[
  #plan[(1) は8点の座標を式に入れて矢印を描きます。(2) は、線積分が足し算でできていることを使います。和の場の循環は、それぞれの場の循環の和なので、片方が勾配の場なら、その分の循環は0です。(3) は、図に描いた軸の上の4点を、羽根車の腕の先と見ます。]
  #solve[
    #strong[(1)]　8点の座標を式に入れます。たとえば点 $(1, 0)$ では、$bold(E)_upright(A) = (a \/ 2)(0, -1, 0)$ で下向き、$bold(E)_upright(B) = (a \/ 2)(0, 1, 0)$ で上向きです。点 $(1, 1)$ では、$bold(E)_upright(A) = (a \/ 2)(1, -1, 0)$ で右下向き、$bold(E)_upright(B) = (a \/ 2)(1, 1, 0)$ で右上向きです。残りの6点も同じように計算して描くと、図2のようになります。

    $bold(E)_upright(A)$ は、位置ベクトル $(x, y, 0)$ との内積が $(a \/ 2)(y x - x y) = 0$ なので、原点を中心とする円にそっています。大きさは $(a \/ 2) sqrt(x^2 + y^2)$ で、原点からの距離に比例します。矢印の向きと合わせると、角速度 $a \/ 2$ で時計回りに回る円板と同じ動きです。

    直線 $y = x$ の上の点 $(x, x, 0)$ では、$bold(E)_upright(B) = (a \/ 2)(x, x, 0)$ で、原点から外を向きます。直線 $y = -x$ の上の点 $(x, -x, 0)$ では、$bold(E)_upright(B) = -(a \/ 2)(x, -x, 0)$ で、原点のほうを向きます。水のかたまりを、$y = x$ の向きに引き伸ばし、$y = -x$ の向きに縮める動きです。
    #zu([2], fig-k01a, [8点での速度の矢印（橙）。(a) は時計回りに回る流れ、(b) は直線 $y = x$ にそって外へ伸び、直線 $y = -x$ にそって内へ縮む流れ。同じ点の2つの矢印を足すと、図1の矢印になる。])
    #kotae[図は図2。$bold(E)_upright(A)$ は角速度 $a \/ 2$ の時計回りの回転。$bold(E)_upright(B)$ は、$y = x$ の向きの伸びと、$y = -x$ の向きの縮み。]

    #strong[(2)]　$bold(E)_upright(A)$ は $z$ によらず、$z$ 成分もないので、回転の $x$ 成分と $y$ 成分は0です。$z$ 成分は
    $ (op("rot") bold(E)_upright(A))_z = (partial) / (partial x) (-(a x) / 2) - (partial) / (partial y) ((a y) / 2) = -a / 2 - a / 2 = -a $
    #par(justify: false)[です。次に $f$ を探します。$partial f \/ partial x = a y \/ 2$ と $partial f \/ partial y = a x \/ 2$ を満たす関数として、$f = a x y \/ 2$ があります。]

    閉じた道 $C$ の循環は、道の小さな部分ごとの内積を足したものです。内積は、$bold(E)_upright(A)$ の分と $bold(E)_upright(B)$ の分の和に分けられるので
    $ integral.cont_C bold(E) dot dif bold(r) = integral.cont_C bold(E)_upright(A) dot dif bold(r) + integral.cont_C nabla f dot dif bold(r) $
    です。右の項は、1周したときの $f$ の変化です。終わりの点は始まりの点と同じなので、この変化は、どんな道でも0です。残るのは $bold(E)_upright(A)$ の循環だけです。
    #kotae[$op("rot") bold(E)_upright(A) = (0, 0, -a)$、$f = a x y \/ 2$。勾配の場 $bold(E)_upright(B)$ の循環は0なので、$bold(E)$ の循環は $bold(E)_upright(A)$ の循環に等しい。]

    #strong[(3)]　腕の長さを $ell$ とします。$x$ 軸の向きの腕の両端は $(plus.minus ell \/ 2, 0)$ です。$bold(E)_upright(A)$ の $y$ 成分は $-a x \/ 2$ なので、両端の速度の差は $-a ell \/ 2$ です。長さ $ell$ で割ると、角速度は $-a \/ 2$ です。$bold(E)_upright(B)$ の $y$ 成分は $+a x \/ 2$ なので、角速度は $+a \/ 2$ です。

    $y$ 軸の向きの腕の両端は $(0, plus.minus ell \/ 2)$ です。上の端が右へ押されると時計回りなので、角速度は「$x$ 成分の差 $div ell$」に負の符号をつけたものです。$x$ 成分はどちらの流れも $a y \/ 2$ なので、角速度はどちらも $-a \/ 2$ です。まとめると、次の表になります。
    #align(center, table(
      columns: 4, stroke: none, inset: (x: 10pt, y: 5pt), align: center + horizon,
      fill: (_, y) => if y == 0 { c.gray-l } else { none },
      [], [$bold(E)_upright(A)$（回転）], [$bold(E)_upright(B)$（伸び縮み）], [合わせた流れ $bold(E)$],
      [$x$ 軸の向きの腕], [$-a \/ 2$], [$+a \/ 2$], [$0$],
      [$y$ 軸の向きの腕], [$-a \/ 2$], [$-a \/ 2$], [$-a$],
      [2本の平均], [$-a \/ 2$], [$0$], [$-a \/ 2$],
    ))
    伸び縮みの流れは、2本の腕を逆向きに同じ速さで回そうとするので、十字を回しません。残る $bold(E)_upright(A)$ の分が、十字を $-a \/ 2$ で回します。

    流線がまっすぐなのは、$x$ 軸の向きの腕のところで、回転の分と伸び縮みの分がちょうど打ち消し、水が横へそれないからです。けれども、$y$ 軸の向きの腕では2つの分が強め合います。まっすぐな流線の中に、回転の分が隠れています。
    #kotae[$x$ 軸の向きの腕は $-a \/ 2$ と $+a \/ 2$、$y$ 軸の向きの腕は $-a \/ 2$ と $-a \/ 2$。伸び縮みの分は平均0なので、回転の分で $-a \/ 2$（時計回り）に回る。]
  ]
  #verify(
    number: [原点を中心とする半径 $R$ の円で、(2) を確かめます。$bold(E)_upright(A)$ は円にそって時計回りで、大きさは $a R \/ 2$ です。反時計回りの循環は $-(a R \/ 2) times 2 pi R = -pi a R^2$ になり、もとの流れの、回転 $-a$ と円の面積 $pi R^2$ の積と一致します。],
    other: [図2の (a) と (b) で、同じ点の矢印を足してみます。点 $(1, 1)$ では、縦の成分が打ち消して $(a, 0, 0)$ になり、点 $(1, 0)$ では、2つの矢印が打ち消して0になります。どちらも図1の矢印です。],
  )
  #pitfall[
    - 羽根車の角速度を、回転の $z$ 成分そのものの $-a$ とする→回転は「面積あたりの循環」で、角速度の2倍です。→$bold(E)_upright(A)$ は角速度 $a \/ 2$ で回る円板の動きなので、その上に置いた羽根車も、円板といっしょに $a \/ 2$ で回るはずです。$a$ では、円板より速く回ってしまいます。
    - 図2(b) の矢印は向きがぐるぐる変わるので、$bold(E)_upright(B)$ にも回転があると考える→回転の $z$ 成分は $a \/ 2 - a \/ 2 = 0$ です。→原点のまわりの円を1周すると、矢印は、円にそう向き、外向き、逆向き、内向き、と入れかわります。円にそう成分は打ち消し合って、循環は0です。
  ]
  #further[なめらかな流れは、小さな範囲で見ると、いつも「平行移動、回転、伸び縮み」の3つの和になります。流体の粘りけによる力を生むのは、このうち伸び縮みの分だけです（第59巻第7節「ナビエ-ストークス方程式」）。]
]
