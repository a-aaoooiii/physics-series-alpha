#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第1節「式を読む」は、音や水面の波でも同じ形で成り立つと1文で触れるだけ。確認問題1.1 は、光が空気からガラスへ入る角と山の間隔を求める。ここは速さで書いた形 sinθ/v を自分で示し、水の波（2つの段）と音で使って、全反射の向きが光と逆になる理由まで進む。

// 図1：岸を上から見た図。下から上へ、水深 10 m・2.5 m・0.40 m の帯と砂浜。波は 10 m のところで、岸に垂直な向きと 60° の角をなす
#let k1-W = 8.4
#let k1-H = 1.25
#let k1-base() = {
  import cetz.draw: *
  let fills = (c.blue.lighten(62%), c.blue.lighten(78%), c.blue.lighten(90%))
  for (i, f) in fills.enumerate() {
    rect((0, i * k1-H), (k1-W, (i + 1) * k1-H), fill: f, stroke: none)
  }
  rect((0, 3 * k1-H), (k1-W, 3 * k1-H + 0.5), fill: c.orange-l, stroke: none)
  for i in (1, 2) { line((0, i * k1-H), (k1-W, i * k1-H), stroke: (paint: c.ink, thickness: 0.8pt)) }
  line((0, 3 * k1-H), (k1-W, 3 * k1-H), stroke: (paint: c.orange, thickness: 1.2pt))
  content((k1-W / 2, 3 * k1-H + 0.25), lab(size: 8pt)[砂浜])
  for (i, t) in ([水深 10 m], [水深 2.5 m], [水深 0.40 m]).enumerate() {
    content((k1-W + 0.12, (i + 0.5) * k1-H), anchor: "west", lab(size: 8pt, t))
  }
  content((k1-W + 0.12, k1-H), anchor: "west", lab(size: 8pt, fill: c.sub)[段])
  content((k1-W + 0.12, 2 * k1-H), anchor: "west", lab(size: 8pt, fill: c.sub)[段])
}
#let fig-k01 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  k1-base()
  let P = (4.0, k1-H)
  let th = 60deg
  let L = 2.1
  let A = (P.at(0) - L * calc.sin(th), P.at(1) - L * calc.cos(th))
  // 山の面（進む向きに垂直な線）
  for s in (0.95, 1.3, 1.65) {
    let q = (P.at(0) - s * calc.sin(th), P.at(1) - s * calc.cos(th))
    let h = 0.3
    line((q.at(0) - h * calc.cos(th), q.at(1) + h * calc.sin(th)), (q.at(0) + h * calc.cos(th), q.at(1) - h * calc.sin(th)), stroke: (paint: c.blue, thickness: 1.0pt))
  }
  line(P, (P.at(0), 0.05), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  arr(A, P, color: c.red, w: 1.1pt, s: 0.5)
  arc(P, start: 270deg - th, stop: 270deg, radius: 0.5, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((P.at(0) - 0.33, P.at(1) - 0.66), anchor: "center", lab(size: 8pt)[$60 degree$])
  content((A.at(0) - 0.08, A.at(1) + 0.05), anchor: "east", lab(size: 8pt, fill: c.red)[波の進む向き])
  content((P.at(0) + 0.1, 0.3), anchor: "west", lab(size: 8pt, fill: c.sub)[岸に垂直な向き])
})

#problem([1], level: "kihon", title: [曲がり方を決めるのは、波の速さ], fuda: "24-1, 24-3", time: [15分], types: ([説明],))[
  スネルの法則は、境目の上で波の山がそろうことから出ました。この見方は、光でない波にも使えます。ここでは、速さの違う2つの場所のあいだの平らな境目に、波が斜めに入る場合を考えます。角 $theta$ は、波の進む向きと、境目の法線（境目に垂直な直線）のなす角です。

  #zu([1], fig-k01, [岸を上から見た図。水深は、岸に平行な2つの段で、急に浅くなる。青い短い線は、波の山。])

  角の値が要るときは、次の表を使いなさい。
  #align(center, table(columns: 7, align: center, inset: (x: 8pt, y: 5pt), stroke: 0.5pt + c.sub,
    [$theta$], [$10 degree$], [$13 degree$], [$20 degree$], [$26 degree$], [$30 degree$], [$40 degree$],
    [$sin theta$], [0.17], [0.22], [0.34], [0.44], [0.50], [0.64],
  ))
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　波が、速さ $v_1$ の場所から速さ $v_2$ の場所へ入ります。振動数は両側で同じで、境目の上では、両側の山がいつも同じ点に並びます。両側の角を $theta_1$、$theta_2$ として
    $ (sin theta_1) / v_1 = (sin theta_2) / v_2 $
    を示しなさい。また、光の速さが屈折率 $n$ の物質の中で $c \/ n$ であることを入れると、スネルの法則になることを確かめなさい。],
    [(2)　波長が水深 $h$ よりずっと長い水の波は、速さ $sqrt(g h)$ で進みます（$g$ は重力加速度の大きさ）。図1 のように、水深が 10 m、2.5 m、0.40 m と浅くなる海で、水深 10 m のところの波は、岸に垂直な向きと $60 degree$ の角をなして進んでいます。水深 2.5 m と 0.40 m のところでの $sin theta$ と、およその角を求めなさい。斜めに来た波も、山が岸とほぼ平行になって打ち寄せる理由を説明しなさい（段で一部がはね返ることは、考えなくてかまいません）。],
    [(3)　音の速さは、空気の中で 340 m/s、水の中で 1500 m/s です。空気から水面に当たる音が全反射する入射角の範囲を求めなさい。光は、空気と水の境目では、水から空気へ向かうときにだけ全反射することがあります。音ではその向きが逆になる理由を、速さの大小で説明しなさい。],
  )
]
