#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：U_eff/(M g r1) = (4/3)/q² + q（q = r/r1）と E = 7/3 の線
#let fig-ueff9 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (2.5, 0.95)
  let U(q) = (4 / 3) / (q * q) + q
  let q0 = calc.pow(8 / 3, 1 / 3)
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.2, 0), (3.1 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.2), (0, 4.1 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.1 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$r$])
  content((0, 4.1 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$U_"eff"$])
  // 2つの項
  curve(q => (q * sx, q * sy), 0, 3.0, n: 2, stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  curve(q => (q * sx, (4 / 3) / (q * q) * sy), 0.59, 3.0, stroke: (paint: c.sub, thickness: 0.8pt, dash: "dotted"))
  content((2.72 * sx, 2.72 * sy - 0.12), anchor: "north-west", lab(size: 8pt, fill: c.sub)[$M g r$])
  content((2.5 * sx, 0.24 * sy + 0.08), anchor: "south-west", lab(size: 8pt, fill: c.sub)[$L^2 \/ (2 m r^2)$])
  curve(q => (q * sx, U(q) * sy), 0.65, 3.0, n: 120, stroke: (paint: c.blue, thickness: 1.4pt))
  content((3.0 * sx + 0.08, U(3.0) * sy + 0.12), anchor: "west", lab(fill: c.blue)[$U_"eff"$])
  // E の線と折り返し点
  let E = 7 / 3
  line((1 * sx, E * sy), (2 * sx, E * sy), stroke: (paint: c.orange, thickness: 1.2pt))
  line((0, E * sy), (1 * sx, E * sy), stroke: (paint: c.orange, thickness: 0.6pt, dash: "dashed"))
  content((-0.1, E * sy), anchor: "east", lab(fill: c.orange)[$E$])
  for (q, tx) in ((1, [$r_1$]), (2, [$2 r_1$])) {
    line((q * sx, 0), (q * sx, E * sy), stroke: (paint: c.orange, thickness: 0.5pt, dash: "dotted"))
    circle((q * sx, E * sy), radius: 0.06, fill: c.orange, stroke: none)
    content((q * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.orange)[#tx])
  }
  line((q0 * sx, 0), (q0 * sx, U(q0) * sy), stroke: (paint: c.green, thickness: 0.5pt, dash: "dotted"))
  circle((q0 * sx, U(q0) * sy), radius: 0.06, fill: c.green, stroke: none)
  content((q0 * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.green)[$r_0$])
})

#solution([9], level: "hyojun", title: [台の上を回る球と、穴の下のおもり], aim: [2つの物体のエネルギーを、角運動量の保存で $r$ だけの式にすること。有効ポテンシャルから、動く範囲と、円のまわりの振動を求めること。], fuda: "6-5, 6-8, 3-11", back: [第6巻第5節の有効ポテンシャル、第8節の距離の振動と回る角速度の比、第3巻第11節の微小振動の近似])[
  #plan[
    球が受ける糸の力は、いつも穴の向きを向く中心力です。そのため、穴のまわりの角運動量 $L$ は保存されます。糸の長さは変わらないので、おもりの位置と速さは、$r$ と $r'$ で決まります。すると、全体のエネルギーを $r$ だけの式に書けます。

    糸の張力の大きさは一定ではありませんが、エネルギーを使えば、張力を求めずに済みます。円軌道のまわりの振動では、$r$ の運動の質量が $m$ ではなくなることに注意します。
  ]
  #solve[
    #strong[(1)]　球の速さの2乗は $r'^2 + r^2 phi'^2$ です。球が穴から $r$ だけ離れると、糸はその分だけ引き上げられるので、おもりの高さは、$r = 0$ のときより $r$ だけ高くなります。おもりの速さは $abs(r')$ です。台の上の球のポテンシャルエネルギーは変わらないので、数えません。
    $ E = 1 / 2 m (r'^2 + r^2 phi'^2) + 1 / 2 M r'^2 + M g r $

    糸の力は中心力なので、$L = m r^2 phi'$ は一定です。$phi' = L \/ (m r^2)$ を入れると、回る運動の項は $L^2 \/ (2 m r^2)$ になります。
    $ E = 1 / 2 (m + M) r'^2 + U_"eff" (r), quad U_"eff" (r) = L^2 / (2 m r^2) + M g r $

    $r$ が小さいところでは $L^2 \/ (2 m r^2)$ が限りなく大きくなり、$r$ が大きいところでは $M g r$ が大きくなります。そのあいだに、谷の底が1つあります（図2）。
    #kotae[$E = (1 \/ 2)(m + M) r'^2 + L^2 \/ (2 m r^2) + M g r$、$U_"eff"$ は後ろの2項。図2。]
    #zu([2], fig-ueff9, [有効ポテンシャル（青）は、回る運動の項（点線）と、おもりの項（破線）の和。橙の線は (2) の全エネルギーで、球は $r_1$ と $2 r_1$ のあいだを行き来する。$r_0$ は、同じ $L$ の円軌道の半径。])

    #strong[(2)]　$r_1$ と $2 r_1$ は折り返し点で、どちらでも $r' = 0$ です。したがって、$U_"eff" (r_1) = U_"eff" (2 r_1)$ です。
    $ L^2 / (2 m r_1^2) + M g r_1 = L^2 / (8 m r_1^2) + 2 M g r_1 $
    $L^2$ の項を左辺に、$M g r_1$ の項を右辺に集めると
    $ (3 L^2) / (8 m r_1^2) = M g r_1 quad "より" quad L^2 = 8 / 3 m M g r_1^3 $
    です。打ち出すときは速度が糸と垂直なので、$L = m r_1 v_1$ です。これを入れて $m^2 r_1^2$ で割ります。
    $ v_1^2 = (8 M g r_1) / (3 m), quad v_1 = sqrt((8 M g r_1) / (3 m)) $

    円軌道の半径 $r_0$ は、谷の底です。$U_"eff"$ を微分して0とおきます。
    $ (dif U_"eff") / (dif r) = -L^2 / (m r^3) + M g = 0 quad "より" quad r_0^3 = L^2 / (m M g) = 8 / 3 r_1^3 $
    したがって $r_0 = (8 \/ 3)^(1 \/ 3) r_1$ です。

    数を入れると、$v_1^2 = 8 times 0.20 times 9.8 times 0.30 \/ (3 times 0.10) = 15.68$ で、$v_1 approx 4.0$~m/s です。半径は $r_0 approx 1.39 times 0.30 approx 0.42$~m です。
    #kotae[$v_1 = sqrt(8 M g r_1 \/ (3 m)) approx 4.0$~m/s。円軌道の半径は $(8 \/ 3)^(1 \/ 3) r_1 approx 0.42$~m。]

    #strong[(3)]　$E$ の式を時刻で微分して $r'$ で割ると、$r$ の運動方程式になります。
    $ (m + M) r'' = - (dif U_"eff") / (dif r) $
    谷の底 $r_0$ のまわりの小さなずれは、質量 $m + M$ の物体の単振動になります。$omega_r^2$ は、$r_0$ での $U_"eff"$ の2階微分を、$m + M$ で割ったものです。2階微分は $3 L^2 \/ (m r^4)$ で、$r_0$ では $L^2 = m M g r_0^3$ なので
    $ U''_"eff" (r_0) = (3 m M g r_0^3) / (m r_0^4) = (3 M g) / r_0, quad omega_r^2 = (3 M g) / ((m + M) r_0) $
    です。回る角速度は $omega_phi = L \/ (m r_0^2)$ なので
    $ omega_phi^2 = L^2 / (m^2 r_0^4) = (M g) / (m r_0) $
    です。2つの比をとると、$g$ と $r_0$ は消えます。
    $ omega_r / omega_phi = sqrt((3 m) / (m + M)) $

    1周ごとに同じ向きで最も近づくのは、$r$ が1周のあいだにちょうど整数回振動するとき、つまり比が整数のときです。$m \/ (m + M)$ は1より小さいので、比は $sqrt(3)$ より小さく、2以上にはなりません。残るのは比が1のときだけで、$3 m = m + M$ から $M = 2 m$ です。
    #kotae[$omega_r \/ omega_phi = sqrt(3 m \/ (m + M))$。1になるのは $M = 2 m$ のとき。]

    #strong[(4)]　$r$ が変わるときは、球が糸の向きに速さ $abs(r')$ で動き、おもりも同じ速さ $abs(r')$ で上下に動きます。そのため、$r'$ にともなう運動エネルギーには、2つの質量の和が入ります。いっぽう、$phi$ が変わるときに動くのは球だけです。球が穴のまわりを回っても、$r$ が変わらなければ、おもりは止まったままです。そのため、回る運動の項には $m$ だけが入ります。
    #kotae[$r$ が変わると球とおもりの両方が動くが、回る運動で動くのは球だけだから。]
  ]
  #verify(
    unit: [$M g r_1 \/ m$ の単位は $"m/s"^2 times "m" = "m"^2"/s"^2$ で、速さの2乗です。$omega_r \/ omega_phi$ は、質量の比だけで決まる単位のない数です。],
    limit: [$M$ が $m$ よりずっと小さいとき、$omega_r \/ omega_phi$ は $sqrt(3)$ に近づきます。球が、いつも同じ大きさ $M g$ の力で穴へ引かれる場合の値です。$1 \/ r^n$ に比例する引力の比 $sqrt(3 - n)$ で、$n = 0$ としたものと合います。],
    other: [糸がたるまないことも確かめておきます。おもりの運動方程式は、上向きを正として、（張力）$- M g = M r''$ です。(3) の式から $(m + M) r'' = L^2 \/ (m r^3) - M g$ で、右辺は $-M g$ より大きくなります。したがって $r'' > -M g \/ (m + M) > -g$ で、張力 $M (g + r'')$ はいつも正です。],
  )
  #pitfall[
    - 張力を、いつも $M g$ だとする誤りです。張力が $M g$ に等しいのは、おもりが加速していないときだけです。この誤りでは、$r$ の運動の質量が $m$ になり、$omega_r \/ omega_phi$ が $M$ によらず $sqrt(3)$ になります。(2) は $r' = 0$ の2点しか使わないので、この誤りをしても同じ答えになり、気づけません。(3) で $M$ が消えてしまうことが手がかりです。
    - $v_1$ を、半径 $r_1$ の円軌道の速さだと思いこむ誤りです。$m v_1^2 \/ r_1 = M g$ を解くと、約 2.4 m/s になります。この速さなら、球は $r_1$ の円を回り続け、$2 r_1$ までは行きません。
    - おもりのポテンシャルエネルギーの符号を逆にする誤りです。$U_"eff"$ に谷ができず、球がどこまでも遠ざかることになります。球が遠ざかるとおもりは上がるので、$M g r$ は正です。
  ]
  #further[
    数値の例は、ちょうど $M = 2 m$ です。けれども、$r_1$ から $2 r_1$ まで大きく行き来する (2) の軌道は、1周で閉じるわけではありません。計算機で追うと、次に最も近づくのは、1周より約 $3 degree$ 手前です。比が1になるのは、ずれが小さいときの話です。この装置の運動方程式は、エネルギーの式から決まった手順で導くこともできます（第12巻第6節「ラグランジュ方程式を使う」）。
  ]
]
