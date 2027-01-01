#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：W 一定の線と軌道。|p1| = 1、|p2| = 1/√3、θ1 = 30°、θ2 = 60°。間隔 d1 = ΔW、d2 = √3 ΔW（ΔW = 0.5）
#let fig-lines = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (hx, hy) = (3.3, 2.5)
  let dW = 0.5
  rect((0, -hy), (hx, hy), fill: c.gray-l, stroke: none)
  // P を通り向き d の半直線（t ≥ 0）を、箱 |x| ≤ hx、|y| ≤ hy で切る
  let clip(P, d) = {
    let t0 = 0.0
    let t1 = 1e6
    for (p, v, h) in ((P.at(0), d.at(0), hx), (P.at(1), d.at(1), hy)) {
      let a = (-h - p) / v
      let b = (h - p) / v
      t0 = calc.max(t0, calc.min(a, b))
      t1 = calc.min(t1, calc.max(a, b))
    }
    if t1 > t0 + 1e-6 { ((P.at(0) + t0 * d.at(0), P.at(1) + t0 * d.at(1)), (P.at(0) + t1 * d.at(0), P.at(1) + t1 * d.at(1))) } else { none }
  }
  let ls = (paint: c.orange, thickness: 0.8pt, dash: "dashed")
  for n in range(-14, 15) {
    let y0 = n * dW / 0.5   // W = p_y y0、p_y = 1/2
    let l = clip((0, y0), (-calc.sin(30deg), calc.cos(30deg)))
    if l != none { line(..l, stroke: ls) }
    let r = clip((0, y0), (calc.sin(60deg), -calc.cos(60deg)))
    if r != none { line(..r, stroke: ls) }
    // 境目をまたがない側（左の下、右の上）へも延ばした線は、上の半直線と同じ線なので描かない
  }
  line((0, -hy - 0.1), (0, hy + 0.1), stroke: (paint: c.ink, thickness: 1.0pt))
  content((0, hy + 0.15), anchor: "south", lab(size: 8pt)[境目])
  line((-hx, 0), (hx + 0.1, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((hx + 0.16, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  // 軌道
  arr((-3.1 * calc.cos(30deg), -3.1 * calc.sin(30deg)), (-1.3 * calc.cos(30deg), -1.3 * calc.sin(30deg)), color: c.blue, w: 1.4pt)
  line((-1.4 * calc.cos(30deg), -1.4 * calc.sin(30deg)), (0, 0), stroke: (paint: c.blue, thickness: 1.4pt))
  arr((0, 0), (2.7 * calc.cos(60deg), 2.7 * calc.sin(60deg)), color: c.blue, w: 1.4pt)
  arc((0, 0), start: 180deg, stop: 210deg, radius: 0.75, anchor: "origin", stroke: (paint: c.ink, thickness: 0.7pt))
  arc((0, 0), start: 0deg, stop: 60deg, radius: 0.55, anchor: "origin", stroke: (paint: c.ink, thickness: 0.7pt))
  let bx(body) = box(fill: white, inset: (x: 1.5pt, y: 1pt), radius: 1.5pt, body)
  let bg(body) = box(fill: c.gray-l, inset: (x: 1.5pt, y: 1pt), radius: 1.5pt, body)
  content((-1.12, -0.26), bx(lab(size: 8pt)[$30 degree$]))
  content((0.86, 0.4), bg(lab(size: 8pt)[$60 degree$]))
  content((-2.35, 2.1), bx(lab(size: 8pt)[速い側（$U = 0$）]))
  content((2.12, -2.15), bg(lab(size: 8pt)[遅い側（$U = U_0$）]))
  // 間隔
  let m1 = (-2.4, 0.75)
  let e1 = (calc.cos(30deg), calc.sin(30deg))
  // 左：W = cos30 x + sin30 y。m1 を通る垂線の上で、W が ΔW の整数倍になる2点
  let w1 = m1.at(0) * e1.at(0) + m1.at(1) * e1.at(1)
  let s1 = calc.ceil(w1 / dW) * dW - w1
  line((m1.at(0) + s1 * e1.at(0), m1.at(1) + s1 * e1.at(1)), (m1.at(0) + (s1 + dW) * e1.at(0), m1.at(1) + (s1 + dW) * e1.at(1)), stroke: (paint: c.green, thickness: 1.4pt), mark: (start: "stealth", end: "stealth", fill: c.green, scale: 0.3))
  content((m1.at(0) + (s1 + 0.25) * e1.at(0) - 0.2, m1.at(1) + (s1 + 0.25) * e1.at(1) + 0.32), bx(lab(size: 8pt, fill: c.green)[$d_1$]))
  let m2 = (2.1, -1.35)
  let e2 = (calc.cos(60deg), calc.sin(60deg))
  let d2 = dW * calc.sqrt(3)
  let w2 = (m2.at(0) * e2.at(0) + m2.at(1) * e2.at(1)) / calc.sqrt(3)
  let s2 = (calc.ceil(w2 / dW) * dW - w2) * calc.sqrt(3)
  line((m2.at(0) + s2 * e2.at(0), m2.at(1) + s2 * e2.at(1)), (m2.at(0) + (s2 + d2) * e2.at(0), m2.at(1) + (s2 + d2) * e2.at(1)), stroke: (paint: c.green, thickness: 1.4pt), mark: (start: "stealth", end: "stealth", fill: c.green, scale: 0.3))
  content((m2.at(0) + (s2 + 0.5 * d2) * e2.at(0) + 0.32, m2.at(1) + (s2 + 0.5 * d2) * e2.at(1) - 0.1), bg(lab(size: 8pt, fill: c.green)[$d_2$]))
})

#solution([7], level: "hyojun", title: [段差で曲がる粒子と、$W$ 一定の線], aim: [ハミルトン-ヤコビ方程式を変数分離で解き、軌道の折れ方と、$W$ 一定の線の折れ方を、同じ1つのこととして読むこと。], fuda: "14-7, 12-7", back: [第7節の変数分離と、$bold(p) = nabla W$、第12巻第7節の循環座標])[
  #plan[
    $U$ が $y$ によらないので、$y$ は循環座標で、$p_y$ は境目をこえても変わりません。運動量の大きさは $E - U$ で決まるので、向きは「変わらない $y$ 成分」と「変わる大きさ」の比で決まります。

    作図では、運動量 $bold(p) = nabla W$ が $W$ 一定の線に垂直なことと、線の間隔が運動量の大きさに反比例することを使います。(3) では、この作図を逆にたどって、線のつながりから角の関係を読みます。
  ]
  #solve[
    #strong[(1)]　$W = p_y y + X(x)$ を入れると、$partial W \/ partial y = p_y$、$partial W \/ partial x = X'(x)$ なので
    $ (X')^2 + p_y^2 = 2 m (E - U(x)), quad X' = sqrt(2 m (E - U(x)) - p_y^2) $
    です（粒子は $x$ の正の向きに進むので、正の平方根をとりました）。1つめの式の左辺は、運動量の大きさの2乗です。したがって、境目の左では $abs(bold(p)) = sqrt(2 m E)$、右では $sqrt(2 m (E - U_0))$ です。

    角は $x$ 軸から測るので、$p_y = abs(bold(p)) sin theta$ です。$p_y$ は両側で同じ定数なので
    $ sqrt(2 m E) sin theta_1 = sqrt(2 m (E - U_0)) sin theta_2 $
    となり、両辺を $sqrt(2 m)$ で割ると、示したい式になります。$U_0 = 2 E \/ 3$ では $E - U_0 = E \/ 3$ なので
    $ sin theta_2 = sqrt(E / (E \/ 3)) sin 30 degree = sqrt(3) times 1 / 2 = sqrt(3) / 2 $
    で、$theta_2 = 60 degree$ です。粒子は、境目で $x$ の向きの勢いだけを失うので、境目にそう向きへ曲がります。
    #kotae[$X' = sqrt(2 m (E - U(x)) - p_y^2)$。$p_y = sqrt(2 m E) sin theta_1 = sqrt(2 m (E - U_0)) sin theta_2$ から\ 角の関係が出て、$theta_2 = 60 degree$。]

    #strong[(2)]　$W$ 一定の線は、どちらの側でも運動量に垂直な直線です。運動量の向きに距離 $d$ だけ進むと、$W$ は $abs(bold(p)) d$ だけ増えます。隣の線までに $W$ が $Delta W$ だけ増えるので、線の間隔は
    $ d = (Delta W) / abs(bold(p)) $
    です。左側の間隔を $d_1$、右側を $d_2$ とすると
    $ d_2 / d_1 = sqrt(2 m E) / sqrt(2 m (E - U_0)) = sqrt(E / (E \/ 3)) = sqrt(3) approx 1.7 $
    で、粒子の遅い右側のほうが、間隔が広くなります。

    図2のように描きます。左では、$x$ 軸から $30 degree$ の軌道に垂直な線を、間隔 $d_1$ で並べます。その線が境目と交わる点から、右では、$60 degree$ の軌道に垂直な線を引きます。すると、間隔はひとりでに $sqrt(3)$ 倍になります。
    #kotae[軌道は $30 degree$ から $60 degree$ に折れ、線はどちらの側でも軌道に垂直（図2）。\ 間隔は遅い側（$x > 0$）のほうが広く、$sqrt(3)$ 倍。]

    #zu([2], fig-lines, [軌道（青）と、$W$ が $Delta W$ ずつ違う線（橙の破線）。線は境目の上でつながり、間隔は、速い側の $d_1$ より遅い側の $d_2$ のほうが広い。])

    #strong[(3)]　境目の上で、隣り合う2本の線が切る長さを $h$ とします。線は境目でつながっているので、$h$ は左から見ても右から見ても同じ長さです。

    左側の線は、軌道に垂直です。軌道は $x$ 軸と角 $theta_1$ をなすので、それに垂直な線は、$x$ 軸に垂直な境目と、同じ角 $theta_1$ をなします。境目にそって $h$ だけ離れ、境目と角 $theta_1$ をなす2本の平行な線の間隔は $d_1 = h sin theta_1$ です。右側でも同じように $d_2 = h sin theta_2$ なので
    $ d_1 / (sin theta_1) = h = d_2 / (sin theta_2) $
    です。(2) の $d = Delta W \/ abs(bold(p))$ を入れて $Delta W$ を消すと
    $ abs(bold(p)_1) sin theta_1 = abs(bold(p)_2) sin theta_2 $
    となり、$abs(bold(p)_1) = sqrt(2 m E)$、$abs(bold(p)_2) = sqrt(2 m (E - U_0))$ から、(1) の関係に戻ります。$W$ がつながっていることは、境目にそう運動量の成分が変わらないことと、同じことなのです。
    #kotae[境目の上で切り取る長さ $h$ が両側で等しく、$d_1 \/ sin theta_1 = d_2 \/ sin theta_2$。\ $d$ は運動量の大きさに反比例するので、(1) の式になる。]

    #strong[(4)]　$x > 0$ に入ったとすると、そこでの運動量の $x$ 成分は、(1) から
    $ p_x^2 = 2 m (E - U_0) - p_y^2 = 2 m E (1 / 3 - sin^2 theta_1) $
    でなければなりません。$sin theta_1 > 1 \/ sqrt(3)$ では右辺が負になり、そのような $p_x$ はありません。だから、粒子は $x > 0$ に入れません。

    $E > U_0$ でも、境目を登るのに使えるのは、$x$ の向きの運動の分だけです。$y$ の向きの運動量は、$y$ の向きに力がはたらかないので変わらず、$p_y^2 \/ (2 m)$ は登るのに使えません。残りの $E - p_y^2 \/ (2 m) = E cos^2 theta_1$ が $U_0$ より小さいと、粒子は、うすい層の途中で $p_x = 0$ になり、押し返されて $x < 0$ に戻ります。$p_y$ と $abs(p_x)$ はもとの値に戻るので、来たときと同じ角 $theta_1$ で、鏡に当たったようにはね返ります。
    #kotae[使えるのは $x$ の向きの分 $E cos^2 theta_1$ だけで、これが $U_0$ に足りなくなるから。\ $sin theta_1 = 1 \/ sqrt(3)$（$theta_1 approx 35 degree$）が境。]
  ]
  #verify(
    unit: [$W$ は（運動量）×（長さ）で J·s です。間隔 $d = Delta W \/ abs(bold(p))$ は（kg·m²/s）÷（kg·m/s）で m となり、長さの単位です。],
    limit: [$U_0 = 0$ なら $theta_2 = theta_1$、$d_2 = d_1$ で、軌道も線も折れません。また、(1) の式で $theta_2 = 90 degree$ とおくと $sin theta_1 = sqrt((E - U_0) \/ E) = 1 \/ sqrt(3)$ で、(4) の境の角と一致します。],
    number: [$theta_1 = 30 degree$ では、$x$ の向きの分は $E cos^2 30 degree = 3 E \/ 4$ で、$U_0 = 2 E \/ 3$ より大きいので、こえられます。こえたあとの $x$ の向きの分は $3 E \/ 4 - 2 E \/ 3 = E \/ 12$ で、$(E \/ 3) cos^2 60 degree = E \/ 12$ と一致します。],
  )
  #pitfall[
    - (1) で、運動量の大きさの比を $E$ と $E - U_0$ の比のまま（平方根をとらずに）使う誤りです。$E sin theta_1 = (E - U_0) sin theta_2$ とすると、$sin theta_2 = 3 \/ 2$ となって1をこえ、$30 degree$ でも入れないことになります。(4) の境の角より小さいので、合わないと気づけます。
    - (2) で、遅い側は「波長が短くなる」ように線がつまる、と思う誤りです。$W$ 一定の線の間隔は $Delta W \/ abs(bold(p))$ なので、運動量が小さい側で広がります。境目でつながるように線を引けば、つめて描くことはできません。
    - (4) で、$E > U_0$ だけを見て「いつも入れる」とする誤りです。$theta_1$ が $90 degree$ に近い粒子は、ほとんど境目にそって動いていて、段差を登る向きの勢いがほとんどありません。
  ]
  #further[
    曲がる向きの式は、光が水やガラスに入るときの屈折の法則（第24巻第1節「反射と屈折の法則」）と似た形です。ただし、水の中で光は遅くなるのに、境目に垂直な線のほうへ曲がります。粒子は、遅くなると境目のほうへ曲がります。量子力学では、粒子を、波長が運動量に反比例する波とみて、この違いを説明します（第38巻第3節「ド・ブロイの関係」）。
  ]
]
