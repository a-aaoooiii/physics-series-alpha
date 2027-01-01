#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：x/xe と ω0 t。γ = √2 ω0（青）と臨界減衰（橙の破線）。±5% の帯
#let fig-needle = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.85, 3.0)
  let fa(z) = { let s = z / calc.sqrt(2); 1 - calc.exp(-s) * (calc.cos(s * 1rad) + calc.sin(s * 1rad)) }
  let fb(z) = 1 - (1 + z) * calc.exp(-z)
  rect((0, 0.95 * sy), (9 * sx, 1.05 * sy), fill: c.gray-l, stroke: none)
  xy-axes(x1: 9, y1: 1.1, sx: sx, sy: sy, xt: (), yt: (0.5,), xl: [$omega_0 t$], yl: [$x \/ x_e$], pad: 0.3)
  line((-0.06, sy), (0.06, sy), stroke: (paint: c.sub, thickness: 0.5pt))
  content((-0.12, sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$1$])
  line((0, sy), (9 * sx, sy), stroke: (paint: c.sub, thickness: 0.5pt))
  fplot(fa, 0, 9, sx: sx, sy: sy, n: 140, stroke: (paint: c.blue, thickness: 1.4pt))
  fplot(fb, 0, 9, sx: sx, sy: sy, n: 140, stroke: (paint: c.orange, thickness: 1.4pt, dash: "dashed"))
  for (z, col, tx) in ((2.93, c.blue, [$2.9$]), (4.74, c.orange, [$4.7$])) {
    line((z * sx, 0), (z * sx, 0.95 * sy), stroke: (paint: col, thickness: 0.6pt, dash: "dotted"))
    circle((z * sx, 0.95 * sy), radius: 0.055, fill: col, stroke: none)
    line((z * sx, -0.06), (z * sx, 0.06), stroke: (paint: c.sub, thickness: 0.5pt))
    content((z * sx, -0.14), anchor: "north", lab(size: 8pt, fill: col)[#tx])
  }
  content((1.85 * sx, 0.72 * sy), anchor: "south-east", lab(fill: c.blue)[$gamma = sqrt(2) omega_0$])
  content((4.95 * sx, 0.62 * sy), anchor: "west", lab(fill: c.orange)[臨界減衰 $gamma = 2 omega_0$])
  content((9 * sx, 0.93 * sy), anchor: "north-east", lab(size: 8pt, fill: c.sub)[$x_e$ の ±5%])
})

#solution([6], level: "hyojun", title: [はかりの針：少しの行き過ぎを許す], aim: [一定の力がはたらく減衰振動を、「1つの解＋同次方程式の解」で組み立てて初期条件に合わせること。「いちばん早い」が、何を許すかで変わることを読むこと。], fuda: "3-8, 3-9", back: [第8節の減衰振動と臨界減衰、第9節の非同次方程式の一般解])[
  #plan[
    右辺は定数なので、定数の解 $x = x_e$ が1つの解です。これに、$x_e$ のまわりの減衰の運動（同次方程式の一般解）を足し、初期条件で定数を決めます。

    落ち着く時刻は、$x_e$ からのずれが ±5% に「はじめて入る」時刻とは限りません。そのあとの行き過ぎが、範囲からはみ出さないかどうかを、(2) の結果で確かめます。
  ]
  #solve[
    #strong[(1)]　定数の関数 $x = x_e$ を入れると、$x'' = x' = 0$ で両辺が $omega_0^2 x_e$ になるので、1つの解です。一般解は、これに同次方程式 $x'' + gamma x' + omega_0^2 x = 0$ の一般解を足したものです。

    $gamma = sqrt(2) omega_0$ は $2 omega_0$ より小さいので、同次方程式の解は減衰振動です。その角振動数は
    $ omega_1 = sqrt(omega_0^2 - gamma^2 / 4) = sqrt(omega_0^2 - omega_0^2 / 2) = omega_0 / sqrt(2) $
    で、振れ幅の減り方を決める $gamma \/ 2$ も、ちょうど同じ $omega_0 \/ sqrt(2)$ です。そこで $s = omega_0 t \/ sqrt(2)$ とおくと、$gamma t \/ 2 = omega_1 t = s$ で、一般解は次のように書けます。
    $ x = x_e + upright(e)^(-s) (C_1 cos s + C_2 sin s) $

    $t = 0$（$s = 0$）で $x = 0$ なので、$C_1 = -x_e$ です。速度は、$s$ で微分したものに $upright(d) s \/ upright(d) t = omega_0 \/ sqrt(2)$ をかけたものなので、$s = 0$ での $upright(d) x \/ upright(d) s$ が0であればよく
    $ (dif x) / (dif s) = upright(e)^(-s) [(C_2 - C_1) cos s - (C_1 + C_2) sin s] $
    から $C_2 = C_1 = -x_e$ です。これを入れると、示したい式になります。
    #kotae[1つの解 $x_e$ に、$C_1 = C_2 = -x_e$ の減衰振動を足したもの（$gamma \/ 2 = omega_1 = omega_0 \/ sqrt(2)$）。]

    #strong[(2)]　(1) の $upright(d) x \/ upright(d) s$ に $C_1 = C_2 = -x_e$ を入れると
    $ (dif x) / (dif s) = 2 x_e upright(e)^(-s) sin s $
    です。$0 < s < pi$ では正なので針は上がり続け、$s = pi$ で向きを変えます。そのあとも $s = 2 pi, 3 pi, dots$ で向きを変えますが、$x_e$ からのずれは $upright(e)^(-s)$ が小さくなる分だけ小さくなります。いちばん大きく行き過ぎるのは $s = pi$ のときです。

    $omega_0 t = sqrt(2) s$ なので、$omega_0 t = sqrt(2) pi approx 4.4$ です。$cos pi + sin pi = -1$ から、このときの位置は $x = x_e (1 + upright(e)^(-pi)) = 1.0432 x_e$ です。
    #kotae[$omega_0 t = sqrt(2) pi approx 4.4$ のとき、$x_e$ の約 4.3% 行き過ぎる。]

    #strong[(3)]　$gamma = 2 omega_0$ では、同次方程式の解は $(C_1 + C_2 t) upright(e)^(-omega_0 t)$ なので
    $ x = x_e + (C_1 + C_2 t) upright(e)^(-omega_0 t) $
    です。$x(0) = 0$ から $C_1 = -x_e$、$x'(0) = C_2 - omega_0 C_1 = 0$ から $C_2 = -omega_0 x_e$ です。
    $ x = x_e [1 - (1 + omega_0 t) upright(e)^(-omega_0 t)] $
    $t >= 0$ では $(1 + omega_0 t) upright(e)^(-omega_0 t)$ はいつも正なので、$x < x_e$ です。針は、下から近づくだけです。
    #kotae[$x = x_e [1 - (1 + omega_0 t) upright(e)^(-omega_0 t)]$。引く項がいつも正なので、$x_e$ をこえない。]

    #strong[(4)]　(1) の針では、$x_e$ からのずれの割合 $upright(e)^(-s) (cos s + sin s)$ が、はじめの1から減って、0.05 になるときに範囲に入ります。(2) から、そのあとの行き過ぎはいちばん大きくても 4.3% で、5% の範囲からはみ出しません。だから、はじめて入った時刻が答えです。

    $s = 2.0$ から 2.1 のあいだで、ずれは 0.0667 から 0.0439 へ、0.0228 だけ減ります。直線でつなぐと、0.05 になる $s$ が求まります。
    $ s = 2.0 + 0.1 times (0.0667 - 0.05) / 0.0228 approx 2.07, quad omega_0 t = sqrt(2) s approx 2.93 $

    (3) の針では、ずれの割合 $(1 + omega_0 t) upright(e)^(-omega_0 t)$ が減り続け、0.05 になるときに範囲に入ります。$omega_0 t$ が 4.7 から 4.8 のあいだで、0.0518 から 0.0477 へ、0.0041 だけ減ります。
    $ omega_0 t = 4.7 + 0.1 times (0.0518 - 0.05) / 0.0041 approx 4.74 $
    2つの比は $2.93 \/ 4.74 approx 0.62$ です（図1）。

    「臨界減衰が最も速い」と言えるのは、「行き過ぎてはいけない」という条件のもとでの話です。その条件なら $gamma >= 2 omega_0$ に限られ、その中では $gamma = 2 omega_0$ が最も速く近づきます。ここでは 5% までの行き過ぎを許したので、$gamma < 2 omega_0$ も選べるようになり、もっと早く落ち着く選び方が見つかったのです。
    #kotae[(1) は $omega_0 t approx 2.9$、(3) は $omega_0 t approx 4.7$ で、約 0.62 倍。\ 臨界減衰が最も速いのは、行き過ぎを許さないときの話。]
  ]
  #zu([1], fig-needle, [針の位置。$gamma = sqrt(2) omega_0$（青）は少し行き過ぎるが、±5% の範囲（灰色）の中に収まる。臨界減衰（橙の破線）は行き過ぎないが、範囲に入るのは遅い。])
  #verify(
    unit: [$omega_0$ も $gamma$ も 1/s なので、$s$ や $omega_0 t$ は単位のない数です。答えの $x$ はどれも、$x_e$ に単位のない数をかけた形です。],
    limit: [$s$ が小さいとき、$upright(e)^(-s) approx 1 - s + s^2 \/ 2$、$cos s + sin s approx 1 + s - s^2 \/ 2$ をかけて2次まで残すと $1 - s^2$ です。$x approx x_e s^2 = (1 \/ 2) omega_0^2 x_e t^2$ で、動き始めの加速度は $omega_0^2 x_e$ です。$x = x' = 0$ とおいた運動方程式と合います。],
    number: [(2) の行き過ぎを、減衰振動の減り方から直接出してみます。山までの時間は、減衰振動の半周期 $pi \/ omega_1$ です。振れ幅はこのあいだに $upright(e)^(-(gamma \/ 2)(pi \/ omega_1)) = upright(e)^(-pi)$ 倍になります。はじめのずれは $x_e$ なので、反対側のずれは $upright(e)^(-pi) x_e approx 0.043 x_e$ で、一致します。],
  )
  #pitfall[
    - $s$ の値と $omega_0 t$ の値を、そのまま比べる誤りです。$s = omega_0 t \/ sqrt(2)$ なので、時刻を比べる前に、どちらも $omega_0 t$ に直します。直さないと $2.07 \/ 4.74 approx 0.44$ 倍となり、(1) が速く見えすぎます。(1) の針の山が $omega_0 t = pi$ ではなく $sqrt(2) pi$ に来ることを思い出すと、気づけます。
    - 初期条件を、同次方程式の解だけに使う誤りです。$upright(e)^(-s) (C_1 cos s + C_2 sin s)$ に $x(0) = 0$、$x'(0) = 0$ を入れると、$C_1 = C_2 = 0$ で、$x = x_e$ になります。針がはじめから $x_e$ を指していることになるので、気づけます。初期条件は、1つの解を足したあとの $x$ に使います。
  ]
  #further[
    許す幅を ±1% に狭めると、4.3% の行き過ぎは範囲からはみ出します。もう出なくなるのは $omega_0 t approx 6.6$ で、臨界減衰の約 6.6 とほとんど同じです。どの抵抗がよいかは、どこまでの行き過ぎを許すかで決まります。同じ形の式は、第20巻第7節「回路の振動」で、電流や電圧の落ち着き方にも現れます。
  ]
]
