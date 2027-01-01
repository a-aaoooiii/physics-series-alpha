#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

#let P3(v, s: 1.0) = (s * (v.at(1) - 0.5 * v.at(0)), s * (v.at(2) - 0.3 * v.at(0)))

// 図2：3回の 90° 回転のたびの、物体の3本の軸。e1 橙（太い破線）、e2 緑（点線）、e3 青（実線）
#let fig-frames = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let S = 1.05
  let Q(v) = P3(v, s: S)
  let frame(ox, nm, e1, e2, e3) = group({
    translate((ox, 0))
    for (a, n) in (((1, 0, 0), [$x$]), ((0, 1, 0), [$y$]), ((0, 0, 1), [$z$])) {
      line(Q((0, 0, 0)), Q(a.map(t => t * 1.25)), stroke: (paint: c.line, thickness: 0.5pt))
      content(Q(a.map(t => t * (if a.at(0) == 1 { 1.55 } else { 1.42 }))), lab(size: 8pt, fill: c.sub, n))
    }
    for (e, col, l, d) in ((e1, c.orange, [$bold(e)_1$], "dashed"), (e2, c.green, [$bold(e)_2$], "dotted"), (e3, c.blue, [$bold(e)_3$], "solid")) {
      let p = Q(e)
      line(Q((0, 0, 0)), p, stroke: (paint: col, thickness: 1.3pt, dash: d), mark: (end: "stealth", fill: col, scale: 0.5))
      // 文字は矢印の横に置く
      let (dx, dy) = if e.at(2) != 0 { (0.24, 0.0) } else if e.at(1) != 0 { (0.0, -0.2) } else if e.at(0) > 0 { (-0.12, 0.22) } else { (0.24, 0.16) }
      content((p.at(0) * 0.85 + dx, p.at(1) * 0.85 + dy), lab(size: 8pt, fill: col, l))
    }
    content((0.1, -1.35), anchor: "north", lab(size: 8.5pt, nm))
  })
  let st(x, l) = {
    arr((x, 0.35), (x + 0.55, 0.35), color: c.ink, w: 0.6pt)
    content((x + 0.27, 0.45), anchor: "south", lab(size: 8pt, l))
  }
  frame(0, [はじめ], (1, 0, 0), (0, 1, 0), (0, 0, 1))
  st(1.65, [①])
  frame(3.2, [① のあと], (0, 0, -1), (0, 1, 0), (1, 0, 0))
  st(4.85, [②])
  frame(6.7, [② のあと], (0, 0, -1), (-1, 0, 0), (0, 1, 0))
  st(8.35, [③])
  frame(10.0, [③ のあと], (0, 1, 0), (-1, 0, 0), (0, 0, 1))
})

#solution([5], level: "hyojun", title: [ひねらずに1周しても、向きは元にもどらない], aim: [角速度の成分 $omega_3$ を条件として使い、軸の先がたどる道の形だけで物体の向きのずれが決まると知ること。それを、地球の上の振り子に使うこと。], fuda: "13-6, 7-8", back: [第6節のオイラー角と角速度の成分、第7巻第8節のフーコーの振り子])[
  #plan[
    (1) は、3本の軸の行き先を1回ずつ追います。(2) では、$omega_3 = 0$ から $psi$ の変わる分が決まります。物体の向きは $R = R_z (phi) R_x (theta) R_z (psi)$ なので、1周の前後の $R$ を比べれば、違いが読めます。

    (4) は、地球の自転を、鉛直な軸 $bold(e)_3$ が $z$ 軸のまわりを1周する動きと見ます。(2) の $dot(psi)$ が、そのまま振動面の回る速さになります。
  ]
  #solve[
    #strong[(1)]　回転の軸が $bold(e)_3$ に垂直なら、角速度の $bold(e)_3$ の向きの成分は0で、ひねらない動きです。
    - ① のあいだ、$bold(e)_3$ は $z$ 軸から $x$ 軸へ、$x z$ 面の中を動きます。回転の軸 $y$ は、この面に垂直です。
    - ② のあいだ、$bold(e)_3$ は $x$ 軸から $y$ 軸へ、$x y$ 面の中を動きます。回転の軸 $z$ は、この面に垂直です。
    - ③ のあいだ、$bold(e)_3$ は $y$ 軸から $z$ 軸へ、$y z$ 面の中を動きます。回転の軸 $x$ は、この面に垂直です。

    次に、軸の行き先を追います。右ねじの向きに $90 degree$ 回すと、$y$ 軸のまわりでは $z -> x$、$x -> -z$、$z$ 軸のまわりでは $x -> y$、$y -> -x$、$x$ 軸のまわりでは $y -> z$、$z -> -y$ と移ります。回転の軸の向きの矢印は動きません。
    $ bold(e)_1 : & quad x -> -z -> -z -> y \
      bold(e)_2 : & quad y -> y -> -x -> -x \
      bold(e)_3 : & quad z -> x -> y -> z $
    図にすると、図2のとおりです。$bold(e)_3$ は元の $z$ 軸にもどりましたが、$bold(e)_1$ は $x$ から $y$ へ、$bold(e)_2$ は $y$ から $-x$ へ移っています。
    #kotae[$bold(e)_3$ は元の向きにもどるが、物体は、はじめの向きから $bold(e)_3$ のまわりに $90 degree$（右ねじの向き）回っている。]

    #zu([2], fig-frames, [3回の回転のたびの、物体の軸 $bold(e)_1$（橙の破線）、$bold(e)_2$（緑の点線）、$bold(e)_3$（青の実線）。最後に $bold(e)_3$ は $z$ 軸にもどるが、$bold(e)_1$ と $bold(e)_2$ は $90 degree$ 回っている。])

    #strong[(2)]　$theta = theta_0$ が一定で $omega_3 = 0$ なので、$dot(psi) = -dot(phi) cos theta_0$ です。両辺を1周にわたって積分すると、$phi$ が $2 pi$ 増えるあいだに、$psi$ は
    $ Delta psi = -2 pi cos theta_0 $
    だけ変わります。はじめの $psi$ を $psi_0$ とすると、1周のあとの回転行列は
    $ R_z (2 pi) R_x (theta_0) R_z (psi_0 + Delta psi) = R_x (theta_0) R_z (psi_0) R_z (Delta psi) $
    です。$R_z (2 pi)$ は何も回さないのと同じで、$z$ 軸のまわりの回転どうしは、角を足せばよいからです。

    はじめの回転行列 $R_0 = R_x (theta_0) R_z (psi_0)$ を使うと、右辺は $R_0 R_z (Delta psi) = [R_0 R_z (Delta psi) R_0^upright(T)] R_0$ と書けます。かっこの中は、$R_0$ が $z$ 軸を移す先、つまり $bold(e)_3$ のまわりの $Delta psi$ の回転です。物体は、はじめの向きから、$bold(e)_3$ のまわりに $-2 pi cos theta_0$ だけ回っています。

    向きだけを比べるとき、1回転 $2 pi$ の違いは区別できません。そこで $2 pi$ を足して、$2 pi (1 - cos theta_0)$ 回った、と言っても同じです。
    #kotae[$bold(e)_3$ のまわりに $-2 pi cos theta_0$。向きとしては、$2 pi (1 - cos theta_0)$ 回ったのと同じ。]

    #strong[(3)]　$bold(e)_3$ の囲む円錐は、$z$ 軸からの角 $theta$ が0から $theta_0$ までの向きの集まりです。半径 $r$ の球面の上で、$theta$ から $theta + upright(d) theta$ までの帯は、長さ $2 pi r sin theta$、幅 $r dif theta$ なので、面積の和は
    $ S = integral_0^(theta_0) 2 pi r sin theta dot r dif theta = 2 pi r^2 (1 - cos theta_0) $
    です。$r^2$ で割った立体角は $2 pi (1 - cos theta_0)$ で、(2) の角と等しくなります。

    $theta_0 = 60 degree$ では $cos theta_0 = 1 \/ 2$ なので、回った角は $pi$、つまり $180 degree$ です。

    (1) の棒の先は、3つの座標面にはさまれた、球面の8分の1をかこみます。その立体角は $4 pi \/ 8 = pi \/ 2$ で、(1) で見つけた $90 degree$ と同じです。道の形が円でなくても、回った角はかこんだ立体角に等しくなっています。
    #kotae[立体角は $2 pi (1 - cos theta_0)$ で、(2) と等しい。$theta_0 = 60 degree$ なら $180 degree$（半回転）。\ (1) も、球面の8分の1の立体角 $pi \/ 2$ と一致する。]

    #strong[(4)]　地面に固定した軸の組と、振動面に固定した軸の組は、どちらも $bold(e)_3$ が鉛直上向きで、同じ $phi$ と $theta_0$ をもちます。違うのは $psi$ だけです。
    - 地面：地球といっしょに回るので、$psi$ は一定です。
    - 振動面：ひねらずに運ばれるので、$omega_3 = Omega cos theta_0 + dot(psi) = 0$ です。
    $theta_0 = 90 degree - lambda$ なので $cos theta_0 = sin lambda$ で、振動面では
    $ dot(psi) = -Omega sin lambda $
    です。$psi$ は $bold(e)_3$、つまり鉛直上向きのまわりに、右ねじの向き（上から見て反時計回り）を正にとった角です。負なので、北半球では、地面から見た振動面は、上から見て時計回りに、角速度 $Omega sin lambda$ で回ります。

    これは、フーコーの振り子でコリオリ力から導いた結果と同じです。ここでは、力の計算をせずに、鉛直な向きが空間の中でたどる道の形だけから出ました。
    #kotae[上から見て時計回りに、角速度 $Omega sin lambda$ で回る（南半球では $sin lambda < 0$ なので反時計回り）。]
  ]
  #verify(
    unit: [立体角は、面積を半径の2乗で割った単位のない数で、角（rad）と比べられます。$Omega sin lambda$ は rad/s です。],
    limit: [$theta_0 -> 0$ とすると、$bold(e)_3$ はほとんど動かず、回った角 $2 pi (1 - cos theta_0)$ も0に近づきます。$theta_0 = 90 degree$ では $Delta psi = 0$ です。$bold(e)_3$ は水平な面の中を回り、回転の軸 $z$ はいつも $bold(e)_3$ に垂直なので、ひねらずに回すだけで元の向きにもどります。],
    number: [北緯 $30 degree$ では $sin lambda = 1 \/ 2$ なので、地球が1回転するあいだに、振動面は地面に対して時計回りに半回転します。$theta_0 = 60 degree$ の (3) の答え $180 degree$ と合います。],
  )
  #pitfall[
    #slip([(1) で、2回目からの回転を、物体といっしょに動いた軸のまわりに行う], [問題文の回転の軸は、空間に固定した $x$、$y$、$z$ 軸です。], [物体の軸のまわりに $bold(e)_2$、$bold(e)_3$、$bold(e)_1$ の順で回すと、$bold(e)_3$ は最後に $-z$ を向き、棒が真下を指します。しかも2回目は $bold(e)_3$ のまわりの回転で、ひねる動きそのものです。])
    #slip([「ひねらない」を $dot(psi) = 0$ と読む], [$psi$ は節線から測った角で、節線も $dot(phi)$ で回ります。自分の軸のまわりの角速度は $omega_3 = dot(phi) cos theta + dot(psi)$ です。], [$dot(psi) = 0$ なら、どんな $theta_0$ でも1周で元の向きにもどります。(4) では、振動面が地面に対して回らないことになり、フーコーの振り子の実験と合いません。])
  ]
  #further[
    1周して元の場所にもどったのに、たどった道のかこむ立体角だけ向きがずれる、という形の話は、量子力学にも現れます。ゆっくり変わる条件のもとで1周した状態に、道の形だけで決まる位相のずれが残ることを、第43巻第11節「断熱近似」で扱います。
  ]
]
