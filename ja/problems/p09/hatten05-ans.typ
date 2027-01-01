#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：反時計回りの成分 b|cos(δ/2)|（青）と時計回りの成分 b|sin(δ/2)|（橙の破線）。横軸は δ = (ω0 − ω3) t。上に輪の印
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.55
  let sy = 1.6
  let st = (paint: c.sub, thickness: 0.5pt)
  let pi = calc.pi
  line((-0.15, 0), (2 * pi * sx + 0.45, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.15), (0, 1.2 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2 * pi * sx + 0.51, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$])
  content((-0.12, 1.2 * sy + 0.05), anchor: "east", lab(size: 8pt, fill: c.sub)[振れ幅])
  line((-0.06, sy), (0.06, sy), stroke: st)
  content((-0.12, sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$b$])
  let u = d => calc.abs(calc.cos(d / 2 * 1rad))
  let v = d => calc.abs(calc.sin(d / 2 * 1rad))
  fplot(u, 0, 2 * pi, sx: sx, sy: sy, n: 160, stroke: (paint: c.blue, thickness: 1.3pt))
  fplot(v, 0, 2 * pi, sx: sx, sy: sy, n: 160, stroke: (paint: c.orange, thickness: 1.3pt, dash: "dashed"))
  for (d, tx) in ((pi / 2, [$t_1 \/ 2$]), (pi, [$t_1$]), (2 * pi, [$2 t_1$])) {
    line((d * sx, 0), (d * sx, sy * 1.02), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
    line((d * sx, -0.06), (d * sx, 0.06), stroke: st)
    content((d * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, tx))
  }
  content((3.02 * sx, 0.64 * sy), anchor: "east", lab(size: 8.5pt, fill: c.blue)[反時計回り])
  content((3.27 * sx, 0.7 * sy), anchor: "west", lab(size: 8.5pt, fill: c.orange)[時計回り])
  // 輪の印
  let ring(d, kind) = {
    let o = (d * sx, sy * 1.02 + 0.62)
    circle(o, radius: 0.3, stroke: (paint: c.line, thickness: 0.8pt))
    for a in (90, 210, 330) { circle((o.at(0) + 0.3 * calc.cos(a * 1deg), o.at(1) + 0.3 * calc.sin(a * 1deg)), radius: 0.06, fill: if a == 90 { c.ink } else { c.sub }, stroke: none) }
    if kind == "ccw" { arc(o, start: 20deg, stop: 170deg, radius: 0.46, anchor: "origin", stroke: (paint: c.blue, thickness: 1.1pt), mark: (end: "stealth", fill: c.blue, scale: 0.5)) }
    if kind == "cw" { arc(o, start: 160deg, stop: 10deg, radius: 0.46, anchor: "origin", stroke: (paint: c.orange, thickness: 1.1pt), mark: (end: "stealth", fill: c.orange, scale: 0.5)) }
    if kind == "stand" { arc(o, start: 125deg, stop: 55deg, radius: 0.46, anchor: "origin", stroke: (paint: c.ink, thickness: 1.1pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.45)) }
  }
  ring(0.32, "ccw")
  ring(pi / 2, "stand")
  ring(pi, "cw")
  ring(2 * pi, "ccw")
})

#solution([5], level: "hatten", title: [1つだけ重いおもりが、縮退をほどく], aim: [動かないおもりのある形と直交の条件から、3つの基準振動を計算少なく見つけること。角振動数のわずかな差が、長い時間のあとに、動きの向きを入れかえることを、うなりと同じ考えで示すこと。], fuda: "9-3, 9-8, 9-9, 2-1", back: [第3節の輪の上の3つのおもり、第8節の質量をかけた内積、第9節の輪の列、第2巻第1節の1次の近似])[
  #plan[
    重いのはおもり1だけなので、「おもり1が動かない形」があれば、その角振動数は $epsilon$ に関係しないはずです。全体がそろって回る形と合わせて、2つがすぐに見つかり、残りの1つは、質量をかけた内積の直交から決まります。

    (3) では、はじめの位置と速度を2つの基準振動に分けます。角振動数がわずかに違うので、位相の差が少しずつ開きます。差が $pi$ になると、片方の符号だけが逆になり、山の移る向きが入れかわります。
  ]
  #solve[
    #strong[(1)]　運動方程式は、質量のところだけが違います。
    $ m (1 + epsilon) x''_1 &= -k (2 x_1 - x_2 - x_3) \
      m x''_2 &= -k (2 x_2 - x_3 - x_1) \
      m x''_3 &= -k (2 x_3 - x_1 - x_2) $
    形を $(v_1, v_2, v_3)$、角振動数を $omega$ とすると、左辺の $x''_n$ は $-omega^2 v_n$ に置きかわります。

    #strong[1つ目]。$(1, 1, 1)$ では右辺がすべて0なので、$omega = 0$ です。ばねは伸びず、全体がそろって輪を回ります。

    #strong[2つ目]。おもり1が動かない形（$v_1 = 0$）を探します。1つ目の式から $v_2 + v_3 = 0$ なので、$(0, 1, -1)$ です。2つ目の式に入れると
    $ -m omega^2 = -k (2 + 1 - 0) quad "より" quad omega^2 = (3 k) / m $
    です。3つ目の式からも同じ値が出ます。

    #strong[3つ目]。角振動数の違う基準振動は、質量をかけた内積で直交します。$(0, 1, -1)$ と直交するには $v_2 = v_3$ が必要なので、形を $(p, 1, 1)$ とおきます。$(1, 1, 1)$ との内積が0になる条件から
    $ m (1 + epsilon) p + m + m = 0 quad "より" quad p = -2 / (1 + epsilon) $
    です。2つ目の式に入れて、角振動数を求めます。
    $ m omega^2 = k (2 - 1 - p) = k (1 + 2 / (1 + epsilon)) quad "より" quad omega^2 = k / m dot (3 + epsilon) / (1 + epsilon) $

    直交から決めた形が、本当に基準振動になっているでしょうか。まだ使っていない1つ目の式で確かめます。
    $ "左辺" &= -m (1 + epsilon) omega^2 p = 2 m omega^2 = 2 k (3 + epsilon) / (1 + epsilon) \
      "右辺" &= -k (2 p - 1 - 1) = k (4 / (1 + epsilon) + 2) = 2 k (3 + epsilon) / (1 + epsilon) $
    等しいので、たしかに基準振動です。

    内積は、$(1, 1, 1)$ と $(0, 1, -1)$ では $m - m = 0$、$(0, 1, -1)$ と $(p, 1, 1)$ でも $m - m = 0$ です。$(1, 1, 1)$ と $(p, 1, 1)$ では、$p$ の決め方から0です。

    #kotae[
      $(1, 1, 1)$ で $omega = 0$、$(0, 1, -1)$ で $omega = sqrt(3 k \/ m)$、\
      $(-2 \/ (1 + epsilon), 1, 1)$ で $omega = sqrt((k \/ m)(3 + epsilon) \/ (1 + epsilon))$。質量をかけた内積で直交。
    ]

    #strong[(2)]　$epsilon = 0$ とすると、どちらも $sqrt(3 k \/ m)$ なので、$omega_0 = sqrt(3 k \/ m)$ です。変わるほうの角振動数を $omega_3$ とし、$omega_0$ でくくります。
    $ omega_3 = omega_0 sqrt((1 + epsilon \/ 3) / (1 + epsilon)) $
    $epsilon$ が小さいとき、1次の近似で $sqrt(1 + epsilon \/ 3) approx 1 + epsilon \/ 6$、$1 \/ sqrt(1 + epsilon) approx 1 - epsilon \/ 2$ です。かけ合わせて、$epsilon^2$ の項を落とすと
    $ omega_3 approx omega_0 (1 + epsilon / 6 - epsilon / 2) = omega_0 (1 - epsilon / 3) $
    となります。差は $omega_0 - omega_3 approx (epsilon \/ 3) omega_0$ です。

    #strong[片方が変わらない理由]。$(0, 1, -1)$ では、おもり1は両どなりから逆向きに同じ大きさで引かれ、いつも止まっています。止まっているおもりの質量がいくらでも、運動は変わりません。もう1つの形では、おもり1がいちばん大きく動くので、重くなった分だけゆっくりになります。

    #kotae[差は $omega_0$ の $epsilon \/ 3$ 倍。$(0, 1, -1)$ ではおもり1が動かないので、その質量が変わっても角振動数は変わらない。]

    #strong[(3)]　#strong[はじめの動きを分ける]。与える動きを加法定理で開くと
    $ x_n = b cos alpha_n cos omega_0 t + b sin alpha_n sin omega_0 t, quad alpha_n = (2 pi (n - 1)) / 3 $
    です。$cos alpha_n$ を並べると $(1, -1 \/ 2, -1 \/ 2)$、$sin alpha_n$ を並べると $(0, sqrt(3) \/ 2, -sqrt(3) \/ 2)$ です。$t = 0$ の位置は $cos alpha_n$ の形、速度は $sin alpha_n$ の形をしています。

    速度の形は、$(0, 1, -1)$ の定数倍です。位置の形は、$epsilon$ の小さな違いを無視すると、$(-2 \/ (1 + epsilon), 1, 1)$ の $-1 \/ 2$ 倍です（はじめの位置には、$(1, 1, 1)$ の形も $epsilon b \/ 3$ ほど入りますが、動かないずれのままで、これも無視できます）。

    したがって、位置から始まるほうは角振動数 $omega_3$、速度から始まるほうは $omega_0$ で、別々に単振動します。
    $ x_n approx b cos alpha_n cos omega_3 t + b sin alpha_n sin omega_0 t $
    $epsilon = 0$ の動きとの違いは、$omega_3$ が $omega_0$ よりわずかに小さいことだけです。

    #strong[位相の差]。遅れの角を $delta = (omega_0 - omega_3) t = (epsilon \/ 3) omega_0 t$ とおくと、$cos omega_3 t = cos (omega_0 t - delta)$ です。はじめのうちは $delta$ が小さく、山は反時計回りに移ります。しかし、$delta$ は時間とともに少しずつ大きくなります。区切りのよいところを見ます。

    $delta = pi \/ 2$ では、$cos (omega_0 t - pi \/ 2) = sin omega_0 t$ なので
    $ x_n approx b (cos alpha_n + sin alpha_n) sin omega_0 t $
    です。3つのおもりは、$1 : 0.37 : (-1.37)$ の決まった形のまま、同時に0を通って振動します。山はどちらへも移りません。

    $delta = pi$ では、$cos (omega_0 t - pi) = -cos omega_0 t$ なので
    $ x_n approx -b (cos alpha_n cos omega_0 t - sin alpha_n sin omega_0 t) = -b cos (alpha_n + omega_0 t) $
    です。時刻 $t$ の前の符号が、はじめの動きと逆になりました。山は、時計回りに移ります。

    #strong[はじめて逆になること]。途中のようすも調べます。2つの角の真ん中を $psi = omega_0 t - delta \/ 2$ とおくと、$omega_0 t - delta = psi - delta \/ 2$、$omega_0 t = psi + delta \/ 2$ です。加法定理で
    $ cos (psi - delta / 2) &= cos psi cos delta / 2 + sin psi sin delta / 2 \
      sin (psi + delta / 2) &= sin psi cos delta / 2 + cos psi sin delta / 2 $
    と開き、$x_n approx b cos alpha_n cos (psi - delta \/ 2) + b sin alpha_n sin (psi + delta \/ 2)$ に入れて、$cos (delta \/ 2)$ と $sin (delta \/ 2)$ でまとめます。
    $ x_n approx b cos delta / 2 cos (alpha_n - psi) + b sin delta / 2 sin (alpha_n + psi) $
    $psi$ は時間とともに増えるので、第1項は反時計回り、第2項は時計回りに山が移る動きです。2つの振れ幅 $b cos (delta \/ 2)$ と $b sin (delta \/ 2)$ は、$delta$ とともにゆっくり入れかわります（図2）。時計回りだけになるのは、$delta = pi$ がはじめてです。

    #zu([2], fig2, [反時計回りに移る動きの振れ幅（青）と、時計回りに移る動きの振れ幅（橙の破線）。$t_1$ は、はじめてちょうど逆回りになる時刻。輪の印は、そのころの山の移り方（黒い点が重いおもり1）。])

    #strong[時刻と回数]。$(epsilon \/ 3) omega_0 t_1 = pi$ から
    $ t_1 = (3 pi) / (epsilon omega_0), quad (omega_0 t_1) / (2 pi) = 3 / (2 epsilon) $
    です。$epsilon = 0.01$ では $3 \/ 0.02 = 150$ 回です。1% の質量の違いでも、150回振動するあいだに、山の移る向きをすっかり逆にしてしまいます。

    #kotae[反時計回りが弱まり、時計回りが強まる（$t_1 \/ 2$ では、山が移らない）。\ ちょうど逆になるのは $t_1 = 3 pi \/ (epsilon omega_0)$、$3 \/ (2 epsilon)$ 回振動したとき。\ $epsilon = 0.01$ では150回。]
  ]
  #verify(
    unit: [$k \/ m$ は 1/s² で、$epsilon$ は単位のない数なので、角振動数はどれも 1/s です。$t_1 = 3 pi \/ (epsilon omega_0)$ は s、振動の回数 $3 \/ (2 epsilon)$ は単位のない数です。],
    limit: [$epsilon -> 0$ では、形は $(1, 1, 1)$、$(0, 1, -1)$、$(-2, 1, 1)$ で、ふつうの内積でも直交し、2つの角振動数が重なります。$t_1$ は限りなく大きくなり、山はいつまでも反時計回りのままです。$epsilon -> infinity$（おもり1が動かない）では、$(0, 1, 1)$ の形で $omega^2 = k \/ m$ です。真ん中のばねが伸びず、おもり2と3が1本ずつのばねで振動する場合と一致します。],
    number: [$epsilon = 0.01$ を、近似しない式に入れると $omega_3 \/ omega_0 = sqrt(3.01 \/ 3.03) = 0.99669$ で、差は 0.00331 です。$epsilon \/ 3 = 0.00333$ とほぼ同じで、回数は $1 \/ (2 times 0.00331) approx 151$ 回です。],
  )
  #pitfall[
    #slip([(1) で、3つ目の形を、ふつうの内積の直交から $(-2, 1, 1)$ とする], [質量が違うときに直交するのは、質量をかけた内積です。], [1つ目の式からは $omega^2 = 3 k \/ [m (1 + epsilon)]$、2つ目の式からは $omega^2 = 3 k \/ m$ となり、1つの形なのに角振動数が食いちがいます。])
    #slip([(2) で、おもり1が $1 + epsilon$ 倍重いから、$omega_3 = omega_0 \/ sqrt(1 + epsilon)$ とする], [動いているのはおもり1だけではありません。重くなったのは3つのうちの1つです。], [差が $(epsilon \/ 2) omega_0$ となり、(3) の回数が $epsilon = 0.01$ で100回になります。近似しない式の 0.00331 と、0.005 を比べると気づけます。])
    #slip([(3) で、うなりの周期 $2 pi \/ (omega_0 - omega_3)$ を使い、300回とする], [この時刻には $delta = 2 pi$ で、反時計回りの動きにもどっています。], [$cos (omega_0 t - 2 pi) = cos omega_0 t$ なので、はじめとまったく同じ式になります。])
  ]
  #further[
    縮退していると、どの向きに基準振動の形を選んでもかまいませんでした。ところが、ほんの少しの違いを加えると、違いのつけ方（ここでは、どのおもりが重いか）に合った組だけが、基準振動として残ります。原子の中の電子のエネルギーが、弱い電場や磁場で分かれるようすも、同じ考え方で計算します（第43巻第3節「縮退のある摂動論」）。
  ]
]
