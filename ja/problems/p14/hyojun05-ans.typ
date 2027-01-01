#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：軌道 p = ±√(2m(E − U0 tan²(πq/a)))。E/U0 = 0.3, 3, 15。横は q/a、縦は p/√(2mU0)
#let fig-orbits = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let (sx, sy) = (6.6, 0.56)
  line((-0.58 * sx, 0), (0.6 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -4.5 * sy), (0, 4.75 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.6 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$q$])
  content((0, 4.75 * sy + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[$p$])
  for s in (-1, 1) {
    line((s * 0.5 * sx, -4.3 * sy), (s * 0.5 * sx, 4.3 * sy), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
    content((s * 0.5 * sx, -4.4 * sy), anchor: "north", lab(size: 8pt)[#if s < 0 [$-a \/ 2$] else [$a \/ 2$]])
  }
  for (e, col, w) in ((0.3, c.green, 1.1pt), (3, c.blue, 1.1pt), (15, c.orange, 1.1pt)) {
    // Q = Qm sin u、p ∝ √(E/U0 − tan²) を、Q の単振動の位相 u で描く
    let qm = calc.sqrt(e / (e + 1))
    let pt(u) = {
      let Q = qm * calc.sin(u)
      let q = calc.asin(Q) / 1rad / calc.pi
      let c2 = 1 - Q * Q
      let p = calc.sqrt(e) * calc.cos(u) / calc.sqrt(c2)
      (q * sx, p * sy)
    }
    curve(u => pt(u), 0, 2 * calc.pi, n: 240, stroke: (paint: col, thickness: w))
  }
  content((0.5, 0.7 * sy), anchor: "south-west", lab(size: 8pt, fill: c.green)[$E = 0.3 U_0$])
  content((0.5, 1.8 * sy), anchor: "south-west", lab(size: 8pt, fill: c.blue)[$E = 3 U_0$])
  content((0.5, 3.95 * sy), anchor: "south-west", lab(size: 8pt, fill: c.orange)[$E = 15 U_0$])
})

#solution([5], level: "hyojun", title: [ばねの谷から、箱の谷へ], aim: [座標だけの取りかえを母関数で正準変換にし、運動を単振動に直すこと。周期から作用変数を決め、ゆっくりした変化に使うこと。], fuda: "14-2, 14-5, 14-8", back: [第2節の正準方程式、第5節の母関数 $F_2$、第8節の $T = upright(d) J \/ upright(d) E$ と断熱不変量])[
  #plan[
    $tan^2$ のポテンシャルエネルギーのままでは、$q$ の方程式は解きにくい形です。そこで、$Q = sin(pi q \/ a)$ に取りかえます。座標を取りかえたら、運動量もそれに合わせて取りかえなければなりません。その相手を決めるのが、母関数の役目です。

    作用変数 $J$ は軌道が囲む面積ですが、面積をじかに積分しなくても、周期 $T = upright(d) J \/ upright(d) E$ がわかれば、$E$ で積分して求まります。(4) では、その $J$ が変わらないことを使います。
  ]
  #solve[
    #strong[(1)]　母関数 $F_2 (q, P)$ から作る変換は、$p = partial F_2 \/ partial q$、$Q = partial F_2 \/ partial P$ です。$F_2 = f(q) P$ を入れると
    $ p = f'(q) P, quad Q = f(q) $
    となり、座標の取りかえは、たしかに望みのとおりです。新しい運動量は $P = p \/ f'(q)$ で、$f' > 0$ なので0で割る心配はありません。母関数から作ったので正準変換です。括弧でも確かめると、$Q$ は $p$ を含まないので
    $ {Q, P} = (partial Q) / (partial q) (partial P) / (partial p) - (partial Q) / (partial p) (partial P) / (partial q) = f'(q) dot 1 / (f'(q)) - 0 = 1 $
    となり、たしかに正準変換の条件を満たしています。

    $f(q) = sin(pi q \/ a)$ では $f'(q) = (pi \/ a) cos(pi q \/ a)$ で、管の中では正です。$p$ をこれで割ると、新しい運動量は次のようになります。
    $ P = (a p) / (pi cos(pi q \/ a)) $
    #kotae[$F_2 = f(q) P$ から $Q = f(q)$、$P = p \/ f'(q)$ で、${Q, P} = 1$。\ $Q = sin(pi q \/ a)$ なら $P = a p \/ [pi cos(pi q \/ a)]$。]

    #strong[(2)]　母関数は時刻を含まないので、$K$ は、$H$ を新しい変数で書き直したものです。$sin(pi q \/ a) = Q$ から $cos^2 (pi q \/ a) = 1 - Q^2$ なので、$p^2$ と $tan^2$ は
    $ p^2 = pi^2 / a^2 (1 - Q^2) P^2, quad tan^2 (pi q) / a = Q^2 / (1 - Q^2) $
    と書けます。これを $H$ に入れると
    $ K = pi^2 / (2 m a^2) (1 - Q^2) P^2 + U_0 Q^2 / (1 - Q^2) $
    です。正準方程式の1つめは
    $ dot(Q) = (partial K) / (partial P) = pi^2 / (m a^2) (1 - Q^2) P $
    です。両辺を2乗すると、$(1 - Q^2)^2 P^2$ が出てきます。$P$ を消すために、$K = E$ を
    $ (1 - Q^2) P^2 = (2 m a^2) / pi^2 (E - U_0 Q^2 / (1 - Q^2)) $
    と書き直して入れます。残った $(1 - Q^2)$ をかっこの中に配ると
    $ dot(Q)^2 = (2 pi^2) / (m a^2) [E (1 - Q^2) - U_0 Q^2] = (2 pi^2) / (m a^2) [E - (E + U_0) Q^2] $
    となって、分母の $1 - Q^2$ が消えました。

    $omega^2 = 2 pi^2 (E + U_0) \/ (m a^2)$ とおくと、この式は $dot(Q)^2 + omega^2 Q^2 = $（一定）と書けます。単振動のエネルギーの式と同じ形です。時刻で微分すると $2 dot(Q) (dot.double(Q) + omega^2 Q) = 0$ で、$dot(Q) = 0$ になるのは折り返す一瞬だけなので
    $ dot.double(Q) = -omega^2 Q, quad omega = pi / a sqrt((2 (E + U_0)) / m) $
    が成り立ちます。近似は使っていないので、振れの大きさによらず、$Q$ はぴったり単振動をします。ただし、$omega$ は $E$ によって変わります。
    #kotae[$dot(Q)^2 = (2 pi^2 \/ (m a^2)) [E - (E + U_0) Q^2]$ なので単振動で、$omega = (pi \/ a) sqrt(2 (E + U_0) \/ m)$。]

    #strong[(3)]　$q$ と $Q$ は1対1に対応するので、玉が1往復する時間は、$Q$ の単振動の周期と同じです。
    $ T = (2 pi) / omega = a sqrt((2 m) / (E + U_0)) $
    $T = upright(d) J \/ upright(d) E$ なので、$J$ は $T$ を $E$ で積分したものです。$1 \/ sqrt(E + U_0)$ を積分すると $2 sqrt(E + U_0)$ なので、$C$ を定数として $J = 2 a sqrt(2 m) sqrt(E + U_0) + C$ です。$E -> 0$ では軌道が1点に縮み、囲む面積は0になるので、$C = -2 a sqrt(2 m) sqrt(U_0)$ と決まります。
    $ J(E) = 2 a sqrt(2 m) (sqrt(E + U_0) - sqrt(U_0)) $

    - $E$ がずっと小さいとき：$sqrt(E + U_0) approx sqrt(U_0) + E \/ (2 sqrt(U_0))$ なので、$J approx a E sqrt(2 m \/ U_0)$ です。(2) の $omega$ で $E$ を無視した $omega_0 = (pi \/ a) sqrt(2 U_0 \/ m)$ を使うと、$2 pi E \/ omega_0$ と書けます。角振動数 $omega_0$ の#strong[単振動]の作用変数です。
    - $E$ がずっと大きいとき：$U_0$ を無視して $J approx 2 a sqrt(2 m E)$ です。これは、長さ $a$ の#strong[箱の中]を、両端ではね返りながら往復する物体の作用変数です。
    軌道の形も、楕円から長方形へと変わっていきます（図2）。
    #kotae[$T = a sqrt(2 m \/ (E + U_0))$、$J = 2 a sqrt(2 m) (sqrt(E + U_0) - sqrt(U_0))$。\ $E$ が小さいと単振動、大きいと長さ $a$ の箱の中の往復に近づく。]

    #zu([2], fig-orbits, [エネルギーの違う3つの軌道。$E$ が小さいと楕円に近く（緑）、大きいと、管の端を縦の辺とする長方形に近づく（橙）。])

    #strong[(4)]　ゆっくり変えるとき、作用変数 $J$ はほとんど変わりません。係数を $u$、そのときのエネルギーを $E'$ と書くと、(3) から $sqrt(E' + u) - sqrt(u)$ が一定です。はじめは $u = U_0$、$E = 3 U_0$ なので、その値は
    $ sqrt(3 U_0 + U_0) - sqrt(U_0) = 2 sqrt(U_0) - sqrt(U_0) = sqrt(U_0) $
    です。係数が $u = 4 U_0$ になったときは
    $ sqrt(E' + 4 U_0) = sqrt(4 U_0) + sqrt(U_0) = 3 sqrt(U_0) $
    です。両辺を2乗して $E' + 4 U_0 = 9 U_0$、つまり $E' = 5 U_0$ となります。係数を0に近づけると、$sqrt(E')$ が $sqrt(U_0)$ に近づくので、エネルギーは $U_0$ に近づきます。

    エネルギーが変わるのは、係数を変える装置が玉に仕事をするからです。エネルギーの変わる割合は
    $ (dif E) / (dif t) = (partial H) / (partial t) = (dif u) / (dif t) tan^2 (pi q) / a $
    です。係数を増やすと、玉のいる場所のポテンシャルエネルギーが持ち上げられて、玉のエネルギーは増えます。係数を減らすと、同じ理由で減ります。
    #kotae[$4 U_0$ にすると $5 U_0$、0に近づけると $U_0$ に近づく。\ 玉のいる場所のポテンシャルエネルギーを、外の装置が上げ下げするから。]
  ]
  #verify(
    unit: [$Q$ は単位のない数で、$P = a p \/ (pi cos(pi q \/ a))$ は m×kg·m/s で J·s です。$Q P$ も $J$ も J·s で、$q p$ と同じ作用の単位です。],
    limit: [管の中央の近くでは $tan x approx x$ なので、$U approx U_0 pi^2 q^2 \/ a^2$ となります。これは、ばね定数 $k = 2 pi^2 U_0 \/ a^2$ のばねと同じ形です。このばねの角振動数 $sqrt(k \/ m)$ は $(pi \/ a) sqrt(2 U_0 \/ m)$ で、(3) の $omega_0$ と一致します。],
    number: [$E = 3 U_0$ では、(2) から $dot(Q) = 0$ になるのは $Q^2 = 3 \/ 4$、つまり $pi q \/ a = 60 degree$ のときです。そこでの $U$ は $U_0 tan^2 60 degree = 3 U_0$ で、たしかに $E$ と等しく、折り返し点になっています。],
  )
  #pitfall[
    - (1) で、運動量を $p$ のままにして、座標だけを取りかえる誤りです。$Q$ と $p$ の括弧は $(pi \/ a) cos(pi q \/ a)$ で、1ではないので、正準変換になりません。
    - (3) で、積分の定数を忘れて $J = 2 a sqrt(2 m (E + U_0))$ とする誤りです。すると (4) で $E + U_0$ が一定になり、係数を4倍にしたときのエネルギーが $4 U_0 - 4 U_0 = 0$ となってしまいます。外から仕事をされて増えるはずのエネルギーがなくなるので、気づけます。
    - (3) で、単振動の $J = 2 pi E \/ omega = T E$ をそのまま使う誤りです。それが正しいのは、周期が $E$ によらないときだけです。$E$ がずっと大きいときに $J approx a sqrt(2 m E)$ となり、箱の $2 a sqrt(2 m E)$ の半分になることで気づけます。(4) の答えも、約 $4.3 U_0$ と $2.25 U_0$ に変わってしまいます。
  ]
  #further[
    係数を0まで下げる (4) の操作は、管の両端の「やわらかい壁」を「かたい壁」に変えることにあたります。量子力学では、この $J$ が、とびとびの値の目印になります。長さ $a$ の箱で $J$ をプランク定数 $h$ の整数倍とおくと、第38巻第7節「無限に深い井戸」のエネルギーがそのまま出てきます。
  ]
]
