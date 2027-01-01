#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：z 軸を含む断面。輪 C を縁とする面 S（z 軸を P より上で横切る）と、O・P を中心とする球面の帽子
#let fig2 = cetz.canvas(length: 1.15cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let P = (0, 1.1)
  let Q = (1.75, 1.75)
  let M = (-1.75, 1.75)
  line((0, -0.4), (0, 3.65), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 3.71), anchor: "south", lab(size: 8pt, fill: c.sub)[$z$])
  // O を中心とする帽子（橙の破線）と、P を中心とする帽子（青の破線）
  let rO = calc.sqrt(1.75 * 1.75 + 1.75 * 1.75)
  let rP = calc.sqrt(1.75 * 1.75 + 0.65 * 0.65)
  let aP = calc.atan2(0.65, 1.75).deg()
  curve(u => (rO * calc.sin(u * 1deg), rO * calc.cos(u * 1deg)), -45, 45, stroke: (paint: c.orange, thickness: 1pt, dash: "dashed"))
  curve(u => (rP * calc.sin(u * 1deg), 1.1 + rP * calc.cos(u * 1deg)), -aP, aP, stroke: (paint: c.blue, thickness: 1pt, dash: "dashed"))
  // 面 S
  curve(u => (1.75 * calc.sin(u * 1deg), 1.75 + 1.65 * calc.cos(u * 1deg)), -90, 90, stroke: (paint: c.green, thickness: 1.4pt))
  line((0, 0), Q, stroke: (paint: c.orange, thickness: 0.6pt))
  line((0, 0), M, stroke: (paint: c.orange, thickness: 0.6pt))
  line(P, Q, stroke: (paint: c.blue, thickness: 0.6pt))
  line(P, M, stroke: (paint: c.blue, thickness: 0.6pt))
  arr((1.44, 2.69), (1.80, 3.05), color: c.green, w: 1.1pt)
  content((1.86, 3.05), anchor: "west", lab(size: 8pt, fill: c.green)[$hat(bold(n))$])
  content((-1.5, 2.85), anchor: "east", lab(fill: c.green)[$S$])
  curve(u => (0.42 * calc.sin(u * 1deg), 0.42 * calc.cos(u * 1deg)), 0, 45, n: 30, stroke: (paint: c.orange, thickness: 0.7pt))
  curve(u => (0.36 * calc.sin(u * 1deg), 1.1 + 0.36 * calc.cos(u * 1deg)), 0, aP, n: 30, stroke: (paint: c.blue, thickness: 0.7pt))
  content((0.23, 0.56), anchor: "center", lab(fill: c.orange)[$alpha$])
  content((0.33, 1.52), anchor: "center", lab(fill: c.blue)[$beta$])
  circle((0, 0), radius: 0.06, fill: c.red, stroke: none)
  circle(P, radius: 0.06, fill: c.blue, stroke: none)
  circle(Q, radius: 0.05, fill: c.ink, stroke: none)
  circle(M, radius: 0.05, fill: c.ink, stroke: none)
  content((-0.12, -0.02), anchor: "east", lab(size: 8pt)[O])
  content((-0.12, 1.02), anchor: "north-east", lab(size: 8pt)[P])
  content((1.85, 1.75), anchor: "west", lab(size: 8pt)[Q（輪の断面）])
})

// 図3：流線。角 α を動かして Q = (s, z) を d = 1 で計算する。s = sin α sin β / sin(β − α)、z = cos α sin β / sin(β − α)、cos β = 4 cos α − K
#let sline(a0, n: 500) = {
  let K = 4 * calc.cos(a0 * 1deg) + 1
  let c0 = calc.cos(a0 * 1deg)
  let c1 = calc.min(1, K / 3)
  let pts = ((0, 0),)
  for i in range(1, n) {
    let u = i / n
    let ca = c1 - (c1 - c0) * calc.pow(1 - u, 3)
    let cb = calc.max(-1, calc.min(1, 4 * ca - K))
    let a = calc.acos(ca)
    let b = calc.acos(cb)
    let den = calc.sin(b - a)
    if den > 1e-6 {
      let s = calc.sin(a) * calc.sin(b) / den
      let z = calc.cos(a) * calc.sin(b) / den
      if s > 4.0 or z > 3.6 or z < -1.9 { break }
      pts.push((s, z))
    }
  }
  pts
}
#let fig3 = cetz.canvas(length: 1.15cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, -2.1), (0, 3.9), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 3.96), anchor: "south", lab(size: 8pt, fill: c.sub)[$z$])
  for (a0, col, w, dash) in (
    (15, c.blue, 1pt, "solid"), (30, c.blue, 1pt, "solid"), (45, c.blue, 1pt, "solid"),
    (60, c.red, 1.4pt, "dashed"),
    (70, c.orange, 1pt, "solid"), (80, c.orange, 1pt, "solid"), (90, c.orange, 1.7pt, "solid"), (105, c.orange, 1pt, "solid"), (120, c.orange, 1pt, "solid"), (140, c.orange, 1pt, "solid"), (160, c.orange, 1pt, "solid"),
  ) {
    let pts = sline(a0)
    if a0 < 60 { pts.push((0, 1)) }
    if a0 == 60 { pts.push((0, 2)) }
    let k = int(pts.len() * (if a0 < 60 { 0.35 } else if a0 == 60 { 0.42 } else { 0.72 }))
    for sg in (1, -1) {
      let q = pts.map(p => (sg * p.at(0), p.at(1)))
      line(..q, stroke: (paint: col, thickness: w, dash: dash))
      line(q.at(k), q.at(k + 2), stroke: (paint: col, thickness: w), mark: (end: "stealth", fill: col, scale: 0.5))
    }
  }
  // 軸の上の流れの向き
  let ax = (paint: c.ink, thickness: 1pt)
  line((0, 0.4), (0, 0.65), stroke: ax, mark: (end: "stealth", fill: c.ink, scale: 0.45))
  line((0, 1.7), (0, 1.42), stroke: ax, mark: (end: "stealth", fill: c.ink, scale: 0.45))
  line((0, 2.7), (0, 3.0), stroke: ax, mark: (end: "stealth", fill: c.ink, scale: 0.45))
  line((0, -1.0), (0, -1.3), stroke: ax, mark: (end: "stealth", fill: c.ink, scale: 0.45))
  circle((0, 0), radius: 0.075, fill: c.red, stroke: none)
  circle((0, 1), radius: 0.075, fill: c.blue, stroke: none)
  circle((0, 2), radius: 0.075, fill: white, stroke: (paint: c.ink, thickness: 1pt))
  let tag(p, t, a) = content(p, anchor: a, box(fill: white, inset: 1.2pt, lab(size: 8pt, t)))
  tag((0.14, 2.12), [$2 d$], "south-west")
  tag((4.05, 1.03), text(fill: c.orange)[$alpha_0 = 90 degree$], "west")
  tag((0.98, 1.0), text(fill: c.red)[$60 degree$], "west")
  tag((-0.16, -0.3), [O], "north-east")
  // P の文字は、流線をよけて引き出し線で置く
  line((-0.06, 1.05), (-1.0, 1.95), stroke: (paint: c.sub, thickness: 0.4pt))
  tag((-1.0, 1.95), [P], "south-east")
})

#solution([1], level: "hatten", title: [吸い込まれる流れ、逃げる流れ], aim: [流束を「輪を通り抜ける量」として数え、流線の1本ごとに変わらない量を作ること。その量の値だけから、流線の行き先を決めること。], fuda: "15-1, 15-4, 15-7", back: [第7節の逆2乗の場の流束（原点を囲むか、囲まないか）、第4節のガウスの定理、第1節の流線])[
  #plan[
    (1) は、$z$ 軸の上では場が $z$ 成分だけになるので、区間ごとに2つの矢印の向きを確かめて、大きさを比べます。

    (2) では、点 Q を $z$ 軸のまわりに1周させてできる輪を考え、輪を通り抜ける流束を数えます。流線を $z$ 軸のまわりに回してできる面は、流れが横切りません。だから、同じ流線の上の2点では、輪を通る流束が等しくなります。

    (3) は、(2) の一定の値を O の近くで決めます。すると $alpha$ を決めるごとに $beta$ が決まり、流線の上の点が1つずつ決まります。あとは、$alpha$ がどこまで動けるかを調べます。
  ]
  #solve[
    #strong[(1)]　$z$ 軸の上の点 $(0, 0, z)$ では、場は $z$ 成分 $A_z$ だけです。O からの流れは、$z > 0$ では上向き、$z < 0$ では下向きで、大きさは $4 \/ z^2$ です。P への流れは、$z < d$ では上向き、$z > d$ では下向きで、大きさは $1 \/ (z - d)^2$ です。向きが変わる O と P で、3つの区間に分けます。

    #strong[$z < 0$]：O からの流れが下向き、P への流れが上向きです。この区間では、O までの距離 $abs(z)$ が、P までの距離 $abs(z) + d$ より短いので
    $ 4 / z^2 > 1 / z^2 > 1 / (z - d)^2 $
    です。O からの流れのほうがいつも強く、場は下向きで、0になりません。

    #strong[$0 < z < d$]：2つとも上向きなので、場は上向きで、0になりません。

    #strong[$z > d$]：O からの流れが上向き、P への流れが下向きで
    $ A_z = 4 / z^2 - 1 / (z - d)^2 $
    です。これが0になるのは $z^2 = 4 (z - d)^2$ のときです。$z$ も $z - d$ も正なので、両辺の正の平方根をとって $z = 2 (z - d)$、つまり $z = 2 d$ です。

    $d < z < 2 d$ では P に近いので P への流れが強く、$A_z < 0$（下向き）です。$z > 2 d$ では $2 (z - d) > z$ なので $A_z > 0$（上向き）です。

    まとめると、場が0の点は $z = 2 d$ だけです。軸の上の流れは、この点から上と下の両側へ離れていきます。

    両方を囲む閉じた面の流束は、O の分 $4 pi times 4$ と P の分 $-4 pi$ の和で
    $ 16 pi - 4 pi = 12 pi $
    です。遠くでは、2つを合わせた場は、強さ3の湧き出しの場とほとんど同じで、どこでも外向きです。遠くから P へ来る流れはないので、P に吸い込まれる $4 pi$ は、すべて O から来たものです。O から湧き出した $16 pi$ のうち、$12 pi$ は遠くへ去り、$4 pi$、つまり全体の $1 \/ 4$ が P に吸い込まれます。

    #kotae[場が0の点は $z = 2 d$ だけ。流れの向きは、$z < 0$ で下向き、$0 < z < d$ で上向き、$d < z < 2 d$ で下向き、$z > 2 d$ で上向き。流束は $12 pi$ で、P に吸い込まれるのは $1 \/ 4$。]

    #strong[(2)]　点 Q を $z$ 軸のまわりに1周させてできる輪を C とします。C を縁とし、$z$ 軸を P より上の1点だけで横切る面 $S$ を考えます。$S$ も、ある曲線を $z$ 軸のまわりに回してできる面とし、法線は上側（O と P のない側）に向けます（図2）。$S$ を通る流束を、O の分と P の分に分けて求めます。

    #zu([2], fig2, [$z$ 軸を含む断面。Q を回した輪を縁とする面 $S$（緑）は、$z$ 軸を P より上で横切る。O の分は、O を中心とする球面の帽子（橙の破線）に、P の分は、P を中心とする帽子（青の破線）に取りかえて数える。])

    #strong[O の分。] $S$ を、O を中心とし、同じ縁 C をもつ球面の帽子に取りかえます。帽子は、$z$ 軸の正の側にあるほうです。$S$ と帽子にはさまれた領域が $z$ 軸と交わるのは、2つの面が $z$ 軸を横切る点のあいだだけで、どちらも $z > 0$ にあります。領域に O は入らないので、O からの場は、この中でなめらかで、発散は0です。

    だからガウスの定理から、O からの場の流束は、$S$ でも帽子でも同じです。帽子の半径を $rho$ とすると、面積は、球面の面要素 $rho^2 sin theta dif theta dif phi$ を $theta$ について0から $alpha$ まで足して
    $ integral_0^(2 pi) integral_0^alpha rho^2 sin theta dif theta dif phi = 2 pi rho^2 (1 - cos alpha) $
    です。帽子の上で、場は面に垂直で大きさ $4 \/ rho^2$ なので、流束は $8 pi (1 - cos alpha)$ です。

    #strong[P の分。] 同じように、P を中心とする帽子に取りかえます。$S$ も帽子も $z$ 軸を $z > d$ で横切るので、はさまれた領域に P は入りません。P への場は帽子を内向きに通るので、流束は $-2 pi (1 - cos beta)$ です。

    2つを足すと、$S$ を通る流束 $Phi$ は
    $ Phi = 8 pi (1 - cos alpha) - 2 pi (1 - cos beta) = 6 pi - 2 pi (4 cos alpha - cos beta) $
    です。$S$ のくわしい形にはよらず、縁の輪の位置だけで決まります。

    #strong[同じ流線の上の2点を比べます。] 流線の上に、別の点 $upright(Q)'$ をとります。場は $z$ 軸のまわりに回しても変わらず、回る向きの成分もありません。だから流線は、$z$ 軸を含む1つの平面の中にあります。流線の、Q から $upright(Q)'$ までの部分を $z$ 軸のまわりに回してできる面を $T$ とします。

    $T$ の上では、場はいつも面に沿っているので、$T$ を通る流束は0です。ところで、$S$ に $T$ をつないだ面は、$upright(Q)'$ の輪を縁とし、$z$ 軸を P より上の1点で横切る面です。この面の流束は、$S$ の流束に0を足したものなので、$Phi$ の値は Q でも $upright(Q)'$ でも同じです。

    したがって $4 cos alpha - cos beta$ は、1本の流線の上で変わりません。

    #kotae[$4 cos alpha - cos beta$ が一定。Q の輪を通る流束が $6 pi - 2 pi (4 cos alpha - cos beta)$ で、流線を回した面を横切る流れがないので、流束は同じ流線の上で変わらない。]

    #strong[(3)]　まず、一定の値を決めます。O のすぐ近くでは、O からの流れが限りなく強く、P への流れは無視できます。だから流線は、O からまっすぐ、角 $alpha_0$ の向きに出ていきます。Q を O に近づけると $alpha -> alpha_0$ です。また、P から O への向きは $z$ 軸の負の向きなので $beta -> 180 degree$ です。だから $4 cos alpha - cos beta$ は $4 cos alpha_0 + 1$ に近づきます。この値を $K$ とおくと、流線の上では、いつも次の式が成り立ちます。
    $ cos beta = 4 cos alpha - K, quad K = 4 cos alpha_0 + 1 $

    この式は、流線の描き方にもなります。$alpha$ を1つ決めると $beta$ が決まります。O から角 $alpha$ の向きに引いた半直線と、P から角 $beta$ の向きに引いた半直線の交点が、流線の上の点 Q です。2本が交わるのは、P から見た角のほうが大きい $beta > alpha$ のときです。

    $z$ 軸の外では、O からの流れと P への流れは一直線に並ばないので、打ち消し合いません。場が0の点は (1) の $z = 2 d$ だけなので、流れは、この曲線の途中で止まることなく、端まで進みます。

    $alpha$ の動く範囲を調べます。はじめは $alpha = alpha_0$ で $cos beta = -1$ です。$cos beta$ は $-1$ より小さくなれないので、$cos alpha >= cos alpha_0$、つまり $alpha$ は $alpha_0$ から減っていきます。流線は、P のほうへ引き寄せられて、上へ曲がります。

    $alpha$ が減っていくとき、曲線の端になりうるのは、次の2つです。
    - $alpha$ が0になる。このとき Q は $z$ 軸に届く。
    - $beta = alpha$ になる。このとき2本の半直線は平行になり、交点は限りなく遠くへ去る。$cos alpha = 4 cos alpha - K$ から、$cos alpha = K \/ 3$ のとき。

    どちらが先に起こるかは、$K \/ 3$ が1より大きいか小さいかで決まります。$K \/ 3 = 1$ となるのは $4 cos alpha_0 + 1 = 3$、つまり $cos alpha_0 = 1 \/ 2$、$alpha_0 = 60 degree$ のときです。

    #strong[$alpha_0 < 60 degree$ のとき。] $K \/ 3 > 1$ なので $cos alpha$ は $K \/ 3$ に届かず、$alpha$ が0まで減ります。そのとき $cos beta = 4 - K = 3 - 4 cos alpha_0$ です。これは1より小さいので、$beta$ は0になりません。$z$ 軸に届いた点を、P からは斜めの向きに見ていることになります。そんな点は P だけなので、流線は P に吸い込まれます。

    #strong[$alpha_0 > 60 degree$ のとき。] $K \/ 3 < 1$ なので、$alpha$ が0になる前に $beta = alpha$ になります。流線は限りなく遠くへ去り、最後に向かう向きは
    $ cos alpha_infinity = (4 cos alpha_0 + 1) / 3 $
    で決まる角 $alpha_infinity$ です。

    #strong[$alpha_0 = 60 degree$ のとき。] $K = 3$ で、$alpha$ と $beta$ がいっしょに0へ近づきます。小さい角の余弦を、角について2次まで展開すると
    $ 1 - beta^2 / 2 approx 4 (1 - alpha^2 / 2) - 3 = 1 - 2 alpha^2 $
    となるので、$beta approx 2 alpha$ です。

    Q の $z$ 軸からの距離を $s$、高さを $z$ とすると、$s = z tan alpha = (z - d) tan beta$ です。角が小さいときは $z alpha approx (z - d) dot 2 alpha$ となり、$z -> 2 d$ です。流線は、場が0の点に近づいていきます。この流線が、吸い込まれる流れと逃げる流れの境目です。

    #strong[流線の図。] $alpha_0 = 90 degree$ では $K = 1$ で、$cos beta = 4 cos alpha - 1$ です。描きやすい点を1つ求めます。$beta = 90 degree$、つまり P と同じ高さ $z = d$ を通るのは $cos alpha = 1 \/ 4$ のときです。$tan alpha = sqrt(1 - 1 \/ 16) \/ (1 \/ 4) = sqrt(15)$ なので、$z$ 軸からの距離は $s = d tan alpha = sqrt(15) d approx 3.9 d$ です。最後は、$cos alpha_infinity = 1 \/ 3$ から、$z$ 軸と約 $70.5 degree$ をなす向きへ去ります。

    境目の $alpha_0 = 60 degree$ では、$z = d$ を通るのは $cos alpha = 3 \/ 4$ のときで、$s = (sqrt(7) \/ 3) d approx 0.88 d$ です。ほかの流線も同じように点をとってつなぐと、図3になります。

    #zu([3], fig3, [$z$ 軸を含む平面の上の流線。青は P に吸い込まれる流線（$alpha_0 = 15 degree$、$30 degree$、$45 degree$）、赤の破線は境目の $alpha_0 = 60 degree$、橙は遠くへ去る流線（太線が $alpha_0 = 90 degree$）。白い丸は、場が0の点 $z = 2 d$。黒い矢印は、$z$ 軸の上の流れの向き。])

    #kotae[$alpha_0 < 60 degree$：P に吸い込まれる。\
    $alpha_0 = 60 degree$：場が0の点 $z = 2 d$ に近づく。\
    $alpha_0 > 60 degree$：遠くへ去り、向きは $cos alpha_infinity = (4 cos alpha_0 + 1) \/ 3$。$alpha_0 = 90 degree$ なら約 $70.5 degree$。]
  ]
  #verify(
    number: [O の近くでは、流れはどの向きにも同じ強さです。$alpha_0 < 60 degree$ の向きの立体角は $2 pi (1 - cos 60 degree) = pi$ で、全体の $4 pi$ の $1 \/ 4$ です。(1) で、流束の差から求めた「P に吸い込まれる割合」と一致します。],
    limit: [$alpha_0 = 180 degree$ では $cos alpha_infinity = -1$ で、真下へ出た流れは、そのまま真下へ去ります。$alpha_0$ を上から $60 degree$ に近づけると $cos alpha_infinity -> 1$ で、境目の流線のすぐ外を通る流れは、最後は真上へ去ります。],
    other: [$s$ と $z$ で $cos alpha = z \/ sqrt(s^2 + z^2)$ と書き、流線に沿って少し進んだときの変化を計算すると、$4 cos alpha - cos beta$ の変化は $s (A_s dif z - A_z dif s)$ になります。$A_s$ は、$bold(A)$ の、$z$ 軸から垂直に離れる向きの成分です。流線の上では $(upright(d) s, upright(d) z)$ が $(A_s, A_z)$ と同じ向きなので、この変化は0です。],
    other-label: [別の道],
  )
  #pitfall[
    #slip([$4 \/ z^2 = 1 \/ (z - d)^2$ を解いて、$z = 2 d \/ 3$ も場が0の点とする], [大きさが等しいだけで、$0 < z < d$ では2つの流れがどちらも上向きなので、打ち消し合いません。$z = 2 d \/ 3$ の場は、$9 \/ d^2$ が2つ足されて $18 \/ d^2$ です。], [区間ごとに、2つの矢印の向きを先に描いておくと気づけます。])
    #slip([吸い込みの符号を忘れて、$4 cos alpha + cos beta$ が一定とする], [P も湧き出しにした場の式です。$alpha_0 = 90 degree$ の流線は $cos alpha_infinity = -1 \/ 5$（約 $101.5 degree$）へ去り、P から遠ざかるほうへ曲がります。], [この式では、P に届く流線が1本もなくなります。(1) の「$1 \/ 4$ が吸い込まれる」と合わないことで気づけます。])
    #slip([O の近くで $beta -> 0$ として、$K = 4 cos alpha_0 - 1$ とする], [$beta$ は P から見た角です。P から O を見る向きは真下なので、$beta$ は $180 degree$ に近づきます。], [$alpha -> 0$ で $cos beta = 5 - 4 cos alpha_0$ が1より大きくなり、P に届く流線がなくなることで気づけます。])
  ]
  #further[
    吸い込みの強さを1のままにして、湧き出しの強さを $q$（$q > 1$）に変えると、境目の角は $cos alpha_0 = 1 - 2 \/ q$ で決まります。$q = 4$ なら $60 degree$ です。$q$ を1に近づけると、この角は $180 degree$ に近づき、ほとんどの流線が P に吸い込まれます。正と負の電荷のまわりの電気力線も同じ形で、第17巻第4節「ガウスの法則」が、流束と電荷を結びます。
  ]
]
