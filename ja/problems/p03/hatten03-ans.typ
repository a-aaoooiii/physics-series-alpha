#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：Q = 20 としたときの x1/a と、x2/(εQa)。x2 の振れ幅の線は (γt/2)e^(−γt/2)、最大は t = 2/γ で 1/e
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let sx = 9.4 / 6.2 // 横軸は s = γt/2（0〜6）
  let q = 20
  let env(col) = (paint: col, thickness: 0.7pt, dash: "dashed")
  let ax(oy, h, l) = {
    line((-0.2, oy), (6.1 * sx + 0.2, oy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((0, oy - h - 0.1), (0, oy + h + 0.25), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((6.1 * sx + 0.26, oy), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$])
    content((-0.12, oy + h + 0.2), anchor: "east", lab(size: 8pt, fill: c.sub, l))
  }
  let h1 = 1.0
  let oy = 3.0
  ax(oy, h1, [$x_1$])
  curve(s => (s * sx, oy + h1 * calc.exp(-s)), 0, 6, stroke: env(c.orange))
  curve(s => (s * sx, oy - h1 * calc.exp(-s)), 0, 6, stroke: env(c.orange))
  curve(s => (s * sx, oy + h1 * calc.exp(-s) * calc.cos(2 * q * s)), 0, 6, n: 1100, stroke: (paint: c.orange, thickness: 0.9pt))
  line((-0.06, oy + h1), (0.06, oy + h1), stroke: st)
  content((1.0 * sx, oy + h1 * 0.42), anchor: "south-west", lab(size: 8pt, fill: c.orange)[振れ幅 $a upright(e)^(-gamma t \/ 2)$])
  let h2 = 2.4
  ax(0, 0.95, [$x_2$])
  curve(s => (s * sx, h2 * s * calc.exp(-s)), 0, 6, stroke: env(c.blue))
  curve(s => (s * sx, -h2 * s * calc.exp(-s)), 0, 6, stroke: env(c.blue))
  curve(s => (s * sx, h2 * s * calc.exp(-s) * calc.sin(2 * q * s)), 0, 6, n: 1100, stroke: (paint: c.blue, thickness: 0.9pt))
  line((sx, 0), (sx, oy + 0.37), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  line((sx, -1.02), (sx, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  content((sx, -1.06), anchor: "north", lab(size: 8pt, fill: c.sub)[$t = 2 \/ gamma$])
  content((2.35 * sx, 0.62), anchor: "south-west", lab(size: 8pt, fill: c.blue)[振れ幅は $t upright(e)^(-gamma t \/ 2)$ に比例])
})

// 図2：Q = 1000、ε = 1.0×10⁻⁴、440 Hz のときの2つ目の振れ幅。高さがそろうとき（実線）と、半音高いときの、こえられない値（破線）
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.2
  let sy = 62.0
  let st = (paint: c.sub, thickness: 0.5pt)
  let gh = calc.pi * 440 / 1000 // γ/2
  let b = 2e-4 / (1.06 * 1.06 - 1)
  xy-axes(x0: 0, x1: 3.6, y0: 0, y1: 0.041, sx: sx, sy: sy, xt: (1, 2, 3), yt: (), xl: [$t$（s）], yl: [2つ目の振れ幅 ÷ $a$])
  for (y, l) in ((0.02, [$0.02$]), (0.04, [$0.04$])) {
    line((-0.06, y * sy), (0.06, y * sy), stroke: st)
    content((-0.12, y * sy), anchor: "east", lab(size: 8pt, fill: c.sub, l))
  }
  let tm = 1 / gh
  line((tm * sx, 0), (tm * sx, 0.0368 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  content((tm * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$0.72$])
  fplot(t => 0.1 * gh * t * calc.exp(-gh * t), 0, 3.6, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.4pt))
  fplot(t => b * calc.exp(-gh * t), 0, 3.6, sx: sx, sy: sy, stroke: (paint: c.red, thickness: 1.2pt, dash: "dashed"))
  content((1.45 * sx, 0.0285 * sy), anchor: "south-west", lab(size: 8pt, fill: c.blue)[高さがそろうとき])
  content((1.95 * sx, 0.0065 * sy), anchor: "west", lab(size: 8pt, fill: c.red)[半音高いとき])
  line((1.92 * sx, 0.0062 * sy), (1.35 * sx, 0.0012 * sy), stroke: (paint: c.red, thickness: 0.4pt))
})

#solution([3], level: "hatten", title: [鳴っているおんさが、もう1つを鳴らす], aim: [減衰していく力で押される振動を複素表示で解き、右辺が、押されないときの振動と同じ形のときに $t$ をかけた解が現れることを使えるようにすること。その結果から、大きさと、無視してよい条件を見積もること。], fuda: "3-6, 3-7, 3-8, 3-9", back: [第9節の非同次方程式の解の組み立てと抵抗がないときの共鳴、第8節の減衰振動の複素表示、第7節の微分のかけ算、第6節の重解のときの解])[
  #plan[
    右辺は減衰振動 $upright(e)^(-gamma t \/ 2) cos omega_1 t$ です。複素数の角振動数 $Omega = omega_1 - ii gamma \/ 2$ を使うと、1つの指数関数 $upright(e)^(-ii Omega t)$ で書けるので、微分がかけ算になります。

    (1) では、右辺が、押されないときの2つ目の振動とちょうど同じ形です。このまま同じ形の解を探すと左辺が0になってしまうので、重解や共鳴のときと同じように $t$ をかけて探します。(3) では形が少し違うので、$t$ をかけずに解けます。

    どちらも、1つの解を見つけたら、右辺を0にした方程式の解を足して、$t = 0$ で止まっている条件に合わせます。
  ]
  #solve[
    #strong[(1)]　$Omega = omega_1 - ii gamma \/ 2$ とおくと $upright(e)^(-ii Omega t) = upright(e)^(-gamma t \/ 2) upright(e)^(-ii omega_1 t)$ なので、$x_1 = op("Re") [a upright(e)^(-ii Omega t)]$ です。係数はどれも実数なので、複素数の値の関数 $z(t)$ の方程式
    $ z'' + gamma z' + omega_0^2 z = epsilon omega_0^2 a upright(e)^(-ii Omega t) $
    の解を見つければ、その実部が、$x_2$ の方程式の解になります。

    まず、$z = B upright(e)^(-ii Omega t)$ の形を入れてみます。微分は $-ii Omega$ をかけることなので、左辺は、$z$ に $-Omega^2 - ii gamma Omega + omega_0^2$ をかけたものになります。ところが
    $ Omega^2 + ii gamma Omega = (omega_1^2 - ii gamma omega_1 - gamma^2 / 4) + (ii gamma omega_1 + gamma^2 / 2) = omega_1^2 + gamma^2 / 4 = omega_0^2 $
    なので、左辺は0になり、右辺に届きません。$upright(e)^(-ii Omega t)$ は、押されないときの2つ目の振動そのものだからです。

    そこで、$t$ をかけた $z = B t upright(e)^(-ii Omega t)$（$B$ は定数）で探します。積の微分で
    $ z' = B (1 - ii Omega t) upright(e)^(-ii Omega t), quad z'' = B (-2 ii Omega - Omega^2 t) upright(e)^(-ii Omega t) $
    です。左辺に入れて、$t$ のついた項とつかない項に分けると
    $ z'' + gamma z' + omega_0^2 z = B [(-Omega^2 - ii gamma Omega + omega_0^2) t + (gamma - 2 ii Omega)] upright(e)^(-ii Omega t) $
    です。$t$ の係数は、上で見たとおり0です。残りは $gamma - 2 ii Omega = gamma - 2 ii omega_1 - gamma = -2 ii omega_1$ なので、右辺と比べて
    $ -2 ii omega_1 B = epsilon omega_0^2 a quad "より" quad B = ii (epsilon omega_0^2 a) / (2 omega_1) $
    です。$ii upright(e)^(-ii omega_1 t)$ の実部は $sin omega_1 t$ なので、$z$ の実部は
    $ x_2 = (epsilon omega_0^2 a) / (2 omega_1) t upright(e)^(-gamma t \/ 2) sin omega_1 t $
    です。一般解は、これに $upright(e)^(-gamma t \/ 2)(C_1 cos omega_1 t + C_2 sin omega_1 t)$ を足したものです。上の式は、$t$ と $sin omega_1 t$ の積をふくむので、$t = 0$ で値も速度も0です。止まっている条件をはじめから満たすので、$C_1 = C_2 = 0$ で、これが求める解です。

    #kotae[$x_2 (t) = (epsilon omega_0^2 a \/ (2 omega_1)) t upright(e)^(-gamma t \/ 2) sin omega_1 t$。]

    #strong[(2)]　$gamma$ は $omega_0$ よりずっと小さいので、$t upright(e)^(-gamma t \/ 2)$ は、1往復のあいだにほとんど変わりません。振れ幅は、$sin omega_1 t$ の前にかかっている $(epsilon omega_0^2 a \/ (2 omega_1)) t upright(e)^(-gamma t \/ 2)$ です。時刻で微分すると
    $ (t upright(e)^(-gamma t \/ 2))' = (1 - (gamma t) / 2) upright(e)^(-gamma t \/ 2) $
    で、$t = 2 \/ gamma$ まで増え、そのあと減ります。はじめは1つ目に押されて育ち、やがて1つ目が静まって、自分の抵抗のほうが勝つのです（図1）。最大の時刻は $2 \/ gamma = 2 Q \/ omega_0$ で、$omega_1 approx omega_0$ を使うと、そのときの振れ幅は次のとおりです。
    $ (epsilon omega_0^2 a) / (2 omega_1) dot 2 / gamma dot upright(e)^(-1) approx (epsilon omega_0) / (upright(e) gamma) a = (epsilon Q) / upright(e) a $

    #zu([1], fig1, [$Q = 20$ としたときの、1つ目の変位 $x_1$（上）と2つ目の変位 $x_2$（下。縦を引きのばしてある）。2つ目は $t = 2 \/ gamma$ まで育ち、そのあと静まる。])

    次に、無視してよい条件です。2つ目が1つ目を押し返す力も $epsilon omega_0^2 x_2$ で、同じ形をしています。したがって、この力が1つ目に付け加える揺れは、$x_2$ の振れ幅の $epsilon Q$ 倍くらいです。$x_2$ が $a$ の $epsilon Q$ 倍くらいなので、付け加わる揺れは $a$ の $(epsilon Q)^2$ 倍くらいにしかなりません。$epsilon Q$ が1よりずっと小さければ、これは無視できます。

    エネルギーで見ても同じです。エネルギーは振れ幅の2乗に比例するので、2つ目がもつエネルギーは、いちばん多いときでも、1つ目がはじめにもっていたエネルギーの $(epsilon Q \/ upright(e))^2$ 倍です。2つ目が抵抗で失う分も合わせると、1つ目から移るエネルギーは全部でこの数倍（積分すると $(epsilon Q)^2 \/ 2$ 倍）ですが、それでも1つ目はほとんど何も失いません。

    数値を入れます。$omega_0 = 2 pi times 440 approx 2.76 times 10^3$~rad/s なので、最大の時刻と、$a$ に対する比は
    $ (2 Q) / omega_0 = 2000 / (2.76 times 10^3) approx 0.72 "s", quad (epsilon Q) / upright(e) = 0.10 / 2.72 approx 0.037 $
    です。$epsilon Q = 0.10$ なので、無視してよい条件もほぼ満たしています。

    #kotae[時刻 $2 Q \/ omega_0$ に最大になり、$a$ の約 $epsilon Q \/ upright(e)$ 倍。無視してよい条件は、$epsilon Q$ が1よりずっと小さいこと。\
    数値では 0.72 s 後に最大で、$a$ の約 0.037 倍。]

    #strong[(3)]　こんどは左辺の $omega_0^2$ が $omega'_0^2$ に変わるので、$z = B upright(e)^(-ii Omega t)$ を入れても0になりません。$Omega^2 + ii gamma Omega = omega_0^2$ を使うと
    $ -Omega^2 - ii gamma Omega + omega'_0^2 = omega'_0^2 - omega_0^2 quad "より" quad B = (epsilon omega_0^2 a) / (omega'_0^2 - omega_0^2) $
    です。$B$ は実数なので、1つの解は $B upright(e)^(-gamma t \/ 2) cos omega_1 t$ です。2つ目が押されないときの角振動数を $omega'_1 = sqrt(omega'_0^2 - gamma^2 \/ 4)$ とすると、一般解は
    $ x_2 = upright(e)^(-gamma t \/ 2) (B cos omega_1 t + C_1 cos omega'_1 t + C_2 sin omega'_1 t) $
    です。$x_2 (0) = 0$ から $C_1 = -B$ です。また、$t = 0$ での速度は $-(gamma \/ 2)(B + C_1) + omega'_1 C_2 = omega'_1 C_2$ なので、$C_2 = 0$ です。したがって
    $ x_2 = (epsilon omega_0^2 a) / (omega'_0^2 - omega_0^2) upright(e)^(-gamma t \/ 2) (cos omega_1 t - cos omega'_1 t) $
    です。2つの $cos$ の差の大きさは2以下、$upright(e)^(-gamma t \/ 2)$ は1以下なので、$abs(x_2)$ は $2 B$ をこえません。$omega'_0 = 1.06 omega_0$ と $1.06^2 - 1 = 0.1236$ から
    $ (2 B) / a = (2 epsilon) / (1.06^2 - 1) = (2.0 times 10^(-4)) / 0.1236 approx 0.0016 $
    で、(2) の最大 0.037 の約 $1 \/ 23$ です（図2）。はじめは2つの $cos$ がそろっていて差が小さく、やがて食いちがって差が2近くになりますが、そのあとはまた打ち消し合います。押す力と動く向きが長くはそろわないので、受け取ったエネルギーを返してしまい、育たないのです。

    #zu([2], fig2, [2つ目の振れ幅を $a$ で割ったもの（$Q = 1000$、$epsilon = 1.0 times 10^(-4)$、440 Hz）。高さがそろうとき（実線）は 0.72 s 後に 0.037 まで育つ。半音高いとき（破線）は、こえられない値を描いても、その約 $1 \/ 23$。])

    #kotae[$x_2 = [epsilon omega_0^2 a \/ (omega'_0^2 - omega_0^2)] upright(e)^(-gamma t \/ 2) (cos omega_1 t - cos omega'_1 t)$（$omega'_1 = sqrt(omega'_0^2 - gamma^2 \/ 4)$）。\
    $abs(x_2)$ は約 $0.0016 a$ をこえず、(2) の最大の約 $1 \/ 23$。]
  ]
  #verify(
    unit: [$epsilon$ と $Q$ は単位のない数です。(1) の $epsilon omega_0^2 a t \/ omega_1$ は $(1"/s"^2) dot "m" dot "s" \/ (1"/s") = "m"$ で、変位の単位になります。],
    limit: [$gamma -> 0$ とすると、(1) は $x_2 = (epsilon omega_0 a \/ 2) t sin omega_0 t$ となり、抵抗のない共鳴の式 $(f_0 \/ (2 omega_0)) t sin omega_0 t$ の $f_0$ を $epsilon omega_0^2 a$ としたものに戻ります。(3) で $omega'_0 -> omega_0$ とすると、$cos omega_1 t - cos omega'_1 t approx (omega'_1 - omega_1) t sin omega_1 t$ と $omega'_0^2 - omega_0^2 = (omega'_1 - omega_1)(omega'_1 + omega_1)$ から、(1) の答えに戻ります。],
    number: [2つの $cos$ がちょうど食いちがうのは、位相の差 $(omega'_1 - omega_1) t$ が $pi$ になる $t approx pi \/ (0.06 omega_0) approx 0.019$~s のときです。そのとき $upright(e)^(-gamma t \/ 2) approx 0.97$ なので、$abs(x_2)$ は実際に $2 B$ の 97% ほどまで届きます。$2 B$ は、大きく見積もりすぎた値ではありません。],
  )
  #pitfall[
    - (1) で、振れ幅の変わらない力で押したときの式を使い、振れ幅が $epsilon Q a$ になるとする誤り：(2) の数値は 0.10 倍となり、正しい値 0.037 倍の約 2.7 倍になります。1つ目が静まったあとも、2つ目だけが同じ振れ幅で鳴り続けることになり、おかしいと気づけます。
    - (2) で、エネルギーの減り方 $upright(e)^(-gamma t)$ と取りちがえ、最大の時刻を $1 \/ gamma approx 0.36$~s とする誤り：$t upright(e)^(-gamma t \/ 2)$ に $t = 1 \/ gamma$ と $2 \/ gamma$ を入れて比べると、$0.61 \/ gamma$ と $0.74 \/ gamma$ で、$1 \/ gamma$ ではまだ最大になっていないと気づけます。
    - (3) で、右辺を0にした方程式の解を足し忘れ、$x_2 = B upright(e)^(-gamma t \/ 2) cos omega_1 t$ だけを答えにする誤り：こえられない値が半分の約 $0.0008 a$ になります。$t = 0$ で $x_2 = B$ となり、止まっている条件に合わないことで気づけます。
  ]
  #further[
    $epsilon Q$ が1より大きくなると、2つ目が大きく育ち、1つ目を押し返す影響が無視できなくなります。そのときは、エネルギーが2つのおんさのあいだを行ったり来たりします。2つの方程式を同時に解く方法は、第9巻第7節「連成振動」で扱います。
  ]
]
