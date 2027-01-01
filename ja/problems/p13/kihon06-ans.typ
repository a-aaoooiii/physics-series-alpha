#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：はじめ → z 軸のまわりに 90° → x 軸のまわりに 90°。物体の軸の行き先と、まとめた回転の軸 (1,-1,1)（紫）
#let P3(v) = (v.at(1) - 0.5 * v.at(0), v.at(2) - 0.3 * v.at(0))
#let fig-k06b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.35
  // o：中心、E：物体の軸の向き (e1, e2, e3)
  let draw-body(o, E, axis: false) = {
    let Q(v) = { let p = P3(v); (o.at(0) + s * p.at(0), o.at(1) + s * p.at(1)) }
    let comb(i, j, k) = {
      let h = (0.55 * i, 0.38 * j, 0.13 * k)
      range(3).map(n => h.at(0) * E.at(0).at(n) + h.at(1) * E.at(1).at(n) + h.at(2) * E.at(2).at(n))
    }
    // 空間の軸
    for (a, nm) in (((1.9, 0, 0), [$x$]), ((0, 1.1, 0), [$y$]), ((0, 0, 1.1), [$z$])) {
      line(o, Q(a), stroke: (paint: c.line, thickness: 0.6pt), mark: (end: "stealth", fill: c.line, scale: 0.35))
      content(Q(a.map(q => q * 1.14)), lab(size: 8pt, fill: c.sub, nm))
    }
    let cols = (c.orange, c.green, c.blue)
    let nms = ([$bold(e)_1$], [$bold(e)_2$], [$bold(e)_3$])
    let vis(v) = v.at(0) + 0.5 * v.at(1) + 0.3 * v.at(2) > 0
    let half = (0.55, 0.38, 0.13)
    let axarr(i) = {
      let v = E.at(i)
      let a = v.map(q => q * half.at(i))
      let b = v.map(q => q * if calc.abs(v.at(0)) > 0.5 { 1.45 } else { 0.95 })
      arr(Q(a), Q(b), color: cols.at(i), w: 1.2pt, s: 0.5)
      // 文字は矢印の先の少し外。x の向き（手前）は左下、y は右、z は上に置く
      let q = Q(b)
      let (dx, dy, an) = if calc.abs(v.at(0)) > 0.5 { if v.at(0) > 0 { (0.08, -0.02, "north-west") } else { (0.06, 0.02, "south-west") } } else if calc.abs(v.at(1)) > 0.5 { (0, 0.1, "south") } else { (0.1, -0.12, "west") }
      content((q.at(0) + dx, q.at(1) + dy), anchor: an, lab(size: 8pt, fill: cols.at(i), nms.at(i)))
    }
    for i in range(3) { if not vis(E.at(i)) { axarr(i) } }
    // 見える面だけを塗る
    let faces = ()
    for (ax, sg) in ((0, 1), (0, -1), (1, 1), (1, -1), (2, 1), (2, -1)) {
      let nrm = E.at(ax).map(q => q * sg)
      if vis(nrm) {
        let sq = ((-1, -1), (1, -1), (1, 1), (-1, 1))
        let pts = sq.map(((u, w)) => {
          let t = (0, 0, 0)
          let ids = range(3).filter(n => n != ax)
          let m = range(3).map(n => if n == ax { sg } else if n == ids.at(0) { u } else { w })
          Q(comb(..m))
        })
        faces.push(pts)
      }
    }
    for f in faces { line(..f, close: true, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.6pt)) }
    for i in range(3) { if vis(E.at(i)) { axarr(i) } }
  }
  let ex = (1, 0, 0)
  let ey = (0, 1, 0)
  let ez = (0, 0, 1)
  let nx(v) = v.map(q => -q)
  draw-body((0, 0), (ex, ey, ez))
  draw-body((4.6, 0), (ey, nx(ex), ez))
  draw-body((9.2, 0), (ez, nx(ex), nx(ey)))
  for (x, t) in ((1.75, [$z$ 軸で $90 degree$]), (6.35, [$x$ 軸で $90 degree$])) {
    arr((x, 1.15), (x + 1.1, 1.15), color: c.ink, w: 0.8pt, s: 0.45)
    content((x + 0.55, 1.25), anchor: "south", lab(size: 8pt, t))
  }
  for (x, t) in ((0, [はじめ]), (4.6, [$R_z$ のあと]), (9.2, [$R_x R_z = B$ のあと])) {
    content((x, -1.5), lab(size: 8.5pt, t))
  }
})

#solution([6], level: "kihon", title: [2つの $90 degree$ 回転は、1つの回転にまとまる], aim: [続けて行った回転を1つの回転とみて軸と角を読み、順序を入れかえたときに変わるものと変わらないものを分けること。], fuda: "13-6", back: [第6節の、物体の軸を列に並べた回転行列と、オイラー角の定義])[
  #plan[回転行列の列は、物体の3本の軸の行き先です。(1) では、3本を1本ずつ追って、列に並べます。

  回転の軸の上の点は動かないので、軸の向きは $B bold(n) = bold(n)$ を満たします（固有値1の固有ベクトル）。角は、トレースから求めます。(3) は、$R_z^upright(T) R_z$ が単位行列であることを使って、$A$ の中に $B$ を作ります。]
  #solve[
    #strong[(1)]　$R_z$ の規則 $(x, y, z) -> (-y, x, z)$、$R_x$ の規則 $(x, y, z) -> (x, -z, y)$ を、この順に使います（図2）。
    $ bold(e)_1 : & (1, 0, 0) -> (0, 1, 0) -> (0, 0, 1) \
      bold(e)_2 : & (0, 1, 0) -> (-1, 0, 0) -> (-1, 0, 0) \
      bold(e)_3 : & (0, 0, 1) -> (0, 0, 1) -> (0, -1, 0) $
    最後の3つの向きを、順に列に並べると、$B$ は次の行列です。
    $ B = mat(0, -1, 0; 0, 0, -1; 1, 0, 0) $
    #kotae[$bold(e)_1$ は $z$ の向き、$bold(e)_2$ は $-x$ の向き、$bold(e)_3$ は $-y$ の向き。$B$ の列は、順に $(0, 0, 1)$、$(-1, 0, 0)$、$(0, -1, 0)$。]

    #zu([2], fig-k06b, [物体の軸の行き先。左から、はじめ、$z$ 軸のまわりに $90 degree$ 回したあと、続けて $x$ 軸のまわりに $90 degree$ 回したあと。])

    #strong[(2)]　$bold(n) = (n_1, n_2, n_3)$ とすると、$B bold(n) = (-n_2, -n_3, n_1)$ です。これが $bold(n)$ に等しいので
    $ -n_2 = n_1, quad -n_3 = n_2, quad n_1 = n_3 $
    で、$n_1 = 1$ とすると $bold(n) = (1, -1, 1)$ です。

    角は、$B$ の対角の成分がすべて0なので、$1 + 2 cos alpha = 0$ から $cos alpha = -1 \/ 2$ です。$alpha = 120 degree$ か $-120 degree$ なので、向きを1本のベクトルで確かめます。$bold(v) = (0, 0, 1)$ は $B bold(v) = (0, -1, 0)$ に移り
    $ bold(v) times B bold(v) = (0, 0, 1) times (0, -1, 0) = (1, 0, 0) $
    です。右ねじの向きに $180 degree$ より小さい角だけ回したとき、この外積と軸の向きの内積は正です。$bold(n) dot (1, 0, 0) = 1 > 0$ なので、$bold(n)$ の向きに進む右ねじの向きに $120 degree$ です。
    #kotae[軸は $(1, -1, 1)$ の向き、角は $120 degree$（その向きに進む右ねじの向き）。]

    #strong[(3)]　$B = R_x R_z$ を右辺に入れます。回転行列は直交行列なので、$R_z R_z^upright(T)$ は単位行列です。
    $ R_z B R_z^upright(T) = R_z (R_x R_z) R_z^upright(T) = R_z R_x (R_z R_z^upright(T)) = R_z R_x = A $

    $R_z^upright(T)$ は $R_z$ の逆向きの回転なので、この式は「$R_z$ と逆向きに回し、$B$ を行い、また $R_z$ で回す」と読めます。$B$ の軸 $bold(n)$ を $R_z$ で回したベクトル $R_z bold(n)$ は、$A$ をかけても
    $ A (R_z bold(n)) = R_z B R_z^upright(T) R_z bold(n) = R_z B bold(n) = R_z bold(n) $
    となって動きません。したがって、$A$ の軸は $R_z bold(n)$ で、$R_z$ の規則に $(1, -1, 1)$ を入れると $(1, 1, 1)$ です。

    回る角は、軸の向きを変えて同じ回転をしているだけなので、同じ $120 degree$ です。回す向きも、軸と物体をいっしょに $R_z$ で回して見ているだけなので、$(1, 1, 1)$ の向きに進む右ねじの向きのままです。
    #kotae[$A$ の軸は $(1, 1, 1)$ の向き、角は同じ $120 degree$。\ 順序を入れかえると、回転の軸の向きは変わるが、回転の角は変わらない。]

    #strong[(4)]　$B = R_x R_z$ は、はじめに $z$ 軸のまわりに $90 degree$、次に $x$ 軸のまわりに $90 degree$ 回し、最後の $z$ 軸のまわりの回転はしない、という順です。オイラー角の行列 $R_z (phi) R_x (theta) R_z (psi)$ では、右にある $R_z (psi)$ がはじめの回転なので、$psi = 90 degree$、$theta = 90 degree$、$phi = 0$ です。

    $theta = 90 degree$ は、物体の軸 $bold(e)_3$ が $z$ 軸から $90 degree$ 傾いて水平になっていることと合います。
    #kotae[$(phi, theta, psi) = (0, 90 degree, 90 degree)$。]
  ]
  #verify(
    number: [$B$ を3回続けると、$(1, 0, 0)$ は $(0, 0, 1)$、$(0, -1, 0)$ を通って $(1, 0, 0)$ にもどります。$120 degree times 3 = 360 degree$ なので、3回でもとにもどるはずで、合っています。],
    other: [$A$ を直接計算して確かめます。$R_x$ のあとに $R_z$ を使うと、$bold(e)_1 -> (0, 1, 0)$、$bold(e)_2 -> (0, 0, 1)$、$bold(e)_3 -> (1, 0, 0)$ です。3本の軸が $x -> y -> z -> x$ と順に入れかわるので、$(1, 1, 1)$ は動かず、対角の成分はすべて0で、(3) と一致します。],
  )
  #pitfall[
    - $B = R_z R_x$ と、先に行う回転を左に書く→行列はベクトルに右から順にかかるので、先に行う回転を右に書きます。→この誤りで得られるのは (3) の $A$ で、軸が $(1, 1, 1)$ になります。角は同じ $120 degree$ なので、角だけを見ていると気づけません。$bold(e)_1$ の行き先を図で確かめると気づけます。
    - 2つの $90 degree$ を足して、「$180 degree$ の回転」と答える→角を足せるのは、同じ軸のまわりの回転だけです。→$180 degree$ なら2回でもとにもどるはずですが、$B$ を2回続けると $bold(e)_1$ は $(0, -1, 0)$ を向き、もどりません。
  ]
  #further[(3) の計算では、$90 degree$ という角を使っていません。どんな2つの回転 $R$、$S$ でも $S R = S (R S) S^upright(T)$ なので、続ける順序を入れかえても、まとめた回転の角はいつも同じで、変わるのは軸の向きだけです。]
]
