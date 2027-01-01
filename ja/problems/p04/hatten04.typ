#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第7節の例題と確認問題7.1・7.2 は、1つの式の値のずれを求める。第3節の例題と確認問題3.3・到達テスト2(3) は、数で与えた3つのベクトルの体積を計算する。ここは、3つの距離のずれから場所のずれを逆に求める3本の式を、外積で一度に解き、発信機の並び方のよしあしを数で言う。

// 図1：受信機から見た3つの発信機の向き（斜めから見た図）。どれも水平から角 β だけ上、水平の向きでは 120° ずつ
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // 鉛直な軸のまわりに −3° 回し、20° 見下ろす向きから見た図
  let pr(x, y, z) = {
    let a = x * calc.cos(-3deg) - y * calc.sin(-3deg)
    let b = x * calc.sin(-3deg) + y * calc.cos(-3deg)
    (a, z * calc.cos(20deg) + b * calc.sin(20deg))
  }
  let R = 2.9
  let be = 38deg
  let st = (paint: c.sub, thickness: 0.5pt)
  let O = (0, 0)
  // 水平な円
  line(..range(73).map(i => { let a = i * 5deg; pr(R * calc.cos(be) * calc.cos(a), R * calc.cos(be) * calc.sin(a), 0) }), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  for (i, a) in (0deg, 120deg, 240deg).enumerate() {
    let H = pr(R * calc.cos(be) * calc.cos(a), R * calc.cos(be) * calc.sin(a), 0)
    let A = pr(R * calc.cos(be) * calc.cos(a), R * calc.cos(be) * calc.sin(a), R * calc.sin(be))
    line(O, H, stroke: st)
    line(H, A, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
    line(O, A, stroke: (paint: c.orange, thickness: 0.9pt))
    circle(A, radius: 0.1, fill: c.orange, stroke: none)
    let anc = if i == 0 { "west" } else { "east" }
    let off = if i == 0 { 0.16 } else { -0.16 }
    content((A.at(0) + off, A.at(1) + 0.05), anchor: anc, lab(size: 8pt, fill: c.orange)[発信機#(i + 1)])
  }
  // û1：発信機1から受信機への単位ベクトル
  let A1 = pr(R * calc.cos(be), 0, R * calc.sin(be))
  arr(A1, (A1.at(0) * 0.62, A1.at(1) * 0.62), color: c.blue, w: 1.5pt)
  content((A1.at(0) * 0.8 - 0.05, A1.at(1) * 0.8 + 0.12), anchor: "south-east", lab(fill: c.blue)[$hat(bold(u))_1$])
  // β（発信機1）
  line(..range(13).map(i => { let b = be * i / 12; pr(1.0 * calc.cos(b), 0, 1.0 * calc.sin(b)) }), stroke: (paint: c.ink, thickness: 0.7pt))
  content(pr(1.25 * calc.cos(be / 2), 0, 1.25 * calc.sin(be / 2)), anchor: "center", lab()[$beta$])
  // 120°（水平面の中、発信機3から発信機1まで）
  line(..range(25).map(i => { let a = 240deg + 120deg * i / 24; pr(0.75 * calc.cos(a), 0.75 * calc.sin(a), 0) }), stroke: (paint: c.ink, thickness: 0.7pt))
  content(pr(1.35 * calc.cos(318deg), 1.35 * calc.sin(318deg), 0), anchor: "center", lab(size: 8pt)[$120 degree$])
  // 鉛直
  line(O, (0, 2.3), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.1, 2.25), anchor: "west", lab(size: 8pt, fill: c.sub)[鉛直上向き])
  circle(O, radius: 0.09, fill: c.blue, stroke: none)
  content((-0.16, -0.36), anchor: "north", lab(size: 8pt, fill: c.blue)[受信機])
})
#problem([4], level: "hatten", title: [3つの距離から、場所を決める], fuda: "4-1, 4-3, 4-7, 4-8", time: [75分])[
  位置のわかった3つの発信機から電波を出し、受信機までの距離をはかって、受信機の場所を決めます。発信機 $i$（$i = 1, 2, 3$）の位置ベクトルを $bold(a)_i$、受信機の本当の位置ベクトルを $bold(r)$、本当の距離を $ell_i = abs(bold(r) - bold(a)_i)$ とします。発信機 $i$ から受信機へ向かう単位ベクトルを
  $ hat(bold(u))_i = (bold(r) - bold(a)_i) / ell_i $
  と書きます。はかった距離は、本当の距離から $epsilon_i$ だけずれて $ell_i + epsilon_i$ でした（長くはかったときが $epsilon_i > 0$）。はかった3つの距離をちょうど満たす場所を、$bold(r) + delta bold(r)$ とします。$abs(delta bold(r))$ は、どの $ell_i$ よりもずっと小さいとします。

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$delta bold(r)$ の1次までの近似で、$epsilon_i$ を $hat(bold(u))_i$ と $delta bold(r)$ で表しなさい。近似のために捨てた部分の大きさが $abs(delta bold(r))^2 \/ (2 ell_i)$ をこえないことを示し、$abs(delta bold(r)) = 10$~m、$ell_i = 2.0 times 10^7$~m のときのその値を求めなさい。],
    [(2)　(1) の近似式3本がちょうど成り立つとして、$delta bold(r)$ を、$epsilon_1$、$epsilon_2$、$epsilon_3$ と $hat(bold(u))_1$、$hat(bold(u))_2$、$hat(bold(u))_3$ で表しなさい。そのように1つに決まるのは、3つの $hat(bold(u))_i$ がどんな条件を満たすときですか。条件が成り立たない発信機の並び方の例を1つ挙げ、場所が決まらない理由を説明しなさい。],
    [(3)　受信機から見て、3つの発信機が、どれも水平から角 $beta$（$0 < beta < 90 degree$）だけ上に、水平の向きでは $120 degree$ ずつ離れて見えるとします（図1）。3つの距離がどれも同じ $epsilon > 0$ だけずれたときと、1つの距離だけが $epsilon > 0$ だけずれたときの $delta bold(r)$ を、それぞれ求めなさい。$beta = 30 degree$ で、受信機の時計が $1.0 times 10^(-8)$~s だけ進んでいるために、3つの距離が同じだけ長くはかられるとき、場所はどちらへ何 m ずれますか（光の速さは $3.0 times 10^8$~m/s）。また、1つの距離だけがずれたときの $abs(delta bold(r))$ をいちばん小さくする $beta$ について、$tan beta$ と、そのときの3つの $hat(bold(u))_i$ の関係を答えなさい。],
  )

  #zu([1], fig1, [(3) の並び方。受信機から見た3つの発信機の向き。])
]
