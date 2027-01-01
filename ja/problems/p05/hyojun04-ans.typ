#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：3つの時刻の位置ベクトル（糸）と、O のまわりの角運動量 L。θ = 40° の縮尺。L は (cosθ cosωt, cosθ sinωt, sinθ) の向き
#let fig-L3 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let P3(x, y, z) = (x + 0.34 * y, z + 0.3 * y)
  let l = 2.7
  let L = 2.5
  let th = 40deg
  let r = l * calc.sin(th)
  let h = -l * calc.cos(th)
  let a1 = L * calc.cos(th)
  let hz = L * calc.sin(th)
  line((0, h - 0.35), (0, hz + 0.75), stroke: (paint: c.sub, thickness: 0.6pt), mark: (end: "stealth", fill: c.sub, scale: 0.45))
  content((0, hz + 0.8), anchor: "south", lab(size: 8pt, fill: c.sub)[$z$])
  // おもりの円と、矢印の先がえがく円
  curve(a => P3(r * calc.cos(a), r * calc.sin(a), h), 0deg, 360deg, stroke: (paint: c.green, thickness: 0.8pt, dash: "dashed"))
  curve(a => P3(a1 * calc.cos(a), a1 * calc.sin(a), hz), 0deg, 360deg, stroke: (paint: c.red, thickness: 0.7pt, dash: "dashed"))
  for (k, tx, an, d) in ((0, [$t = 0$], "west", (0.15, 0.0)), (1, [$1 \/ 4$ 周], "south-west", (0.06, 0.08)), (2, [$1 \/ 2$ 周], "east", (-0.15, 0.0))) {
    let a = 90deg * k
    let B = P3(r * calc.cos(a), r * calc.sin(a), h)
    let T = P3(a1 * calc.cos(a), a1 * calc.sin(a), hz)
    line((0, 0), B, stroke: (paint: c.blue, thickness: 0.9pt))
    circle(B, radius: 0.11, fill: c.orange, stroke: none)
    arr((0, 0), T, color: c.red, w: 1.3pt)
    content((T.at(0) + d.at(0), T.at(1) + d.at(1)), anchor: an, lab(fill: c.red)[$bold(L)$（#tx）])
  }
  // t = 0 のおもりのところで、直角の印
  let u1 = (calc.sin(th) * 0.22, -calc.cos(th) * 0.22)
  let u2 = (calc.cos(th) * 0.22, calc.sin(th) * 0.22)
  line(u1, (u1.at(0) + u2.at(0), u1.at(1) + u2.at(1)), u2, stroke: (paint: c.ink, thickness: 0.6pt))
  content((r + 0.18, h), anchor: "west", lab(size: 8pt, fill: c.orange)[$t = 0$ のおもり])
  circle((0, 0), radius: 0.055, fill: c.ink, stroke: none)
  content((-0.2, -0.02), anchor: "east", lab[O])
})

#solution([4], level: "hyojun", title: [円をえがくおもり：角運動量の矢印は回る], aim: [角運動量を、大きさだけでなく向きをもつベクトルとして追うこと。トルクの式を、確かめるためではなく、知らない量を求めるために使うこと。], fuda: "5-4, 5-5", back: [第4節の角運動量とトルク（$dif bold(L) \/ upright(d) t = bold(N)$）、第5節の角運動量保存則の条件、第4巻第4節の等速円運動])[
  #plan[
    位置と速度を成分で書けば、角運動量は外積の計算で求まります。あとは、$bold(L)$ を時刻で微分したものと、トルクを、成分ごとに等しいとおきます。

    O のまわりで考えるのは、張力を消すためです。張力は糸に沿って O に向かうので、O のまわりのトルクは0です。残る重力のトルクだけで、$omega$ が決まります。
  ]
  #solve[
    #strong[(1)]　円の半径は $ell sin theta$、円の高さは O より $ell cos theta$ だけ低いところです。時刻0に $x > 0$ の側にあり、上から見て反時計回りに回るので、位置は
    $ bold(r) = (ell sin theta cos omega t, quad ell sin theta sin omega t, quad -ell cos theta) $
    です。成分ごとに時刻で微分して、速度を求めます。
    $ bold(v) = (-ell omega sin theta sin omega t, quad ell omega sin theta cos omega t, quad 0) $

    外積 $bold(r) times bold(v)$ を成分ごとに計算します。$v_z = 0$ なので、項が1つずつ消えます。
    $ (bold(r) times bold(v))_x &= r_y v_z - r_z v_y = ell^2 omega sin theta cos theta cos omega t \
      (bold(r) times bold(v))_y &= r_z v_x - r_x v_z = ell^2 omega sin theta cos theta sin omega t \
      (bold(r) times bold(v))_z &= r_x v_y - r_y v_x = ell^2 omega sin^2 theta (cos^2 omega t + sin^2 omega t) = ell^2 omega sin^2 theta $
    $m$ をかけ、共通の $ell^2 omega sin theta$ をくくり出します。
    $ bold(L) = m ell^2 omega sin theta (cos theta cos omega t, quad cos theta sin omega t, quad sin theta) $
    #kotae[$bold(L) = m ell^2 omega sin theta (cos theta cos omega t, cos theta sin omega t, sin theta)$。位置と速度は上の2つの式。]

    #strong[(2)]　糸の向きは $bold(r)$ の向きなので、内積を調べます。
    $ bold(L) dot bold(r) = m ell^3 omega sin theta (sin theta cos theta (cos^2 omega t + sin^2 omega t) - sin theta cos theta) = 0 $
    したがって、$bold(L)$ はいつも糸に垂直です。大きさは
    $ |bold(L)| = m ell^2 omega sin theta sqrt(cos^2 theta (cos^2 omega t + sin^2 omega t) + sin^2 theta) = m ell^2 omega sin theta $
    で、時刻によりません。

    向きを見ます。$z$ 成分はいつも同じ正の値です。水平の成分は $(cos omega t, sin omega t)$ の向きで、おもりの水平の位置と同じ向きです。矢印は、O から斜め上へ、おもりのある側に傾いて出ていて、おもりと一緒に回ります（図2）。
    #kotae[$bold(L) dot bold(r) = 0$、$|bold(L)| = m ell^2 omega sin theta$（一定）。矢印は図2のように、同じ長さと傾きのまま、鉛直な軸のまわりをおもりと一緒に回る。]

    #zu([2], fig-L3, [O のまわりの角運動量 $bold(L)$（赤）を3つの時刻で描いたもの。青は糸。矢印はいつも糸に垂直で、その先は水平な円（赤の破線）をえがく。図は $theta = 40 degree$ の縮尺。])

    #strong[(3)]　おもりにはたらく力は、張力と重力です。張力は、おもりから O に向かう力で $bold(r)$ と平行なので、O のまわりのトルクは0です。重力 $(0, 0, -m g)$ のトルクは
    $ bold(N) = bold(r) times (0, 0, -m g) = (-m g r_y, quad m g r_x, quad 0) = m g ell sin theta (-sin omega t, quad cos omega t, quad 0) $
    です。いっぽう、(1) の $bold(L)$ を時刻で微分すると、$z$ 成分は一定なので消えて
    $ (dif bold(L)) / (dif t) = m ell^2 omega^2 sin theta cos theta (-sin omega t, quad cos omega t, quad 0) $
    です。2つのベクトルは同じ向きなので、$dif bold(L) \/ upright(d) t = bold(N)$ から大きさを等しいとおけます。
    $ m ell^2 omega^2 sin theta cos theta = m g ell sin theta $
    $0 < theta < 90 degree$ なので $sin theta$ も $cos theta$ も0ではありません。両辺を $m ell^2 sin theta cos theta$ で割ると
    $ omega^2 = g / (ell cos theta), quad omega = sqrt(g / (ell cos theta)) $
    です。数値を入れると、$omega^2 = 9.8 \/ (0.40 times 0.50) = 49$ です。
    #kotae[$omega = sqrt(g \/ (ell cos theta))$。$ell = 0.40$~m、$theta = 60 degree$ では 7.0 rad/s。]

    #strong[(4)]　C から見たおもりの位置は、$bold(r)$ から $z$ 成分を除いた $bold(r)_upright(C) = ell sin theta (cos omega t, sin omega t, 0)$ です。円の中心のまわりなので、角運動量は半径の2乗と角速度で決まり
    $ bold(L)_upright(C) = (0, quad 0, quad m ell^2 omega sin^2 theta) $
    です。向きも大きさも変わりません。

    2つの点でちがうのは、トルクです。
    - C のまわり：等速円運動なので、張力と重力の和は、いつも C を向いています。C に向かう力の、C のまわりのトルクは0です。だから $bold(L)_upright(C)$ は一定です。
    - O のまわり：重力のトルクが残ります。その向きは水平で、$bold(L)$ の水平の成分にいつも垂直です。だから $bold(L)$ は、長さを変えずに向きだけを変えます。

    なお、$bold(L)$ と $bold(L)_upright(C)$ の $z$ 成分は同じ値です。O から見た位置と C から見た位置のちがいは、鉛直なベクトルだけです。鉛直なベクトルと運動量の外積は水平なので、$z$ 成分には現れません。
    #kotae[$bold(L)_upright(C) = (0, 0, m ell^2 omega sin^2 theta)$。主張は、C のまわりなら正しく、O のまわりでは誤り。C のまわりのトルクは0だが、O のまわりには重力のトルクが残る。]
  ]
  #verify(
    unit: [$g \/ (ell cos theta)$ の単位は $("m/s"^2)\/"m" = "s"^(-2)$ で、平方根をとると $"s"^(-1)$、つまり rad/s です（rad は単位のない数）。],
    limit: [糸の傾きが小さい（$theta -> 0$）と $cos theta -> 1$ で、$omega -> sqrt(g \/ ell)$ です。同じ糸の振り子が小さく揺れるときの角振動数と同じ値です。$theta -> 90 degree$ では $omega$ が限りなく大きくなり、糸を真横まで広げることはできないとわかります。],
    number: [張力の大きさ $S$ を使う別の道で確かめます。鉛直のつり合いと、円の中心に向かう運動方程式は
      $ S cos theta = m g, quad S sin theta = m (ell sin theta) omega^2 $
      です。2つ目から $S = m ell omega^2$ で、1つ目に入れると同じ $omega^2$ が出ます。$theta = 60 degree$ では、1つ目から $S = 2 m g$、2つ目からは $ell omega^2 = 0.40 times 49 = 19.6$（m/s²）が $2 g$ に等しいので、やはり $S = 2 m g$ です。],
  )
  #pitfall[
    #slip([回る軸が鉛直だから、O のまわりの $bold(L)$ も鉛直で一定だと決める。], [鉛直になるのは、円の面の中の C のまわりで見たときです。O から見ると、$bold(r)$ が水平でないので、$bold(L)$ は傾きます。], [$dif bold(L) \/ upright(d) t = bold(0)$ なのに、重力のトルクは0ではなく、(3) の式が $0 = m g ell sin theta$ となって成り立ちません。])
    #slip([位置の $z$ 成分を $+ell cos theta$ と書く。], [$z$ 軸は上向きで、おもりは O より下にあるので、負です。], [$bold(L)$ の水平の成分の符号が逆になり、(3) で $omega^2 = -g \/ (ell cos theta)$ と負の値が出ます。])
    #slip([重力のトルクの大きさを、$sin theta$ を落として $m g ell$ とする。], [トルクの大きさは「力 $times$ 作用線までの距離」です。O から重力の作用線までの距離は $ell sin theta$ です。], [$omega = sqrt(g \/ (ell sin theta cos theta))$ となり、$60 degree$ では約 7.5 rad/s です。$theta -> 0$ で $omega$ が限りなく大きくなるので、おかしいとわかります。])
  ]
  #further[
    おもりは $bold(L)$ の長さを変えず、向きだけを水平に回しています。回っているこまの軸が、倒れずにゆっくり首を振る運動も、重力のトルクが角運動量の向きだけを変える、同じしくみで起こります。第7巻第4節「実体振り子とこま」で扱います。
  ]
]
