#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：(a) K = P²/2 − cos θ（θ = kQ、P は √(mU0) を単位）。K = −0.5、0.3（青）、1（赤）、1.8（緑の破線）。
// 橙の線は P = −1（止まっていた粒子を、v = √(U0/m) の谷から見た運動量）。太い部分が |θ| < 2π/3。
// (b) K = P²/2 − cos θ + θ/2（ma = kU0/2）。閉じた軌道 K = −1.0、−0.75（青）、セパラトリクス K = −0.443（赤）、開いた軌道 K = 0.1、0.6 など（緑の破線）
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.8
  let sy = 1.0
  let st = (paint: c.sub, thickness: 0.5pt)
  // U で決まる軌道を、θa から θb まで、上（±1）の枝で描く。端で縦の接線になるよう点を端に寄せる
  let branch(ox, U, K, a, b, sg, ..sty) = curve(u => {
    let th = (a + b) / 2 + (b - a) / 2 * calc.sin(u)
    (ox + th * sx, sg * calc.sqrt(calc.max(0, 2 * (K - U(th)))) * sy)
  }, -calc.pi / 2, calc.pi / 2, n: 90, ..sty)
  let both(ox, U, K, a, b, ..sty) = { branch(ox, U, K, a, b, 1, ..sty); branch(ox, U, K, a, b, -1, ..sty) }
  let axes(ox, x0, x1) = {
    line((ox + x0 * sx, 0), (ox + x1 * sx + 0.3, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((ox, -2.65 * sy), (ox, 2.7 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((ox + x1 * sx + 0.35, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$k Q$])
    content((ox, 2.7 * sy + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[$P$])
  }
  let blue = (paint: c.blue, thickness: 1.1pt)
  let red = (paint: c.red, thickness: 1.8pt)
  let green = (paint: c.green, thickness: 1.1pt, dash: "dashed")
  // (a)
  let Ua(th) = -calc.cos(th)
  let w = 1.2 * calc.pi
  axes(0, -w, w)
  for (K, tm) in ((-0.5, calc.pi / 3), (0.3, calc.acos(-0.3) / 1rad)) { both(0, Ua, K, -tm, tm, stroke: blue) }
  for sg in (1, -1) {
    curve(u => (u * sx, sg * 2 * calc.abs(calc.cos(u / 2)) * sy), -w, w, n: 120, stroke: red)
    curve(u => (u * sx, sg * calc.sqrt(2 * (1.8 + calc.cos(u))) * sy), -w, w, n: 120, stroke: green)
  }
  line((-w * sx, -sy), (w * sx, -sy), stroke: (paint: c.orange, thickness: 0.8pt, dash: "dotted"))
  line((-2 * calc.pi / 3 * sx, -sy), (2 * calc.pi / 3 * sx, -sy), stroke: (paint: c.orange, thickness: 2.4pt))
  for k in (-1, 1) {
    line((k * 2 * calc.pi / 3 * sx, -2.2 * sy), (k * 2 * calc.pi / 3 * sx, 0.08), stroke: (paint: c.orange, thickness: 0.6pt, dash: "dashed"))
    circle((k * calc.pi * sx, 0), radius: 0.075, fill: white, stroke: (paint: c.ink, thickness: 0.8pt))
  }
  content((2 * calc.pi / 3 * sx, -2.25 * sy), anchor: "north", lab(size: 8pt, fill: c.orange)[$2 pi \/ 3$])
  content((-2 * calc.pi / 3 * sx, -2.25 * sy), anchor: "north", lab(size: 8pt, fill: c.orange)[$-2 pi \/ 3$])
  content((calc.pi * sx, -0.27), anchor: "north", lab(size: 8pt)[$pi$])
  content((-calc.pi * sx, -0.32), anchor: "north", lab(size: 8pt)[$-pi$])
  circle((0, 0), radius: 0.065, fill: c.ink, stroke: none)
  arr((-0.05, 2 * sy), (0.2, 1.99 * sy), color: c.red, w: 1.6pt, s: 0.5)
  content((0, -2.95 * sy), anchor: "north", lab(size: 8.5pt)[(a) $dot.double(X) = 0$])
  // (b)
  let ox = 9.1
  let Ub(th) = -calc.cos(th) + th / 2
  let xu = -5 * calc.pi / 6
  let x0 = -1.38 * calc.pi
  axes(ox, x0, 0.5 * calc.pi)
  both(ox, Ub, -1.0, -1.109144, 0.0, stroke: blue)
  both(ox, Ub, -0.75, -1.641712, 0.366893, stroke: blue)
  both(ox, Ub, -0.442972, xu, 0.675209, stroke: red)
  both(ox, Ub, -0.442972, x0, xu, stroke: red)
  both(ox, Ub, -0.75, x0, -3.421926, stroke: green)
  both(ox, Ub, 0.1, x0, 1.102584, stroke: green)
  both(ox, Ub, 0.6, x0, 1.446987, stroke: green)
  circle((ox - calc.pi / 6 * sx, 0), radius: 0.065, fill: c.ink, stroke: none)
  circle((ox + xu * sx, 0), radius: 0.075, fill: white, stroke: (paint: c.ink, thickness: 0.8pt))
  content((ox + xu * sx, -0.6), anchor: "north", lab(size: 8pt)[$-5 pi \/ 6$])
  line((ox - calc.pi / 6 * sx, 0), (ox + 1.3 * sx, 1.6 * sy), stroke: (paint: c.ink, thickness: 0.4pt))
  content((ox + 1.3 * sx + 0.03, 1.6 * sy), anchor: "south-west", lab(size: 8pt)[$-pi \/ 6$])
  content((ox - 0.44 * calc.pi * sx, -2.95 * sy), anchor: "north", lab(size: 8.5pt)[(b) $m a = k U_0 \/ 2$])
})

// 図3：(6) の作図。横 Q、縦 P/(mω0)。加速中は中心 C(−a/ω0², 0) の円を時計回りに角 ω0 t1 だけ進む（図は 100°）。そのあとは原点中心の円
#let fig3 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.4
  let al = 100deg
  let st = (paint: c.sub, thickness: 0.5pt)
  let C = (-R, 0)
  // 加速中の回転：原点（C から見て角 0°）から時計回りに al
  let D = (C.at(0) + R * calc.cos(-al), C.at(1) + R * calc.sin(-al))
  let d = calc.sqrt(D.at(0) * D.at(0) + D.at(1) * D.at(1))
  line((-3.1, 0), (2.6, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -2.35), (0, 2.4), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.66, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$Q$])
  content((0, 2.46), anchor: "south", lab(size: 8pt, fill: c.sub)[$P \/ (m omega_0)$])
  curve(u => (d * calc.cos(u), d * calc.sin(u)), 0, 2 * calc.pi, n: 120, stroke: (paint: c.purple, thickness: 1pt, dash: "dashed"))
  curve(u => (C.at(0) + R * calc.cos(u), C.at(1) + R * calc.sin(u)), 0, 2 * calc.pi, n: 120, stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  curve(u => (C.at(0) + R * calc.cos(-u * 1deg), C.at(1) + R * calc.sin(-u * 1deg)), 0, 100, n: 60, stroke: (paint: c.blue, thickness: 1.8pt))
  arr((C.at(0) + R * calc.cos(-52deg), R * calc.sin(-52deg)), (C.at(0) + R * calc.cos(-57deg), R * calc.sin(-57deg)), color: c.blue, w: 1.6pt, s: 0.6)
  line(C, D, stroke: (paint: c.blue, thickness: 0.8pt))
  line((0, 0), D, stroke: (paint: c.orange, thickness: 1.3pt))
  curve(u => (C.at(0) + 0.27 * calc.cos(-u * 1deg), 0.27 * calc.sin(-u * 1deg)), 0, 100, n: 30, stroke: (paint: c.sub, thickness: 0.7pt))
  content((C.at(0) + 0.34, -0.41), anchor: "center", lab(size: 8pt, fill: c.sub)[$omega_0 t_1$])
  circle(C, radius: 0.06, fill: c.ink, stroke: none)
  content((C.at(0) - 0.05, 0.1), anchor: "south-east", lab(size: 8pt)[C])
  content((C.at(0) * 0.5, 0.08), anchor: "south", lab(size: 8pt, fill: c.sub)[$a \/ omega_0^2$])
  circle((0, 0), radius: 0.065, fill: c.ink, stroke: none)
  content((0.08, 0.08), anchor: "south-west", lab(size: 8pt)[O])
  circle(D, radius: 0.075, fill: c.orange, stroke: none)
  content((D.at(0) - 0.12, D.at(1) - 0.08), anchor: "north-east", lab(size: 8pt, fill: c.orange)[D])
  content((1.6, 1.6), anchor: "south-west", lab(size: 8pt, fill: c.purple)[加速をやめたあと])
})

#solution([2], level: "sogo", title: [動く谷にのせて粒子を運ぶ], aim: [動く谷を、いっしょに動く変数で止めて見ること。相空間の図の上で、つかまる粒子、こぼれる粒子、残る揺れを読み取り、点の集まりの面積が保たれることが、できることの限界を決めているとつかむこと。], fuda: "14", back: [第4節の量の時間変化の式、第9節の生成子、第5節の母関数 $F_2$、第3節のつり合いの点とセパラトリクス、第8節の作用変数と断熱不変量、第6節のリウヴィルの定理、第7巻第6節の加速する座標系])[
  #plan[
    谷が動くと、$H$ は時刻を含み、相空間の軌道は $H$ の等高線ではなくなります。そこで、谷といっしょに動く変数 $(Q, P)$ に移ります。一定の速度や一定の加速度なら、$K$ は（時刻だけの項を除いて）時刻を含まないので、等高線で軌道が描けます。

    (4)〜(6) は、この図の上で考えます。急な変化では点はそのままで、軌道のほうが変わります。(5) と (7) のゆっくりした変化では、作用変数が保たれることを使います。
  ]
  #solve[
    #strong[(1)]　$H$ は $q$ と $t$ を $q - v t$ の形でしか含まないので、$t$ で微分すると、$q$ での微分の $-v$ 倍になります。
    $ (partial H) / (partial t) = -v (partial H) / (partial q) $
    $upright(d) H \/ upright(d) t = partial H \/ partial t$ も、$dot(p) = -partial H \/ partial q$ も、ふつうは0ではないので、$H$ も $p$ も一定ではありません。

    $G = H - v p$ の時間変化を計算します。${H, H} = 0$、${p, H} = -partial H \/ partial q$ なので
    $ (dif G) / (dif t) = {G, H} + (partial G) / (partial t) = v (partial H) / (partial q) + (partial H) / (partial t) = v (partial H) / (partial q) - v (partial H) / (partial q) = 0 $
    で、$G$ は一定です。

    $G$ が生み出す変換は、どんな量 $f$ についても
    $ delta f = epsilon {f, G} = epsilon {f, H} - v epsilon {f, p} $
    です。はじめの項は、時間を $epsilon$ だけ進める変換です。次の項は、位置を $v epsilon$ だけ後ろへずらす変換です（$p$ は平行移動を生み出すので）。

    時間が $epsilon$ 進むと、谷の並びは $v epsilon$ だけ前へ動きます。全体を $v epsilon$ だけ後ろへずらすと、谷は、はじめの位置に戻って見えます。この組み合わせで景色が変わらないことが、$G$ が保存される理由です。

    #kotae[$upright(d) G \/ upright(d) t = v thin partial H \/ partial q + partial H \/ partial t = 0$。$G$ は、時間を $epsilon$ 進めると同時に、位置を $v epsilon$ だけ後ろへずらす変換を生み出す。]

    #strong[(2)]　$F_2 (q, P, t)$ の式 $p = partial F_2 \/ partial q$、$Q = partial F_2 \/ partial P$ から
    $ p = P + m dot(X), quad Q = q - X $
    です。1つめから $P = p - m dot(X)$ です。$P$ は、谷といっしょに動く人から見た運動量です。

    $K = H + partial F_2 \/ partial t$ を計算します。$q$ と $P$ を止めて $t$ で微分すると
    $ (partial F_2) / (partial t) = -dot(X) (P + m dot(X)) + (q - X) m dot.double(X) = -dot(X) P - m dot(X)^2 + m dot.double(X) Q $
    です。$H$ の運動エネルギーの項は
    $ (P + m dot(X))^2 / (2 m) = P^2 / (2 m) + dot(X) P + 1 / 2 m dot(X)^2 $
    です。2つを足すと、$dot(X) P$ の項が打ち消し合い、$dot(X)^2$ の項は $1 \/ 2 - 1 = -1 \/ 2$ 倍が残ります。ポテンシャルエネルギーの項は $-U_0 cos k Q$ なので、示す式になります。

    最後の項 $-(1 \/ 2) m dot(X)^2$ は時刻だけの関数です。正準方程式に入るのは $partial K \/ partial Q$ と $partial K \/ partial P$ だけなので、この項は微分で消え、運動に影響しません。$m dot.double(X) Q$ の項は、加速する座標系で現れる、一定の向きの見かけの力 $-m dot.double(X)$ を表します。

    #kotae[$p = P + m dot(X)$、$Q = q - X$ で、$K = H + partial F_2 \/ partial t$ を $Q$、$P$ で書くと示す式になる。最後の項は時刻だけの関数で、$Q$ でも $P$ でも微分すると0。]

    #strong[(3)]　$dot.double(X) = 0$ では、時刻だけの項を除いて $K = P^2 \/ (2 m) - U_0 cos k Q$ です。時刻を含まないので、軌道は $K$ の等高線です（図2(a)）。

    つり合いの点は、$P = 0$ と $sin k Q = 0$ の点です。底の $k Q = 0$ で $K$ を $Q$ の2次まで展開すると
    $ K approx -U_0 + P^2 / (2 m) + 1 / 2 U_0 k^2 Q^2 $
    です。単振動の形なので、角振動数は $sqrt(U_0 k^2 \/ m) = omega_0$ です。

    $k Q = plus.minus pi$ は谷と谷のあいだの山で、不安定なつり合いの点です。ここを通る軌道がセパラトリクスで、$K = U_0$ です。$1 + cos k Q = 2 cos^2 (k Q \/ 2)$ を使って $P$ について解きます。
    $ P^2 = 2 m U_0 (1 + cos k Q) = 4 m U_0 cos^2 (k Q) / 2 quad "より" quad P = plus.minus 2 sqrt(m U_0) cos (k Q) / 2 $

    囲む面積は、上の枝と下の枝のあいだを、$Q = -pi \/ k$ から $pi \/ k$ まで積分したものです。
    $ S_0 = 2 integral_(-pi \/ k)^(pi \/ k) 2 sqrt(m U_0) cos (k Q) / 2 dif Q = 4 sqrt(m U_0) [2 / k sin (k Q) / 2]_(-pi \/ k)^(pi \/ k) = (16 sqrt(m U_0)) / k $

    #zu([2], fig2, [$(Q, P)$ の相空間の軌道。青は閉じた軌道、赤はセパラトリクス、緑の破線は谷から谷へ移っていく軌道。黒い点は安定、白い丸は不安定なつり合いの点。(a) 橙は、止まっていた粒子が並ぶ線 $P = -sqrt(m U_0)$ で、太い部分がつかまる。(b) 加速する谷では、閉じた軌道の範囲が小さくなる。])

    #kotae[軌道は図2(a)。底での $K$ の2次の展開から $omega_0 = k sqrt(U_0 \/ m)$。\ $K = U_0$ から $P = plus.minus 2 sqrt(m U_0) cos(k Q \/ 2)$、これを積分して $S_0 = 16 sqrt(m U_0) \/ k$。]

    #strong[(4)]　谷を急に加えるので、その瞬間に $q$ も $p$ も変わりません。止まっていた粒子は $p = 0$ なので、谷といっしょに動く変数では
    $ P = 0 - m v = -m sqrt(U_0 / m) = -sqrt(m U_0) $
    です。$Q$ は一様に散らばっています。粒子は、図2(a) の橙の水平な線の上に、同じ間隔で並びます。

    セパラトリクスの内側にある粒子は、閉じた軌道を回り続けるので、$Q$ が1つの谷の中にとどまり、谷といっしょに運ばれます。外側の粒子は、$P$ が負のまま、谷から谷へ後ろに取り残されていきます。内側の条件は
    $ sqrt(m U_0) < 2 sqrt(m U_0) cos (k Q) / 2 quad "つまり" quad cos (k Q) / 2 > 1 / 2 $
    で、$abs(k Q) < 2 pi \/ 3$ です。1つの谷は $abs(k Q) <= pi$ なので、割合は $(2 pi \/ 3) \/ pi = 2 \/ 3$ です。

    谷がもっと速いと、橙の線は下がります。$m v$ がセパラトリクスのいちばん下 $2 sqrt(m U_0)$ 以上になると、線は囲まれた範囲を通らなくなります。$v >= 2 sqrt(U_0 \/ m)$ なら、1つもつかまりません。

    #kotae[粒子は $P = -sqrt(m U_0)$ の線に一様に並び、そのうち $abs(k Q) < 2 pi \/ 3$ の部分がセパラトリクスの内側なので $2 \/ 3$。\ 谷の速さが $2 sqrt(U_0 \/ m)$ 以上だと、1つもつかまらない。]

    #strong[(5)]　$dot.double(X) = a$ では、時刻だけの項を除いて $K = P^2 \/ (2 m) - U_0 cos k Q + m a Q$ です。つり合いの点は $P = 0$ と
    $ (partial K) / (partial Q) = k U_0 sin k Q + m a = 0 quad "より" quad sin k Q = -(m a) / (k U_0) $
    の点です。右辺の大きさが1より大きいと、つり合いの点がなく、粒子は谷にとどまれません。ちょうど1のときも、安定な点と不安定な点が重なって谷が消えています。だから $m a < k U_0$ が要ります。谷が粒子を押せる力はいちばん大きくても $k U_0$ で、加速に要る力 $m a$ がそれより小さくなければならない、ということです。

    $m a = k U_0 \/ 2$ では $sin k Q = -1 \/ 2$ なので、$k Q = -pi \/ 6$ と $-5 pi \/ 6$ です（$2 pi$ ごとに同じ組がくり返されます）。$K$ の $Q$ での2階微分は $k^2 U_0 cos k Q$ です。
    - $k Q = -pi \/ 6$：$cos$ は $sqrt(3) \/ 2 > 0$ で、安定
    - $k Q = -5 pi \/ 6$：$cos$ は $-sqrt(3) \/ 2 < 0$ で、不安定
    軌道は図2(b) です。閉じた軌道は、不安定な点を通る赤い軌道の内側だけです。

    $a$ をゆっくり上げるあいだ、谷の中を回る粒子の作用変数 $J$（軌道の囲む面積）は、ほぼ保たれます。一方、閉じた軌道のある範囲の面積は、$S_0$ から約 $S_0 \/ 3$ まで小さくなります。

    ある粒子の $J$ が、小さくなっていく範囲の面積と等しくなると、もう入る場所がありません。その粒子は、セパラトリクスの外へこぼれます。はじめに外側の軌道を回っていた、$J$ の大きい粒子から順にこぼれ、最後に残るのは $J$ が約 $S_0 \/ 3$ より小さい、谷の底に近い粒子です。

    $J$ が $S_0 \/ 3$ より小さい粒子は、はじめ、囲む面積が $S_0 \/ 3$ の軌道の内側にいます。粒子は一様に散らばっていたので、残る割合は $(S_0 \/ 3) \/ S_0 = 1 \/ 3$ です。セパラトリクスのすぐ近くでは周期がとても長く、「ゆっくり」と言えなくなるので、これはおよその値です。

    #kotae[つり合いの点は $sin k Q = -m a \/ (k U_0)$ で、$m a < k U_0$ のときだけ谷がある。$m a = k U_0 \/ 2$ では $-pi \/ 6$ が安定、$-5 pi \/ 6$ が不安定。\ $J$ の大きい外側の粒子からこぼれ、$J$ が約 $S_0 \/ 3$ より小さい粒子が、およそ $1 \/ 3$ 残る。]

    #strong[(6)]　底の近くでは $-U_0 cos k Q approx -U_0 + (1 \/ 2) m omega_0^2 Q^2$ です。加速しているあいだの $K$ を、$Q$ について平方完成します。
    $ K approx P^2 / (2 m) + 1 / 2 m omega_0^2 Q^2 + m a Q + "定数" = P^2 / (2 m) + 1 / 2 m omega_0^2 (Q + a / omega_0^2)^2 + "定数" $
    縦軸を $P \/ (m omega_0)$ にとると、どちらの軸も長さで測れて、軌道は円になります。中心は C$(-a \/ omega_0^2, 0)$ で、点は時計回りに、角速度 $omega_0$ で回ります。

    はじめ、粒子は原点 O にいます。加速を始める瞬間にも、$X$ と $dot(X)$ はとばないので、$Q$ と $P$ は0のままです。加速のあいだ、点は O から、C を中心とする半径 $a \/ omega_0^2$ の円の上を、角 $omega_0 t_1$ だけ進み、点 D に着きます（図3）。

    #zu([3], fig3, [加速しているあいだ、点は C を中心とする円（青）にそって、O から D まで進む。加速をやめると、O を中心とする円（紫の破線）を回り続ける。その半径 OD が、残る揺れの振れ幅。])

    加速をやめる瞬間にも $Q$ と $P$ はとびません。そのあとの円の中心は O に戻るので、残る揺れの振れ幅は、弦 OD の長さです。二等辺三角形 COD の頂角は $omega_0 t_1$ なので、頂角を半分に分けると、次のようになります。
    $ upright("OD") = 2 dot a / omega_0^2 dot abs(sin (omega_0 t_1) / 2) $

    揺れが残らないのは、D が O に戻るとき、つまり $omega_0 t_1$ が $2 pi$ の整数倍のときです。いちばん短いのは $t_1 = 2 pi \/ omega_0$ で、谷の中の小さな振動の、ちょうど1周期です。

    #kotae[振れ幅は、半径 $a \/ omega_0^2$ の円の、中心角 $omega_0 t_1$ の弦の長さ $(2 a \/ omega_0^2) abs(sin(omega_0 t_1 \/ 2))$。\ 揺れが残らないいちばん短い時間は $t_1 = 2 pi \/ omega_0$。]

    #strong[(7)]　底の近くの振動は、角振動数 $omega_0 = k sqrt(U_0 \/ m)$ の単振動です。$U_0$ をゆっくり16倍にすると、$omega_0$ は4倍になります。

    位置の振れ幅を $A$ とすると、エネルギーは $(1 \/ 2) m omega_0^2 A^2$ なので、作用変数は
    $ J = (2 pi) / omega_0 dot 1 / 2 m omega_0^2 A^2 = pi m omega_0 A^2 $
    です。$J$ が保たれるので、$A$ は $omega_0^(-1 \/ 2)$ に比例し、$1 \/ 2$ 倍になります。運動量の振れ幅は $m omega_0 A$ なので、$4 times 1 \/ 2 = 2$ 倍です。振れ幅の倍率は、どの粒子でも同じです。位相は一様に散らばったままなので、集まりの広がりも、位置は $1 \/ 2$ 倍、運動量は2倍になります（位相がそろった集まりでは、広がりそのものが時刻とともに変わるので、こうは言えません）。

    次に、広がりの限界を考えます。谷を動かしても深さを変えても、粒子は正準方程式に従います。はじめの位置と運動量が、どちらも少しずつ、たがいに関係なくばらついていれば、粒子の集まりは、$(q, p)$ の相空間で面積をもちます。リウヴィルの定理から、この面積は、いつまでも変わりません（(4) のように全部がぴったり止まっていれば、集まりは1本の線で面積は0ですが、それは運動量のばらつきを無視した場合です）。

    集まりは、横が「位置の広がり」、縦が「運動量の広がり」の長方形の中に入っています。面積は、この長方形の面積をこえられません。つまり、2つの広がりの積は、はじめの集まりの面積より小さくなれないので、両方ともいくらでも小さくすることはできません。

    #kotae[$J = pi m omega_0 A^2$ が保たれ、$omega_0$ が4倍なので、位置の広がりは $1 \/ 2$ 倍、運動量の広がりは2倍。\ 集まりの面積は変わらず、2つの広がりの積は、その面積より小さくなれない。]
  ]
  #verify(
    unit: [$k U_0$ の単位は J/m $=$ N で、$m a$ と同じ力です。$S_0 = 16 sqrt(m U_0) \/ k$ は、$sqrt("kg" dot "J")$ が運動量の単位 kg·m/s、$1 \/ k$ が m なので、J·s です。$a \/ omega_0^2$ は (m/s²) ÷ (1/s²) $=$ m で、長さです。],
    limit: [(4) で谷の速さを0に近づけると、橙の線は $P = 0$ に近づき、つかまる割合は1に近づきます。(5) で $a -> 0$ とすると、つり合いの点は $k Q = 0$ と $-pi$ になり、(3) に戻ります。(6) で $t_1 -> 0$ とすると、振れ幅は0に近づきます。],
    number: [(4) は、$k = m = U_0 = 1$ の単位で、一様に並べた2000個の粒子の運動方程式を数値で解くと、運ばれ続ける粒子は約 67% です。(6) は、$m a = 0.01 k U_0$ で近似をせずに解くと、$t_1 = 2 pi \/ omega_0$ のあとの振れ幅は、$t_1 = pi \/ omega_0$ のときの 0.1% より小さくなります。],
  )
  #pitfall[
    - (4) で、$H < U_0$ の粒子がつかまるとして、谷が止まっているときと同じように考える誤り：止まっていた粒子は $p = 0$ なので、谷の速さに関係なく、どの粒子もつかまることになります。谷がとても速いときにも全部がついてくるのはおかしいと気づけます。谷といっしょに動く変数の $P = -m v$ で考えます。
    - (2) で、$K$ を「$H$ を $Q$ と $P$ で書いたもの」とする誤り：$partial F_2 \/ partial t$ を忘れると $dot(X) P$ の項が残り、$dot(Q) = P \/ m + dot(X)$ となります。谷といっしょに動く粒子（$P = 0$）の $Q$ が動いてしまうことで気づけます。
    - (5) で、面積が保たれるのだから粒子はこぼれないとする誤り：保たれるのは、粒子の集まりの面積と、1つ1つの粒子の $J$ です。セパラトリクスの囲む範囲は、粒子の集まりではなく、谷の形で決まる枠なので、面積が変わります。図2の (a) と (b) で、赤い線の囲む範囲を比べると気づけます。
  ]
  #further[
    クレーンで荷物をつり下げて運ぶときも、(6) と同じように、揺れの周期に合わせて加速をやめると、揺れを残さずに運べます。(7) で使った面積の保存は、統計力学で状態の数を相空間の面積で数えるときの土台になります（第35巻第3節「相空間で数える」）。
  ]
]
