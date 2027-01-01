#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：床 0 ℃・壁 断熱のときの熱の流れる線（y = 0 の断面）。4つの点の源の場を足し、流れの向きに小さく進めて描く
#let (sa, sb) = (1.0, 1.0)
#let flow(x, z) = {
  let (fx, fz) = (0.0, 0.0)
  for (px, pz, q) in ((sa, sb, 1), (-sa, sb, 1), (sa, -sb, -1), (-sa, -sb, -1)) {
    let (dx, dz) = (x - px, z - pz)
    let r3 = calc.pow(dx * dx + dz * dz, 1.5)
    fx += q * dx / r3
    fz += q * dz / r3
  }
  let n = calc.sqrt(fx * fx + fz * fz)
  (fx / n, fz / n)
}
#let trace(ang, W, H) = {
  let h = 0.04
  let (x, z) = (sa + 0.09 * calc.cos(ang), sb + 0.09 * calc.sin(ang))
  let pts = ((x, z),)
  for i in range(260) {
    let (ux, uz) = flow(x, z)
    let (vx, vz) = flow(x + ux * h / 2, z + uz * h / 2)
    x += vx * h
    z += vz * h
    if z < 0 { pts.push((x - vx * h * (z / (vz * h)), 0)); break }
    if x > W or z > H or x < 0 { break }
    pts.push((x, z))
  }
  pts
}
#let fig-flow = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let k = 1.25
  let W = 4.4
  let H = 2.75
  rect((0, 0), (W * k, H * k), fill: c.gray-l, stroke: none)
  // 出る向き。壁へまっすぐ向かって行き止まりになる向き（約 163°）の近くは、壁の線に重なるので描かない
  for q in (5, 25, 45, 65, 85, 105, 125, 145, 183, 203, 223, 243, 263, 283, 303, 323, 343) {
    let p = trace(q * 1deg, W, H)
    let q = p.map(t => (t.at(0) * k, t.at(1) * k))
    line(..q, stroke: 0.9pt + c.red)
    let m = calc.min(int(p.len() * 0.55), 34)
    if m > 1 { line(q.at(m - 1), q.at(m), stroke: 0.9pt + c.red, mark: (end: "stealth", fill: c.red, scale: 0.4)) }
  }
  line((0, -1.35 * k), (0, H * k), stroke: 1.8pt + c.orange)
  line((-1.35 * k, 0), (W * k, 0), stroke: 1.8pt + c.blue)
  circle((sa * k, sb * k), radius: 0.09, fill: c.red, stroke: none)
  content((W * k + 0.1, 0), anchor: "west", lab(size: 8pt, fill: c.blue)[床（0 ℃）])
  content((-0.1, H * k - 0.2), anchor: "east", lab(size: 8pt, fill: c.orange)[壁（断熱）])
  for (px, pz, tx, col) in ((-sa, sb, [$+Q$], c.red), (sa, -sb, [$-Q$], c.blue), (-sa, -sb, [$-Q$], c.blue)) {
    circle((px * k, pz * k), radius: 0.09, fill: white, stroke: 1pt + col)
    content((px * k + 0.16, pz * k), anchor: "west", lab(size: 8pt, fill: col, tx))
  }
  content((sa * k + 1.0, -sb * k), anchor: "west", lab(size: 8pt, fill: c.sub)[白い点は像（物質の外）])
})

#solution([7], level: "hyojun", title: [壁の性質が、像の符号と遠くの減り方を決める], display: [壁の性質が、\ 像の符号と遠くの減り方を決める], aim: [値が0の面と、傾きが0の面で、像の符号を使い分けること。像どうしの打ち消し方から、遠くでの減り方を読むこと。], fuda: "27-6, 18-7", back: [第6節の鏡像法で作るグリーン関数、第18巻第7節の多重極展開])[
  #plan[
    面について折り返した点に、同じ大きさの像を置きます。面の上の値を0にしたければ逆の符号、面を通る流れを0にしたければ同じ符号です。面が2枚あるので、像も折り返して、全部で4つの源にします。遠くでは、4つの源の展開を足し、消えずに残る最初の項を探します。
  ]
  #solve[
    #strong[(1)]　壁 $x = 0$ は断熱なので、熱源を壁で折り返した点 $(-a, 0, b)$ に、同じ符号の $+Q$ を置きます。床 $z = 0$ は 0 ℃ なので、床の上にある2つの源を床で折り返し、$(a, 0, -b)$ と $(-a, 0, -b)$ に逆の符号の $-Q$ を置きます。$u$ は、4つの源の温度の和です。3つの像はどれも物質の外にあるので、物質の中の方程式は変わりません。

    床の条件を確かめます。床の上の点から、$(a, 0, b)$ と $(a, 0, -b)$ までの距離は等しく、符号が逆なので、和は0です。$(-a, 0, b)$ と $(-a, 0, -b)$ の組も同じです。したがって、床の上で $u = 0$ です。

    壁の条件を確かめます。4つの源の並びは、$x$ を $-x$ に変えても（壁で折り返しても）、符号まで含めて同じです。だから $u$ は $x$ の偶関数で、$x = 0$ での傾き $partial u \/ partial x$ は0です。壁を通る熱は $-kappa partial u \/ partial x$ に比例するので、0です。

    熱の流れる線は、図2 のようになります。温度の下がる向きに、等温の面と垂直に流れるので、0 ℃ の床には垂直に入ります。断熱の壁には入れず、壁の近くでは壁にそって流れます。
    #kotae[$(-a, 0, b)$ に $+Q$、$(a, 0, -b)$ と $(-a, 0, -b)$ に $-Q$。流れる線は図2（床には垂直に入り、壁にはそって流れる）。]

    #zu([2], fig-flow, [床が 0 ℃、壁が断熱のときの、$y = 0$ の断面の中の熱の流れる線（$a = b$ の場合）。線の混みぐあいは、流れの強さをそのまま表したものではない。])

    #strong[(2)]　どの場合も、4つの源は $bold(d) = (plus.minus a, 0, plus.minus b)$ にあります。それぞれについて $bold(d) dot bold(r)$ は $plus.minus a x plus.minus b z$ です。$abs(bold(d))^2$ は、4つとも $a^2 + b^2$ で同じです。

    #strong[壁も床も断熱]では、像はすべて $+Q$ です。$1 \/ r$ の項が4つ足されて残ります。
    $ u approx (4 Q) / (4 pi kappa r) = Q / (pi kappa r) $

    #strong[壁は断熱、床は 0 ℃]では、$z = b$ の2つが $+Q$、$z = -b$ の2つが $-Q$ です。$1 \/ r$ の項は打ち消し合います。次の項で、符号をつけて $bold(d) dot bold(r)$ を足します。
    $ (a x + b z) + (-a x + b z) - (a x - b z) - (-a x - b z) = 4 b z $
    これに $Q \/ (4 pi kappa r^3)$ をかけます。
    $ u approx (Q b z) / (pi kappa r^3) $

    #strong[壁も床も 0 ℃]では、壁で折り返した $(-a, 0, b)$ が $-Q$、床で折り返した $(a, 0, -b)$ が $-Q$、2回折り返した $(-a, 0, -b)$ が $+Q$ です。$1 \/ r$ の項は打ち消し合い、$bold(d) dot bold(r)$ の和も消えます。
    $ (a x + b z) - (-a x + b z) - (a x - b z) + (-a x - b z) = 0 $
    残るのは、2乗の項です。$abs(bold(d))^2 r^2$ の項は4つとも同じなので消えます。$(bold(d) dot bold(r))^2$ の項は、$+Q$ の2つで $(a x + b z)^2$、$-Q$ の2つで $(a x - b z)^2$ です。
    $ 2 (a x + b z)^2 - 2 (a x - b z)^2 = 8 a b x z $
    これに $3 \/ (2 r^5)$ と $Q \/ (4 pi kappa)$ をかけます。
    $ u approx Q / (4 pi kappa) dot (3 times 8 a b x z) / (2 r^5) = (3 Q a b x z) / (pi kappa r^5) $
    #kotae[順に $Q \/ (pi kappa r)$、$Q b z \/ (pi kappa r^3)$、$3 Q a b x z \/ (pi kappa r^5)$。]

    #strong[(3)]　球面の四半分の面積は $4 pi r^2 \/ 4 = pi r^2$ です。外向きの熱の流れの密度は $-kappa partial u \/ partial r$ です。

    壁も床も断熱なら、$-kappa partial u \/ partial r = Q \/ (pi r^2)$ で、向きによりません。面積をかけると、ちょうど $Q$ です。

    壁が断熱、床が 0 ℃ なら、$z = r cos theta$（$theta$ は $z$ 軸からの角）と書くと $u = Q b cos theta \/ (pi kappa r^2)$ です。$r$ で微分して、次のようになります。
    $ -kappa (partial u) / (partial r) = (2 Q b cos theta) / (pi r^3) $
    四半分の球面では、$theta$ は0から $pi \/ 2$ まで、方位角の幅は $pi$ です。面積要素 $r^2 sin theta dif theta dif phi$ をかけて積分します。
    $ (2 Q b) / (pi r^3) dot r^2 dot pi integral_0^(pi \/ 2) cos theta sin theta dif theta = (2 Q b) / r dot 1 / 2 = (Q b) / r $
    $r$ が大きいほど小さく、$Q$ のごく一部です。壁は熱を通さないので、残りの $Q - Q b \/ r$ は、半径 $r$ より内側の床に吸いこまれています。

    断熱の面は熱を通さないので、面が増えても、出た熱はすべて遠くまで届きます。0 ℃ の面は熱を吸いこむので、遠くへ届く熱が減ります。像で見ると、0 ℃ の面は逆の符号の像を作ります。遠くからは源と像がほとんど重なって見え、打ち消し合います。面が1枚なら、打ち消し残りは $1 \/ r^2$ の大きさ、2枚なら、その打ち消し残りどうしがもう一度打ち消し合って $1 \/ r^3$ の大きさになります。
    #kotae[断熱と断熱は $Q$、断熱と 0 ℃ は $Q b \/ r$（残りは床へ）。\ 0 ℃ の面は熱を吸いこみ、逆の符号の像を作るので、1枚ごとに $1 \/ r$ ずつ速く小さくなる。]
  ]
  #verify(
    unit: [$Q \/ (kappa r)$ は、W を W/(m·K) と m の積で割って K です。ほかの2つには $b z \/ r^2$、$a b x z \/ r^4$ という単位のない因子がかかるだけなので、やはり K です。],
    limit: [熱源を床に近づけて $b -> 0$ とすると、床が 0 ℃ の2つの場合は $u -> 0$ です。出た熱が、すぐに床へ吸いこまれるからです。$a -> 0$ として壁に近づけると、3つのうち、壁が 0 ℃ の場合だけが0になります。],
    number: [$a = b$、$r = 10 a$、$y = 0$、$x = z$ の点で、4つの源の和をそのまま計算すると、床も壁も断熱のときを1として、断熱と 0 ℃ は 0.0718、0 ℃ と 0 ℃ は 0.0151 です。(2) の式では $1 : 0.0707 : 0.0150$ で、よく合っています。],
  )
  #pitfall[
    #slip([断熱の壁にも、逆の符号 $-Q$ の像を置く], [逆の符号の像が作るのは、値が0の面です。], [壁の上で $u = 0$ になり、$partial u \/ partial x$ は0になりません。熱が壁へ流れこむので、断熱と食いちがいます。])
    #slip([壁も床も 0 ℃ のとき、像を $(-a, 0, b)$ と $(a, 0, -b)$ の2つだけにする], [床の像が壁の条件を、壁の像が床の条件をくずします。2回折り返した $+Q$ が要ります。], [源の合計が $-Q$ なので、遠くで $u approx -Q \/ (4 pi kappa r)$ と負になります。熱を出しているのに、0 ℃ より冷たくなってしまいます。])
    #slip([(3) で、球面全体の面積 $4 pi r^2$ をかける], [物質があるのは、球面の四半分だけです。], [断熱と断熱で $4 Q$ となり、熱源が出した $Q$ より多くの熱が出ていくことになります。])
  ]
  #further[
    壁も床も 0 ℃ のとき、四半分の球面を通って出る熱は $6 Q a b \/ (pi r^2)$ です。温度を静電ポテンシャル、$Q \/ kappa$ を $q \/ epsilon_0$ と読みかえると、0 ℃ の面は接地した導体になります。断熱の面は、同じ符号の電荷が向かい合うときの、まん中の面に当たります。
  ]
]
