#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：振れ幅 a(t)（a0 = 0.20 m、γ/2 = 0.010 1/s、a* = 0.050 m）。破線は −bv だけの場合、点線は、こえられない値 a*/(e^(γt/2) − 1)
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.075
  let sy = 12.6
  let st = (paint: c.sub, thickness: 0.5pt)
  let dot = (paint: c.sub, thickness: 0.4pt, dash: "dotted")
  let amp(t, a0) = a0 * calc.exp(-0.01 * t) / (1 + a0 / 0.05 * (1 - calc.exp(-0.01 * t)))
  xy-axes(x0: 0, x1: 104, y0: 0, y1: 0.235, sx: sx, sy: sy, xt: (), yt: (), xl: [$t$（s）], yl: [$a$（m）])
  for (y, l) in ((0.20, [$0.20$]), (0.10, [$0.10$]), (0.05, [$0.050$]), (0.025, [$0.025$])) {
    line((-0.06, y * sy), (0.06, y * sy), stroke: st)
    content((-0.12, y * sy), anchor: "east", lab(size: 8pt, fill: c.sub, l))
  }
  for (t, y, l) in ((18.2, 0.10, [$18.2$]), (47.0, 0.05, [$47.0$]), (87.5, 0.025, [$87.5$])) {
    line((0, y * sy), (t * sx, y * sy), (t * sx, 0), stroke: dot)
    line((t * sx, -0.06), (t * sx, 0.06), stroke: st)
    content((t * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, l))
  }
  fplot(t => 0.2 * calc.exp(-0.01 * t), 0, 104, sx: sx, sy: sy, stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  fplot(t => 0.05 / (calc.exp(0.01 * t) - 1), 19.6, 104, sx: sx, sy: sy, stroke: (paint: c.red, thickness: 1.0pt, dash: "dotted"))
  fplot(t => amp(t, 0.2), 0, 104, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.4pt))
  for (t, y) in ((0, 0.2), (18.2, 0.10), (47.0, 0.05), (87.5, 0.025)) {
    circle((t * sx, y * sy), radius: 0.06, fill: c.blue, stroke: none)
  }
  content((62 * sx, 0.115 * sy), anchor: "south-west", lab(size: 8pt, fill: c.sub)[$-b v$ だけの場合])
  content((29 * sx, 0.166 * sy), anchor: "south-west", lab(size: 8pt, fill: c.red)[こえられない値])
  line((28.6 * sx, 0.17 * sy), (25.6 * sx, 0.172 * sy), stroke: (paint: c.red, thickness: 0.4pt))
  content((7 * sx, 0.075 * sy), anchor: "center", lab(size: 8pt, fill: c.blue)[$a(t)$])
})

#solution([1], level: "hatten", title: [2種類の抵抗が混ざった振り子], aim: [弱い抵抗力が奪うエネルギーを1周期で平均して、速い往復をならした「振れ幅の微分方程式」を作ること。それを解いて、半分になる時間の変わり方から、2つの抵抗の強さを分けて読むこと。], fuda: "3-2, 3-3, 3-5, 3-8", back: [第8節のエネルギーの減り方、第5節の1周期の平均、第3節の2つの形の抵抗力、第2・4節の1階の方程式の解き方])[
  #plan[
    速さの2乗に比例する抵抗力が入ると、運動方程式は線形でなくなり、$x(t)$ を式で求める方法が使えません。そこで、往復の細かい動きは追わずに、1周期ごとに失うエネルギーに注目します。

    抵抗が弱いので、1周期のあいだは「振れ幅 $a$ の単振動」とみなして、抵抗力が奪うエネルギーを平均できます。力学的エネルギーは $a^2$ に比例するので、エネルギーの減り方は、そのまま $a$ の減り方になります。

    (2) の方程式には $a^2$ の項がありますが、$1 \/ a$ を新しい未知の関数に選ぶと、1階線形微分方程式になります。(3) では、その解を「半分になる時間」について逆に読みます。
  ]
  #solve[
    #strong[(1)]　もとへ戻す力 $-m omega_0^2 x$ のポテンシャルエネルギーは $(1 \/ 2) m omega_0^2 x^2$ なので、力学的エネルギーは
    $ E = 1 / 2 m v^2 + 1 / 2 m omega_0^2 x^2 $
    です。時刻で微分し、$x' = v$ を使って $v$ でくくると
    $ (dif E) / (dif t) = m v v' + m omega_0^2 x v = v (m v' + m omega_0^2 x) $
    です。運動方程式 $m v' = -m omega_0^2 x - b v - c v abs(v)$ から、かっこの中は $-b v - c v abs(v)$ です。$v dot v abs(v) = abs(v)^3$ なので
    $ (dif E) / (dif t) = -b v^2 - c abs(v)^3 $
    です。次に、この右辺を1周期で平均します。1周期に失うエネルギーは小さいので、そのあいだは、振れ幅 $a$ を一定とみて、$x = a cos (omega_0 t - phi)$ としてかまいません。位相を $alpha = omega_0 t - phi$ と書くと、速度は $v = -a omega_0 sin alpha$ です。

    1つ目の項には $sin^2 alpha$ の平均が要ります。$sin^2 alpha = (1 - cos 2 alpha) \/ 2$ で、$cos 2 alpha$ の平均は0なので、$chevron.l sin^2 alpha chevron.r = 1 \/ 2$ です（$chevron.l thin chevron.r$ は1周期の平均）。

    2つ目の項には $abs(sin alpha)^3$ の平均が要ります。$abs(sin alpha)^3$ は、$alpha$ が $pi$ 進むごとに同じ形をくり返すので、0から $pi$ までの平均で済みます。この範囲では $sin alpha >= 0$ で、絶対値が外せます。$sin^3 alpha = (1 - cos^2 alpha) sin alpha$ と書き、$(cos alpha)' = -sin alpha$ に注意して積分すると
    $ integral_0^pi sin^3 alpha dif alpha = [-cos alpha + 1 / 3 cos^3 alpha]_0^pi = (1 - 1 / 3) - (-1 + 1 / 3) = 4 / 3 $
    です。区間の長さ $pi$ で割って、$chevron.l abs(sin alpha)^3 chevron.r = 4 \/ (3 pi)$ です。

    2つの平均を入れると、1周期ならしたエネルギーの減り方は
    $ (dif E) / (dif t) = -(b omega_0^2) / 2 a^2 - (4 c omega_0^3) / (3 pi) a^3 $
    です。いっぽう、いちばん大きく振れた瞬間は $v = 0$、$abs(x) = a$ なので、$E = (1 \/ 2) m omega_0^2 a^2$ です。合成関数の微分で
    $ (dif E) / (dif t) = m omega_0^2 a (dif a) / (dif t) $
    です。2つの式を等しいとおき、両辺を $m omega_0^2 a$ で割ると
    $ (dif a) / (dif t) = -b / (2 m) a - (4 c omega_0) / (3 pi m) a^2 = -gamma / 2 a - beta a^2 $
    で、求める形になりました（$gamma = b \/ m$、$beta = 4 c omega_0 \/ (3 pi m)$）。

    #kotae[1周期ならした $dif E \/ upright(d) t$ を、$E = (1 \/ 2) m omega_0^2 a^2$ で $a$ の式に直すと、求める形になる。$beta = 4 c omega_0 \/ (3 pi m)$。]

    #strong[(2)]　右辺の $a^2$ をなくすために、両辺を $a^2$ で割ってみます。
    $ 1 / a^2 (dif a) / (dif t) = -gamma / 2 dot 1 / a - beta $
    左辺は、$1 \/ a$ の時間微分の符号を変えたものです。そこで $u = 1 \/ a$ とおくと、$u' = -a' \/ a^2$ なので
    $ (dif u) / (dif t) - gamma / 2 u = beta $
    という1階線形微分方程式になります。

    右辺を0にした方程式の一般解は $C upright(e)^(gamma t \/ 2)$ です。もとの方程式の1つの解は、定数の $u = -2 beta \/ gamma$ です（$u' = 0$ とおいて決めました）。ここで
    $ a_* = gamma / (2 beta) $
    とおくと、$a_*$ は長さの単位をもち、一般解は $u = C upright(e)^(gamma t \/ 2) - 1 \/ a_*$ と書けます。$a = a_*$ のとき、(1) の右辺の2つの項は等しくなります。つまり $a_*$ は、2つの抵抗による振れ幅の減少率が同じになる振れ幅です。

    $u(0) = 1 \/ a_0$ から $C = 1 \/ a_0 + 1 \/ a_*$ なので
    $ 1 / a(t) = (1 / a_0 + 1 / a_*) upright(e)^(gamma t \/ 2) - 1 / a_* $
    です。逆数をとり、分母と分子に $a_0 upright(e)^(-gamma t \/ 2)$ をかけると
    $ a(t) = (a_0 upright(e)^(-gamma t \/ 2)) / (1 + (a_0 \/ a_*)(1 - upright(e)^(-gamma t \/ 2))) $
    です。こえられない値は、逆数の式から読めます。$a_0$ をどんなに大きくしても $1 \/ a_0 > 0$ なので、$t > 0$ では
    $ 1 / a(t) > 1 / a_* upright(e)^(gamma t \/ 2) - 1 / a_* = (upright(e)^(gamma t \/ 2) - 1) / a_* > 0 $
    です。両辺の逆数をとると、不等号の向きが変わって
    $ a(t) < a_* / (upright(e)^(gamma t \/ 2) - 1) $
    です。右辺には $a_0$ が入っていません。大きく振らせるほど、速さの2乗に比例する抵抗力が急に強くなり、はじめの違いをすぐに消してしまうのです。

    #kotae[
      $a(t) = a_0 upright(e)^(-gamma t \/ 2) \/ [1 + (a_0 \/ a_*)(1 - upright(e)^(-gamma t \/ 2))]$、$a_* = gamma \/ (2 beta)$。\
      $a_0$ をどんなに大きくしても、$a(t)$ は $a_* \/ (upright(e)^(gamma t \/ 2) - 1)$ をこえない。
    ]

    #strong[(3)]　振れ幅が $a_*$ よりずっと小さくなると、(1) の右辺で $beta a^2$ の項が無視でき、$a$ は $upright(e)^(-gamma t \/ 2)$ に比例して減ります。69.3 s ごとに半分になるので
    $ gamma / 2 = (ln 2) / 69.3 = 0.693 / 69.3 = 0.0100 "1/s" $
    です。次に、振れ幅が $a_0$ から半分になるまでの時間を $t$ とします。(2) の逆数の式に $a(t) = a_0 \/ 2$ を入れ、両辺に $a_0$ をかけると、$r = a_0 \/ a_*$ として
    $ 2 = (1 + r) upright(e)^(gamma t \/ 2) - r quad "より" quad upright(e)^(gamma t \/ 2) = (2 + r) / (1 + r) $
    です。$a_0 = 0.20$~m では $t = 18.2$~s なので、$gamma t \/ 2 = 0.182$ で
    $ (2 + r) / (1 + r) = upright(e)^0.182 = 1.20 $
    です。分母を払うと $2 + r = 1.20 + 1.20 r$、つまり $0.20 r = 0.80$ で、$r = 4.0$ です。したがって
    $ a_* = a_0 / r = 0.20 / 4.0 = 0.050 "m", quad beta = (gamma \/ 2) / a_* = 0.0100 / 0.050 = 0.20 "1/(m·s)" $
    です。$beta = 4 c omega_0 \/ (3 pi m)$ を $c$ について解くと、次の値になります。
    $ c = (3 pi m beta) / (4 omega_0) = (3 times 3.14 times 0.50 times 0.20) / (4 times 3.0) approx 0.079 "kg/m" $

    このあとの時間を予言します。(1) の方程式には時刻 $t$ がそのままの形では入っていないので、0.10 m になった瞬間を新しい $t = 0$ として、同じ式が使えます。0.10 m からは $r = 0.10 \/ 0.050 = 2$、0.050 m からは $r = 1$ なので
    $ upright(e)^(gamma t \/ 2) = 4 / 3 quad "から" quad t = 0.288 / 0.0100 = 28.8 "s" $
    $ upright(e)^(gamma t \/ 2) = 3 / 2 quad "から" quad t = 0.405 / 0.0100 = 40.5 "s" $
    です。半分になる時間は、18.2 s、28.8 s、40.5 s と延びていき、振れ幅がごく小さくなると、指数関数の 69.3 s に近づきます（図1）。

    #zu([1], fig1, [振れ幅 $a(t)$（実線）。半分になるまでの時間が、18.2 s、28.8 s、40.5 s と延びていく。破線は、速さに比例する抵抗力だけの場合。点線は、$a_0$ をどんなに大きくしてもこえられない値 $a_* \/ (upright(e)^(gamma t \/ 2) - 1)$。])

    #kotae[$c approx 0.079$~kg/m（$a_* = 0.050$~m、$beta = 0.20$~1/(m·s)）。0.10 m から 0.050 m までは 28.8 s、0.050 m から 0.025 m までは 40.5 s。]
  ]
  #verify(
    unit: [$c omega_0 \/ m$ の単位は kg/m と 1/s の積を kg で割った 1/(m·s) なので、$beta a^2$ は m/s で、$dif a \/ upright(d) t$ とそろいます。$a_* = gamma \/ (2 beta)$ は (1/s) ÷ (1/(m·s)) $=$ m で、長さです。],
    limit: [$c -> 0$ では $beta -> 0$、$a_* -> infinity$ で、$a(t) -> a_0 upright(e)^(-gamma t \/ 2)$ となり、減衰振動の振れ幅に戻ります。$b -> 0$ では、$1 - upright(e)^(-gamma t \/ 2) approx gamma t \/ 2$ と $gamma \/ (2 a_*) = beta$ から $a(t) -> a_0 \/ (1 + beta a_0 t)$ となり、これは $a' = -beta a^2$ を満たします。],
    number: [0.20 m から始めると、はじめの1周期に失うエネルギーは2割近くで、「ずっと小さい」と言うには少し大きめです。それでも、もとの運動方程式を計算機で追い、往復の両端での変位をこの式と比べると、ずれは 0.01% もありません。],
  )
  #pitfall[
    - (1) で、$chevron.l abs(v)^3 chevron.r$ を $chevron.l v^2 chevron.r^(3 \/ 2)$ とする誤り：$4 \/ (3 pi) approx 0.424$ のかわりに $(1 \/ 2)^(3 \/ 2) approx 0.354$ となり、(3) の $c$ が 1.2 倍の約 0.094 kg/m になります。3乗すると大きい値ほど平均を大きく左右するので、3乗の平均は、2乗の平均から作った値より大きいはずです。(3) の時間の予言は $c$ を使わないので、そこでは気づけません。
    - (1) で、$E$ が $a^2$ に比例することを忘れて、$a$ もエネルギーと同じ割合で減ると考える誤り：$a' = -gamma a - 2 beta a^2$ となります。$c = 0$ としたとき、減衰振動の振れ幅 $upright(e)^(-gamma t \/ 2)$ に戻らないことで気づけます。
    - (3) で、はじめの 18.2 s から $gamma \/ 2 = 0.693 \/ 18.2 approx 0.038$~1/s とする誤り：0.025 m になるのが、87.5 s 後ではなく 54.6 s 後と出ます。「小さくなってからは 69.3 s ごと」という記録と合わないことで気づけます。
  ]
  #further[
    同じ計算で、大きさが $abs(v)^n$ に比例する弱い抵抗力なら、振れ幅の減る速さは $a^n$ に比例します。速さによらない摩擦力（$n = 0$）では同じ量ずつ、$n = 1$ では同じ割合ずつ減り、$n = 2$ では大きいほど急に減ります。振れ幅の減り方を見れば、抵抗の種類がわかるのです。
  ]
]
