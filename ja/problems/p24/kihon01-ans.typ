#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：3つの水深での波の山（青）と進む向き（赤）。山は、境目の上で同じ間隔 s で並ぶ。
// 山の線は、高さ y が Δy ふえると横に −Δy/tanθ ずれる。角は sinθ = √3/2, √3/4, √3/10
#let k1-W = 8.4
#let k1-H = 1.25
#let k1-th = (60deg, calc.asin(calc.sqrt(3) / 4), calc.asin(calc.sqrt(3) / 10))
#let fig-k01b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let fills = (c.blue.lighten(62%), c.blue.lighten(78%), c.blue.lighten(90%))
  for (i, f) in fills.enumerate() { rect((0, i * k1-H), (k1-W, (i + 1) * k1-H), fill: f, stroke: none) }
  rect((0, 3 * k1-H), (k1-W, 3 * k1-H + 0.5), fill: c.orange-l, stroke: none)
  content((k1-W / 2, 3 * k1-H + 0.25), lab(size: 8pt)[砂浜])
  let s = 1.3
  // 山の線。帯ごとに、[0, W] で切って描く
  for j in range(-2, 18) {
    let x = j * s + 0.35
    for i in range(3) {
      let dx = -k1-H / calc.tan(k1-th.at(i))
      let (xa, xb) = (x, x + dx)
      let (ya, yb) = (i * k1-H, (i + 1) * k1-H)
      let at(X) = (X, ya + (X - xa) / dx * k1-H)
      if calc.min(xa, xb) < k1-W and calc.max(xa, xb) > 0 {
        let p = if xa > k1-W { at(k1-W) } else { (xa, ya) }
        let q = if xb < 0 { at(0) } else { (xb, yb) }
        line(p, q, stroke: (paint: c.blue, thickness: 0.8pt))
      }
      x = xb
    }
  }
  for i in (1, 2) { line((0, i * k1-H), (k1-W, i * k1-H), stroke: (paint: c.ink, thickness: 0.8pt)) }
  line((0, 3 * k1-H), (k1-W, 3 * k1-H), stroke: (paint: c.orange, thickness: 1.2pt))
  // 進む向き
  let p = (3.0, 0)
  for i in range(3) {
    let q = (p.at(0) + k1-H * calc.tan(k1-th.at(i)), p.at(1) + k1-H)
    arr(p, q, color: c.red, w: 1.2pt, s: 0.5)
    p = q
  }
  for (i, t) in ([10 m：$60 degree$], [2.5 m：約 $26 degree$], [0.40 m：約 $10 degree$]).enumerate() {
    content((k1-W + 0.12, (i + 0.5) * k1-H), anchor: "west", lab(size: 8pt, t))
  }
})

#solution([1], level: "kihon", title: [曲がり方を決めるのは、波の速さ], aim: [境目の上で山がそろうことを、波の速さで書き直し、光でない波の曲がり方と全反射を決めること。], fuda: "24-1, 24-3", back: [第1節のスネルの法則と山の間隔、第3節の臨界角])[
  #plan[境目の上に並ぶ山の間隔は、波長と角で決まります。両側でこの間隔が等しいと置き、波長を、速さを振動数で割ったものに書き直すのが (1) です。(2) と (3) は、できた式に速さの比を入れるだけで進めます。全反射は、$sin theta_2$ が1をこえて、進む向きがなくなるときに起こります。]
  #solve[
    #strong[(1)]　波の山の面は、進む向きに垂直です。進む向きが法線と角 $theta$ をなすとき、山の面は境目と角 $theta$ をなします。となりあう山の面の間隔は波長 $lambda$ なので、境目の上では、山が $lambda \/ sin theta$ の間隔で並びます。両側の山が同じ点に並ぶので、この間隔は等しく
    $ lambda_1 / (sin theta_1) = lambda_2 / (sin theta_2) $
    です。波は1周期で1波長だけ進むので、振動数を $f$ とすると、波長は $lambda = v \/ f$ です。$f$ は両側で同じなので、$lambda_1 = v_1 \/ f$、$lambda_2 = v_2 \/ f$ を入れて両辺に $f$ をかけると
    $ v_1 / (sin theta_1) = v_2 / (sin theta_2), quad "つまり" quad (sin theta_1) / v_1 = (sin theta_2) / v_2 $
    となります。光では $v_1 = c \/ n_1$、$v_2 = c \/ n_2$ なので、$1 \/ v_1 = n_1 \/ c$、$1 \/ v_2 = n_2 \/ c$ を入れて両辺に $c$ をかけると、スネルの法則 $n_1 sin theta_1 = n_2 sin theta_2$ になります。
    #kotae[境目の上の山の間隔 $v \/ (f sin theta)$ が両側で等しいので、$sin theta_1 \/ v_1 = sin theta_2 \/ v_2$。光では $n_1 sin theta_1 = n_2 sin theta_2$。]

    #strong[(2)]　速さは $sqrt(h)$ に比例します。水深 10 m のところの速さを $v_1$ とすると、2.5 m と 0.40 m のところでは
    $ v_2 / v_1 = sqrt(2.5 / 10) = 1 / 2, quad v_3 / v_1 = sqrt(0.40 / 10) = sqrt(0.04) = 1 / 5 $
    です。段を1つこえるたびに $sin theta \/ v$ は変わらないので、どこでも、水深 10 m のところの値 $sin 60 degree \/ v_1$ に等しくなります。
    $ sin theta_2 = v_2 / v_1 sin 60 degree = 1 / 2 times sqrt(3) / 2 = sqrt(3) / 4 approx 0.43 $
    $ sin theta_3 = v_3 / v_1 sin 60 degree = 1 / 5 times sqrt(3) / 2 = sqrt(3) / 10 approx 0.17 $
    表から、角は約 $26 degree$ と約 $10 degree$ です（図2）。

    水が浅いほど波は遅く、$sin theta$ は速さに比例して小さくなります。そのため、岸に近づくほど、進む向きは岸に垂直な向きに近づきます。波の山は進む向きに垂直なので、山は岸に平行な向きに近づきます。
    #kotae[2.5 m：$sin theta = sqrt(3) \/ 4 approx 0.43$、約 $26 degree$。0.40 m：$sin theta = sqrt(3) \/ 10 approx 0.17$、約 $10 degree$。\ 浅いほど遅いので進む向きが岸に垂直に近づき、山は岸に平行に近づく。]

    #zu([2], fig-k01b, [3つの水深での波の山（青）と進む向き（赤）。山は、どちらの段の上でもつながっている。浅いところほど山の間隔がつまり、山は岸に平行に近づく。])

    #strong[(3)]　空気の側を1、水の側を2とします。(1) の式から
    $ sin theta_2 = v_2 / v_1 sin theta_1 = 1500 / 340 sin theta_1 $
    です。右辺が1をこえると、水の中を進む向き $theta_2$ がなくなり、音はすべてはね返ります。その境は、右辺が1になる $sin theta_1 = 340 \/ 1500 approx 0.227$ のときで、表から約 $13 degree$ です。

    $sin theta_2$ が $sin theta_1$ より大きくなるのは、$v_2 > v_1$ のとき、つまり、遅い場所から速い場所へ入るときです。全反射は、この向きでだけ起こります。光は水の中のほうが遅いので（速さ $c \/ 1.33$）、遅い水から速い空気へ向かうときに起こります。音は水の中のほうが速いので、空気から水へ向かうときに起こります。
    #kotae[入射角が約 $13 degree$（$sin theta_1 = 340 \/ 1500 approx 0.227$）より大きいとき。\ 全反射は遅い場所から速い場所へ向かうときに起こり、音は光と逆に、水の中のほうが速いから。]
  ]
  #verify(
    limit: [$h$ がどこも同じなら $v_2 = v_1$ で、$theta_2 = theta_1$ となり、波は曲がりません。$theta_1 = 0$ なら $theta_2 = 0$ で、岸にまっすぐ向かう波は、まっすぐ進みます。],
    number: [周期 20 s の波の、岸にそった山の間隔を比べます（$g = 9.8 space "m/s"^2$）。水深 10 m では、速さは $sqrt(98) approx 9.9$~m/s、波長は約 198 m で、間隔は $198 \/ 0.866 approx 229$~m です。2.5 m では $99 \/ 0.433$、0.40 m では $39.6 \/ 0.173$ で、どちらも約 229 m になり、そろっています。波長は水深の20倍近くか、それより長いので、$sqrt(g h)$ も使えます。],
  )
  #pitfall[
    #slip([速さの比を逆にして、$sin theta_2 = (v_1 \/ v_2) sin theta_1$ とする], [屈折率は速さの逆数に比例します。スネルの法則の $n$ を、そのまま $v$ に置きかえることはできません。], [(2) で $sin theta_2 = 2 times sqrt(3) \/ 2 approx 1.7$ となり、1をこえます。])
    #slip([角そのものが速さに比例するとして、$60 degree$ の $1 \/ 2$ と $1 \/ 5$ から $30 degree$ と $12 degree$ とする], [比例するのは、角ではなく $sin theta$ です。], [$sin 30 degree = 0.50$ は、山の間隔がそろう値 $0.43$ と合いません。])
    #slip([音も光と同じで、水から空気へ向かうときに全反射するとする], [全反射の向きを決めるのは、水か空気かではなく、どちらが速いかです。], [水から空気へ向かう音で境の角を求めると、$sin theta_1 = 1500 \/ 340 approx 4.4$ となり、そのような角はありません。])
  ]
  #further[最後の向きは $sin theta = (v \/ v_1) sin 60 degree$ で、途中の水深にはよりません。段の数を増やして階段を細かくしても、0.40 m のところでは同じ約 $10 degree$ です。底がなだらかに浅くなる海でも、岸に平行に浅くなり、1波長のあいだの変化がわずかなら、同じ式が使えます。]
]
