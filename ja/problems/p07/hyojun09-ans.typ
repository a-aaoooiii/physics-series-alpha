#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：運動量の図。左＝p1、p2 と Δp、右＝−p1 と p2 の和（OA について対称）。θ = 60°
#let fig-dp = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let th = 60deg
  let k = 2.3
  let u(a, s) = (s * calc.cos(a), s * calc.sin(a))
  // 左
  arr((0, 0), (k, 0), color: c.blue, w: 1.3pt)
  arr((0, 0), u(th, k), color: c.green, w: 1.3pt)
  arr((k, 0), u(th, k), color: c.red, w: 1.4pt)
  content((k / 2, -0.1), anchor: "north", lab(fill: c.blue)[$bold(p)_1$])
  content((u(th, k / 2).at(0) - 0.12, u(th, k / 2).at(1) + 0.05), anchor: "south-east", lab(fill: c.green)[$bold(p)_2$])
  content(((k + u(th, k).at(0)) / 2 + 0.12, u(th, k).at(1) / 2 + 0.05), anchor: "south-west", lab(fill: c.red)[$Delta bold(p)$])
  arc((0, 0), start: 0deg, stop: th, radius: 0.55, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content(u(th / 2, 0.8), lab(size: 8.5pt)[$theta$])
  // 右
  let X = (6.6, 0)
  let at(p) = (X.at(0) + p.at(0), X.at(1) + p.at(1))
  arr(X, at((-k, 0)), color: c.blue, w: 1.3pt)
  arr(X, at(u(th, k)), color: c.green, w: 1.3pt)
  arr(X, at(u(120deg, k)), color: c.red, w: 1.4pt)
  line(at((-k, 0)), at(u(120deg, k)), at(u(th, k)), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  line(at(u(120deg, k)), at(u(120deg, k + 0.6)), stroke: (paint: c.green, thickness: 0.7pt, dash: "dashed"))
  content(at((-k / 2, -0.1)), anchor: "north", lab(fill: c.blue)[$-bold(p)_1$])
  content(at((u(th, k / 2).at(0) + 0.12, u(th, k / 2).at(1))), anchor: "north-west", lab(fill: c.green)[$bold(p)_2$])
  content(at(u(120deg, k + 0.65)), anchor: "south", lab(size: 8pt, fill: c.green)[O から A への向き])
  content(at((u(120deg, k / 2 + 0.1).at(0) - 0.05, u(120deg, k / 2 + 0.1).at(1))), anchor: "east", lab(fill: c.red)[$Delta bold(p)$])
  // (π − θ)/2 の印
  arc(X, start: 60deg, stop: 120deg, radius: 0.6, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  arc(X, start: 120deg, stop: 180deg, radius: 0.5, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content(at((-1.22, 0.36)), lab(size: 8pt)[$(pi - theta) \/ 2$])
})

#solution([9], level: "hyojun", title: [軌道を求めずに、散乱角を出す], aim: [運動量の変化を、はじめと終わりの差と、力積の2通りで表し、途中の軌道を知らずに散乱角を求めること。], fuda: "7-9, 7-10, 5-1", back: [第9節の散乱角と軌道の対称性、第10節の衝突径数と散乱角の関係、第5巻第1節の運動量と力積])[
  #plan[
    力積は運動量の変化に等しいので、同じ $Delta bold(p)$ を2通りに書けます。1つは、はじめと終わりの運動量の差で、散乱角だけで決まります。もう1つは、力を時刻で積分した力積で、力の強さと衝突径数で決まります。対称の軸 OA に沿った成分だけを比べればよいことに注目します。
  ]
  #solve[
    #strong[(1)]　$bold(p)_1$ と $bold(p)_2$ は、どちらも大きさが $m v_0$ で、なす角が散乱角 $theta$ です。始点をそろえて描くと、$Delta bold(p)$ は、$bold(p)_1$ の先から $bold(p)_2$ の先へ向かう矢印です（図2の左）。2つの辺の長さが等しい三角形なので、頂角 $theta$ を2等分すると、底辺の長さは次のようになります。
    $ abs(Delta bold(p)) = 2 m v_0 sin theta / 2 $

    向きを調べるために、$Delta bold(p) = bold(p)_2 + (-bold(p)_1)$ と、2つの矢印の和で見ます（図2の右）。軌道は直線 OA について対称なので、「来たほうへ引き返す向き」の $-bold(p)_1$ と、「去っていく向き」の $bold(p)_2$ も、OA について対称です。大きさも等しいので、足すと、OA に垂直な成分は打ち消し合い、OA に沿った成分だけが残ります。

    粒子は O から反発されて遠ざかるので、$-bold(p)_1$ も $bold(p)_2$ も、OA に沿った成分は O から A への向きです。したがって、$Delta bold(p)$ は O から A へ向かいます。
    #kotae[$abs(Delta bold(p)) = 2 m v_0 sin(theta \/ 2)$。向きは、O から A への向き。]

    #zu([2], fig-dp, [左は、運動量 $bold(p)_1$（青）、$bold(p)_2$（緑）と、その変化 $Delta bold(p)$（赤）。右は、$-bold(p)_1$ と $bold(p)_2$ の和で見た図。2つは O から A への向きと同じ角 $(pi - theta) \/ 2$ をなす。])

    #strong[(2)]　遠くでは、O からの距離に比べて $b$ は無視できます。そのため、O から見た粒子の向きは、近づくときは粒子の速度と反対の向き、つまり $-bold(p)_1$ の向きで、去るときは $bold(p)_2$ の向きです。

    $-bold(p)_1$ と $bold(p)_2$ のなす角は $pi - theta$ で、OA がそれを2等分します。したがって、$phi$ は
    $ -(pi - theta) / 2 quad "から" quad (pi - theta) / 2 $
    まで変わります。

    A を通る時刻を0とすると、軌道の対称性から、時刻 $-t$ と $t$ では、$r$ が等しく、$phi$ は符号だけが逆です。クーロン力は OP の向き（P は粒子の位置）にはたらくので、OA に垂直な成分は $(kappa \/ r^2) sin phi$ です。これは、時刻 $-t$ と $t$ で、大きさが等しく符号が逆です。時刻で足し合わせると、すべて打ち消し合って0になります。
    #kotae[$-(pi - theta) \/ 2$ から $(pi - theta) \/ 2$ まで。垂直な成分は、A を通る前とあとで打ち消し合うから0。]

    #strong[(3)]　クーロン力は中心力なので、O のまわりの角運動量は一定です。遠くでは $m v_0 b$、途中では $m r^2 (dif phi \/ upright(d) t)$ なので
    $ m r^2 (dif phi) / (dif t) = m v_0 b, quad dif t = r^2 / (v_0 b) dif phi $
    です。これを力積の積分に入れると、$r^2$ が約分されて消えます。
    $ integral kappa / r^2 cos phi dif t = integral_(-(pi - theta) \/ 2)^((pi - theta) \/ 2) kappa / r^2 cos phi dot r^2 / (v_0 b) dif phi = kappa / (v_0 b) integral_(-(pi - theta) \/ 2)^((pi - theta) \/ 2) cos phi dif phi $
    右の積分は、$sin$ の値の差なので
    $ 2 sin((pi - theta) / 2) = 2 sin(pi / 2 - theta / 2) = 2 cos theta / 2 $
    です。したがって、力積の OA に沿った成分は $(2 kappa \/ (v_0 b)) cos(theta \/ 2)$ です。

    力積は運動量の変化に等しく、(1) から、運動量の変化も OA に沿っています。2つを等しいとおくと
    $ 2 m v_0 sin theta / 2 = (2 kappa) / (v_0 b) cos theta / 2 $
    です。両辺を $2 m v_0 cos(theta \/ 2)$ で割ると、$theta$ と $b$ の関係が出ます。
    $ tan theta / 2 = kappa / (m v_0^2 b) $
    #kotae[力積は $(2 kappa \/ (v_0 b)) cos(theta \/ 2)$。$tan(theta \/ 2) = kappa \/ (m v_0^2 b)$。]

    #strong[(4)]　角運動量保存則は、どんな中心力でも成り立ちます。そこで、(3) と同じように $dif t$ を $dif phi$ に直すと、力積の OA に沿った成分は
    $ integral beta / r^k cos phi dif t = beta / (v_0 b) integral r^(2 - k) cos phi dif phi $
    です。$k = 2$ なら $r^(2 - k) = 1$ で、$phi$ だけの積分になります。

    $k$ が2でなければ、$r^(2 - k)$ が残ります。$r$ は $phi$ とともに変わるので、積分するには、軌道 $r(phi)$ を先に知らなければなりません。$1 \/ r^2$ の力では、「遠いほど力が弱い」ことと、「遠いほど、同じ角を回るのに時間がかかる」ことが、ちょうど打ち消し合っているのです。
    #kotae[同じ角を回る時間は $r^2$ に比例する。力が $1 \/ r^2$ のときだけ、力と時間の積から $r$ が消えて、軌道を知らずに積分できる。]
  ]
  #verify(
    unit: [$kappa$ は N·m²、$v_0 b$ は m²/s なので、$kappa \/ (v_0 b)$ は N·s で、運動量の単位 kg·m/s と同じです。$kappa \/ (m v_0^2 b)$ は（J·m）÷（J·m）で、単位がありません。],
    limit: [$b -> infinity$ では $theta -> 0$ で、曲がりません。このとき $phi$ は $-pi \/ 2$ から $pi \/ 2$ まで変わり、力積は $2 kappa \/ (v_0 b)$ です。$b -> 0$ では $tan(theta \/ 2) -> infinity$ で $theta -> pi$、運動量の変化は $2 m v_0$ になり、まっすぐはね返ることと合います。],
    number: [運動エネルギー $E$ で書くと、$m v_0^2 = 2 E$ なので、$b = (kappa \/ (2 E)) cot(theta \/ 2)$ です。軌道の式を解いて求めた関係と、同じになりました。$b = kappa \/ (m v_0^2)$ なら $tan(theta \/ 2) = 1$ で、$theta = 90 degree$ です。],
  )
  #pitfall[
    #slip([$phi$ が $-pi \/ 2$ から $pi \/ 2$ まで変わるとして積分する], [それは、粒子がまっすぐ通りすぎる場合です。力積が $2 kappa \/ (v_0 b)$ になり、$sin(theta \/ 2) = kappa \/ (m v_0^2 b)$ という誤った式が出ます。], [$b = kappa \/ (m v_0^2)$ のとき、正しくは $90 degree$ なのに $180 degree$ になります。$b$ をもっと小さくすると右辺が1をこえ、$theta$ が決まらなくなります。])
    #slip([力積を、力の大きさの積分 $integral (kappa \/ r^2) dif t$ で計算する], [力の向きは時刻とともに変わるので、大きさだけを足すことはできません。値は $kappa (pi - theta) \/ (v_0 b)$ と、大きく出ます。], [$b$ が大きいときの散乱角を比べます。正しい値 $2 kappa \/ (m v_0^2 b)$ の $pi \/ 2$ 倍（約 1.6 倍）になります。])
  ]
  #further[
    引き合う力（$kappa < 0$）でも、同じ方法が使えます。力積が A から O への向きになり、粒子は O のほうへ曲がります。散乱角の大きさは $tan(theta \/ 2) = abs(kappa) \/ (m v_0^2 b)$ で、反発する場合と同じです。
  ]
]
