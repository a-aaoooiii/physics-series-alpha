#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：狙いの速度 v_c（破線）と、時間 τ 遅れて追う速度 v（実線）
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.72
  let sy = 0.15
  xy-axes(x0: 0, x1: 11, y0: 0, y1: 21, sx: sx, sy: sy, xt: (5, 10), yt: (10, 20), xl: [$t$（s）], yl: [$v$（m/s）])
  line((0, 20 * sy), (10 * sx, 0), stroke: (paint: c.orange, thickness: 1.0pt, dash: "dashed"))
  fplot(t => 20 - 2 * t + 1.5 * (1 - calc.exp(-t / 0.75)), 0, 10, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.4pt))
  circle((10 * sx, 1.5 * sy), radius: 0.06, fill: c.blue, stroke: none)
  content((10 * sx + 0.12, 1.5 * sy + 0.08), anchor: "west", lab(size: 8pt, fill: c.blue)[$1.5$~m/s])
  content((4.2 * sx, 13.4 * sy), anchor: "south-west", lab(size: 8pt, fill: c.blue)[実際の速度 $v$])
  content((3.4 * sx, 11.6 * sy), anchor: "north-east", lab(size: 8pt, fill: c.orange)[狙い $v_c$])
  // 横のずれ τ（v = 7 のところ）
  let y = 7
  line((6.5 * sx, y * sy), (7.25 * sx, y * sy), stroke: (paint: c.ink, thickness: 0.7pt))
  line((6.9 * sx, y * sy), (8.1 * sx, 10.2 * sy), stroke: (paint: c.sub, thickness: 0.4pt))
  content((8.1 * sx + 0.04, 10.2 * sy), anchor: "west", lab(size: 8pt)[横のずれは $tau = 0.75$~s])
})

// 図2：脚の縮み。臨界減衰（実線）と、抵抗がない場合（破線。x = 0 に戻ったところで離れる）
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 4.3
  let sy = 3.6
  let st = (paint: c.sub, thickness: 0.5pt)
  xy-axes(x0: 0, x1: 1.75, y0: 0, y1: 0.76, sx: sx, sy: sy, xt: (0.5, 1, 1.5), yt: (), xl: [$t$（s）], yl: [縮み $x$（m）])
  for (y, l) in ((0.25, [$0.25$]), (0.70, [$0.70$])) {
    line((-0.06, y * sy), (0.06, y * sy), stroke: st)
    content((-0.12, y * sy), anchor: "east", lab(size: 8pt, fill: c.sub, l))
  }
  line((0, 0.25 * sy), (1.75 * sx, 0.25 * sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  // 抵抗なし：x = 0.25 − 0.25 cos 4t + 0.375 sin 4t。x = 0 に戻る時刻は t = (2π − 2 arctan(1.5))/4
  let tl = (2 * calc.pi - 2 * calc.atan(1.5) / 1rad) / 4
  fplot(t => 0.25 - 0.25 * calc.cos(4 * t) + 0.375 * calc.sin(4 * t), 0, tl, sx: sx, sy: sy, stroke: (paint: c.red, thickness: 1.2pt, dash: "dashed"))
  circle((tl * sx, 0), radius: 0.06, fill: c.red, stroke: none)
  line((tl * sx, 0.05), (tl * sx + 0.1, 0.42), stroke: (paint: c.red, thickness: 0.4pt))
  content((tl * sx + 0.08, 0.42), anchor: "south-west", lab(size: 8pt, fill: c.red)[地面から離れる])
  fplot(t => 0.25 + (0.5 * t - 0.25) * calc.exp(-4 * t), 0, 1.75, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.4pt))
  content((0.78 * sx, 0.60 * sy), anchor: "west", lab(size: 8pt, fill: c.red)[抵抗がないとき])
  content((1.28 * sx, 0.25 * sy + 0.08), anchor: "south-west", lab(size: 8pt, fill: c.blue)[臨界減衰])
})

#solution([1], level: "sogo", title: [探査機を、そっと着陸させる], aim: [1つの着陸を、終端速度・遅れて追う速度・臨界減衰・減衰振動・共鳴の順に通し、どの段階でも「時間の目安」と「残るもの」を式から読むこと。], fuda: "3", back: [第3節の終端速度、第4節の1階線形微分方程式と遅れて追いかける速度、第8節の臨界減衰と減衰振動、第9・10節の共鳴と Q値])[
  #plan[
    場面ごとに運動方程式は変わりますが、どれもこの巻で解いた形です。(1) は $v_t$ のまわりの1次の近似、(2) は1階線形微分方程式、(3)〜(5) は初速のある臨界減衰です。

    境目では、前の段階の終わりの速度を、次の段階の初期条件にします。(5) の「はね上がらない」は、地面が押す力 $N$ がいつも正であることを、$x''$ のいちばん大きな値から示します。(6)(7) は、減り方から $gamma$ と $Q$ を読み、とどまる共鳴と通り抜ける共鳴を、育つ時間の長さで比べます。
  ]
  #solve[
    #strong[(1)]　落ちているあいだ $v > 0$ なので、運動方程式は $m v' = m g - c v^2$ です。終端速度では右辺が0になるので
    $ v_t = sqrt((m g) / c) = sqrt((500 times 4.0) / 5.0) = sqrt(400) = 20 "m/s" $
    です。次に、$v = v_t + u$ を入れます。$v_t$ は定数なので左辺は $m u'$、右辺は $m g - c v_t^2 = 0$ を使って
    $ m u' = m g - c (v_t^2 + 2 v_t u + u^2) = -2 c v_t u - c u^2 $
    です。$u$ が小さいとき、$u^2$ の項を無視できます。$c = m g \/ v_t^2$ を入れて $m$ で割ると
    $ u' = -(2 g) / v_t u = -u / tau_1, quad tau_1 = v_t / (2 g) $
    なので、$u$ は $upright(e)^(-t \/ tau_1)$ に比例して減ります。値は $tau_1 = 20 \/ (2 times 4.0) = 2.5$~s です。速さに比例する抵抗力の目安 $v_t \/ g$ の半分で、速さの2乗に比例する抵抗力のほうが、終端速度の近くで強く引き戻します。

    #kotae[$v_t = sqrt(m g \/ c) = 20$~m/s。ずれは $u' = -u \/ tau_1$ にしたがい、$tau_1 = 2.5$~s。]

    #strong[(2)]　狙いとのずれ $w = v - v_c$ を未知の関数にします。$v'_c = -a$ なので
    $ w' = v' - v'_c = -w / tau + a $
    です。これは1階線形微分方程式で、定数の解 $w = a tau$ と、右辺の $a$ を0にした方程式の解 $C upright(e)^(-t \/ tau)$ の和が一般解です。$t = 0$ では $v = v_c = 20$~m/s なので $w(0) = 0$、$C = -a tau$ です。したがって $w = a tau (1 - upright(e)^(-t \/ tau))$ で、求める式になります。

    $t = 10$~s では $v_c = 0$ で、$upright(e)^(-t \/ tau)$ は無視できるので、速度は $a tau = 2.0 times 0.75 = 1.5$~m/s です。降りた距離は、$v$ を0から 10 s まで積分して
    $ integral_0^10 (20 - 2.0 t) dif t + 1.5 integral_0^10 (1 - upright(e)^(-t \/ 0.75)) dif t approx 100 + 1.5 times (10 - 0.75) approx 114 "m" $
    です（2つ目の積分で、$integral_0^10 upright(e)^(-t \/ tau) dif t approx tau$ を使いました）。

    速度が0になりきらないのは、狙いが下がり続けるからです。エンジンの調節は、ずれがあってはじめて速度を変えます。狙いと同じ割合 $a$ で速度を下げ続けるには、$w \/ tau = a$ となるずれ $w = a tau$ がいつも要ります。はじめのあとでは $v approx v_c + a tau = V_0 - a (t - tau)$ で、狙いを時間 $tau$ だけ遅れて追いかけるのです（図1）。

    #zu([1], fig1, [狙いの速度 $v_c$（破線）と、実際の速度 $v$（実線）。$v$ は、狙いを時間 $tau = 0.75$~s だけ遅れて追いかけ、狙いが0になる $t = 10$~s に 1.5 m/s 残る。])

    #kotae[$w = v - v_c$ が $w' = -w \/ tau + a$、$w(0) = 0$ を満たすことから示せる。$t = 10$~s の速度は 1.5 m/s、降りた距離は約 114 m。下がり続ける狙いを、$tau$ だけ遅れて追いかけるので、0にならない。]

    #strong[(3)]　探査機は $x$ だけ下がっているので、運動方程式は
    $ m x'' = m g - k x - b x' $
    です。つり合いでは $x' = x'' = 0$ なので、縮みは $x_e = m g \/ k = 2000 \/ (8.0 times 10^3) = 0.25$~m です。$xi = x - x_e$ とおくと、重力の項が消えて
    $ xi'' + gamma xi' + omega_0^2 xi = 0, quad gamma = b / m, quad omega_0 = sqrt(k / m) = sqrt((8.0 times 10^3) / 500) = 4.0 "rad/s" $
    です。臨界減衰になるのは、$gamma$ が $2 omega_0$ に等しいときです。$gamma = b \/ m$ なので、$b$ は次の値です。
    $ b = 2 m omega_0 = 2 times 500 times 4.0 = 4.0 times 10^3 "kg/s" $

    #kotae[$m x'' = m g - k x - b x'$。$x_e = m g \/ k = 0.25$~m、$b = 2 m omega_0 = 4.0 times 10^3$~kg/s。]

    #strong[(4)]　臨界減衰なので $xi = (C_1 + C_2 t) upright(e)^(-4 t)$、つまり $x = 0.25 + (C_1 + C_2 t) upright(e)^(-4 t)$ です。触れた瞬間は $x = 0$ なので $C_1 = -0.25$ です。微分すると $x' = (C_2 - 4 C_1 - 4 C_2 t) upright(e)^(-4 t)$ で、$x'(0) = 1.5$ から
    $ C_2 - 4 C_1 = C_2 + 1.0 = 1.5 quad "より" quad C_2 = 0.50 $
    です。これで、求める式が示せました。$C_1$、$C_2$ を $x'$ の式に入れると
    $ x' = (1.5 - 2.0 t) upright(e)^(-4 t) $
    です。$x'$ は $t = 0.75$~s まで正、そのあと負なので、いちばん大きく縮むのは 0.75 s 後です。そのときの縮みは
    $ x = 0.25 + (0.375 - 0.25) upright(e)^(-3) = 0.25 + 0.125 times 0.050 approx 0.256 "m" $
    で、つり合いの縮みを 6 mm だけ行き過ぎてから、ゆっくり戻ります。

    #kotae[初期条件から $C_1 = -0.25$、$C_2 = 0.50$ で、示せた。いちばん大きく縮むのは 0.75 s 後で、約 0.256 m。]

    #strong[(5)]　脚の質量は無視できるので、脚が探査機を押す力と、地面が脚を押す力は同じ大きさです。(3) の運動方程式から
    $ N = k x + b x' = m g - m x'' = m (g - x'') $
    です。(4) の $x'$ をもう1回微分すると
    $ x'' = (-2.0 - 6.0 + 8.0 t) upright(e)^(-4 t) = 8.0 (t - 1) upright(e)^(-4 t) $
    です。触れた瞬間は $x'' = -8.0 space "m/s"^2$ なので
    $ N = 500 times (4.0 + 8.0) = 6.0 times 10^3 "N" $
    で、重さ $m g = 2.0 times 10^3$~N の3倍です。

    $N$ がいちばん小さくなるのは、$x''$ がいちばん大きいときです。$x''$ の微分は $8.0 (5 - 4 t) upright(e)^(-4 t)$ なので、$t = 1.25$~s で最大になり、その値は
    $ x'' = 8.0 times 0.25 times upright(e)^(-5) = 2.0 times 0.0067 approx 0.013 space "m/s"^2 $
    です。$g = 4.0 space "m/s"^2$ よりずっと小さいので、$N$ はいつも正です。地面が押し続けているので、脚は離れず、探査機ははね上がりません。

    抵抗がないときは、$x_e$ を中心とする単振動で、$x = 0.25 + A cos 4 t + B sin 4 t$ です。$x(0) = 0$ から $A = -0.25$、$x'(0) = 4 B = 1.5$ から $B = 0.375$ で、振幅は
    $ sqrt(0.25^2 + 0.375^2) = 0.125 sqrt(2^2 + 3^2) = 0.125 times 3.61 approx 0.45 "m" $
    です。いちばん大きな縮みは $0.25 + 0.45 = 0.70$~m です。

    このとき $N = k x$ なので、脚が自然の長さに戻る $x = 0$ で $N = 0$ になり、地面から離れます（図2）。力学的エネルギーが一定なので、離れる速さは触れたときと同じ 1.5 m/s（上向き）で、はね上がる高さは $1.5^2 \/ (2 times 4.0) approx 0.28$~m です。

    #zu([2], fig2, [脚の縮み。臨界減衰（実線）では、つり合いの 0.25 m をほとんど行き過ぎずに止まる。抵抗がないとき（破線）は 0.70 m まで縮み、$x = 0$ に戻ったところで、1.5 m/s で離れる。])

    #kotae[触れた瞬間の $N$ は $6.0 times 10^3$~N。$x''$ は最大でも約 $0.013 space "m/s"^2$ で $g$ より小さく、$N > 0$ なので、はね上がらない。抵抗がなければ 0.70 m まで縮み、約 0.28 m はね上がる。]

    #strong[(6)]　振れ幅は $upright(e)^(-gamma t \/ 2)$ に比例して減ります。5.0 s で半分になるので
    $ gamma / 2 = 0.693 / 5.0 = 0.1386 "1/s", quad gamma approx 0.28 "1/s" $
    です。$gamma$ が小さいので、揺れの角振動数は $omega_0$ とみなせます。$gamma = 0.277$~1/s を使って
    $ omega_0 approx 2 pi times 2.0 approx 12.6 "rad/s", quad Q = omega_0 / gamma approx 12.6 / 0.277 approx 45 $
    です。3.2 cm から 0.10 cm までは $1 \/ 32 = (1 \/ 2)^5$ 倍で、半分になることを5回くり返すので、$5.0 times 5 = 25$~s 後です。

    #kotae[$gamma approx 0.28$~1/s、$Q approx 45$。0.10 cm になるのは 25 s 後。]

    #strong[(7)]　強制振動の振幅は $f_0 \/ sqrt((omega_0^2 - omega^2)^2 + gamma^2 omega^2)$、ゆっくり押したときの振幅は $f_0 \/ omega_0^2$ です。比をとり、$r = omega \/ omega_0$ とおくと
    $ 1 / sqrt((1 - r^2)^2 + (r \/ Q)^2) $
    です。$r = 1$ では1つ目の項が0になり、$Q approx 45$ 倍です。$r = 1.1$ では $1 - r^2 = -0.21$ です。$(r \/ Q)^2 approx 0.0006$ は $0.21^2 approx 0.044$ よりずっと小さいので、約 $1 \/ 0.21 approx 5$ 倍です。$omega_0$ から 10% 外れただけで、45 倍が5倍まで下がります。大きく揺れるのは、$omega_0$ のすぐ近くだけです。

    次に、通り抜ける場合です。揺れが 45 倍まで育つには、減衰の時間の目安 $2 \/ gamma approx 7.2$~s の何倍かの時間が要ります。1.0 s はこれよりずっと短いので、そのあいだは抵抗を無視できます。$omega_0$ の力で 1.0 s 押し続けたとみなすと、振れ幅は $f_0 t \/ (2 omega_0)$ まで育ち、ゆっくり押したときとの比は
    $ (f_0 t) / (2 omega_0) div f_0 / omega_0^2 = (omega_0 t) / 2 = (12.6 times 1.0) / 2 approx 6 $
    です。約6倍にしかならず、とどまったときの 45 倍よりずっと小さくて済みます。

    共鳴の大きな揺れは、1往復ごとに少しずつ受け取ったエネルギーがたまってできるものです。たまるには時間がかかるので、$omega_0$ の近くにとどまらず、すばやく通り抜ければ、大きくなる前に終わります。

    #kotae[$omega_0$ で約 45 倍、$1.1 omega_0$ で約5倍。通り抜けるときは約6倍まで。\
    共鳴の揺れは時間をかけて育つので、育つ前に通り抜ければ小さくて済む。]
  ]
  #verify(
    unit: [$v_t \/ (2 g)$ は (m/s) ÷ (m/s²) $=$ s、$a tau$ は (m/s²)·s $=$ m/s、$2 m omega_0$ は kg/s です。(7) の $omega_0 t \/ 2$ は単位のない数で、何倍かを表します。],
    limit: [(2) で $tau -> 0$ とすると $v -> v_c$ となり、狙いどおりに速度が下がります。$a = 0$ なら遅れは消えて $v = V_0$ のままです。(4) を長い時間のあとで見ると $x -> 0.25$~m で、つり合いの縮みに落ちつきます。],
    number: [(5) の抵抗がない場合は、エネルギーでも確かめられます。触れたところを高さ0とすると、力学的エネルギーは $(1 \/ 2) times 500 times 1.5^2 approx 563$~J です。$x = 0.70$~m では $-2000 times 0.70 + (1 \/ 2) times 8000 times 0.70^2 = 560$~J で、ほぼ一致します。(7) は、振動数を 1 s ごとに 1 Hz の割合で上げていく運動を計算機で追うと、最大は約 6.0 倍でした。],
  )
  #pitfall[
    - (2) で、狙いが0になる $t = 10$~s に、速度も0だとする誤り：1.5 m/s 残っています。$v = 0$、$v_c = 0$ を (2) の方程式に入れると $v' = 0$ となり、速度が $2.0 space "m/s"^2$ の割合で下がっている途中だということと合わないので、気づけます。
    - (5) で、$N = k x$ とだけ考え、触れた瞬間の $N$ を0とする誤り：縮みは0でも、縮む速さは 1.5 m/s あるので、$b x' = 6.0 times 10^3$~N の力がはたらきます。$N = m (g - x'')$ に $t = 0$ を入れた値と比べると気づけます。
    - (5) の抵抗がない場合に、$(1 \/ 2) m v^2 = (1 \/ 2) k x^2$ として、縮みを 0.375 m とする誤り：縮むあいだに重力がする仕事を忘れています。この式では、速さ0でそっと置いたときの縮みが0になってしまい、つり合いの 0.25 m にも届かないことで気づけます。
  ]
  #further[
    (2) の速度が残る遅れ $a tau$ は、エンジンの力に「ずれを時間で積分したもの」に比例する項を加えると消せます。すると方程式は2階になり、その減衰をどう選ぶかは、(3) の脚の $b$ を選ぶのと同じ問題になります。
  ]
]
