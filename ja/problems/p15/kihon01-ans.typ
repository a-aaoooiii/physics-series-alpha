#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：左＝4つの点の速度（V を 0.8 cm で描く）。右＝P を中心とする円の、車輪の中に入る部分（流線）
#let fig-k01a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.6
  let u = 0.8
  // 左
  line((-2.1, -R), (3.0, -R), stroke: (paint: c.ink, thickness: 0.9pt))
  circle((0, 0), radius: R, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.9pt))
  arr((0, 0), (u, 0), color: c.orange, w: 1.3pt)
  arr((0, R), (2 * u, R), color: c.orange, w: 1.3pt)
  arr((R, 0), (R + u, -u), color: c.orange, w: 1.3pt)
  for p in ((0, 0), (0, R), (R, 0)) { circle(p, radius: 0.055, fill: c.ink, stroke: none) }
  circle((0, -R), radius: 0.075, fill: c.red, stroke: none)
  content((-0.1, -0.05), anchor: "north-east", lab[O])
  content((-0.1, R + 0.06), anchor: "south-east", lab[A])
  content((R + 0.08, 0.08), anchor: "south-west", lab[B])
  content((-0.1, -R - 0.08), anchor: "north-east", lab[P])
  content((u / 2, 0.08), anchor: "south", lab(fill: c.orange)[$V$])
  content((2 * u + 0.08, R), anchor: "west", lab(fill: c.orange)[$2 V$])
  content((R + u + 0.06, -u + 0.05), anchor: "west", lab(fill: c.orange)[$sqrt(2) V$])
  content((0.05, -R - 0.08), anchor: "north-west", lab(size: 8pt, fill: c.red)[速度0])
  content((0.2, -R - 0.5), anchor: "north", lab[(a) 各点の速度])
  // 右
  let o = 7.2
  line((o - 2.4, -R), (o + 2.4, -R), stroke: (paint: c.ink, thickness: 0.9pt))
  circle((o, 0), radius: R, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.9pt))
  for k in (0.25, 0.5, 0.75, 1.0, 1.25, 1.5, 1.75) {
    // P からの距離 kR の円。ふちと交わる角は、鉛直からの角 q で cos q = k/2
    let q = calc.acos(k / 2)
    let rr = k * R
    curve(t => (o + rr * calc.sin(t * 1rad), -R + rr * calc.cos(t * 1rad)), -q.rad(), q.rad(), n: 60, stroke: (paint: c.blue, thickness: 1.1pt))
    // 向き（時計回り）
    let t0 = 0.12
    line((o + rr * calc.sin((t0 - 0.02) * 1rad), -R + rr * calc.cos((t0 - 0.02) * 1rad)), (o + rr * calc.sin(t0 * 1rad), -R + rr * calc.cos(t0 * 1rad)), stroke: (paint: c.blue, thickness: 1.1pt), mark: (end: "stealth", fill: c.blue, scale: 0.45))
  }
  circle((o, -R), radius: 0.075, fill: c.red, stroke: none)
  content((o + 0.05, -R - 0.08), anchor: "north-west", lab(fill: c.red)[P])
  content((o, -R - 0.5), anchor: "north", lab[(b) 流線])
})

// 図3：ふちの印の通り道。車輪の半径 0.75 cm、1周で 2πR = 4.71 cm。はじめに P にあった印。破線は、t = 半周のときの流線（半径 2R の円）の一部
#let fig-k01b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 0.95
  let W = 2 * calc.pi * R
  line((-1.3, 0), (W + 1.4, 0), stroke: (paint: c.ink, thickness: 0.9pt))
  for x in (0, W / 2, W) { circle((x, R), radius: R, stroke: (paint: c.line, thickness: 0.8pt)) }
  // 上端を通る瞬間の流線：接点 (W/2, 0) を中心とする半径 2R の円の一部
  curve(t => (W / 2 + 2 * R * calc.sin(t * 1rad), 2 * R * calc.cos(t * 1rad)), -1.05, 1.05, n: 60, stroke: (paint: c.blue, thickness: 1pt, dash: "dashed"))
  curve(t => (R * (t - calc.sin(t * 1rad)), R * (1 - calc.cos(t * 1rad))), 0, 2 * calc.pi, n: 120, stroke: (paint: c.orange, thickness: 1.5pt))
  for (x, y) in ((0, 0), (W / 2, 2 * R), (W, 0)) { circle((x, y), radius: 0.07, fill: c.orange, stroke: none) }
  circle((W / 2, 0), radius: 0.07, fill: c.red, stroke: none)
  line((W / 2, 0.08), (W / 2, 2 * R - 0.08), stroke: (paint: c.sub, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((W / 2 + 0.07, R), anchor: "west", lab(fill: c.sub)[$2 R$])
  line((0, -0.32), (W, -0.32), stroke: (paint: c.sub, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((W / 2, -0.38), anchor: "north", lab(fill: c.sub)[$2 pi R$])
  line((W * 0.2, 2 * R + 0.12), (W * 0.27, R * 1.69), stroke: (paint: c.orange, thickness: 0.5pt))
  content((W * 0.2, 2 * R + 0.14), anchor: "south-east", lab(fill: c.orange)[印の通り道])
  line((W / 2 + 1.45, 2 * R + 0.12), (W / 2 + 1.15, 1.56), stroke: (paint: c.blue, thickness: 0.5pt))
  content((W / 2 + 1.3, 2 * R + 0.14), anchor: "south-west", lab(fill: c.blue)[印が上端を通る瞬間の流線])
})

#solution([1], level: "kihon", title: [転がる車輪の、速度の場], aim: [成分で書かれた場の矢印を描き、書き直しで回る中心を見つけること。場が時間とともに変わるときは、流線と通り道が違うと説明できること。], fuda: "15-1, 7-2", back: [第1節の流線の求め方、よくある誤解「電気力線は電荷の道すじ」。第7巻第2節のすべらない条件])[
  #plan[$V = omega R$ を入れると、$bold(v)$ の2つの成分がどちらも $omega$ でくくれます。すると、P から見た位置だけで書けて、「P のまわりを回る場」だと読めます。流線は、接線の向きと場の向きを比べて確かめます。(3) では、場そのものが時間とともにどう変わるかに注目します。]
  #solve[
    #strong[(1)]　それぞれの点の $x$、$y$ を、$bold(v) = (V + omega y, thin -omega x, thin 0)$ に入れます。$omega R = V$ なので、次のとおりです。
    - O$(0, 0)$：$bold(v) = (V, 0, 0)$、大きさ $V$
    - A$(0, R)$：$bold(v) = (V + omega R, 0, 0) = (2 V, 0, 0)$、大きさ $2 V$
    - B$(R, 0)$：$bold(v) = (V, -omega R, 0) = (V, -V, 0)$、大きさ $sqrt(V^2 + V^2) = sqrt(2) V$
    - P$(0, -R)$：$bold(v) = (V - omega R, 0, 0) = (0, 0, 0)$、大きさ 0
    矢印は図2(a) です。すべらずに転がるので、床に触れている点は、床に対して動いていません。
    #kotae[O は $(V, 0, 0)$、A は $(2 V, 0, 0)$、B は $(V, -V, 0)$、P は $bold(0)$。\ 大きさは順に $V$、$2 V$、$sqrt(2) V$、0。]

    #zu([2], fig-k01a, [(a) 各点の速度。長さは速さに比例させてある。(b) この瞬間の流線。どれも接点 P を中心とする円の、車輪の中に入る部分で、時計回りに流れる。])

    #strong[(2)]　$V = omega R$ を入れて、$omega$ でくくります。
    $ bold(v) = (omega R + omega y, thin -omega x, thin 0) = omega (y + R, thin -x, thin 0) $
    これが $bold(0)$ になるのは、$y + R = 0$ と $x = 0$ が両方成り立つとき、つまり点 P$(0, -R)$ だけです。

    P から見た位置を $X = x$、$Y = y + R$ と書くと、$bold(v) = omega (Y, -X, 0)$ です。P からの距離を $ell = sqrt(X^2 + Y^2)$ とすると、速さは
    $ |bold(v)| = omega sqrt(Y^2 + X^2) = omega ell $
    で、P からの距離の $omega$ 倍です。

    流線を確かめます。P を中心とする半径 $ell$ の円を、真上から時計回りに測った角 $phi$ で
    $ (X, Y) = (ell sin phi, thin ell cos phi) $
    と表します。接線ベクトルは、$phi$ で微分して
    $ ((dif X) / (dif phi), (dif Y) / (dif phi)) = (ell cos phi, thin -ell sin phi) = (Y, -X) $
    です。$bold(v) = omega (Y, -X, 0)$ は、接線ベクトルの $omega$ 倍（正の数倍）なので、同じ向きです。だから、この円の車輪の中に入る部分が流線で、時計回りに流れています（図2(b)）。
    #kotae[$bold(v) = omega (y + R, thin -x, thin 0)$。0になるのは P だけ。流線は P を中心とする時計回りの円で、速さは $omega ell$（$ell$ は P からの距離）。]

    #strong[(3)]　すべらずに1周まわると、中心は車輪のまわりの長さ $2 pi R$ だけ進みます。印は、1周まわると中心から見て同じ位置に戻るので、印が進む距離も $2 pi R$ です。印がいちばん高くなるのは車輪の上端に来たときで、床からの高さは $2 R$ です。

    通り道が、P を中心とする半径 $ell$ の円だとしてみます。P は床の上の点なので、この円は、床から $ell$ の高さまで上がり、床と交わる2つの点のあいだは $2 ell$ です。いちばん高いところが $2 R$ なら、$ell = 2 R$ で、2つの点のあいだは $4 R$ のはずです。

    ところが、印は、床に着いてから次に床に着くまでに1周し、右へ $2 pi R$（およそ $6.3 R$）進みます。$4 R$ と合わないので、通り道は P を中心とする円ではありません（図3）。

    #zu([3], fig-k01b, [ふちにつけた印の通り道（橙）と、印が上端を通る瞬間の流線（青の破線）。流線は、そのときの接点（赤）を中心とする円。2つは印のところで接しているが、そこから先は離れていく。])

    流線は、ある1つの瞬間の矢印を、向きをたどってつないだ線です。印の速度は、どの瞬間にも、その瞬間の場の矢印と同じなので、印は、その瞬間の流線と同じ向きに動きます。

    けれども、少し時間がたつと、車輪も接点も右へ動いています。接点のまわりを回るという場の形は同じでも、回る中心が右へずれていくのです。印は、はじめの流線を最後までたどるのではなく、次々に新しくなる流線に、一瞬ずつ沿って動きます。だから、通り道は、1つの瞬間の流線とは違う曲線になります。
    #kotae[右へ $2 pi R$ 進み、高さは $2 R$ まで。P 中心の円なら $4 R$ のはずで合わない。\ 違う理由は、車輪の速度の場が、接点といっしょに動いて、時間とともに変わるから。]
  ]
  #verify(
    limit: [車輪が進まず、その場で回るだけなら、$bold(v) = (omega y, thin -omega x, thin 0)$ です。これは、原点のまわりを回る場 $(-y, x, 0)$ を逆向きにして $omega$ 倍したもので、速度が0の点は中心 O に戻ります。このとき場は時間とともに変わらず、印の通り道も O を中心とする円で、流線と一致します。],
    number: [P から A までは $2 R$、B までは $sqrt(2) R$、O までは $R$ です。(2) の「速さ $= omega times$ P からの距離」に入れると、$2 V$、$sqrt(2) V$、$V$ で、(1) と一致します。向きも確かめられます。B での $(V, -V, 0)$ と、P から B へ向かう $(R, R, 0)$ の内積は $V R - V R = 0$ で、直角です。],
  )
  #pitfall[
    - 流線を、中心 O のまわりの円だと考える→それは、中心といっしょに動く人が見た場 $(omega y, thin -omega x, thin 0)$ の流線です。床から見ると、一様な速度 $(V, 0, 0)$ が足されます。→O のまわりの円なら、O での速度は0のはずです。(1) で O の速度は $V$ なので、気づけます。
    - 「P の速度は0だから、P にある車輪の点は止まり続ける」と考える→速度が0なのは、その瞬間だけです。次の瞬間には、となりの点が床に触れています。→止まり続けるなら、印は1周しても進みません。(3) の $2 pi R$ と合わないので、気づけます。
  ]
  #further[印が上端を通る瞬間、通り道と流線は接していますが、曲がり方が違います。印の速さは $2 V$、加速度は中心へ向かって $V^2 \/ R$ です。円運動の「加速度 $=$ 速さの2乗 $div$ 半径」に入れると、通り道にその点でいちばんよく合う円の半径は $(2 V)^2 \/ (V^2 \/ R) = 4 R$ で、流線の円の半径 $2 R$ の2倍です。水の流れでも、流れが時間とともに変わるときは、流線と水の粒の通り道を区別します。これは第59巻第1節「連続体の記述と質量保存」で扱います。]
]
