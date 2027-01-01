#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図5.1：円を回る点の影としての単振動。位相 ωt − φ は、回る点の角
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.2
  let th = 50deg
  // 左：円
  circle((0, 0), radius: R, stroke: (paint: c.sub, thickness: 0.6pt))
  line((-R - 0.3, 0), (R + 0.4, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((R + 0.45, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  let P = (R * calc.cos(th), R * calc.sin(th))
  line((0, 0), P, stroke: (paint: c.blue, thickness: 1.0pt))
  circle(P, radius: 0.07, fill: c.blue, stroke: none)
  line(P, (P.at(0), 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  circle((P.at(0), 0), radius: 0.07, fill: c.orange, stroke: none)
  arc((0, 0), start: 0deg, stop: th, radius: 0.45, anchor: "origin", stroke: (paint: c.red, thickness: 0.8pt))
  line((0.45 * calc.cos(20deg), 0.45 * calc.sin(20deg)), (R + 0.16, 0.5), stroke: (paint: c.red, thickness: 0.4pt))
  content((R + 0.2, 0.5), anchor: "west", lab(size: 8pt, fill: c.red)[$omega t - phi$])
  content((P.at(0) / 2 - 0.12, P.at(1) / 2 + 0.05), anchor: "south-east", lab(size: 8pt, fill: c.blue)[$a$])
  arc((0, 0), start: 62deg, stop: 98deg, radius: R + 0.22, anchor: "origin", stroke: (paint: c.blue, thickness: 0.7pt), mark: (end: "stealth", fill: c.blue, scale: 0.35))
  content((0, R + 0.32), anchor: "south", lab(size: 8pt, fill: c.blue)[角 $omega$ ずつ回る])
  // 右：x(t)
  let ox = 2.6
  let (sx, sy) = (0.55, R)
  group({
    translate((ox, 0))
    xy-axes(x0: 0, x1: 7.2, y0: -1.15, y1: 1.15, sx: sx, sy: sy, xt: (), yt: (), xl: [$t$], yl: [$x$])
    fplot(tt => calc.cos(tt - 0.9), 0, 7.2, sx: sx, sy: sy, n: 120, stroke: (paint: c.orange, thickness: 1.3pt))
    line((-0.06, sy), (0.06, sy), stroke: (paint: c.sub, thickness: 0.5pt))
    content((-0.1, sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$a$])
    line((-0.06, -sy), (0.06, -sy), stroke: (paint: c.sub, thickness: 0.5pt))
    content((-0.1, -sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$-a$])
    line((0.9 * sx, 0), (0.9 * sx, sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
    line(((0.9 + 2 * calc.pi) * sx, 0), ((0.9 + 2 * calc.pi) * sx, sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
    line((0.9 * sx, 1.08 * sy), ((0.9 + 2 * calc.pi) * sx, 1.08 * sy), stroke: (paint: c.red, thickness: 0.7pt), mark: (start: "stealth", end: "stealth", fill: c.red, scale: 0.35))
    content(((0.9 + calc.pi) * sx, 1.1 * sy + 0.04), anchor: "south", lab(size: 8pt, fill: c.red)[周期 $T = 2 pi \/ omega$])
    content((0.9 * sx, -0.08), anchor: "north", lab(size: 8pt, fill: c.sub)[$phi \/ omega$])
  })
})

// 図5.2：単振動の運動エネルギー（橙）とポテンシャルエネルギー（青）。和は一定
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.6, 1.9)
  xy-axes(x0: 0, x1: 13, y0: 0, y1: 1.15, sx: sx, sy: sy, xt: (), yt: (), xl: [$t$], yl: [エネルギー])
  line((0, sy), (13 * sx, sy), stroke: (paint: c.ink, thickness: 1.0pt))
  fplot(tt => calc.pow(calc.cos(tt), 2), 0, 13, sx: sx, sy: sy, n: 160, stroke: (paint: c.blue, thickness: 1.3pt))
  fplot(tt => calc.pow(calc.sin(tt), 2), 0, 13, sx: sx, sy: sy, n: 160, stroke: (paint: c.orange, thickness: 1.3pt, dash: "dashed"))
  content((-0.1, sy), anchor: "east", lab(size: 8pt)[$E$])
  // 横軸に周期 T と 2T の目盛り（グラフは ω = 1、φ = 0 なので T = 2π）
  for (kk, lb) in ((2 * calc.pi, [$T$]), (4 * calc.pi, [$2 T$])) {
    line((kk * sx, -0.06), (kk * sx, 0.06), stroke: (paint: c.sub, thickness: 0.5pt))
    content((kk * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub, lb))
  }
  line((-0.06, 0.5 * sy), (0.06, 0.5 * sy), stroke: (paint: c.sub, thickness: 0.5pt))
  content((-0.1, 0.5 * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$E \/ 2$])
  content((13 * sx + 0.08, sy), anchor: "west", lab(size: 8pt)[和])
  content((13 * sx + 0.08, calc.pow(calc.cos(13), 2) * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$U$])
  content((13 * sx + 0.08, calc.pow(calc.sin(13), 2) * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$K$])
})

#opener(no: 5, title: [単振動], subtitle: [振幅・角振動数・位相で読む、いちばん基本の振動])

#goals(time: [70〜90分],
  [ばねの運動方程式の解を $a cos (omega t - phi)$ の形に書き、#strong[単振動]を振幅・#strong[角振動数]・#strong[位相]で表せる],
  [周期・振動数と角振動数の関係を使い、ばね、ばねにつるした物体、振り子の周期を求められる],
  [単振動の力学的エネルギーが一定で、運動エネルギーとポテンシャルエネルギーが入れかわることを説明できる],
)

#prereq[第1節（ばねの運動方程式の一般解）、第1巻第10節（ばねのポテンシャルエネルギー）、第2巻第3節（三角関数の微分、円を回る点の影）、第2巻第7節（2つの振動を1つの $cos$ にまとめる）、第2巻第8節（振り子の運動方程式、小角近似）、高校の物理「振り子の力学的エネルギー」（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

ばねの式は $x'' = -omega^2 x$ でした（第1節）。$x$ を振れ角 $theta$ に、$omega^2$ を $g \/ ell$ に置き換えると、$theta'' = -(g \/ ell) theta$。振れ角の小さい振り子の式です（第2巻第8節）。

ばねの式の解は $A cos omega t + B sin omega t$ でした。この式を見ただけで、どこまで振れるか、すぐに言えるでしょうか。

2つの項を1つの $cos$ の式にまとめると、どこまで振れるか、どれくらいの速さで振動するか、どこから動き始めるかがわかります。高校で学んだ単振動を、運動方程式の解から読み直しましょう。

#recall(src: [第1節、第1巻第10節、第2巻第3・7・8節、高校の物理])[
  - 第1節：$omega > 0$ として、$x'' = -omega^2 x$ の解は $x = A cos omega t + B sin omega t$ に限られ、$x(0) = x_0$、$x'(0) = v_0$ なら $A = x_0$、$B = v_0 \/ omega$ です。ばねでは $omega = sqrt(k \/ m)$ です。
  - 三角関数の微分（第2巻第3節）：$(cos (omega t - phi))' = -omega sin (omega t - phi)$ です（合成関数の微分）。
  - 2つの振動をまとめる（第2巻第7節）：$a = sqrt(A^2 + B^2)$ とし、$cos phi = A \/ a$、$sin phi = B \/ a$ となる角 $phi$ をとると、$A cos theta + B sin theta = a cos (theta - phi)$ です（加法定理 $cos (theta - phi) = cos theta cos phi + sin theta sin phi$ から）。
  - 振り子（第2巻第8節）：長さ $ell$ の振り子の振れ角を $theta$ とすると、おもりの円に沿った位置は $s = ell theta$ で、$theta'' = -(g \/ ell) sin theta$ が成り立ちます。小角近似 $sin theta approx theta$ で $theta'' = -(g \/ ell) theta$ になります。いちばん低い点から測ったおもりの高さは $ell (1 - cos theta)$ です（高校の物理）。
  - ばねのポテンシャルエネルギー（第1巻第10節）：$(1 \/ 2) k x^2$。ばねの力だけを受ける物体では、$(1 \/ 2) m v^2 + (1 \/ 2) k x^2$ が一定です。
]

#part[振幅・角振動数・位相]

#step(1, [1つの $cos$ にまとめる])[
  第1節の解 $x = A cos omega t + B sin omega t$ は、第2巻第7節と同じように、$a = sqrt(A^2 + B^2)$ と角 $phi$（$cos phi = A \/ a$、$sin phi = B \/ a$）を使って
  $ x(t) = a cos (omega t - phi) $
  と書けます。$cos$ の値は $-1$ から1までなので、物体は $x = -a$ と $x = a$ のあいだを往復します。角 $phi$ は $2 pi$ の整数倍だけ変えても同じ運動を表すので、$-pi < phi <= pi$ の範囲にとります（第2巻第6節の偏角の主値と同じ範囲です）。
]

#definition(title: [定義　単振動・角振動数・位相])[
  $a > 0$、$omega > 0$、$phi$ を定数として、$x(t) = a cos (omega t - phi)$ で表される運動を、#strong[単振動]（simple harmonic motion）と呼びます。

  単振動は、$x'' = -omega^2 x$ を満たす運動です。$a$ を振幅と呼び、$omega$ を#strong[角振動数]（angular frequency）、$cos$ の中の角 $omega t - phi$ を#strong[位相]（phase）と呼びます。
]

位相 $omega t - phi$ は、時刻 $t$ に、振動のどの段階にいるかを角で表したものです。位相が $2 pi$ 進むと、$cos$ はもとの値に戻ります。

位相が $2 pi$ だけ進むのにかかる時間が周期 $T$ です。$omega T = 2 pi$ から
$ T = (2 pi) / omega, quad f = 1 / T = omega / (2 pi) $
です。$f$ は1秒あたりの往復の回数で、振動数（単位 Hz、つまり 1/s）と呼びます。角振動数 $omega$ は、1秒あたりに位相が進む角（単位 rad/s）で、振動数の $2 pi$ 倍です。

図5.1のように、半径 $a$ の円の上を、1秒あたり角 $omega$ ずつ反時計回りに回る点を考えます。

時刻 $t$ に、点の角（$x$ 軸から測る）が $omega t - phi$ なら、点の $x$ 座標（影）は $a cos (omega t - phi)$ です。位相は、この回る点の角そのものです。

#zu("5.1", fig51, [単振動は、半径 $a$ の円を角 $omega$ ずつ回る点（青）の、$x$ 軸への影（橙）の運動。位相 $omega t - phi$ は回る点の角（赤）。右は影の位置 $x(t)$。$x$ がいちばん大きくなるのは、位相が0になる時刻 $t = phi \/ omega$。])

#readeq[
  - #strong[意味]：振幅 $a$ は振れ幅を、角振動数 $omega$ はどれだけ速く往復するかを、$phi$ はタイミング（$t = 0$ から見て、いちばん大きく振れる時刻がどれだけ遅れているか）を決めます。
  - #strong[符号]：$phi > 0$ なら、$x$ がいちばん大きくなる時刻 $t = phi \/ omega$ は、$t = 0$ より後です。$phi < 0$ なら前です。
  - #strong[単位]：$a$ は m、$omega$ は rad/s（つまり 1/s）、$phi$ は rad です。位相は単位のない角です。
  - #strong[確かめ]：$phi = 0$ なら $x = a cos omega t$ で、$t = 0$ にいちばん大きく振れたところから動き出します（静かに離した運動）。$phi = pi \/ 2$ なら $x = a sin omega t$ で、原点を正の向きに通るところから始まります。
]

速度と加速度は、$x = a cos (omega t - phi)$ を微分して
$ v = - a omega sin (omega t - phi), quad (dif^2 x) / (dif t^2) = - a omega^2 cos (omega t - phi) = - omega^2 x $
です。速さがいちばん大きいのは原点を通るとき（$a omega$）、加速度の大きさがいちばん大きいのは両端（$a omega^2$）です。両端では速さが0になり、向きを変えます。

#misread[
  「振幅を大きくすると、周期も長くなる」は、単振動では誤りです。周期 $2 pi \/ omega$ は、$omega$（ばねでは $sqrt(k \/ m)$）だけで決まり、振幅 $a$ によりません。

  大きく振れるときは、そのぶん速く動くからです。ただし、振り子で振れ角が大きくなり、小角近似が使えなくなると、周期は少し長くなります（第2巻第8節）。単振動の式が成り立つ範囲の話です。
]

#part[いろいろな単振動]

#exercise("E5-6", [ばねにつるした物体],kind:[例題])[
天井からつるしたばね（ばね定数 $k$）の下端に、質量 $m$ の物体をつけます。ばねが自然の長さのときの物体の位置を原点とし、下向きを正とします。重力加速度の大きさは $g$ で、抵抗は無視します。

つり合いの位置と、そのまわりで振動するときの角振動数を求めましょう。重力がないときと比べて、周期は変わるでしょうか。
]

#step(2, [振り子の周期])[
  振れ角の小さい振り子では、$theta'' = -(g \/ ell) theta$ なので、$omega = sqrt(g \/ ell)$ の単振動です。振れ角 $theta_0$ で静かに離すと（$theta(0) = theta_0$、$theta'(0) = 0$）、第1節の定理から $A = theta_0$、$B = 0$ で
  $ theta(t) = theta_0 cos sqrt(g / ell) t, quad T = 2 pi sqrt(ell / g) $
  です。周期は、おもりの質量にも、（小さい）振れ角にもよりません。第2巻第8節で次元解析と小角近似から見当をつけた周期が、運動方程式を解いて確かめられました。
]

#part[単振動のエネルギー]

#step(3, [エネルギーは一定で、2つの形が入れかわる])[
  ばねにつながれた物体が $x = a cos (omega t - phi)$ で振動するとき、位相 $omega t - phi$ を $alpha$ と書くと、運動エネルギーとポテンシャルエネルギーは
  $ K = 1 / 2 m v^2 = 1 / 2 m a^2 omega^2 sin^2 alpha, quad U = 1 / 2 k x^2 = 1 / 2 k a^2 cos^2 alpha $
  です。$m omega^2 = k$ なので $K = (1 \/ 2) k a^2 sin^2 alpha$ で、和は
  $ E = K + U = 1 / 2 k a^2 (sin^2 alpha + cos^2 alpha) = 1 / 2 k a^2 $
  と、時刻によらず一定です。
]

$E$ が一定なのは、第1巻第10節の力学的エネルギー保存則そのものです。両端（$cos^2 alpha = 1$）ではすべてがポテンシャルエネルギー、原点（$sin^2 alpha = 1$）ではすべてが運動エネルギーで、1周期に2回ずつ入れかわります（図5.2）。

運動エネルギーとポテンシャルエネルギーをそれぞれ1周期にわたって積分し、周期で割って平均を求めましょう。先に、式に含まれる2つの量を書き換えます。
$ sin^2 alpha = (1 - cos 2 alpha) / 2, quad cos^2 alpha = (1 + cos 2 alpha) / 2 $

1周期の間に $cos 2 alpha$ は2回くり返し、正の部分と負の部分の面積が打ち消し合います。平均をとると、どちらの式にも $1 \/ 2$ だけが残ります。したがって2つのエネルギーの平均は、それぞれ $E \/ 2$ です。

逆に、エネルギー $E$ がわかれば、振幅は $a = sqrt(2 E \/ k)$ と決まります。

#zu("5.2", fig52, [単振動のポテンシャルエネルギー $U$（青）と運動エネルギー $K$（橙の破線）。和（黒）は一定の $E$ で、$U$ と $K$ は1周期に2回ずつ入れかわる。どちらも、時間の平均は $E \/ 2$。])

#stuck[
  #qa(
    [高校では単振動を $x = A sin (omega t + delta)$ と習いました。$a cos (omega t - phi)$ と、どちらが正しいのですか。],
    [どちらも同じ運動を表していて、どちらも正しい書き方です。角を $pi \/ 2$ だけずらすと、$sin$ は $cos$ になります（$sin alpha = cos (alpha - pi \/ 2)$）。そのため $A sin (omega t + delta)$ は、$phi = pi \/ 2 - delta$ として $A cos (omega t - phi)$ と書けて、$a = A$ とすれば一致します。このシリーズでは、$cos$ と「$- phi$」の形にそろえます（理由は、この節の深追い注意に書きました）。],
  )
]

#summary[単振動は $x = a cos (omega t - phi)$。振幅 $a$、角振動数 $omega$、位相 $omega t - phi$、周期 $T = 2 pi \/ omega$ です。\ ばねでは $omega = sqrt(k \/ m)$、振り子では $sqrt(g \/ ell)$ です。ばねの力学的エネルギー $k a^2 \/ 2$ は一定です。]

#part[確認問題]

#exercise("s5.1", [5.1])[
  $x(t) = 0.30 cos 2 t + 0.40 sin 2 t$（$x$ は m、$t$ は s）で動く物体があります。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$x = a cos (2 t - phi)$ の形に書き、振幅 $a$ と $phi$（rad）を求めなさい。],
    [(2)　周期と振動数を求めなさい。],
    [(3)　速さと加速度の大きさの、それぞれいちばん大きな値を求めなさい。],
  )
]

#exercise("s5.2", [5.2])[
  ばね定数 5.0 N/m のばねにつながれた質量 0.20 kg の物体が、なめらかな床の上で振動します。

  $t = 0$ に $x = 0.040$~m で、速度は $-0.15$~m/s でした。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　角振動数を求め、$x(t) = a cos (omega t - phi)$ の $a$ と $phi$ を求めなさい。],
    [(2)　力学的エネルギーを、振幅から求めなさい。また、$t = 0$ の位置と速度から求めた値と一致することを確かめなさい。],
    [(3)　運動エネルギーとポテンシャルエネルギーが等しくなる位置を求めなさい。],
  )
]

#exercise("s5.3", [5.3])[
  ばね定数 20 N/m のばねに、質量 0.50 kg の物体をつるしました（$g = 9.8 space "m/s"^2$）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　つり合いの位置で、ばねは自然の長さから何 m 伸びていますか。],
    [(2)　つり合いの位置からさらに 0.10 m 引き下げて、静かに離しました。振動の周期を求め、つり合いの位置からのずれ $xi(t)$ を、下向きを正として書きなさい。],
    [(3)　物体がいちばん高い位置にきたとき、ばねは伸びていますか、縮んでいますか。],
  )
]

#exercise("s5.4", [5.4])[
  長さ 2.45 m の振り子を、振れ角 0.10 rad で静かに離しました（$g = 9.8 space "m/s"^2$）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　周期を求め、$theta(t)$ を書きなさい。],
    [(2)　おもりの速さのいちばん大きな値を、$theta(t)$ から求めなさい。また、力学的エネルギー保存則と小角近似 $cos theta_0 approx 1 - theta_0^2 \/ 2$ から求めた値と一致することを確かめなさい。],
  )
]

#deepdive[
  単振動を $cos$ と「$- phi$」の形で書くのは、第7節「複素数で解く振動」で決める、振動を複素数 $upright(e)^(-ii omega t)$ で表す約束とそろえるためです。

  第7節の図では、同じ影を、時計回りに回る矢印の影として描きます。回る向きが逆でも、$x$ 軸への影は同じです。

  ばねや振り子に限らず、ポテンシャルエネルギーの谷の底の近くでの小さな運動が、（底で $U''(x) > 0$ なら）単振動になることは、第11節「平衡点のまわりの小さな振動」で示します。

  2つ以上の物体がばねでつながると、いくつもの単振動が重なった運動になります。それをほどく方法は、第9巻第7節「連成振動」で扱います。
]

#part[要点・関連節]

#clear-check(
  ([解を $a cos (omega t - phi)$ に書きかえ、振幅・角振動数・位相を読める], [ステップ1、単振動の定義、図5.1、式を読む、確認問題5.1(1)(3)・5.2(1)]),
  ([周期・振動数と角振動数の関係を使える], [定義のあとの段落、よくある誤解、確認問題5.1(2)・5.3(2)・5.4(1)]),
  ([ばねにつるした物体や振り子の運動を、単振動として解ける], [#study-ref("qE5-6")[例題「ばねにつるした物体」]、ステップ2、確認問題5.3・5.4]),
  ([単振動のエネルギーが一定で、2つの形が入れかわることを説明できる], [ステップ3、図5.2、確認問題5.2(2)(3)・5.4(2)]),
)

#nextsec([第6節　2階線形微分方程式])[
  単振動の式 $x'' = -omega^2 x$ には、速度の項がありませんでした。速さに比例する抵抗力がはたらくと、方程式は $x'' + gamma x' + omega_0^2 x = 0$（$gamma$ は抵抗の強さを表す正の定数、$omega_0 = sqrt(k \/ m)$）の形になり、$cos$ と $sin$ を代入しても解けません。

  次の節では、この形の方程式を、指数関数 $upright(e)^(lambda t)$ を代入して解く方法を学びます。
]
