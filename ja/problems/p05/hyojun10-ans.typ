#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：球1（2m）のあとの速度 w1 の先は、V の先を中心とする半径 v/3 の円の上。接線のとき 30°
#let fig-circle = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let v = 6.6
  let V = v * 2 / 3
  let r = v / 3
  let O = (0, 0)
  let G = (V, 0)
  // 円
  circle(G, radius: r, stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  // はじめの速度の向き
  line((-0.3, 0), (v + 0.7, 0), stroke: (paint: c.sub, thickness: 0.5pt))
  // V
  arr(O, G, color: c.purple, w: 1.4pt)
  content((V * 0.72, -0.1), anchor: "north", lab(fill: c.purple)[$bold(V)$])
  // 上限の場合：接点 T
  let T = (V - r * calc.cos(60deg), r * calc.sin(60deg))
  arr(O, T, color: c.blue, w: 1.5pt)
  content((T.at(0) * 0.52, T.at(1) * 0.52 + 0.14), anchor: "south-east", lab(fill: c.blue)[上限のときの $bold(w)_1$])
  arr(G, T, color: c.orange, w: 1.2pt)
  content((V - r * 0.22, r * 0.52), anchor: "west", lab(fill: c.orange)[$bold(w)'_1$])
  // 直角の印（接点）
  let q = 0.24
  let u1 = (-calc.cos(30deg) * q, -calc.sin(30deg) * q)
  let u2 = (calc.sin(30deg) * q, -calc.cos(30deg) * q)
  line((T.at(0) + u1.at(0), T.at(1) + u1.at(1)), (T.at(0) + u1.at(0) + u2.at(0), T.at(1) + u1.at(1) + u2.at(1)), (T.at(0) + u2.at(0), T.at(1) + u2.at(1)), stroke: (paint: c.ink, thickness: 0.6pt))
  // 別の場合
  let a = 325deg
  let S = (V + r * calc.cos(a), r * calc.sin(a))
  arr(O, S, color: c.blue, w: 0.7pt)
  let S2 = (V + r * calc.cos(250deg), r * calc.sin(250deg))
  arr(O, S2, color: c.blue, w: 0.7pt)
  // 角
  curve(t => (1.15 * calc.cos(t), 1.15 * calc.sin(t)), 0deg, 30deg, stroke: (paint: c.ink, thickness: 0.6pt))
  content((1.28 * calc.cos(13deg), 1.28 * calc.sin(13deg) + 0.02), anchor: "west", lab(size: 8pt)[$30 degree$])
  circle(O, radius: 0.055, fill: c.ink, stroke: none)
  content((-0.1, 0.08), anchor: "south-east", lab[O])
  circle((v, 0), radius: 0.05, fill: c.ink, stroke: none)
  content((v + 0.1, -0.1), anchor: "north-west", lab(size: 8pt)[衝突の前の $bold(v)$ の先])
})

// 図2：左＝同じ質量（円が O を通る）、右＝軽い球が重い球に当たる（O が円の中）
#let fig-two = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // 左：V = v/2、半径 v/2
  let v = 3.6
  let R = v / 2
  let G = (R, 0)
  circle(G, radius: R, stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  line((-0.3, 0), (v + 0.4, 0), stroke: (paint: c.sub, thickness: 0.5pt))
  let a = 70deg
  let A = (R + R * calc.cos(a), R * calc.sin(a))
  let B = (R - R * calc.cos(a), -R * calc.sin(a))
  line(A, B, stroke: (paint: c.orange, thickness: 0.8pt))
  arr((0, 0), A, color: c.blue, w: 1.4pt)
  arr((0, 0), B, color: c.green, w: 1.4pt)
  content((A.at(0) * 0.42, A.at(1) * 0.55), anchor: "south-east", lab(fill: c.blue)[$bold(w)_1$])
  content((B.at(0) * 0.42 + 0.26, B.at(1) * 0.42), anchor: "west", lab(fill: c.green)[$bold(w)_2$])
  // 直角の印
  let q = 0.22
  let a1 = calc.atan2(A.at(0), A.at(1))
  let p1 = (q * calc.cos(a1), q * calc.sin(a1))
  let p2 = (q * calc.sin(a1), -q * calc.cos(a1))
  line(p1, (p1.at(0) + p2.at(0), p1.at(1) + p2.at(1)), p2, stroke: (paint: c.ink, thickness: 0.6pt))
  circle(G, radius: 0.055, fill: c.purple, stroke: none)
  content((R + 0.12, -0.08), anchor: "north-west", lab(size: 8pt, fill: c.purple)[$bold(V)$ の先])
  circle((0, 0), radius: 0.055, fill: c.ink, stroke: none)
  content((-0.1, 0.08), anchor: "south-east", lab[O])
  content((R, -R - 0.25), anchor: "north", lab[同じ質量：円が O を通る])
  // 右：V = v/3、半径 2v/3
  group({
    translate((8.6, 0))
    let r2 = 2 * v / 3 * 0.78
    let V2 = r2 / 2
    circle((V2, 0), radius: r2, stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
    line((V2 - r2 - 0.4, 0), (V2 + r2 + 0.5, 0), stroke: (paint: c.sub, thickness: 0.5pt))
    // O から見た向き psi の矢印の長さ：|t e − G| = r2 を解く
    for psi in (35deg, 85deg, 135deg, 225deg, 290deg) {
      let t = V2 * calc.cos(psi) + calc.sqrt(r2 * r2 - V2 * V2 * calc.pow(calc.sin(psi), 2))
      arr((0, 0), (t * calc.cos(psi), t * calc.sin(psi)), color: c.blue, w: 1.0pt)
    }
    circle((V2, 0), radius: 0.055, fill: c.purple, stroke: none)
    content((V2 + 0.12, -0.08), anchor: "north-west", lab(size: 8pt, fill: c.purple)[$bold(V)$ の先])
    circle((0, 0), radius: 0.055, fill: c.ink, stroke: none)
    content((0.2, -0.06), anchor: "north-west", lab[O])
    content((V2, -R - 0.25), anchor: "north", lab[軽い球が重い球へ：O が円の中])
  })
})

#solution([10], level: "hyojun", title: [曲がる角には、上限がある], aim: [衝突を重心から見て単純にし、床から見た速度に戻すこと。式を解く代わりに、速度の矢印の図から上限を読むこと。], fuda: "5-2, 5-10", back: [第10節の重心から見た速度、相対運動の運動エネルギー、第2節の弾性衝突])[
  #plan[
    床から見た衝突には、2つの球の速さと向きという4つの未知の数があり、そのまま解くと式が複雑になります。重心から見ると、運動量の和がいつも0なので、2つの球は反対向きに進み、速さの比も決まっています。衝突で変わるのは向きだけになります。

    床から見た速度には、$bold(w)_1 = bold(V) + bold(w)'_1$ で戻します。$bold(V)$ は決まった矢印、$bold(w)'_1$ は長さの決まった矢印なので、足した先を図に描けます。
  ]
  #solve[
    #strong[(1)]　運動量の和は $2 m v$、全質量は $3 m$ なので、重心の速さは $V = 2 m v \/ (3 m) = 2 v \/ 3$ です。衝突の前に重心から見た速度は、床から見た速度から重心の速度を引いて求めます。はじめの進む向きを正とすると、次のとおりです。
    $ v - 2 / 3 v = 1 / 3 v quad "（球1）", quad 0 - 2 / 3 v = - 2 / 3 v quad "（球2）" $

    衝突のあとも、重心から見た運動量の和は0です。
    $ 2 m bold(w)'_1 + m bold(w)'_2 = bold(0) quad "つまり" quad bold(w)'_2 = - 2 bold(w)'_1 $
    2つの球は反対向きに進み、球2の速さは球1の2倍です。重心から見た運動の運動エネルギーは、$bold(w)'_1$ の大きさを $w'_1$ と書くと
    $ 1 / 2 times 2 m times w'_1^2 + 1 / 2 m (2 w'_1)^2 = 3 m w'_1^2 $
    です。衝突の前も同じ関係なので、$3 m (v \/ 3)^2$ です。

    ところで、床から見た運動エネルギーの和は、重心の運動の分と、重心から見た運動の分に分かれます。弾性衝突では、この和が変わりません。重心の速度も変わらないので、重心から見た運動の分も変わりません。したがって $3 m w'_1^2 = 3 m (v \/ 3)^2$ から、球1の速さは $v \/ 3$、球2の速さはその2倍の $2 v \/ 3$ で、どちらも衝突の前と同じです。
    #kotae[$V = 2 v \/ 3$。重心から見た速さは、球1が $v \/ 3$、球2が $2 v \/ 3$。運動量の和が0で、運動エネルギーも同じなので、衝突のあとも変わらない。]

    #strong[(2)]　$bold(w)_1 = bold(V) + bold(w)'_1$ なので、まず O から $bold(V)$ の矢印を引き、その先に $bold(w)'_1$ の矢印をつなぎます。$bold(w)'_1$ の長さはいつも $v \/ 3$ で、向きはどの向きにもなります。だから $bold(w)_1$ の先は、$bold(V)$ の先を中心とする、半径 $v \/ 3$ の円の上にあります（図1）。

    O は円の外にあります（中心までの距離 $2 v \/ 3$ が、半径 $v \/ 3$ より大きい）。O から円の上の点へ引いた矢印が、はじめの向きからいちばん大きく傾くのは、矢印が円に接するときです。接点では、半径と接線が直交するので、O・$bold(V)$ の先・接点を結ぶ三角形は直角三角形です。
    $ sin theta_"max" = (v \/ 3) / (2 v \/ 3) = 1 / 2 quad "より" quad theta_"max" = 30 degree $
    #kotae[$bold(V)$ の先を中心とする半径 $v \/ 3$ の円（図1）。曲がる角の上限は $30 degree$。]

    #zu([1], fig-circle, [球1の、衝突のあとの速度 $bold(w)_1$（青）。先は、$bold(V)$（紫、長さ $2 v \/ 3$）の先を中心とする、半径 $v \/ 3$ の円の上にある。円に接するとき（太い矢印）に、曲がる角が最大の $30 degree$ になる。細い矢印は、ほかの当たり方の例。])

    #strong[(3)]　上限のときの直角三角形で、斜辺は $2 v \/ 3$、短い辺は $v \/ 3$ なので、球1の速さは三平方の定理から
    $ w_1 = sqrt((2 / 3 v)^2 - (1 / 3 v)^2) = sqrt(3 / 9) v = v / sqrt(3) $
    です。はじめの進む向きに $x$ 軸、球1が曲がった側に $y$ 軸をとると、成分は
    $ bold(w)_1 = v / sqrt(3) (cos 30 degree, sin 30 degree) = (v / 2, quad v / (2 sqrt(3))) $
    です。球2の速度は、運動量の保存 $2 m bold(v) = 2 m bold(w)_1 + m bold(w)_2$ から求めます。
    $ bold(w)_2 = 2 (bold(v) - bold(w)_1) = (v, quad - v / sqrt(3)) $
    大きさは $v sqrt(1 + 1 \/ 3) = 2 v \/ sqrt(3)$ です。はじめの向きからの角は、$tan$ が $1 \/ sqrt(3)$ なので $30 degree$ で、$y$ 成分が負なので、球1とは反対の側です。
    #kotae[球1の速さは $v \/ sqrt(3) approx 0.58 v$、球2の速さは $2 v \/ sqrt(3) approx 1.15 v$。球2は、球1と反対の側へ $30 degree$ の向きに進む。]

    #strong[(4)]　質量を $m_1$、$m_2$ とすると、(1) と同じように、重心の速さは $m_1 v \/ (m_1 + m_2)$、重心から見た球1の速さは $m_2 v \/ (m_1 + m_2)$ です。中心までの距離と円の半径の比は、$m_1 : m_2$ になります。

    同じ質量のとき、2つは等しく、円は O を通ります（図2の左）。このとき球2も、重心から見た速さが球1と同じで、向きが反対です。$bold(w)_1$ の先と $bold(w)_2$ の先は、円の直径の両端にあります。O は同じ円の上にあり、直径の両端を見る角は $90 degree$ なので、$bold(w)_1$ と $bold(w)_2$ は直交します。

    球1が $m$、球2が $2 m$ のとき、中心までの距離は $v \/ 3$、半径は $2 v \/ 3$ で、O は円の中にあります（図2の右）。円の中の点からは、どの向きに矢印を引いても、円の上のどこかに届きます。だから、球1はどんな向きにも進めます。
    #kotae[同じ質量なら、円が O を通り、2つの速度の先が直径の両端にあるので直角。軽い球が重い球に当たるときは、O が円の中にあるので、どの向きにも進みうる。]

    #zu([2], fig-two, [左：同じ質量のとき。橙の線は円の直径で、O から両端を見る角は $90 degree$。右：質量 $m$ の球が質量 $2 m$ の球に当たるとき。O が円の中にあるので、球1の速度（青）はどの向きにもなる。])
  ]
  #verify(
    unit: [$sin theta_"max"$ は速さを速さで割った数なので、単位がありません。一般には $m_2 \/ m_1$ で、これも質量どうしの比です。],
    limit: [当てられる球がとても軽い（$m_2 \/ m_1 -> 0$）と、円の半径が0に近づき、$theta_"max" -> 0$ です。重い球は、軽い球に当たってもほとんど曲がりません。$m_2 -> m_1$ では $90 degree$ に近づき、同じ質量のときの図につながります。],
    number: [(3) の答えで、衝突のあとの運動エネルギーの和を計算します。
      $ 1 / 2 times 2 m times (v / sqrt(3))^2 + 1 / 2 m ((2 v) / sqrt(3))^2 = 1 / 3 m v^2 + 2 / 3 m v^2 = m v^2 $
      衝突の前は球1だけなので $(1 \/ 2) times 2 m times v^2 = m v^2$ で、等しくなります。],
  )
  #pitfall[
    #slip([いちばん大きく曲がるのは、$bold(w)'_1$ が $bold(V)$ に垂直なときだと考える。], [重心から見て $90 degree$ 曲がったときと、床から見ていちばん曲がったときは、ちがいます。床から見た角が最大になるのは、$bold(w)'_1$ が $bold(w)_1$ に垂直なとき（接線）です。], [$tan theta = 1 \/ 2$ から約 $26.6 degree$ となり、接線の $30 degree$ より小さいので、上限ではありません。])
    #slip([弾性衝突だから、床から見た球1の速さも $v$ のまま変わらないとする。], [変わらないのは、重心から見た速さです。床から見ると、球1は球2に運動エネルギーを渡して遅くなります。], [球1だけで、はじめの運動エネルギー $m v^2$ を使いきり、球2が動けなくなります。])
    #slip([軽い球が重い球に当たるときにも、$sin theta_"max" = m_2 \/ m_1$ を使う。], [この式は、O が円の外にあって、接線が引けるとき（$m_1 > m_2$）だけのものです。], [$m_2 \/ m_1 = 2$ となり、$sin$ が1をこえます。角が求まらないことは、上限がないことのしるしです。])
  ]
  #further[
    電子の約7300倍の質量をもつ粒子は、電子にぶつかっても、曲がる角が $1 \/ 7300$~rad（約 $0.008 degree$）をこえません。そのような粒子が物質の中で大きく曲がったら、重いものにぶつかった証拠です。この考えは、原子の中に重い核があることを示した実験の話、第7巻第10節「ラザフォード散乱」につながります。
  ]
]
