#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：(a) 回る座標での楕円、(b) 止まった座標での道すじ。|Ω|/ω0 = 0.10、ω' = √1.01、t は 0 から 5π/ω' まで
#let fig-path = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 1.9
  let w = calc.sqrt(1.01)
  let om = -0.1
  let st = (paint: c.sub, thickness: 0.5pt)
  let axes(cx, xl, yl) = {
    line((cx - 2.2, 0), (cx + 2.3, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((cx, -2.1), (cx, 2.2), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((cx + 2.35, 0), anchor: "west", lab(size: 8pt, fill: c.sub, xl))
    content((cx - 0.12, 2.15), anchor: "east", lab(size: 8pt, fill: c.sub, yl))
  }
  axes(0, [$X$], [$Y$])
  curve(q => (a * calc.cos(q), a * 0.1 / w * calc.sin(q)), 0, 2 * calc.pi, n: 120, stroke: 1.3pt + c.orange)
  arr((0.12, a * 0.1 / w), (-0.12, a * 0.1 / w), color: c.orange, w: 1.0pt)
  arr((-0.12, -a * 0.1 / w), (0.12, -a * 0.1 / w), color: c.orange, w: 1.0pt)
  circle((a, 0), radius: 0.06, fill: c.ink, stroke: none)
  content((a, -0.12), anchor: "north", lab(size: 8pt)[$a$])
  content((0.12, 0.28), anchor: "south-west", lab(size: 8pt, fill: c.orange)[$a abs(Omega) \/ omega'$])
  content((0, -2.5), lab(size: 8pt)[(a) 回る座標])
  let cx = 6.2
  axes(cx, [$x$], [$y$])
  circle((cx, 0), radius: a, stroke: (paint: c.line, thickness: 0.7pt, dash: "dashed"))
  let z(t) = {
    let (x, y) = (calc.cos(w * t), 0.1 / w * calc.sin(w * t))
    let (cc, ss) = (calc.cos(om * t), calc.sin(om * t))
    (cx + a * (x * cc - y * ss), a * (x * ss + y * cc))
  }
  curve(z, 0, 5 * calc.pi / w, n: 400, stroke: 1.2pt + c.blue)
  for k in range(5) {
    let t0 = (k + 0.28) * calc.pi / w
    arr(z(t0 - 0.03), z(t0 + 0.03), color: c.blue, w: 1.0pt)
  }
  for (k, d) in ((0, (0.16, -0.16)), (1, (-0.18, 0.14)), (2, (0.16, -0.2)), (3, (-0.05, 0.24)), (4, (0.12, -0.24)), (5, (0.2, 0.1))) {
    let p = z(k * calc.pi / w)
    circle(p, radius: 0.055, fill: c.ink, stroke: none)
    content((p.at(0) + d.at(0), p.at(1) + d.at(1)), lab(size: 8pt)[#k])
  }
  content((cx, -2.5), lab(size: 8pt)[(b) 止まった座標])
})

#solution([6], level: "hyojun", title: [磁場は、回る台と同じ], aim: [速度の1次の項を、回る座標への移りかえで消すこと。回る座標で解いた簡単な運動を、止まった座標にもどして読むこと。], fuda: "31-7, 12-9", back: [第7節の荷電粒子のラグランジアン、第12巻第9節の回転座標系のラグランジアン])[
  #plan[
    回る座標で運動エネルギーを書くと、$dot(Theta)$ の1次の項（コリオリ力のもと）が出てきます。磁場の項 $q bold(v) dot bold(A)$ も、角速度の1次の項です。形が同じなので、$Omega$ を選べば、2つを打ち消せます。

    (2) は、回る座標での振動を先に解きます。はじめの速度を回る座標で言い直すことが、要になります。
  ]
  #solve[
    #strong[(1)]　$bold(v) dot bold(A) = (B \/ 2)(x dot(y) - y dot(x))$ です。極座標では $x dot(y) - y dot(x) = r^2 dot(theta)$ なので
    $ L = 1 / 2 m (dot(r)^2 + r^2 dot(theta)^2) + 1 / 2 q B r^2 dot(theta) - 1 / 2 m omega_0^2 r^2 $
    です。ここに $dot(theta) = dot(Theta) + Omega$ を入れて、$dot(Theta)$ の次数ごとにまとめます。
    $ L = 1 / 2 m (dot(r)^2 + r^2 dot(Theta)^2) + (m Omega + 1 / 2 q B) r^2 dot(Theta) + 1 / 2 (m Omega^2 + q B Omega - m omega_0^2) r^2 $
    $dot(Theta)$ の1次の項は、$m Omega + q B \/ 2 = 0$ のときに消えます。
    $ Omega = -(q B) / (2 m) $
    $q B = -2 m Omega$ と書き直して、最後の項のかっこの中に入れます。
    $ m Omega^2 + q B Omega - m omega_0^2 = m Omega^2 - 2 m Omega^2 - m omega_0^2 = -m (omega_0^2 + Omega^2) $
    これで、ラグランジアンは次の形になります。
    $ L = 1 / 2 m (dot(r)^2 + r^2 dot(Theta)^2) - 1 / 2 m omega'^2 r^2, quad omega' = sqrt(omega_0^2 + Omega^2) $
    回る座標では、磁場のない、角振動数 $omega'$ のばねの振動子です。$Omega < 0$ なので、この座標は時計回りに回ります。
    #kotae[$Omega = -q B \/ (2 m)$、$omega' = sqrt(omega_0^2 + Omega^2)$。]

    #strong[(2)]　回る座標の直交座標を $X = r cos Theta$、$Y = r sin Theta$ とします。$X$ と $Y$ は、それぞれ角振動数 $omega'$ で単振動します。

    はじめの条件を、回る座標で言い直します。$t = 0$ では $theta = Theta = 0$ で、位置は $(a, 0)$ です。止まった座標では速さ0なので、$dot(theta) = 0$、つまり $dot(Theta) = -Omega = abs(Omega)$ です。回る座標から見ると、粒子は $Y$ の向きに速さ $a abs(Omega)$ で動いています。したがって
    $ X = a cos omega' t, quad Y = (a abs(Omega)) / omega' sin omega' t $
    で、半径が $a$ と $a abs(Omega) \/ omega'$ の、細い楕円です（図1(a)）。

    止まった座標にもどすには、この楕円を、角 $Omega t$ だけ回しながら描きます。$abs(Omega) = 0.10 omega_0$ なら $omega' approx 1.005 omega_0$ で、$abs(Omega) \/ omega' approx 0.0995$ です。粒子は $omega' t = pi$ ごとに楕円の反対の端に着き、そのあいだに座標は $180 degree times 0.0995 approx 18 degree$ だけ時計回りに回ります。振動の線が、少しずつ時計回りに向きを変えていきます（図1(b)）。

    原点にいちばん近づくのは、楕円の短いほうの端で、距離は $a abs(Omega) \/ omega' approx 0.10 a$ です。$r = a$ にもどった瞬間は、はじめと同じく $dot(r) = 0$、$dot(Theta) = abs(Omega)$ なので、$dot(theta) = abs(Omega) + Omega = 0$ です。速さは0になるので、道すじは、そこでとがります。
    #zu([1], fig-path, [$abs(Omega) = 0.10 omega_0$ の道すじ。(a) 回る座標では、細い楕円を反時計回りにくり返す。(b) 止まった座標では、1から5の点でとがり、原点のそばを通りすぎるたびに、向きが時計回りに約 $18 degree$ ずつ変わる。])
    #kotae[回る座標で、半径 $a$ と $a abs(Omega) \/ omega'$ の楕円。止まった座標では図1(b)。\ いちばん近い距離は $a abs(Omega) \/ omega' approx 0.10 a$、$r = a$ にもどった瞬間の速さは0。]

    #strong[(3)]　回る座標では、向きによらないばねの振動子なので、円運動はどちら回りでも角速度の大きさが $omega'$ です。つまり $dot(Theta) = omega'$ か $-omega'$ です。止まった座標では $dot(theta) = dot(Theta) + Omega$ なので
    $ dot(theta) = omega' + Omega = omega' - abs(Omega) quad "と" quad dot(theta) = -omega' + Omega = -(omega' + abs(Omega)) $
    です。角振動数は $omega' - abs(Omega)$（反時計回り）と $omega' + abs(Omega)$（時計回り）です。

    電子で $B = 1.0$~T のとき
    $ abs(Omega) = (e B) / (2 m) = (1.6 times 10^(-19) times 1.0) / (2 times 9.1 times 10^(-31)) "rad/s" approx 8.8 times 10^10 "rad/s" $
    で、振動数のずれは、$2 pi$ で割って約 $1.4 times 10^10$~Hz です。もとの振動数との比は $1.4 times 10^10 \/ (5.0 times 10^14) = 2.8 times 10^(-5)$ です。ずれが小さいので、波長も同じ割合だけ変わります。
    $ 600 "nm" times 2.8 times 10^(-5) approx 0.017 "nm" $
    振動数が上がるほうは波長が短く、下がるほうは長くなります。$omega'$ と $omega_0$ の差は、$Omega^2 \/ (2 omega_0^2)$ の割合で $10^(-10)$ くらいなので、無視できます。
    #kotae[$omega' plus.minus abs(Omega)$。電子では $abs(Omega) approx 8.8 times 10^10$~rad/s、ずれは約 $1.4 times 10^10$~Hz。\ 波長では約 0.017 nm。]

    #strong[(4)]　正しいのは、磁場による力と、コリオリ力が、どちらも速度に垂直で、速度に比例するところです。一様な磁場なら、$Omega = -q B \/ (2 m)$ で回る座標に移ると、速度に比例する力は、打ち消し合って完全に消えます。

    同じと言えない点は、次のとおりです。
    - $Omega$ は $q \/ m$ で決まるので、$q \/ m$ の違う粒子がいっしょにあると、1つの回る台では、全部の磁場の項を消せません。電荷のない粒子には、はじめから磁場による力がはたらきません。
    - $Omega^2$ の項が残ります。磁場をかけると、ばねが少し硬くなったように見えます。$abs(Omega) << omega_0$ なら無視できますが、磁場が強いときや、ばねが弱いときは無視できません。
    - 磁場が場所によって変わると、場所ごとに違う $Omega$ が必要になり、1つの回る台では表せません。
    #kotae[一様な磁場で、$q \/ m$ が同じ粒子なら、速度に比例する項は完全に消せる。\ $q \/ m$ の違う粒子や一様でない磁場では使えず、$Omega^2$ の項（ばねが硬くなる分）も残る。]
  ]
  #verify(
    unit: [$q B \/ m$ は C·T/kg です。1 T = 1 N/(A·m) = 1 kg/(C·s) なので、1/s になり、角速度の単位です。],
    limit: [ばねをなくす（$omega_0 -> 0$）と、$omega' = abs(Omega)$ です。(3) の角振動数は $2 abs(Omega) = q B \/ m$ と0になります。前のほうは、磁場だけの中の円運動の角振動数です。0のほうは、磁場の中で止まったままの粒子です。],
    number: [ラグランジアンは $theta$ を含まないので、$m r^2 dot(theta) + q B r^2 \/ 2$ は一定です。はじめは $q B a^2 \/ 2 = m abs(Omega) a^2$ です。いちばん近い点では、$r = a abs(Omega) \/ omega'$、$dot(Theta) = omega' a \/ r$ から、$m r^2 (dot(theta) + abs(Omega)) = m r^2 dot(Theta) = m omega' a r = m abs(Omega) a^2$ で、合っています。],
  )
  #pitfall[
    #slip([$Omega = -q B \/ m$ と選ぶ], [磁場だけの中の円運動の角速度と取りちがえています。回る座標の運動エネルギーから出る1次の項は $m Omega r^2 dot(Theta)$ で、磁場の項は $q B r^2 dot(Theta) \/ 2$ です。], [1次の項を計算すると、$-q B r^2 dot(Theta) \/ 2$ が残って消えていません。気づかないと、(3) のずれが2倍の $2.8 times 10^10$~Hz になります。])
    #slip([(2) で、回る座標でも静かに放されたと考える], [止まった座標で速さ0なら、回る座標からは、$a abs(Omega)$ で動いて見えます。], [道すじが原点を通る直線の往復になります。止まった座標で、放した瞬間の速さが $a abs(Omega)$ になり、「静かに放す」と合いません。])
    #slip([$omega'^2 = omega_0^2 - Omega^2$ とする], [回る座標に移るだけなら、遠心力の分でばねは弱くなります。ここでは、磁場の項から出る $q B Omega = -2 m Omega^2$ が加わって、符号が逆になります。], [ばねをなくすと $omega'^2 < 0$ になり、粒子がどこまでも飛び去ることになります。磁場の中では、円を描くはずです。])
  ]
  #further[
    原子の中の電子を、ばねにつながれた粒子とみなすと、磁場の中では、出てくる光の振動数が、もとの値と、その両側の $plus.minus abs(Omega) \/ (2 pi)$ の3つに分かれます（磁場の向きの振動は、磁場の力を受けないので変わりません）。このずれは実際に観測されていて、量子力学での説明は、第43巻第6節「ゼーマン効果」にあります。
  ]
]
