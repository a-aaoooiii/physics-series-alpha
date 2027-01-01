#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図5.1：同じ原子の列の分散関係 ω/ωmax = |sin(ka/2)|。横軸は k（単位 π/a）。ゾーン |k| ≤ π/a（色）の中は青、外は灰
// （ゾーンの中と同じ波のくり返し）。破線は長い波長での直線 ω = v|k|（ω/ωmax = (π/2)|ka/π|）。
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.25
  let sy = 1.4
  rect((-sx, 0), (sx, 1.16 * sy), fill: c.blue.lighten(86%), stroke: none)
  xy-axes(x0: -2.2, x1: 2.2, y0: 0, y1: 1.22, sx: sx, sy: sy, xt: (), yt: (1,), xl: [$k$], yl: [$omega slash omega_"max"$])
  let f = t => calc.abs(calc.sin(t * calc.pi / 2))
  fplot(f, -2, -1, sx: sx, sy: sy, n: 60, stroke: 0.9pt + c.sub)
  fplot(f, 1, 2, sx: sx, sy: sy, n: 60, stroke: 0.9pt + c.sub)
  fplot(f, -1, 1, sx: sx, sy: sy, n: 120, stroke: 1.2pt + c.blue)
  fplot(t => calc.pi / 2 * calc.abs(t), -0.72, 0.72, sx: sx, sy: sy, n: 40, stroke: (paint: c.ink, thickness: 0.6pt, dash: "dashed"))
  for x in (-1, 1) { line((x * sx, 0), (x * sx, 1.16 * sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted")) }
  for (t, s) in ((-2, [$-2 pi slash a$]), (-1, [$-pi slash a$]), (1, [$pi slash a$]), (2, [$2 pi slash a$])) {
    line((t * sx, -0.06), (t * sx, 0.06), stroke: 0.5pt + c.sub)
    content((t * sx, -0.14), anchor: "north", lab(size: 7.5pt, fill: c.sub, s))
  }
  content((0.79 * sx, 1.2 * sy), anchor: "west", lab(size: 7.5pt)[$omega = v abs(k)$])
  content((-0.62 * sx, 0.22 * sy), lab(size: 7.5pt, fill: c.blue)[ゾーン])
})

// 図5.2：上は2~種類の原子の列（大きい丸 M1、小さい丸 M2、同じばね C、単位胞の長さ a）。下は M1 = 2M2 の分散関係。
// 単位 √(C/M2)。音響モード ω² = (3 − √(9 − 8s²))/2、光学モード ω² = (3 + √(9 − 8s²))/2、s = sin(ka/2)。
// k = 0 で 0 と √3、k = π/a で 1 と √2。1 < ω < √2 は振動のないすき間（灰）。
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // 原子の列
  let y0 = 3.45
  let dx = 0.55
  let x0 = -4 * dx
  let spring(x1, x2, y) = {
    let n = 6
    let s0 = x1 + 0.2 * (x2 - x1)
    let s1 = x2 - 0.2 * (x2 - x1)
    let pts = ((x1, y), (s0, y))
    for i in range(n) {
      let x = s0 + (s1 - s0) * (i + 0.5) / n
      pts.push((x, y + (if calc.rem(i, 2) == 0 { 0.07 } else { -0.07 })))
    }
    pts.push((s1, y))
    pts.push((x2, y))
    line(..pts, stroke: 0.5pt + c.sub)
  }
  for i in range(8) { spring(x0 + i * dx, x0 + (i + 1) * dx, y0) }
  for i in range(9) {
    let x = x0 + i * dx
    if calc.rem(i, 2) == 0 { circle((x, y0), radius: 0.13, fill: c.blue, stroke: none) } else { circle((x, y0), radius: 0.085, fill: c.orange, stroke: none) }
  }
  content((x0 + 2 * dx, y0 + 0.2), anchor: "south", lab(size: 7.5pt, fill: c.blue)[$M_1$])
  content((x0 + 3 * dx, y0 + 0.2), anchor: "south", lab(size: 7.5pt, fill: c.orange)[$M_2$])
  line((x0 + 4 * dx, y0 + 0.3), (x0 + 6 * dx, y0 + 0.3), stroke: 0.6pt + c.ink)
  line((x0 + 4 * dx, y0 + 0.22), (x0 + 4 * dx, y0 + 0.38), stroke: 0.6pt + c.ink)
  line((x0 + 6 * dx, y0 + 0.22), (x0 + 6 * dx, y0 + 0.38), stroke: 0.6pt + c.ink)
  content((x0 + 5 * dx, y0 + 0.36), anchor: "south", lab(size: 7.5pt)[$a$])
  // 分散関係
  let sx = 1.6
  let sy = 1.3
  rect((-sx, 1.0 * sy), (sx, calc.sqrt(2) * sy), fill: c.sub.lighten(75%), stroke: none)
  xy-axes(x0: -1.15, x1: 1.15, y0: 0, y1: 1.95, sx: sx, sy: sy, xt: (), yt: (1,), xl: [$k$], yl: [$omega$])
  let ac = t => calc.sqrt((3 - calc.sqrt(9 - 8 * calc.pow(calc.sin(t * calc.pi / 2), 2))) / 2)
  let op = t => calc.sqrt((3 + calc.sqrt(9 - 8 * calc.pow(calc.sin(t * calc.pi / 2), 2))) / 2)
  fplot(ac, -1, 1, sx: sx, sy: sy, n: 120, stroke: 1.2pt + c.blue)
  fplot(op, -1, 1, sx: sx, sy: sy, n: 120, stroke: 1.2pt + c.orange)
  for x in (-1, 1) { line((x * sx, 0), (x * sx, 1.9 * sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted")) }
  for (t, s) in ((-1, [$-pi slash a$]), (1, [$pi slash a$])) {
    line((t * sx, -0.06), (t * sx, 0.06), stroke: 0.5pt + c.sub)
    content((t * sx, -0.14), anchor: "north", lab(size: 7.5pt, fill: c.sub, s))
  }
  line((-0.06, calc.sqrt(2) * sy), (0.06, calc.sqrt(2) * sy), stroke: 0.5pt + c.sub)
  content((-0.12, calc.sqrt(2) * sy), anchor: "east", lab(size: 7.5pt, fill: c.sub)[$sqrt(2)$])
  line((-0.06, calc.sqrt(3) * sy), (0.06, calc.sqrt(3) * sy), stroke: 0.5pt + c.sub)
  content((0.1, calc.sqrt(3) * sy + 0.05), anchor: "south-west", lab(size: 7.5pt, fill: c.sub)[$sqrt(3)$])
  content((sx + 0.12, 0.95 * sy), anchor: "west", lab(size: 7.5pt, fill: c.blue)[音響モード])
  content((sx + 0.12, 1.47 * sy), anchor: "west", lab(size: 7.5pt, fill: c.orange)[光学モード])
  content((0.55 * sx, 1.2 * sy), lab(size: 7.5pt, fill: c.ink)[すき間])
})

#opener(no: 5, title: [格子振動], subtitle: [原子の動きから音響モードと光学モードを見分ける])

#goals(time: [80〜100分],
  [同じ原子が並ぶ列の分散関係$omega = 2 sqrt(C slash M) abs(sin(k a slash 2))$をゾーンの中で描き、長い波長で音速$v = a sqrt(C slash M)$になることと、ゾーンの境目で群速度が0になることを示せる],
  [2~種類の原子が交互に並ぶ列の分散関係を導き、#strong[音響モード]と#strong[光学モード]の2~本の枝に分かれ、そのあいだに振動の現れない角振動数の範囲ができることを示せる],
  [2~つのモードの原子の動き方を説明し、単位胞に$p$~個の原子がある3~次元の結晶で、音響モードが3~本、光学モードが$3 p - 3$~本になることを説明できる],
)

#prereq[#box[第1節]（単位胞）、#box[第4節]（ブリルアンゾーン）、#box[第9巻]#sym.wj;#box[第9節]（おもりの列の分散関係）、#box[第11巻]#sym.wj;#box[第1節]（連続極限）、#box[第11巻]#sym.wj;#box[第9節]（群速度）、#box[第13巻]#sym.wj;#box[第4節]（微小振動の一般論）、#box[第45巻]#sym.wj;#box[第11節]（デバイ模型）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第45巻]#sym.wj;#box[第11節]のデバイ模型では、結晶の振動を、どの波長でも同じ速さで進む音の波として扱いました。

間隔$a$の原子列では、隣の原子が逆向きに動くとき、第1ゾーン内で波長が最短の$2a$になります。この波長に近づくほど、分散関係は音波を表す直線からずれます。

基本の単位胞に原子が2つ以上あると、同じ胞の中で原子が逆向きに動く振動も現れます。ばねでつないだ原子列を使って、振動のしかたと分散関係を調べます。

#recall(src: [#box[第4節]、#box[第9巻]#sym.wj;#box[第9節]、#box[第11巻]#sym.wj;#box[第1節]、#box[第11巻]#sym.wj;#box[第9節]、#box[第13巻]#sym.wj;#box[第4節]、#box[第45巻]#sym.wj;#box[第11節]])[
  - おもりの列（#box[第9巻]#sym.wj;#box[第9節]、#box[第11巻]#sym.wj;#box[第1節]）：質量$m$のおもりが間隔$a$でばね定数$k$のばねでつながった列の基準振動は、隣どうしの位相のずれを$theta$として、$omega = 2 sqrt(k slash m) sin(theta slash 2)$です。列の硬さ$k a$と線密度$rho = m slash a$を変えずに$a -> 0$とすると、波動方程式$partial^2 u slash partial t^2 = v^2 partial^2 u slash partial x^2$（$v = sqrt(k a slash rho)$）になります（連続極限）。
  - 群速度（#box[第11巻]#sym.wj;#box[第9節]）：波のかたまりは、群速度$v_"g" = upright(d) omega slash upright(d) k$（$k$は波数）で進みます。
  - 微小振動の一般論（#box[第13巻]#sym.wj;#box[第4節]）：すべての座標が同じ角振動数で振動する解は、係数の行列式が0になる角振動数だけにあります。
  - デバイ模型（#box[第45巻]#sym.wj;#box[第11節]）：結晶の振動を、角振動数$omega_"D"$までの音の波$omega = v k$とみる模型です。銅のデバイ温度$theta_"D" = ℏ omega_"D" slash k_"B"$は約343~Kです。
  - ブリルアンゾーン（#box[第4節]）：格子点の上の波では、$k$と$k + 2 pi slash a$は同じ波で、1~次元では$-pi slash a < k <= pi slash a$にしまえます。境目の波は定在波です。
]

#part[同じ原子の列]

#step(1, [運動方程式と分散関係])[
  質量$M$の原子が間隔$a$で並び、隣どうしがばね定数$C$のばねでつながっているとします（#box[第9巻]#sym.wj;#box[第9節]のおもりの列と同じ模型です。ばね定数は、波数$k$と区別するため$C$と書きます）。

  $n$番目の原子のずれを$u_n$とすると、運動方程式は
  $ M dot.double(u)_n = C (u_(n + 1) - u_n) - C (u_n - u_(n - 1)) = C (u_(n + 1) + u_(n - 1) - 2 u_n) $
  です。#box[第4節]の波$u_n = A ee^(ii (k n a - omega t))$を入れると、$u_(n plus.minus 1) = ee^(plus.minus ii k a) u_n$なので
  $ -M omega^2 = C (ee^(ii k a) + ee^(-ii k a) - 2) = -2 C (1 - cos k a) = -4 C sin^2 (k a slash 2) $
  となり、分散関係は次のとおりです。
  $ omega = 2 sqrt(C / M) abs(sin(k a slash 2)) $
]

#step(2, [ゾーンの中の分散関係])[
  $k$を$k + 2 pi slash a$に変えても$abs(sin(k a slash 2))$は同じで、#box[第4節]のとおり同じ波なので、分散関係はゾーン$-pi slash a < k <= pi slash a$の中で描けば十分です（図5.1）。
  - 長い波長（#h(1.2pt)$abs(k) a << 1$）では$sin(k a slash 2) approx k a slash 2$なので、$omega approx a sqrt(C slash M) abs(k)$です。角振動数が波数に比例する、音の波です。
  - $k > 0$の群速度は、次のとおりです。
    $ v_"g" = (dif omega) / (dif k) = a sqrt(C / M) cos(k a slash 2) $
    $k<0$では分散曲線の傾きが逆符号になります。ゾーンの境目$k=pi slash a$で群速度が0になるため、境目の定在波（#box[第4節]）はエネルギーを運びません。
  - 角振動数の最大は$omega_"max" = 2 sqrt(C slash M)$で、これより大きい角振動数の振動はありません。
]

#zu("5.1", fig51, [同じ原子の列の分散関係（青）。ゾーン（#h(1.2pt)$abs(k) <= pi slash a$、色をつけた範囲）の外の灰の線は、ゾーンの中と同じ波のくり返し。破線は、長い波長での直線$omega = v abs(k)$（$v = a sqrt(C slash M)$）。境目$k = plus.minus pi slash a$で接線は水平になり、群速度は0になる。])

#step(3, [長い波長と弾性の強さ])[
  波長が長いと、隣どうしの原子のずれはほとんど同じなので、$u_n$を場所$x = n a$のなめらかな関数$u(x, t)$とみなせます。

  #box[第11巻]#sym.wj;#box[第1節]の連続極限と同じく、$u_(n + 1) + u_(n - 1) - 2 u_n approx a^2 partial^2 u slash partial x^2$から
  $ (partial^2 u) / (partial t^2) = v^2 (partial^2 u) / (partial x^2), quad v = sqrt((C a) / (M slash a)) = a sqrt(C / M) $
  という波動方程式になります。$M slash a$は長さ1あたりの質量です。$C a$は列の硬さで、列全体を$epsilon$の割合だけ伸ばす力$F = C a epsilon$（ばね1~本の伸びは$a epsilon$）の係数です。

  #strong[長い波長の音速は、列の硬さ（弾性の強さ）と密度で決まり]、分散関係の原点での傾きと一致します。
]

#readeq[
  - #strong[単位]：$sqrt(C slash M)$は$sqrt("N/m" slash "kg") = 1 slash "s"$で、$omega$と同じ単位です。$v = a sqrt(C slash M)$は#box[m/s]です。
  - #strong[最大の角振動数と音速]：$omega_"max" = 2 sqrt(C slash M) = 2 v slash a$なので、音速と原子の間隔から、振動のいちばん高い角振動数を見積もれます（#study-ref("read-5")[解説例「銅の振動の最大の振動数」]）。
  - #strong[直線とのずれ]：$abs(sin x) <= abs(x)$なので、本当の分散関係は、つねに直線$omega = v abs(k)$の下にあります。直線のまま境目まで伸ばすと$omega = pi v slash a$で、本当の最大値$2 v slash a$の$pi slash 2 approx 1.6$~倍です（図5.1の破線）。
]

#example("read-5",split:false,title: [銅の振動の最大の振動数])[
  銅の結晶を、立方体の辺の向きに進む縦波では、その向きに垂直な原子の面（間隔$d = a slash 2 = 0.1805$~nm）が、面ごとにまとまって動きます。

  銅（面心立方）の原子のいちばん近い隣は、同じ面の中か、すぐ隣の面にあります。いちばん近い隣どうしだけがばねでつながっているとみなすと、面の列は、隣の面どうしだけがつながった、間隔$d$の1~次元の列と同じです。

  この向きの縦波の音速は、約4.3~#box[km/s]と測られています。ステップ3の$v = d sqrt(C slash M)$と$omega_"max" = 2 sqrt(C slash M)$から、$omega_"max" = 2 v slash d$で、振動数では
  $ f_"max" = omega_"max" / (2 pi) = v / (pi d) = (4.3 times 10^3 "m/s") / (pi times 1.805 times 10^(-10) "m") approx 7.6 times 10^12 "Hz" $
  です。#box[第45巻]#sym.wj;#box[第11節]の銅のデバイ温度343~Kにあたる振動数
  $ (k_"B" theta_"D") / h = (1.381 times 10^(-23) times 343) / (6.626 times 10^(-34)) "Hz" med approx 7.1 times 10^12 "Hz" $
  と、同じ程度です。
]

#part[2~種類の原子の列]

#step(4, [2~つの運動方程式])[
  質量$M_1$と$M_2$の原子が交互に並び、隣どうしが同じばね$C$でつながっているとします（図5.2）。

  くり返しの単位（単位胞）の長さを$a$とし、$n$番目の単位胞の原子1のずれを$u_n$、原子2のずれを$w_n$とします。

  原子1は、同じ単位胞の原子2と、1~つ左の単位胞の原子2にはさまれ、原子2は、同じ単位胞の原子1と、1~つ右の単位胞の原子1にはさまれているので
  $ M_1 dot.double(u)_n = C (w_n + w_(n - 1) - 2 u_n), quad M_2 dot.double(w)_n = C (u_(n + 1) + u_n - 2 w_n) $
  です。$u_n = A ee^(ii (k n a - omega t))$、$w_n = B ee^(ii (k n a - omega t))$を入れると
  $ (2 C - M_1 omega^2) A - C (1 + ee^(-ii k a)) B = 0, quad -C (1 + ee^(ii k a)) A + (2 C - M_2 omega^2) B = 0 $
  です。#box[第13巻]#sym.wj;#box[第4節]と同じく、$A = B = 0$のほかに解があるのは、係数の行列式が0のときです。#h(1.2pt)$abs(1 + ee^(ii k a))^2 = 2 + 2 cos k a = 4 cos^2 (k a slash 2)$を使うと
  $ M_1 M_2 omega^4 - 2 C (M_1 + M_2) omega^2 + 4 C^2 sin^2 (k a slash 2) = 0 $
  です。
]

#step(5, [2~本の枝])[
  これは$omega^2$の2#sym.wj;次方程式なので、$omega^2$は2~つあります。
  $ omega^2 = C ((M_1 + M_2) plus.minus sqrt((M_1 + M_2)^2 - 4 M_1 M_2 sin^2 (k a slash 2))) / (M_1 M_2) $
  $M_1 > M_2$として、特別な波数での値を求めます。
  - $k = 0$：$omega^2 = 0$と$omega^2 = 2 C (1 slash M_1 + 1 slash M_2)$です。
  - $k = pi slash a$：根号の中が$(M_1 - M_2)^2$になり、$omega^2 = 2 C slash M_1$と$omega^2 = 2 C slash M_2$です。
  下の枝は0から境目の$sqrt(2 C slash M_1)$まで上がり、上の枝は$sqrt(2 C (1 slash M_1 + 1 slash M_2))$から境目の$sqrt(2 C slash M_2)$まで下がります。そのあいだの範囲
  $ sqrt((2 C) / M_1) < omega < sqrt((2 C) / M_2) $
  には、どの波数の振動もありません（図5.2）。
]

#definition(title: [定義　音響モードと光学モード])[
  結晶の格子振動の枝のうち、$k -> 0$で角振動数が0になる枝を#strong[音響モード]（acoustic mode）、$k = 0$でも0でない角振動数をもつ枝を#strong[光学モード]（optical mode）と呼びます。

  光学モードは、単位胞に原子が2~つ以上あるときだけ現れます。
]

#zu("5.2", fig52, [2~種類の原子の列（上。大きい丸が$M_1$、小さい丸が$M_2$、単位胞の長さ$a$）と、$M_1 = 2 M_2$のときの分散関係（下。角振動数の単位は$sqrt(C slash M_2)$）。音響モード（青）と光学モード（橙）のあいだの灰の帯には、どの波数の振動もない。])

#step(6, [原子の動き方])[
  $k = 0$では、ステップ4の1~つ目の式が$(2 C - M_1 omega^2) A = 2 C B$になり、振幅の比がわかります。
  - 音響モード（$omega = 0$）：$A = B$です。すべての原子が同じ向きに同じだけずれ、結晶全体が平行に動きます。$k$が小さいときは、隣どうしがほとんど同じ向きに動く、音の波です。
  - 光学モード：$omega^2 = 2 C (1 slash M_1 + 1 slash M_2)$では$2 C - M_1 omega^2 = -2 C M_1 slash M_2$なので、次のとおりです。
    $ B = -M_1 / M_2 A, quad "つまり" quad M_1 A + M_2 B = 0 $
    2~種類の原子が逆向きに動き、単位胞の重心は止まっています。
  食塩のようなイオン結晶では、正と負のイオンが逆向きに動くので、光学モードは振動する電気双極子になり、同じ振動数の電磁波（赤外線）と強く結びつきます。「光学」の名前は、ここから来ています。
]

3~次元の結晶で、格子点を1~つだけ含む単位胞（#box[第1節]の基本並進ベクトルの作る平行六面体）に$p$~個の原子があり、この単位胞が$N$~個あるとします。

原子は1~つにつき3~つの向きに動けるので、基準振動は全部で$3 p N$~個です（#box[第13巻]#sym.wj;#box[第4節]）。ゾーンの中の波数は$N$~個なので（#box[第4節]）、1~つの波数あたり$3 p$~個の基準振動があり、分散関係は$3 p$~本の枝になります。

$k = 0$では、どの単位胞も同じように動くので、ばねが伸び縮みしない動きは、結晶全体を3~つの向きに平行に動かすものだけです（ステップ6の$A = B$）。

単位胞の中で原子どうしがずれる残りの$3 p - 3$~個の動きは、ばねを伸び縮みさせるので、$k = 0$でも角振動数が0になりません。

#theorem(title: [定理　格子振動の枝の数])[
  格子点を1~つだけ含む単位胞に$p$~個の原子がある3~次元の結晶の格子振動は、$3 p$~本の枝に分かれます。そのうち3~本が音響モード、$3 p - 3$~本が光学モードです。
]

#readeq[
  - #strong[縦波と横波]：3~本の音響モードは、対称性のよい向きに進む波では、原子が進む向きにずれる縦波1~本と、進む向きに垂直にずれる横波2~本に分かれます。光学モードも、縦波と横波に分かれます。
  - #strong[光学モードのない結晶]：銅のように単位胞に原子が1~つ（$p = 1$）の結晶には、光学モードはありません。ダイヤモンドは原子が1~種類ですが、単位胞に原子が2~つあるので、3~本の光学モードがあります。
  - #strong[同じ質量なら]：$M_1 = M_2$の列では、すき間が閉じます。単位胞を2~倍の長さにとっただけの、同じ原子の列だからです（確認問題5.2(3)）。
]

#stuck[
  #qa(
    [光学モードの振動は、目に見える光と関係があるのですか。],
    [光学モードの角振動数は、原子の振動としては高いのですが、目に見える光よりずっと低い振動数です。食塩では、波長約60~μmの遠赤外線と同じ、約5~THzです。この赤外線は、光学モードを強くゆらすので、食塩の結晶でよく吸収され、よく反射されます。],
  )
  #qa(
    [すき間の角振動数で、列の端の原子をゆすると、どうなるのですか。],
    [その角振動数では、どの実数の波数も分散関係を満たさないので、列を伝わる波はありません。ゆれは、列の奥へ進むにつれて小さくなり、遠くへは伝わりません。],
  )
]

#misread[
  「格子の振動は、どんな波長でも、音の速さで進む」というのは誤りです。音の速さで進むのは、原子の間隔よりずっと長い波長の振動だけです。

  波長が短くなると群速度は小さくなり、ゾーンの境目では0になります。デバイ模型の直線の分散関係は、長い波長の近似です。
]

#summary[同じ原子の列の振動は、長い波長では音の波で、ゾーンの境目では群速度が0です。\ 単位胞に原子が2~つ以上あると、音響モードの上に光学モードの枝が現れます。]

#exercise("E5-0", [光学モードで大きく動く原子],kind:[例題])[
質量$4m$と$m$の原子を交互に並べ、隣同士だけをばね定数$C$のばねでつなぎます。列に沿った振動で、波数0の光学モードを考えます。

重い原子の変位が$u$の瞬間に、軽い原子の変位はいくらですか。角振動数も求めてください。
]

#part[確認問題]

#exercise("s5.1", [5.1])[
  同じ原子の列（質量$M$、間隔$a$、ばね定数$C$）で調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　分散関係を$-pi slash a < k <= pi slash a$で描きなさい。正の側から$k$を0に近づけると群速度$v_"g"$が音速$v=a sqrt(C slash M)$に近づき、$k=pi slash a$で0になることを確かめなさい。],
    [(2)　$k = pi slash (3 a)$の波の位相速度$omega slash k$と群速度を、音速$v$を単位として求め、(1)の図のどの傾きにあたるかを答えなさい。],
    [(3)　$M = 1.0 times 10^(-25)$~kg、$a = 0.30$~nm、$C = 20$~#box[N/m]の列の音速と、最大の角振動数と振動数を求めなさい。],
  )
]

#exercise("s5.2", [5.2])[
  2~種類の原子の列で調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　ステップ4の2~つの式の係数の行列式を計算し、ステップ4の最後の分散関係の式を導きなさい。],
    [(2)　$M_1 = 2 m$、$M_2 = m$のとき、$k = 0$と$k = pi slash a$での2~本の枝の角振動数を、#h(1.2pt)$sqrt(C slash m)$を単位として求め、すき間の幅を求めなさい。],
    [(3)　$M_1 = M_2 = M$のとき、2~本の枝が$omega = 2 sqrt(C slash M) abs(sin(k a slash 4))$と$2 sqrt(C slash M) cos(k a slash 4)$になり、すき間が閉じることを示しなさい。これが、間隔$a slash 2$の同じ原子の列の分散関係と同じであることを説明しなさい。],
  )
]

#exercise("s5.3", [5.3])[
  音響モードと光学モードを調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　2~種類の原子の列で、$k$が小さいときの音響モードの音速が$v = a sqrt(C slash (2 (M_1 + M_2)))$になることを示しなさい。これが、列の硬さ$C a slash 2$（単位胞の中の2~本のばねをつないだもの）と線密度$(M_1 + M_2) slash a$から求めた音速と一致することを確かめなさい。],
    [(2)　$M_1 > M_2$のとき、$k = pi slash a$で、下の枝では原子1だけが、上の枝では原子2だけが動くことを示しなさい。],
    [(3)　$N$~個の単位胞からなる食塩の結晶の、基準振動の数と、音響モードと光学モードの枝の数を求めなさい。銅ではどうなりますか。],
  )
]

#deepdive[
  3~次元の結晶では、弾性の強さは1~つの数ではなく、ひずみと力の向きを結ぶ弾性定数で表され（#box[第59巻]#sym.wj;#box[第11節]「弾性体」）、音速は進む向きと、縦波か横波かで変わります。

  銅の立方体の辺の向きでは、縦波の約4.3~#box[km/s]に対して、横波は約2.9~#box[km/s]です。

  また、実際の原子は、いちばん近い隣だけでなく、もっと遠くの原子とも力をおよぼし合うので、分散関係は、この節の正弦関数の形から少しずれます。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([同じ原子の列の分散関係をゾーンの中で描き、長い波長の音速と、境目で群速度が0になることを示せる], [ステップ1〜3、図5.1、式を読む（1~つめ）、#study-ref("read-5")[解説例「銅の振動の最大の振動数」]、よくある誤解、確認問題5.1]),
  ([2~種類の原子の列の分散関係を導き、2~本の枝とすき間を示せる], [ステップ4・5、定義、図5.2、手が止まりやすいところ、確認問題5.2・5.3(1)]),
  ([原子の動き方と、3~次元の結晶の枝の数を説明できる], [ステップ6、定理、式を読む（2~つめ）、確認問題5.3(2)(3)]),
)

#nextsec([第6節　フォノン])[
  1~つ1~つの基準振動を、量子力学の調和振動子として扱います。格子振動のエネルギーは$ℏ omega$ずつの粒でやりとりされ、その粒（フォノン）は、運動量をもつ粒子のようにふるまいます。
]
]
