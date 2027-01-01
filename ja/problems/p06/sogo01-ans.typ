#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：地球（1 au）・木星（5 au）の軌道と、楕円（a = 5 au、e = 0.8）。S は太陽（焦点）、C は楕円の中心、A は近点、B は短軸の端
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.62
  let a = 5 * s
  let e = 0.8
  let b = 3 * s
  let cx = -a * e
  let el(q) = (cx + a * calc.cos(q * 1deg), b * calc.sin(q * 1deg))
  // 掃いた面積（S-A-B）
  let pts = range(0, 46).map(i => el(2 * i))
  line((0, 0), ..pts, close: true, fill: c.blue-l, stroke: none)
  // 三角形 CSB
  line((cx, 0), (0, 0), (cx, b), close: true, fill: c.orange-l, stroke: none)
  line((-9.5 * s, 0), (5.7 * s, 0), stroke: (paint: c.line, thickness: 0.6pt))
  circle((0, 0), radius: 5 * s, stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  circle((0, 0), radius: s, stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  curve(el, 0, 360, n: 160, stroke: (paint: c.line, thickness: 1pt))
  curve(el, 0, 90, n: 60, stroke: (paint: c.blue, thickness: 1.6pt))
  let B = (cx, b)
  line((0, 0), B, stroke: (paint: c.ink, thickness: 0.8pt))
  line((cx, 0), B, stroke: (paint: c.ink, thickness: 0.7pt, dash: "dashed"))
  // B での速度（長い軸と平行。左向き）
  arr(B, (B.at(0) - 1.1, B.at(1)))
  // 木星の出発のときの位置（99°）
  let J0 = (5 * s * calc.cos(99deg), 5 * s * calc.sin(99deg))
  line((0, 0), J0, stroke: (paint: c.red, thickness: 0.6pt, dash: "dotted"))
  circle(J0, radius: 0.09, fill: c.red, stroke: none)
  content((J0.at(0) + 0.1, J0.at(1) + 0.08), anchor: "south-west", lab(size: 8pt, fill: c.red)[出発のときの木星（$99 degree$ 先）])
  circle((0, 0), radius: 0.1, fill: c.orange, stroke: none)
  content((0, -0.15), anchor: "north", lab(size: 8pt)[S])
  circle((cx, 0), radius: 0.045, fill: c.ink, stroke: none)
  content((cx, -0.1), anchor: "north", lab(size: 8pt)[C])
  circle((s, 0), radius: 0.07, fill: c.ink, stroke: none)
  content((s + 0.12, 0.06), anchor: "south-west", lab(size: 8pt)[A（近点）])
  circle(B, radius: 0.08, fill: c.ink, stroke: none)
  content((B.at(0) + 0.02, B.at(1) + 0.12), anchor: "south", lab(size: 8pt)[B])
  content((-2.05 * s, 0.2), anchor: "south-east", lab(size: 8pt, fill: c.sub)[$a e$])
  content((cx - 0.08, 0.42 * b), anchor: "east", lab(size: 8pt, fill: c.sub)[$b$])
  content((5 * s * calc.cos(-42deg) + 0.1, 5 * s * calc.sin(-42deg) - 0.05), anchor: "west", lab(size: 8pt, fill: c.sub)[木星の軌道])
  content((0.75 * s + 0.1, -0.95 * s), anchor: "north-west", lab(size: 8pt, fill: c.sub)[地球の軌道])
})

// 図2：速度のベクトルの図（単位 V_J）。横が e_r、縦が e_φ。木星の速度 (0, 1)、前 (4/5, 3/5)、後 (2/5, 9/5)
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 2.05
  let J = (0, s)
  let v1 = (0.8 * s, 0.6 * s)
  let v2 = (0.4 * s, 1.8 * s)
  line((-0.3, 0), (1.35 * s, 0), stroke: (paint: c.line, thickness: 0.6pt))
  line((0, -0.3), (0, 2.1 * s), stroke: (paint: c.line, thickness: 0.6pt))
  content((1.35 * s + 0.06, 0), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$bold(e)_r$])
  content((0, 2.1 * s + 0.05), anchor: "south", lab(size: 8.5pt, fill: c.sub)[$bold(e)_phi$])
  // 木星から見た速度の先が動く円（一部）
  let w = 2 / calc.sqrt(5) * s
  curve(q => (w * calc.cos(q * 1deg), s + w * calc.sin(q * 1deg)), -40, 100, n: 80, stroke: (paint: c.green, thickness: 0.6pt, dash: "dotted"))
  arr((0, 0), v1, color: c.blue, w: 1.3pt)
  arr((0, 0), v2, color: c.orange, w: 1.3pt)
  arr((0, 0), J, color: c.ink, w: 1.3pt)
  arr(J, v1, color: c.green, w: 1.1pt)
  arr(J, v2, color: c.green, w: 1.1pt)
  // 直角の印
  let u1 = (0.8 / 0.8944, -0.4 / 0.8944)
  let u2 = (0.4 / 0.8944, 0.8 / 0.8944)
  let k = 0.2
  line((J.at(0) + k * u1.at(0), J.at(1) + k * u1.at(1)), (J.at(0) + k * (u1.at(0) + u2.at(0)), J.at(1) + k * (u1.at(1) + u2.at(1))), (J.at(0) + k * u2.at(0), J.at(1) + k * u2.at(1)), stroke: (paint: c.green, thickness: 0.6pt))
  content((-0.1, 0.55 * s), anchor: "east", lab(size: 8pt)[木星の速度 $V_"J"$])
  content((v1.at(0) + 0.1, v1.at(1) - 0.04), anchor: "west", lab(size: 8pt, fill: c.blue)[通る前 $(4 \/ 5, 3 \/ 5)$])
  content((v2.at(0) + 0.1, v2.at(1) + 0.05), anchor: "west", lab(size: 8pt, fill: c.orange)[通ったあと $(2 \/ 5, 9 \/ 5)$])
  content((0.52 * s, 0.82 * s), anchor: "south-west", lab(size: 8.5pt, fill: c.green)[$w$])
  content((0.14 * s, 1.42 * s), anchor: "south-east", lab(size: 8.5pt, fill: c.green)[$w$])
})

#solution([1], level: "sogo", title: [木星に助けてもらって、太陽系の外へ], aim: [1つの旅を、地球のそば・太陽のまわり・木星のそばの3つの場面に切り分け、場面のつなぎ目で、見る立場に合わせて速度を足し引きすること。], fuda: "6", back: [第2節の脱出速度とエネルギーの保存、第4節の速度の成分と角運動量、第6節の軌道の方程式・楕円の大きさ・双曲線、第7節の面積速度と第3法則、第3節の2体問題])[
  #plan[
    どの場面でも、そばにいる天体の引力だけを考えます。地球のそばでは「地球から見た速度」、太陽のまわりでは「太陽から見た速度」、木星のそばでは「木星から見た速度」を使い、場面が変わるたびに、惑星の速度を足したり引いたりします。

    太陽のまわりの計算は、$V_"J"$ を単位にすると、ほとんどが簡単な分数になります。木星のそばの計算では、$V_"J"^2 = 180 space "km"^2"/s"^2$ から $w$ が 12 km/s ちょうどになります。
  ]
  #solve[
    #strong[(1)]　半径 $r$ の円軌道では、引力が中心向きの加速度を生むので $v^2 \/ r = G M \/ r^2$、つまり $v = sqrt(G M \/ r)$ です（$M$ は太陽の質量）。速さは $sqrt(r)$ に反比例するので、地球と比べて求めます。
    $ V_"J" = 30 / sqrt(5) = 6 sqrt(5) approx 13.4 "km/s" $
    あとで使うために、$V_"J"^2 = 900 \/ 5 = 180 space "km"^2"/s"^2$ も書いておきます。周期は、第3法則 $T^2 prop a^3$ を年と au で使います。
    $ T = 5^(3 \/ 2) "年" = 5 sqrt(5) "年" approx 11.2 "年" $

    #kotae[$V_"J" = 30 \/ sqrt(5) approx 13.4$~km/s、周期 $5 sqrt(5) approx 11.2$ 年。]

    #strong[(2)]　近点の距離は $a (1 - e)$ です。$a = 5$~au、近点が 1 au なので $5 (1 - e) = 1$、$e = 0.8$ です。

    近点（太陽から $R_"E" = 1$~au）での速さ $v_"A"$ は、全エネルギーの式から求めます。
    $ 1 / 2 v_"A"^2 - (G M) / R_"E" = -(G M) / (2 a), quad v_"A"^2 = (G M) / R_"E" (2 - R_"E" / a) $
    $G M \/ R_"E"$ は、地球の公転の速さの2乗 $30^2$ です。$R_"E" \/ a = 1 \/ 5$ を入れると、次の値になります。
    $ v_"A" = 30 sqrt(9 / 5) = 90 / sqrt(5) = 18 sqrt(5) approx 40.25 "km/s" $

    地球は同じ向きに 30 km/s で動いているので、探査機は、地球から十分離れたところで、地球から見て $40.25 - 30 = 10.25$~km/s の速さをもっていればよいことになります。

    地球のそばでは、地球の引力だけを考えます。地表での打ち上げの速さを $v_0$、地球から離れたあとに残る速さを $v_"E"$ とします。脱出速度 $v_"esc"$ は $v_"esc"^2 \/ 2 = G M_"E" \/ R$（地球の質量 $M_"E"$、半径 $R$）を満たすので、エネルギーの保存から次の式になります。
    $ 1 / 2 v_0^2 - 1 / 2 v_"esc"^2 = 1 / 2 v_"E"^2, quad v_0 = sqrt(11.2^2 + 10.25^2) = sqrt(230.5) approx 15.2 "km/s" $

    #kotae[$e = 0.8$、近点での速さは $18 sqrt(5) approx 40.25$~km/s。\ 地球から離れたあとに 10.25 km/s 残すので、打ち上げの速さは $sqrt(11.2^2 + 10.25^2) approx 15.2$~km/s。]

    #strong[(3)]　軌道の方程式は $r = p \/ (1 + e cos phi)$ で、$p$ の値は $a (1 - e^2) = 5 times 0.36 = 1.8$~au です。木星の軌道の $r = 5$~au を入れると
    $ 1 + 0.8 cos phi = 1.8 / 5 = 0.36, quad cos phi = -0.64 / 0.8 = -4 / 5 $
    です。この点は $r = a$ の点で、図1のように、楕円の短い軸の端 B にあたります。

    速さは、(2) と同じエネルギーの式で $r = a$ とすると
    $ v^2 = G M (2 / a - 1 / a) = (G M) / a = V_"J"^2 $
    となり、木星の公転の速さと同じです。

    $bold(e)_phi$ 成分は角運動量から求めます。近点では速度が $bold(e)_phi$ の向きなので、$r times$（$bold(e)_phi$ 成分）の値は $1 times 18 sqrt(5)$（au·km/s）です。これは一定なので、$r = 5$~au での $bold(e)_phi$ 成分は $18 sqrt(5) \/ 5$~km/s で、$V_"J" = 6 sqrt(5)$~km/s の $3 \/ 5$ 倍です。

    速さが $V_"J"$ なので、$bold(e)_r$ 成分の大きさは $sqrt(1 - (3 \/ 5)^2) V_"J" = (4 \/ 5) V_"J"$ です。探査機は近点から遠点へ向かう途中で、太陽から遠ざかっているので、符号は正です。

    #kotae[$r = a$ から $cos phi = -4 \/ 5$ で、速さは $V_"J"$。角運動量の保存から $bold(e)_phi$ 成分が $(3 \/ 5) V_"J"$、残りの $bold(e)_r$ 成分が $(4 \/ 5) V_"J"$。]

    #strong[(4)]　面積速度は一定なので、かかる時間は、掃いた面積に比例します。1周の時間 $T$ で、楕円の面積 $pi a b$ を掃きます。

    近点 A から B まで、太陽 S と探査機を結ぶ線分が掃くのは、図1の青い部分です。これは、楕円の中心を C として、楕円の4分の1（A、C、B で囲まれた部分）から、三角形 CSB を除いたものです。S と C の距離は $a e$、CB の長さは $b$ なので、かかる時間 $t$ は次のとおりです。
    $ t = T / (pi a b) ((pi a b) / 4 - (a e b) / 2) = T (1 / 4 - e / (2 pi)) $

    #zu([1], fig1, [探査機の軌道（青）と、地球・木星の軌道（破線）。S は太陽、C は楕円の中心で、B の矢印は探査機の速度。探査機が A から B まで進むあいだに、S と探査機を結ぶ線分が掃く面積（青い部分）は、楕円の4分の1から三角形 CSB（橙）を除いたもの。])

    楕円の長半径は木星の軌道の半径と同じ 5 au なので、$T$ も木星の周期と同じ $5 sqrt(5)$ 年です。$0.8 \/ (2 pi) approx 0.1273$ なので、時間は約1.4年です。
    $ t approx 11.18 times (0.25 - 0.1273) = 11.18 times 0.1227 approx 1.37 "年" $

    このあいだに、木星は $360 degree times 0.1227 approx 44 degree$ 進みます。いっぽう、$cos phi = -0.80$ から、探査機は約 $143 degree$ 進みます。B で出会うには、出発のとき、木星は探査機（地球）より、差の $143 degree - 44 degree = 99 degree$ だけ先にいなければなりません。

    #kotae[掃く面積が「楕円の4分の1 − 三角形」なので $t = T (1 \/ 4 - e \/ (2 pi)) approx 1.4$ 年。\ 木星は、出発のとき約 $99 degree$ 先にいればよい。]

    #strong[(5)]　木星の速度は、$bold(e)_phi$ の向きに $V_"J"$、つまり $(0, 1) V_"J"$ です。木星から見た探査機の速度は、これを引いて
    $ (4 / 5, 3 / 5 - 1) V_"J" = (4 / 5, -2 / 5) V_"J" $
    です。大きさ $w$ は、成分の2乗の和から求まります。
    $ w^2 = (16 / 25 + 4 / 25) V_"J"^2 = 4 / 5 times 180 = 144 space "km"^2"/s"^2, quad w = 12.0 "km/s" $

    ここから先は、木星から見た運動です。探査機は木星よりずっと軽いので、止まった木星のまわりの運動とみなせます。遠くで速さ $w > 0$ をもつので、全エネルギーは正で、軌道は双曲線です。全エネルギーと離心率の関係 $E = k (e_"J"^2 - 1) \/ (2 p)$（$k = G M_"J" m$）を1 kg あたりに直し、遠くでのエネルギー $w^2 \/ 2$ と等しいとおきます。最も近い点の距離が $r_"p" = p \/ (1 + e_"J")$ なので、$p = r_"p" (1 + e_"J")$ を入れます。
    $ w^2 / 2 = (G M_"J" (e_"J"^2 - 1)) / (2 r_"p" (1 + e_"J")) = (G M_"J" (e_"J" - 1)) / (2 r_"p") $
    $e_"J"$ について解くと、1つ目の式 $e_"J" = 1 + r_"p" w^2 \/ (G M_"J")$ が出ます。

    次に、向きの変わる角です。木星から最も近い点の向きを角の基準にします。遠く離れると $r -> infinity$ なので、$1 + e_"J" cos phi -> 0$ です。離れていく向きの角を $phi_infinity$ とすると、$cos phi_infinity = -1 \/ e_"J"$ です。軌道は基準の向きについて対称なので、やってきたのは角 $-phi_infinity$ の方向からです。

    離れたあとの速度は、角 $phi_infinity$ の向きです。やってくるときの速度は、角 $-phi_infinity$ の遠くから木星へ向かうので、向きの角は $180 degree - phi_infinity$ です。向きの変わる角は、この差で
    $ chi = phi_infinity - (180 degree - phi_infinity) = 2 phi_infinity - 180 degree, quad "つまり" quad phi_infinity = 90 degree + chi / 2 $
    です。$cos (90 degree + chi \/ 2) = -sin (chi \/ 2)$ なので、$cos phi_infinity = -1 \/ e_"J"$ から $sin (chi \/ 2) = 1 \/ e_"J"$ が得られます。

    #kotae[木星から見た速度は $(4 \/ 5, -2 \/ 5) V_"J"$ で、$w = sqrt(144) = 12.0$~km/s。\ 遠くのエネルギー $w^2 \/ 2$ から $e_"J" = 1 + r_"p" w^2 \/ (G M_"J")$、遠くでの向き $cos phi_infinity = -1 \/ e_"J"$ から $sin (chi \/ 2) = 1 \/ e_"J"$。]

    #strong[(6)]　$chi = 90 degree$ なので、$1 \/ e_"J" = sin 45 degree = 1 \/ sqrt(2)$、つまり $e_"J" = sqrt(2)$ です。(5) の1つ目の式を $r_"p"$ について解き、$w = 1.20 times 10^4$~m/s を入れます。
    $ r_"p" = (sqrt(2) - 1) (G M_"J") / w^2 = 0.414 times (1.27 times 10^17) / (1.44 times 10^8) approx 3.65 times 10^8 "m" $
    木星の半径で割ると $3.65 times 10^8 \/ (7.1 times 10^7) approx 5.1$ 倍です。木星にぶつからずに通れます。

    #kotae[$r_"p" approx 3.7 times 10^8$~m で、木星の半径の約5.1倍。]

    #strong[(7)]　木星から見た速さは、遠く離れると通る前と同じ $w$ に戻ります。変わるのは向きだけです。前の速度 $(4 \/ 5, -2 \/ 5) V_"J"$ を、木星の進む向き $bold(e)_phi$ の側へ $90 degree$ 回します。

    $bold(e)_r$ から $bold(e)_phi$ への向きに $90 degree$ 回すと、$bold(e)_r$ は $bold(e)_phi$ に、$bold(e)_phi$ は $-bold(e)_r$ に移るので、成分 $(x, y)$ は $(-y, x)$ になります。回したあとは $(2 \/ 5, 4 \/ 5) V_"J"$ です。木星の速度 $(0, 1) V_"J"$ を足すと、太陽から見た速度になります。
    $ (2 / 5, 4 / 5 + 1) V_"J" = (2 / 5, 9 / 5) V_"J" $

    速さの2乗は $(4 + 81) \/ 25 times 180 = 612 space "km"^2"/s"^2$ で、速さは約 24.7 km/s です。いっぽう、5 au のところで太陽の引力をふりきる速さは、円軌道の速さの $sqrt(2)$ 倍です。その2乗は $2 V_"J"^2 = 360 space "km"^2"/s"^2$（約 19.0 km/s）で、612 はこれより大きいので、探査機は太陽系を出られます。

    遠く離れたあとの速さ $v_infinity$ は、エネルギーの保存から次のとおりです。
    $ v_infinity^2 = 612 - 360 = 252, quad v_infinity = sqrt(252) = 6 sqrt(7) approx 15.9 "km/s" $

    木星に頼らない場合は、1 au のところで、遠くで残る分に、太陽の引力をふりきる分を足した速さが要ります。1 au でふりきる速さの2乗は $2 times 30^2 = 1800$ なので、太陽から見た速さは $sqrt(252 + 1800) = sqrt(2052) approx 45.3$~km/s です。地球の速さを引くと 15.3 km/s で、(2) と同じように、地表からの速さが出ます。
    $ sqrt(11.2^2 + 15.3^2) = sqrt(359.5) approx 19.0 "km/s" $
    木星を使えば、15.2 km/s で済んでいました。

    #kotae[$(4 \/ 5, -2 \/ 5) V_"J"$ を $90 degree$ 回して木星の速度を足すと $(2 \/ 5, 9 \/ 5) V_"J"$、約 24.7 km/s。\ $sqrt(2) V_"J" approx 19.0$~km/s より速いので太陽系を出られ、遠くで約 15.9 km/s 残る。木星なしでは $sqrt(11.2^2 + 15.3^2) approx 19.0$~km/s が必要。]

    #strong[(8)]　通りすぎる前後で、太陽からの距離は同じとしているので、増えたのは運動エネルギーです。1 kg あたりでは、次の値になります。
    $ (612 - 180) / 2 = 216 space "km"^2"/s"^2 = 2.16 times 10^8 "J/kg" $

    このエネルギーは、木星の公転の運動エネルギーから来ました。探査機が木星に引かれるとき、木星も探査機に、逆向きの同じ大きさの力で引かれます。運動量保存則から、探査機が $bold(e)_phi$ の向きに得た運動量と同じだけ、木星は $bold(e)_phi$ の向きの運動量を失います。探査機の $bold(e)_phi$ 成分の増えた分は $(9 \/ 5 - 3 \/ 5) V_"J" = (6 \/ 5) V_"J"$ なので、木星の遅くなる分 $Delta V$ は
    $ Delta V = (1000 times 1.2 times 1.34 times 10^4) / (1.9 times 10^27) approx 8.5 times 10^(-21) "m/s" $
    です。木星は重いので、この変化は、はかることもできないほど小さいものです。

    なお、これは通りすぎた直後の値です。全エネルギーの減った木星は、このあと、わずかに小さい軌道を回ります。円軌道の速さは $sqrt(r)$ に反比例するので、長い時間でならすと、公転の速さは、かえってごくわずかに速くなります。

    速くなる理由を、図2の速度の図で見ます。木星から見た速度（緑の矢印）は、通りすぎる前後で長さが同じで、向きだけが変わります。太陽から見た速度は、これに木星の速度（黒の矢印）を足したものです。通る前は、緑の矢印が木星の速度と逆向きの成分をもっていたので、足すと短くなっていました。通ったあとは、緑の矢印が木星の進む向きに近くなるので、足すと長くなります。

    #zu([2], fig2, [太陽から見た速度の図（単位は $V_"J"$）。木星から見た速度 $w$（緑）は、長さを変えずに $90 degree$ 向きを変える。木星の速度（黒）に足した結果が、通る前（青）と通ったあと（橙）の、太陽から見た速度。])

    #kotae[1 kg あたり約 $2.2 times 10^8$~J で、木星の公転の運動エネルギーから来た。木星は、通りすぎた直後に約 $8.5 times 10^(-21)$~m/s だけ遅い。\ 木星から見た速度の向きが木星の進む向きに近づき、木星の速度との和が長くなる（図2）。]
  ]
  #verify(
    unit: [$r_"p" w^2 \/ (G M_"J")$ の単位は $"m" dot "m"^2"/s"^2$ を $"m"^3"/s"^2$ で割ったもので、単位のない数になり、$e_"J"$ と合います。(4) の時間の式では、かっこの中が単位のない数なので、$T$ と同じ年になります。],
    limit: [(4) で $e -> 0$ とすると、時間は $T \/ 4$ です。円軌道なら4分の1周にあたり、合っています。(5) で $r_"p" -> infinity$（遠くを通る）とすると、$e_"J" -> infinity$ で $chi -> 0$ となり、向きは変わりません。$w -> 0$ なら $e_"J" -> 1$、$chi -> 180 degree$ で、来た方向へ戻る放物線に近づきます。],
    number: [エネルギーの出どころを、木星の側から確かめます。$Delta V$ はとても小さいので、木星が失う運動エネルギーは
      $ M_"J" V_"J" Delta V = 1.9 times 10^27 times 1.34 times 10^4 times 8.5 times 10^(-21) approx 2.2 times 10^11 "J" $
      です。探査機 1000 kg が得たエネルギー $1000 times 2.16 times 10^8 approx 2.2 times 10^11$~J と一致します。],
  )
  #pitfall[
    #slip([打ち上げの速さを $11.2 + 10.25 = 21.45$~km/s とする], [足し算になるのは、速さではなくエネルギー（速さの2乗）です。], [21.45 km/s で打ち上げると、離れたあとに $sqrt(21.45^2 - 11.2^2) approx 18.3$~km/s も残り、10.25 km/s に戻りません。])
    #slip([A から B までの時間を、4分の1周だから $T \/ 4 approx 2.8$ 年とする], [太陽は楕円の中心 C ではなく焦点 S にあります。近点の側では、太陽に近いので速く動きます。], [残りの、B から遠点までの時間も $T \/ 4$ になってしまい、「太陽に近いほど速い」ことと合いません。])
    #slip([「木星に引かれて速くなったから、その速さが残る」と考える], [木星から見ると、近づくときに速くなった分は、離れるときに引き戻されて、ちょうど消えます。], [最も近づいたときの速さは、木星から見て約 29 km/s ですが、遠く離れると 12.0 km/s に戻ります。増えるのは、木星が動いているからです。木星が止まっていたら、太陽から見た速さも増えません。])
  ]
  #further[
    惑星のそばを通って速度を変える方法を、スイングバイと呼びます。この問題では、探査機は木星の後ろ側を通り、進む向きに引かれて速くなりました。前側を通れば、逆に遅くなります。(5) の「双曲線で向きの変わる角」は、第7巻第10節「ラザフォード散乱」で、原子核のそばを通る粒子について、もう一度使います。
  ]
]
