#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：上から見た、φ = 30° の衝突のあと。衝突の直後の速度 v₁、すべる向き u、摩擦力の向き、最後の速度。長さは V を単位に描く
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 4.0
  let ph = 30deg
  let v1 = (calc.pow(calc.sin(ph), 2), calc.sin(ph) * calc.cos(ph))
  let vf = (5 / 7 * v1.at(0) + 2 / 7, 5 / 7 * v1.at(1))
  let pt(a) = (a.at(0) * s, a.at(1) * s)
  line((-0.4, 0), (1.15 * s, 0), stroke: (paint: c.sub, thickness: 0.5pt))
  arr((0, 0), pt((1, 0)), color: c.sub, w: 1.1pt)
  content((s, -0.1), anchor: "north", lab(size: 8.5pt, fill: c.sub)[$(V, 0, 0)$])
  arr((0, 0), pt(v1), color: c.blue, w: 1.4pt)
  content((v1.at(0) * s - 0.12, v1.at(1) * s + 0.02), anchor: "south-east", lab(size: 8.5pt, fill: c.blue)[$bold(v)_1$])
  line(pt(v1), pt((1, 0)), stroke: (paint: c.red, thickness: 0.8pt, dash: "dashed"))
  arr(pt((0.6 * v1.at(0) + 0.4, 0.6 * v1.at(1))), pt((0.4 * v1.at(0) + 0.6, 0.4 * v1.at(1))), color: c.red, w: 1.2pt)
  arr((0, 0), pt(vf), color: c.green, w: 1.4pt)
  circle(pt(vf), radius: 0.055, fill: c.green, stroke: none)
  content((vf.at(0) * s + 0.12, vf.at(1) * s + 0.06), anchor: "south-west", lab(size: 8.5pt, fill: c.green)[すべり終わったあとの速度])
  content((0.78 * s, 0.17 * s), anchor: "south-west", lab(size: 8.5pt, fill: c.red)[摩擦力の向き])
  // 直角の印
  let e1 = (calc.sin(ph), calc.cos(ph))
  let n = (calc.cos(ph), -calc.sin(ph))
  let q = 0.16
  let P = pt(v1)
  line((P.at(0) - q * e1.at(0), P.at(1) - q * e1.at(1)), (P.at(0) - q * e1.at(0) + q * n.at(0), P.at(1) - q * e1.at(1) + q * n.at(1)), (P.at(0) + q * n.at(0), P.at(1) + q * n.at(1)), stroke: (paint: c.ink, thickness: 0.6pt))
  circle((0, 0), radius: 0.05, fill: c.ink, stroke: none)
})

// 図3：θ_f = arctan(5 tan φ/(7 tan²φ + 2))（実線）と、衝突の直後の向き 90° − φ（破線）
#let fig3 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.085
  let sy = 0.045
  let f(d) = { let t = calc.tan(d * 1deg); calc.atan(5 * t / (7 * t * t + 2)).deg() }
  rect((15 * sx, 0), (45 * sx, 90 * sy), fill: c.gray-l, stroke: none)
  xy-axes(x0: 0, x1: 90, y0: 0, y1: 90, sx: sx, sy: sy, xt: (15, 45, 60, 90), yt: (30, 60, 90), xl: [$phi.alt$（度）], yl: [角（度）])
  line((0, 90 * sy), (90 * sx, 0), stroke: (paint: c.orange, thickness: 1pt, dash: "dashed"))
  content((66 * sx, 27 * sy), anchor: "south-west", lab(size: 8pt, fill: c.orange)[衝突の直後 $90 degree - phi.alt$])
  fplot(f, 0, 89.9, sx: sx, sy: sy, n: 180, stroke: (paint: c.blue, thickness: 1.4pt))
  line((28.1 * sx, 0), (28.1 * sx, 33.7 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  circle((28.1 * sx, 33.7 * sy), radius: 0.06, fill: c.blue, stroke: none)
  content((28.1 * sx, 33.7 * sy + 0.1), anchor: "south", lab(size: 8pt, fill: c.blue)[最大 $33.7 degree$])
  content((28.1 * sx, 0.12), anchor: "south-west", lab(size: 8pt, fill: c.sub)[$28.1$])
  content((60 * sx, 7 * sy), anchor: "south-east", lab(size: 8pt, fill: c.blue)[$theta_f$])
})

#solution([1], level: "sogo", title: [2つの球の衝突を、突くところから曲がり終わるまで], aim: [転がりを角速度ベクトルで書き、重心の座標系での散乱と、すべりから転がりへの移り変わりを、1つの場面でつなぐこと。立場を選ぶと、どの段階も短い計算になることを確かめること。], fuda: "7", back: [第2節の転がり運動、第3節の角速度ベクトル、第5節のガリレイ変換、第6節の慣性力、第8節のコリオリ力、第9節の剛体球による散乱、第10節の輪の面積の数え方、第5巻第2節の弾性衝突])[
  #plan[
    段階ごとに、使う立場を選びます。突く場面と転がりは台の座標系で、重心の運動と、中心のまわりの回転に分けます。衝突は、2つの球の重心とともに動く座標系で見ます。同じ質量の2つの球は、そこでは同じ速さで向かい合い、同じ速さで離れていきます。

    衝突のあとは、球どうしがなめらかなので、回転はそのまま残ります。台に触れている点の速度に注目すると、摩擦力の向きがわかり、道筋・最後の速度・曲がる角が順に決まります。(8) は、回転座標系と加速する座標系の慣性力を、同じ場面で比べます。
  ]
  #solve[
    #strong[(1)]　突くときの力積の大きさを $J$ とします。中心の速さを $V$ とすると、運動量の変化から $M V = J$ です。

    中心のまわりのトルクは、力と高さ $h$ の積なので、角運動量の変化は $J h$ です。中心より上を前へ押すので、前へ転がる向きに回ります。直後の角速度を $omega$ とすると
    $ 2 / 5 M R^2 omega = J h = M V h, quad R omega = (5 h) / (2 R) V $
    です。すべらずに転がる条件は $V = R omega$ なので、$5 h \/ (2 R) = 1$、つまり $h = (2 \/ 5) R$ のとき、突かれた直後からこの条件が成り立ちます。

    #kotae[直後の回転は $R omega = (5 h \/ (2 R)) V$。$h = (2 \/ 5) R$ なら $V = R omega$ で、はじめからすべらない。]

    #strong[(2)]　$x$ の向きに転がる球では、いちばん上の点が $x$ の向きに動きます。右ねじの決まりで、角速度ベクトルは左向き、つまり $y$ の向きです。大きさは、すべらない条件から $V \/ R$ です。
    $ bold(omega) = (0, V / R, 0) $

    球の点の速度は、中心の速度と、中心から見た回る速度の和です。中心から見た回る速度は、中心からの位置 $bold(r)$ を使って $bold(omega) times bold(r)$ です。台に触れている点は、中心の真下の $bold(r) = -R bold(e)_z$ なので、速度は $bold(v) + bold(omega) times (-R bold(e)_z)$ です。$bold(e)_y times bold(e)_z = bold(e)_x$ を使うと
    $ bold(omega) times (-R bold(e)_z) = -V bold(e)_y times bold(e)_z = -V bold(e)_x, quad bold(v) + bold(omega) times (-R bold(e)_z) = V bold(e)_x - V bold(e)_x = bold(0) $
    となり、台に触れている点は、その瞬間に止まっています。

    #kotae[$bold(omega) = (0, V \/ R, 0)$。中心の速度 $V bold(e)_x$ と、回転による速度 $-V bold(e)_x$ の和で、$bold(0)$。]

    #strong[(3)]　重心は、2つの球の速度の平均の $(V \/ 2, 0, 0)$ で動きます。衝突の前後で運動量は保存されるので、重心の速度は変わりません。重心とともに動く座標系では、ガリレイ変換から、手球の速度は $(V \/ 2, 0, 0)$、的球の速度は $(-V \/ 2, 0, 0)$ です。

    この座標系では、運動量の和が0なので、2つの球の速度はいつも逆向きで同じ大きさです。弾性衝突では運動エネルギーも変わらないので、衝突のあとの速さも $V \/ 2$ のままで、変わるのは向きだけです。手球の向きが回る角が $Theta$ です。

    向きの回る角は、的球から見た手球の動きでわかります。的球から見た手球の速度は、重心の座標系での手球の速度の2倍で、向きが同じだからです。

    2つの球が触れるのは、中心の距離が $2 R$ になったときで、力は中心を結ぶ直線に沿います。的球から見た手球の中心は、半径 $2 R$ の固定した剛体球に当たる粒子と同じように、はね返ります。そこで $a = 2 R$ として
    $ 2 R sin phi.alt = 2 R cos Theta / 2, quad sin phi.alt = cos Theta / 2 $
    です。$cos(pi \/ 2 - phi.alt) = sin phi.alt$ なので、$Theta \/ 2 = pi \/ 2 - phi.alt$ です。

    手球は左（$+y$ の側）を通るので、左へはね返ります。衝突のあとの速度は、重心の座標系で $(V \/ 2)(cos Theta, sin Theta, 0)$ です。台の座標系に戻すため、重心の速度を足します。$1 + cos Theta = 2 cos^2(Theta \/ 2)$、$sin Theta = 2 sin(Theta \/ 2) cos(Theta \/ 2)$ を使うと
    $ bold(v)_1 = V / 2 (1 + cos Theta, space sin Theta, space 0) = V cos Theta / 2 (cos Theta / 2, space sin Theta / 2, space 0) $
    です。$cos(Theta \/ 2) = sin phi.alt$、$sin(Theta \/ 2) = cos phi.alt$ を入れると、$bold(v)_1 = V (sin^2 phi.alt, space sin phi.alt cos phi.alt, space 0)$ です。台の座標系で見た曲がる角は $Theta \/ 2$ で、重心の座標系での角の半分です。

    #kotae[重心の座標系では半径 $2 R$ の剛体球の散乱で、$Theta \/ 2 = 90 degree - phi.alt$。重心の速度を足すと $bold(v)_1 = V (sin^2 phi.alt, space sin phi.alt cos phi.alt, space 0)$ で、台から見て曲がる角は $Theta \/ 2$。]

    #strong[(4)]　$Theta$ が $90 degree$ をこえるのは、$b = 2 R cos(Theta \/ 2)$ から、ずれの大きさが $2 R cos 45 degree = sqrt(2) R$ より小さいときです。

    台の上では、手球の中心は1つの平面の中だけを動くので、ずれは1本の線の上の位置です。割合は長さの比になります。
    $ (2 sqrt(2) R) / (4 R) = 1 / sqrt(2) approx 0.71 $

    空間の中のビームでは、粒子の通る場所は、流れに垂直な面の上に広がっています。半径 $a$ の固定した剛体球で散乱角が $90 degree$ をこえるのは、衝突径数が $a cos 45 degree$ より小さい粒子で、割合は面積の比です。
    $ (pi (a cos 45 degree)^2) / (pi a^2) = 1 / 2 $

    衝突径数と散乱角の関係は、2つの場合で同じです。違うのは、衝突径数の数え方です。面の上では、衝突径数が $b$ から $b + upright(d) b$ の粒子は、面積 $2 pi b dif b$ の輪を通るので、中心から遠いほど数が多くなります。直線の上では、どの $b$ も同じ数です。そのため、平面の衝突のほうが、中心に近い当たり方、つまり大きな角の割合が大きくなります。

    #kotae[台の上では $1 \/ sqrt(2) approx 0.71$ で、空間のビームの $1 \/ 2$ より大きい。\ 直線の上ではずれが長さに、空間では面積に比例して数えられ、空間のほうがかすめる衝突が多い。]

    #strong[(5)]　衝突の直後、台に触れている点の速度を $bold(u)$ とします。回転は (2) のままなので、回転による速度は $(-V, 0, 0)$ です。$sin^2 phi.alt - 1 = -cos^2 phi.alt$ を使うと
    $ bold(u) = bold(v)_1 - (V, 0, 0) = V cos phi.alt (-cos phi.alt, space sin phi.alt, space 0) $
    です。大きさは $V cos phi.alt$ で、左斜め後ろを向いています。

    #strong[$bold(u)$ の変わり方]。$bold(u)$ の向きの単位ベクトルを $hat(bold(u))$ とします。動摩擦力は、台に対してすべる向きと逆向きなので、$bold(f) = -mu' M g hat(bold(u))$ です。中心の速度は $M (upright(d) bold(v) \/ upright(d) t) = bold(f)$ で変わります。回転は、台に触れている点にはたらく摩擦力のトルクで変わります。
    $ 2 / 5 M R^2 (dif bold(omega)) / (dif t) = (-R bold(e)_z) times bold(f) $

    回転による速度の変わり方を求めるため、両辺に、右から $(-R bold(e)_z)$ を外積でかけます。$bold(f)$ は水平なので、$(bold(e)_z times bold(f)) times bold(e)_z = bold(f)$ です（$bold(f)$ を $bold(e)_z$ のまわりに $90 degree$ 回し、もう一度 $bold(e)_z$ と外積をとって、もとの向きに戻しています）。
    $ 2 / 5 M R^2 (dif bold(omega)) / (dif t) times (-R bold(e)_z) = R^2 bold(f), quad (dif bold(omega)) / (dif t) times (-R bold(e)_z) = (5 bold(f)) / (2 M) $

    $bold(u) = bold(v) + bold(omega) times (-R bold(e)_z)$ なので、2つの変わり方を足します。
    $ (dif bold(u)) / (dif t) = bold(f) / M + (5 bold(f)) / (2 M) = (7 bold(f)) / (2 M) = -7 / 2 mu' g hat(bold(u)) $
    $bold(u)$ の変化は、いつも $bold(u)$ と逆向きです。そのため、$bold(u)$ は、向きを変えずに、一定の割合で短くなり、0になってすべりが終わります。

    #strong[道筋]。すべる向きが一定なので、摩擦力は、向きも大きさも一定です。手球の中心は一定の加速度 $-mu' g hat(bold(u)) = mu' g (cos phi.alt, -sin phi.alt, 0)$ で動き、地上で投げたボールと同じ形の運動をします。道筋は放物線です。

    この加速度は、衝突の直後の速度 $bold(v)_1$ と垂直です（$sin phi.alt cos phi.alt - cos phi.alt sin phi.alt = 0$）。水平に投げたボールの道筋と同じ形で、手球は前へ曲げられていきます。

    #kotae[$upright(d) bold(u) \/ upright(d) t = -(7 \/ 2) mu' g hat(bold(u))$ なので、すべる向きは一定。摩擦力が一定の力になり、中心の道筋は放物線（一定の加速度に垂直に投げ出した形）。]

    #strong[(6)]　$bold(u)$ の大きさは、はじめ $V cos phi.alt$ で、1秒あたり $(7 \/ 2) mu' g$ ずつ減ります。すべっている時間 $t_1$ は次のとおりです。
    $ t_1 = (V cos phi.alt) / ((7 \/ 2) mu' g) = (2 V cos phi.alt) / (7 mu' g) $

    最後の速度は、加速度 $-mu' g hat(bold(u))$ が $t_1$ だけはたらいた結果です。$V cos phi.alt space hat(bold(u))$ が、はじめの $bold(u) = bold(v)_1 - (V, 0, 0)$ であることを使います。
    $ bold(v)_1 - mu' g t_1 hat(bold(u)) &= bold(v)_1 - 2 / 7 V cos phi.alt space hat(bold(u)) \
      &= bold(v)_1 - 2 / 7 (bold(v)_1 - (V, 0, 0)) = 5 / 7 bold(v)_1 + 2 / 7 (V, 0, 0) $
    このあとは、台に触れている点がすべらないので、手球はこの速度でまっすぐ転がります。最後の速度には、$mu'$ も $g$ も入りません（図2）。

    #zu([2], fig2, [速度を上から見た図（$phi.alt = 30 degree$）。衝突の直後の $bold(v)_1$（青）から、摩擦力の向き（赤の破線）に、$(V, 0, 0)$ へ向かって $2 \/ 7$ だけ進んだところが、最後の速度（緑）。])

    #kotae[最後の速度は $(5 \/ 7) bold(v)_1 + (2 \/ 7)(V, 0, 0)$、すべっている時間は $2 V cos phi.alt \/ (7 mu' g)$。]

    #strong[(7)]　(6) の速度の成分は、$x$ が $(V \/ 7)(5 sin^2 phi.alt + 2)$、$y$ が $(V \/ 7) dot 5 sin phi.alt cos phi.alt$ です。比をとり、分母と分子を $cos^2 phi.alt$ で割ります。$1 \/ cos^2 phi.alt = 1 + tan^2 phi.alt$ なので、$tau = tan phi.alt$ とおくと
    $ tan theta_f = (5 sin phi.alt cos phi.alt) / (5 sin^2 phi.alt + 2) = (5 tau) / (5 tau^2 + 2 (1 + tau^2)) = (5 tau) / (7 tau^2 + 2) $
    です。最大を求めるため、分母と分子を $tau$ で割って $5 \/ (7 tau + 2 \/ tau)$ とします。正の数 $c$、$d$ の和は $(sqrt(c) - sqrt(d))^2 + 2 sqrt(c d)$ と書けます。分母の2つの項は、積が14で一定なので、等しいときに和がいちばん小さくなります。
    $ 7 tau = 2 / tau, quad tau = sqrt(2 / 7) = 0.535, quad tan theta_f = 5 / (2 sqrt(14)) approx 0.668 $
    $tan$ の値を角に直すと、$phi.alt = 28.1 degree$ のとき、$theta_f$ は最大の $33.7 degree$ です。

    $phi.alt$ が0に近いとき（正面）と、$90 degree$ に近いとき（かすめる）は、$tan theta_f$ は0に近づきます。グラフは図3のように、急に上がり、広く平らな頂上を通って、ゆっくり下がります。

    帯の両端の値を計算します。
    $ phi.alt = 15 degree : quad (5 times 0.268) / (7 times 0.268^2 + 2) approx 0.535, quad quad phi.alt = 45 degree : quad 5 / 9 approx 0.556 $
    角はそれぞれ約 $28 degree$ と約 $29 degree$ です。$theta_f$ は、最大の点まで増え、そのあと減るので、帯の中では約 $28 degree$ から約 $34 degree$ までにあります。$phi.alt$ が $30 degree$ も変わるのに、手球の進む向きは6度ほどしか変わりません。

    #zu([3], fig3, [当たり方の角 $phi.alt$ と、最後に手球が曲がった角 $theta_f$（青）。灰色の帯は $15 degree$ から $45 degree$。衝突の直後の角 $90 degree - phi.alt$（橙の破線）は大きく変わるのに、$theta_f$ はほとんど変わらない。])

    #kotae[$tan theta_f = 5 tan phi.alt \/ (7 tan^2 phi.alt + 2)$。最大は $phi.alt = 28.1 degree$ での $33.7 degree$、グラフは図3。\ $15 degree <= phi.alt <= 45 degree$ では、約 $28 degree$ から $34 degree$。]

    #strong[(8)]　進むのにかかる時間は $t = 2.5 \/ 2.0 = 1.25$~s です。

    #strong[コリオリ力]。北緯 $lambda$ で水平に速さ $V$ で動く物体には、進む向きの右向きに、加速度 $2 omega_"地" sin lambda dot V$ が加わります（$omega_"地"$ は地球の角速度）。ずれはこの加速度の $t^2 \/ 2$ 倍で、約 0.16 mm です。
    $ omega_"地" V t^2 sin 45 degree = 7.29 times 10^(-5) times 2.0 times 1.25^2 times 0.707 approx 1.6 times 10^(-4) "m" $

    #strong[加速する船]。船とともに動く座標系では、手球の中心に、加速度と逆向き（$-y$ の向き）の慣性力 $M A$（$A = 0.10 space "m/s"^2$）がはたらきます。横への加速度の大きさを $a'$、これをさまたげる向きの静止摩擦力を $f$ とします。中心の運動方程式と、回転の式（すべらない条件から、角加速度は $a' \/ R$）は
    $ M a' = M A - f, quad 2 / 5 M R^2 dot a' / R = f R $
    です。2つ目から $f = (2 \/ 5) M a'$ で、1つ目に入れると $a' = (5 \/ 7) A$ です。ずれは次のとおり、約 5.6 cm です。
    $ 1 / 2 times 5 / 7 A t^2 = 1 / 2 times 5 / 7 times 0.10 times 1.25^2 approx 0.056 "m" $
    球1つ分ほどの大きさで、コリオリ力によるずれの約 350 倍です。気にすべきなのは船の加速で、地球の自転は、この台の上では無視できます。

    #kotae[コリオリ力では右へ約 0.16 mm、加速する船では、加速と逆向きに約 5.6 cm。気にすべきなのは船の加速。]
  ]
  #verify(
    unit: [(6) の $V \/ (mu' g)$ は $("m/s") \/ ("m/s"^2) = "s"$ で、時間です（$mu'$ は単位のない数）。(8) の $omega_"地" V t^2$ は、1/s と m/s と s² の積で m です。$A t^2$ も m で、どちらも長さです。],
    limit: [$phi.alt -> 0$（正面衝突）では $bold(v)_1 -> bold(0)$ で、手球は一瞬止まり、残った回転のために、$(2 \/ 7) V$ の速さで前へ転がり出します。$phi.alt -> 90 degree$（かすめる）では $bold(v)_1 -> (V, 0, 0)$ で、すべる時間も0になり、何も起こらなかったのと同じです。],
    number: [(5) では、運動エネルギーが摩擦で失われるはずです。$phi.alt = 30 degree$ で確かめると、$(1 \/ 2) M V^2$ を単位として、衝突の直後は進む分 $0.25$ と回転の分 $0.40$ で合計 $0.65$ です。最後は、速さの2乗が $V^2$ の約 $0.31$ 倍なので、$7 \/ 5$ 倍して約 $0.44$ です。減っていて、もっともらしい結果です。],
  )
  #pitfall[
    #slip([衝突のあとの手球の向きを、最後の向きだとする], [球どうしはなめらかなので、衝突しても回転はそのまま残ります。残った回転が、摩擦力を通して手球を前へ曲げます。], [$phi.alt = 30 degree$ なら、直後の向き $60 degree$ が最後の答えになってしまいます。本当は $33.7 degree$ です。衝突の直後に台に触れている点の速度を計算すると、$bold(0)$ ではなく、まだすべっていることで気づけます。])
    #slip([摩擦力を、手球の進む向きと逆向きにする], [動摩擦力の向きは、中心の動く向きではなく、台に触れている点のすべる向きで決まります。], [この向きでは、手球はまっすぐ進んだまま遅くなり、最後の速さは $V sin phi.alt$ より小さくなります。正面に近い衝突では、止まった手球が前へ転がり出すことを説明できません。])
  ]
  #further[
    的球には回転が渡らないので、的球もはじめはすべり、やがて $(5 \/ 7) V cos phi.alt$ の速さで転がります。はじめに回転していない手球なら、すべる向きが進む向きと同じなので、当たったあとに曲がりません。(8) のコリオリ力のずれは、転がる球の回転まで入れると約 0.14 mm で、桁は変わりません。
  ]
]
