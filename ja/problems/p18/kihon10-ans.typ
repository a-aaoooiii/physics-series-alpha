#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：s∞ = 0, (√3/2)R, √3 R, √5 R の流線。流線の式 s²(1 + 2R³/r³) = s∞²（r² = s² + z²）を、各 z で s について二分法で解く。
// s² (1 + 2R³/r³) は、球の外（r ≥ R）では s とともに増えるので、解は1つ。球に着く点は s = s∞/√3
#let k10-s(z, si) = {
  // R = 1 の単位。球の外の解（なければ none）
  let f(s) = s * s * (1 + 2 / calc.pow(s * s + z * z, 1.5))
  let lo = if calc.abs(z) < 1 { calc.sqrt(1 - z * z) } else { 0.0 }
  if calc.abs(z) < 1 and f(lo) > si * si { return none }
  let hi = si + 0.01
  if calc.abs(z) < 1 and hi < lo { return none }
  for i in range(45) {
    let m = (lo + hi) / 2
    if m * m + z * z > 1e-9 and f(m) < si * si { lo = m } else { hi = m }
  }
  (lo + hi) / 2
}
#let fig-k10a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.3
  let zm = 3.6
  let sr = calc.sqrt(3)
  let far = (paint: c.line, thickness: 0.7pt, dash: "dashed")
  line((-zm * R - 0.2, 0), (zm * R + 0.35, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((zm * R + 0.42, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
  line((0, R), (0, 2.45 * R), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  // 球（上半分）
  arc((R, 0), start: 0deg, stop: 180deg, radius: R, fill: luma(228), stroke: (paint: c.ink, thickness: 0.9pt))
  let draw(si, hit, col, w) = {
    // hit：球に着くときの |z|（着かなければ none）
    let z1 = if hit == none { 0.0 } else { hit }
    let n = 120
    let pts = ()
    for i in range(n + 1) {
      let z = -zm + (zm - z1) * i / n
      let s = k10-s(z, si)
      if s != none { pts.push((z * R, s * R)) }
    }
    if hit != none { pts.push((-hit * R, si / sr * R)) }
    line(..pts, stroke: (paint: col, thickness: w))
    line(..pts.map(p => (-p.at(0), p.at(1))), stroke: (paint: col, thickness: w))
    for (j, sg) in ((34, 1), (35, -1)) {
      let p = pts.at(j)
      let q = pts.at(j + 1)
      if sg == 1 { arr(p, q, color: col, w: w) } else { arr((-q.at(0), q.at(1)), (-p.at(0), p.at(1)), color: col, w: w) }
    }
  }
  // s∞ = 0（軸の上）
  line((-zm * R, 0), (-R, 0), stroke: (paint: c.orange, thickness: 1.1pt))
  line((R, 0), (zm * R, 0), stroke: (paint: c.orange, thickness: 1.1pt))
  arr((-2.6 * R, 0), (-2.5 * R, 0), color: c.orange, w: 1.1pt)
  arr((2.5 * R, 0), (2.6 * R, 0), color: c.orange, w: 1.1pt)
  draw(sr / 2, calc.sqrt(1 - 0.25), c.orange, 1.1pt)
  draw(sr, 0.0, c.red, 1.5pt)
  draw(calc.sqrt(5), none, c.orange, 1.1pt)
  // 印
  circle((-calc.sqrt(0.75) * R, 0.5 * R), radius: 0.05, fill: c.ink, stroke: none)
  circle((0, R), radius: 0.06, fill: c.red, stroke: none)
  circle((0, 2 * R), radius: 0.05, fill: c.ink, stroke: none)
  content((0.1, 2 * R - 0.08), anchor: "north-west", lab(size: 8pt)[$S = 2 R$])
  content((0, R - 0.14), anchor: "north", lab(size: 8pt)[赤道])
  content((-0.72 * R, 0.5 * R), anchor: "west", lab(size: 8pt)[$s = R \/ 2$])
  for (si, t, col) in ((0, [0], c.sub), (sr / 2, [$sqrt(3) R \/ 2$], c.sub), (sr, [$sqrt(3) R$], c.red), (calc.sqrt(5), [$sqrt(5) R$], c.sub)) {
    let y = k10-s(-zm, si + 0.0001) * R
    content((-zm * R - 0.25, y), anchor: "east", lab(size: 8pt, fill: col, t))
  }
  content((-zm * R - 0.25, 2.5 * R), anchor: "east", lab(size: 8pt, fill: c.sub)[$s_infinity$])
})

#solution([10], level: "kihon", title: [導体球に吸いこまれる流線の束], aim: [流束を「流線の束の太さ」として読み、面積分の答えから流線の通り道を決めて、正しい図を描けるようにすること。], fuda: "18-8", back: [第8節の導体球のまわりの電場と、表面の電場])[
  #plan[電荷のない場所では、流線は途中で消えたり増えたりしません。流線を側面にした筒を考えると、側面を通る流束は0なので、筒のどの切り口でも流束は同じです。遠くの切り口では電場が $E_0$ で一様なので、流束がわかれば、束の太さがわかります。だから、球の表面と赤道の面で、流束を足すことに集中します。]
  #solve[
    #strong[(1)]　表面（$r = R$）の電場は、面に垂直で $E_r = 3 E_0 cos theta$ です。$z < 0$ の側では $cos theta < 0$ なので、電場は球に入る向きです。$-z$ 軸から測った角を $chi$ とすると、入る向きの大きさは $3 E_0 cos chi$ です。

    角が $chi$ と $chi + dif chi$ のあいだの帯の面積は $2 pi R^2 sin chi dif chi$ なので、流束は
    $ integral_0^(pi \/ 2) 3 E_0 cos chi times 2 pi R^2 sin chi dif chi = 6 pi R^2 E_0 [(sin^2 chi) / 2]_0^(pi \/ 2) = 3 pi R^2 E_0 $
    です。球がなければ、半径 $R$ の円板を通る流束は $pi R^2 E_0$ です。
    #kotae[$3 pi R^2 E_0$ で、球がないときの円板の3倍。]

    #strong[(2)]　球に入る流線の束を、遠くの切り口から半球の表面まで、1つの筒と考えます。中に電荷はなく、側面は流線でできているので流束は0です。ガウスの法則から、遠くの切り口から入る流束は、半球に入る流束に等しくなります。束の遠くでの半径を $s_1$ とすると、次のようになります。
    $ pi s_1^2 E_0 = 3 pi R^2 E_0 quad "より" quad s_1 = sqrt(3) R $

    $s_infinity < s_1$ の流線も、同じように考えます。この流線を $z$ 軸のまわりに1周させると、細い筒ができます。球の表面では、角 $chi$ の点に着くとすると、筒の中の流束は、(1) の積分を $chi$ で止めたものです。
    $ 6 pi R^2 E_0 times (sin^2 chi) / 2 = 3 pi E_0 (R sin chi)^2 $
    $R sin chi$ は、着く点の $z$ 軸からの距離です。これが $pi s_infinity^2 E_0$ に等しいので、$R sin chi = s_infinity \/ sqrt(3)$ です。
    #kotae[束の半径は $sqrt(3) R$（およそ $1.73 R$）。着く点の、軸からの距離は $s_infinity \/ sqrt(3)$。]

    #strong[(3)]　赤道の面で、半径 $R$ から $S$ までの輪を通る流束は
    $ integral_R^S E_0 (1 - R^3 / s^3) 2 pi s dif s = 2 pi E_0 [s^2 / 2 + R^3 / s]_R^S = pi E_0 (S^2 + (2 R^3) / S - 3 R^2) $
    です。$S$ を通る流線を $z$ 軸のまわりに1周させた筒の中では、流線は、半球に入るか、この輪を通るかのどちらかです。遠くの流束 $pi s_infinity^2 E_0$ は、2つの和に等しいので
    $ pi s_infinity^2 E_0 = 3 pi R^2 E_0 + pi E_0 (S^2 + (2 R^3) / S - 3 R^2) = pi E_0 (S^2 + (2 R^3) / S) $
    となり、$s_infinity^2 = S^2 + 2 R^3 \/ S$ です。$S = R$ では $s_infinity^2 = 3 R^2$ で、(2) の $sqrt(3) R$ と一致します。

    4本の流線の通り道は、次のとおりです。
    - $s_infinity = 0$：$z$ 軸の上をまっすぐ進み、球の左の端に着きます。
    - $s_infinity = (sqrt(3) \/ 2) R$：$sqrt(3) R$ より小さいので球に入ります。軸から $s_infinity \/ sqrt(3) = R \/ 2$ の点に、面に垂直に着きます。
    - $s_infinity = sqrt(3) R$：球に入る線と、よけて通る線の境目で、$S = R$、つまり球の赤道に届きます。赤道は電場が0の点なので、「流線は導体の面に垂直に着く」が成り立ちません。この線だけは、面に斜めに（近くで見ると $45 degree$ で）近づきます。
    - $s_infinity = sqrt(5) R$：$S = 2 R$ とすると $S^2 + 2 R^3 \/ S = 4 R^2 + R^2 = 5 R^2$ なので、赤道の面を $2 R$ の点で通ります（$S >= R$ では、左辺は $S$ とともに増えるので、ほかの答えはありません）。

    $z > 0$ の側では、同じ形を左右に裏返した線になります。$E_z$ が $z$ と $-z$ で等しく、軸から離れる向きの成分が逆になるからです。球に入った流線の続きは、右側の表面の正の電荷から出ていく流線です（図2）。
    #kotae[$pi s_infinity^2 E_0 = pi E_0 (S^2 + 2 R^3 \/ S)$ から、示す式になる。$S = R$ で $s_infinity = sqrt(3) R$。\ 図2。左の端、軸から $R \/ 2$ の点、赤道、赤道の面の $2 R$ の点を通る。]
  ]
  #zu([2], fig-k10a, [4本の流線（断面の上半分）。赤の線は、球に入る束と、よけて通る線の境目で、球の赤道に届く。左の数は、遠くでの軸からの距離 $s_infinity$。])
  #verify(
    limit: [$S$ が $R$ よりずっと大きいと、$2 R^3 \/ S$ は小さくなり、$s_infinity approx S$ です。球から遠い流線は、ほとんど曲がりません。],
    other: [半球に入る流束は、ガウスの法則から、その表面の電荷の大きさを $epsilon_0$ で割ったものです。面電荷密度の大きさは $3 epsilon_0 E_0 cos chi$ なので、合計は $3 pi epsilon_0 R^2 E_0$ となり、(1) の流束と合います。],
  )
  #pitfall[
    #slip([球にぶつかるのは、遠くで半径 $R$ の束だけとする], [流線はまっすぐ進みません。球の表面の電荷に引き寄せられて、外側にあった流線も球に入ります。], [遠くの流束が $pi R^2 E_0$ になり、(1) の3分の1しかありません。])
    #slip([半球に入る流束を、面積 $2 pi R^2$ と、いちばん強い電場 $3 E_0$ の積とする], [電場が $3 E_0$ なのは、左の端の点だけです。表面の電場は $cos chi$ に比例して弱まり、赤道では0です。], [$6 pi R^2 E_0$ となり、束の半径が $sqrt(6) R approx 2.45 R$ と出ます。(3) の式に $S = R$ を入れた $sqrt(3) R$ と合いません。])
  ]
  #further[赤道の面のほかの切り口でも流束を足すと、球の外のすべての流線が、1つの式で書けます。
    $ s^2 (1 + (2 R^3) / r^3) = s_infinity^2 $
    $r = R$ とすると $3 s^2 = s_infinity^2$ で (2) に、$z = 0$ では $r = s = S$ なので (3) に戻ります。図2は、この式から描きました。]
]
