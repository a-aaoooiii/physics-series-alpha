#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// T/T0 = 1/M(1, cos(θ0/2))（M は、相加平均と相乗平均をくり返して近づく値）。検算で、(1) の積分と一致することを確かめてある
#let ratio(q) = {
  let (x, y) = (1.0, calc.cos(q / 2))
  for _ in range(12) { (x, y) = ((x + y) / 2, calc.sqrt(x * y)) }
  1 / x
}

// 図1：左 U/(mgℓ) = 1 − cos θ（実線）と放物線 θ²/2（破線）。同じ θ0 = 120° から離したときの運動エネルギーの差。右 T/T0
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let dot = (paint: c.sub, thickness: 0.4pt, dash: "dotted")
  let sx = 1.1
  let sy = 1.35
  let q0 = 2 * calc.pi / 3
  let q1 = 0.95
  line((-2.6 * sx, 0), (2.65 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.2), (0, 2.45 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.65 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$theta$])
  content((0, 2.45 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[ポテンシャルエネルギー])
  // それぞれの力学的エネルギーの線
  line((-q0 * sx, 1.5 * sy), (q0 * sx, 1.5 * sy), stroke: (paint: c.blue, thickness: 0.5pt, dash: "dotted"))
  line((-q0 * sx, q0 * q0 / 2 * sy), (q0 * sx, q0 * q0 / 2 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  fplot(q => q * q / 2, -2.16, 2.16, sx: sx, sy: sy, stroke: (paint: c.sub, thickness: 0.9pt, dash: "dashed"))
  fplot(q => 1 - calc.cos(q), -2.45, 2.45, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.4pt))
  line((q0 * sx, 0), (q0 * sx, q0 * q0 / 2 * sy), stroke: dot)
  line((q0 * sx, -0.06), (q0 * sx, 0.06), stroke: st)
  content((q0 * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$theta_0$])
  // 同じ θ での運動エネルギー
  line((q1 * sx, (1 - calc.cos(q1)) * sy), (q1 * sx, 1.5 * sy), stroke: (paint: c.blue, thickness: 0.9pt), mark: (start: "stealth", end: "stealth", fill: c.blue, scale: 0.4))
  line((-q1 * sx, q1 * q1 / 2 * sy), (-q1 * sx, q0 * q0 / 2 * sy), stroke: (paint: c.sub, thickness: 0.9pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.4))
  content((q1 * sx - 0.07, 1.02 * sy), anchor: "east", lab(size: 8pt, fill: c.blue)[$K$])
  content((-q1 * sx + 0.07, 1.25 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[$K$])
  content((2.42 * sx, 1.6 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[振り子])
  content((2.2 * sx, 2.28 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[放物線])
  // 右：T/T0
  let ox = 5.5
  let tx = 4.1 / 150
  let ty = 2.3
  let yy(r) = (r - 1) * ty
  line((ox - 0.2, 0), (ox + 160 * tx + 0.2, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((ox, -0.2), (ox, yy(2.3)), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((ox + 160 * tx + 0.26, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$theta_0$])
  content((ox, yy(2.3) + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$T \/ T_0$])
  for (d, l) in ((60, [$60 degree$]), (90, [$90 degree$]), (120, [$120 degree$])) {
    line((ox + d * tx, -0.06), (ox + d * tx, 0.06), stroke: st)
    content((ox + d * tx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, l))
  }
  for (r, l) in ((1, [$1$]), (1.5, [$1.5$]), (2, [$2$])) {
    line((ox - 0.06, yy(r)), (ox + 0.06, yy(r)), stroke: st)
    content((ox - 0.12, yy(r)), anchor: "east", lab(size: 8pt, fill: c.sub, l))
  }
  curve(d => (ox + d * tx, yy(1 / calc.cos(d / 2 * 1deg))), 0, 124, stroke: (paint: c.sub, thickness: 0.9pt, dash: "dashed"))
  curve(d => (ox + d * tx, yy(1 + calc.pow(d * calc.pi / 180, 2) / 16)), 0, 150, stroke: (paint: c.orange, thickness: 1.1pt, dash: "dotted"))
  curve(d => (ox + d * tx, yy(ratio(d * 1deg))), 0, 150, stroke: (paint: c.blue, thickness: 1.4pt))
  content((ox + 110 * tx, yy(2.02)), anchor: "east", lab(size: 8pt, fill: c.sub)[上限 $1 \/ cos (theta_0 \/ 2)$])
  content((ox + 152 * tx, yy(1.77)), anchor: "west", lab(size: 8pt, fill: c.blue)[正しい値])
  content((ox + 152 * tx, yy(1.42)), anchor: "west", lab(size: 8pt, fill: c.orange)[2次の式])
})

#solution([2], level: "hatten", title: [振り子の周期は、どれだけ延びるか], aim: [解けない運動方程式でも、エネルギー保存から時間を位置の積分で書き、積分を上下からはさんだり展開したりして、単振動からのずれを量として出すこと。], fuda: "3-2, 3-5, 3-11", back: [第2節のエネルギー保存の式から時刻を求める方法、第5節の振り子の周期、第11節の谷の形と微小振動の近似])[
  #plan[
    振り子の方程式 $theta'' = -(g \/ ell) sin theta$ は、よく知っている関数では解けません。けれども、力学的エネルギー保存則から「角 $theta$ での速さ」はわかるので、変数分離で「かかる時間」を $theta$ の積分に書けます。

    離した点では速さが0で、積分する関数が限りなく大きくなります。これを消す置換を探すのが (1) です。(2) では、積分する関数そのものを上下からはさみ、小さい $p$ について展開します。(3) は、延びた割合が、そのまま時計の遅れの割合になることを使います。
  ]
  #solve[
    #strong[(1)]　おもりの質量を $m$ とします。おもりの速さは $ell abs(theta')$、いちばん低い点からの高さは $ell (1 - cos theta)$ です。角 $theta_0$ で速さが0なので、力学的エネルギー保存則は
    $ 1 / 2 m ell^2 (theta')^2 + m g ell (1 - cos theta) = m g ell (1 - cos theta_0) $
    です。$(theta')^2$ について解き、半角の形 $cos theta = 1 - 2 sin^2 (theta \/ 2)$ を使うと、1 どうしが消えて
    $ (theta')^2 = (2 g) / ell (cos theta - cos theta_0) = (4 g) / ell (p^2 - sin^2 theta / 2) $
    です。速さは $abs(theta)$ だけで決まるので、$theta_0$ から0まで、0から $-theta_0$ まで、と4つに分けた区間にかかる時間は、どれも同じです。そこで、0から $theta_0$ までの時間を求めて4倍します。

    $theta_0$ ちょうどでは $theta' = 0$ で、割り算ができません（$theta = theta_0$ のまま動かない関数もエネルギーの式を満たしますが、運動方程式では、そこでの $theta''$ が0ではないので捨てます）。$theta_0$ より少し小さい $theta_1$ までの時間を変数分離で求めると
    $ t_1 = 1 / 2 sqrt(ell / g) integral_0^(theta_1) (dif theta) / sqrt(p^2 - sin^2 (theta \/ 2)) $
    です。この区間では $sin (theta \/ 2)$ が0から $p$ の手前まで変わるので、$sin (theta \/ 2) = p sin u$（$0 <= u < pi \/ 2$）とおけます。根号は
    $ sqrt(p^2 - p^2 sin^2 u) = p cos u $
    となって外れます。また、両辺を $u$ で微分すると $(1 \/ 2) cos (theta \/ 2) (dif theta \/ upright(d) u) = p cos u$ で、$cos (theta \/ 2) = sqrt(1 - p^2 sin^2 u)$ なので
    $ (dif theta) / (dif u) = (2 p cos u) / sqrt(1 - p^2 sin^2 u) $
    です。2つを入れると、限りなく大きくなる原因だった $p cos u$ が約分できて
    $ t_1 = sqrt(ell / g) integral_0^(u_1) (dif u) / sqrt(1 - p^2 sin^2 u) $
    です（$u_1$ は $theta_1$ にあたる $u$）。$p < 1$ なので、積分する関数は $u = pi \/ 2$ でも有限です。$theta_1 -> theta_0$ とすると $u_1 -> pi \/ 2$ で、$t_1$ は1往復の4分の1の時間に近づきます。これを4倍すると、求める式になります。

    #kotae[エネルギー保存の式を変数分離し、$sin (theta \/ 2) = p sin u$ と置換すると、$T \/ 4 = sqrt(ell \/ g) integral_0^(pi \/ 2) dif u \/ sqrt(1 - p^2 sin^2 u)$。]

    #strong[(2)]　$0 < u < pi \/ 2$ では $0 < sin^2 u < 1$ なので、根号の中は $1 - p^2$ より大きく1より小さい値です。$1 - p^2 = cos^2 (theta_0 \/ 2)$ なので
    $ 1 < 1 / sqrt(1 - p^2 sin^2 u) < 1 / (cos (theta_0 \/ 2)) $
    です。0から $pi \/ 2$ まで積分すると、積分は $pi \/ 2$ より大きく、$pi \/ 2$ の $1 \/ cos (theta_0 \/ 2)$ 倍より小さくなります。$4 sqrt(ell \/ g)$ をかけると、$4 sqrt(ell \/ g) dot pi \/ 2 = T_0$ なので
    $ T_0 < T < T_0 / (cos (theta_0 \/ 2)) $
    です。次に、$theta_0$ が小さいときの式を求めます。$p$ も小さいので、$w = p^2 sin^2 u$ は1よりずっと小さく、1次の近似 $(1 - w)^(-1 \/ 2) approx 1 + w \/ 2$ が使えます。
    $ T approx 4 sqrt(ell / g) integral_0^(pi \/ 2) (1 + p^2 / 2 sin^2 u) dif u $
    $sin^2 u = (1 - cos 2 u) \/ 2$ から $integral_0^(pi \/ 2) sin^2 u dif u = pi \/ 4$ なので、右辺は $4 sqrt(ell \/ g) dot (pi \/ 2)(1 + p^2 \/ 4)$ です。$p = sin (theta_0 \/ 2) approx theta_0 \/ 2$ から $p^2 approx theta_0^2 \/ 4$ なので（ずれは $theta_0^4$ の程度）、次の式になります。
    $ T / T_0 approx 1 + p^2 / 4 approx 1 + theta_0^2 / 16 $

    延びる理由は、谷の形にあります。ポテンシャルエネルギーは $m g ell (1 - cos theta)$ で、谷の底の近くでは放物線 $m g ell theta^2 \/ 2$ に重なりますが、離れるにつれて放物線より平たくなります。2つの差 $theta^2 \/ 2 - (1 - cos theta)$ は、微分すると $theta - sin theta$ なので（$theta > 0$ で正）、$theta$ とともに広がり続けます。

    そこで、同じ $theta_0$ から離したときの、途中の角 $theta$ での運動エネルギーを比べます。これは $theta_0$ と $theta$ でのポテンシャルエネルギーの差で、振り子のほうが放物線より小さくなります（図1の左）。放物線の谷なら、振れ幅によらず周期は $T_0$ です。振り子は、どの角でもそれより遅く動くので、周期が $T_0$ より長くなるのです。

    #zu([1], fig1, [左：振り子のポテンシャルエネルギー（実線）と、谷の底で重なる放物線（破線）。同じ $theta_0$ から離すと、途中の角での運動エネルギー $K$（矢印）は、振り子のほうが小さい。右：$T \/ T_0$ の正しい値（実線）、2次の式（点線）、(2) の上限（破線）。])

    #kotae[$1 < T \/ T_0 < 1 \/ cos (theta_0 \/ 2)$。$theta_0$ が小さいとき $T \/ T_0 approx 1 + theta_0^2 \/ 16$。\
    谷が放物線より平たく、どの角でも放物線の単振動より遅く動くので、周期が延びる。]

    #strong[(3)]　延びる割合を $delta = theta_0^2 \/ 16$ と書くと、$theta_0 = 0.10$~rad では
    $ delta = 0.10^2 / 16 = 6.25 times 10^(-4) $
    です。1日に往復する回数は $86400 \/ T$ で、時計は1往復ごとに $T_0$ だけ進むので、1日に進む時間は $86400 times T_0 \/ T approx 86400 (1 - delta)$ です。遅れは
    $ 86400 times 6.25 times 10^(-4) = 54 "s" $
    です。$theta_0 = 0.080$~rad では $delta = 0.0064 \/ 16 = 4.0 times 10^(-4)$ で、遅れは約 35 s です。差は
    $ 86400 times (6.25 - 4.0) times 10^(-4) approx 19 "s" $
    で、振れが小さくなると、時計は前より1日に約 19 s ぶん速く進みます。小さな角でも周期は振れ幅で変わるので、正確な時計には、振れ幅を小さく、しかも一定に保つ工夫が要ります。

    $90 degree$ は $pi \/ 2$~rad なので、2次の式では
    $ T / T_0 approx 1 + 1 / 16 (pi / 2)^2 = 1 + pi^2 / 64 approx 1.154 $
    です。正しい値 1.180 より 0.026 小さく、割合では約 2% のずれです。

    #kotae[0.10 rad では1日に約 54 s 遅れる。0.080 rad に減ると、遅れは約 19 s 小さくなる（約 35 s）。\
    $90 degree$ では 1.154 で、正しい値 1.180 より約 2% 小さい。]
  ]
  #verify(
    unit: [(1) の積分は単位のない数で、$sqrt(ell \/ g)$ の単位は $sqrt("m" \/ ("m/s"^2)) = "s"$ なので、$T$ は時間です。$theta_0^2 \/ 16$ も、角を rad で測れば単位のない数です。],
    limit: [$theta_0 -> 0$ では $p -> 0$ で、積分が $pi \/ 2$ になり、$T -> T_0$ です。$theta_0 -> pi$ では $p -> 1$ で、積分する関数が $1 \/ cos u$ に近づき、$T$ は限りなく長くなります。真上は不安定な平衡点で、その近くではほとんど動かないからです。],
    number: [2次の式 $1 + theta_0^2 \/ 16$ は、(2) の上限を2次まで展開した $1 + theta_0^2 \/ 8$ より小さく、はさんだ範囲に入っています。$90 degree$ の 1.180 も、上限 $1 \/ cos 45 degree = 1.414$ より小さい値です。],
  )
  #pitfall[
    - (2) で、$p approx theta_0$ とする（半角を忘れる）誤り：$1 + theta_0^2 \/ 4$ となり、(3) の遅れは4倍の約 216 s になります。(2) で示した上限 $1 \/ cos (theta_0 \/ 2) approx 1 + theta_0^2 \/ 8$ をこえてしまうことで気づけます。
    - (1) で、0から $theta_0$ までの時間を半周期とする誤り：$T$ が半分になります。$theta_0 -> 0$ として、$2 pi sqrt(ell \/ g)$ に戻るかを確かめると気づけます。
    - (3) で「周期が長いのだから、時計は進む」とする誤り：周期が長いと、1日に往復する回数が減り、1往復ごとに進める時刻の合計も減ります。1往復の時間が2倍になった時計を思いうかべると、針は半分しか進まず、遅れるとわかります。
  ]
  #further[
    次の4次の項まで求めると、$T \/ T_0 approx 1 + theta_0^2 \/ 16 + 11 theta_0^4 \/ 3072$ です。$90 degree$ では 1.176 になり、正しい値とのずれは約 0.4% に減ります。大きな角では項をいくつ足しても近づき方が遅く、$170 degree$ では正しい値が約 2.44 倍にもなります。
  ]
]
