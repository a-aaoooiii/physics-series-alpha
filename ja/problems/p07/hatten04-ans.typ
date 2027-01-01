#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：長さの単位を κ/E とする。境は横座標 X（ビームの進む向き）で ρ² = 4(X + 1)。軌道は 1/r = sin ψ/b − (1 − cos ψ)/(2b²)
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.55
  let xmax = 5.6
  // 入れない領域（断面）
  let bd = range(0, 61).map(i => { let y = -calc.sqrt(4 * (xmax + 1)) + 2 * calc.sqrt(4 * (xmax + 1)) * i / 60; ((y * y / 4 - 1) * s, y * s) })
  line(..bd, close: true, fill: c.red-l, stroke: none)
  line(..bd, stroke: (paint: c.red, thickness: 1.4pt))
  line((-6.2 * s, 0), (xmax * s + 0.3, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  // 軌道（上半分）
  let orb(b) = {
    let u(t) = calc.sin(t) / b - 0.5 / (b * b) * (1 - calc.cos(t))
    let tout = 2 * calc.atan(2 * b)
    let pts = ()
    for i in range(1, 400) {
      let t = tout * i / 400
      let r = 1 / u(t)
      let X = -r * calc.cos(t)
      let Y = r * calc.sin(t)
      if X > -6.0 and X < xmax and Y < 5.9 { pts.push((X * s, Y * s)) }
    }
    line(..pts, stroke: (paint: c.blue, thickness: 0.9pt))
  }
  for b in (0.12, 0.4, 0.8, 1.3, 1.9, 2.6, 3.4) { orb(b) }
  circle((0, 0), radius: 0.08, fill: c.red, stroke: none)
  content((0.1, -0.06), anchor: "north-west", lab(size: 8.5pt, fill: c.red)[O])
  content((3.3 * s, -1.35 * s), lab(size: 8.5pt, fill: c.red)[粒子の来ない領域])
  // 正面と真横の距離
  let th = (paint: c.ink, thickness: 0.6pt)
  line((0, -0.02), (0, -2 * s), stroke: th, mark: (end: "stealth", fill: c.ink, scale: 0.35))
  content((-0.1, -2 * s - 0.05), anchor: "north-east", lab(size: 8pt)[真横 $2 kappa \/ E$])
  line((-0.02, 0), (-s, 0), stroke: th, mark: (end: "stealth", fill: c.ink, scale: 0.35))
  content((-s - 0.08, -0.08), anchor: "north-east", lab(size: 8pt)[正面 $kappa \/ E$])
  arr((-6.2 * s, 4.6 * s), (-4.6 * s, 4.6 * s), color: c.blue, w: 1.1pt)
  content((-5.4 * s, 4.75 * s), anchor: "south", lab(size: 8pt, fill: c.blue)[ビーム])
})

#solution([4], level: "hatten", title: [α 粒子が、けっして入れない領域], aim: [遠くでの条件を正しく選んで軌道を1本の式にし、衝突径数を動かしたときの最大を調べて、軌道の集まり全体の性質を読むこと。], fuda: "7-9, 7-10, 6-6", back: [第9節の衝突径数と角運動量、第10節の反発するクーロン力の軌道、第6巻第6節の距離の逆数で書いた軌道の式と、焦点から測った放物線の式])[
  #plan[
    (1) の式は、右辺が定数の単振動の式と同じ形です。解に含まれる2つの定数を、遠くでの2つの条件で決めます。$psi -> 0$ で $r -> infinity$ になることと、そのとき粒子が速さ $v_0$ で近づいてくることです。

    (2) では見方を変え、$psi$ のほうを止めて、$1 \/ b$ を変数と見ます。すると $1 \/ r$ は $1 \/ b$ の2次式なので、その最大が、いちばん近づける距離を決めます。

    (3) は境の式に数値を入れます。理由は、遠くを通る粒子がわずかに曲がり、その小さな角が、長い距離のあいだに大きなずれになることから考えます。
  ]
  #solve[
    #strong[(1)]　右辺の定数を左辺に移して、1つの変数にまとめます。$A = m kappa \/ L^2$、$w = u + A$ とおくと、軌道の式は
    $ (dif^2 w) / (dif psi^2) = -w $
    となり、単振動の式と同じ形です。$w$ は $cos psi$ と $sin psi$ の定数倍の和なので、$u = w - A$ は次のように書けます。
    $ u = B cos psi + C sin psi - A quad (B "と" C "は定数") $

    #strong[1つ目の条件]。$psi -> 0$ で粒子は限りなく遠く、$u -> 0$ です。$psi = 0$ を入れると $B - A = 0$ で、$B = A$ です。

    #strong[2つ目の条件]。遠くでは、粒子は O に向かってほぼまっすぐ近づくので、$upright(d) r \/ upright(d) t -> -v_0$ です。与えられた式 $upright(d) r \/ upright(d) t = -(L \/ m) (upright(d) u \/ upright(d) psi)$ から、$psi = 0$ での $u$ の傾きが決まります。遠くでの角運動量は $L = m v_0 b$ なので
    $ (dif u) / (dif psi) = (m v_0) / L = 1 / b quad (psi = 0) $
    です。一方、$u$ の式を微分して $psi = 0$ とすると $C$ が残るので、$C = 1 \/ b$ です。

    最後に $A$ を書き直します。$E = (1 \/ 2) m v_0^2$ から $m v_0^2 = 2 E$ なので
    $ A = (m kappa) / L^2 = (m kappa) / (m^2 v_0^2 b^2) = kappa / (2 E b^2) $
    です。$B$、$C$、$A$ を $u$ の式に入れると、示したい式になります。
    $ 1 / r = (sin psi) / b - kappa / (2 E b^2) (1 - cos psi) $

    #kotae[解 $u = B cos psi + C sin psi - A$ に、$psi -> 0$ での $u -> 0$（$B = A$）と傾き $1 \/ b$（$C = 1 \/ b$）を入れ、$A = kappa \/ (2 E b^2)$ とすると、示したい式になる。]

    #strong[(2)]　#strong[いちばん近づける距離]。$psi$ を決めて、$beta = 1 \/ b$（$beta > 0$）を変数と見ます。
    $ 1 / r = beta sin psi - kappa / (2 E) (1 - cos psi) beta^2 $
    $0 < psi < pi$ では $sin psi > 0$、$1 - cos psi > 0$ なので、右辺は上に凸の2次式です。平方完成すると、$1 \/ r$ がいちばん大きくなるのは
    $ beta = (E sin psi) / (kappa (1 - cos psi)) $
    のときです。最大の値は、2次式 $P beta - Q beta^2$（$Q > 0$）の最大が $P^2 \/ (4 Q)$ であることから求まります。$sin^2 psi = (1 - cos psi)(1 + cos psi)$ を使って約分します。
    $ (sin^2 psi) / (4 dot (kappa \/ (2 E)) (1 - cos psi)) = (E (1 + cos psi)) / (2 kappa) $

    $1 \/ r$ がこの値以下なので、どんな $b$ の粒子でも、角 $psi$ の向きでは次の距離より近づけません。
    $ r >= (2 kappa \/ E) / (1 + cos psi) $
    等号になる $b$ が1つあるので、限界の距離はちょうど右辺の値です。

    #strong[境の形]。焦点を原点とする極座標では、離心率 $e$ の円錐曲線は $r = p \/ (1 + e cos psi)$ と書けます。境の式は、これを $e = 1$、$p = 2 kappa \/ E$ としたものなので、O を焦点とする放物線です。

    直交座標でも確かめます。ビームの進む向きの座標を $X$、軸からの距離を $s$ とします。
    $ X = -r cos psi, quad s = r sin psi, quad r^2 = X^2 + s^2 $
    境の式の分母をはらうと $r - X = 2 kappa \/ E$ です。$r = X + 2 kappa \/ E$ の両辺を2乗し、$X^2$ を消します。
    $ X^2 + s^2 = (X + (2 kappa) / E)^2, quad s^2 = (4 kappa) / E (X + kappa / E) $
    頂点は O の手前 $kappa \/ E$ の点で、ビームの進む向きに開いています。粒子のやってくる様子は、軸のまわりにどの向きでも同じなので、境の全体は、この放物線を軸のまわりに回した面です（図2）。

    #zu([2], fig2, [粒子の入れない領域の断面（赤）と、いろいろな衝突径数の軌道（青）。長さは $kappa \/ E$ を単位にした。どの軌道も、境に1回だけ触れて、外へ離れていく。])

    #strong[境の外側の点]。角 $psi$、距離 $r$ の点を通る軌道は、$beta$ の2次方程式
    $ kappa / (2 E) (1 - cos psi) beta^2 - beta sin psi + 1 / r = 0 $
    の正の解に対応します。境の外側では、$1 \/ r$ が最大の値より小さいので、2次関数のグラフを頂点より低い高さで切ることになり、解は2つあります。係数の符号から、2つの解の和も積も正なので、解は2つとも正です。したがって、衝突径数の異なる2つの軌道が通ります。境の上では、2つが重なって1つになります。

    #kotae[限界の距離は $r = (2 kappa \/ E) \/ (1 + cos psi)$。O を焦点、O の手前 $kappa \/ E$ を頂点とし、進む向きに開く放物線を軸のまわりに回した面。\ 境の外側の点には、2つの軌道が通る。]

    #strong[(3)]　境の式 $r = (2 kappa \/ E) \/ (1 + cos psi)$ に角を入れます。真横（$psi = pi \/ 2$）では $cos psi = 0$ なので $2 kappa \/ E$ で、約 $9.1 times 10^(-14)$~m です。正面（$psi = 0$）では $cos psi = 1$ なので、ちょうど $kappa \/ E = 4.56 times 10^(-14)$~m で、真横の半分です。

    O の後ろ $X = D = 1.0 times 10^(-10)$~m での影の半径は、$s^2 = (4 kappa \/ E)(D + kappa \/ E)$ から求めます。$kappa \/ E$ は $D$ の約 $1 \/ 2000$ なので、かっこの中は $D$ とみなせます。
    $ s approx sqrt((4 kappa D) / E) = sqrt(4 times 4.56 times 10^(-14) times 1.0 times 10^(-10)) approx 4.3 times 10^(-12) "m" $
    正面で近づける距離の約 94 倍で、原子の半径の約 4% にあたります。

    #strong[影が太くなる理由]。衝突径数が $kappa \/ E$ よりずっと大きい粒子は、原子核にほとんど近づかず、わずかに外側へ曲がるだけです。曲がる角は、$tan(theta \/ 2) = kappa \/ (2 E b)$ の小さな角の近似から、$theta approx kappa \/ (E b)$ です。

    曲がる角は小さくても、曲がったあとに長い距離 $D$ を進むと、ずれは $theta D$ まで育ちます。後ろの距離 $D$ のところで、この粒子の軸からの距離は、およそ
    $ b + (kappa D) / (E b) $
    です。$b$ を小さくすると、1つ目の項は減りますが、強く曲がるので2つ目の項が増えます。そのため、どんな $b$ を選んでも、ある値より軸に近づけません。

    2つの正の数 $c$、$d$ の和は $c + d = (sqrt(c) - sqrt(d))^2 + 2 sqrt(c d)$ と書けるので、積が一定なら、等しいときにいちばん小さくなります。ここでは $b = sqrt(kappa D \/ E) approx 2.1 times 10^(-12)$~m のときで、和は $2 sqrt(kappa D \/ E)$ となり、上の影の半径と一致します。

    影のふちに来る粒子は、原子核から $kappa \/ E$ の約 47 倍も離れたところを通っています。影の太さを決めているのは、近づける距離ではなく、わずかな曲がりが育つ長い距離です。

    #kotae[真横は約 $9.1 times 10^(-14)$~m、影の半径は約 $4.3 times 10^(-12)$~m。\ 遠くを通る粒子のわずかな曲がりが、後ろの長い距離のあいだに大きなずれに育つので、影は太くなる。]
  ]
  #verify(
    unit: [$kappa \/ E$ は $("J" dot "m") \/ "J" = "m"$ なので、限界の距離も長さです。(1) の右辺は、$1 \/ b$ も $kappa \/ (E b^2)$ も 1/m で、左辺の $1 \/ r$ とそろいます。],
    limit: [(1) で $kappa -> 0$（力がない）とすると $r sin psi = b$ で、軸から距離 $b$ の直線になります。正面（$psi -> 0$）では限界の距離が $kappa \/ E$ で、まっすぐ向かってきた粒子が、運動エネルギーをすべて使って止まる距離（$E = kappa \/ r$）と一致します。真後ろ（$psi -> pi$）では限りなく大きくなります。],
    number: [粒子が去る向き $psi_"out"$ は、(1) の右辺がもう一度0になる角です。$sin psi \/ (1 - cos psi) = 1 \/ tan(psi \/ 2)$ を使うと
      $ 1 / tan(psi_"out" \/ 2) = kappa / (2 E b), quad tan theta / 2 = kappa / (2 E b) quad (theta = pi - psi_"out") $
      となります。最も近い点から角を測って求めた、本編の散乱角の関係と同じです。],
  )
  #pitfall[
    #slip([遠くでの条件として、$psi = 0$ で $u = 0$ だけを使い、傾き $1 \/ b$ を決めない], [2階の式の解には、定数が2つあります。$u -> 0$ だけでは、どれだけ軸からずれて来たのかが入りません。], [$C$ が残ったままの式には、$kappa -> 0$ としたときに直線 $r sin psi = b$ に戻る保証がありません。力のない場合を試すと、$C = 1 \/ b$ でなければならないとわかります。])
    #slip([境を、半径 $kappa \/ E$ の球とする], [$kappa \/ E$ は、正面から来た粒子が止まる距離です。横や後ろの向きには、曲げられた粒子しか来られません。], [真横では $2 kappa \/ E$ で、すでに2倍です。また、球だとすると、すぐ後ろの軸の上に粒子が来るはずです。けれども、反発する力は、粒子をいつも軸から遠ざける向きに押すので、どの粒子もそこには来られません。])
  ]
  #further[
    力を引力に変えると、軌道は軸のほうへ集まり、入れない領域はなくなります。反発する力の影のふちには、となり合う軌道が重なるので、粒子が集まります。光でも同じことが起こり、虹の明るい帯はその例です。
  ]
]
