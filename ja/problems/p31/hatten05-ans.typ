#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：g/ℓ = √8（sinψ = 1/3、1回転半）の場合。(a) 円錐の上の道すじ。(b) 切り開いた図。(c) 来る向きと去る向き
// 円錐の上の点：r = r_min/cos α、軸のまわりの角 −3α（q > 0 では (r×mv)·(−D) = −ℓ² < 0 なので、軸 −D のまわりに右ねじと逆へ回る。来るのは左、去るのは右で、(c) と同じ）
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sp = 1 / 3
  let cp = calc.sqrt(8) / 3
  let cd = calc.cos(16deg)
  let sd = calc.sin(16deg)
  let rm = 1.0
  // (a) 円錐。手前が α = 0
  let P(al) = {
    let r = rm / calc.cos(al)
    let f = -3 * al - 90deg
    (r * sp * calc.cos(f), r * cp * cd + r * sp * calc.sin(f) * sd)
  }
  let h = 3.35
  let rho = h * sp / cp
  let H = h * cd
  let st = calc.asin(-rho * sd / H)
  let tp = (rho * calc.cos(st), H + rho * sd * calc.sin(st))
  line((0, 0), tp, stroke: 0.8pt + c.sub)
  line((0, 0), (-tp.at(0), tp.at(1)), stroke: 0.8pt + c.sub)
  circle((0, H), radius: (rho, rho * sd), stroke: (paint: c.sub, thickness: 0.8pt))
  line((0, 0), (0, H + 0.75), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, H + 0.8), anchor: "south", lab(size: 8pt, fill: c.sub)[軸 $-bold(D)$])
  curve(q => P(q * 1deg), -71, -30, stroke: (paint: c.orange, thickness: 1.1pt, dash: "dotted"))
  curve(q => P(q * 1deg), 30, 71, stroke: (paint: c.orange, thickness: 1.1pt, dash: "dotted"))
  curve(q => P(q * 1deg), -30, 30, stroke: (paint: c.orange, thickness: 1.5pt))
  arr(P(4deg), P(12deg), color: c.orange, w: 1.4pt, s: 0.5)
  circle((0, 0), radius: 0.05, fill: c.ink, stroke: none)
  content((0.12, -0.05), anchor: "north-west", lab(size: 8pt)[O])
  content((0, -0.55), anchor: "north", lab(size: 8.5pt)[(a) 円錐の上の道すじ])
  // (b) 切り開いた図
  let ox = 5.5
  let R = 2.6
  let f(d) = (ox + R * calc.sin(d), R * calc.cos(d))
  line((ox, 0), ..range(41).map(k => f((-60 + 3 * k) * 1deg)), close: true, fill: c.blue-l, stroke: none)
  for d in (-60, 60) { line((ox, 0), f(d * 1deg), stroke: (paint: c.blue, thickness: 0.8pt, dash: "dashed")) }
  line((ox - 2.75, 0), (ox + 2.75, 0), stroke: (paint: c.line, thickness: 0.7pt, dash: "dotted"))
  line((ox - 2.75, rm), (ox + 2.75, rm), stroke: 1.5pt + c.orange)
  arr((ox + 2.2, rm), (ox + 2.85, rm), color: c.orange, w: 1.5pt, s: 0.55)
  line((ox, 0), (ox, rm), stroke: (paint: c.ink, thickness: 0.7pt))
  content((ox - 0.08, 0.6), anchor: "east", lab(size: 8pt)[$r_"min"$])
  let al = 40deg
  line((ox, 0), (ox + rm * calc.tan(al), rm), stroke: (paint: c.ink, thickness: 0.7pt))
  content((ox + 0.52, 0.42), anchor: "west", lab(size: 8pt)[$r$])
  arc((ox, 0.42), start: 90deg, stop: 50deg, radius: 0.42, stroke: (paint: c.ink, thickness: 0.6pt))
  content((ox + 0.17, 0.46), anchor: "south", lab(size: 8pt)[$alpha$])
  circle((ox, 0), radius: 0.05, fill: c.ink, stroke: none)
  content((ox, -0.08), anchor: "north", lab(size: 8pt)[O])
  content((ox, 1.95), anchor: "center", lab(size: 8pt, fill: c.blue)[1回転分（$120 degree$）])
  content((ox, -0.55), anchor: "north", lab(size: 8.5pt)[(b) 切り開いた図])
  // (c) 来る向きと去る向き
  let qx = 10.9
  let L = 3.1
  let ps = 19.47deg
  let a1 = (qx - L * calc.sin(ps), L * calc.cos(ps))
  let a2 = (qx + L * calc.sin(ps), L * calc.cos(ps))
  line((qx, 0), (qx, L + 0.2), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  arr(a1, (qx - 0.5 * calc.sin(ps), 0.5 * calc.cos(ps)), color: c.orange, w: 1.4pt)
  arr((qx + 0.5 * calc.sin(ps), 0.5 * calc.cos(ps)), a2, color: c.orange, w: 1.4pt)
  content((a1.at(0) - 0.02, a1.at(1) + 0.05), anchor: "south", lab(size: 8pt, fill: c.orange)[来る])
  content((a2.at(0) + 0.02, a2.at(1) + 0.05), anchor: "south", lab(size: 8pt, fill: c.orange)[去る])
  arc((qx, 1.9), start: 90deg, stop: 70.53deg, radius: 1.9, stroke: (paint: c.ink, thickness: 0.6pt))
  content((qx + 0.32, 1.95), anchor: "south", lab(size: 8pt)[$psi$])
  circle((qx, 0), radius: 0.05, fill: c.ink, stroke: none)
  content((qx, -0.08), anchor: "north", lab(size: 8pt)[O])
  content((qx, -0.55), anchor: "north", lab(size: 8.5pt)[(c) 遠くでの向き])
})

#solution([5], level: "hatten", title: [細い磁石の端のそばを飛ぶ粒子], aim: [1つの軸のまわりの回転から出る保存量を、どの軸でも成り立つはずだという見通しでベクトルに広げ、そのベクトルから道すじの形を決めること。], fuda: "31-7, 13-2", back: [第7節の荷電粒子のラグランジアンと一般化運動量、第13巻第2節のネーターの定理（回転と角運動量）])[
  #plan[
    (1) は、$z$ 軸のまわりの円を通る磁束から、方位角の向きの成分だけをもつベクトルポテンシャルを作ります。$phi$ が循環座標になるので、一定の量が1つ出ます。

    (2) は、その量を「あるベクトルの $z$ 成分」と読みます。特別なのは $z$ 軸ではなく、$bold(A)$ の作り方だけなので、ほかの成分も一定のはずです。一定のベクトルと $hat(bold(r))$ のなす角が変わらないことから、動く面がわかります。(3) は、その面を平らに広げ、面の中では力がはたらかないことを使います。
  ]
  #solve[
    #strong[(1)]　#strong[ベクトルポテンシャル]　原点からの距離が $r$、$z$ 軸からの角が $theta$ の点を通り、$z$ 軸を中心とする円を考えます。磁場は軸のまわりに対称なので、$bold(A)$ は、方位角の向きの成分 $A_phi (r, theta)$ だけにできます。$bold(A)$ を円にそって1周足したものは、円を通る磁束に等しくなります。

    半径 $r$ の球面のうち、円より上の部分（$z$ 軸の正の側）の面積は $2 pi r^2 (1 - cos theta)$ です。磁場の大きさ $Phi \/ (4 pi r^2)$ をかけると、磁束は $Phi (1 - cos theta) \/ 2$ です。円の長さは $2 pi r sin theta$ なので
    $ 2 pi r sin theta A_phi = Phi / 2 (1 - cos theta) quad "より" quad A_phi = (Phi (1 - cos theta)) / (4 pi r sin theta) $
    です。$theta -> 180 degree$ では、小さな円を1周した和が $Phi$ になります。これは、ソレノイドの中を通る磁束です。

    #strong[ラグランジアン]　速度の成分は、$r$ の向きが $dot(r)$、$theta$ の向きが $r dot(theta)$、方位角の向きが $r sin theta dot(phi)$ です。電場はないので、$g = q Phi \/ (4 pi)$ とおくと
    $ L &= 1 / 2 m v^2 + q bold(v) dot bold(A) \
      &= 1 / 2 m (dot(r)^2 + r^2 dot(theta)^2 + r^2 sin^2 theta dot(phi)^2) + g (1 - cos theta) dot(phi) $
    です。$L$ は $phi$ を含まないので、$phi$ は循環座標で、$partial L \/ partial dot(phi)$ が一定です。
    $ m r^2 sin^2 theta dot(phi) + g (1 - cos theta) = "一定" $

    #kotae[$A_phi = Phi (1 - cos theta) \/ (4 pi r sin theta)$（ほかの成分は0）。\ $g = q Phi \/ (4 pi)$ として、$m r^2 sin^2 theta dot(phi) + g (1 - cos theta)$ が一定。]

    #strong[(2)]　#strong[ベクトルを見つける]　$m r^2 sin^2 theta dot(phi)$ は、軸からの距離 $r sin theta$ に、方位角の向きの運動量をかけたもので、$bold(r) times m bold(v)$ の $z$ 成分です。$cos theta$ は $hat(bold(r))$ の $z$ 成分です。定数の $g$ を除くと、(1) は「$bold(r) times m bold(v) - g hat(bold(r))$ の $z$ 成分が一定」と読めます。

    軸をほかの向きに選んでも、同じことが言えるはずです。そこで、次のベクトルが一定だと見通しを立てます。
    $ bold(D) = bold(r) times m bold(v) - g hat(bold(r)) $

    #strong[運動方程式で確かめる]　運動方程式は $m dif bold(v) \/ upright(d) t = q bold(v) times bold(B) = (g \/ r^3) bold(v) times bold(r)$ です。$bold(v) times m bold(v) = bold(0)$ なので
    $ dif / (dif t) (bold(r) times m bold(v)) = g / r^3 bold(r) times (bold(v) times bold(r)) = g / r^3 (r^2 bold(v) - (bold(r) dot bold(v)) bold(r)) $
    です（ベクトル三重積の公式）。いっぽう、$dif r \/ upright(d) t = bold(r) dot bold(v) \/ r$ なので
    $ (dif hat(bold(r))) / (dif t) = upright(d) / (dif t) (bold(r) / r) = bold(v) / r - ((bold(r) dot bold(v)) bold(r)) / r^3 $
    です。これに $g$ をかけると、上の式の右辺と同じです。したがって $dif bold(D) \/ upright(d) t = bold(0)$ で、$bold(D)$ は一定です。この計算では軸を選んでいないので、$bold(D)$ の3つの成分が、どれも一定です。

    #strong[面の形]　$bold(r) times m bold(v)$ は $hat(bold(r))$ に垂直なので、$bold(D) dot hat(bold(r)) = -g$ です。$hat(bold(r))$ と、一定のベクトル $-bold(D)$ との内積が、いつも $g$ です。$abs(bold(D))$ も一定なので、2つのなす角 $psi$ は変わりません。つまり、粒子は、原点を頂点とし、$-bold(D)$ の向きを軸とする、1つの円錐の面の上だけを動きます。

    開きの角 $psi$ を求めます。$ell = abs(bold(r) times m bold(v))$ とすると、$bold(D)$ は互いに垂直な2つのベクトルの和なので、$abs(bold(D))^2 = ell^2 + g^2$ です。$bold(D)$ と $g$ が一定なので、$ell$ も一定です。
    $ cos psi = g / sqrt(ell^2 + g^2) quad "より" quad tan psi = ell / g $
    磁場の力は仕事をしないので、速さ $v$ は一定です。最も近づいたとき、速度は $bold(r)$ に垂直なので、$ell = m v r_"min"$ です。

    #kotae[一定のベクトルは $bold(D) = bold(r) times m bold(v) - g hat(bold(r))$。粒子は、原点を頂点、$-bold(D)$ を軸とする円錐の面の上を動く。軸と面のなす角 $psi$ は $tan psi = m v r_"min" \/ g = 4 pi m v r_"min" \/ (q Phi)$。]

    #strong[(3)]　#strong[平らに広げる]　円錐の面を切り開いて平らにしても、面の上の長さは変わりません。平らにした図で、原点からの距離は $r$ のままです。最も近づいた点から測った角を $alpha$ とします。

    まず、$r$ の変わり方を求めます。$r^2 = bold(r) dot bold(r)$ を2回微分します。力は $bold(r)$ に垂直なので、次のとおりです。
    $ dif / (dif t) r^2 = 2 bold(r) dot bold(v), quad (dif^2) / (dif t^2) r^2 = 2 v^2 + 2 bold(r) dot (dif bold(v)) / (dif t) = 2 v^2 $
    最も近づいた時刻を $t = 0$ とすると、$r^2 = r_"min"^2 + v^2 t^2$ です。

    次に、角の変わり方です。$ell$ は、$m r$ に、$bold(r)$ に垂直な速度の成分をかけたものです。その成分は、平らにした図では $r dif alpha \/ upright(d) t$ なので、$m r^2 dif alpha \/ upright(d) t = m v r_"min"$ です。$r^2$ を入れて積分すると
    $ (dif alpha) / (dif t) = (v r_"min") / (r_"min"^2 + v^2 t^2) quad "より" quad tan alpha = (v t) / r_"min" $
    です。$r cos alpha = r_"min"$ となるので、道すじは、原点から $r_"min"$ だけ離れた直線です（図2(b)）。力 $q bold(v) times bold(B)$ は、面の中にある $bold(v)$ と $hat(bold(r))$ の両方に垂直で、面に垂直な向きにしかはたらきません。だから、面の中ではまっすぐ進みます。

    #strong[回転の数]　$t$ が $-infinity$ から $infinity$ まで変わると、$alpha$ は $-90 degree$ から $90 degree$ まで、合わせて $180 degree$ 変わります。円錐の上で軸のまわりに1回転すると、頂点から距離 $r$ の点は、半径 $r sin psi$ の円を1周します。その長さ $2 pi r sin psi$ は、平らにした図では、半径 $r$ の弧なので、角は $2 pi sin psi$ です。したがって、回転の数は次のとおりです。
    $ pi / (2 pi sin psi) = 1 / (2 sin psi) = 1 / 2 sqrt(1 + g^2 / ell^2) $

    #zu([2], fig2, [$sin psi = 1 \/ 3$（1回転半）の場合。(a) 円錐の向こう側にある部分は点線。(b) 円錐を内側から見て広げたもの。青い扇形が、1回転分。直線の左右の残りは、4分の1回転ずつ。(c) 1回転半すると、来るときと去るときで、軸の反対側になる。])

    #strong[電子の数値]　電子の電荷は負なので、$g < 0$ です。円錐の軸は $bold(D)$ の向きに変わりますが、角と回転の数は $abs(g)$ で決まります。1回転半なら $sin psi = 1 \/ 3$ で、$1 + g^2 \/ ell^2 = 9$ から $abs(g) \/ ell = sqrt(8)$ です。
    $ abs(g) = (1.6 times 10^(-19) times 1.0 times 10^(-4)) / (4 pi) approx 1.27 times 10^(-24) "J·s", quad ell = abs(g) / sqrt(8) approx 4.5 times 10^(-25) "J·s" $
    $ r_"min" = ell / (m v) = (4.5 times 10^(-25)) / (9.1 times 10^(-31) times 1.0 times 10^7) approx 4.9 times 10^(-2) "m" $

    #strong[進む向き]　遠くでは、粒子は円錐の面にそって、ほとんどまっすぐ原点へ向かって来て、面にそってまっすぐ去ります。$sin 19.5 degree = 1 \/ 3$ なので $psi = 19.5 degree$ です。1回転半すると、去る場所は、来た場所の、軸をはさんだ反対側です（図2(c)）。原点から見た2つの場所のあいだの角は $2 psi = 39 degree$ です。来るときは原点へ向かい、去るときは原点から離れるので、進む向きの変化は
    $ 180 degree - 2 psi = 141 degree $
    です。粒子は、来たほうへ大きくはね返されます。

    #kotae[平らにすると直線。回転の数は $sqrt(1 + g^2 \/ ell^2) \/ 2$（$ell = m v r_"min"$）。\ 電子では $r_"min" = 4.9$~cm で1回転半し、進む向きは $141 degree$ 変わる。]
  ]
  #verify(
    unit: [$g = q Phi \/ (4 pi)$ は C·T·m² で、1 T = 1 N·s/(C·m) から N·m·s = J·s です。$m v r_"min"$ と同じ単位なので、$ell \/ g$ には単位がありません。],
    limit: [$Phi -> 0$ では $psi -> 90 degree$ で、円錐は平面になります。回転の数は $1 \/ 2$、進む向きの変化は0で、まっすぐ飛ぶ粒子に戻ります。],
    number: [磁場が弱いとき、進む向きの変化は、力積からも見積もれます。直線の上を飛ぶとして、力の大きさ $g v r_"min" \/ r^3$ を時間で足すと $2 g \/ r_"min"$ です。$m v$ で割ると $2 g \/ ell$ です。円錐から出る $180 degree - 2 psi$ も、$ell >> g$ では $2 g \/ ell$（ラジアン）で、一致します。],
  )
  #pitfall[
    #slip([原点から広がる場なので、角運動量 $bold(r) times m bold(v)$ が一定だとする], [磁場は $hat(bold(r))$ の向きでも、力は $bold(v) times bold(B)$ の向きで、中心を向きません。一定なのは、角運動量の大きさだけです。], [道すじが1つの平面の上になります。$bold(r) times m bold(v)$ の微分が0にならないことで気づけます。])
    #slip([$A_phi$ を作るとき、円を通る磁束に、全部の $Phi$ を使う], [円より上の球面を通るのは、磁束の一部だけです。], [$A_phi = Phi \/ (2 pi r sin theta)$ となり、一定の量が $m r^2 sin^2 theta dot(phi) + 2 g$ になります。$theta$ による項がなく、磁場の影響がないことになるので、気づけます。])
    #slip([切り開いた図の $180 degree$ を、軸のまわりの角と取りちがえる], [平らにすると、1回転分の扇形の角は $2 pi sin psi$ で、$2 pi$ より小さくなります。], [磁場の強さによらず、いつも半回転になってしまいます。])
  ]
  #further[
    磁場が強くなるほうへ進む粒子が、向きを変えて戻ってくる性質は、強い磁場で粒子を閉じこめる装置に使われます（第60巻第4節「荷電粒子のドリフト」）。
  ]
]
