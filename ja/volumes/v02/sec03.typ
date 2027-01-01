#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図3.1：単位円で、sin h ≤ h ≤ tan h を比べる
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 4.2
  let hh = 0.66
  let P = (R * calc.cos(hh * 1rad), R * calc.sin(hh * 1rad))
  let Tt = (R, R * calc.tan(hh * 1rad))
  // おうぎ形
  line((0, 0), ..range(31).map(i => { let a = hh * i / 30; (R * calc.cos(a * 1rad), R * calc.sin(a * 1rad)) }), close: true, fill: c.blue-l, stroke: none)
  // 三角形 OAT（外）と OAP（内）
  line((0, 0), (R, 0), Tt, close: true, stroke: (paint: c.orange, thickness: 0.9pt))
  line((0, 0), (R, 0), P, close: true, stroke: (paint: c.green, thickness: 0.9pt))
  // 円の一部
  line(..range(41).map(i => { let a = 0.95 * i / 40; (R * calc.cos(a * 1rad), R * calc.sin(a * 1rad)) }), stroke: (paint: c.ink, thickness: 0.9pt))
  line((-0.3, 0), (R + 0.6, 0), stroke: (paint: c.sub, thickness: 0.5pt))
  // P から下ろした垂線（sin h）
  line(P, (P.at(0), 0), stroke: (paint: c.green, thickness: 0.6pt, dash: "dashed"))
  content((0, 0), anchor: "north-east", lab[O])
  content((R, 0), anchor: "north-west", lab[A])
  content((P.at(0) + 0.05, P.at(1) + 0.12), anchor: "south", lab[P])
  content(Tt, anchor: "west", lab[T])
  content((P.at(0) - 0.08, P.at(1) / 2), anchor: "east", lab(size: 8pt, fill: c.green)[$sin h$])
  content((R + 0.08, Tt.at(1) / 2), anchor: "west", lab(size: 8pt, fill: c.orange)[$tan h$])
  content((0.75, 0.22), lab(size: 8pt)[$h$])
  content((R * 0.55, R * 0.12), lab(size: 8pt, fill: c.blue)[おうぎ形])
  content((R / 2, -0.15), anchor: "north", lab(size: 8pt)[1])
})

// 図3.2：sin x の接線の傾きが cos x
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.85, 1.2)
  let PI = calc.pi
  xy-axes(x0: 0, x1: 7.0, y0: -1.3, y1: 1.4, sx: sx, sy: sy, xt: (), yt: (-1, 1), xl: [$x$], yl: [$y$])
  for (v, t, an, dx) in ((PI / 2, [$pi \/ 2$], "north-east", -0.04), (PI, [$pi$], "north-east", -0.04), (3 * PI / 2, [$3 pi \/ 2$], "north-west", 0.04), (2 * PI, [$2 pi$], "north-west", 0.04)) {
    line((v * sx, -0.06), (v * sx, 0.06), stroke: (paint: c.sub, thickness: 0.5pt))
    content((v * sx + dx, -0.1), anchor: an, lab(size: 8pt, fill: c.sub)[#t])
  }
  fplot(x => calc.sin(x * 1rad), 0, 2 * PI, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.3pt))
  fplot(x => calc.cos(x * 1rad), 0, 2 * PI, sx: sx, sy: sy, stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
  // 接線（x = 0, π/2, π）
  for (x0, m) in ((0, 1), (PI / 2, 0), (PI, -1)) {
    let y0 = calc.sin(x0 * 1rad)
    line(((x0 - 0.8) * sx, (y0 - 0.8 * m) * sy), ((x0 + 0.8) * sx, (y0 + 0.8 * m) * sy), stroke: (paint: c.red, thickness: 1.1pt, dash: "dotted"))
  }
  content((2 * PI * sx + 0.08, 0.32), anchor: "west", lab(size: 8pt, fill: c.blue)[$sin x$])
  content((2 * PI * sx + 0.05, 1 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$cos x$])
})

#opener(no: 3, title: [三角関数の微分], subtitle: [くり返す変化の割合])

#goals(time: [80〜100分（三角関数と逆三角関数の両方を導くので長めです）],
  [弧度法の角 $h$ について、$sin h \/ h -> 1$（$h -> 0$）を図形から導ける],
  [#strong[三角関数の微分] $(sin x)' = cos x$、$(cos x)' = - sin x$ を導き、円を回る点の影の速度と加速度を計算できる],
  [#strong[逆三角関数] $arcsin x$、$arctan x$ を定義して導関数を求め、積分と運動の時間の計算に使える],
)

#prereq[第2節（逆関数の導関数の求め方）、第1巻第2〜5節（導関数、積・商・合成関数の微分、加速度と2階微分、定積分と基本定理）、第1巻第9・10節（ばねにつながれた物体の速さ、折り返し点）、高校の数学「三角関数」（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

ばねにつながれた物体の振動、振り子、回る車輪、音や光の波。物理には「同じ変化をくり返す」現象があふれています。

くり返す変化を表す関数が三角関数で、その変化の割合（導関数）がわかれば、振動する物体の速度や加速度が計算できます。

この節では、$sin x$ と $cos x$ の導関数を、単位円の中の3つの図形の面積を比べることから導きます。さらに、三角関数の逆関数を作ると、第1巻では求められなかった「ばねにつながれた物体が、ある位置に着くまでの時間」が計算できるようになります。

#recall(src: [高校の数学、第2節、第1巻第5節])[
  - 弧度法：半径1の円で、長さ $theta$ の弧を見こむ中心角を $theta$ rad（ラジアン）とします。$2 pi "rad" = 360 degree$ です。
  - 単位円の上で、$x$ 軸の正の向きから反時計回りに角 $theta$ だけ回った点の座標が $(cos theta, sin theta)$ です。$tan theta = sin theta \/ cos theta$、$sin^2 theta + cos^2 theta = 1$ です。
  - 加法定理：次の2つの式です。
    $ sin (a + b) = sin a cos b + cos a sin b, quad cos (a + b) = cos a cos b - sin a sin b $
    2つ目で $a = b = h \/ 2$ とすると、$1 - cos h = 2 sin^2 (h \/ 2)$ も出ます。
  - 逆関数の導関数（第2節）：$y = upright(e)^x$ の導関数は、$ln y = x$ の両辺を $x$ で微分して求めました。
  - 基本定理（第1巻第5節）：$F' = f$ なら $integral_a^b f(x) dif x = F(b) - F(a)$ です。原始関数をまとめて $integral f(x) dif x = F(x) + C$ と書きました。
]

#part[$sin h \/ h$ の極限]

#step(1, [3つの面積を比べる])[
  $0 < h < pi \/ 2$ とし、単位円の上に、角 $h$ の点 P と、点 A $= (1, 0)$、A での接線と直線 OP の交点 T をとります（図3.1）。3つの図形の面積を比べると
  $ underbrace(1 / 2 sin h, "三角形 OAP") <= underbrace(1 / 2 h, "おうぎ形 OAP") <= underbrace(1 / 2 tan h, "三角形 OAT") $
  です。おうぎ形の面積は、円の面積 $pi$ に、角の割合 $h \/ (2 pi)$ をかけた $h \/ 2$ です。各辺を $(1 \/ 2) sin h$（正の数）で割ると
  $ 1 <= h / (sin h) <= 1 / (cos h) $
  です。どの辺も正なので、逆数をとると不等号の向きが変わって
  $ cos h <= (sin h) / h <= 1 $
  となります。$h -> 0$ で $cos h -> 1$ なので、あいだにはさまれた $sin h \/ h$ も1に近づきます。$h < 0$ でも、$sin (-h) \/ (-h) = sin h \/ h$ なので同じです。
]

#zu("3.1", fig31, [単位円と、三角形 OAP（緑）、おうぎ形 OAP（青）、三角形 OAT（橙）。面積はこの順に大きく、$(1 \/ 2) sin h <= (1 \/ 2) h <= (1 \/ 2) tan h$。])

#theorem(title: [2つの極限])[
  角を弧度法で測るとき
  $ lim_(h -> 0) (sin h) / h = 1, quad lim_(h -> 0) (1 - cos h) / h = 0 $
  です。
]

1つ目の極限は、図3.1で角が小さいとき、垂線の長さ $sin h$ と弧の長さ $h$ がほとんど同じになることを表しています。2つ目は「思い出そう」の $1 - cos h = 2 sin^2 (h \/ 2)$ を使うと
$ (1 - cos h) / h = (2 sin^2 (h \/ 2)) / h = sin (h \/ 2) dot (sin (h \/ 2)) / (h \/ 2) $
と書けます。したがって $h -> 0$ で $0 times 1 = 0$ に近づきます。

#part[$sin x$ と $cos x$ の導関数]

#step(2, [加法定理を使う])[
  加法定理から $sin (x + h) = sin x cos h + cos x sin h$ なので
  $ (sin (x + h) - sin x) / h = cos x (sin h) / h - sin x (1 - cos h) / h $
  です。$h -> 0$ で、2つの極限から $cos x dot 1 - sin x dot 0 = cos x$ に近づきます。同じように $cos (x + h) = cos x cos h - sin x sin h$ から
  $ (cos (x + h) - cos x) / h = - sin x (sin h) / h - cos x (1 - cos h) / h -> - sin x $
  です。
]

#theorem(title: [三角関数の微分])[
  $x$ を弧度法で測るとき
  $ (sin x)' = cos x, quad (cos x)' = - sin x, quad (tan x)' = 1 / (cos^2 x) $
  です。これらをまとめて、三角関数の微分（derivatives of trigonometric functions）の公式と呼びます。
]

3つ目は、$tan x = sin x \/ cos x$ に商の微分を使って
$ (tan x)' = (cos x dot cos x - sin x dot (- sin x)) / (cos^2 x) = (cos^2 x + sin^2 x) / (cos^2 x) = 1 / (cos^2 x) $
です（最後に $sin^2 x + cos^2 x = 1$ を使いました）。

#zu("3.2", fig32, [$sin x$（実線）と、その接線（赤の点線）。接線の傾きは、$x = 0$ で1、$x = pi \/ 2$ で0、$x = pi$ で $-1$。これはちょうど、$cos x$（破線）のその点での値になっている。])

#readeq[
  - #strong[意味]：$sin x$ が増えていくところ（$0 < x < pi \/ 2$ など）では $cos x > 0$、$sin x$ がいちばん大きい $x = pi \/ 2$ では $cos x = 0$ です。グラフの傾きと値が一致しています（図3.2）。
  - #strong[符号]：$(cos x)' = - sin x$ のマイナスは、$x = 0$ から少し進むと $cos x$ が1から減っていくことに対応します。
  - #strong[単位]：角（rad）は「弧の長さ $div$ 半径」で、単位のない数です。だから $sin x$ と $cos x$ は、同じ「単位のない数」どうしです。
  - #strong[確かめ]：$x = 0$ での $sin x$ のグラフの傾きは、$cos 0 = 1$ です。ステップ1の $sin h \/ h -> 1$ は、原点での傾きが1であることを言っていたので、2つは一致しています。
]

#misread[
  「角を度で測っても、$sin$ の導関数は $cos$」は誤りです。$f(theta) = sin (theta degree)$（$theta$ は度の数）とすると、$theta degree = pi theta \/ 180$~rad なので、合成関数の微分から $f'(theta) = (pi \/ 180) cos (theta degree)$ と、余分な係数がつきます。

  $sin h \/ h -> 1$ は、弧度法だからこそ成り立つ関係です。そのため、微分では角をいつも弧度法で測ります。
]

#example("read-7",title: [円を回る点の影])[
  半径 $A$ の円の上を、点が一定の速さで回っています。1秒あたりに回る角を $omega$（単位 rad/s）とし、時刻 $t$ に角 $omega t$ の位置にいるとします。

  この点に $y$ 軸に平行な光を当てると、$x$ 軸の上にできる影の位置は $x(t) = A cos omega t$ です。合成関数の微分（中の関数 $omega t$ の導関数は $omega$）から
  $ v = (dif x) / (dif t) = - A omega sin omega t, quad a = (dif v) / (dif t) = - A omega^2 cos omega t = - omega^2 x $
  です。影の加速度は、いつも位置に比例し、原点のほうを向いています。高校の物理で学んだ、ばねにつながれた物体の往復運動（ばね振り子）と同じ特徴です。
]

#part[逆三角関数]

#step(3, [範囲をしぼって逆関数を作る])[
  $sin x$ は、$x$ をいろいろ変えると同じ値を何度もとるので、そのままでは逆関数を作れません。そこで $x$ を $-pi \/ 2 <= x <= pi \/ 2$ にしぼります。

  この範囲では $sin x$ は $-1$ から1まで増え続けるので、$-1 <= y <= 1$ の各 $y$ に対して、$sin x = y$ となる $x$ がちょうど1つ決まります。

  同じように、$tan x$ は $-pi \/ 2 < x < pi \/ 2$ で、各実数の値を1回ずつとります。
]

#definition(title: [定義　逆三角関数])[
  $-1 <= y <= 1$ に対して、$sin x = y$、$-pi \/ 2 <= x <= pi \/ 2$ となる $x$ を $arcsin y$ と書きます。実数 $y$ に対して、$tan x = y$、$-pi \/ 2 < x < pi \/ 2$ となる $x$ を $arctan y$ と書きます。

  これらを#strong[逆三角関数]（inverse trigonometric functions）と呼びます。
]

たとえば、$arcsin (1 \/ 2) = pi \/ 6$、$arctan 1 = pi \/ 4$ です。$cos x$ の定義域を $0 <= x <= pi$ にしぼると、逆関数は $arccos y = pi \/ 2 - arcsin y$ です。

$theta = arcsin y$ とおくと、$cos (pi \/ 2 - theta) = sin theta = y$ で、$pi \/ 2 - theta$ は0から $pi$ のあいだにあるからです。

#step(4, [導関数を求める])[
  $y = arcsin x$（$-1 < x < 1$）とおくと、$sin y = x$ です。両辺を $x$ で微分します。左辺は、合成関数の微分で $cos y dot (dif y \/ upright(d) x)$ になるので
  $ (dif y) / (dif x) = 1 / (cos y) $
  です。$y$ は $-pi \/ 2$ と $pi \/ 2$ のあいだにあり、そこでは $cos y$ は正なので
  $ cos y = sqrt(1 - sin^2 y) = sqrt(1 - x^2) $
  です。ここでは $arcsin x$ が微分できることを使いました。第2節で $upright(e)^x$ を考えたときと同じように、グラフを直線 $y = x$ について折り返してみます。$-pi \/ 2 < y < pi \/ 2$ では $sin y$ のグラフはなめらかで、傾き $cos y$ が0にならないので、折り返しても接線は縦になりません。両端の $y = plus.minus pi \/ 2$ では傾きが0なので、折り返すと接線は縦になり、$arcsin x$ は $x = plus.minus 1$ で微分できません。

  $y = arctan x$ のときは、$tan y = x$ の両辺を $x$ で微分して $\(1 \/ cos^2 y\)(dif y \/ upright(d) x) = 1$ です。したがって
  $ (dif y) / (dif x) = cos^2 y = 1 / (1 + tan^2 y) = 1 / (1 + x^2) $
  です。2つ目の等号では、$sin^2 y + cos^2 y = 1$ の両辺を $cos^2 y$ で割った式
  $ 1 + tan^2 y = 1 / (cos^2 y) $
  を使いました。
]

#theorem(title: [逆三角関数の導関数と積分])[
  $ (arcsin x)' = 1 / sqrt(1 - x^2) quad (-1 < x < 1), quad (arctan x)' = 1 / (1 + x^2) $
  です。したがって、$a > 0$ として
  $ integral 1 / sqrt(a^2 - x^2) dif x = arcsin x / a + C quad (|x| < a), quad integral 1 / (a^2 + x^2) dif x = 1 / a arctan x / a + C $
  です。
]

#block(width: 100%, sticky:true)[積分の式は、右辺を微分して確かめられます。たとえば、合成関数の微分から]
$ (dif) / (dif x) arctan x / a = 1 / (1 + x^2 \/ a^2) dot 1 / a = a / (a^2 + x^2) $
なので、これに $1 \/ a$ をかけると、被積分関数 $1 \/ \(a^2 + x^2\)$ に戻ります。$1 \/ \(1 + x^2\)$ の原始関数は、これまでに作った分数のべきや対数の表にはありません。逆三角関数を使うと、それが書けるのです。

#readeq[
  - #strong[意味]：$arcsin x$ のグラフの傾きは、$x = 0$ で1になり、$x$ が $plus.minus 1$ に近づくと限りなく大きくなります。$y = arcsin x$ とおいたときの $sin y$ の傾き $cos y$ が0に近づく部分を折り返すため、グラフが縦に立つからです。
  - #strong[符号]：$1 \/ sqrt(1 - x^2)$ も $1 \/ \(1 + x^2\)$ も正なので、$arcsin x$ と $arctan x$ は増え続ける関数です。
  - #strong[単位]：$a$ と $x$ が同じ単位（たとえば m）なら、$arcsin (x \/ a)$ は単位のない数、$(1 \/ a) arctan (x \/ a)$ は 1/m の単位で、どちらも被積分関数の単位に $dif x$ の単位をかけたものと一致します。
  - #strong[確かめ]：原点の近くでは、2つの極限から $sin y approx y$、$tan y approx y$ です。その逆関数も $arcsin x approx x$、$arctan x approx x$ で、$x = 0$ での傾きがどちらも1になることと合います。
]

#example("read-8",title: [ばねにつながれた物体が進む時間])[
  第1巻第9節で、ばね定数 $k$ のばねにつながれた質量 $m$ の物体を $x = A$（$A>0$）から静かに離すと、位置 $x$ での速さは、$omega = sqrt(k \/ m)$ とおくと $omega sqrt(A^2 - x^2)$ でした。

  離した直後は負の向きに動きます。反対側で折り返し、物体が $x = 0$ を正の向きに通過してから $x = A$ に着くまでは、$x$ は時刻とともに増え続けます。そこで逆に、時刻 $t$ を位置 $x$ の関数と見ます。

  その導関数は $dif t \/ upright(d) x = 1 \/ v$ です（理由は下の「手が止まりやすいところ」で確かめます）。$x = 0$ を通った時刻を $t = 0$ とすると、$0 <= x < A$ で
  $ t = integral_0^x 1 / (omega sqrt(A^2 - s^2)) dif s = 1 / omega arcsin x / A $
  です。これを $x$ について解くと、$x = A sin omega t$ です。この区間で、物体は正弦関数のグラフのとおりに動きます。

  $x = A$ では $v = 0$ なので、上の式はそのままでは使えません。$x$ を $A$ に近づけると、$t$ は $(1 \/ omega) arcsin 1 = pi \/ (2 omega)$ に近づくので、$x = A$ に着く時刻は $t = pi \/ (2 omega)$ です。

  速さ $omega sqrt(A^2 - x^2)$ は $x^2$ だけで決まるので、$A$ から0、0から $-A$、$-A$ から0へ進むときも、同じ時間 $pi \/ (2 omega)$ がかかります。

  したがって、往復して元に戻るまでの時間（周期）は、その4倍の $2 pi \/ omega = 2 pi sqrt(m \/ k)$ です。高校で学んだばね振り子の周期の式が、ここで導けました。
]

#stuck[
  #qa(
    [#study-ref("read-8")[解説例「ばねにつながれた物体が進む時間」]で、時刻 $t$ を位置 $x$ の関数と見てよいのはなぜですか。$dif t \/ upright(d) x = 1 \/ v$ は、分数をひっくり返しただけに見えます。],
    [$x$ が時刻とともに増え続ける区間では、時刻を1つ決めると位置が1つ決まり、逆に位置を1つ決めると時刻も1つ決まります。だから $t$ を $x$ の関数と見られます。$t(x(t)) = t$ の両辺を $t$ で微分すると、合成関数の微分から $(dif t \/ upright(d) x)(dif x \/ upright(d) t) = 1$ なので、$dif t \/ upright(d) x = 1 \/ v$ です。分数のように見えるのは、合成関数の微分がそういう形をしているからです。ただし、$v = 0$ になる折り返し点では、$dif t \/ upright(d) x = 1 \/ v$ は使えません。折り返し点に着く時刻は、その手前で求めた $t$ の式で、$x$ を折り返し点に近づけて求めます。向きが逆になる区間は、区間を分けて考えます。],
  )
]

#summary[弧度法では $sin h \/ h -> 1$ で、$(sin x)' = cos x$、$(cos x)' = - sin x$ です。\ $(arcsin x)' = 1 \/ sqrt(1 - x^2)$、$(arctan x)' = 1 \/ \(1 + x^2\)$ で、これらの積分が求まります。]

#exercise("E3-0", [同じ高さを通る2つの時刻],kind:[例題])[
円を反時計回りに一定の速さで動く印の高さは、中心を基準に $y(t)=2 sin(pi t\/3)$ です。$y$ は m、$t$ は秒で表した数値とします。

最初の1周 $0<=t<6$ で高さ 1 m を通る時刻をすべて求めましょう。それぞれ上向きに動くか下向きに動くかも、微分して確かめてください。
]

#part[確認問題]

#exercise("s3.1", [3.1])[
  次の関数を微分しなさい（$omega$、$b$ は定数）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$sin 3 x$],
    [(2)　$cos^2 x$],
    [(3)　$x sin x$],
    [(4)　$tan (x \/ 2)$],
    [(5)　$t$ の関数 $sin (omega t + b)$],
  )
]

#exercise("s3.2", [3.2])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　角を度で測り、$theta$ 度とします。図3.1 と同じ図で、おうぎ形 OAP の面積を $theta$ で表しなさい。ステップ1と同じ面積の比較から、$theta -> 0$ のとき $sin (theta degree) \/ theta$ が近づく値を求めなさい。],
    [(2)　$cos x = sin (x + pi \/ 2)$ と合成関数の微分を使って、$(cos x)' = - sin x$ を導きなさい。],
    [(3)　半径 3 m の円を、1秒あたり 2 rad の割合で回る点の影の位置は $x(t) = 3 cos 2 t$（$x$ は m、$t$ は s）です。影の速度と加速度を求め、加速度を $x$ で表しなさい。],
  )
]

#exercise("s3.3", [3.3])[
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$arcsin (- 1 \/ 2)$、$arctan sqrt(3)$、$arccos 0$ の値を求めなさい。],
    [(2)　$arctan 2 x$ と $arcsin (x \/ 2)$ を $x$ で微分しなさい。],
    [(3)　$integral_0^(1 \/ 2) 1 \/ sqrt(1 - x^2) dif x$、$integral_0^2 1 \/ (4 + x^2) dif x$ を求めなさい。],
  )
]

#exercise("s3.4", [3.4])[
  ばね定数 $k = 50$~N/m のばねにつながれた質量 $m = 0.5$~kg の物体が、なめらかな床の上で、$x = -0.1$~m と $x = 0.1$~m のあいだを往復しています。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$omega = sqrt(k \/ m)$ と、往復の周期を求めなさい。],
    [(2)　物体が $x = 0$ から $x = 0.05$~m まで進む時間と、$x = 0.05$~m から $x = 0.1$~m まで進む時間を求め、どちらが長いか、その理由とともに答えなさい。],
  )
]

#deepdive[
  円を回る点の影の運動も、ばねにつながれた物体の運動も、加速度が位置に比例して逆向きで、どちらも正弦関数・余弦関数で書けました。運動方程式
  $ m (dif^2 x) / (dif t^2) = -k x $
  の解がこれですべてであることは、第3巻第1節「微分方程式とは」で示します。その運動を振動として読み解くのが、第3巻第5節「単振動」です。
]

#part[要点・関連節]

#clear-check(
  ([$sin h \/ h -> 1$ を、3つの面積の比較から導ける], [ステップ1、図3.1、2つの極限、確認問題3.2(1)]),
  ([$sin x$、$cos x$、$tan x$ の導関数を導き、使える], [ステップ2、三角関数の微分、#study-ref("read-7")[解説例「円を回る点の影」]、確認問題3.1・3.2(2)(3)]),
  ([逆三角関数を定義し、導関数を求められる], [ステップ3・4、逆三角関数の定義、確認問題3.3(1)(2)]),
  ([逆三角関数を使って積分を計算し、ばねにつながれた物体の進む時間を求められる], [逆三角関数の導関数と積分、#study-ref("read-8")[解説例「ばねにつながれた物体が進む時間」]、確認問題3.3(3)・3.4]),
)

#nextsec([第4節　テイラー展開])[
  ここまでで、指数関数・対数関数・三角関数を自由に微分できるようになりました。次の節では、これらの関数を、何回も微分した値を使って、多項式で近似していきます。

  第1節の1次の近似を、2次、3次と、いくらでも精密にしていく方法です。
]
