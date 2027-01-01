#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題1.3 は止まった4つの電荷の q_lm を1つずつ計算し、第26巻の例題は軸が z 軸の円輪。ここは傾いた輪を回して平均すると m = 0 だけが残ることを、q_lm の位相と加法定理の2つの道で使い、補正の消える傾きを求める。

// 図1：z 軸から角 β だけ傾いた輪（斜め上から見た図。式から描く）
#let fig-tilt = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let el = 24deg
  let pj(x, y, z) = (y, z * calc.cos(el) - x * calc.sin(el))
  let b = 38deg
  let R = 1.35
  // z 軸
  line(pj(0, 0, -0.95), pj(0, 0, 2.35), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 2.35 * calc.cos(el) + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$z$])
  // 輪：軸 n = (0, sin β, cos β)、面の中の2つの向き (1,0,0) と (0, cos β, −sin β)
  let ring(t) = pj(R * calc.cos(t), R * calc.sin(t) * calc.cos(b), -R * calc.sin(t) * calc.sin(b))
  line(..range(0, 121).map(i => ring(i * 3deg)), close: true, fill: c.orange-l.transparentize(45%), stroke: (paint: c.orange, thickness: 1.7pt))
  // 輪の軸と、軸が回る円すい
  let H = 2.0
  let top(p) = pj(H * calc.sin(b) * calc.cos(p), H * calc.sin(b) * calc.sin(p), H * calc.cos(b))
  line(..range(0, 121).map(i => top(i * 3deg)), close: true, stroke: (paint: c.blue, thickness: 0.6pt, dash: "dashed"))
  arr(top(20deg), top(32deg), color: c.blue, w: 0.6pt, s: 0.45)
  arr(pj(0, 0, 0), pj(0, H * calc.sin(b), H * calc.cos(b)), color: c.blue, w: 1.2pt, s: 0.5)
  content((H * calc.sin(b) + 0.1, H * calc.cos(b) * calc.cos(el)), anchor: "west", lab(fill: c.blue)[輪の軸])
  // 角 β
  line(..range(0, 21).map(i => { let q = b * i / 20; pj(0, 0.6 * calc.sin(q), 0.6 * calc.cos(q)) }), stroke: (paint: c.ink, thickness: 0.6pt))
  content(pj(0, 0.8 * calc.sin(b / 2), 0.8 * calc.cos(b / 2)), lab[$beta$])
  // 半径 a
  line(pj(0, 0, 0), ring(90deg), stroke: (paint: c.orange, thickness: 0.7pt))
  content((0.42, -0.57), lab(fill: c.orange)[$a$])
  circle((0, 0), radius: 0.045, fill: c.ink, stroke: none)
  content((-0.08, -0.06), anchor: "north-east", lab(size: 8pt)[O])
  content((ring(-90deg).at(0) - 0.12, ring(-90deg).at(1)), anchor: "east", lab(fill: c.orange)[電荷 $Q$])
})

#problem([1], level: "hyojun", title: [傾けた輪を回して平均する], fuda: "27-1, 26-10", time: [30分], types: ([説明],))[
  半径 $a$ の細い輪に、電荷 $Q$ が一様に広がっています。輪の中心は原点にあり、輪の軸（中心を通り、輪の面に垂直な直線）は、$z$ 軸と角 $beta$ をなしています（図1）。この輪を、傾き $beta$ を保ったまま、$z$ 軸のまわりにゆっくり1回転させます。ゆっくりなので、どの瞬間にも静電場の式が使えます。

  原点からの距離が $r$（$r > a$）、$z$ 軸からの角が $theta$、方位角が $phi$ の点の静電ポテンシャルを $u$ とし、これを1回転にわたって平均したものを $u_"平均"$ と書きます。次の式は使ってかまいません。
  - 輪の軸から測った角を $gamma$ とすると、輪のポテンシャルは（$P_l$ はルジャンドル多項式）
    $ u = Q / (4 pi epsilon_0) sum_(l = 0)^infinity a^l / r^(l + 1) P_l (0) thin P_l (cos gamma) $
  - 電荷密度 $rho(bold(r)')$ の分布の外側のポテンシャルは
    $ u = 1 / epsilon_0 sum_(l = 0)^infinity sum_(m = -l)^l q_(l m) / (2 l + 1) (Y_(l m) (theta, phi)) / r^(l + 1), quad q_(l m) = integral r'^l overline(Y_(l m) (theta', phi')) rho(bold(r)') dif V' $
  - $Y_(l m)$ は $theta$ の関数と $ee^(ii m phi)$ の積で、$Y_(l 0) = sqrt((2 l + 1) \/ (4 pi)) P_l (cos theta)$、$P_2 (x) = (3 x^2 - 1) \/ 2$

  #zu([1], fig-tilt, [$z$ 軸から角 $beta$ だけ傾いた輪。輪を $z$ 軸のまわりに回すと、輪の軸は破線の円にそって回る。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　電荷の分布を $z$ 軸のまわりに角 $phi_0$ だけ回すと、$q_(l m)$ は $ee^(-ii m phi_0)$ 倍になることを示しなさい。また、1回転にわたって平均すると、どの $m$ の $q_(l m)$ が残りますか。],
    [(2)　輪の軸の向きが $(beta, phi_0)$ のとき、加法定理
    $ P_l (cos gamma) = (4 pi) / (2 l + 1) sum_(m = -l)^l overline(Y_(l m) (beta, phi_0)) thin Y_(l m) (theta, phi) $
    を使って、$P_l (cos gamma)$ の1回転の平均を求めなさい。これと輪のポテンシャルの式から、$u_"平均"$ を、点電荷のポテンシャルに $a^2 \/ r^2$ の大きさの補正をつけた形で書きなさい。],
    [(3)　別の道で確かめます。輪の上の点の、$z$ 軸からの角を $theta'$ とします。$cos^2 theta'$ の輪の上での平均を求め、$q_(2 0)$ を直接計算して、(2) の補正の項と一致することを示しなさい。],
    [(4)　補正が消える傾き $beta$ について、$cos beta$ の値を求めなさい。また、$z$ 軸の上の遠くの点では、輪を寝かせたとき（$beta = 0$）と立てたとき（$beta = 90 degree$）で、補正の符号が逆になります。その理由を、輪の上の電荷までの距離から、言葉で説明しなさい。],
  )
]
