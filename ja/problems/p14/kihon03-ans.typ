#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：上は図1と同じ U(q) = (q² − 1)² + 0.3q、下は相空間の軌道 p = ±√(2(E − U))（m = 1）。
// 折り返し点は検算（check_p14_kihon.py）で確かめる。端で縦の接線になるよう q = 中心 + 半径 sin u で点をとる
#let U3(q) = calc.pow(q * q - 1, 2) + 0.3 * q
#let fig-k03b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.0
  let (qa, qb, qc) = (-1.03558, 0.07543, 0.96015)
  let st = (paint: c.sub, thickness: 0.5pt)
  // 上：U(q)
  let (oy, sy) = (3.35, 0.95)
  let Eb = U3(qb)
  let cols = ((0.0, c.green, [$E_1$], "solid"), (0.6, c.blue, [$E_2$], "solid"), (Eb, c.red, [$E_3$], "dashed"), (1.6, c.purple, [$E_4$], "solid"))
  for (e, col, tt, ds) in cols {
    line((-1.75 * sx, oy + e * sy), (1.6 * sx, oy + e * sy), stroke: (paint: col, thickness: 0.6pt, dash: ds))
    content((1.6 * sx + 0.08, oy + e * sy), anchor: "west", lab(size: 8pt, fill: col, tt))
  }
  curve(q => (q * sx, oy + U3(q) * sy), -1.64, 1.525, n: 160, stroke: (paint: c.ink, thickness: 1.3pt))
  content((-1.64 * sx, oy + U3(-1.64) * sy + 0.05), anchor: "south", lab(size: 8pt)[$U(q)$])
  // 下：相空間
  let py = 1.0
  line((-1.8 * sx, 0), (1.75 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.75 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$q$])
  line((-1.9 * sx, -2.1 * py), (-1.9 * sx, 2.2 * py), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((-1.9 * sx, 2.2 * py + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[$p$])
  for q in (qa, qb, qc) {
    line((q * sx, -2.1 * py), (q * sx, oy + U3(q) * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  }
  content((qa * sx, -2.15 * py), anchor: "north", lab(size: 8pt, fill: c.sub)[$q_"A"$])
  content((qb * sx, -2.15 * py), anchor: "north", lab(size: 8pt, fill: c.sub)[$q_"B"$])
  content((qc * sx, -2.15 * py), anchor: "north", lab(size: 8pt, fill: c.sub)[$q_"C"$])
  let orbit(E, q1, q2, col, w: 1.1pt, ds: "solid") = {
    let (m0, h0) = ((q1 + q2) / 2, (q2 - q1) / 2)
    let pp(q) = calc.sqrt(calc.max(0, 2 * (E - U3(q))))
    for sg in (1, -1) {
      curve(u => { let q = m0 + h0 * calc.sin(u); (q * sx, sg * pp(q) * py) }, -calc.pi / 2, calc.pi / 2, n: 140, stroke: (paint: col, thickness: w, dash: ds))
    }
  }
  orbit(0.0, -1.27189, -0.72951, c.green)
  orbit(0.6, -1.41871, -0.39119, c.blue)
  orbit(0.6, 0.59159, 1.21830, c.blue)
  orbit(Eb, -1.48561, 0.07543, c.red, w: 1.4pt, ds: "dashed")
  orbit(Eb, 0.07543, 1.33476, c.red, w: 1.4pt, ds: "dashed")
  orbit(1.6, -1.56148, 1.44236, c.purple)
  // 向きの矢印（上半分は右、下半分は左）と、|p| がいちばん大きい点
  let mk(E, q, col) = {
    let p = calc.sqrt(2 * (E - U3(q)))
    circle((q * sx, p * py), radius: 0.055, fill: col, stroke: none)
    circle((q * sx, -p * py), radius: 0.055, fill: col, stroke: none)
  }
  mk(0.0, qa, c.green); mk(0.6, qa, c.blue); mk(0.6, qc, c.blue); mk(Eb, qa, c.red); mk(Eb, qc, c.red); mk(1.6, qa, c.purple)
  let ar(E, q, col) = {
    let pp(x) = calc.sqrt(calc.max(0, 2 * (E - U3(x))))
    arr(((q - 0.05) * sx, pp(q - 0.05) * py), ((q + 0.06) * sx, pp(q + 0.06) * py), color: col, w: 1pt, s: 0.45)
    arr(((q + 0.05) * sx, -pp(q + 0.05) * py), ((q - 0.06) * sx, -pp(q - 0.06) * py), color: col, w: 1pt, s: 0.45)
  }
  ar(0.0, -0.9, c.green); ar(0.6, -0.8, c.blue); ar(0.6, 0.8, c.blue); ar(Eb, -0.6, c.red); ar(Eb, 0.6, c.red); ar(1.6, 0.075, c.purple)
  // つり合いの点
  circle((qa * sx, 0), radius: 0.06, fill: c.ink, stroke: none)
  circle((qc * sx, 0), radius: 0.06, fill: c.ink, stroke: none)
  circle((qb * sx, 0), radius: 0.07, fill: white, stroke: (paint: c.ink, thickness: 0.8pt))
})

#solution([3], level: "kihon", title: [ポテンシャルの図から、相空間の図を描く], aim: [式がなくても、$U(q)$ の図から、相空間の軌道の数・形・向き・$abs(p)$ の大きいところを読みとること。エネルギーだけでは決まらないものを言えること。], fuda: "14-3", back: [第3節の「1自由度の保存系では、軌道は等高線」と、つり合いの点・セパラトリクス])[
  #plan[$H = E$ から $p^2 \/ (2 m) = E - U(q)$ です。水平線が $U$ の曲線より上にある範囲だけを動けて、水平線と曲線の縦のすきまが大きいほど、$abs(p)$ が大きくなります。水平線が曲線と交わる点（折り返し点）では $p = 0$ です。1つの範囲ごとに、上半分と下半分をつないだ閉じた軌道が1つできます。]
  #solve[
    #strong[(1)]　水平線が $U$ の曲線より上にある範囲の数を、図1で数えます。
    - $E_1$ は、右の谷底 $U(q_"C")$ より低いので、動けるのは左の谷の中だけです。軌道は1つで、$q_"A"$ を囲みます。
    - $E_2$ は、右の谷底より高く、山の頂上より低いので、動ける範囲は左の谷と右の谷の2つに分かれます。軌道は2つで、1つは $q_"A"$ を、もう1つは $q_"C"$ を囲みます。
    - $E_4$ は、山の頂上より高いので、動ける範囲は、左の端から右の端までの1つにつながります。軌道は1つで、$q_"A"$、$q_"B"$、$q_"C"$ の3つを囲みます。
    #kotae[$E_1$ は1つ（$q_"A"$ を囲む）。$E_2$ は2つ（$q_"A"$ を囲むものと、$q_"C"$ を囲むもの）。$E_4$ は1つ（3つとも囲む）。]

    #strong[(2)]　同じ $q$ に、$p = plus.minus sqrt(2 m (E - U(q)))$ の2つの点があるので、軌道は $q$ 軸の上と下で対称です（図2）。$dot(q) = p \/ m$ なので、上半分では右へ、下半分では左へ進みます。軌道が $q$ 軸を横切るのは、水平線が $U$ の曲線と交わる点の真下です。

    $abs(p)$ がいちばん大きいのは、$E - U$ がいちばん大きいところ、つまり、動ける範囲の中で $U$ がいちばん低いところです。左の谷を通る軌道では $q_"A"$、右の谷だけの軌道では $q_"C"$ です。

    #zu([2], fig-k03b, [上は図1の $U(q)$、下は相空間の軌道（同じ色が同じエネルギー）。小さな丸は、その軌道で $abs(p)$ がいちばん大きい点（$E_3$ は左右の輪のそれぞれで）。黒い点は安定なつり合い、白い丸は不安定なつり合い。])

    $E_4$ の軌道は、$q_"B"$ の上でくびれます。山の上では $E - U$ が小さくなるからです。くびれても、$E_4$ は山より高いので、$p$ は0になりません。

    $E_3$ の曲線は、$q_"B"$ で $p = 0$ になる、8の字の形です。山の頂上に止まっている状態（つり合いの点）と、左の輪、右の輪に分かれています。輪の上の状態は、頂上に近づき続けるだけで、着きません。これが、谷ごとの往復と、2つの谷にまたがる往復を分けるセパラトリクスです。
    #kotae[図2。上半分は右向き、下半分は左向き。$abs(p)$ が最大なのは、動ける範囲で $U$ がいちばん低いところ（左の谷を通る軌道では $q_"A"$、右の谷だけの軌道では $q_"C"$）。]

    #strong[(3)]　$E_2$ の軌道は2つあり、エネルギーの値は同じです。どちらの軌道の上にいるかは、エネルギーからはわかりません。いま左の谷にいるか、右の谷にいるかを知る必要があります。動ける範囲がわかっても、いつどこにいるかまで決めるには、ある時刻の $q$ と $p$ の組が要ります。

    $E_3$ で左の谷にいる物体は、左の輪の上にいます。違う軌道は交わらないので、左の輪から、頂上の状態や右の輪へ移ることはありません。頂上へ向かうほど遅くなり、いつまでも近づき続けます。
    #kotae[同じ $E_2$ に2つの軌道があり、どちらの谷にいるかがエネルギーではわからないから。\ $E_3$ では右の谷へ移れない（頂上に近づき続けるだけで、着かない）。]
  ]
  #verify(
    limit: [$E$ を左の谷底の値へ下げていくと、軌道は $q_"A"$ のまわりの小さな楕円に縮み、最後は1点（つり合いの点）になります。反対に $E$ をとても大きくすると、山の高さは目立たなくなり、くびれのない1つの輪に近づきます。],
    other: [同じ $q$ で比べると、$E$ が大きいほど $abs(p)$ も大きいので、$E_1$、$E_2$、$E_3$、$E_4$ の順に外側へ並ぶはずです。図2の軌道はこの順に並び、どこでも交わっていません。],
  )
  #pitfall[
    #slip([$E_4$ でも、谷ごとに1つずつ、2つの軌道を描く], [山の頂上でも $E_4 - U > 0$ なので、$p$ は0にならず、物体は山を越えて進みます。], [軌道が $q$ 軸を横切る点を数えます。$E_4$ の水平線が $U$ の曲線と交わるのは2か所だけなので、閉じた軌道は1つです。])
    #slip([$E_3$ の物体は、8の字を続けて1周する、とする], [頂上はつり合いの点で、そこに止まっている状態が、別の1つの軌道です。頂上へ向かう物体は、有限の時間では着きません。], [もし頂上に着いたら、そこで $p = 0$、力も0です。「ずっと頂上に止まっている運動」と同じ状態から、違う運動が始まることになり、おかしいと気づけます。])
  ]
  #further[この図を「地図」と見ると、わずかな抵抗のある運動も読めます。エネルギーが少しずつ減るので、$E_4$ の外側の輪から出発した状態は、ほとんどの場合、セパラトリクスの内側へ入り、左か右の谷底へ向かいます。どちらへ入るかは、出発の状態のわずかな違いで変わります。]
]
