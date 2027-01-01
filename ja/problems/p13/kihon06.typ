#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：図6.1 は矢印1本の行き先を、確認問題6.1・到達テスト5 はオイラー角から R を計算する。ここは逆向きの問いで、合わさった回転を1つの回転とみて軸と角を求め、順序を入れかえても角が変わらないことを、計算し直さずに示す。オイラー角も、行列のほうから読む。

// 図1：はじめの向き。本のような直方体（e1 の向きに長く、e3 の向きに薄い）と、物体の軸、空間の軸
#let P3(v) = (v.at(1) - 0.5 * v.at(0), v.at(2) - 0.3 * v.at(0))
#let fig-k06 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.5
  let Q(v) = { let p = P3(v); (s * p.at(0), s * p.at(1)) }
  for (a, nm) in (((1.75, 0, 0), [$x$]), ((0, 1.6, 0), [$y$]), ((0, 0, 1.25), [$z$])) {
    line((0, 0), Q(a), stroke: (paint: c.sub, thickness: 0.6pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content(Q((a.at(0) * 1.1, a.at(1) * 1.08, a.at(2) * 1.1)), lab(size: 8pt, fill: c.sub, nm))
  }
  let h = (0.62, 0.42, 0.14)
  let V(i, j, k) = Q((i * h.at(0), j * h.at(1), k * h.at(2)))
  for f in (((1, -1, -1), (1, 1, -1), (1, 1, 1), (1, -1, 1)), ((-1, 1, -1), (1, 1, -1), (1, 1, 1), (-1, 1, 1)), ((-1, -1, 1), (1, -1, 1), (1, 1, 1), (-1, 1, 1))) {
    line(..f.map(p => V(..p)), close: true, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.7pt))
  }
  arr(Q((h.at(0), 0, 0)), Q((1.2, 0, 0)), color: c.orange, w: 1.3pt)
  arr(Q((0, h.at(1), 0)), Q((0, 1.1, 0)), color: c.green, w: 1.3pt)
  arr(Q((0, 0, h.at(2))), Q((0, 0, 0.85)), color: c.blue, w: 1.3pt)
  content((Q((1.15, 0, 0)).at(0) + 0.02, Q((1.15, 0, 0)).at(1) - 0.1), anchor: "north-west", lab(fill: c.orange)[$bold(e)_1$])
  content((Q((0, 1.0, 0)).at(0), 0.1), anchor: "south", lab(fill: c.green)[$bold(e)_2$])
  content((0.12, Q((0, 0, 0.75)).at(1)), anchor: "west", lab(fill: c.blue)[$bold(e)_3$])
})

#problem([6], level: "kihon", title: [2つの $90 degree$ 回転は、1つの回転にまとまる], fuda: "13-6", time: [20分], types: ([作図], [説明]))[
  本のような形の物体に、たがいに垂直な3本の軸 $bold(e)_1$、$bold(e)_2$、$bold(e)_3$ を固定します。はじめは、この3本を、空間に固定した $x$、$y$、$z$ 軸にそろえておきます（図1）。ここから、空間に固定した軸のまわりに、物体を2回回します。$z$ 軸のまわりに $90 degree$ 回す行列 $R_z$ と、$x$ 軸のまわりに $90 degree$ 回す行列 $R_x$ は、点 $(x, y, z)$ を次のように移します（回す向きは、軸の向きに進む右ねじの向きです）。
  $ R_z : (x, y, z) -> (-y, x, z), quad R_x : (x, y, z) -> (x, -z, y) $

  #zu([1], fig-k06, [はじめの向き。物体の軸 $bold(e)_1$（橙）、$bold(e)_2$（緑）、$bold(e)_3$（青）は、空間の $x$、$y$、$z$ 軸（灰）とそろっている。$x$ 軸は手前を向く。])

  次のことは使ってかまいません。1点を止めたまま物体の向きを変える操作は、どう組み合わせても、ある1本の軸のまわりの1回の回転になります。角 $alpha$ の回転の行列のトレース（対角の成分の和）は、軸の向きによらず $1 + 2 cos alpha$ です。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　先に $z$ 軸、次に $x$ 軸のまわりに回します。3本の軸の向きがどう変わるかを、手もとの本などを動かしながら図に描き、全体の回転行列 $B = R_x R_z$ を書きなさい。],
    [(2)　$B$ を1回の回転とみたときの、軸の向きと回転の角を求めなさい。],
    [(3)　逆の順に回す $A = R_z R_x$ が $A = R_z B R_z^upright(T)$ と書けることを示しなさい。これを使って、$A$ の軸と角を、$A$ の成分を計算せずに求めなさい。回す順序を入れかえると、何が変わり、何が変わりませんか。],
    [(4)　$B$ を、オイラー角 $(phi, theta, psi)$ の回転行列 $R_z (phi) R_x (theta) R_z (psi)$ の形で表しなさい（$R_z (phi)$ は $z$ 軸のまわりの角 $phi$ の回転、$R_x (theta)$ は $x$ 軸のまわりの角 $theta$ の回転です）。],
  )
]
